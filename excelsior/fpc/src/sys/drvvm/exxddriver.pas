unit ExXDDriver;
{$mode objfpc}{$H+}{$modeswitch advancedrecords}
interface
uses SysUtils, ExFileTypes, ExDefRequest;

{ defRequest.d. The native byte array is supplied separately, never as a
  truncated Kronos pointer. Ofs and Len count sectors, not bytes. }
const
  rqNop=K_NOP; rqReady=K_READY_case; rqRead=K_READ; rqWrite=K_WRITE;
  rqGetSpec=K_GET_SPEC; rqSetSpec=K_SET_SPEC;
  rqPowerOff=K_POWER_OFF; rqFormat=K_FORMAT; rqSeek=K_SEEK;
  rqMount=K_MOUNT; rqUnmount=K_UNMOUNT;
  xdSectorSize=512;
  xdReady=K_ready; xdWinchester=K_wint; xdWriteProtected=K_wpro;

type
  TXDRequest = record
    Op,Drn: Integer;
    Res: Cardinal;
    case Integer of
      0: (Ofs,Buf,Pos,Len: Integer);
      1: (DMode,DSecs,SSC,SecSize,Cyls,Heads,MinSec,MaxSec,ResSec,Precomp,Rate: Integer);
  end;
  TMediumKind = (mkXD,mkFloppy,mkDisk);
  TXDDriver = record
  private
    FData: TBytes;
    FWritable,FMounted: Boolean;
    FKind: TMediumKind;
    FNumber: Integer;
    FRead,FWritten: Int64;
    function Execute(var R: TXDRequest; var Bytes: array of Byte): Cardinal;
  public
    procedure Define(Number: Integer; const Image: string; Writable: Boolean; Kind: TMediumKind=mkXD);
    function DoIO(var R: TXDRequest; var Bytes: array of Byte): Cardinal;
    function Medium(var Data: TBytes; Op: TMediaOp): Cardinal;
    property Mounted: Boolean read FMounted;
    property Data: TBytes read FData;
    property SectorsRead: Int64 read FRead;
    property SectorsWritten: Int64 read FWritten;
  end;

function XDNumber(const Name: string): Integer;

function RawDiskNumber(const Name: string): Integer;

implementation
uses Classes, ExDefErrors;

function XDNumber(const Name: string): Integer;
begin
  if (Length(Name)=3) and (Copy(Name,1,2)='xd') and (Name[3] in ['0'..'7']) then
    Result := Ord(Name[3])-Ord('0')
  else Result := -1;
end;

function RawDiskNumber(const Name: string): Integer;
begin
  if (Length(Name)=4) and (Copy(Name,1,3)='dos') and (Name[4] in ['0'..'7']) then
    Exit(Ord(Name[4])-Ord('0'));
  if (Length(Name)=3) and ((Copy(Name,1,2)='fd') or (Copy(Name,1,2)='dk'))
     and (Name[3] in ['0'..'7']) then Exit(Ord(Name[3])-Ord('0'));
  Result:=XDNumber(Name)
end;

procedure TXDDriver.Define(Number: Integer; const Image: string; Writable: Boolean; Kind: TMediumKind);
var Input: TFileStream;
begin
  Input := TFileStream.Create(Image,fmOpenRead or fmShareDenyWrite);
  try
    if (Input.Size<=0) or (Input.Size>MaxFileBytes) then raise EStreamError.Create('Invalid medium size');
    SetLength(FData,Input.Size);
    Input.ReadBuffer(FData[0],Input.Size);
  finally Input.Free end;
  FNumber := Number;
  FKind := Kind;
  FWritable := Writable;
  FMounted := False;
  FRead := 0;
  FWritten := 0;
end;

function TXDDriver.Execute(var R: TXDRequest; var Bytes: array of Byte): Cardinal;
var Start,Count: Int64;
begin
  if FData=nil then Exit(K_not_ready);
  R.Drn := FNumber;
  case R.Op of
    rqNop,rqSeek,rqPowerOff,rqFormat,rqSetSpec: ;
    rqMount: FMounted := True;
    rqUnmount: FMounted := False;
    rqGetSpec: begin
      { diskop(GETSIZE4K) reports only complete 4 KiB blocks. }
      R.DMode := xdReady or xdWinchester;
      if not FWritable then R.DMode := R.DMode or xdWriteProtected;
      if FKind=mkXD then R.DSecs := (Length(FData) div 4096)*8
      else R.DSecs := Length(FData) div xdSectorSize;
      R.SSC := 9;
      R.SecSize := xdSectorSize;
      R.Cyls := -1;
      R.Heads := -1;
      R.MinSec := -1;
      R.MaxSec := -1;
      R.ResSec := 0;
      if FKind=mkFloppy then begin
        R.DMode := (R.DMode and not xdWinchester) or K_floppy;
        case Length(FData) of
          360*1024,720*1024,1200*1024,1440*1024: begin
            R.Heads := 2;
            if Length(FData)=360*1024 then R.Cyls:=40 else R.Cyls:=80;
            R.MinSec := 1;
            R.MaxSec := R.DSecs div (R.Cyls*R.Heads)
          end
        end
      end;
      R.Precomp := -1;
      R.Rate := -1;
    end;
    rqRead,rqWrite: begin
      if (R.Op=rqWrite) and not FWritable then Exit(K_write_pro);
      if (R.Ofs<0) or (R.Len<0) then Exit(K_bad_parm);
      Start := Int64(R.Ofs)*xdSectorSize;
      Count := Int64(R.Len)*xdSectorSize;
      if Count>Length(Bytes) then Exit(K_bad_parm);
      if Start+Count>Length(FData) then Exit(K_io_error);
      if Count=0 then Exit(K_ok);
      if R.Op=rqRead then
      begin
        Move(FData[Start],Bytes[0],Count);
        Inc(FRead,R.Len);
      end
      else
      begin
        Move(Bytes[0],FData[Start],Count);
        Inc(FWritten,R.Len);
      end;
    end;
  else Exit(K_inv_op) end;
  Result := K_ok;
end;

function TXDDriver.DoIO(var R: TXDRequest; var Bytes: array of Byte): Cardinal;
begin
  Result := Execute(R,Bytes);
  R.Res := Result;
end;

function TXDDriver.Medium(var Data: TBytes; Op: TMediaOp): Cardinal;
var R: TXDRequest;
    Tail,Start: Integer;
begin
  if (Op<>mediaRead) and not FWritable then Exit(K_write_pro);
  R := Default(TXDRequest);
  if Op=mediaWrite then
  begin
    if Length(Data)<>Length(FData) then Exit(K_bad_parm);
    R.Op := rqWrite;
  end
  else
  begin
    Data := nil;
    SetLength(Data,Length(FData));
    R.Op := rqRead;
  end;
  R.Len := Length(FData) div xdSectorSize;
  Result := DoIO(R,Data);
  { cp -z also accepts media with a short last sector. }
  Start := R.Len*xdSectorSize;
  Tail := Length(FData)-Start;
  if (Result<>K_ok) or (Tail=0) then Exit;
  if Op=mediaWrite then Move(Data[Start],FData[Start],Tail)
  else Move(FData[Start],Data[Start],Tail);
end;
end.

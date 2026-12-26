{ The LD task owns the open BIO writer. Other tasks access a bounded
  sector image, never a callback into a suspended guest's stack. }
type TLogicalDisk = class(TInterfacedObject,ILiveDisk)
  private
    Data: TBytes;
    Writer: TExBIO;
    Dirty: Boolean;
    procedure CheckRange(Offset: Int64; Count: Integer);
  public
    function GetSize: Int64;
    procedure ReadAt(Offset: Int64; var Buf; Count: Integer);
    procedure Reserve(Page: Cardinal; const Original: TBytes);
    procedure WriteSectors(Page: Cardinal; First,Count: Integer; const Buf);
    procedure Replace(const Image: TBytes);
    procedure SaveNew(const Path: string);
    function Sync: Cardinal;
    procedure Disconnect;
  end;

function TLogicalDisk.GetSize: Int64;
begin Result:=Length(Data) end;

procedure TLogicalDisk.CheckRange(Offset: Int64; Count: Integer);
begin
  if (Offset<0) or (Count<0) or (Offset>Length(Data)-Count) then
    raise EBlockDevice.Create('Logical disk bounds')
end;

procedure TLogicalDisk.ReadAt(Offset: Int64; var Buf; Count: Integer);
begin
  CheckRange(Offset,Count);
  if Count>0 then Move(Data[Offset],Buf,Count)
end;

procedure TLogicalDisk.Reserve(Page: Cardinal; const Original: TBytes);
begin
  CheckRange(Int64(Page)*PageBytes,PageBytes)
end;

procedure TLogicalDisk.WriteSectors(Page: Cardinal; First,Count: Integer; const Buf);
var Offset: Int64;
begin
  if (First<0) or (First>7) or (Count<0) or (Count>8-First) then
    raise EBlockDevice.Create('Logical sector bounds');
  Offset:=Int64(Page)*PageBytes+First*xdSectorSize;
  CheckRange(Offset,Count*xdSectorSize);
  if Count=0 then Exit;
  Move(Buf,Data[Offset],Count*xdSectorSize);
  Dirty:=True
end;

procedure TLogicalDisk.Replace(const Image: TBytes);
begin
  if Length(Image)<>Length(Data) then raise EBlockDevice.Create('Logical disk size changed');
  Move(Image[0],Data[0],Length(Data));
  Dirty:=True
end;

procedure TLogicalDisk.SaveNew(const Path: string);
begin raise EBlockDevice.Create('Logical disks are saved through BIO') end;

procedure TLogicalDisk.Disconnect;
begin
  { Readers may still pin the frozen image after its owner has stopped. }
  Writer:=nil
end;

function TLogicalDisk.Sync: Cardinal;
begin
  if not Dirty then Exit(K_ok);
  if Writer=nil then Exit(K_not_ready);
  Result:=Writer.Seek(0,0);
  if Result=K_ok then Result:=Writer.Write(Data,Length(Data));
  if Result=K_ok then Result:=Writer.Flush;
  if Result=K_ok then Dirty:=False
end;

function TExBIO.PublishDisk(const Name: string; Sectors: Integer): Cardinal;
var D: TLogicalDisk;
begin
  if not FOpen or not FWrite or not Shared.Writer or (Shared.Handle=0) then Exit(K_bad_desc);
  if Live<>nil then Exit(K_busy);
  if (Sectors<48) or (Sectors mod 8<>0) then Exit(K_bad_parm);
  if Sectors>MaxFileBytes div xdSectorSize then Exit(K_too_large);
  if Shared.Size>Sectors*xdSectorSize then Exit(K_bad_fsys);
  D:=TLogicalDisk.Create;
  Live:=D;
  SetLength(D.Data,Sectors*xdSectorSize);
  if Shared.Size>0 then Move(Shared.Data[0],D.Data[0],Shared.Size);
  D.Writer:=Self;
  Result:=FFiles.PublishDisk(Name,Live);
  if Result<>K_ok then Live:=nil
end;

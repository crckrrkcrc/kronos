unit ExRpiRam;
{$mode objfpc}{$H+}
interface
uses osBlockDevice;

const
  { QEMU loads the byte count independently of the untrusted XD header. }
  LengthAddress = $08000000;
  ImageAddress = LengthAddress+$200;

function OpenRamXD1: IBlockDevice;


implementation
uses SysUtils;

const
  MaxImageBytes = 64*1024*1024;

type
  TRamXD = class(TInterfacedObject,IBlockDevice)
  private
    SizeBytes: LongWord;
  public
    function GetSize: Int64;
    procedure ReadAt(Offset: Int64; var Buf; Count: Integer);
    procedure Reserve(Page: Cardinal; const Original: TBytes);
    procedure WriteSectors(Page: Cardinal; First,Count: Integer; const Buf);
    procedure Replace(const Image: TBytes);
    procedure SaveNew(const Path: string);
  end;

function OpenRamXD1: IBlockDevice;
var Size: LongWord;
    Disk: TRamXD;
begin
  Size := PLongWord(LengthAddress)^;
  if (Size=0) or (Size>MaxImageBytes) or (Size mod 512<>0) then
    raise EBlockDevice.Create('Invalid XD1 RAM size');
  Disk := TRamXD.Create;
  Disk.SizeBytes := Size;
  Result := Disk;
end;

function TRamXD.GetSize: Int64;
begin
  Result := SizeBytes;
end;

procedure TRamXD.ReadAt(Offset: Int64; var Buf; Count: Integer);
begin
  if (Offset<0) or (Count<1) or (Count>PageBytes-Offset mod PageBytes) or
     (Offset>GetSize-Count) then raise EBlockDevice.Create('Invalid XD1 RAM read');
  Move(PByte(ImageAddress)[PtrUInt(Offset)],Buf,Count);
end;

procedure TRamXD.Reserve(Page: Cardinal; const Original: TBytes);
begin
  raise EBlockDevice.Create('Read-only XD1 RAM');
end;

procedure TRamXD.WriteSectors(Page: Cardinal; First,Count: Integer; const Buf);
begin
  raise EBlockDevice.Create('Read-only XD1 RAM');
end;

procedure TRamXD.Replace(const Image: TBytes);
begin
  raise EBlockDevice.Create('Read-only XD1 RAM');
end;

procedure TRamXD.SaveNew(const Path: string);
begin
  raise EBlockDevice.Create('XD1 RAM has no image path');
end;


end.

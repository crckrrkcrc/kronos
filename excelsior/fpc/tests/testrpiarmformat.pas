program TestRpiArmFormat;
{$mode objfpc}{$H+}
uses SysUtils, Classes, ExArmFormat, ExCodeFormat, ExCodeTypes;

const
  { Dispatcher indices are deliberately sparse, and the same two modules
    occupy different indices in a second kernel. }
  First: array[0..1] of TArmBinding = (
    (Name:'@BIO'; Stamp:$EA010203; Slot:843),
    (Name:'Fonts:sys.graph.Fonts.m'; Stamp:7; Slot:129));
  Second: array[0..1] of TArmBinding = (
    (Name:'@BIO'; Stamp:$EA010203; Slot:11),
    (Name:'Fonts:sys.graph.Fonts.m'; Stamp:7; Slot:5));

procedure Verify(const Data: TBytes);
var Layout: TArmLayout;
    Image: TCodeModule;
    Buffer: array[0..1] of Cardinal;
begin
  ParseArm(Data,ArmAOT,Layout);
  if (Layout.Name<>'Probe') or (Layout.Stamp<>$FEEFC000) or
     (Length(Layout.Imports)<>2) or (Layout.Header^.ImageSize<>SizeOf(Buffer)) then
    raise Exception.Create('unexpected module');
  if (ResolveArmImport(First,Layout.Imports[0])<>129) or
     (ResolveArmImport(First,Layout.Imports[1])<>843) or
     (ResolveArmImport(Second,Layout.Imports[0])<>5) or
     (ResolveArmImport(Second,Layout.Imports[1])<>11) then
    raise Exception.Create('dependency bound by slot');
  RelocateArm(Data,Layout,PtrUInt(@Buffer));
  if (Buffer[0]<>Cardinal(PtrUInt(@Buffer))+4) or (Buffer[1]<>$E12FFF1E) then
    raise Exception.Create('invalid relocation');
  Image.Data := Data;
  try
    Decode(Image,False,True);
  except
    on E: ECodeFormat do
      if Pos('version or CPU',E.Message)>0 then Exit else raise;
  end;
  raise Exception.Create('ARM module accepted by Kronos loader');
end;

var Stream: TFileStream;
    Data: TBytes;
    Error: string;
begin
  Stream := TFileStream.Create(ParamStr(1),fmOpenRead);
  try
    SetLength(Data,Stream.Size);
    if Length(Data)>0 then Stream.ReadBuffer(Data[0],Length(Data));
  finally
    Stream.Free;
  end;
  Error := '';
  try
    Verify(Data);
  except
    on E: EArmFormat do Error := E.Message;
  end;
  if Error<>ParamStr(2) then
    raise Exception.Create(ParamStr(1)+' expected "'+ParamStr(2)+'", got "'+Error+'"');
end.

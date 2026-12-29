program TestRpiLibFormat;
{$mode objfpc}{$H+}{$B-}
uses SysUtils, Classes, ExArmFormat, ExArmBindings, ExArmLibFormat;

var Data: TBytes;
    Layout: TArmLayout;
    Initial,Reordered: TLibraryDirectory;
    Stream: TFileStream;
    First,Second,After,I,J: Integer;
    Saved: TBytes;

function MemberEnd(Pos: Integer): Integer;
var Items: TArmImports;
    Count: Integer;
begin
  Count := PInteger(@Data[Pos+4])^;
  Inc(Pos,8);
  ReadArmImports(Data,Pos,Layout.RelocOffset,1,Items);
  ReadArmImports(Data,Pos,Layout.RelocOffset,Count,Items);
  Result := Pos;
end;

{ Exercise the directory parser after the outer package has been checked.
  A valid file checksum is not enough to authorize a different service. }
procedure Reject(Pos: Integer; Value: Cardinal);
var Previous: Cardinal;
    Members: TLibraryDirectory;
begin
  Previous := PCardinal(@Data[Pos])^;
  PCardinal(@Data[Pos])^ := Value;
  try
    try
      BindLibrary(Data,Layout,Members);
    except
      on E: EArmFormat do Exit;
    end;
    raise Exception.CreateFmt('accepted bad library word at %d',[Pos]);
  finally
    PCardinal(@Data[Pos])^ := Previous;
  end;
end;

begin
  Stream := TFileStream.Create(ParamStr(1),fmOpenRead);
  try
    SetLength(Data,Stream.Size);
    Stream.ReadBuffer(Data[0],Length(Data));
  finally
    Stream.Free;
  end;
  ParseArm(Data,ArmLibrary,Layout);
  BindLibrary(Data,Layout,Initial);
  if Layout.Header^.ImageSize<=$100000 then raise Exception.Create('small library');
  First := Layout.MetaOffset+4;
  Second := MemberEnd(First);
  After := MemberEnd(Second);
  Reject(Layout.MetaOffset,0);
  Reject(First,Layout.Header^.TextSize);
  Reject(First,3);
  Reject(First+4,High(Cardinal));
  Reject(First+8,PCardinal(@Data[First+8])^ xor 1);
  Reject(First+12,0);
  { Repeating an entire valid export must fail before publication. }
  Saved := Copy(Data,First,After-First);
  Move(Saved[0],Data[Second],Second-First);
  try
    try
      BindLibrary(Data,Layout,Reordered);
      raise Exception.Create('accepted duplicate export');
    except
      on E: EArmFormat do ;
    end;
  finally
    Move(Saved[0],Data[First],Length(Saved));
  end;
  Move(Saved[Second-First],Data[First],After-Second);
  Move(Saved[0],Data[First+After-Second],Second-First);
  BindLibrary(Data,Layout,Reordered);
  for I in ArmLibrarySlots do
  begin
    if not Initial[I].Bound or (Initial[I].Offset<>Reordered[I].Offset) or
       (Length(Initial[I].Imports)<>Length(Reordered[I].Imports)) then
      raise Exception.Create('slot order affected export resolution');
    for J:=0 to High(Initial[I].Imports) do
      if Initial[I].Imports[J].Target<>Reordered[I].Imports[J].Target then
        raise Exception.Create('slot order affected import resolution');
  end;
end.

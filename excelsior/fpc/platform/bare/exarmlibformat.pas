unit ExArmLibFormat;
{$mode objfpc}{$H+}{$B-}
interface
uses SysUtils, ExCodeTypes, ExArmFormat;

type
  TLibraryModule = record
    Bound: Boolean;
    Offset: Cardinal;
    Imports: array of TCodeImport;
  end;
  TLibraryDirectory = array of TLibraryModule;

procedure BindLibrary(const Data: TBytes; const Layout: TArmLayout; out Members: TLibraryDirectory);

implementation
uses ExArmBindings;

{ The kernel owns the module interfaces. The package supplies the shared
  user code, its entry offsets and the ordered import names for each body. }
{$I exlibexports.inc}

procedure BindLibrary(const Data: TBytes; const Layout: TArmLayout; out Members: TLibraryDirectory);
var Pos,Limit,I,J,Slot,Target,Index,Count: Integer;
    Offset,Amount: Cardinal;
    Exported,Imports: TArmImports;
    Expected: array of Integer;
    Required,Used: array of Boolean;

  procedure Invalid;
  begin
    raise EArmFormat.Create('invalid exuserlib.cod directory');
  end;

  function NextWord: Cardinal;
  begin
    if Limit-Pos<4 then Invalid;
    Result := PCardinal(@Data[Pos])^;
    Inc(Pos,4);
  end;

begin
  if (Layout.Name<>'exuserlib') or (Layout.Header^.Entry<>0) then Invalid;
  Pos := Layout.MetaOffset;
  Limit := Layout.RelocOffset;
  if NextWord<>LibraryExports then Invalid;
  SetLength(Members,ArmSlotCount);
  SetLength(Expected,ArmSlotCount);
  SetLength(Required,ArmSlotCount);
  SetLength(Used,ArmSlotCount);
  { The generated graph stores slot, count and the ordered target slots.
    None of these build-local numbers are read from the SD card. }
  Index := 0;
  while Index<Length(LibraryLinks) do
  begin
    Slot := LibraryLinks[Index];
    Expected[Slot] := Index+1;
    Inc(Index,2+LibraryLinks[Index+1]);
  end;
  for I:=0 to High(Layout.Imports) do
  begin
    Slot := ResolveArmImport(ArmBindings,Layout.Imports[I]);
    if (Expected[Slot]<>0) or Required[Slot] then Invalid;
    Required[Slot] := True;
  end;
  for I:=1 to LibraryExports do
  begin
    Offset := NextWord;
    if (Offset and 3<>0) or (Offset>=Layout.Header^.TextSize) then Invalid;
    Amount := NextWord;
    if Amount>255 then Invalid;
    Count := Amount;
    ReadArmImports(Data,Pos,Limit,1,Exported);
    Slot := ResolveArmImport(ArmBindings,Exported[0]);
    Index := Expected[Slot];
    if (Index=0) or Members[Slot].Bound or (Count<>LibraryLinks[Index]) then Invalid;
    Members[Slot].Bound := True;
    Members[Slot].Offset := Offset;
    ReadArmImports(Data,Pos,Limit,Count,Imports);
    SetLength(Members[Slot].Imports,Count);
    for J:=0 to Count-1 do
    begin
      Target := ResolveArmImport(ArmBindings,Imports[J]);
      if Target<>LibraryLinks[Index+1+J] then Invalid;
      Members[Slot].Imports[J].Name := Imports[J].Name;
      Members[Slot].Imports[J].Stamp := Imports[J].Stamp;
      Members[Slot].Imports[J].Target := Target;
      if Expected[Target]=0 then
      begin
        if not Required[Target] then Invalid;
        Used[Target] := True;
      end;
    end;
  end;
  if Pos<>Limit then Invalid;
  for I:=0 to High(Required) do if Required[I]<>Used[I] then Invalid;
end;

end.

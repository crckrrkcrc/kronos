{$I exuserlegacytext.inc}

const Slots = 991;

function NameSlot(const Key: TGuestText): Integer;
var Sum,J: Integer;
begin
  Sum := 0;
  for J := 0 to Key.Size-1 do
    Inc(Sum,Ord(Key.Data[J])+Ord(Odd(Ord(Key.Data[J])*J)));
  Result := KronosDivide((Sum shl 3) xor (Sum shr 5),Slots,kdMod);
end;

function SameName(const Key,Other: TGuestText): Boolean;
var I: Integer;
begin
  if Key.Size<>Other.Size then Exit(False);
  for I := 0 to Key.Size-1 do
    if Key.Data[I]<>Other.Data[I] then Exit(False);
  Result := True;
end;

procedure RunLegacy(var PC: Integer; const D: TDirectContext);
const
  GuestNil = $7FFFFF80;
  Capacity = 742;
var Base,Obj,Tag,Slot,J,Probe,Candidate,Count: Integer;
    Key,Other: TGuestText;

  { The four Model.d variants store the tag in the low byte of Info
    and a 16-byte name after the eleven-word union. }
  function ObjectName(Address: Integer): TGuestText;
  begin
    if (Address<=0) or (Address>D.Limit-15) then D.Trap(2);
    Result := GuestText(D,Address+11,15,False);
  end;

begin
  { Prepare reserves one count and 991 zero-filled slots after the twelve
    legacy globals. Zero is internal, callers still receive the MX NIL. }
  if (D.GlobalBase<=0) or (D.GlobalBase>D.Limit-12-Slots-1) then D.Trap(2);
  Base := D.GlobalBase+12;
  if PC=1 then begin
    D.Argument();
    for J := 0 to Slots do D.MX[Base+J] := 0;
    D.ReturnFrame();
    Exit;
  end;
  if PC=2 then begin
    Obj := D.Argument();
    Key := ObjectName(Obj);
    Tag := D.MX[Obj] and 255;
    Count := D.MX[Base];
    if (Count<0) or (Count>=Capacity) then D.Trap(2);
  end else if PC=3 then begin
    Tag := D.Argument();
    Key := ArgumentText(D);
    { No fixed-size object name can match a longer query. }
    if Key.Size>16 then begin
      D.ResultWord(GuestNil);
      D.ReturnFrame();
      Exit;
    end;
  end else D.Trap(1);

  Slot := NameSlot(Key);
  { A task may have overwritten its table. Stop after one complete probe. }
  for Probe := 1 to Slots do begin
    Candidate := D.MX[Base+1+Slot];
    if Candidate<>0 then Other := ObjectName(Candidate);
    if (Candidate=0) or ((D.MX[Candidate] and 255=Tag) and SameName(Key,Other)) then begin
      if PC=2 then begin
        if Candidate=0 then Inc(D.MX[Base]);
        D.MX[Base+1+Slot] := Obj;
      end else if Candidate=0 then D.ResultWord(GuestNil)
      else D.ResultWord(Candidate);
      D.ReturnFrame();
      Exit;
    end;
    Inc(Slot);
    if Slot=Slots then Slot := 0;
  end;
  D.Trap(2);
end;

{ Legacy copper is embedded in a variable-length file record.
  All offsets beyond a resized segment block change. }
procedure Gap(AtWord,Remove,Insert: Integer);
var I,D: Integer;
begin
  if (AtWord<0) or (AtWord>Used) or (Remove<0) or
     (Remove>Used-AtWord) or (Insert<0) then Bad;
  D:=Insert-Remove;
  if D>Length(P)-Used then Limit;
  if D>0 then
    for I:=Used-1 downto AtWord+Remove do P[I+D]:=P[I]
  else if D<0 then
    for I:=AtWord+Remove to Used-1 do P[I+D]:=P[I];
  Inc(Used,D);
  for I:=0 to Insert-1 do P[AtWord+I]:=0
end;

procedure ResizeCopper(CountPos,NewCount: Integer);
var OldCount: Integer;
begin
  if (CountPos<0) or (CountPos>=Used) or (Cardinal(NewCount)>Length(P) div 3) then Bad;
  OldCount:=P[CountPos];
  PCBSkip(CountPos+1,OldCount,3);
  if NewCount>OldCount then Gap(CountPos+1+OldCount*3,0,(NewCount-OldCount)*3)
  else Gap(CountPos+1+NewCount*3,(OldCount-NewCount)*3,0);
  P[CountPos]:=NewCount;
  PCBIndex
end;

function PackageFor(Name:PAnsiChar):Integer;
var I:Integer;
    FileName:TBoardPath;
begin
  for I:=0 to PackagesCount-1 do
    if Matches(@Packages[I].Name,Name) then Exit(I);
  if Name^=#0 then ChainError('Missing package.');
  PathOf(Name,'.pkg',FileName);
  ReadPartFile(@FileName);
  Result:=PackagesCount;
  ReadPackage;
  if (Cursor<>EndOfData) or not Matches(@Packages[Result].Name,Name) then Bad
end;

function FindChip(Name,Kind:PAnsiChar):Integer;
var I,K:Integer;
begin
  for I:=0 to PartsCount-1 do
    if Matches(Name,@Parts[I].Code) then begin
      if (Kind^<>#0) and not Matches(Kind,@Packages[Parts[I].PackageNo].Name) then
        ChainError('Duplicate chip name.');
      Exit(I)
    end;
  if PartsCount=MaxParts then Limit;
  K:=PackageFor(Kind);
  if Packages[K].Count>MaxContacts-PinCount then Limit;
  Result:=PartsCount;
  with Parts[Result] do begin
    PackageNo:=K; First:=PinCount+1; X:=0; Y:=0; R:=-1;
    LabelCopy(@Code,Name); Mark[0]:=#0;
    for I:=1 to Packages[K].Count do begin
      Inc(PinCount);
      Contacts[PinCount].Part:=PartsCount;
      AddContact(PinCount,FreeWire)
    end
  end;
  Inc(PartsCount);
  Text(' ***  Created new chip: '); Field(Name); Text(#13#10)
end;

function FindNet(Name:PAnsiChar):Integer;
var I:Integer;
begin
  for I:=1 to WiresCount-1 do if Matches(@Wires[I].Name,Name) then Exit(I);
  if WiresCount=MaxWires then Limit;
  Result:=WiresCount; Inc(WiresCount);
  InitWire(Result,Name,0);
  Text(' ***  Created new signal: '); Field(Name); Text(#13#10)
end;

procedure SetDimensions(X,Y:Integer);
begin
  if (X>32767) or (Y>32767) then Limit;
  BoardW:=X; BoardH:=Y
end;

procedure SetLocation(Id,X,Y,Rotation,Cost:Integer);
begin
  if (X<0) or (Y<0) then Exit;
  if (X>32767) or (Y>32767) or (Rotation>3) then ChainError('Illegal coordinates.');
  Parts[Id].X:=X; Parts[Id].Y:=Y; Parts[Id].R:=Rotation;
  RebuildPads:=True
end;

procedure ConnectPin(Id,Pin,Net:Integer);
var I,J:Integer;
    S:array[0..6] of AnsiChar;
begin
  I:=High(S); S[I]:=#0;
  Inc(Pin);
  repeat
    Dec(I); S[I]:=Chr(48+(Pin-Pin div 10*10)); Pin:=Pin div 10
  until Pin=0;
  with Packages[Parts[Id].PackageNo] do
    for J:=0 to Count-1 do if Matches(@S[I],@Pads[PadBase+J].Pin) then begin
      AssignWire(Parts[Id].First+J,Net); Exit
    end;
  ChainError('Unknown pin.')
end;

procedure LoadBoard;
begin
  PathOf(Stem,'.pwb',Path);
  LoadPwb(@Path)
end;

procedure SaveBoard;
begin
  PathOf(Stem,'.pwb',Path);
  WritePwb(@Path)
end;

function Metric(N:Integer):Integer;
begin
  Result:=N*25000 div 960
end;

procedure ShowBoard;
var I,J,No:Integer;
begin
  Text(': '); Digits(Metric(BoardW)); Text(' '); Digits(Metric(BoardH)); NL;
  for I:=0 to PartsCount-1 do with Parts[I] do begin
    Field(@Code,15); Text(' - '); Field(@Packages[PackageNo].Name,15,True);
    Text(' : '); Digits(Metric(X)); Text(' '); Digits(Metric(Y)); Text(' '); Digits(R); NL;
    for J:=0 to Packages[PackageNo].Count-1 do begin
      if (J>0) and (J and 3=0) then NL;
      No:=First+J;
      Field(@Pads[PinTemplate(No)].Pin,3); Text('-');
      Field(@Wires[Contacts[No].Wire].Name,15,True)
    end;
    if Packages[PackageNo].Count>0 then NL;
    Text(';'#10)
  end;
  Text('$'#10)
end;

procedure ShowNets;
var I,J,Pin:Integer;
begin
  for I:=1 to WiresCount-1 do begin
    Field(@Wires[I].Name); NL;
    J:=0; Pin:=Wires[I].Head;
    while Pin<>0 do begin
      if J=4 then begin NL; J:=0 end;
      if J=0 then Text('        ');
      Field(@Pads[PinTemplate(Pin)].Pin,4); Text(' ');
      Field(@Parts[Contacts[Pin].Part].Code,14,True);
      Pin:=Contacts[Pin].Next; Inc(J)
    end;
    if J>0 then NL;
    Text('--------------------------------------------------------------------'#10)
  end
end;
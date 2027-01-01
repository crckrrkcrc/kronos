program UsrPkc;
{$I usrmxobject.inc}

var
  Pattern: PAnsiChar;
  Size: Integer;
  Cancelled: Boolean;
  Imports: array[0..MaxRefs-1] of Integer;

  { Module names contain letters, underscores and digits. Treat '*' as
    repetition of the preceding atom and '.' as an arbitrary character. }
  function Accept(Name: PAnsiChar): Boolean;
  var Here,Next: array[0..80] of Boolean;
      I,J,N: Integer;
      C: AnsiChar;
      Many: Boolean;
  begin
    if Pattern=nil then Exit(True);
    N:=Span(Name); I:=0;
    for J:=0 to N do Here[J]:=Pattern[0]<>'^';
    Here[0]:=True;
    if Pattern[0]='^' then Inc(I);
    while Pattern[I]<>#0 do begin
      C:=Pattern[I]; Inc(I);
      if (C='$') and (Pattern[I]=#0) then Exit(Here[N]);
      if C='\' then begin
        if Pattern[I]=#0 then StdIO.Fail('Invalid pattern');
        C:=Pattern[I]; Inc(I)
      end;
      Many:=Pattern[I]='*';
      if Many then Inc(I);
      Next[0]:=Many and Here[0];
      for J:=1 to N do begin
        Next[J]:=(Many and Here[J]) or
          (((C='.') or (Name[J-1]=C)) and (Here[J-1] or (Many and Next[J-1])))
      end;
      for J:=0 to N do Here[J]:=Next[J]
    end;
    for J:=0 to N do if Here[J] then Exit(True);
    Result:=False
  end;

  procedure Append(Index: Integer);
  var At,LengthWords,First,N,I,Key: Integer;
      Id: PAnsiChar;
  begin
    if Cancelled or (Items[Index].Base<>0) then Exit;
    Items[Index].Base:=-1;
    Id:=@Items[Index].Name;
    if not Accept(Id) then Exit;
    LengthWords:=Load(Id);
    if LengthWords<0 then Exit;
    if Ask then begin
      if not Confirm(Id,12) then Exit
    end else if Verbose then begin Print(Id); Print(#10) end;
    if Code[11]<>0 then begin
      Print('"'); Print(Id); Print('" is already packed codfile; Quit/Truncate/Pack?');
      repeat
        Key:=BIO.CopyOp(cmReadKey,1,nil);
        if Key<0 then BIO.CopyOp(cmStop,1,nil)
      until Key in [80,81,84,112,113,116];
      StdIO.WriteString(@Key,1); Print(#10);
      if Key in [81,113] then begin Cancelled:=True; Exit end;
      if Key in [84,116] then LengthWords:=Code[11]
    end;
    Code[11]:=LengthWords;
    At:=16+Code[3]+Code[4]+2*Code[10];
    N:=Code[8]-1; First:=NRefs;
    if First+N>MaxRefs then Invalid;
    for I:=1 to N do begin
      Imports[NRefs]:=Locate(Import(At,LengthWords)); Inc(NRefs)
    end;
    Put(@Code,4*LengthWords);
    for I:=N-1 downto 0 do Append(Imports[First+I])
  end;

begin
  if (tskArgs.WordCount=0) or tskArgs.HasFlag('-','h') then begin
    Print('usage:'#10'  pkc [-qv] module_name [pattern] [path] [out]'#10+
          '    path   :  BIN=path_specification'#10'    out    :  out=out_file_name'#10+
          '  -q   no query'#10'  -v   no verbose'#10);
    Exit
  end;
  SearchPath(True);
  Ask:=not tskArgs.HasFlag('-','q');
  Verbose:=not tskArgs.HasFlag('-','v');
  if tskArgs.ArgumentValue('out',Pattern,Size) then begin
    if Cardinal(Size)>High(Destination) then StdIO.Fail('path too long');
    CopyBytes(Pattern,@Destination,Size);
    Destination[Size]:=#0
  end else WithSuffix(tskArgs.WordAt(0),'.cod',Destination);
  Pattern:=tskArgs.WordAt(1);
  NItems:=0; NRefs:=0; Cancelled:=False;
  CheckIO(Stream(lgCreate,0,PAnsiChar('')),@Destination);
  Append(Locate(tskArgs.WordAt(0)));
  OutputBytes:=Stream(lgSize);
  if Cancelled or (OutputBytes=0) then begin CheckIO(Stream(lgClose),@Destination); Exit end;
  CheckIO(Stream(lgPublish,0,@Destination),@Destination);
  if Verbose then begin Print('"'); Print(@Destination); Print('" '); Number(OutputBytes); Print(' bytes'#10) end
end;

begin
  Run
end.

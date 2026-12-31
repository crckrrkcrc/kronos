{ Legacy text technology files. Save and restore share table order and
  widths; output is measured before the destination is staged. }
procedure Technology(Saving: Boolean);
var TPath: TBoardPath; Buffer: array[0..1023] of Integer;
    I,J,Position,N,Pass: Integer; Token: array[0..32] of AnsiChar;
    A: TBoardPath;

  procedure Next;
  var K: Integer;
  begin
    repeat
      while (Position<N) and (PByte(@Buffer)[Position]<=32) do Inc(Position);
      K:=0;
      while (Position<N) and (PByte(@Buffer)[Position]>32) do begin
        if K=High(Token) then Bad;
        Token[K]:=PAnsiChar(@Buffer)[Position]; Inc(K); Inc(Position)
      end;
      Token[K]:=#0;
      if not Matches(@Token,'--') then Exit;
      while (Position<N) and not (PByte(@Buffer)[Position] in [10,13,30]) do Inc(Position)
    until False
  end;

  procedure Item(var V: Integer; Width: Integer);
  var D: array[0..12] of AnsiChar; L,Q,Sign: Integer;
  begin
    if not Saving then begin
      Next; Q:=0; Sign:=1; V:=0;
      if Token[0]='-' then begin Inc(Q); Sign:=-1 end;
      if Token[Q]=#0 then Bad;
      while Token[Q]<>#0 do begin
        if (V>10000000) or not (Token[Q] in ['0'..'9']) then Bad;
        V:=V*10+Ord(Token[Q])-48; Inc(Q)
      end;
      V:=V*Sign;
      Exit
    end;
    L:=Length(D);
    Q:=Abs(V);
    repeat
      Dec(L); D[L]:=Chr(48+Q-(Q div 10)*10); Q:=Q div 10
    until Q=0;
    if V<0 then begin Dec(L); D[L]:='-' end;
    while Length(D)-L<Width do begin Dec(L); D[L]:=' ' end;
    while L<Length(D) do begin EmitByte(Ord(D[L])); Inc(L) end
  end;

  procedure Expect(S: PAnsiChar);
  begin
    if not Matches(@Token,S) then Bad
  end;

  procedure Block(Section: Integer);
  var I,Id: Integer;
  begin
    case Section of
      0: if Saving then EmitString('Pins'#10'-- diameter0 diameter1'#10) else Expect('Pins');
      1: if Saving then EmitString(#10'Tracks'#10'-- diameter offsetX offsetY'#10) else Expect('Tracks');
      2: if Saving then EmitString(#10'Vias'#10'-- type dril offsetX offsetY'#10) else Expect('Vias')
    end;
    for I:=0 to 15 do begin
      Id:=I;
      Item(Id,2);
      if Id<>I then Bad;
      case Section of
        0: begin Item(Outer[I],10); Item(Inner[I],10) end;
        1: begin Item(Tracks[I],9); Item(MoveX[I],10); Item(MoveY[I],10) end;
        2: begin Item(ToolType[I],5); Item(Drill[I],5); Item(OffX[I],10); Item(OffY[I],10) end
      end;
      if Saving then EmitByte(10)
    end
  end;

  procedure Parameter(Key: PAnsiChar; var V: Integer);
  begin
    if Saving then EmitString(Key);
    Item(V,5);
    if Saving then EmitByte(10)
  end;

begin
  PathOf(Stem,'.technology',TPath);
  if Saving then begin
    for Pass:=1 to 2 do begin
      if Pass=1 then BeginFile(@TPath,-1) else BeginFile(@TPath,ByteCount);
      for I:=0 to 2 do Block(I);
      Parameter(#10'RouterMode ',Routing);
      EmitString('RoutGrid   '); Item(GridX,5); Item(GridY,6); EmitByte(10);
      Parameter('ViasGrid   ',DrillGrid);
      Parameter('Clearance  ',Clearance);
      Parameter('Resist     ',Resist)
    end;
    EndFile
  end else begin
    A[0]:=#0;
    if Ask('Имя файла с описанием технологии: ',A) then PathOf(@A,'.technology',TPath);
    N:=UsrFileIO.FileSize(@TPath,SizeOf(Buffer));
    ReadAt(@TPath,0,@Buffer,N); Position:=0;
    repeat
      Next;
      if Token[0]=#0 then Break;
      if Matches(@Token,'Pins') then Block(0)
      else if Matches(@Token,'Tracks') then Block(1)
      else if Matches(@Token,'Vias') then Block(2)
      else if Matches(@Token,'RouterMode') then Item(Routing,5)
      else if Matches(@Token,'RoutGrid') then begin Item(GridX,5); Item(GridY,5) end
      else if Matches(@Token,'ViasGrid') then Item(DrillGrid,5)
      else if Matches(@Token,'Clearance') then Item(Clearance,5)
      else if Matches(@Token,'Resist') then Item(Resist,5)
      else StdIO.Fail('Error in technology file.')
    until False;
    for J:=0 to 15 do
      if (Cardinal(ToolType[J])>15) or (Cardinal(Drill[J])>15) or
         (Cardinal(Tracks[J])>65535) or (Cardinal(Outer[J])>65535) or
         (Cardinal(Inner[J])>65535) then Bad
  end
end;

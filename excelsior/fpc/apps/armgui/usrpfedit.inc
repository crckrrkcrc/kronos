{ Plotter fonts have 256 variable-length glyphs. A segment is stored in
  four bytes (x, y, X, Y). The length on disk is the last index, -1 if empty.
  Widths follow all the segment lists in character-code order. }
procedure EditFont(FullScreen: Boolean);
const
  Capacity=24576;
  MaxStrokes=2048;
  Actions: array[0..8] of PAnsiChar=('Write','Load','Create','Optimize','Source','Duplicate','Quit','Name','Exit');
  Commands: PAnsiChar='wlcosdqne';
type
  TMode=(SelectChar,EditChar,ReadName,WriteName,GridWidth,GridHeight,Quit);
  TDirectory=array[0..255] of Integer;
  TData=array[0..Capacity-1] of Cardinal;
  TWork=array[0..MaxStrokes-1] of Cardinal;
var
  Bits,Scratch: TData;
  Offset,Size,Advance: TDirectory;
  Lines: TWork;
  State: TMode;
  Path: TFileName;
  GridW,GridH,Used,Letter,Source,X,Y,A,B,Pitch,PenWidth,N,K,BoxX,BoxY,NewGrid,Zoom: Integer;
  Down,Dirty,CloseAfter: Boolean;
  MessageText: PAnsiChar;

  procedure EmptyFont(V,Ht: Integer);
  var J: Integer;
  begin
    GridW:=V; GridH:=Ht; Path[0]:=#0;
    for J:=0 to 255 do begin
      Offset[J]:=0; Size[J]:=0; Advance[J]:=GridW
    end;
    Used:=0; Dirty:=False
  end;

  function LoadGlyphs(FileName: PAnsiChar): Boolean;
  var J,L,F,WordCount,Pos: Integer;
  begin
    Result:=False;
    F:=LoadBuffer(FileName,@Scratch,SizeOf(Scratch));
    if (F<2056) or ((F and 3)<>0) then Exit;
    WordCount:=F shr 2;
    if (Scratch[0]<1) or (Scratch[0]>255) or (Scratch[1]<1) or (Scratch[1]>255) then Exit;
    Pos:=2;
    for J:=0 to 255 do begin
      if Pos>=WordCount-256 then Exit;
      L:=Integer(Scratch[Pos]); Inc(Pos);
      if (L< -1) or (L>=MaxStrokes) or (L>=WordCount-256-Pos) then Exit;
      Inc(Pos,L+1)
    end;
    if Pos+256<>WordCount then Exit;
    for J:=0 to 255 do if Scratch[Pos+J]>255 then Exit;
    EmptyFont(Scratch[0],Scratch[1]);
    Pos:=2;
    for J:=0 to 255 do begin
      Size[J]:=Integer(Scratch[Pos])+1; Inc(Pos);
      Offset[J]:=Used;
      for L:=1 to Size[J] do begin
        Bits[Used]:=Scratch[Pos]; Inc(Pos); Inc(Used)
      end
    end;
    for J:=0 to 255 do Advance[J]:=Scratch[Pos+J];
    SetName(Path,FileName); Result:=True
  end;

  function SaveGlyphs(FileName: PAnsiChar): Boolean;
  var J,L,Pos: Integer;
  begin
    Scratch[0]:=GridW; Scratch[1]:=GridH; Pos:=2;
    for J:=0 to 255 do begin
      Scratch[Pos]:=Size[J]-1; Inc(Pos);
      for L:=0 to Size[J]-1 do begin
        Scratch[Pos]:=Bits[Offset[J]+L]; Inc(Pos)
      end
    end;
    for J:=0 to 255 do begin
      Scratch[Pos]:=Advance[J]; Inc(Pos)
    end;
    Result:=WriteBuffer(FileName,@Scratch,Pos*4);
    if Result then begin
      SetName(Path,FileName); Dirty:=False; MessageText:='Written'
    end else MessageText:='File write failed'
  end;

  procedure StartGlyph(Code: Integer);
  var J: Integer;
  begin
    Letter:=Code; X:=0; Y:=0; A:=0; B:=0; Down:=False;
    PenWidth:=Advance[Letter];
    N:=Size[Letter];
    for J:=0 to N-1 do Lines[J]:=Bits[Offset[Letter]+J];
    Zoom:=1;
    while ((Zoom+1)*GridW<=421) and ((Zoom+1)*GridH<=265) and (Zoom<10) do Inc(Zoom);
    Pitch:=Zoom;
    BoxX:=(W-GridW*Pitch) div 2; BoxY:=(H-GridH*Pitch) div 2;
    State:=EditChar
  end;

  function Store(Code: Integer): Boolean;
  var J,Pos,D: Integer;
  begin
    D:=N-Size[Code];
    if Used+D>Capacity-514 then begin MessageText:='Font too large'; Exit(False) end;
    Pos:=Offset[Code];
    if D>0 then
      for J:=Used-1 downto Pos+Size[Code] do Bits[J+D]:=Bits[J]
    else if D<0 then
      for J:=Pos+Size[Code] to Used-1 do Bits[J+D]:=Bits[J];
    for J:=0 to N-1 do Bits[Pos+J]:=Lines[J];
    for J:=Code+1 to 255 do Inc(Offset[J],D);
    Size[Code]:=N;
    Advance[Code]:=PenWidth;
    Inc(Used,D); Dirty:=True; Result:=True
  end;

  procedure DeleteStroke(J: Integer);
  var L: Integer;
  begin
    for L:=J+1 to N-1 do Lines[L-1]:=Lines[L];
    Dec(N)
  end;

  function Segment(U,V,P,Q: Integer): Cardinal;
  begin
    Result:=U or (V shl 8) or (P shl 16) or (Q shl 24)
  end;

  procedure Plot;
  var J: Integer; S: Cardinal;
  begin
    if Down and ((A<>X) or (B<>Y)) then begin
      S:=Segment(A,B,X,Y);
      for J:=0 to N-1 do
        if (Lines[J]=S) or (Lines[J]=Segment(X,Y,A,B)) then begin
          DeleteStroke(J); A:=X; B:=Y; Exit
        end;
      if N=MaxStrokes then begin MessageText:='Character full'; Exit end;
      Lines[N]:=S; Inc(N)
    end;
    A:=X; B:=Y
  end;

  { Orient each connected chain to minimize pen-up travel. }
  procedure Optimize;
  var J,L,Next,I: Integer;
      C,T,Start,Stop: Cardinal;
  begin
    for J:=0 to 255 do begin
      Next:=Offset[J];
      for L:=Next to Next+Size[J]-1 do begin
        if L>Next then begin
          Stop:=Bits[L-1] shr 16;
          for I:=L to Next+Size[J]-1 do begin
            C:=Bits[I]; Start:=C and $FFFF;
            if C shr 16=Stop then C:=(C shr 16) or (C shl 16)
            else if Start<>Stop then Continue;
            T:=Bits[L]; Bits[I]:=T; Bits[L]:=C;
            Break
          end
        end
      end
    end;
    Dirty:=True; MessageText:='Optimized'
  end;

  procedure DrawGlyph(Code,Left,Bottom,S: Integer);
  var J: Integer; L: Cardinal;
  begin
    for J:=0 to Size[Code]-1 do begin
      L:=Bits[Offset[Code]+J];
      Stroke(Left+Byte(L)*S,Bottom+Byte(L shr 8)*S,
             Left+Byte(L shr 16)*S,Bottom+Byte(L shr 24)*S,Black)
    end
  end;

  procedure Redraw;
  var J,L,U,V: Integer;
      S: Cardinal;
      Text: array[0..2] of AnsiChar;
  begin
    Bar(0,0,W-1,H-1,Blue);
    if FullScreen then Caption(12,338,White,'Plotter Font Editor V1.31')
    else Caption(12,338,White,'Plotter Font');
    Caption(13,4,White,'Font:'); Caption(51,4,White,@Path);
    if Dirty then Caption(249,4,Yellow,'*');
    Text[1]:=#0;
    if State=EditChar then begin
      Bar(BoxX-4,BoxY-5,BoxX+GridW*Pitch+5,BoxY+GridH*Pitch+5,Black);
      for J:=0 to GridH-1 do for L:=0 to GridW-1 do
        Pixel(BoxX+L*Pitch,BoxY+J*Pitch,Grey);
      if not FullScreen then Stroke(BoxX+PenWidth*Pitch,BoxY,BoxX+PenWidth*Pitch,BoxY+GridH*Pitch,Sky);
      for J:=0 to N-1 do begin
        S:=Lines[J];
        Stroke(BoxX+Byte(S)*Pitch,BoxY+Byte(S shr 8)*Pitch,
               BoxX+Byte(S shr 16)*Pitch,BoxY+Byte(S shr 24)*Pitch,White)
      end;
      U:=BoxX+X*Pitch; V:=BoxY+Y*Pitch;
      if Down then Stroke(U,V,BoxX+A*Pitch,BoxY+B*Pitch,Turquoise);
      Frame(U-2,V-2,U+2,V+2,Scarlet);
      Caption(10,21,White,'Ins Del pen    Space vertex    +/- width    E apply    Esc cancel');
      Text[0]:=Chr(Letter); Caption(319,339,White,@Text)
    end else begin
      for J:=0 to 255 do begin
        U:=20+(J and 15)*18; V:=292-(J shr 4)*17;
        Bevel(U,V,U+17,V+16);
        Text[0]:=Chr(J); Caption(U+5,V+1,Black,@Text);
        if J=Letter then Frame(U,V,U+17,V+16,Yellow)
      end;
      Bevel(330,177,451,325);
      for J:=0 to 8 do begin
        V:=308-16*J;
        Bevel(332,V,449,V+15);
        Caption(334,V+1,Black,Actions[J])
      end;
      Bar(318,39,475,166,Silver); DrawGlyph(Letter,320,40,1);
      if State in [ReadName,WriteName] then begin
        if State=ReadName then FileList('Load *.plf') else FileList('Write *.plf')
      end;
      if State in [GridWidth,GridHeight] then begin
        Bevel(165,165,315,198);
        if State=GridWidth then Caption(170,171,Black,'Grid width:')
        else Caption(170,171,Black,'Grid height:');
        Caption(250,171,Black,@Entry)
      end
    end;
    if MessageText<>nil then Caption(262,4,White,MessageText);
    Present
  end;

  procedure Choose;
  var J: Integer;
  begin
    if Clicked then begin
      if (MouseX>=20) and (MouseX<308) and (MouseY>=37) and (MouseY<309) then begin
        StartGlyph((MouseX-20) div 18+16*((308-MouseY) div 17)); Exit
      end;
      if (MouseX<332) or (MouseX>=450) or (MouseY<180) or (MouseY>323) then Exit;
      K:=Ord(Commands[(323-MouseY) div 16])
    end;
    case K of
      128: Dec(Letter,16);
      129: Inc(Letter,16);
      130: Inc(Letter);
      131: Dec(Letter);
      133: Dec(Letter,15);
      132: Inc(Letter,17);
      134: Dec(Letter,17);
      135: Inc(Letter,15);
      13: StartGlyph(Letter);
      Ord('s'): begin Source:=Letter; MessageText:='Source set' end;
      Ord('d'): begin
        J:=Letter; StartGlyph(Source);
        Store(J);
        State:=SelectChar; Letter:=J
      end;
      Ord('c'): begin State:=GridWidth; EntrySize:=0; Entry[0]:=#0 end;
      Ord('o'): Optimize;
      Ord('l'): begin ChooseFile('.plf',''); State:=ReadName end;
      Ord('w'),Ord('n'),Ord('e'): begin
        ChooseFile('.plf',@Path); State:=WriteName; CloseAfter:=K=Ord('e')
      end;
      Ord('q'),27: State:=Quit
    end;
    Letter:=Letter and 255
  end;

  function Marker(Delta,Cells: Integer): Integer;
  begin
    Result:=0;
    while (Delta>Pitch div 2) and (Result<Cells-1) do begin
      Inc(Result); Dec(Delta,Pitch)
    end
  end;

  procedure Edit;
  begin
    if Clicked or ((Buttons<>0) and ((EventDX<>0) or (EventDY<>0))) then begin
      X:=Marker(MouseX-BoxX,GridW);
      Y:=Marker(MouseY-BoxY,GridH)
    end;
    if Clicked then case Buttons of
      1: Plot;
      2: Down:=True;
      4: Down:=False
    end;
    case K of
      128: Inc(Y);
      129: Dec(Y);
      130: Inc(X);
      131: Dec(X);
      137,2: Down:=True;
      136,3: Down:=False;
      13: begin Down:=not Down; A:=X; B:=Y end;
      32: Plot;
      Ord('+'),Ord('='): if PenWidth<GridW then Inc(PenWidth);
      Ord('-'): if PenWidth>0 then Dec(PenWidth);
      Ord('w'): Store(Letter);
      Ord('e'): if Store(Letter) then State:=SelectChar;
      Ord('q'),27: State:=SelectChar;
      Ord('z'): begin
        if Pitch=Zoom then Pitch:=1 else Pitch:=Zoom;
        BoxX:=(W-GridW*Pitch) div 2; BoxY:=(H-GridH*Pitch) div 2
      end
    end;
    if X<0 then X:=GridW-1 else if X>=GridW then X:=0;
    if Y<0 then Y:=GridH-1 else if Y>=GridH then Y:=0
  end;

  procedure ReadNumber;
  var V,J: Integer;
  begin
    case KeyCode of
      8,136: if EntrySize<>0 then Dec(EntrySize);
      48..57: if EntrySize<3 then begin Entry[EntrySize]:=Chr(KeyCode); Inc(EntrySize) end;
      13: begin
        V:=0;
        for J:=0 to EntrySize-1 do V:=10*V+Ord(Entry[J])-48;
        if Cardinal(V-1)>=255 then Exit;
        if State=GridWidth then begin NewGrid:=V; State:=GridHeight end
        else begin EmptyFont(NewGrid,V); State:=SelectChar end;
        EntrySize:=0
      end
    end;
    Entry[EntrySize]:=#0
  end;

begin
  EmptyFont(16,24); OpenDesktop;
  Letter:=64; Source:=0; State:=SelectChar; MessageText:=nil;
  if tskArgs.WordCount>0 then begin
    SetName(Entry,tskArgs.WordAt(0)); Extension:='.plf';
    if not CompleteName or not LoadGlyphs(@Entry) then MessageText:='Invalid font'
  end;
  repeat
    Redraw;
    if not Input then Break;
    K:=KeyCode;
    if (K>=65) and (K<=90) then Inc(K,32);
    if K<>0 then MessageText:=nil;
    if (K=27) and (State in [GridWidth,GridHeight,ReadName,WriteName]) then State:=SelectChar
    else case State of
      SelectChar: Choose;
      EditChar: Edit;
      GridWidth,GridHeight: ReadNumber;
      ReadName,WriteName: if FileKey(KeyCode) then begin
        if State=ReadName then begin
          if not LoadGlyphs(@Entry) then MessageText:='Invalid font';
          State:=SelectChar
        end else if SaveGlyphs(@Entry) then begin
          if CloseAfter then State:=Quit else State:=SelectChar
        end else State:=SelectChar
      end;
      Quit: Break
    end
  until State=Quit
end;

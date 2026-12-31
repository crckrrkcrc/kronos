{ Menu and the three-button pointer used by the 480 x 360 editors. }
procedure Menu;
const
  Arrow: array[0..11] of Cardinal=(1,6,30,124,508,248,504,1008,2000,3968,1792,512);
  Palette: TGuiPalette=($FF000000,$FFBB7700,$FF008800,$FF888888,
    $FF888888,$FFCC0088,$FF008888,$FFCCCC00,
    $FFDDDDDD,$FFDDBBBB,$FFBBDDBB,$FFDDDDDD,
    $FFBBBBDD,$FFDDBBDD,$FFBBDDDD,$FFDDDDDD);
var
  Icon: TMenuFont;
  Left,Top,K,Focus,OldButtons,GrabX,GrabY,Count: Integer;
  Drag: Boolean;

  procedure MenuRow(Row: Integer; S: PAnsiChar);
  var X,Y: Integer;
  begin
    Y:=Top+Row*10;
    PrintAt(Left+10,Y,2,S);
    if (Focus=Row) and (Row>0) then
      for X:=Left+1 to Left+94 do if X and 3=1 then begin
        Screen.Pixels[Y+2,X]:=Screen.Pixels[Y+2,X] xor 4;
        Screen.Pixels[Y+4,X]:=Screen.Pixels[Y+4,X] xor 4;
        Screen.Pixels[Y+6,X]:=Screen.Pixels[Y+6,X] xor 4;
        Screen.Pixels[Y+8,X]:=Screen.Pixels[Y+8,X] xor 4
      end
  end;

  procedure Redraw;
  var A,B: Integer;
  begin
    Box(0,0,Width-1,Height-1,0);
    Box(Left,Top,Left+95,Top+72,8);
    Box(Left+1,Top+1,Left+94,Top+71,4);
    Box(Left+1,Top+11,Left+94,Top+58,0);
    PrintAt(Left+10,Top,6,'ped');
    MenuRow(1,'help'); MenuRow(2,'read model');
    MenuRow(3,'new model'); MenuRow(4,'tools menu'); MenuRow(5,'cansel');
    for B:=0 to 10 do for A:=0 to 10 do
      if not Odd(Icon.Bits[11+B] shr A) then Screen.Pixels[Top+60+B,Left+4+A]:=0;
    for B:=0 to 11 do for A:=0 to 11 do
      if Odd(Arrow[B] shr A) and (MouseX+A<Width) and (MouseY+B<Height) then
        Screen.Pixels[MouseY+B,MouseX+A]:=Screen.Pixels[MouseY+B,MouseX+A] xor 8;
    Present
  end;

  procedure Message(S: PAnsiChar);
  begin
    Box(0,0,Width-1,15,0); PrintAt(10,0,8,S);
    Present; Input
  end;

  procedure Choose;
  begin
    case Focus of
      1: Message('Select read model to open a board.');
      2,3: if ReadLine('model name',Line,True) and (Line[0]<>#0) then begin
        if Focus=2 then LoadBoard(@Line)
        else begin
          CopyName(@Name,@Line);
          Nodes:=0; UsedWords:=0;
          Root:=Obj[AddNode(TypeTag,@Name)];
          BoardWidth:=4800; BoardHeight:=9600;
          W[Root+5]:=BoardWidth; W[Root+6]:=BoardHeight;
          CursorX:=2400; CursorY:=4800; WindowX:=CursorX; WindowY:=CursorY;
          Selected:=-1; Zoom:=2; Loaded:=True
        end;
        Editor;
        if not Quit then begin
          PrintAt(0,0,8,'Write model?  y/n'); Present;
          if Input in [Ord('y'),Ord('Y')] then
            if ReadLine('model name',Line,True) then SaveBoard(@Line,False)
        end
      end;
      4: begin
        if ReadLine('track tool',Line,True) and (Line[0] in ['1'..'9']) then Tool:=Ord(Line[0])-48;
        if ReadLine('via tool',Line,True) and (Line[0] in ['1'..'9']) then PinTool:=Ord(Line[0])-48
      end;
      5: begin
        Box(0,0,Width-1,15,0); PrintAt(10,0,8,'Cansel !!!  Are you sure ?'); Present;
        if Input in [Ord('y'),Ord('Y'),13] then Quit:=True
      end
    end
  end;

begin
  Screen.Palette:=Palette;
  if FileSize('ped_c.bmf',SizeOf(Font))<16+256*10*4 then Bad;
  ReadAt('ped_c.bmf',0,@Font,16+256*10*4);
  if (Font.Width<>6) or (Font.Height<>10) then Bad;
  if FileSize('ped_signs.bmf',SizeOf(Icon))<16+22*4 then Bad;
  ReadAt('ped_signs.bmf',0,@Icon,16+22*4);
  if (Icon.Width<>11) or (Icon.Height<>11) then Bad;
  Left:=128; Top:=100; Focus:=0; MouseX:=0; MouseY:=0;
  Buttons:=0; Drag:=False; OldButtons:=0;
  repeat
    Redraw; K:=Input;
    case K of
      128: if Focus>1 then Dec(Focus) else Focus:=5;
      129: if Focus<5 then Inc(Focus) else Focus:=1;
      13,10,32: Choose;
      27: begin Focus:=5; Choose end;
      256,257: begin
        if (Buttons=0) then Drag:=False;
        if Drag then begin
          Left:=MouseX-GrabX; Top:=MouseY-GrabY;
          if Left<0 then Left:=0 else if Left>Width-96 then Left:=Width-96;
          if Top<0 then Top:=0 else if Top>Height-73 then Top:=Height-73
        end else if (MouseX>=Left) and (MouseX<Left+96) and
                    (MouseY>=Top) and (MouseY<Top+73) then begin
          Count:=(MouseY-Top) div 10;
          if Count<6 then Focus:=Count;
          if (OldButtons=0) and (Buttons<>0) then
            if Count<6 then Choose
            else begin GrabX:=MouseX-Left; GrabY:=MouseY-Top; Drag:=True end
        end;
        OldButtons:=Buttons
      end
    end
  until Quit
end;

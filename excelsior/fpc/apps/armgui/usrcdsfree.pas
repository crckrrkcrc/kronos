program UsrCdsFree;
{$mode objfpc}{$H+}{$B-}{$J-}
uses ExArmGui, Terminal, StdIO, BIO, UsrFileIO;

{ users/cds/cds/t.m with the archived legacy_cds.py menu adaptation.
  Show free areas in the window system's own word allocator. }
const
  ScreenW=480; ScreenH=360;
  PageWords=4096;
  HeaderWords=6;
  { libWindows.wnd_rec, including the two-word job descriptor. }
  DescriptorWords=21;
  Colours: TGuiPalette=(
    $FF000000,$FF444444,$FF888888,$FFCCCCCC,
    $FFCC0000,$FFCC4488,$FFCC0088,$FFCC00CC,
    $FF00CC00,$FF88CC88,$FF00CC88,$FF00CCCC,
    $FFCCCC00,$FFCC8844,$FF8888CC,$FF8844CC);
type
  TDisplay=record
    Palette: TGuiPalette;
    Data: array[0..ScreenH-1,0..ScreenW-1] of Byte
  end;
  TCharMap=packed record
    W,H,Base,Proportions: Integer;
    Bits: array[0..4351] of Cardinal;
    end;
  THeapState=record
    Free: array[0..3] of Integer;
    Used: Integer
  end;

{ libHeap.Alloc_tg adds full pages, then splits off the allocated block.
  None of the four permanent objects has been released when t.m calls
  show_mem. The message's own allocations come after that enumeration. }
procedure Obtain(var Heap: THeapState; Words: Integer);
var I,J: Integer;
begin
  J:=-1;
  for I:=0 to Heap.Used-1 do
    if (Heap.Free[I]=Words) or (Heap.Free[I]>Words+HeaderWords) then
      if (J<0) or (Heap.Free[I]<Heap.Free[J]) then J:=I;
  if J<0 then begin
    if Heap.Used=Length(Heap.Free) then StdIO.Fail('Memory overflow.');
    J:=Heap.Used;
    Inc(Heap.Used);
    Heap.Free[J]:=((Words+HeaderWords+PageWords-1) and not (PageWords-1))-HeaderWords
  end;
  if Heap.Free[J]=Words then Heap.Free[J]:=0
  else Dec(Heap.Free[J],Words+HeaderWords)
end;

procedure Load(var Heap: THeapState; Path: PAnsiChar; out F: TCharMap);
var Bytes,I: Integer;
begin
  Bytes:=FileSize(Path,SizeOf(F));
  if Bytes<16 then StdIO.Fail('invalid CDS font: ',Path);
  Obtain(Heap,(Bytes+3) shr 2);
  ReadAt(Path,0,@F,Bytes);
  if (Cardinal(F.W-1)>=32) or (Cardinal(F.H-1)>=16) or
     (Bytes<16+256*4*(F.H+1)) then StdIO.Fail('invalid CDS font: ',Path);
  for I:=0 to 255 do
    if F.Bits[F.H*256+I]>32 then StdIO.Fail('invalid CDS font: ',Path)
end;

procedure Run;
var Screen: TDisplay;
    Chars,Font,Signs: TCharMap;
    Heap: THeapState;
    Words,Blocks,W,H,Left,Top,X,Y,Old,GrabX,GrabY,StartX,StartY: Integer;
    Event: TGuiInput;
    Visible,Dragging,Dirty: Boolean;
    MessageText: array[0..65] of AnsiChar;
    Count,I: Integer;

  procedure Append(Text: PAnsiChar);
  begin
    while Text^<>#0 do begin MessageText[Count]:=Text^; Inc(Text); Inc(Count) end
  end;

  procedure IntegerText(Value: Cardinal);
  begin
    if Value>=10 then IntegerText(Value div 10);
    MessageText[Count]:=Chr(Ord('0')+Value-(Value div 10)*10);
    Inc(Count)
  end;

  procedure Box(X1,Y1,X2,Y2,Ink: Integer);
  var I,J: Integer;
  begin
    for J:=Y1 to Y2 do for I:=X1 to X2 do
      Screen.Data[Top+H-1-J,Left+I]:=Ink
  end;

  procedure Border(X1,Y1,X2,Y2,Ink: Integer);
  begin
    Box(X1,Y1,X2,Y1,Ink); Box(X1,Y2,X2,Y2,Ink);
    Box(X1,Y1+1,X1,Y2-1,Ink); Box(X2,Y1+1,X2,Y2-1,Ink)
  end;

  procedure Icon(Where,Code: Integer);
  var R,C,N,Colour: Integer;
  begin
    for R:=0 to 15 do
      for C:=0 to 15 do begin
        Colour:=0;
        for N:=0 to 3 do
          if Odd(Signs.Bits[(Code+N)*16+R] shr C) then Inc(Colour,1 shl N);
        Screen.Data[Top+H-Where-16+R,Left+C+2]:=Colour
      end
  end;

  procedure Paint;
  const
    Arrow: array[0..5] of Cardinal=($3FF,$183,$703,$1C3B,$6E7,384);
  var I,J,K,R,C,F,Code: Integer;
      Bits: Cardinal;
  begin
    for J:=0 to ScreenH-1 do
      for I:=0 to ScreenW-1 do begin
        if not Odd(J) and (((J shr 1)+I) and 1=0) then Screen.Data[J,I]:=8
        else Screen.Data[J,I]:=0
      end;
    if Visible then begin
      Box(0,0,W-1,H-1,2);
      Border(0,0,W-1,H-1,1);
      Box(0,1,W-2,H-1,2);
      Box(0,1,0,H-1,3);
      Box(0,H-1,W-2,H-1,3);
      Box(Signs.W+3,4,W-5,H-4,0);
      Border(Signs.W+3,3,W-4,H-4,1);
      Box(Signs.W+4,4,W-5,H-5,1);
      Box(Signs.W+3,3,W-4,3,3);
      Box(W-4,3,W-4,H-4,3);
      Icon(2,4);
      Icon(H-18,8);
      K:=Signs.W+5;
      for I:=0 to Count-1 do begin
        Code:=Ord(MessageText[I]);
        F:=Font.Bits[256*Font.H+Code];
        for R:=0 to Font.H-1 do begin
          Bits:=Font.Bits[Code*Font.H+R];
          for C:=0 to F-1 do
            if Odd(Bits shr C) then Screen.Data[Top+4+R,Left+K+C]:=4
        end;
        Inc(K,F+2)
      end
    end;
    for J:=0 to High(Arrow) do begin
      Bits:=Arrow[J];
      for I:=0 to 12 do
        if Odd(Bits shr I) then Screen.Data[Y+J,X+I]:=Screen.Data[Y+J,X+I] xor 2
    end;
    Terminal.Gui(guiIndexedFrame,ScreenW,ScreenH,@Screen)
  end;

begin
  Terminal.Gui(guiGameResources,tilesCds,0,nil);
  Heap.Used:=0;
  Obtain(Heap,DescriptorWords);
  Load(Heap,'ped_c.bmf',Chars);
  Load(Heap,'ped_p.bmf',Font);
  Load(Heap,'ped_signs.bmf',Signs);
  if (Signs.W<>16) or (Signs.H<>16) then StdIO.Fail('invalid CDS icons');
  Words:=0; Blocks:=0;
  for I:=0 to Heap.Used-1 do
    if Heap.Free[I]>0 then begin Inc(Blocks); Inc(Words,Heap.Free[I]) end;
  Count:=0;
  Append('Free: '); IntegerText(Words); Append(' words, '); IntegerText(Blocks); Append(' blocks');
  MessageText[Count]:=#10;
  StdIO.WriteString(@MessageText,Count+1);
  W:=Signs.W+8; H:=Signs.H*2+8;
  for I:=0 to Count-1 do Inc(W,Font.Bits[Font.H*256+Ord(MessageText[I])]+2);
  if W>ScreenW then StdIO.Fail('invalid message size');
  Left:=0; Top:=ScreenH-H; X:=ScreenW div 2; Y:=ScreenH div 2-1;
  Screen.Palette:=Colours;
  Visible:=True; Dirty:=True; Dragging:=False; Old:=0;
  repeat
    if Dirty then Paint;
    Dirty:=False;
    if Terminal.Gui(guiPoll,40,0,@Event)<0 then Exit;
    Inc(X,Event.DX); Dec(Y,Event.DY);
    if X<0 then X:=0 else if X>ScreenW-13 then X:=ScreenW-13;
    if Y<0 then Y:=0 else if Y>ScreenH-6 then Y:=ScreenH-6;
    if Visible and (Old=0) and (Event.Buttons<>0) and
       (X>=Left+2) and (X<Left+18) then begin
      if (Y>=Top+2) and (Y<Top+18) then Visible:=False
      else if (Y>=Top+H-18) and (Y<Top+H-2) then begin
        Dragging:=True; GrabX:=X; GrabY:=Y; StartX:=Left; StartY:=Top
      end
    end;
    if Dragging then begin
      Left:=StartX+X-GrabX;
      Top:=StartY+Y-GrabY;
      if Left<0 then Left:=0 else if Left>ScreenW-W then Left:=ScreenW-W;
      if Top<0 then Top:=0 else if Top>ScreenH-H then Top:=ScreenH-H;
      if Event.Buttons=0 then Dragging:=False
    end;
    Dirty:=(Event.DX<>0) or (Event.DY<>0) or (Event.Buttons<>Old);
    Old:=Event.Buttons
  until False
end;

begin
  Run
end.

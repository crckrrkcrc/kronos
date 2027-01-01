{ Legacy CDS BMF keeps 256 groups of H words followed by the widths.
  Labtam Fonts.write emits four padded byte tables and bit offsets into
  a packed stream. Pack again after editing so shared glyphs stay independent. }
{$I usredpanel.inc}
{$I usrpcbfile.inc}

procedure Run;
const
  Magic=$544E4F46;
  {$ifdef CDS_PANEL}
  MaxHeight=29;
  {$else}
  MaxHeight=32;
  {$endif}
type
  TData=array[0..16383] of Cardinal;
  TBits=array[0..255,0..MaxHeight-1] of Cardinal;
var
  Screen:TFrame;
  FileData:TData;
  Glyph:TBits;
  Advance,Bearing:array[0..255] of Byte;
  FileName:TBoardPath;
  C,CellW,CellH,First,Last,Stride,Flags,BaseLine,UnderLine,Space:Integer;
  MouseX,MouseY,X,Y,Scale,Old,I,Button,Code,Grid,Side,Previous,Bottom:Integer;
  Event:TGuiInput;
  Paint,Pen,Changed:Boolean;
  Undo:array[0..MaxHeight-1] of Cardinal;
  BackupWidth:Integer;

  function Divide(A,B:Integer):Integer; inline;
  begin
    Result:=0;
    while A>=B do begin Dec(A,B); Inc(Result) end
  end;

  procedure Invalid;
  begin
    StdIO.Fail('Invalid font: ',@FileName)
  end;

  procedure Initialise;
  var A,B:Integer;
  begin
    First:=0; Last:=255; Flags:=4; C:=65;
    CellW:=12; CellH:=12;
    if not tskArgs.ArgumentNumber('w',CellW) then CellW:=12;
    if not tskArgs.ArgumentNumber('h',CellH) then CellH:=12;
    if (Cardinal(CellW-1)>=32) or (Cardinal(CellH-1)>=MaxHeight) then Invalid;
    BaseLine:=0; UnderLine:=0; Space:=CellW;
    for A:=0 to 255 do begin
      for B:=0 to MaxHeight-1 do Glyph[A,B]:=0;
      Advance[A]:=CellW; Bearing[A]:=0
    end
  end;

  {$ifdef CDS_PANEL}
  procedure Load;
  var N,J,K:Integer;
  begin
    N:=ReadWords(@FileName,@FileData,Length(FileData));
    if N<4 then Invalid;
    CellW:=Integer(FileData[0]); CellH:=Integer(FileData[1]);
    if (Cardinal(CellW-1)>=32) or (Cardinal(CellH-1)>=MaxHeight) then Invalid;
    Stride:=256*CellH;
    if (N<>4+Stride) and (N<>4+Stride+256) then Invalid;
    for J:=0 to 255 do begin
      for K:=0 to CellH-1 do Glyph[J,K]:=FileData[4+J*CellH+K];
      if N=4+Stride+256 then begin
        if FileData[4+Stride+J]>32 then Invalid;
        Advance[J]:=FileData[4+Stride+J]
      end
    end
  end;

  procedure Save;
  var N,G,R:Integer;
  begin
    N:=4; CellW:=1;
    for G:=0 to 255 do begin
      if Advance[G]>CellW then CellW:=Advance[G];
      for R:=0 to CellH-1 do begin FileData[N]:=Glyph[G,R]; Inc(N) end
    end;
    FileData[0]:=CellW; FileData[1]:=CellH;
    FileData[2]:=0; FileData[3]:=0;
    for G:=0 to 255 do begin FileData[N]:=Advance[G]; Inc(N) end;
    StoreWords(@FileName,@FileData,N); Changed:=False
  end;
  {$else}
  procedure Load;
  var N,Chars,Base,Pos,K,G,R,W,H,X0,Y0,Body,EndData,Shift:Integer;
      Ptr:PByte;
      V,Mask:Cardinal;
  begin
    N:=ReadWords(@FileName,@FileData,Length(FileData));
    if (N<10) or (FileData[0]<>Magic) then Invalid;
    Flags:=Integer(FileData[1]);
    CellW:=Integer(FileData[2]); CellH:=Integer(FileData[3]);
    First:=Integer(FileData[4]); Last:=Integer(FileData[5]);
    BaseLine:=Integer(FileData[6]); UnderLine:=Integer(FileData[7]);
    Body:=Integer(FileData[8]); Space:=Integer(FileData[9]);
    if (Cardinal(CellW-1)>=32) or (Cardinal(CellH-1)>=MaxHeight) or
       (Cardinal(First)>255) or (Cardinal(Last)>255) or (Last<First) or
       (Cardinal(Body)>Cardinal(N-10)) then Invalid;
    Chars:=Last-First+1; Stride:=(Chars+3) and not 3;
    Base:=10;
    if Flags and 4<>0 then Inc(Base,Stride+Chars)
    else if Body<>Chars*CellH then Invalid;
    EndData:=Base+Body;
    if Flags and 1<>0 then Inc(EndData,Stride shr 1);
    if EndData<>N then Invalid;
    Ptr:=@FileData[10];
    for G:=First to Last do begin
      K:=G-First;
      if Flags and 4=0 then begin
        for R:=0 to CellH-1 do Glyph[G,R]:=FileData[Base+K*CellH+R]
      end else begin
        W:=Ptr[K]; H:=Ptr[Stride+K]; Y0:=Ptr[Stride*2+K]; X0:=Ptr[Stride*3+K];
        Pos:=Integer(FileData[10+Stride+K]);
        if (W>CellW) or (H>CellH) or (Y0+H>CellH) or (X0+W>CellW) then Invalid;
        if (W*H>0) and (Cardinal(Pos)>Cardinal(Body*32)) then Invalid;
        if (W*H>0) and (Pos+W*H>Body*32) then Invalid;
        if W=32 then Mask:=High(Cardinal) else Mask:=(Cardinal(1) shl W)-1;
        for R:=CellH-Y0-H to CellH-Y0-1 do begin
          if W=0 then Continue;
          Shift:=Pos and 31; V:=FileData[Base+(Pos shr 5)] shr Shift;
          if Shift+W>32 then V:=V or (FileData[Base+(Pos shr 5)+1] shl (32-Shift));
          Glyph[G,R]:=(V and Mask) shl X0; Inc(Pos,W)
        end
      end;
      if Flags and 1<>0 then begin
        Advance[G]:=PByte(@FileData[Base+Body])[K];
        Bearing[G]:=PByte(@FileData[Base+Body])[Stride+K]
      end
    end;
    if (C<First) or (C>Last) then C:=First
  end;

  procedure Save;
  var Chars,Base,Pos,K,G,R,A,B,X0,X1,Y0,Y1,W,H,EndData,Prev,Off,Row:Integer;
      Ptr:PByte;
      Mask:Cardinal;
  begin
    Chars:=Last-First+1; Stride:=(Chars+3) and not 3;
    FileData[0]:=Magic; FileData[1]:=Flags;
    FileData[2]:=CellW; FileData[3]:=CellH;
    FileData[4]:=First; FileData[5]:=Last;
    FileData[6]:=BaseLine; FileData[7]:=UnderLine; FileData[9]:=Space;
    for K:=10 to High(FileData) do FileData[K]:=0;
    Base:=10;
    if Flags and 4<>0 then Inc(Base,Stride+Chars);
    Ptr:=@FileData[10]; Pos:=0;
    for G:=First to Last do begin
      K:=G-First;
      if Flags and 4=0 then begin
        for R:=0 to CellH-1 do FileData[Base+K*CellH+R]:=Glyph[G,R];
        Inc(Pos,CellH*32)
      end else begin
        X0:=CellW; X1:=-1; Y0:=CellH; Y1:=-1;
        for R:=0 to CellH-1 do
          for A:=0 to CellW-1 do if Odd(Glyph[G,R] shr A) then begin
            if A<X0 then X0:=A;
            if A>X1 then X1:=A;
            if R<Y0 then Y0:=R;
            if R>Y1 then Y1:=R
          end;
        if X1<0 then begin FileData[10+Stride+K]:=$FFFFFFFF; Continue end;
        W:=X1-X0+1; H:=Y1-Y0+1;
        Ptr[K]:=W; Ptr[Stride+K]:=H;
        Ptr[2*Stride+K]:=CellH-Y1-1; Ptr[3*Stride+K]:=X0;
        { Fonts.pack deduplicates glyph shapes, even at different bearings. }
        Prev:=0;
        while Prev<K do begin
          if (Ptr[Prev]=W) and (Ptr[Stride+Prev]=H) then begin
            Off:=CellH-Ptr[2*Stride+Prev]-H; Row:=0;
            while (Row<H) and
              (Glyph[G,Y0+Row] shr X0=Glyph[First+Prev,Off+Row] shr Ptr[3*Stride+Prev]) do
              Inc(Row);
            if Row=H then Break
          end;
          Inc(Prev)
        end;
        if Prev<K then begin
          FileData[10+Stride+K]:=FileData[10+Stride+Prev]; Continue
        end;
        FileData[10+Stride+K]:=Pos;
        for R:=Y0 to Y1 do begin
          for A:=X0 to X1 do begin
            if Odd(Glyph[G,R] shr A) then begin
              B:=Base+(Pos shr 5);
              Mask:=Cardinal(1) shl (Pos and 31);
              FileData[B]:=FileData[B] or Mask
            end;
            Inc(Pos)
          end
        end
      end
    end;
    FileData[8]:=(Pos+31) shr 5;
    EndData:=Base+Integer(FileData[8]);
    if Flags and 1<>0 then begin
      for G:=First to Last do begin
        PByte(@FileData[EndData])[G-First]:=Advance[G];
        PByte(@FileData[EndData])[Stride+G-First]:=Bearing[G]
      end;
      Inc(EndData,Stride shr 1)
    end;
    StoreWords(@FileName,@FileData,EndData); Changed:=False
  end;
  {$endif}

  procedure Backup;
  var R:Integer;
  begin
    for R:=0 to CellH-1 do Undo[R]:=Glyph[C,R];
    BackupWidth:=Advance[C]
  end;

  procedure Pack;
  var K,R,A,B,J:Integer;
  begin
    for K:=First to Last do begin
      A:=32; B:=-1;
      for R:=0 to CellH-1 do
        for J:=0 to 31 do if Odd(Glyph[K,R] shr J) then begin
          if J<A then A:=J;
          if J>B then B:=J
        end;
      if B>=0 then
        for R:=0 to CellH-1 do Glyph[K,R]:=Glyph[K,R] shr A;
      if B-A+1<3 then Advance[K]:=3 else Advance[K]:=B-A+1
    end;
    Changed:=True
  end;

  procedure Pick(K:Integer);
  begin
    if (K<First) or (K>Last) then Exit;
    C:=K;
    {$ifdef CDS_PANEL}
    X:=0; Y:=0;
    {$else}
    X:=CellW div 2; Y:=CellH div 2;
    {$endif}
    Backup
  end;

  procedure PaintBoard;
  var G,R,J,U,V,D:Integer;
  begin
    Box(Screen,0,0,Width,Height,0);
    Box(Screen,0,0,Width,17,2);
    Caption(Screen,6,6,3,'S SAVE    P PACK    M WIDTH    U UNDO    Q QUIT');
    Caption(Screen,6,Height-12,3,'FONT EDITOR     CHAR      W      H');
    ShowNumber(Screen,98,Height-12,C);
    ShowNumber(Screen,138,Height-12,Advance[C]);
    ShowNumber(Screen,173,Height-12,CellH);
    if Changed then Caption(Screen,210,Height-12,3,'EDITED');
    for G:=First to Last do begin
      U:=10+(G and 15)*Side; V:=20+(G shr 4)*Side;
      if G=C then Box(Screen,U,V,Side,Side,2);
      Border(Screen,U,V,Side,Side,1);
      for R:=0 to CellH-1 do begin
        for J:=0 to CellW-1 do
          if Odd(Glyph[G,R] shr J) then
            Dot(Screen,U+1+Divide(J*(Side-2),CellW),V+1+Divide((CellH-1-R)*(Side-2),CellH),3)
      end
    end;
    for R:=0 to CellH-1 do
      for J:=0 to CellW-1 do begin
        D:=Ord(Odd(Glyph[C,R] shr J))*3;
        U:=Grid+J*Scale; V:=Bottom+(CellH-R-1)*Scale;
        if J=Advance[C] then D:=2;
        Box(Screen,U,V,Scale-1,Scale-1,D);
        Border(Screen,U,V,Scale,Scale,1);
        if (J=X) and (CellH-R-1=Y) then Border(Screen,U,V,Scale,Scale,3)
      end;
    Publish(Screen,MouseX,MouseY)
  end;

  procedure PutPixel;
  var Mask:Cardinal;
  begin
    Mask:=Cardinal(1) shl X;
    if Pen then Glyph[C,CellH-1-Y]:=Glyph[C,CellH-1-Y] or Mask
    else Glyph[C,CellH-1-Y]:=Glyph[C,CellH-1-Y] and not Mask;
    Changed:=True
  end;

begin
  {$ifdef CDS_PANEL}
  if tskArgs.WordCount=0 then begin Text('fed file_name'#10); Exit end;
  {$endif}
  if tskArgs.WordCount>0 then PathOf(tskArgs.WordAt(0),'',FileName)
  else PathOf('new.fnt','',FileName);
  Initialise;
  if tskArgs.HasFlag('-','n') or (tskArgs.WordCount=0) then begin
    Text('Create new font '); Number(CellW); Text('x'); Number(CellH); Text('.'#10)
  end else Load;
  OpenDesktop(Screen);
  {$ifdef CDS_PANEL}
  Side:=13;
  {$else}
  Side:=(Height-38) div 16;
  {$endif}
  {$ifdef CDS_PANEL}
  Grid:=210;
  if CellW>20 then Grid:=16*Side+30;
  {$else}
  Grid:=16*Side+30;
  {$endif}
  Scale:=Divide((Width-Grid-10),CellW);
  if Scale>Divide((Height-46),CellH) then Scale:=Divide((Height-46),CellH);
  {$ifdef CDS_PANEL}
  if Scale>11 then Scale:=11;
  {$else}
  if Scale>13 then Scale:=13;
  {$endif}
  {$ifdef CDS_PANEL}
  Bottom:=120;
  if Bottom+Scale*CellH>Height-20 then Bottom:=22;
  {$else}
  Bottom:=22;
  {$endif}
  Pick(C); Old:=0; MouseX:=Width div 2; MouseY:=Height div 2;
  Paint:=True; Changed:=False; Previous:=-1;
  repeat
    if Paint then PaintBoard;
    Paint:=False;
    if not Input(MouseX,MouseY,Event) then Exit;
    Button:=Event.Buttons;
    if (Event.DX<>0) or (Event.DY<>0) or (Old<>Button) or (Event.Key<>0) then Paint:=True;
    if (Button<>0) and (Old=0) then begin
      if MouseY<17 then begin
        if MouseX<34 then begin Save; Exit end
        else if MouseX<66 then Pack
      end else if (MouseX>=10) and (MouseX<10+Side*16) and
         (MouseY>=20) and (MouseY<20+16*Side) then
        Pick(Divide((MouseX-10),Side)+16*(Divide((MouseY-20),Side)))
    end;
    if (Button<>0) and (MouseX>=Grid) and (MouseY>=Bottom) and
       (MouseX<Grid+CellW*Scale) and (MouseY<Bottom+CellH*Scale) then begin
      X:=Divide((MouseX-Grid),Scale); Y:=Divide((MouseY-Bottom),Scale);
      Code:=Y*CellW+X;
      if (Old=0) or (Code<>Previous) then begin
        if Old=0 then Pen:=not Odd(Glyph[C,CellH-1-Y] shr X);
        PutPixel
      end;
      Previous:=Code
    end;
    Old:=Button;
    case Event.Key of
      Ord('q'),Ord('Q'): Exit;
      Ord('s'),Ord('S'),Ord('w'),Ord('W'),19: Save;
      Ord('p'),Ord('P'): Pack;
      Ord('u'),Ord('U'): begin
        for I:=0 to CellH-1 do Glyph[C,I]:=Undo[I];
        Advance[C]:=BackupWidth; Changed:=True
      end;
      Ord('-'): if Advance[C]>3 then begin Dec(Advance[C]); Changed:=True end;
      Ord('+'),Ord('='): if Advance[C]<32 then begin Inc(Advance[C]); Changed:=True end;
      Ord('m'),Ord('M'): if X<CellW then begin Advance[C]:=X+1; Changed:=True end;
      Ord('['): Pick(C-1);
      Ord(']'): Pick(C+1);
      128: if Y+1<CellH then Inc(Y);
      129: if Y>0 then Dec(Y);
      130: if X+1<CellW then Inc(X);
      131: if X>0 then Dec(X);
      32: begin
        Pen:=not Odd(Glyph[C,CellH-1-Y] shr X);
        PutPixel
      end;
      else if Event.Key in [33..126,160..255] then Pick(Event.Key)
    end
  until False
end;

begin
  Run
end.

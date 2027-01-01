program UsrPwb;
{$mode objfpc}{$H+}{$B-}{$J-}
uses ExUserMath, ExArmCopy, ExArmGui, Terminal, StdIO, tskArgs, BIO, UsrFileIO;

{$I usrpcbfile.inc}

procedure Editor;
{$I usrpwbmodel.inc}
{$I usrpwbwrite.inc}
{$I usrbcadpanel.inc}
type
  TNodeXY=record X,Y:Integer end;
var
  Name:TBoardPath;
  Net,Side,StartX,StartY,Left,Bottom,Scale,Key:Integer;
  ShowGrid,Drawing,Changed,Ready,Quit:Boolean;
  Hint:PAnsiChar;
  Discard:Boolean;

  function SX(A:Integer):Integer;
  begin
    Result:=12+KronosDivide(A-Left,Scale,kdDiv)
  end;

  function SY(A:Integer):Integer;
  begin
    Result:=22+KronosDivide(A-Bottom,Scale,kdDiv)
  end;

  procedure Overview;
  begin
    Left:=0; Bottom:=0; Scale:=(BoardW+W-25) div (W-24);
    if Scale<(BoardH+H-43) div (H-42) then Scale:=(BoardH+H-43) div (H-42);
    if Scale<1 then Scale:=1
  end;

  function EndPoint(S:TCopper; Index:Integer):TNodeXY;
  var Radius:Integer;
  begin
    Radius:=Cardinal(S[2]) shr 20;
    if Index>0 then Radius:=-Radius;
    Result.X:=(S[Index] and $FFFF)-32768+Radius;
    if S[2] and 2=0 then Index:=1-Index;
    Result.Y:=(Cardinal(S[Index]) shr 16)-32768+Radius
  end;

  function Near(A,B,T:TNodeXY; Radius:Integer):Boolean;
  var X,Y,Len,Distance:Single;
  begin
    X:=B.X-A.X; Y:=B.Y-A.Y;
    Len:=X*X+Y*Y;
    if Len>0 then begin
      Distance:=((T.X-A.X)*X+(T.Y-A.Y)*Y)/Len;
      if Distance<0 then Distance:=0;
      if Distance>1 then Distance:=1;
      X:=(T.X-A.X)-Distance*X;
      Y:=(T.Y-A.Y)-Distance*Y
    end else begin X:=T.X-A.X; Y:=T.Y-A.Y end;
    Result:=X*X+Y*Y<=Radius*Radius
  end;

  function Crosses(A,B,C,D:TNodeXY):Boolean;
  var L,R:Single;

    function Turn(P,Q,U:TNodeXY):Single;
    begin
      Result:=Single(Q.X-P.X)*(U.Y-P.Y)-Single(Q.Y-P.Y)*(U.X-P.X)
    end;

  begin
    L:=Turn(A,B,C); R:=Turn(A,B,D);
    Result:=(L*R<0) and (Turn(C,D,A)*Turn(C,D,B)<0)
  end;

  procedure Draw;
  var K,J,C,X,Y:Integer;
      A,B:TNodeXY;
    procedure Plot(const S:TCopper; Colour:Integer);
    var Radius:Integer;
    begin
      if S[2] and (1 shl (12+Side))=0 then Exit;
      A:=EndPoint(S,0); B:=EndPoint(S,1);
      Radius:=KronosDivide(Cardinal(S[2]) shr 20,Scale,kdDiv);
      if Radius<1 then Radius:=1;
      if (A.X=B.X) and (A.Y=B.Y) then begin
        Ring(SX(A.X),SY(A.Y),Radius,Colour);
        Pixel(SX(A.X),SY(A.Y),Colour)
      end else Stroke(SX(A.X),SY(A.Y),SX(B.X),SY(B.Y),Colour)
    end;
  begin
    Bar(0,0,W-1,H-1,Blue);
    Bar(0,16,W-1,H-17,Black);
    Caption(3,H-15,White,'PWB   N Net  A Pad  T Track  L Layer  D Delete  W Save  X/Z Zoom');
    if Ready then begin
      Frame(SX(0),SY(0),SX(BoardW),SY(BoardH),Grey);
      if ShowGrid then begin
        Y:=22;
        while Y<H-17 do begin
          X:=12;
          while X<W-8 do begin Pixel(X,Y,Grey); Inc(X,8) end;
          Inc(Y,8)
        end
      end;
      for K:=0 to PartsCount-1 do with Parts[K] do if R>=0 then begin
        A.X:=Packages[PackageNo].Width;
        A.Y:=Packages[PackageNo].Height;
        Transform(A.X,A.Y,K);
        Frame(SX(X),SY(Y),SX(A.X),SY(A.Y),Grey);
        Caption(SX(X),SY(Y)+2,Silver,@Code)
      end;
      for K:=0 to WiresCount-1 do begin
        if K=Net then C:=Yellow else if K=FreeWire then C:=Silver
        else if Side=0 then C:=Lime else C:=Turquoise;
        with Wires[K] do
          for J:=0 to Count-1 do Plot(TrackAt(Raw+J*12),C)
      end;
      for K:=0 to TrackCount-1 do if Tracks[K].Signal>=0 then begin
        if Tracks[K].Signal=Net then C:=Yellow else if Side=0 then C:=Lime else C:=Turquoise;
        Plot(Tracks[K].Bounds,C)
      end;
      if Drawing then Stroke(SX(StartX),SY(StartY),MouseX,MouseY,White);
      if Net>=1 then Caption(6,1,Yellow,@Wires[Net].Name);
      if Side=0 then Caption(116,1,White,'L0') else Caption(116,1,White,'L1')
    end;
    Caption(148,1,White,Hint); Present
  end;

  function Snap(var P:TNodeXY; SelectWire:Boolean):Boolean;
  var I,J,Best,D,K,R:Integer;
      V,StartSnap:TNodeXY;
      C:TCopper;
  begin
    Best:=High(Integer); Result:=False;
    for I:=2 to WiresCount-1 do if SelectWire or (I=Net) then
      for J:=0 to Wires[I].Count-1 do begin
        C:=TrackAt(Wires[I].Raw+J*12);
        if (C[2] and $FF0=0) or (C[2] and (1 shl (12+Side))=0) then Continue;
        V:=EndPoint(C,0); R:=(Cardinal(C[2]) shr 20)+Scale;
        if (Abs(V.X-P.X)>R) or (Abs(V.Y-P.Y)>R) then Continue;
        D:=Sqr(P.X-V.X)+Sqr(P.Y-V.Y);
        if (D<=R*R) and (D<Best) then begin
          Best:=D; K:=I; StartSnap:=V; Result:=True
        end
      end;
    if Result then begin P:=StartSnap; Net:=K end
  end;

  function Blocked(A,B:TNodeXY):Boolean;
  var I,J,R:Integer;
    function Touch(const Copper:TCopper):Boolean;
    var C,D:TNodeXY;
    begin
      if Copper[2] and (1 shl (12+Side))=0 then Exit(False);
      C:=EndPoint(Copper,0); D:=EndPoint(Copper,1);
      R:=8+Integer(Cardinal(Copper[2]) shr 20);
      Result:=Near(A,B,C,R) or Near(A,B,D,R) or Near(C,D,A,R) or Near(C,D,B,R) or Crosses(A,B,C,D)
    end;
  begin
    for I:=1 to WiresCount-1 do if I<>Net then
      for J:=0 to Wires[I].Count-1 do
        if Touch(TrackAt(Wires[I].Raw+J*12)) then Exit(True);
    for I:=0 to TrackCount-1 do
      if (Tracks[I].Signal>=0) and (Tracks[I].Signal<>Net) and Touch(Tracks[I].Bounds) then Exit(True);
    Result:=False
  end;

  procedure Route;
  var I,J,A,B,K,LowY,HighY:Integer;
      P,O:TNodeXY;
      C:TCopper;
  begin
    if not Ready then Exit;
    case Key of
      Ord('w'): begin WritePwb(@Name); Hint:='Saved'; Changed:=False; Exit end;
      Ord('c'): begin Drawing:=False; Hint:='Stopped'; Exit end;
      Ord('l'): begin Side:=1-Side; Drawing:=False; Exit end;
      Ord('n'): begin
        Drawing:=False;
        if WiresCount>2 then begin Inc(Net); if Net>=WiresCount then Net:=2 end;
        Exit
      end
    end;
    P.X:=Left+(MouseX-12)*Scale;
    P.Y:=Bottom+(MouseY-22)*Scale;
    if (P.X<0) or (P.Y<0) or (P.X>BoardW) or (P.Y>BoardH) then begin Hint:='Outside board'; Exit end;
    if Key=Ord('a') then begin
      Drawing:=False;
      if not Snap(P,True) then begin Hint:='No connected pad'; Exit end
    end else begin
      if WiresCount<=2 then begin Hint:='No named nets'; Exit end;
      if Net<2 then Net:=2;
      if Key=Ord('d') then begin
        Drawing:=False;
        for I:=TrackCount-1 downto 0 do with Tracks[I] do
          if (Signal=Net) and (Bounds[2] and (1 shl (12+Side))<>0) and
             Near(EndPoint(Bounds,0),EndPoint(Bounds,1),P,Scale+8) then begin
            Signal:=-1; Hint:='Deleted'; Changed:=True; Exit
          end;
        for I:=0 to Wires[Net].Count-1 do begin
          J:=Wires[Net].Raw+12*I;
          C:=TrackAt(J);
          if (C[2] and $FF1=0) and (C[2] and (1 shl (12+Side))<>0) and
             Near(EndPoint(C,0),EndPoint(C,1),P,Scale+Integer(Cardinal(C[2]) shr 20)) then begin
            Dec(Wires[Net].Count);
            for K:=0 to 11 do PByte(@Raw)[J+K]:=PByte(@Raw)[Wires[Net].Raw+Wires[Net].Count*12+K];
            Hint:='Deleted'; Changed:=True; Exit
          end
        end;
        Hint:='No track here'; Exit
      end;
      Snap(P,False)
    end;
    if Drawing then begin
      O.X:=StartX; O.Y:=StartY;
      if (O.X=P.X) and (O.Y=P.Y) then Exit;
      if Blocked(O,P) then begin Hint:='Short circuit'; Exit end;
      I:=0;
      while (I<TrackCount) and (Tracks[I].Signal>=0) do Inc(I);
      if I=TrackCount then begin
        if TrackCount=MaxTracks then begin Hint:='Track limit'; Exit end;
        I:=TrackCount; Inc(TrackCount)
      end;
      with Tracks[I] do begin
        A:=StartX; B:=P.X;
        if A>B then begin K:=B; B:=A; A:=K end;
        LowY:=StartY; HighY:=P.Y;
        if LowY>HighY then begin K:=LowY; LowY:=HighY; HighY:=K end;
        Bounds[0]:=PackedPoint(A-8,LowY-8);
        Bounds[1]:=PackedPoint(B+8,HighY+8);
        Bounds[2]:=(8 shl 20) or (1 shl (12+Side)) or (Ord((StartX>P.X)=(StartY>P.Y)) shl 1);
        Signal:=Net
      end;
      Changed:=True; Hint:='Track'
    end else Hint:='Start';
    StartX:=P.X; StartY:=P.Y;
    Drawing:=True
  end;

  procedure Open;
  var I,K:Integer;
  begin
    I:=0; Name[0]:=#0;
    repeat
      Bar(0,0,W-1,15,Blue); Caption(3,1,White,'Open: '); Caption(41,1,Yellow,@Name);
      Present;
      if not Input then begin Quit:=True; Exit end;
      K:=KeyCode;
      if K=27 then Exit;
      if (K=8) and (I>0) then Dec(I)
      else if (K>=32) and (K<=126) and (I<High(Name)-4) then begin Name[I]:=Chr(K); Inc(I) end;
      Name[I]:=#0
    until (K=13) and (I>0);
    if (I<4) or not Matches(@Name[I-4],'.pwb') then begin
      Name[I]:='.'; Name[I+1]:='p'; Name[I+2]:='w'; Name[I+3]:='b'; Name[I+4]:=#0
    end;
    LoadPwb(@Name);
    Ready:=True; Drawing:=False; Net:=1; Changed:=False;
    Overview; Hint:='Opened'
  end;

begin
  if tskArgs.HasFlag('-','h') then begin WriteString('usage: pwb.271.pas [arguments]  F12 exits'#10); Exit end;
  Ready:=False; Net:=1; Side:=0; ShowGrid:=False; Quit:=False; Discard:=False;
  Drawing:=False; Changed:=False; Hint:='F Open   Esc Exit';
  if tskArgs.WordCount<>0 then begin
    PathOf(tskArgs.WordAt(0),'',Name);
    LoadPwb(@Name); Ready:=True; Overview;
    Text('PWB opened '); Text(@Name); Text(#10)
  end;
  Left:=0; Bottom:=0; Scale:=1;
  if Ready then Overview;
  OpenDesktop;
  repeat
    Draw;
    if not Input then Break;
    Key:=KeyCode;
    if Key in [65..90] then Inc(Key,32);
    if Clicked then if (Buttons and 1)<>0 then Key:=Ord('a') else Key:=Ord('t');
    if Discard and (Key=Ord('y')) then Break;
    if Key<>0 then Discard:=False;
    if not Ready and (Key<>Ord('f')) and (Key<>27) then Continue;
    case Key of
      27,Ord('q'): if Changed then begin
        Discard:=True;
        Hint:='Discard changes? Y confirms'
      end else Break;
      Ord('f'): if not Changed then Open;
      Ord('g'): ShowGrid:=not ShowGrid;
      Ord('z'): if Scale<512 then Scale:=Scale*2;
      Ord('x'): if Scale>1 then Scale:=Scale div 2;
      Ord('o'): Overview;
      128: Inc(Bottom,Scale*25);
      129: Dec(Bottom,Scale*25);
      130: Inc(Left,Scale*25);
      131: Dec(Left,Scale*25);
      Ord('w'),Ord('n'),Ord('c'),Ord('l'),Ord('d'),Ord('t'),Ord('a'): Route
    end;
    Left:=Limit(Left,-32768,32768); Bottom:=Limit(Bottom,-32768,32768)
  until Quit
end;

begin
  Editor
end.
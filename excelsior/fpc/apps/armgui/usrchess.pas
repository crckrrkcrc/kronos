program UsrChess;
{$mode objfpc}{$H+}{$B-}{$J-}
uses ExArmGui, Terminal, StdIO, BIO, UsrFileIO, osKernel;

{ Pascal adaptation of users/leo/game/chess.m and chessBoard.m by Leo,
  October 1989, KRONOS. All three archived editions share both files. }
{$define CHESS}
{$I usrgamevideo.inc}
{$I usrchesspieces.inc}

procedure Run;
const
  X0=20; Y0=36;
  Y1=266;
  Letters: array[1..6] of string[2]=(#230,#236,#243,#235,#235#210,'');
var Panel: TPanel;
    Font: TBitmapFont;
    Began: Cardinal;
    Clocks: array[0..1] of Cardinal;
    NextRow: Integer;
    Quit,Finished: Boolean;

  procedure Check(Condition: Boolean);
  begin
    if not Condition then StdIO.Fail('invalid chess state')
  end;

  {$I usrchessengine.inc}

  { Standard square numbers use the engine's ten-file array padded with
    sentinel cells. The player views the board from the eighth rank. }
  procedure Frame(X,Y,W,H: Integer; Colour: Byte; Invert: Boolean);
  var I: Integer;

    procedure Pixel(U,V: Integer);
    begin
      if Invert then Panel.Pixels[V,U]:=Panel.Pixels[V,U] xor Colour
      else Panel.Pixels[V,U]:=Colour
    end;

  begin
    for I:=X to X+W do begin Pixel(I,Y); Pixel(I,Y+H) end;
    for I:=Y+1 to Y+H-1 do begin Pixel(X,I); Pixel(X+W,I) end
  end;

  procedure Square(Man,L,C: Integer);
  var X,Y,I,J,A,B,T: Integer;
      Shape: Cardinal;
  begin
    X:=X0+(7-C)*60; Y:=Height-Y0-(8-L)*30;
    A:=1+((L+C) and 1);
    if Man>0 then B:=3 else B:=0;
    for I:=0 to 29 do begin
      if Man=0 then Shape:=0 else Shape:=Pieces[Abs(Man),I];
      for J:=0 to 29 do begin
        if Odd(Shape) then T:=B else T:=A;
        Panel.Pixels[Y+I,X+J*2]:=T;
        Panel.Pixels[Y+I,X+J*2+1]:=T;
        Shape:=Shape shr 1
      end
    end;
    Frame(X,Y-1,59,30,3,False)
  end;

  procedure BoardLabels;
  var I: Integer;
  begin
    ClearPanel(Panel);
    for I:=0 to 7 do begin
      Letter(Panel,Font,5,Y0+I*30+9,2,Ord('8')-I);
      Letter(Panel,Font,507,Y0+I*30+9,2,Ord('8')-I);
      Letter(Panel,Font,X0+I*60+26,Y0+246,2,Ord('H')-I);
      Letter(Panel,Font,X0+I*60+26,Y0-18,2,Ord('H')-I)
    end
  end;

  procedure Blink;
  var K: Integer;
  begin
    if Quit then Exit;
    Display(Panel);
    K:=ReadKey(20);
    if K<0 then Quit:=True
  end;

  procedure PresentBoard(First,Flash: Boolean);
  var I,J,L,C,Sq,Man,Was,Pass: Integer;
  begin
    if First then BoardLabels;
    for Pass:=Ord(not Flash) to 1 do
      for L:=0 to 7 do for C:=0 to 7 do begin
        Sq:=22+L*10+C;
        if not First and (Board[Sq]=Pboard[Sq]) then Continue;
        Man:=Find_Man(Board[Sq]);
        if Flash and (Ord(Man<>0)<>Pass) then Continue;
        if Flash then begin
          Was:=Find_Man(Pboard[Sq]);
          for I:=0 to 2 do begin
            Square(Man,L,C); Blink;
            if Man=0 then Square(Was,L,C) else Square(0,L,C);
            Blink
          end;
          if Man<>0 then begin Line:=L; Col:=C end
        end;
        Square(Man,L,C)
      end;
    for J:=1 to High(Board) do Pboard[J]:=Board[J];
    if not Quit then Display(Panel)
  end;

  procedure MessageLine(const Text: ShortString);
  begin
    PutText(Panel,Font,0,0,3,'                                                       ');
    PutText(Panel,Font,0,0,3,Text)
  end;

  procedure Announce(const Msg: ShortString);
  begin
    MessageLine(Msg);
    Display(Panel);
    ReadKey(-1);
    Finished:=True
  end;

  procedure RecordMove(Man,R0,C0,R1,C1: Integer);
  var X,Y,I,Side,Sec,Following: Integer;
      Now: Cardinal;
      Sep: AnsiChar;
  begin
    if C1<0 then begin Inc(C1,8); Sep:=':' end else Sep:='-';
    Side:=Ord(Man<0);
    Now:=osKernel.ClockMs;
    Inc(Clocks[Side],Now-Began); Began:=Now;
    Sec:=Quotient(Clocks[Side],1000);
    X:=540+100*Side;
    Y:=Y1-NextRow*12;
    Following:=Remainder(NextRow+1,20);
    PutText(Panel,Font,X,Y1-Following*12,2,'                       ');
    PutText(Panel,Font,X,Y,2,'          ');
    I:=Quotient(Sec,60);
    PutText(Panel,Font,X+30,Y1+12,2,Decimal(I,2));
    PutText(Panel,Font,X+50,Y1+12,2,':');
    PutText(Panel,Font,X+60,Y1+12,2,Decimal(Sec-60*I,2,'0'));
    if R0<0 then PutText(Panel,Font,X,Y,2,'   O-OO')
    else if R1<0 then PutText(Panel,Font,X,Y,2,'   O-O')
    else begin
      PutText(Panel,Font,X+20-Length(Letters[Abs(Man)])*10,Y,2,Letters[Abs(Man)]);
      Letter(Panel,Font,X+30,Y,2,Ord('a')+C0);
      Letter(Panel,Font,X+40,Y,2,Ord('1')+R0);
      Letter(Panel,Font,X+50,Y,2,Ord(Sep));
      Letter(Panel,Font,X+60,Y,2,Ord('a')+C1);
      Letter(Panel,Font,X+70,Y,2,Ord('1')+R1)
    end;
    if Man<0 then NextRow:=Following
  end;

  procedure FinishMove(Piece: Integer);
  var R0,R1,C0,C1: Integer;
  begin
    if Kastle<>0 then begin
      R0:=-Ord(Kastle<0); R1:=-Ord(Kastle>0);
      C0:=0; C1:=0
    end else begin
      R0:=Quotient(Lsq-21,10); R1:=Quotient(Nsq-21,10);
      C0:=Lsq-22-10*R0; C1:=Nsq-22-10*R1;
      if Pboard[Nsq]*Piece<0 then Dec(C1,8)
    end;
    RecordMove(Piece,R0,C0,R1,C1);
    PresentBoard(False,Piece>0);
    if (Kastle=0) and (Iprom>0) then MessageLine(#240#197#219#203#193#32#208#210#197#215#210#193#212#201#204#193#211#216#32#215#32#230#197#210#218#209);
    if Keck>0 then MessageLine(#251#225#232)
  end;

  procedure Computer;
  begin
    Heur(TurnNo);
    Tree(Mov,Mate);
    if Mate>0 then begin
      if Keck<=0 then Announce(#240#225#244) else Announce(#240#207#218#196#210#193#215#204#209#192#33#32#237#225#244#33);
      Exit
    end;
    Mygo(Lsq,Nsq,Kapt,Mov,Kastle,Iprom,Keck);
    if Kastle<>0 then FinishMove(9) else FinishMove(Find_Man(Pboard[Lsq]));
    if Quit then Exit;
    if Mate<0 then
      if Keck<=0 then Announce(#240#225#244) else Announce(#247#193#205#32#237#225#244#46#46#46#32#226#204#193#199#207#196#193#210#192#32#218#193#32#215#206#201#205#193#206#201#197#46)
  end;

  procedure Offer;
  begin
    if Matbal< -15 then Announce(#232#207#210#207#219#207#44#209#32#211#207#199#204#193#211#206#193#32#211#32#215#193#219#201#205#32#208#210#197#196#204#207#214#197#206#201#197#205)
    else if Matbal<70 then MessageLine(#241#32#207#212#203#204#207#206#209#192#32#215#193#219#197#32#208#210#197#196#204#207#214#197#206#201#197)
    else MessageLine(#247#217#32#196#207#204#214#206#207#32#194#217#212#216#32#219#213#212#206#201#203)
  end;

  procedure Cursor(Piece: Integer);
  var X,Y,I,J: Integer;
      Mask: Cardinal;
  begin
    X:=X0+(7-Col)*60; Y:=Height-Y0-(8-Line)*30;
    Square(Find_Man(Board[Line*10+Col+22]),Line,Col);
    Frame(X+6,Y+2,48,24,3,True);
    Frame(X+10,Y+4,40,20,3,True);
    if Piece=0 then Exit;
    for I:=0 to 29 do begin
      Mask:=Pieces[Abs(Piece),I];
      for J:=0 to 29 do begin
        if Odd(Mask) then Panel.Pixels[Y+10+(I shr 1),X+J+4]:=0;
        Mask:=Mask shr 1
      end
    end
  end;

  procedure Human;
  var Piece,K,Sq: Integer;
  begin
    Piece:=0; Kastle:=0;
    repeat
      Cursor(Piece);
      Display(Panel);
      K:=ReadKey(-1);
      if K<0 then begin Quit:=True; Exit end;
      Sq:=Line*10+Col+22;
      Square(Find_Man(Board[Sq]),Line,Col);
      case K of
        Ord('8'),128: Line:=(Line+7) and 7;
        Ord('2'),129: Line:=(Line+1) and 7;
        Ord('4'),131: Col:=(Col+1) and 7;
        Ord('6'),130: Col:=(Col+7) and 7;
        Ord('7'),134: begin Line:=(Line+7) and 7; Col:=(Col+1) and 7 end;
        Ord('1'),135: begin Line:=(Line+1) and 7; Col:=(Col+1) and 7 end;
        Ord('9'),132: begin Line:=(Line+7) and 7; Col:=(Col+7) and 7 end;
        Ord('3'),133: begin Line:=(Line+1) and 7; Col:=(Col+7) and 7 end;
        Ord('o'): if Piece=0 then Kastle:=1;
        Ord('O'): if Piece=0 then Kastle:=-1;
        27: Offer;
        13,Ord('5'): begin
          if Piece=0 then begin
            Piece:=Find_Man(Board[Sq]);
            if Piece<0 then Lsq:=Sq else Piece:=0
          end else if Find_Man(Board[Sq])>=0 then begin
            Nsq:=Sq;
            MessageLine('');
            Isgo(Lsq,Nsq,Illeg,Kastle,Illcas,Iprom,Keck);
            if Illcas>0 then MessageLine(#242#207#203#201#210#207#215#203#193#32#206#197#215#207#218#205#207#214#206#193)
            else if Illeg=0 then MessageLine(#232#207#196#32#208#207#196#32#251#225#232#33#92#110)
            else if Illeg>0 then MessageLine(#238#197#208#210#193#215#201#204#216#206#217#202#32#200#207#196#92#110)
            else begin
              FinishMove(Piece);
              Exit
            end;
            Piece:=0
          end
        end
      end;
      if Kastle<>0 then begin
        Isgo(Lsq,Nsq,Illeg,Kastle,Illcas,Iprom,Keck);
        if Illcas>0 then begin MessageLine(#242#207#203#201#210#207#215#203#193#32#206#197#215#207#218#205#207#214#206#193); Kastle:=0 end
        else begin FinishMove(-9); Exit end
      end
    until Quit or Finished
  end;

var Count: Integer;
begin
  BeginVideo(Panel,Font,tilesChess);
  Began:=osKernel.ClockMs;
  Clocks[0]:=0; Clocks[1]:=0;
  NextRow:=0; Finished:=False; Quit:=False;
  Initialise;
  Mov:=0; Keck:=0; Iprom:=0; Kastle:=0;
  Mate:=0; Illeg:=0; Illcas:=0;
  Lev:=0; TurnNo:=0; Line:=1; Col:=3;
  PresentBoard(True,False);
  Count:=0;
  repeat
    Computer;
    if Finished or Quit then Exit;
    Human;
    if Finished or Quit then Exit;
    Inc(Count);
    if (Mymen+Ismen<16) or (Count>20) then Lev:=1
  until False
end;

begin
  Run
end.

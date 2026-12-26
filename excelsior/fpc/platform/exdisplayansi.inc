{ Terminal and WM write control sequences a byte at a time. Keep a bounded
  parser across writes and discard unsupported CSI commands as a unit. }
type
  TEscapeState = (plainText,afterEscape,parameters,discardCSI);
var
  EscapeState: TEscapeState;
  Arg,SecondArg: Integer;
  PrivateMode,NoWrap,ReverseVideo: Boolean;

procedure SetReverse(Enabled: Boolean);
var Ink: LongWord;
begin
  if Enabled=ReverseVideo then Exit;
  Ink:=ConsoleWindowGetForecolor(Display);
  ConsoleWindowSetForecolor(Display,ConsoleWindowGetBackcolor(Display));
  ConsoleWindowSetBackcolor(Display,Ink);
  ReverseVideo:=Enabled;
end;

procedure DoCSI(Command: AnsiChar);
const
  Colors: array[0..7] of LongWord = (COLOR_BLACK,COLOR_RED,COLOR_GREEN,COLOR_YELLOW,
    COLOR_BLUE,COLOR_MAGENTA,COLOR_CYAN,COLOR_WHITE);
var X,Y,Cols,Rows,N: Integer;
    Color: LongWord;
begin
  if PrivateMode then begin
    if Command in ['h','l'] then case Arg of
      7: NoWrap:=Command='l';
      25: if Command='h' then ConsoleWindowCursorOn(Display) else ConsoleWindowCursorOff(Display);
    end;
    Exit
  end;
  X:=ConsoleWindowGetX(Display);
  Y:=ConsoleWindowGetY(Display);
  Cols:=ConsoleWindowGetCols(Display);
  Rows:=ConsoleWindowGetRows(Display);
  N:=Arg;
  if N=0 then N:=1;
  case Command of
    'A': ConsoleWindowSetXY(Display,X,Max(1,Y-N));
    'B': ConsoleWindowSetXY(Display,X,Min(Rows,Y+N));
    'C': ConsoleWindowSetXY(Display,Min(Cols,X+N),Y);
    'D': ConsoleWindowSetXY(Display,Max(1,X-N),Y);
    'H','f': ConsoleWindowSetXY(Display,EnsureRange(SecondArg,1,Cols),Min(Rows,N));
    'J': case Arg of
      0: begin
        ConsoleWindowClearEx(Display,X,Y,Cols,Y,False);
        if Y<Rows then ConsoleWindowClearEx(Display,1,Y+1,Cols,Rows,False)
      end;
      1: begin
        if Y>1 then ConsoleWindowClearEx(Display,1,1,Cols,Y-1,False);
        ConsoleWindowClearEx(Display,1,Y,X,Y,False)
      end;
      2: ConsoleWindowClearEx(Display,1,1,Cols,Rows,False)
    end;
    'K': case Arg of
      0: ConsoleWindowClearEx(Display,X,Y,Cols,Y,False);
      1: ConsoleWindowClearEx(Display,1,Y,X,Y,False);
      2: ConsoleWindowClearEx(Display,1,Y,Cols,Y,False)
    end;
    'X': ConsoleWindowClearEx(Display,X,Y,Min(X+N-1,Cols),Y,False);
    'L','M','S','T': begin
      if Command in ['S','T'] then Y:=1;
      if N>=Rows-Y+1 then ConsoleWindowClearEx(Display,1,Y,Cols,Rows,False)
      else if Command in ['L','T'] then ConsoleWindowScrollDown(Display,Y,N)
      else begin
        { Ultibo scrolls up from the top of the current viewport. }
        ConsoleWindowSetViewport(Display,1,Y,Cols,Rows);
        ConsoleWindowScrollUp(Display,Rows-Y+1,N);
        ConsoleWindowSetViewport(Display,1,1,Cols,Rows);
        ConsoleWindowSetXY(Display,X,Y)
      end;
    end;
    '@','P':
      if N>=Cols-X+1 then ConsoleWindowClearEx(Display,X,Y,Cols,Y,False)
      else if Command='@' then ConsoleWindowScrollRight(Display,Y,X,1,N)
      else begin
        ConsoleWindowSetViewport(Display,X,Y,Cols,Y);
        ConsoleWindowScrollLeft(Display,1,Cols-X+1,1,N);
        ConsoleWindowSetViewport(Display,1,1,Cols,Rows);
        ConsoleWindowSetXY(Display,X,Y)
      end;
    'm': case Arg of
      0: begin
        ReverseVideo:=False;
        ConsoleWindowSetForecolor(Display,DefaultInk);
        ConsoleWindowSetBackcolor(Display,DefaultPaper)
      end;
      7,27: SetReverse(Arg=7);
      30..37,40..47: begin
        Color:=Colors[Arg mod 10];
        if (Arg<40) xor ReverseVideo then ConsoleWindowSetForecolor(Display,Color)
        else ConsoleWindowSetBackcolor(Display,Color)
      end
    end
  end
end;

function ConsumeEscape(C: Byte): Boolean;
begin
  Result:=True;
  if C=27 then begin EscapeState:=afterEscape; Exit end;
  case EscapeState of
    plainText: Result:=False;
    afterEscape: begin
      EscapeState:=plainText;
      if C<>Ord('[') then Exit;
      EscapeState:=parameters;
      Arg:=0; SecondArg:=-1; PrivateMode:=False
    end;
    parameters,discardCSI:
      if C in [$40..$7E] then begin
        if EscapeState=parameters then DoCSI(AnsiChar(C));
        EscapeState:=plainText
      end else if C<32 then begin
        EscapeState:=plainText;
        Result:=False
      end else if EscapeState=parameters then
        case Chr(C) of
          '?': PrivateMode:=True;
          ';': if SecondArg<0 then SecondArg:=0 else EscapeState:=discardCSI;
          '0'..'9':
            if SecondArg<0 then Arg:=Min(9999,Arg*10+C-48)
            else SecondArg:=Min(9999,SecondArg*10+C-48)
        else EscapeState:=discardCSI end
  end
end;

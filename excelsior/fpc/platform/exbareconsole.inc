{ The ANSI interpreter uses one-based window coordinates. Keep the same
  contract here so split UTF-8 and CSI writes behave like the Ultibo console. }
type
  TTextWindow = record
    X,Y,Left,Top: Integer;
    Ink,Paper: LongWord;
    Caret: Boolean;
  end;
var
  Display: TTextWindow;
  Opened: Boolean;

function ConsoleWindowGetX(const D: TTextWindow): Integer; inline;
begin Result:=D.X end;

function ConsoleWindowGetY(const D: TTextWindow): Integer; inline;
begin Result:=D.Y end;

procedure ConsoleWindowGetXY(const D: TTextWindow; out X,Y: LongWord); inline;
begin X:=D.X; Y:=D.Y end;

function ConsoleWindowGetCols(const D: TTextWindow): Integer; inline;
begin Result:=ExBareDisplay.Cols end;

function ConsoleWindowGetRows(const D: TTextWindow): Integer; inline;
begin Result:=ExBareDisplay.Rows end;

procedure ConsoleWindowSetXY(var D: TTextWindow; X,Y: Integer); inline;
begin D.X:=X; D.Y:=Y end;

function ConsoleWindowGetForecolor(const D: TTextWindow): LongWord; inline;
begin Result:=D.Ink end;

function ConsoleWindowGetBackcolor(const D: TTextWindow): LongWord; inline;
begin Result:=D.Paper end;

procedure ConsoleWindowSetForecolor(var D: TTextWindow; Ink: LongWord); inline;
begin D.Ink:=Ink end;

procedure ConsoleWindowSetBackcolor(var D: TTextWindow; Paper: LongWord); inline;
begin D.Paper:=Paper end;

procedure ConsoleWindowCursorOn(var D: TTextWindow); inline;
begin D.Caret:=True end;

procedure ConsoleWindowCursorOff(var D: TTextWindow); inline;
begin D.Caret:=False end;

procedure ConsoleWindowSetViewport(var D: TTextWindow; X,Y,LastCol,LastRow: Integer);
begin
  D.Left:=X;
  D.Top:=Y;
end;

procedure ConsoleWindowClearEx(const D: TTextWindow; X,Y,Right,Bottom: Integer; Reset: Boolean);
var I,J: Integer;
begin
  for J:=Y to Bottom do
    for I:=X to Right do DrawCell(I,J,32,D.Ink,D.Paper)
end;

procedure ConsoleWindowScrollUp(const D: TTextWindow; Height,N: Integer);
begin
  MoveCells(1,D.Top+N,Cols,Height-N,0,-N);
  ConsoleWindowClearEx(D,1,D.Top+Height-N,Cols,D.Top+Height-1,False);
end;

procedure ConsoleWindowScrollDown(const D: TTextWindow; Y,N: Integer);
begin
  MoveCells(1,Y,Cols,Rows-Y+1-N,0,N);
  ConsoleWindowClearEx(D,1,Y,Cols,Y+N-1,False);
end;

procedure ConsoleWindowScrollLeft(const D: TTextWindow; Y,Width,Height,N: Integer);
begin
  MoveCells(D.Left+N,D.Top,Width-N,Height,-N,0);
  ConsoleWindowClearEx(D,D.Left+Width-N,D.Top,D.Left+Width-1,D.Top+Height-1,False);
end;

procedure ConsoleWindowScrollRight(const D: TTextWindow; Y,X,Height,N: Integer);
begin
  MoveCells(X,Y,Cols-X+1-N,Height,N,0);
  ConsoleWindowClearEx(D,X,Y,X+N-1,Y+Height-1,False);
end;

procedure ConsoleWindowWriteChrEx(const D: TTextWindow; Ch: AnsiChar;
                                  X,Y: Integer; Ink,Paper: Cardinal);
begin
  DrawCell(X,Y,Ord(Ch),Ink,Paper);
end;

procedure ConsoleWindowWriteChr(var D: TTextWindow; Ch: AnsiChar);
begin
  if Ch<>#10 then begin
    DrawCell(D.X,D.Y,Ord(Ch),D.Ink,D.Paper);
    if D.X<Cols then begin Inc(D.X); Exit end;
  end;
  D.X:=1;
  if D.Y<Rows then Inc(D.Y) else ConsoleWindowScrollUp(D,Rows,1);
end;

procedure BeginUpdate;
begin
  ErasePointer;
  if Display.Caret then DrawCaret(Display.X,Display.Y,False,Display.Ink)
end;

procedure EndUpdate;
begin
  if Display.Caret then DrawCaret(Display.X,Display.Y,True,Display.Ink);
  DrawPointer;
end;

procedure DisplayByte(C: Byte); forward;

function PutChar(Ch: Char; Data: Pointer): Boolean;
begin
  BeginUpdate;
  DisplayByte(Ord(Ch));
  EndUpdate;
  Result:=True;
end;

function GetChar(var Ch: Char; Data: Pointer): Boolean;
begin
  InputReady(-1);
  Ch:=Pending[1];
  Delete(Pending,1,1);
  Result:=True;
end;

{$I exbaretext.inc}

procedure OpenTerminal;
begin
  if not Opened then begin
    InitDisplay;
    DefaultInk:=COLOR_DARKGRAY;
    DefaultPaper:=COLOR_WHITE;
    Display.Ink:=DefaultInk;
    Display.Paper:=DefaultPaper;
    Display.Caret:=True;
    Display.X:=1; Display.Y:=1;
    Display.Left:=1; Display.Top:=1;
    InitUSB;
    Opened:=True;
  end;
  OpenBareStreams;
end;

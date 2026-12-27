{$mode objfpc}{$H+}
{$if defined(ultibo) or defined(EX_RPI_BARE)}
unit PlayXonix;
interface
procedure StartGame;
implementation
uses ExRpiGraph, SysUtils, Xonix;
{$else}
program PlayXonix;
uses SysUtils, {$ifdef Darwin}Math,{$endif} Xonix;
{$endif}

const
  Width = Cls*8;
  Height = Lns*4;
  {$if not defined(ultibo) and not defined(EX_RPI_BARE)}
  SDL_INIT_VIDEO = $20;
  SDL_WINDOWPOS_CENTERED = $2FFF0000;
  SDL_PIXELFORMAT_ARGB8888 = $16362004;
  SDL_QUIT_EVENT = $100;
  SDL_KEYDOWN = $300;
  KeyMask = 1 shl 30;
  Lib = 'SDL2';

type
  { SDL2 SDL_KeyboardEvent, followed by padding for the SDL_Event union. }
  TEvent = record
    Kind, Stamp, WindowID: Cardinal;
    State, Repeated, Pad1, Pad2: Byte;
    ScanCode, Sym: LongInt;
    Padding: array[24..55] of Byte;
  end;

function SDL_Init(Flags: Cardinal): Integer; cdecl; external Lib;
procedure SDL_Quit; cdecl; external Lib;
function SDL_GetError: PChar; cdecl; external Lib;
function SDL_CreateWindow(Title: PChar; X,Y,W,H,Flags: Integer): Pointer; cdecl; external Lib;
procedure SDL_SetWindowTitle(Window: Pointer; Title: PChar); cdecl; external Lib;
procedure SDL_DestroyWindow(Window: Pointer); cdecl; external Lib;
function SDL_CreateRenderer(Window: Pointer; Index,Flags: Integer): Pointer; cdecl; external Lib;
procedure SDL_DestroyRenderer(Renderer: Pointer); cdecl; external Lib;
function SDL_CreateTexture(Renderer: Pointer; Fmt,Access,W,H: Integer): Pointer; cdecl; external Lib;
procedure SDL_DestroyTexture(Texture: Pointer); cdecl; external Lib;
function SDL_UpdateTexture(Texture,Rect,Pixels: Pointer; Pitch: Integer): Integer; cdecl; external Lib;
function SDL_RenderCopy(Renderer,Texture,Src,Dst: Pointer): Integer; cdecl; external Lib;
procedure SDL_RenderPresent(Renderer: Pointer); cdecl; external Lib;
function SDL_PushEvent(var Event: TEvent): Integer; cdecl; external Lib;
function SDL_PollEvent(var Event: TEvent): Integer; cdecl; external Lib;

{$endif}
const
  { Original 8 by 4 sprites from xonix.m, top row first. }
  Pict: array[TFish] of string[32] = (
    '                                ',  { inv }
    '                                ',  { emp }
    '********************************',  { ful }
    '  **  **  **  **  **  **  **  **',  { tra }
    '                                ',  { wav }
    '          ****    ****          ',  { man }
    '  ****  **    ****    **  ****  ',  { xon }
    '  ******   *****              **',  { dog }
    ' **  **    **     *  *  **    **',  { xxx }
    '  ****  **    ****    **  ****  ',  { ooo }
    '**   *****  * **** *  *****   **',  { nnn }
    '   **      **      **      **   ');  { iii }

var
  {$if defined(ultibo) or defined(EX_RPI_BARE)}
  Host: TRpiGraph;
  {$else}
  Window, Renderer, Texture: Pointer;
  {$endif}
  Game: TGame;
  Pixels: array[0..Height*Width-1] of Cardinal;

{$if not defined(ultibo) and not defined(EX_RPI_BARE)}
procedure Check(Success: Boolean);
begin
  if not Success then raise Exception.Create(SDL_GetError);
end;

{$endif}
procedure Draw;
var
  L,C,X,Y: Integer;
  F: TFish;
  Title: string;
begin
  for L := 1 to Lns do
    for C := 1 to Cls do begin
      F := Game.Screen[L*Dw+C];
      for Y := 0 to 3 do
        for X := 0 to 7 do
          if Pict[F][Y*8+X+1]='*' then
            Pixels[((Lns-L)*4+Y)*Width+(C-1)*8+X] := $FFFFFFFF
          else
            Pixels[((Lns-L)*4+Y)*Width+(C-1)*8+X] := $FF000000;
    end;
  case Game.Phase of
    header: Title := 'Xonix | Press a key to start | Arrows: move | 5: stop | Esc: quit';
    playing: Title := Format('Xonix | Life %d   Full %d / %d   Total %d   Level %d',
      [Game.Life,Game.Full,Enough,Game.Total,Game.Level]);
    nextRound: Title := Format('Xonix | Captured %d | Press a key for next round',[Game.Full]);
    gameOver: Title := Format('Xonix | Game over | Total %d | Press a key to restart',[Game.Total]);
  end;
  {$if defined(ultibo) or defined(EX_RPI_BARE)}
  Host.Draw(Pixels);
  Host.Caption(Title);
  {$else}
  SDL_SetWindowTitle(Window,PChar(Title));
  Check(SDL_UpdateTexture(Texture,nil,@Pixels,Width*4)=0);
  Check(SDL_RenderCopy(Renderer,Texture,nil,nil)=0);
  SDL_RenderPresent(Renderer);
  {$endif}
end;

{$if defined(ultibo) or defined(EX_RPI_BARE)}
function ReadEvents(var Key: TKey): Boolean;
begin
  Host.Pump(0);
  case Host.Key of
    -1,27: Exit(False);
    0: ;
    128: Key:=keyUp;
    129: Key:=keyDown;
    130: Key:=keyRight;
    131: Key:=keyLeft;
    Ord('5'): Key:=stop;
    Ord('+'),Ord('='): Key:=plus;
    Ord('-'): Key:=minus;
    else Key:=other
  end;
  Result:=True
end;
{$else}
function ReadEvents(var Key: TKey): Boolean;
var E: TEvent;
begin
  while SDL_PollEvent(E)<>0 do begin
    if E.Kind=SDL_QUIT_EVENT then Exit(False);
    if (E.Kind<>SDL_KEYDOWN) or (E.Repeated<>0) then Continue;
    case E.Sym of
      27: Exit(False);
      KeyMask+79: Key := keyRight;
      KeyMask+80: Key := keyLeft;
      KeyMask+81: Key := keyDown;
      KeyMask+82: Key := keyUp;
      53,KeyMask+93: Key := stop;
      43,61,KeyMask+87: Key := plus;
      45,KeyMask+86: Key := minus;
    else Key := other end;
  end;
  Result := True;
end;

procedure SmokeTest;
var E: TEvent; Key: TKey;
begin
  FillChar(E,SizeOf(E),0);
  E.Kind := SDL_KEYDOWN;
  E.Sym := KeyMask+79;
  Key := noKey;
  Check(SDL_PushEvent(E)=1);
  if not ReadEvents(Key) or (Key<>keyRight) then
    raise Exception.Create('SDL arrow input failed');
  Game.Advance(Key,0);
  Draw;
  if (Game.Phase<>playing) or (Game.Me.Pos<>Dw+2) or
     (Pixels[(Height-3)*Width+10]<>$FFFFFFFF) or (Pixels[(Height-4)*Width+10]<>$FF000000) then
    raise Exception.Create('Unexpected first move or player sprite');
  E.Sym := 27;
  Check(SDL_PushEvent(E)=1);
  if ReadEvents(Key) then raise Exception.Create('Escape did not quit');
  WriteLn('Xonix SDL2 input and rendering OK');
end;

{$endif}
procedure Play;
var Key: TKey; Deadline,NowMs: QWord;
begin
  Game.Init;
  Game.Advance(noKey,0);
  Draw;
  {$if not defined(ultibo) and not defined(EX_RPI_BARE)}
  if ParamStr(1)='--smoke' then begin
    SmokeTest;
    Exit;
  end;
  {$endif}
  Key := noKey;
  Deadline := GetTickCount64+15*TickMs;
  while ReadEvents(Key) do begin
    NowMs := GetTickCount64;
    if (NowMs>=Deadline) or ((Game.Phase<>playing) and (Key<>noKey)) then begin
      Game.Advance(Key,NowMs);
      Key := noKey;
      Draw;
      if Game.Phase=playing then Deadline := NowMs+2*TickMs
      else Deadline := NowMs+15*TickMs;
    end;
    Sleep(3);
  end;
end;

{$if defined(ultibo) or defined(EX_RPI_BARE)}
procedure StartGame;
begin
  if Host<>nil then Exit;
  Host:=TRpiGraph.CreatePanel(Width,Height);
  try
    Play
  finally
    Host.Free;
    Host:=nil
  end
end;
{$else}
begin
  {$ifdef Darwin}
  { AppKit expects non-trapping floating-point arithmetic during SDL startup
    and event handling. This executable owns the GUI thread until exit. }
  SetExceptionMask([exInvalidOp, exDenormalized, exZeroDivide, exOverflow,
                    exUnderflow, exPrecision]);
  {$endif}
  Check(SDL_Init(SDL_INIT_VIDEO)=0);
  try
    Window := SDL_CreateWindow('Xonix',SDL_WINDOWPOS_CENTERED,SDL_WINDOWPOS_CENTERED,
      Width,Height*2,0);
    Check(Window<>nil);
    Renderer := SDL_CreateRenderer(Window,-1,0);
    Check(Renderer<>nil);
    Texture := SDL_CreateTexture(Renderer,SDL_PIXELFORMAT_ARGB8888,1,Width,Height);
    Check(Texture<>nil);
    Play;
  finally
    if Texture<>nil then SDL_DestroyTexture(Texture);
    if Renderer<>nil then SDL_DestroyRenderer(Renderer);
    if Window<>nil then SDL_DestroyWindow(Window);
    SDL_Quit;
  end;
{$endif}
end.

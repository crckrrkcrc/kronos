unit ExSDLGraph;
{$mode objfpc}{$H+}{$B-}
interface
uses ExScreen, ExPmWM, ExValues;

type
  TSDLGraph = class
  private
    Audio: Cardinal;
    Window,Renderer,Texture: Pointer;
    Desktop: TDesktop;
    Palette: ICell;
    Keys,W,H,LastX,LastY: Integer;
    Pixels: array[0..ScreenHeight-1,0..ScreenWidth-1] of Cardinal;
  public
    Quit,EditorKeys,PrintRequested: Boolean;
    Key,DX,DY,Buttons: Integer;
    constructor CreatePanel(const Title: string; Width,Height: Integer);
    procedure Draw(const Frame: array of Cardinal);
    procedure Tone(Period: Integer);
    procedure PushKey(Sym: Integer);
    constructor Create(D: TDesktop; Editor: Boolean=False);
    destructor Destroy; override;
    function Pump(Timeout: Integer): Boolean;
    procedure Present;
    procedure PushMotion(X,Y: Integer);
    procedure PushClick(X,Y: Integer; Down: Boolean);
  end;

implementation
uses Math, SysUtils;

const
  Lib='SDL2';
  Centered=$2FFF0000;
  Motion=$400; ButtonDown=$401; ButtonUp=$402;

type
  TAudioSpec = record
    Rate: LongInt;
    Format: Word;
    Channels,Silence: Byte;
    Samples,Padding: Word;
    Size: Cardinal;
    Callback,UserData: Pointer
  end;
  TEvent = record
    Kind,Stamp,WindowID,Which,Buttons: Cardinal;
    X,Y: LongInt;
    Pad: array[28..55] of Byte;
  end;

function SDL_Init(Flags: Cardinal): Integer; cdecl; external Lib;
function SDL_InitSubSystem(Flags: Cardinal): Integer; cdecl; external Lib;
function SDL_OpenAudioDevice(Device: PChar; Capture: Integer; constref Desired: TAudioSpec;
                             Obtained: Pointer; Changes: Integer): Cardinal; cdecl; external Lib;
procedure SDL_CloseAudioDevice(Device: Cardinal); cdecl; external Lib;
procedure SDL_ClearQueuedAudio(Device: Cardinal); cdecl; external Lib;
function SDL_QueueAudio(Device: Cardinal; Data: Pointer; Len: Cardinal): Integer; cdecl; external Lib;
procedure SDL_PauseAudioDevice(Device: Cardinal; Pause: Integer); cdecl; external Lib;
procedure SDL_Quit; cdecl; external Lib;
function SDL_GetError: PChar; cdecl; external Lib;
function SDL_CreateWindow(Title: PChar; X,Y,W,H,Flags: Integer): Pointer; cdecl; external Lib;
procedure SDL_DestroyWindow(Window: Pointer); cdecl; external Lib;
function SDL_CreateRenderer(Window: Pointer; Index,Flags: Integer): Pointer; cdecl; external Lib;
procedure SDL_DestroyRenderer(Renderer: Pointer); cdecl; external Lib;
function SDL_CreateTexture(Renderer: Pointer; Fmt,Access,W,H: Integer): Pointer; cdecl; external Lib;
procedure SDL_DestroyTexture(Texture: Pointer); cdecl; external Lib;
function SDL_UpdateTexture(Texture,Rect,Pixels: Pointer; Pitch: Integer): Integer; cdecl; external Lib;
function SDL_RenderCopy(Renderer,Texture,Src,Dst: Pointer): Integer; cdecl; external Lib;
procedure SDL_RenderPresent(Renderer: Pointer); cdecl; external Lib;
procedure SDL_SetWindowTitle(Window: Pointer; Title: PChar); cdecl; external Lib;
function SDL_ShowCursor(Toggle: Integer): Integer; cdecl; external Lib;
function SDL_WaitEventTimeout(var E: TEvent; Millis: Integer): Integer; cdecl; external Lib;
function SDL_PushEvent(var E: TEvent): Integer; cdecl; external Lib;

procedure Check(OK: Boolean);
begin if not OK then raise Exception.Create(SDL_GetError) end;

constructor TSDLGraph.Create(D: TDesktop; Editor: Boolean);
begin
  CreatePanel('Excelsior | pmWM | Esc',ScreenWidth,ScreenHeight);
  Desktop:=D; Palette:=D.Palette;
  EditorKeys:=Editor;
  if Editor then SDL_SetWindowTitle(Window,'Excelsior | bCAD');
  SDL_ShowCursor(0);
  D.Cursor.Mouse.Pump:=@Pump;
end;

constructor TSDLGraph.CreatePanel(const Title: string; Width,Height: Integer);
begin
  inherited Create;
  W:=Width; H:=Height; EditorKeys:=True;
  LastX:=W div 2; LastY:=H div 2;
  Check(SDL_Init($20)=0);
  Window:=SDL_CreateWindow(PChar(Title),Centered,Centered,W*2,H*2,0);
  Check(Window<>nil);
  Renderer:=SDL_CreateRenderer(Window,-1,0); Check(Renderer<>nil);
  Texture:=SDL_CreateTexture(Renderer,$16362004,1,W,H); Check(Texture<>nil);
end;

procedure TSDLGraph.Draw(const Frame: array of Cardinal);
begin
  if Length(Frame)<>W*H then raise Exception.Create('Invalid SDL frame size');
  Check(SDL_UpdateTexture(Texture,nil,@Frame[0],W*4)=0);
  Check(SDL_RenderCopy(Renderer,Texture,nil,nil)=0);
  SDL_RenderPresent(Renderer);
end;

procedure TSDLGraph.PushKey(Sym: Integer);
var E: TEvent;
begin
  E:=Default(TEvent); E.Kind:=$300; E.X:=Sym;
  Check(SDL_PushEvent(E)=1);
end;

procedure TSDLGraph.Tone(Period: Integer);
const Rate=44100;
var Spec: TAudioSpec; Samples: array[0..Rate div 3-1] of SmallInt;
    I: Integer; Step: Double;
begin
  if Period<=0 then raise Exception.Create('Invalid tone period');
  if Audio=0 then begin
    Check(SDL_InitSubSystem($10)=0);
    FillChar(Spec,SizeOf(Spec),0);
    Spec.Rate:=Rate; Spec.Format:=$8010; Spec.Channels:=1; Spec.Samples:=512;
    Audio:=SDL_OpenAudioDevice(nil,0,Spec,nil,0);
    Check(Audio<>0)
  end;
  Step:=2*Pi*1000000/Rate/Period;
  for I:=0 to High(Samples) do
    Samples[I]:=Round(7200*Sin(I*Step)*Min(1.0,I/180)*(1-I/High(Samples)));
  SDL_ClearQueuedAudio(Audio);
  Check(SDL_QueueAudio(Audio,@Samples,SizeOf(Samples))=0);
  SDL_PauseAudioDevice(Audio,0)
end;

destructor TSDLGraph.Destroy;
begin
  if Audio<>0 then SDL_CloseAudioDevice(Audio);
  if Desktop<>nil then Desktop.Cursor.Mouse.Pump:=nil;
  if Texture<>nil then SDL_DestroyTexture(Texture);
  if Renderer<>nil then SDL_DestroyRenderer(Renderer);
  if Window<>nil then SDL_DestroyWindow(Window);
  SDL_Quit;
  inherited Destroy;
end;

procedure TSDLGraph.Present;
var Colors: array[0..15] of Cardinal;
    Planes: array[0..3] of Cardinal;
    I,J,X,Y,K,Index: Integer; C: ICell;
  function Level(const Field: string): Cardinal;
  begin Result:=EnsureRange(C.V.Field(Field).V.N,0,3)*85 end;
begin
  for I:=0 to 15 do begin
    C:=Palette.V.Item(I);
    Colors[I]:=$FF000000 or (Level('r') shl 16) or (Level('g') shl 8) or Level('b');
  end;
  for Y:=0 to ScreenHeight-1 do
    for X:=0 to ScreenWidth div 32-1 do begin
      Index:=(Desktop.Display.H-ScreenHeight+Y)*Desktop.Display.Stride+X;
      for I:=0 to 3 do Planes[I]:=Cardinal(Desktop.Display.Planes[I].V.Item(Index).V.N);
      for J:=0 to 31 do begin
        K:=0;
        for I:=0 to 3 do if Odd(Planes[I] shr J) then K:=K or (1 shl I);
        Pixels[Y,32*X+J]:=Colors[K];
      end;
    end;
  Check(SDL_UpdateTexture(Texture,nil,@Pixels,ScreenWidth*4)=0);
  Check(SDL_RenderCopy(Renderer,Texture,nil,nil)=0);
  SDL_RenderPresent(Renderer);
end;

function TSDLGraph.Pump(Timeout: Integer): Boolean;
var E: TEvent; X,Y,Button: Integer;
begin
  Result:=False;
  DX:=0; DY:=0; Buttons:=-1;
  if Quit or (SDL_WaitEventTimeout(E,Timeout)=0) then Exit;
  case E.Kind of
    $100: Quit:=True;
    $300: begin { SDL_Keysym.sym at byte 20 }
      if (Desktop=nil) and (E.X=$40000045) then Quit:=True
      else if not EditorKeys then Quit:=E.X=27
      else case E.X of
        8,9,13,27,32..126: begin
          Key:=E.X;
          if E.Y and 3<>0 then case Key of
            61: Key:=43;
            56: Key:=42
          end;
          if (Key in [97..122]) and (E.Y and 3<>0) then Dec(Key,32);
        end;
        127: Key:=136;
        $40000043: if Desktop<>nil then PrintRequested:=True; { F10 }
        $40000049: Key:=137; { Insert }
        $4000003A: Key:=138; { F1, Labtam insert line }
        $4000004A: Key:=134;
        $4000004D: Key:=135;
        $40000052: Key:=128;
        $40000051: Key:=129;
        $4000004F: Key:=130;
        $40000050: Key:=131;
        $4000004B: Key:=132;
        $4000004E: Key:=133;
      end;
    end;
    Motion,ButtonDown,ButtonUp: begin
      X:=E.X div 2; Y:=H-1-E.Y div 2;
      if Desktop=nil then begin
        DX:=X-LastX; DY:=Y-LastY; LastX:=X; LastY:=Y
      end else if (X<>Desktop.Cursor.X) or (Y<>Desktop.Cursor.Y) then
        Desktop.Cursor.Mouse.Push(X-Desktop.Cursor.X,Y-Desktop.Cursor.Y,Keys);
      if E.Kind<>Motion then begin
        Button:=E.Buttons and 255;
        if (Button>=1) and (Button<=3) then begin
          Button:=1 shl (Button-1);
          if E.Kind=ButtonDown then Keys:=Keys or Button else Keys:=Keys and not Button;
          if Desktop<>nil then Desktop.Cursor.Mouse.Push(0,0,Keys);
        end;
      end;
      Buttons:=Keys; Result:=True;
    end;
  end;
end;

procedure TSDLGraph.PushMotion(X,Y: Integer);
var E: TEvent;
begin
  E:=Default(TEvent);
  E.Kind:=Motion; E.X:=X*2; E.Y:=(H-1-Y)*2;
  Check(SDL_PushEvent(E)=1);
end;

procedure TSDLGraph.PushClick(X,Y: Integer; Down: Boolean);
var E: TEvent;
begin
  E:=Default(TEvent);
  if Down then E.Kind:=ButtonDown else E.Kind:=ButtonUp;
  E.Buttons:=1; E.X:=X*2; E.Y:=(H-1-Y)*2;
  Check(SDL_PushEvent(E)=1);
end;
end.

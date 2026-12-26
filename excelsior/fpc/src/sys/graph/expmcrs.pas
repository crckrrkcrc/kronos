unit ExPmCrs;
{$mode objfpc}{$H+}{$B-}
interface
uses ExValues, ExBMG, ExScreen;

type
  TMouseEvent = record DX,DY,Keys: Integer end;
  TInputPump = function(Timeout: Integer): Boolean of object;
  TPointerDevice = class
  private
    Events: array[0..255] of TMouseEvent;
    Head,Count: Integer;
    Error: Cardinal;
    Done: Boolean;
    function Ready(Timeout: Integer): Boolean;
  public
    State: ICell;
    Pump: TInputPump;
    constructor Create;
    procedure Push(DX,DY,Keys: Integer);
    function Pop(out E: TMouseEvent): Boolean;
    function Lookup(const Op: string): ICell;
    procedure Call(const Op: string; const A: array of ICell; out Value: ICell);
  end;
  TCursor = class
  private
    Shapes: array[-15..15] of record
      DX,DY,Size,Color: Integer;
      Clip: TBox;
      Ink,Outline: array[0..31] of Cardinal;
    end;
    CurrentClip: TBox;
    Saved: array[0..31,0..31] of Byte;
    Map: TRaster;
    Done: Boolean;
    Error: Cardinal;
    procedure Draw(Show: Boolean);
    procedure Define(N,DX,DY,Color: Integer; const Rows: array of Cardinal);
    procedure Clamp(var U,V: Integer);
  public
    Visible: Boolean;
    X,Y,Style: Integer;
    Mouse: TPointerDevice;
    constructor Create(const Display: TRaster);
    destructor Destroy; override;
    procedure Toggle(Show: Boolean);
    procedure Move(U,V: Integer);
    procedure ReadPosition(out U,V: Integer);
    function Lookup(const Op: string): ICell;
    procedure Call(const Op: string; const A: array of ICell);
  end;
const
  {$I pmicons.inc}
implementation
uses Math, SysUtils, ExDefErrors;

constructor TPointerDevice.Create;
begin
  inherited Create;
  State:=Scalar('CPD.STATUS');
  State.V.AddField('type',Num(1)); State.V.AddField('nokeys',Num(3));
  State.V.AddField('rel',Bool(True));
  State.V.AddField('x_max',Num(ScreenWidth-1)); State.V.AddField('y_max',Num(ScreenHeight-1));
  State.V.AddField('x',Num(0)); State.V.AddField('y',Num(0));
  State.V.AddField('keys',Scalar('BITSET'));
  Done:=True;
end;

procedure TPointerDevice.Push(DX,DY,Keys: Integer);
var I: Integer;
begin
  if Count=Length(Events) then begin Head:=(Head+1) mod Length(Events); Dec(Count) end;
  I:=(Head+Count) mod Length(Events);
  Events[I].DX:=DX; Events[I].DY:=DY; Events[I].Keys:=Keys and 7;
  Inc(Count);
end;

function TPointerDevice.Ready(Timeout: Integer): Boolean;
begin
  if (Count=0) and Assigned(Pump) then Pump(Timeout);
  Result:=Count>0;
end;

function TPointerDevice.Pop(out E: TMouseEvent): Boolean;
begin
  Result:=Ready(0);
  if not Result then Exit;
  E:=Events[Head]; Head:=(Head+1) mod Length(Events); Dec(Count);
  State.V.Field('x').V.N:=E.DX; State.V.Field('y').V.N:=E.DY;
  State.V.Field('keys').V.N:=E.Keys;
  Done:=True;
end;

function TPointerDevice.Lookup(const Op: string): ICell;
begin
  case Op of
    'state': Result:=Builtin('ADR',[State]);
    'done': Result:=Bool(Done);
    'error': Result:=Num(Error);
  else raise EMxFault.Create(Op) end;
end;

procedure TPointerDevice.Call(const Op: string; const A: array of ICell; out Value: ICell);
var E: TMouseEvent; Status: ICell; Cmd: Integer;
  procedure Reset;
  begin
    Head:=0; Count:=0;
    State.V.Field('x').V.N:=0; State.V.Field('y').V.N:=0; State.V.Field('keys').V.N:=0;
  end;
  procedure Restore(const S: ICell);
  begin
    if (S.V.Kind<>'CPD.STATUS') or (S.V.Field('nokeys').V.N<>3) or
       not S.V.Field('rel').V.Truth then begin Done:=False; Error:=K_bad_parm; Exit end;
    State.V.Put(S);
  end;
begin
  Done:=True; Value:=nil;
  case Op of
    'nop': ;
    'ready': begin Ready(0); Value:=Num(Count) end;
    'wait': Done:=Ready(Max(0,A[0].V.N));
    'read': begin
      Done:=Pop(E);
      if not Done then E:=Default(TMouseEvent);
      A[0].V.N:=E.DX; A[1].V.N:=E.DY; A[2].V.N:=E.Keys;
    end;
    'reset': Reset;
    'attach': begin
      if (A[0].V.AsText='mou0') or (A[0].V.AsText='/dev/mou0') then Reset
      else begin Done:=False; Error:=K_no_entry end;
      Exit;
    end;
    'restore': begin Restore(A[0]); Exit end;
    'ioctl': begin
      Cmd:=A[0].V.N;
      case Cmd of
        0,2: begin
          if Length(A)<2 then begin Done:=False; Error:=K_bad_parm; Exit end;
          Status:=A[1];
          if Status.V.Kind='SEQ' then begin
            if Status.V.Count=0 then begin Done:=False; Error:=K_bad_parm; Exit end;
            Status:=Status.V.Item(0);
          end;
          if Status.V.HasTarget then Status:=Status.V.Deref;
          if Cmd=2 then Restore(Status)
          else if Status.V.Kind='CPD.STATUS' then Status.V.Put(State)
          else Status.V.Put(Builtin('ADR',[State]));
        end;
        1: Reset;
      else Done:=False; Error:=K_inv_op end;
      Exit;
    end;
  else raise EMxFault.Create(Op) end;
  if not Done then Error:=K_time_out;
end;

constructor TCursor.Create(const Display: TRaster);
begin
  inherited Create;
  Map:=Display; Mouse:=TPointerDevice.Create;
  X:=ScreenWidth div 2; Y:=ScreenHeight div 2;
  Style:=-1; Done:=True;
  with CurrentClip do begin X:=0; Y:=6; W:=ScreenWidth-6; H:=ScreenHeight-6 end;
  Define(-1,0,13,1,Cursor_arrow); Define(-2,0,13,1,Cursor_rarrow);
  Define(-3,9,10,15,Cursor_clock); Define(-4,6,6,9,Cursor_cross);
  Define(-5,6,6,9,Cursor_xcross);
  with Shapes[-3].Clip do begin X:=10; Y:=11; Dec(W,16); Dec(H,16) end;
end;

destructor TCursor.Destroy;
begin
  Toggle(False); Mouse.Free;
  inherited Destroy;
end;

procedure TCursor.Define(N,DX,DY,Color: Integer; const Rows: array of Cardinal);
var I: Integer; V: Cardinal;
begin
  Shapes[N].DX:=DX+1; Shapes[N].DY:=DY+1;
  Shapes[N].Color:=Color; Shapes[N].Clip:=CurrentClip;
  with Shapes[N] do begin
    Size:=Length(Rows)+2;
    FillChar(Ink,SizeOf(Ink),0); FillChar(Outline,SizeOf(Outline),0);
    for I:=0 to High(Rows) do begin
      V:=Rows[I] and ((Cardinal(1) shl Length(Rows))-1);
      Ink[I+1]:=V shl 1;
      V:=V or (V shl 1);
      Outline[I+1]:=Outline[I+1] or V;
      Outline[I+2]:=V;
    end;
  end;
end;

procedure TCursor.Draw(Show: Boolean);
var I,J,U,V: Integer;
begin
  with Shapes[Style] do
    for J:=0 to Size-1 do for I:=0 to Size-1 do
      if Odd(Outline[J] shr I) then begin
        U:=X-DX+I; V:=Y-DY+Size-1-J;
        if (U<0) or (V<0) or (U>=ScreenWidth) or (V>=ScreenHeight) then Continue;
        if Show then begin
          Saved[J,I]:=Map.Pixel(U,V);
          Map.Paint(U,V,Map.Mask,Ord(Odd(Ink[J] shr I))*Color,0);
        end else Map.Paint(U,V,Map.Mask,Saved[J,I],0);
      end;
end;

procedure TCursor.Toggle(Show: Boolean);
begin
  if Visible<>Show then Draw(Show);
  Visible:=Show; Done:=True;
end;

procedure TCursor.Clamp(var U,V: Integer);
begin
  with CurrentClip do begin U:=EnsureRange(U,X,X+W-1); V:=EnsureRange(V,Y,Y+H-1) end;
end;

procedure TCursor.Move(U,V: Integer);
begin
  Clamp(U,V); Done:=True;
  if (X=U) and (Y=V) then Exit;
  if Visible then Draw(False);
  X:=U; Y:=V;
  if Visible then Draw(True);
end;

procedure TCursor.ReadPosition(out U,V: Integer);
var E: TMouseEvent; Keys: Integer;
begin
  U:=X; V:=Y; Keys:=Mouse.State.V.Field('keys').V.N;
  while Mouse.Pop(E) do begin
    if Keys<>E.Keys then Break;
    Inc(U,E.DX); Inc(V,E.DY);
    if Mouse.Count=0 then Break;
  end;
  Clamp(U,V);
end;

function TCursor.Lookup(const Op: string): ICell;
begin
  case Op of
    'x': Result:=Num(X);
    'y': Result:=Num(Y);
    'cur': Result:=Num(Style);
    'on': Result:=Bool(Visible);
    'clip': Result:=BlockValue(CurrentClip);
    'color': Result:=Builtin('BITSET',[Num(Shapes[Style].Color)]);
    'done': Result:=Bool(Done);
    'error': Result:=Num(Error);
    'arrow': Result:=Num(-1);
    'rarrow': Result:=Num(-2);
    'clock': Result:=Num(-3);
    'cross': Result:=Num(-4);
    'xcross': Result:=Num(-5);
  else raise EMxFault.Create(Op) end;
end;

procedure TCursor.Call(const Op: string; const A: array of ICell);
var U,V,N,I,L: Integer; R,B: TBox; Rows: array of Cardinal;
begin
  Done:=True;
  case Op of
    'move': begin Move(A[0].V.N,A[1].V.N); Exit end;
    'toggle': begin Toggle(A[0].V.Truth); Exit end;
    'read','monitor': begin
      ReadPosition(U,V);
      if Op='read' then begin A[0].V.N:=U; A[1].V.N:=V end else Move(U,V);
      Exit;
    end;
  end;
  N:=A[0].V.N;
  if (N< -15) or (N>15) then begin Done:=False; Error:=K_bad_parm; Exit end;
  case Op of
    'style': if Shapes[N].Size=0 then begin Done:=False; Error:=K_undef; Exit end;
    'setclip': begin
      B:=Default(TBox); B.W:=ScreenWidth; B.H:=ScreenHeight;
      R:=Cross(B,GetBox(A[1]));
      Done:=R.W>0;
    end;
    'setcolor': Done:=A[1].V.N<>0;
    'define': begin
      U:=A[1].V.N; V:=A[2].V.N; L:=A[3].V.N;
      Done:=(N>0) and (L>=2) and (L<=30) and (U>=0) and (U<L) and
            (V>=0) and (V<L) and (A[4].V.Count>=L);
      if Done then begin
        SetLength(Rows,L);
        for I:=0 to L-1 do Rows[I]:=Cardinal(A[4].V.Item(I).V.N);
      end;
    end;
  else raise EMxFault.Create(Op) end;
  if not Done then begin Error:=K_bad_parm; Exit end;
  if Visible then Draw(False);
  case Op of
    { setclip updates the saved style. pmCrs.m reloads it on style change. }
    'style': if N<>Style then begin Style:=N; CurrentClip:=Shapes[N].Clip end;
    'setclip': Shapes[N].Clip:=R;
    'setcolor': Shapes[N].Color:=A[1].V.N;
    'define': Define(N,U,V,Shapes[Style].Color,Rows);
  end;
  if Visible then begin Clamp(X,Y); Draw(True) end;
end;
end.

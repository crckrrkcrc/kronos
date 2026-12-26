unit ExLegacyVideo;
{$mode objfpc}{$H+}
interface
uses SysUtils;

type
  { A private four-colour Labtam surface. The bottom-left corner is (0,0).
    Four 12-pixel text rows are outside the drawing clip. }
  TLegacyVideo = class
  private
    Pixels: array[0..251,0..799] of Byte;
    procedure Dot(X,Y: Integer);
  public
    Mode,Color: Integer;
    Rows: array[0..3] of RawByteString;
    Cursor: array[0..3] of Integer;
    constructor Create;
    procedure Fill(Value: Integer);
    procedure Line(X,Y,U,V: Integer);
    procedure Circle(X,Y,R: Integer);
    procedure Rect(X,Y,U,V: Integer);
    procedure Track(X,Y,U,V,Size,Layer: Integer; Erase: Boolean);
    function Pixel(X,Y: Integer): Byte;
  end;

implementation

constructor TLegacyVideo.Create;
begin
  inherited Create;
  Color:=2; Mode:=1
end;

procedure TLegacyVideo.Fill(Value: Integer);
begin
  if not (Value in [0..3]) then Value:=0;
  FillChar(Pixels,SizeOf(Pixels),Value)
end;

procedure TLegacyVideo.Dot(X,Y: Integer);
begin
  if (X<0) or (X>799) or (Y<0) or (Y>251) then Exit;
  case Mode of
    0: Pixels[Y,X]:=Pixels[Y,X] xor Color;
    1: Pixels[Y,X]:=Color;
    2: Pixels[Y,X]:=Pixels[Y,X] or Color;
  end
end;

function TLegacyVideo.Pixel(X,Y: Integer): Byte;
begin Result:=Pixels[Y,X] end;

procedure TLegacyVideo.Line(X,Y,U,V: Integer);
var DX,DY,SX,SY,E,T: Int64;
    Lo,Hi: Double;
    function Clip(P,Q: Int64): Boolean;
    begin
      if P=0 then Exit(Q>=0);
      if P<0 then begin if Q/P>Lo then Lo:=Q/P end
      else if Q/P<Hi then Hi:=Q/P;
      Result:=Lo<=Hi
    end;
begin
  DX:=Int64(U)-X; DY:=Int64(V)-Y;
  Lo:=0; Hi:=1;
  if not (Clip(-DX,X) and Clip(DX,799-Int64(X)) and
          Clip(-DY,Y) and Clip(DY,251-Int64(Y))) then Exit;
  U:=X+Round(Hi*DX); V:=Y+Round(Hi*DY);
  X:=X+Round(Lo*DX); Y:=Y+Round(Lo*DY);
  DX:=Abs(U-X); DY:=-Abs(V-Y);
  if X<U then SX:=1 else SX:=-1;
  if Y<V then SY:=1 else SY:=-1;
  E:=DX+DY;
  repeat
    Dot(X,Y);
    if (X=U) and (Y=V) then Break;
    T:=2*E;
    if T>=DY then begin Inc(E,DY); Inc(X,SX) end;
    if T<=DX then begin Inc(E,DX); Inc(Y,SY) end
  until False
end;

procedure TLegacyVideo.Circle(X,Y,R: Integer);
var I,J: Integer;
begin
  if (R<0) or (R>32767) then Exit;
  { Labtam pixels are twice as tall as they are wide. Cover each
    outline pixel once so drawing the cursor twice restores the surface. }
  for I:=0 to R do begin
    J:=Round(Sqrt(R*R-I*I)/2);
    Dot(X+I,Y+J);
    if I<>0 then Dot(X-I,Y+J);
    if J<>0 then begin
      Dot(X+I,Y-J);
      if I<>0 then Dot(X-I,Y-J)
    end
  end
end;

procedure TLegacyVideo.Rect(X,Y,U,V: Integer);
var I: Integer;
begin
  if Y>V then begin I:=Y; Y:=V; V:=I end;
  if Y<0 then Y:=0;
  if V>251 then V:=251;
  for I:=Y to V do Line(X,I,U,I)
end;

procedure TLegacyVideo.Track(X,Y,U,V,Size,Layer: Integer; Erase: Boolean);
var I,J: Integer;
    DX,DY,D,T,P,Q,Radius: Double;
begin
  Color:=Layer and 3;
  if Erase then Mode:=0 else Mode:=2;
  if Size<=1 then begin Line(X,Y,U,V); Exit end;
  DX:=Double(U)-X; DY:=Double(V)-Y; D:=DX*DX+DY*DY;
  Radius:=Size/2;
  { Visit each covered pixel once, including in complement mode. }
  for J:=0 to 251 do for I:=0 to 799 do begin
    P:=Double(I)-X; Q:=Double(J)-Y;
    if D>0 then begin
      T:=(P*DX+Q*DY)/D;
      if T<0 then T:=0 else if T>1 then T:=1;
      P:=P-T*DX; Q:=Q-T*DY
    end;
    if P*P+Q*Q<=Radius*Radius then Dot(I,J)
  end
end;
end.

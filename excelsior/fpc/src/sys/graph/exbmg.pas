unit ExBMG;
{$mode objfpc}{$H+}{$B-}{$modeswitch advancedrecords}
interface
uses SysUtils, ExValues, ExFonts;

type
  TBox = record X,Y,W,H: Integer end;
  TRaster = record
    W,H,Stride,Mask: Integer;
    Planes: array[0..7] of ICell;
    procedure Init(Width,Height,Depth: Integer);
    procedure Bind(const Map: ICell);
    function Pixel(X,Y: Integer): Integer;
    procedure Paint(X,Y,Layers,Color,Mode: Integer);
    procedure Clear;
  end;
  TBrush = record
    Map: TRaster;
    Clip: TBox;
    Mode,Mask,Color,Back,ZX,ZY: Integer;
    procedure Bind(const Tool: ICell);
    procedure Dot(X,Y,Ink: Integer);
    procedure Scroll(DX,DY: Integer);
    procedure Line(X,Y,U,V: Integer);
    procedure Dash(X,Y,U,V: Integer; var Pattern: Cardinal);
    procedure RoundShape(XC,YC,R: Integer; Filled,Arc: Boolean; AX,AY,BX,BY: Integer);
    procedure Arc3(X,Y,U,V,P,Q: Integer);
    procedure Ring(XC,YC,R1,R2: Integer);
    procedure Ellipse(XC,YC,A,B: Integer; Filled: Boolean);
    procedure Triangle(X,Y,U,V,P,Q: Integer);
    procedure Blit(X,Y: Integer; const Src: TBrush; Region: TBox);
    procedure Tile(Region: TBox; W,H: Integer; const Bits: ICell);
    procedure Rect(X,Y,U,V: Integer; Frame: Boolean);
    function Text(X,Y: Integer; F: TFontCell; const S: RawByteString): Integer;
  end;

function BlockValue(const B: TBox): ICell;
function GetBox(const B: ICell): TBox;
function Cross(const A,B: TBox): TBox;
function NewTool(W,H,Mask: Integer): ICell;
function NewMap: ICell;

implementation
uses Math;

function BlockValue(const B: TBox): ICell;
begin
  Result := Scalar('BMG.BLOCK');
  Result.V.AddField('x',Num(B.X)); Result.V.AddField('y',Num(B.Y));
  Result.V.AddField('w',Num(B.W)); Result.V.AddField('h',Num(B.H));
end;

function GetBox(const B: ICell): TBox;
begin
  Result.X := B.V.Field('x').V.N; Result.Y := B.V.Field('y').V.N;
  Result.W := B.V.Field('w').V.N; Result.H := B.V.Field('h').V.N;
end;

function Cross(const A,B: TBox): TBox;
var R,T: Int64;
begin
  Result.X := Max(A.X,B.X); Result.Y := Max(A.Y,B.Y);
  R := Min(Int64(A.X)+A.W,Int64(B.X)+B.W);
  T := Min(Int64(A.Y)+A.H,Int64(B.Y)+B.H);
  if (R<=Result.X) or (T<=Result.Y) then Exit(Default(TBox));
  Result.W := R-Result.X; Result.H := T-Result.Y;
end;

function NewTool(W,H,Mask: Integer): ICell;
var B: TBox;
begin
  B := Default(TBox); B.W := W; B.H := H;
  Result := Scalar('BMG.TOOL');
  Result.V.AddField('mode',Num(0));
  Result.V.AddField('clip',BlockValue(B));
  Result.V.AddField('mask',Builtin('BITSET',[Num(Mask)]));
  Result.V.AddField('color',Builtin('BITSET',[Num(Mask)]));
  Result.V.AddField('back',Scalar('BITSET'));
  Result.V.AddField('zX',Num(0)); Result.V.AddField('zY',Num(0));
end;

function NewMap: ICell;
begin
  Result := Scalar('BMG.BMD');
  Result.V.AddField('W',Num(0)); Result.V.AddField('H',Num(0));
  Result.V.AddField('WPL',Num(0)); Result.V.AddField('mask',Scalar('BITSET'));
  Result.V.AddField('BASE',Scalar('ADDRESS')); Result.V.AddField('PATTERN',Scalar('BITSET'));
  Result.V.AddField('layers',Vector(8,Scalar('ADDRESS')));
end;

procedure TRaster.Init(Width,Height,Depth: Integer);
var I: Integer;
begin
  if (Width<0) or (Height<0) or (Width>4096) or (Height>4096) or
     (Depth<1) or (Depth>8) then raise EMxFault.Create('Invalid bitmap dimensions');
  Self := Default(TRaster);
  W := Width; H := Height; Stride := (W+31) div 32; Mask := (1 shl Depth)-1;
  for I := 0 to Depth-1 do Planes[I] := Vector(Stride*H,Scalar('BITSET'));
end;

procedure TRaster.Bind(const Map: ICell);
var B: ICell; I: Integer;
begin
  B := Map.V.Deref;
  W := B.V.Field('W').V.N; H := B.V.Field('H').V.N;
  Stride := B.V.Field('WPL').V.N; Mask := B.V.Field('mask').V.N and 255;
  if (W<0) or (H<0) or (Int64(Stride)*32<W) then raise EMxFault.Create('Invalid bitmap stride');
  for I := 0 to 7 do if Odd(Mask shr I) then begin
    Planes[I] := B.V.Field('layers').V.Item(I).V.Deref;
    if Int64(Stride)*H>Planes[I].V.Count then raise EMxFault.Create('Short bitmap layer');
  end;
end;

function TRaster.Pixel(X,Y: Integer): Integer;
var I,Index: Integer;
begin
  Result := 0;
  if (X<0) or (Y<0) or (X>=W) or (Y>=H) then Exit;
  Index := (H-1-Y)*Stride+X div 32;
  for I := 0 to 7 do
    if Odd(Mask shr I) and Odd(Cardinal(Planes[I].V.Item(Index).V.N) shr (X mod 32)) then
      Result := Result or (1 shl I);
end;

procedure TRaster.Paint(X,Y,Layers,Color,Mode: Integer);
var I,Index: Integer; Bit,V: Cardinal; Cell: ICell;
begin
  if (X<0) or (Y<0) or (X>=W) or (Y>=H) then Exit;
  Index := (H-1-Y)*Stride+X div 32;
  Bit := Cardinal(1) shl (X mod 32);
  Layers := Layers and Mask;
  if Mode<>0 then Layers := Layers and Color;
  for I := 0 to 7 do if Odd(Layers shr I) then begin
    Cell := Planes[I].V.Item(Index);
    V := Cardinal(Cell.V.N);
    case Mode of
      0,1: if Odd(Color shr I) then V := V or Bit else V := V and not Bit;
      2: V := V xor Bit;
      3: V := V and not Bit;
    else raise EMxFault.Create('Unknown BMG mode') end;
    Cell.V.N := LongInt(V);
  end;
end;

procedure TRaster.Clear;
var I,J: Integer;
begin
  for I := 0 to 7 do if Odd(Mask shr I) then
    for J := 0 to H*Stride-1 do Planes[I].V.Item(J).V.N := 0;
end;

procedure TBrush.Bind(const Tool: ICell);
begin
  Clip := GetBox(Tool.V.Field('clip'));
  ZX := Tool.V.Field('zX').V.N; ZY := Tool.V.Field('zY').V.N;
  Mode := Tool.V.Field('mode').V.N; Mask := Tool.V.Field('mask').V.N;
  Color := Tool.V.Field('color').V.N; Back := Tool.V.Field('back').V.N;
end;

procedure TBrush.Dot(X,Y,Ink: Integer);
begin
  if (X>=Clip.X) and (Y>=Clip.Y) and (Int64(X)-Clip.X<Clip.W) and (Int64(Y)-Clip.Y<Clip.H) then
    Map.Paint(X+ZX,Y+ZY,Mask,Ink,Mode);
end;

procedure TBrush.Line(X,Y,U,V: Integer);
var Pattern: Cardinal;
begin
  Pattern := High(Cardinal);
  Dash(X,Y,U,V,Pattern);
end;

{$I exdrawing.inc}

procedure TBrush.Dash(X,Y,U,V: Integer; var Pattern: Cardinal);
var DX,DY,D,I,N,Step,T: Integer;
begin
  if X>U then begin T:=X; X:=U; U:=T; T:=Y; Y:=V; V:=T end;
  if (Int64(U)-X>1048576) or (Abs(Int64(V)-Y)>1048576) then raise EMxFault.Create('Line bounds');
  DX := U-X; DY := Abs(V-Y);
  if V>Y then Step := 1 else Step := -1;
  { Kronos3vm drawline tests the accumulated error before advancing it. }
  N := Max(DX,DY); D := -N;
  for I := 0 to N do begin
    if Odd(Pattern) then Dot(X,Y,Color);
    Pattern := RorDWord(Pattern,1);
    if I=N then Break;
    if (DX=DY) or (D>0) then begin
      if DX>DY then Inc(Y,Step) else Inc(X);
      Dec(D,2*N);
    end;
    if DX>DY then Inc(X) else Inc(Y,Step);
    Inc(D,2*Min(DX,DY));
  end;
end;

procedure TBrush.Rect(X,Y,U,V: Integer; Frame: Boolean);
var T,J: Integer;
begin
  if X>U then begin T:=X; X:=U; U:=T end;
  if Y>V then begin T:=Y; Y:=V; V:=T end;
  if Frame and (X<U) and (Y<V) then begin
    Line(X+1,Y,U,Y); Line(U,Y+1,U,V);
    Line(U-1,V,X,V); Line(X,V-1,X,Y);
  end else begin
    X := Max(X,Max(Clip.X,-ZX)); U := Min(U,Min(Clip.X+Clip.W-1,Map.W-1-ZX));
    if X>U then Exit;
    for J := Max(Y,Max(Clip.Y,-ZY)) to Min(V,Min(Clip.Y+Clip.H-1,Map.H-1-ZY)) do
      Line(X,J,U,J);
  end;
end;

procedure TBrush.Scroll(DX,DY: Integer);
var Region,Bounds: TBox;
    I,J,X,Y: Integer;
    SX,SY: Int64;
begin
  if (DX=0) and (DY=0) then Exit;
  Bounds.X := -ZX; Bounds.Y := -ZY; Bounds.W := Map.W; Bounds.H := Map.H;
  Region := Cross(Clip,Bounds);
  { Read from the old image before overwriting each source pixel. }
  for J := 0 to Region.H-1 do begin
    if DY<0 then Y := Region.Y+Region.H-1-J else Y := Region.Y+J;
    SY := Int64(Y)+DY;
    for I := 0 to Region.W-1 do begin
      if DX<0 then X := Region.X+Region.W-1-I else X := Region.X+I;
      SX := Int64(X)+DX;
      if (SX>=Region.X) and (SX<Region.X+Region.W) and
         (SY>=Region.Y) and (SY<Region.Y+Region.H) then
        Map.Paint(X+ZX,Y+ZY,Mask,Map.Pixel(SX+ZX,SY+ZY),0)
      else Dot(X,Y,Color);
    end;
  end;
end;

function TBrush.Text(X,Y: Integer; F: TFontCell; const S: RawByteString): Integer;
var I,J,K,C,A: Integer;
begin
  for I := 1 to Length(S) do begin
    C := Ord(S[I]); A := F.Advance(C);
    for J := 0 to F.H-1 do
      for K := 0 to Max(A+F.PropX[C],Integer(F.CellX[C])+F.CellW[C])-1 do
        if F.Ink(C,K,J) then Dot(X+K-F.PropX[C],Y+J,Color)
        else Dot(X+K-F.PropX[C],Y+J,Back);
    Inc(X,A);
  end;
  Result := X;
end;
end.

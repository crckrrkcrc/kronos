unit ExScreen;
{$mode objfpc}{$H+}{$B-}
interface
uses ExValues, ExBMG;

const
  ScreenWidth = 480;
  ScreenHeight = 360;
  ScreenDepth = 4;

type
  TGraphScreen = class
  private
    procedure Fail(Code: Cardinal);
  public
    State: ICell;
    Display: TRaster;
    Done: Boolean;
    Error: Cardinal;
    constructor Create;
    procedure Attach;
    procedure Control(const Name: string; const A: array of ICell);
  end;

function NewColor: ICell;

implementation
uses ExDefScreen, ExDefErrors;

function NewColor: ICell;
begin
  Result := Scalar('Screen.COLOR');
  Result.V.AddField('r',Num(0)); Result.V.AddField('g',Num(0)); Result.V.AddField('b',Num(0));
end;

constructor TGraphScreen.Create;
const Fields: array[0..11] of string = ('type','kind','W','H','bpp','ldcx','ldcy',
  'dx','dy','xpix','ypix','RGB');
var I: Integer;
begin
  inherited Create;
  Done := True;
  State := Scalar('Screen.STATUS');
  for I := Low(Fields) to High(Fields) do State.V.AddField(Fields[I],Num(0));
  State.V.AddField('pal',Vector(0,NewColor));
  State.V.AddField('ext',Scalar('ADDRESS'));
end;

procedure TGraphScreen.Attach;
var I,J,Level: Integer; D,C: ICell;
begin
  if Display.W<>0 then Exit;
  { IGD480 has four 512x512 planes behind the visible 480x360 screen. }
  Display.Init(512,512,ScreenDepth);
  State.V.Field('W').V.N := ScreenWidth; State.V.Field('H').V.N := ScreenHeight;
  State.V.Field('type').V.N := $49; State.V.Field('kind').V.N := K_bitmap;
  State.V.Field('bpp').V.N := ScreenDepth; State.V.Field('RGB').V.N := 4;
  State.V.Field('dx').V.N := 16; State.V.Field('dy').V.N := 1;
  State.V.Field('xpix').V.N := 1; State.V.Field('ypix').V.N := 1;
  State.V.Field('pal').V.Resize(16);
  for I := 0 to 15 do begin
    C := State.V.Field('pal').V.Item(I);
    if I=8 then begin Level := 1; J := 7 end
    else begin Level := 2+Ord(I>8); J := I end;
    C.V.Field('r').V.N := (J and 1)*Level;
    C.V.Field('g').V.N := ((J shr 1) and 1)*Level;
    C.V.Field('b').V.N := ((J shr 2) and 1)*Level;
  end;
  D := NewMap;
  D.V.Field('W').V.N := Display.W; D.V.Field('H').V.N := Display.H;
  D.V.Field('WPL').V.N := Display.Stride; D.V.Field('mask').V.N := Display.Mask;
  D.V.Field('PATTERN').V.N := -1;
  for I := 0 to ScreenDepth-1 do
    D.V.Field('layers').V.Item(I).V.Put(Builtin('ADR',[Display.Planes[I]]));
  State.V.Field('ext').V.Put(Builtin('ADR',[D]));
end;

procedure TGraphScreen.Fail(Code: Cardinal);
begin Done := False; Error := Code end;

procedure TGraphScreen.Control(const Name: string; const A: array of ICell);
var X,Y,N,I: Integer;
begin
  Done := True;
  if Name='Screen.attach' then begin
    if (A[0].V.AsText<>'/dev/scr0') and (A[0].V.AsText<>'scr0') then Fail(K_no_entry)
    else Attach;
    Exit;
  end;
  if (Name='Screen.refresh') or (Name='Screen.refreshw') then begin
    X := A[0].V.N; Y := A[1].V.N;
    if (A[2].V.N<=0) or (A[3].V.N<=0) then Exit;
    if (X<0) or (Y<0) or (Int64(X)+A[2].V.N>State.V.Field('W').V.N)
      or (Int64(Y)+A[3].V.N>State.V.Field('H').V.N) then Fail(K_bad_parm)
    else Fail(K_inv_op); { IGD480 has no explicit refresh command. }
    Exit;
  end;
  Attach;
  case Name of
    'Screen.nop': ;
    'Screen.loophole': if A[0].V.N<>K_bitmap then Fail(K_unsuitable)
      else A[1].V.Put(State.V.Field('ext'));
    'Screen.set_ldcx','Screen.set_ldcy': begin
      X := A[0].V.N;
      if (X<0) or (X>511) then Fail(K_bad_parm)
      else State.V.Field(System.Copy(Name,12,4)).V.N := ((X+15) div 16)*16;
    end;
    'Screen.set_palette': begin
      X := A[1].V.N; N := A[2].V.N;
      if (X<0) or (N<=0) or (Int64(X)+N>16) or (X+N>A[0].V.Count) then Fail(K_bad_parm)
      else for I := X to X+N-1 do State.V.Field('pal').V.Item(I).V.Put(A[0].V.Item(I));
    end;
  else Fail(K_inv_op) end;
end;
end.

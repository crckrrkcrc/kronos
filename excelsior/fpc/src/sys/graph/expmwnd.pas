unit ExPmWnd;
{$mode objfpc}{$H+}{$B-}
interface
uses ExValues, ExBMG, ExScreen;

type
  TWindowStack = class
  private
    Items: array of record
      Ref: ICell;
      Image: TRaster;
    end;
    Depth: Integer;
    Painting: Boolean;
    function VisibleMask(I,X,Y: Integer): Integer;
    procedure Transfer(I: Integer; R: TBox; var Map: TRaster; Save: Boolean);
    function Index(const Ref: ICell): Integer;
    function Bounds(I: Integer): TBox;
    function Add: ICell;
    procedure Resize(I,W,H: Integer);
    procedure Reorder(I,J: Integer);
  protected
    procedure Decorate(const Ref: ICell; const Area: TBox); virtual;
  public
    Display: TRaster;
    Error: Cardinal;
    Done: Boolean;
    constructor Create(Screen: TGraphScreen);
    procedure Refresh(const Area: TBox);
    function Lookup(const Name: string): ICell;
    function Call(const Op: string; const A: array of ICell): ICell;
    function Surface(const Ref: ICell; out Map: TRaster): Boolean;
    procedure Changed(const Ref: ICell; var Map: TRaster);
  end;

implementation
uses SysUtils, Math, ExDefErrors;

constructor TWindowStack.Create(Screen: TGraphScreen);
begin
  inherited Create;
  Screen.Attach;
  Depth := ScreenDepth;
  Display := Screen.Display;
  Add;
  Resize(0,ScreenWidth,ScreenHeight);
  Items[0].Ref.V.Deref.V.Field('closed').V.N := 0;
  Done := True;
end;

function TWindowStack.Add: ICell;
var D: ICell; I: Integer;
begin
  D := Scalar('pmWnd.WNDESC');
  D.V.AddField('x',Num(0)); D.V.AddField('y',Num(0));
  D.V.AddField('w',Num(0)); D.V.AddField('h',Num(0));
  D.V.AddField('full',NewTool(0,0,Display.Mask));
  D.V.AddField('inner',NewTool(0,0,Display.Mask));
  D.V.AddField('closed',Bool(True)); D.V.AddField('image',Bool(True));
  D.V.AddField('mode',Builtin('BITSET',[Num(3)]));
  D.V.AddField('fore',Builtin('BITSET',[Num(Display.Mask)]));
  D.V.AddField('mask',Builtin('BITSET',[Num(Display.Mask)]));
  D.V.AddField('back',Scalar('BITSET'));
  D.V.AddField('paint',Scalar('PROC')); D.V.AddField('board',Scalar('PROC'));
  D.V.AddField('obj',Num(0)); D.V.AddField('mgr',Num(0));
  Result := Builtin('ADR',[D]);
  I := Length(Items); SetLength(Items,I+1);
  Items[I].Ref := Result.V.Clone;
end;

function TWindowStack.Index(const Ref: ICell): Integer;
var I: Integer;
begin
  if Ref.V.HasTarget then
    for I := High(Items) downto 0 do
      if Items[I].Ref.V.Deref=Ref.V.Deref then Exit(I);
  Result := -1;
end;

function TWindowStack.Bounds(I: Integer): TBox;
begin Result := GetBox(Items[I].Ref.V.Deref) end;

procedure TWindowStack.Resize(I,W,H: Integer);
var D,Clip: ICell; X,Y: Integer; Map: TRaster;
begin
  W := Max(W,0); H := Max(H,0);
  if (W>4096) or (H>4096) or (Int64(W)*H>4194304) then begin
    Done := False; Error := K_too_large; Exit
  end;
  D := Items[I].Ref.V.Deref;
  Map.Init(W,H,Depth);
  with Items[I] do begin
    for Y := 0 to Min(Image.H,H)-1 do
      for X := 0 to Min(Image.W,W)-1 do Map.Paint(X,Y,Map.Mask,Image.Pixel(X,Y),0);
    Image := Map;
  end;
  Clip := D.V.Field('inner').V.Field('clip');
  Clip.V.Field('w').V.N := Clip.V.Field('w').V.N+W-D.V.Field('w').V.N;
  Clip.V.Field('h').V.N := Clip.V.Field('h').V.N+H-D.V.Field('h').V.N;
  D.V.Field('w').V.N := W; D.V.Field('h').V.N := H;
  Clip := D.V.Field('full').V.Field('clip');
  Clip.V.Field('w').V.N := W; Clip.V.Field('h').V.N := H;
end;

procedure TWindowStack.Decorate(const Ref: ICell; const Area: TBox);
begin end;

{ Copy independent planes in mode 0. Keep the pixel path for aliased
  bitmaps and descriptors whose bounds differ from the actual bitmap. }
function CopyPlanes(const Src: TRaster; var Dst: TRaster;
                    SX,SY,DX,DY,W,H,Layers: Integer): Boolean;
var
  I,J,Y,X,SrcRow,DstRow,SrcBit,DstBit,Span: Integer;
  Bits,Mask: Cardinal;
  Cell: ICell;
begin
  if (W<=0) or (H<=0) then Exit(True);
  if (SX<0) or (SY<0) or (DX<0) or (DY<0) or
     (SX>Src.W-W) or (SY>Src.H-H) or (DX>Dst.W-W) or (DY>Dst.H-H) then Exit(False);
  Layers := Layers and Dst.Mask;
  for I:=0 to High(Dst.Planes) do if Odd(Layers shr I) then
    for J:=0 to High(Src.Planes) do
      if Odd(Src.Mask shr J) and (Src.Planes[J]=Dst.Planes[I]) then Exit(False);

  for I:=0 to High(Dst.Planes) do if Odd(Layers shr I) then begin
    SrcRow := (Src.H-1-SY)*Src.Stride;
    DstRow := (Dst.H-1-DY)*Dst.Stride;
    for Y:=0 to H-1 do begin
      X := 0;
      while X<W do begin
        { Stop at either word boundary. Bit zero is the leftmost pixel. }
        SrcBit := (SX+X) and 31;
        DstBit := (DX+X) and 31;
        Span := Min(W-X,32-Max(SrcBit,DstBit));
        Mask := (High(Cardinal) shr (32-Span)) shl DstBit;
        Bits := 0;
        if Odd(Src.Mask shr I) then
          Bits := Cardinal(Src.Planes[I].V.Item(SrcRow+(SX+X) div 32).V.N) shr SrcBit;
        Cell := Dst.Planes[I].V.Item(DstRow+(DX+X) div 32);
        Cell.V.N := LongInt((Cardinal(Cell.V.N) and not Mask) or ((Bits shl DstBit) and Mask));
        Inc(X,Span);
      end;
      Dec(SrcRow,Src.Stride);
      Dec(DstRow,Dst.Stride);
    end;
  end;
  Result := True;
end;

procedure TWindowStack.Refresh(const Area: TBox);
var I,X,Y,Layers: Integer; R,B,Visible: TBox;
begin
  Visible := Cross(Area,Bounds(0));
  if Visible.W=0 then Exit;
  for I := 0 to High(Items) do
    if not Items[I].Ref.V.Deref.V.Field('closed').V.Truth then begin
      B := Bounds(I); R := Cross(B,Visible);
      Layers:=Items[I].Ref.V.Deref.V.Field('mask').V.N;
      if (R.W>0) and not CopyPlanes(Items[I].Image,Display,R.X-B.X,R.Y-B.Y,
                                   R.X,R.Y,R.W,R.H,Layers) then
        for Y := R.Y to R.Y+R.H-1 do
          for X := R.X to R.X+R.W-1 do
            Display.Paint(X,Y,Layers,Items[I].Image.Pixel(X-B.X,Y-B.Y),0);
      if R.W>0 then Decorate(Items[I].Ref,R);
    end;
end;

procedure TWindowStack.Reorder(I,J: Integer);
var Temp: ICell; Map: TRaster; Step: Integer;
begin
  if I=J then Exit;
  Temp := Items[I].Ref; Map := Items[I].Image;
  if J>I then Step := 1 else Step := -1;
  while I<>J do begin Items[I] := Items[I+Step]; Inc(I,Step) end;
  Items[J].Ref := Temp; Items[J].Image := Map;
end;

function TWindowStack.VisibleMask(I,X,Y: Integer): Integer;
var J: Integer; D: ICell; B: TBox;
begin
  Result:=Items[I].Ref.V.Deref.V.Field('fore').V.N;
  for J:=I+1 to High(Items) do begin
    D:=Items[J].Ref.V.Deref;
    if D.V.Field('closed').V.Truth then Continue;
    B:=Bounds(J);
    if (X>=B.X) and (Y>=B.Y) and (Int64(X)-B.X<B.W) and (Int64(Y)-B.Y<B.H) then
      Result:=Result and not D.V.Field('mask').V.N;
  end;
end;

procedure TWindowStack.Transfer(I: Integer; R: TBox; var Map: TRaster; Save: Boolean);
var B: TBox; X,Y,Layers: Integer;
begin
  B:=Bounds(I); R:=Cross(Cross(B,R),Bounds(0));
  if R.W=0 then Exit;
  if I=High(Items) then begin
    Layers := Items[I].Ref.V.Deref.V.Field('fore').V.N;
    if Save then begin
      if CopyPlanes(Display,Map,R.X,R.Y,R.X-B.X,R.Y-B.Y,R.W,R.H,Layers) then Exit;
    end else if CopyPlanes(Map,Display,R.X-B.X,R.Y-B.Y,R.X,R.Y,R.W,R.H,Layers) then Exit;
  end;
  for Y:=R.Y to R.Y+R.H-1 do
    for X:=R.X to R.X+R.W-1 do begin
      Layers:=VisibleMask(I,X,Y);
      if Save then Map.Paint(X-B.X,Y-B.Y,Layers,Display.Pixel(X,Y),0)
      else Display.Paint(X,Y,Layers,Map.Pixel(X-B.X,Y-B.Y),0);
    end;
end;

function TWindowStack.Surface(const Ref: ICell; out Map: TRaster): Boolean;
var I: Integer; D: ICell; B: TBox;
begin
  I:=Index(Ref); Done:=I>=0; Result:=Done;
  if not Done then begin Error:=K_bad_desc; Exit end;
  D:=Ref.V.Deref;
  if D.V.Field('image').V.Truth and (D.V.Field('mode').V.N and 2<>0) then Map:=Items[I].Image
  else begin
    B:=Bounds(I);
    Map.Init(B.W,B.H,Depth);
    if not D.V.Field('closed').V.Truth then Transfer(I,B,Map,True);
  end;
  Map.Mask:=D.V.Field('fore').V.N;
end;

procedure TWindowStack.Changed(const Ref: ICell; var Map: TRaster);
var I: Integer;
begin
  I:=Index(Ref);
  if (I>=0) and not Ref.V.Deref.V.Field('closed').V.Truth and
     Odd(Ref.V.Deref.V.Field('mode').V.N) then begin
    Transfer(I,Bounds(I),Map,False);
    if I=High(Items) then Decorate(Ref,Bounds(I));
  end;
end;

function TWindowStack.Lookup(const Name: string): ICell;
begin
  case Name of
    'desktop','bottom': Result := Items[0].Ref.V.Clone;
    'top': Result := Items[High(Items)].Ref.V.Clone;
    'scrW': Result := Num(ScreenWidth);
    'scrH': Result := Num(ScreenHeight);
    'scrM': Result := Builtin('BITSET',[Num(Display.Mask)]);
    'done': Result := Bool(Done);
    'error': Result := Num(Error);
  else raise EMxFault.Create('Unknown window state '+Name) end;
end;

function TWindowStack.Call(const Op: string; const A: array of ICell): ICell;
var I,J,X,Y: Integer; D,Tool: ICell; B,R: TBox;
begin
  Result := nil; Done := True;
  if Op='new' then begin A[0].V.Put(Add); Exit end;
  if Op='refreshall' then begin Refresh(Bounds(0)); Exit end;
  if Op='locate' then begin
    X := A[0].V.N; Y := A[1].V.N;
    for I := High(Items) downto 0 do begin
      B := Bounds(I);
      if (X>=B.X) and (Y>=B.Y) and (Int64(X)-B.X<B.W) and (Int64(Y)-B.Y<B.H)
        and not Items[I].Ref.V.Deref.V.Field('closed').V.Truth then Exit(Items[I].Ref.V.Clone);
    end;
    Exit(Scalar('pmWnd.WINDOW'));
  end;
  I := Index(A[0]);
  if Op='upperthen' then Exit(Bool((I>0) and (I>Index(A[1]))));
  if (Op='up') or (Op='dw') then begin
    if (Op='up') and (I>=0) and (I<High(Items)) then Exit(Items[I+1].Ref.V.Clone);
    if (Op='dw') and (I>0) then Exit(Items[I-1].Ref.V.Clone);
    Exit(Scalar('pmWnd.WINDOW'));
  end;
  if I<0 then begin Done := False; Error := K_bad_desc; Exit end;

  D := A[0].V.Deref;
  B := Bounds(I);
  case Op of
    'object': begin D.V.Field('obj').V.Put(A[1]); Exit end;
    'manager': begin D.V.Field('mgr').V.Put(A[1]); Exit end;
    'mode': begin D.V.Field('mode').V.Put(A[1]); Exit end;
    'painter': begin D.V.Field('paint').V.Put(A[1]); Exit end;
    'boarder': begin D.V.Field('board').V.Put(A[1]); Exit end;
    'mask': begin
      X:=A[1].V.N and Display.Mask; Y:=A[2].V.N and Display.Mask and not X;
      D.V.Field('fore').V.N:=X; D.V.Field('back').V.N:=Y;
      D.V.Field('mask').V.N:=X or Y;
      Refresh(B); Exit;
    end;
    'image': begin
      if D.V.Field('image').V.Truth=A[1].V.Truth then Exit;
      D.V.Field('image').V.Put(A[1]);
      Items[I].Image.Clear;
      if A[1].V.Truth then D.V.Field('paint').V.Put(Scalar('PROC'));
      Exit;
    end;
    'refresh','refreshbox','refreshboard','savebox': begin
      if D.V.Field('closed').V.Truth then Exit;
      R:=B;
      if Op<>'refresh' then begin
        Inc(R.X,A[1].V.N); Inc(R.Y,A[2].V.N); R.W:=A[3].V.N; R.H:=A[4].V.N;
      end;
      R:=Cross(Cross(B,R),Bounds(0));
      if R.W=0 then Exit;
      if Op='savebox' then begin
        if D.V.Field('image').V.Truth then Transfer(I,R,Items[I].Image,True);
        Exit;
      end;
      if Op='refreshboard' then Tool:=D.V.Field('board') else Tool:=D.V.Field('paint');
      if Tool.V.Callable then begin
        if Painting then Exit;
        Painting:=True;
        try Tool.V.Invoke([A[0],Num(R.X-B.X),Num(R.Y-B.Y),Num(R.W),Num(R.H)])
        finally Painting:=False end;
      end else if D.V.Field('image').V.Truth then Transfer(I,R,Items[I].Image,False);
      Exit;
    end;
  end;
  if I=0 then begin Done:=False; Error:=K_unsuitable; Exit end;
  case Op of
    'dispose': begin
      Reorder(I,High(Items)); SetLength(Items,High(Items));
      A[0].V.Put(Num(0)); Refresh(B); Exit
    end;
    'close','open': D.V.Field('closed').V.N := Ord(Op='close');
    'move': begin D.V.Field('x').V.N := A[1].V.N; D.V.Field('y').V.N := A[2].V.N end;
    'resize': Resize(I,A[1].V.N,A[2].V.N);
    'inner': begin
      R.X := A[1].V.N; R.Y := A[2].V.N; R.W := A[3].V.N; R.H := A[4].V.N;
      { pmWM.new leaves a negative inner height until the first resize. }
      if R.X<0 then begin Inc(R.W,R.X); R.X:=0 end;
      if R.Y<0 then begin Inc(R.H,R.Y); R.Y:=0 end;
      R.W:=Min(R.W,B.W-R.X); R.H:=Min(R.H,B.H-R.Y);
      Tool := D.V.Field('inner');
      Tool.V.Field('zX').V.N := R.X; Tool.V.Field('zY').V.N := R.Y;
      R.X := 0; R.Y := 0; Tool.V.Field('clip').V.Put(BlockValue(R)); Exit
    end;
    'ontop': Reorder(I,High(Items));
    'onbottom': Reorder(I,1);
    'putover','putunder': begin
      J := Index(A[1]);
      if (J<0) or (I=J) then Exit;
      if I<J then Dec(J);
      if Op='putover' then Inc(J);
      Reorder(I,Max(J,1));
    end;

  else raise EMxFault.Create('Unknown pmWnd operation '+Op) end;
  Refresh(B);
  if (Op='move') or (Op='resize') then Refresh(Bounds(I));
end;
end.

unit ExPmWM;
{$mode objfpc}{$H+}{$B-}
interface
uses ExPmWnd, ExPmCrs, ExBMG, ExScreen, ExValues;

type
  TButton = record
    No,Corner,Fore,Press,Back: Integer;
    Area: TBox;
    Pressed: Boolean;
    Font: ICell;
    Caption: RawByteString;
  end;
  TManagedWindow = record
    Ref,Token: ICell;
    Enabled: Boolean;
    Buttons: array of TButton;
  end;
  TDesktop = class(TWindowStack)
  private
    Managed: array of TManagedWindow;
    Active,Special,Black,Normal,Shadow,Bright: ICell;
    WMOK,Closed,Moved,Resized: Boolean;
    WMError: Cardinal;
    AButton,MoveX,MoveY,ResizeW,ResizeH,Action: Integer;
    Menu: TBox;
    function Find(const Ref: ICell): Integer;
    procedure Fail(Code: Cardinal);
    procedure Monitor;
    procedure PaintMenu;
    procedure Redraw(const R: TBox);
  protected
    procedure Decorate(const Ref: ICell; const Area: TBox); override;
  public
    Cursor: TCursor;
    Palette: ICell;
    constructor Create(Screen: TGraphScreen);
    destructor Destroy; override;
    function WMValue(const Op: string): ICell;
    function WMCall(const Op: string; const A: array of ICell; const LabelText: string=''): ICell;
  end;

function DesktopImport(const Name: string): Boolean;

implementation
uses Math, SysUtils, ExFonts, ExDefErrors;

function DesktopImport(const Name: string): Boolean;
var I: Integer;
begin
  case Name of
    'CPD.STATE','CPD.STATUS','CPD.attach','CPD.ioctl','CPD.restore','CPD.state','CPD.done','CPD.error','CPD.read','CPD.ready','CPD.nop','CPD.wait','CPD.reset',
    'pmCrs.done','pmCrs.error','pmCrs.on','pmCrs.cur','pmCrs.x','pmCrs.y','pmCrs.clip','pmCrs.color',
    'pmCrs.arrow','pmCrs.rarrow','pmCrs.clock','pmCrs.cross','pmCrs.xcross',
    'pmCrs.read','pmCrs.monitor','pmCrs.style','pmCrs.move','pmCrs.toggle',
    'pmCrs.define','pmCrs.setcolor','pmCrs.setclip',
    'pmWM.WINDOW','pmWM.done','pmWM.error','pmWM.ssfont','pmWM.active','pmWM.abutton',
    'pmWM.closed','pmWM.moved','pmWM.moveX','pmWM.moveY','pmWM.resized','pmWM.resizeW','pmWM.resizeH',
    'pmWM.black','pmWM.normal','pmWM.shadow','pmWM.bright','pmWM.luc','pmWM.ruc','pmWM.ldc','pmWM.rdc',
    'pmWM.new','pmWM.dispose','pmWM.enable','pmWM.disable','pmWM.monitor','pmWM.button',
    'pmWM.pressed','pmWM.toggle','pmWM.buttoncolors','pmWM.print': Exit(True);
  end;
  if Copy(Name,1,7)='pmWM.ss' then
    for I:=0 to High(SymbolNames) do if Name='pmWM.'+SymbolNames[I] then Exit(True);
  Result:=False;
end;

constructor TDesktop.Create(Screen: TGraphScreen);
var I: Integer;
begin
  inherited Create(Screen);
  Cursor:=TCursor.Create(Display);
  Palette:=Screen.State.V.Field('pal');
  Special:=NewFont(11,11,0,24,0);
  for I:=1 to High(Symbols) do FontOf(Special).SetRows(I,Symbols[I]);
  Active:=Scalar('pmWnd.WINDOW'); AButton:=-1;
  Black:=Scalar('BITSET'); Normal:=Builtin('BITSET',[Num(7)]);
  Shadow:=Builtin('BITSET',[Num(8)]); Bright:=Builtin('BITSET',[Num(15)]);
  WMOK:=True;
end;

destructor TDesktop.Destroy;
begin Cursor.Free; inherited Destroy end;

function TDesktop.WMValue(const Op: string): ICell;
var I: Integer;
begin
  case Op of
    'done': Result:=Bool(WMOK);
    'error': Result:=Num(WMError);
    'black': Result:=Black;
    'normal': Result:=Normal;
    'shadow': Result:=Shadow;
    'bright': Result:=Bright;
    'ssfont': Result:=Special.V.Clone;
    'active': Result:=Active.V.Clone;
    'abutton': Result:=Num(AButton);
    'closed': Result:=Bool(Closed);
    'moved': Result:=Bool(Moved);
    'resized': Result:=Bool(Resized);
    'moveX': Result:=Num(MoveX);
    'moveY': Result:=Num(MoveY);
    'resizeW': Result:=Num(ResizeW);
    'resizeH': Result:=Num(ResizeH);
    'luc': Result:=Num(0);
    'ldc': Result:=Num(1);
    'ruc': Result:=Num(2);
    'rdc': Result:=Num(3);
  else
    for I:=0 to High(SymbolNames) do if Op=SymbolNames[I] then Exit(Character(I));
    raise EMxFault.Create(Op);
  end;
end;

procedure TDesktop.Fail(Code: Cardinal);
begin WMOK:=False; WMError:=Code end;

function TDesktop.Find(const Ref: ICell): Integer;
var I: Integer;
begin
  if Ref.V.HasTarget then for I:=0 to High(Managed) do
    if (Managed[I].Ref.V.Deref=Ref.V.Deref) and
       (Ref.V.Deref.V.Field('mgr').V.N=Managed[I].Token.V.N) then Exit(I);
  Result:=-1;
end;

function ButtonBox(const B: TButton; const W: TBox): TBox;
begin
  Result:=B.Area; Inc(Result.X,W.X); Inc(Result.Y,W.Y);
  if B.Corner>=2 then Inc(Result.X,W.W);
  if not Odd(B.Corner) then Inc(Result.Y,W.H);
end;

function Inside(X,Y: Integer; const R: TBox): Boolean;
begin
  Result:=(X>=R.X) and (Y>=R.Y) and (Int64(X)-R.X<R.W) and (Int64(Y)-R.Y<R.H);
end;

procedure TDesktop.Decorate(const Ref: ICell; const Area: TBox);
var I,J,L,H: Integer; W,R: TBox; B: TBrush; F: TFontCell;
begin
  I:=Find(Ref);
  if I<0 then Exit;
  W:=GetBox(Ref.V.Deref);
  B:=Default(TBrush); B.Map:=Display; B.Mask:=Display.Mask; B.Clip:=Area;
  B.Color:=Normal.V.N;
  B.Rect(W.X,W.Y+W.H-15,W.X+W.W-1,W.Y+W.H-1,False);
  for J:=0 to 3 do begin
    if J=0 then B.Color:=Shadow.V.N else B.Color:=Normal.V.N;
    B.Rect(W.X+J,W.Y+J,W.X+W.W-1-J,W.Y+W.H-1-J,True);
  end;
  B.Color:=Black.V.N; B.Back:=Normal.V.N;
  B.Text(W.X+2,W.Y+W.H-13,FontOf(Special),#4);
  for J:=0 to High(Managed[I].Buttons) do with Managed[I].Buttons[J] do begin
    R:=ButtonBox(Managed[I].Buttons[J],W);
    if Pressed then B.Color:=Shadow.V.N else B.Color:=Bright.V.N;
    B.Rect(R.X-1,R.Y-1,R.X+R.W,R.Y+R.H,True);
    B.Color:=Back; B.Rect(R.X,R.Y,R.X+R.W-1,R.Y+R.H-1,False);
    if Font<>nil then begin
      F:=FontOf(Font); L:=Max(0,(R.W-F.Measure(Caption,'width')) div 2);
      H:=Max(0,(R.H-F.H) div 2);
      B.Back:=Back;
      if Pressed then B.Color:=Press else B.Color:=Fore;
      B.Clip:=Cross(Area,R);
      B.Text(R.X+L,R.Y+H,F,Caption); B.Clip:=Area;
    end;
  end;
end;

procedure TDesktop.Redraw(const R: TBox);
var Show: Boolean;
begin
  Show:=Cursor.Visible; Cursor.Toggle(False);
  Refresh(R);
  Cursor.Toggle(Show);
end;

procedure TDesktop.PaintMenu;
const Codes: array[0..4] of Byte = (4,1,2,5,3);
var B: TBrush; I,X: Integer;
begin
  B:=Default(TBrush); B.Map:=Display; B.Mask:=Display.Mask; B.Clip:=Menu;
  for I:=0 to 4 do begin
    X:=Menu.X+15*I;
    B.Color:=Normal.V.N; B.Rect(X,Menu.Y,X+14,Menu.Y+14,False);
    B.Color:=Shadow.V.N; B.Rect(X,Menu.Y,X+14,Menu.Y+14,True);
    B.Color:=Black.V.N; B.Back:=Normal.V.N;
    B.Text(X+2,Menu.Y+2,FontOf(Special),Chr(Codes[I]));
  end;
end;

procedure TDesktop.Monitor;
var Keys,Change,I,J,X,Y,Choice: Integer; W,R: TBox; Ref: ICell;
begin
  AButton:=-1; Moved:=False; Resized:=False; Closed:=False;
  MoveX:=0; MoveY:=0; ResizeW:=0; ResizeH:=0;
  if Action=0 then Active:=Scalar('pmWnd.WINDOW');
  Cursor.Toggle(True);
  Keys:=Cursor.Mouse.State.V.Field('keys').V.N;
  Cursor.ReadPosition(X,Y); Cursor.Move(X,Y);
  Change:=Keys xor Cursor.Mouse.State.V.Field('keys').V.N;
  if Change=0 then Exit;
  Keys:=Keys xor Change;
  if Action<>0 then begin
    if (Change and Keys and 5)=0 then Exit;
    Cursor.Toggle(False);
    if Action=1 then Refresh(Menu);
    I:=Find(Active);
    if (I<0) or (Keys and 4<>0) then begin Action:=0; Exit end;
    W:=GetBox(Active.V.Deref);
    case Action of
      1: begin
        Action:=0;
        if not Inside(X,Y,Menu) then Exit;
        Choice:=(X-Menu.X) div 15;
        case Choice of
          0: Call('ontop',[Active]);
          1: begin Action:=2; Cursor.Move(W.X,W.Y+W.H) end;
          2: begin Action:=3; Cursor.Move(W.X+W.W+1,W.Y+W.H+1) end;
          3: Call('onbottom',[Active]);
          4: begin Closed:=True; if Managed[I].Enabled then Call('close',[Active]) end;
        end;
        Exit;
      end;
      2: begin
        Moved:=True; MoveX:=Min(X,ScreenWidth-13); MoveY:=Max(13,Y)-W.H;
        if Managed[I].Enabled then Call('move',[Active,Num(MoveX),Num(MoveY)]);
      end;
      3: begin
        Resized:=True; ResizeW:=Max(15,X-W.X); ResizeH:=Max(15,Y-W.Y);
        if Managed[I].Enabled then Call('resize',[Active,Num(ResizeW),Num(ResizeH)]);
      end;
    end;
    Action:=0; Exit;
  end;
  Ref:=Call('locate',[Num(X),Num(Y)]); Active:=Ref.V.Clone;
  I:=Find(Ref);
  if (I<0) or not Odd(Change and Keys) then Exit;
  W:=GetBox(Ref.V.Deref);
  Cursor.Toggle(False);
  if (X>W.X) and (X<W.X+14) and (Y>=W.Y+W.H-14) and (Y<W.Y+W.H-1) then begin
    Menu.X:=EnsureRange(W.X,0,ScreenWidth-75); Menu.Y:=W.Y+W.H-15;
    Menu.W:=75; Menu.H:=15;
    PaintMenu; Action:=1;
    Cursor.Move(Menu.X+9,Menu.Y+9); Cursor.Toggle(True); Exit;
  end;
  for J:=0 to High(Managed[I].Buttons) do with Managed[I].Buttons[J] do begin
    R:=ButtonBox(Managed[I].Buttons[J],W);
    if Inside(X,Y,R) then begin
      AButton:=No; Pressed:=not Pressed; Refresh(W); Exit;
    end;
  end;
end;

function TDesktop.WMCall(const Op: string; const A: array of ICell; const LabelText: string): ICell;
var I,J: Integer; Ref: ICell; W: TBox;
begin
  Result:=nil; WMOK:=True;
  if Op='monitor' then begin Monitor; Exit end;
  Ref:=A[0];
  if Op='new' then begin
    Call('new',[Ref]); Call('resize',[Ref,Num(15),Num(15)]);
    Call('inner',[Ref,Num(4),Num(4),Num(7),Num(-4)]);
    I:=Length(Managed); SetLength(Managed,I+1);
    Managed[I].Ref:=Ref.V.Clone; Managed[I].Enabled:=True;
    Managed[I].Token:=Num($574D57);
    Call('manager',[Ref,Managed[I].Token]); Exit;
  end;
  I:=Find(Ref);
  if I<0 then begin
    if Op='pressed' then Exit(Bool(False));
    if (Op='dispose') and not Ref.V.HasTarget then Exit;
    if Ref.V.HasTarget then Fail(K_unsuitable) else Fail(K_bad_desc);
    Exit;
  end;
  W:=GetBox(Ref.V.Deref);
  case Op of
    'enable','disable': begin Managed[I].Enabled:=Op='enable'; Exit end;
    'dispose': begin
      if Active.V.HasTarget and (Active.V.Deref=Ref.V.Deref) then begin
        Active:=Scalar('pmWnd.WINDOW'); AButton:=-1; Action:=0;
      end;
      Delete(Managed,I,1); Call('dispose',[Ref]); Exit;
    end;
    'button': begin
      if (A[5].V.N<=0) or (A[6].V.N<=0) then begin Fail(K_bad_parm); Exit end;
      J:=Length(Managed[I].Buttons); SetLength(Managed[I].Buttons,J+1);
      with Managed[I].Buttons[J] do begin
        No:=A[1].V.N; Corner:=A[2].V.N and 3;
        Area.X:=A[3].V.N; Area.Y:=A[4].V.N; Area.W:=A[5].V.N; Area.H:=A[6].V.N;
        Fore:=Black.V.N; Press:=Shadow.V.N; Back:=Normal.V.N;
      end;
    end;
  else
    J:=High(Managed[I].Buttons);
    while (J>=0) and (Managed[I].Buttons[J].No<>A[1].V.N) do Dec(J);
    if J<0 then begin
      if Op='pressed' then Exit(Bool(False));
      Fail(K_no_entry); Exit;
    end;
    with Managed[I].Buttons[J] do case Op of
      'pressed': Exit(Bool(Pressed));
      'toggle': Pressed:=A[2].V.Truth;
      'buttoncolors': begin Fore:=A[2].V.N and 15; Press:=A[3].V.N and 15; Back:=A[4].V.N and 15 end;
      'print': begin Font:=A[2].V.Clone; Managed[I].Buttons[J].Caption:=LabelText end;
    else raise EMxFault.Create(Op) end;
  end;
  if not Ref.V.Deref.V.Field('closed').V.Truth then Redraw(W);
end;
end.

unit ExPartsKeyboard;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function P1_bioctl(H: TImports; const Args: array of ICell): ICell;
function P2_start(H: TImports; const Args: array of ICell): ICell;
function P4_START(H: TImports; const Args: array of ICell): ICell;
function P5_ioctl(H: TImports; const Args: array of ICell): ICell;
function P6_restore(H: TImports; const Args: array of ICell): ICell;
function P7_finish(H: TImports; const Args: array of ICell): ICell;
function P8_read(H: TImports; const Args: array of ICell): ICell;
function P10_drop(H: TImports; const Args: array of ICell): ICell;
function P11_swallow(H: TImports; const Args: array of ICell): ICell;
function P12_ready(H: TImports; const Args: array of ICell): ICell;
function P13_wait(H: TImports; const Args: array of ICell): ICell;
function P14_bell(H: TImports; const Args: array of ICell): ICell;
function P15_set_raw(H: TImports; const Args: array of ICell): ICell;
function P16_set_bell(H: TImports; const Args: array of ICell): ICell;
function P17_user_break(H: TImports; const Args: array of ICell): ICell;
function P18_set_break(H: TImports; const Args: array of ICell): ICell;
function P19_set_shift(H: TImports; const Args: array of ICell): ICell;
function P20_set_caps(H: TImports; const Args: array of ICell): ICell;
function P21_set_nums(H: TImports; const Args: array of ICell): ICell;
function P22_set_foreign(H: TImports; const Args: array of ICell): ICell;
function P23_set_autorep(H: TImports; const Args: array of ICell): ICell;
function P24_reset(H: TImports; const Args: array of ICell): ICell;
function P25_nop(H: TImports; const Args: array of ICell): ICell;
function Invoke(const Name: string; H: TImports; const A: array of ICell): ICell;
implementation
uses ExKronos;
function P1_bioctl(H: TImports; const Args: array of ICell): ICell;
  function Body(const A: array of ICell): ICell; { bioctl }
  var
    v1: ICell; { file }
    v2: ICell; { op }
    v3: ICell; { args }
    v4: ICell; { r }
  begin
    Result := nil;
    CheckCount(A,3);
    v1 := A[0].V.Clone;
    v2 := A[1].V.Clone;
    v3 := A[2];
    v4 := H.NewValue('defRequest.REQUEST');
    v4.V.Field('op').V.Put(Binary('+',H.Lookup('defRequest.CONTROL'),Binary('*',v2,Num(256))));
    v4.V.Field('buf').V.Put(Builtin('ADR',[v3]));
    v4.V.Field('len').V.Put(Binary('+',Builtin('HIGH',[v3]),Num(1)));
    v4.V.Field('ofs').V.Put(Num(0));
    v4.V.Field('pos').V.Put(Num(0));
    H.Call('BIO.doio',[v1,v4]);
    H.Lookup('Keyboard.done').V.Put(H.Lookup('BIO.done'));
    if Unary('NOT',H.Lookup('Keyboard.done')).V.Truth then begin
      H.Lookup('Keyboard.error').V.Put(H.Lookup('BIO.error'));
    end;
  end;
begin
  if H=nil then raise EMxFault.Create('Missing import provider');
  H.Require(['BIO.doio','BIO.done','BIO.error','Keyboard.done','Keyboard.error','defRequest.CONTROL','defRequest.REQUEST']);
  Result := Body(Args);
end;

function P2_start(H: TImports; const Args: array of ICell): ICell;
  function Body(const A: array of ICell): ICell; { start }
  var
    v1: ICell; { file }
    v2: ICell; { r }
    v3: ICell; { x }
    v4: ICell; { info }
  begin
    Result := nil;
    CheckCount(A,2);
    v1 := A[0].V.Clone;
    v2 := A[1];
    v3 := Scalar('ADDRESS');
    v4 := H.NewValue('defKeyboard.STATE');
    if Binary('#',v1,H.Lookup('BIO.null')).V.Truth then begin
      H.Lookup('Keyboard.doio').V.Put(H.Lookup('BIO.doio'));
      H.Call('Keyboard.ioctl',[H.Lookup('defKeyboard._reset')]);
      H.Call('Keyboard.doio',[v1,v2]);
      Exit;
    end;
    H.Lookup('Keyboard.error').V.Put(H.Lookup('defErrors.bad_desc'));
    v3.V.Put(Builtin('ADR',[v2]));
    if Bool(Binary('=',v3.V.Deref.V.Field('op'),H.Lookup('defRequest.READ')).V.Truth or Binary('=',v3.V.Deref.V.Field('op'),H.Lookup('defRequest.WAIT')).V.Truth).V.Truth then begin
      H.Call('Time.delay',[Num(2),H.Lookup('Time.sec')]);
    end;
  end;
begin
  if H=nil then raise EMxFault.Create('Missing import provider');
  H.Require(['BIO.doio','BIO.null','Keyboard.doio','Keyboard.error','Keyboard.ioctl','Time.delay','Time.sec','defErrors.bad_desc','defKeyboard.STATE','defKeyboard._reset','defRequest.READ','defRequest.REQUEST','defRequest.WAIT']);
  Result := Body(Args);
end;

function P4_START(H: TImports; const Args: array of ICell): ICell;
  function Body(const A: array of ICell): ICell; { START }
  var
    v1: ICell; { xxx }
    v2: ICell; { r }
    v3: ICell; { s }
  begin
    Result := nil;
    CheckCount(A,2);
    v1 := A[0].V.Clone;
    v2 := A[1];
    v3 := Scalar('STRING');
    H.Call('tskEnv.get_str',[H.Lookup('tskEnv.key'),v3]);
    if H.Lookup('tskEnv.done').V.Truth then begin
      H.Call('Keyboard.attach',[v3]);
    end
    else begin
      H.Lookup('Keyboard.done').V.Put(Bool(False));
      H.Lookup('Keyboard.error').V.Put(H.Lookup('tskEnv.error'));
    end;
    if H.Lookup('Keyboard.done').V.Truth then begin
      H.Call('Keyboard.start',[H.Lookup('Keyboard.file'),v2]);
    end;
  end;
begin
  if H=nil then raise EMxFault.Create('Missing import provider');
  H.Require(['Keyboard.attach','Keyboard.done','Keyboard.error','Keyboard.file','Keyboard.start','tskEnv.done','tskEnv.error','tskEnv.get_str','tskEnv.key']);
  Result := Body(Args);
end;

function P5_ioctl(H: TImports; const Args: array of ICell): ICell;
  function Body(const A: array of ICell): ICell; { ioctl }
  var
    v1: ICell; { op }
    v2: ICell; { args }
    v3: ICell; { r }
  begin
    Result := nil;
    CheckCount(A,2);
    v1 := A[0].V.Clone;
    v2 := A[1];
    v3 := H.NewValue('defRequest.REQUEST');
    v3.V.Field('op').V.Put(Binary('+',H.Lookup('defRequest.CONTROL'),Binary('*',v1,Num(256))));
    v3.V.Field('buf').V.Put(Builtin('ADR',[v2]));
    v3.V.Field('len').V.Put(Binary('+',Builtin('HIGH',[v2]),Num(1)));
    v3.V.Field('ofs').V.Put(Num(0));
    v3.V.Field('pos').V.Put(Num(0));
    H.Call('Keyboard.doio',[H.Lookup('Keyboard.file'),v3]);
    H.Lookup('Keyboard.done').V.Put(H.Lookup('BIO.done'));
    if Unary('NOT',H.Lookup('Keyboard.done')).V.Truth then begin
      H.Lookup('Keyboard.error').V.Put(H.Lookup('BIO.error'));
    end;
  end;
begin
  if H=nil then raise EMxFault.Create('Missing import provider');
  H.Require(['BIO.done','BIO.error','Keyboard.doio','Keyboard.done','Keyboard.error','Keyboard.file','defRequest.CONTROL','defRequest.REQUEST']);
  Result := Body(Args);
end;

function P6_restore(H: TImports; const Args: array of ICell): ICell;
  function Body(const A: array of ICell): ICell; { restore }
  var
    v1: ICell; { state }
  begin
    Result := nil;
    CheckCount(A,1);
    v1 := A[0];
    H.Call('Keyboard.ioctl',[H.Lookup('defKeyboard._restore'),v1]);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing import provider');
  H.Require(['Keyboard.ioctl','defKeyboard._restore']);
  Result := Body(Args);
end;

function P7_finish(H: TImports; const Args: array of ICell): ICell;
  function Body(const A: array of ICell): ICell; { finish }
  begin
    Result := nil;
    CheckCount(A,0);
    if H.Lookup('Keyboard.restore?').V.Truth then begin
      H.Call('Keyboard.restore',[H.Lookup('Keyboard.save')]);
    end;
  end;
begin
  if H=nil then raise EMxFault.Create('Missing import provider');
  H.Require(['Keyboard.restore','Keyboard.restore?','Keyboard.save']);
  Result := Body(Args);
end;

function P8_read(H: TImports; const Args: array of ICell): ICell;
  function Body(const A: array of ICell): ICell; { read }
  var
    v1: ICell; { ch }
    v2: ICell; { r }
  begin
    Result := nil;
    CheckCount(A,1);
    v1 := A[0];
    v2 := H.NewValue('defRequest.REQUEST');
    v1.V.Put(Character(0));
    v2.V.Field('op').V.Put(H.Lookup('defRequest.READ'));
    v2.V.Field('buf').V.Put(Builtin('ADR',[v1]));
    v2.V.Field('pos').V.Put(Num(0));
    v2.V.Field('len').V.Put(Num(1));
    v2.V.Field('ofs').V.Put(Num(0));
    H.Lookup('Keyboard.done').V.Put(Bool(True));
    H.Call('Keyboard.doio',[H.Lookup('Keyboard.file'),v2]);
    if Bool(H.Lookup('Keyboard.done').V.Truth and Unary('NOT',H.Lookup('BIO.done')).V.Truth).V.Truth then begin
      H.Lookup('Keyboard.done').V.Put(Bool(False));
      H.Lookup('Keyboard.error').V.Put(H.Lookup('BIO.error'));
    end;
    if H.Lookup('Keyboard.done').V.Truth then begin
      StoreValue(H.Lookup('Keyboard.state').V.Deref.V.Field('buf'),v1);
    end;
  end;
begin
  if H=nil then raise EMxFault.Create('Missing import provider');
  H.Require(['BIO.done','BIO.error','Keyboard.doio','Keyboard.done','Keyboard.error','Keyboard.file','Keyboard.state','defRequest.READ','defRequest.REQUEST']);
  Result := Body(Args);
end;

function P10_drop(H: TImports; const Args: array of ICell): ICell;
  function Body(const A: array of ICell): ICell; { drop }
  var
    v1: ICell; { ch }
  begin
    Result := nil;
    CheckCount(A,0);
    v1 := Scalar('CHAR');
    H.Call('Keyboard.read',[v1]);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing import provider');
  H.Require(['Keyboard.read']);
  Result := Body(Args);
end;

function P11_swallow(H: TImports; const Args: array of ICell): ICell;
  function Body(const A: array of ICell): ICell; { swallow }
  begin
    Result := nil;
    CheckCount(A,0);
    while Binary('>',H.Call('Keyboard.ready',[]),Num(0)).V.Truth do begin
      ExCheckpoint;
      H.Call('Keyboard.drop',[]);
    end;
  end;
begin
  if H=nil then raise EMxFault.Create('Missing import provider');
  H.Require(['Keyboard.drop','Keyboard.ready']);
  Result := Body(Args);
end;

function P12_ready(H: TImports; const Args: array of ICell): ICell;
  function Body(const A: array of ICell): ICell; { ready }
  var
    v1: ICell; { r }
  begin
    Result := nil;
    CheckCount(A,0);
    v1 := H.NewValue('defRequest.REQUEST');
    v1.V.Field('op').V.Put(H.Lookup('defRequest.READY'));
    v1.V.Field('buf').V.Put(Scalar('ADDRESS'));
    v1.V.Field('pos').V.Put(Num(0));
    v1.V.Field('len').V.Put(Num(0));
    v1.V.Field('ofs').V.Put(Num(0));
    H.Lookup('Keyboard.done').V.Put(Bool(True));
    H.Call('Keyboard.doio',[H.Lookup('Keyboard.file'),v1]);
    if Bool(H.Lookup('Keyboard.done').V.Truth and Unary('NOT',H.Lookup('BIO.done')).V.Truth).V.Truth then begin
      H.Lookup('Keyboard.done').V.Put(Bool(False));
      H.Lookup('Keyboard.error').V.Put(H.Lookup('BIO.error'));
      Exit(Num(0).V.Clone);
    end;
    if Unary('NOT',H.Lookup('Keyboard.done')).V.Truth then begin
      H.Lookup('Keyboard.error').V.Put(v1.V.Field('res'));
      Exit(Num(0).V.Clone);
    end
    else begin
      Exit(v1.V.Field('len').V.Clone);
    end;
  end;
begin
  if H=nil then raise EMxFault.Create('Missing import provider');
  H.Require(['BIO.done','BIO.error','Keyboard.doio','Keyboard.done','Keyboard.error','Keyboard.file','defRequest.READY','defRequest.REQUEST']);
  Result := Body(Args);
end;

function P13_wait(H: TImports; const Args: array of ICell): ICell;
  function Body(const A: array of ICell): ICell; { wait }
  var
    v1: ICell; { time }
    v2: ICell; { r }
  begin
    Result := nil;
    CheckCount(A,1);
    v1 := A[0].V.Clone;
    v2 := H.NewValue('defRequest.REQUEST');
    if Binary('<',v1,Num(0)).V.Truth then begin
      v1.V.Put(Num(0));
    end;
    v2.V.Field('op').V.Put(H.Lookup('defRequest.WAIT'));
    v2.V.Field('buf').V.Put(Scalar('ADDRESS'));
    v2.V.Field('len').V.Put(v1);
    v2.V.Field('pos').V.Put(Num(0));
    v2.V.Field('ofs').V.Put(Num(0));
    H.Lookup('Keyboard.done').V.Put(Bool(True));
    H.Call('Keyboard.doio',[H.Lookup('Keyboard.file'),v2]);
    if Bool(H.Lookup('Keyboard.done').V.Truth and Unary('NOT',H.Lookup('BIO.done')).V.Truth).V.Truth then begin
      H.Lookup('Keyboard.done').V.Put(Bool(False));
      H.Lookup('Keyboard.error').V.Put(H.Lookup('BIO.error'));
    end;
  end;
begin
  if H=nil then raise EMxFault.Create('Missing import provider');
  H.Require(['BIO.done','BIO.error','Keyboard.doio','Keyboard.done','Keyboard.error','Keyboard.file','defRequest.REQUEST','defRequest.WAIT']);
  Result := Body(Args);
end;

function P14_bell(H: TImports; const Args: array of ICell): ICell;
  function Body(const A: array of ICell): ICell; { bell }
  var
    v1: ICell; { n }
  begin
    Result := nil;
    CheckCount(A,1);
    v1 := A[0].V.Clone;
    if Binary('<=',v1,Num(0)).V.Truth then begin
      v1.V.Put(Num(1));
    end;
    H.Call('Keyboard.ioctl',[H.Lookup('defKeyboard._bell'),v1]);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing import provider');
  H.Require(['Keyboard.ioctl','defKeyboard._bell']);
  Result := Body(Args);
end;

function P15_set_raw(H: TImports; const Args: array of ICell): ICell;
  function Body(const A: array of ICell): ICell; { set_raw }
  var
    v1: ICell; { on }
  begin
    Result := nil;
    CheckCount(A,1);
    v1 := A[0].V.Clone;
    H.Call('Keyboard.ioctl',[H.Lookup('defKeyboard._raw'),v1]);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing import provider');
  H.Require(['Keyboard.ioctl','defKeyboard._raw']);
  Result := Body(Args);
end;

function P16_set_bell(H: TImports; const Args: array of ICell): ICell;
  function Body(const A: array of ICell): ICell; { set_bell }
  var
    v1: ICell; { f }
    v2: ICell; { d }
  begin
    Result := nil;
    CheckCount(A,2);
    v1 := A[0].V.Clone;
    v2 := A[1].V.Clone;
    H.Call('Keyboard.ioctl',[H.Lookup('defKeyboard._bell_fd'),v1,v2]);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing import provider');
  H.Require(['Keyboard.ioctl','defKeyboard._bell_fd']);
  Result := Body(Args);
end;

function P17_user_break(H: TImports; const Args: array of ICell): ICell;
  function Body(const A: array of ICell): ICell; { user_break }
  var
    v1: ICell; { b }
  begin
    Result := nil;
    CheckCount(A,1);
    v1 := A[0].V.Clone;
    H.Call('Keyboard.ioctl',[H.Lookup('defKeyboard._ubreak'),v1]);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing import provider');
  H.Require(['Keyboard.ioctl','defKeyboard._ubreak']);
  Result := Body(Args);
end;

function P18_set_break(H: TImports; const Args: array of ICell): ICell;
  function Body(const A: array of ICell): ICell; { set_break }
  var
    v1: ICell; { on }
  begin
    Result := nil;
    CheckCount(A,1);
    v1 := A[0].V.Clone;
    H.Call('Keyboard.ioctl',[H.Lookup('defKeyboard._break'),v1]);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing import provider');
  H.Require(['Keyboard.ioctl','defKeyboard._break']);
  Result := Body(Args);
end;

function P19_set_shift(H: TImports; const Args: array of ICell): ICell;
  function Body(const A: array of ICell): ICell; { set_shift }
  var
    v1: ICell; { on }
  begin
    Result := nil;
    CheckCount(A,1);
    v1 := A[0].V.Clone;
    H.Call('Keyboard.ioctl',[H.Lookup('defKeyboard._shift'),v1]);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing import provider');
  H.Require(['Keyboard.ioctl','defKeyboard._shift']);
  Result := Body(Args);
end;

function P20_set_caps(H: TImports; const Args: array of ICell): ICell;
  function Body(const A: array of ICell): ICell; { set_caps }
  var
    v1: ICell; { on }
  begin
    Result := nil;
    CheckCount(A,1);
    v1 := A[0].V.Clone;
    H.Call('Keyboard.ioctl',[H.Lookup('defKeyboard._caps'),v1]);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing import provider');
  H.Require(['Keyboard.ioctl','defKeyboard._caps']);
  Result := Body(Args);
end;

function P21_set_nums(H: TImports; const Args: array of ICell): ICell;
  function Body(const A: array of ICell): ICell; { set_nums }
  var
    v1: ICell; { on }
  begin
    Result := nil;
    CheckCount(A,1);
    v1 := A[0].V.Clone;
    H.Call('Keyboard.ioctl',[H.Lookup('defKeyboard._nums'),v1]);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing import provider');
  H.Require(['Keyboard.ioctl','defKeyboard._nums']);
  Result := Body(Args);
end;

function P22_set_foreign(H: TImports; const Args: array of ICell): ICell;
  function Body(const A: array of ICell): ICell; { set_foreign }
  var
    v1: ICell; { on }
  begin
    Result := nil;
    CheckCount(A,1);
    v1 := A[0].V.Clone;
    H.Call('Keyboard.ioctl',[H.Lookup('defKeyboard._foreign'),v1]);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing import provider');
  H.Require(['Keyboard.ioctl','defKeyboard._foreign']);
  Result := Body(Args);
end;

function P23_set_autorep(H: TImports; const Args: array of ICell): ICell;
  function Body(const A: array of ICell): ICell; { set_autorep }
  var
    v1: ICell; { on }
  begin
    Result := nil;
    CheckCount(A,1);
    v1 := A[0].V.Clone;
    H.Call('Keyboard.ioctl',[H.Lookup('defKeyboard._autorep'),v1]);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing import provider');
  H.Require(['Keyboard.ioctl','defKeyboard._autorep']);
  Result := Body(Args);
end;

function P24_reset(H: TImports; const Args: array of ICell): ICell;
  function Body(const A: array of ICell): ICell; { reset }
  begin
    Result := nil;
    CheckCount(A,0);
    H.Call('Keyboard.ioctl',[H.Lookup('defKeyboard._reset')]);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing import provider');
  H.Require(['Keyboard.ioctl','defKeyboard._reset']);
  Result := Body(Args);
end;

function P25_nop(H: TImports; const Args: array of ICell): ICell;
  function Body(const A: array of ICell): ICell; { nop }
  var
    v1: ICell; { r }
  begin
    Result := nil;
    CheckCount(A,0);
    v1 := H.NewValue('defRequest.REQUEST');
    v1.V.Field('op').V.Put(H.Lookup('defRequest.NOP'));
    H.Call('Keyboard.doio',[H.Lookup('Keyboard.file'),v1]);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing import provider');
  H.Require(['Keyboard.doio','Keyboard.file','defRequest.NOP','defRequest.REQUEST']);
  Result := Body(Args);
end;

function Invoke(const Name: string; H: TImports; const A: array of ICell): ICell;
begin
  case Name of
    'bioctl': Result := P1_bioctl(H,A);
    'start': Result := P2_start(H,A);
    'START': Result := P4_START(H,A);
    'ioctl': Result := P5_ioctl(H,A);
    'restore': Result := P6_restore(H,A);
    'finish': Result := P7_finish(H,A);
    'read': Result := P8_read(H,A);
    'drop': Result := P10_drop(H,A);
    'swallow': Result := P11_swallow(H,A);
    'ready': Result := P12_ready(H,A);
    'wait': Result := P13_wait(H,A);
    'bell': Result := P14_bell(H,A);
    'set_raw': Result := P15_set_raw(H,A);
    'set_bell': Result := P16_set_bell(H,A);
    'user_break': Result := P17_user_break(H,A);
    'set_break': Result := P18_set_break(H,A);
    'set_shift': Result := P19_set_shift(H,A);
    'set_caps': Result := P20_set_caps(H,A);
    'set_nums': Result := P21_set_nums(H,A);
    'set_foreign': Result := P22_set_foreign(H,A);
    'set_autorep': Result := P23_set_autorep(H,A);
    'reset': Result := P24_reset(H,A);
    'nop': Result := P25_nop(H,A);
  else raise EMxFault.Create('Unknown procedure '+Name);
  end;
end;
end.

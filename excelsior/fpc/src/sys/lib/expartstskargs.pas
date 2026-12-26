unit ExPartstskArgs;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function P2_del_word(H: TImports; const Args: array of ICell): ICell;
function P4_flag(H: TImports; const Args: array of ICell): ICell;
function P5_string(H: TImports; const Args: array of ICell): ICell;
function P6_number(H: TImports; const Args: array of ICell): ICell;
function P7_dispose(H: TImports; const Args: array of ICell): ICell;
function Invoke(const Name: string; H: TImports; const A: array of ICell): ICell;
implementation
uses ExKronos;
function P2_del_word(H: TImports; const Args: array of ICell): ICell;
  function Body(const A: array of ICell): ICell; { del_word }
  var
    v1: ICell; { n }
    v2: ICell; { i }
    tmp3: Integer;
    tmp4: Integer;
  begin
    Result := nil;
    CheckCount(A,1);
    v1 := A[0].V.Clone;
    v2 := Scalar('INTEGER');
    if Bool(Binary('<',v1,Num(0)).V.Truth or Binary('>',v1,Builtin('HIGH',[H.Lookup('tskArgs.words')])).V.Truth).V.Truth then begin
      Builtin('ASSERT',[Bool(False),Num(79)]);
    end;
    Builtin('DISPOSE',[H.Lookup('tskArgs.words').V.Item(v1.V.N)]);
    v2.V.Put(v1);
    tmp3 := Binary('-',Builtin('HIGH',[H.Lookup('tskArgs.words')]),Num(1)).V.N;
    tmp4 := Num(1).V.N;
    while InLoop(v2,tmp3,tmp4) do begin
      ExCheckpoint;
      StoreValue(H.Lookup('tskArgs.words').V.Item(v2.V.N).V.Deref,H.Lookup('tskArgs.words').V.Item(Binary('+',v2,Num(1)).V.N).V.Deref);
      Advance(v2,tmp4);
    end;
    Builtin('RESIZE',[H.Lookup('tskArgs.words'),Builtin('HIGH',[H.Lookup('tskArgs.words')])]);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing import provider');
  H.Require(['tskArgs.words']);
  Result := Body(Args);
end;

function P4_flag(H: TImports; const Args: array of ICell): ICell;
  function Body(const A: array of ICell): ICell; { flag }
  var
    v1: ICell; { prefix }
    v2: ICell; { c }
    v3: ICell; { f }
  begin
    Result := nil;
    CheckCount(A,2);
    v1 := A[0].V.Clone;
    v2 := A[1].V.Clone;
    v3 := H.NewValue('tskArgs.f_ptr');
    v3.V.Put(H.Lookup('tskArgs.flags'));
    while Bool(Binary('#',v3,Scalar('ADDRESS')).V.Truth and Binary('#',v3.V.Deref.V.Field('pre'),v1).V.Truth).V.Truth do begin
      ExCheckpoint;
      v3.V.Put(v3.V.Deref.V.Field('next'));
    end;
    Exit(Bool(Binary('#',v3,Scalar('ADDRESS')).V.Truth and Binary('IN',Binary('MOD',Builtin('ORD',[v2]),Num(32)),v3.V.Deref.V.Field('set').V.Item(Binary('DIV',Builtin('ORD',[v2]),Num(32)).V.N)).V.Truth).V.Clone);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing import provider');
  H.Require(['tskArgs.f_ptr','tskArgs.flags']);
  Result := Body(Args);
end;

function P5_string(H: TImports; const Args: array of ICell): ICell;
  function Body(const A: array of ICell): ICell; { string }
  var
    v1: ICell; { name }
    v2: ICell; { s }
    v3: ICell; { l }
    v4: ICell; { p }
  begin
    Result := nil;
    CheckCount(A,2);
    v1 := A[0];
    v2 := A[1];
    v3 := H.NewValue('tskArgs.e_ptr');
    v4 := H.NewValue('tskArgs.e_ptr');
    v3.V.Put(H.Lookup('tskArgs.equ'));
    v4.V.Put(Scalar('ADDRESS'));
    while Bool(Binary('#',v3,Scalar('ADDRESS')).V.Truth and Binary('#',v3.V.Deref.V.Field('name'),v1).V.Truth).V.Truth do begin
      ExCheckpoint;
      v4.V.Put(v3);
      v3.V.Put(v3.V.Deref.V.Field('next'));
    end;
    if Binary('#',v3,Scalar('ADDRESS')).V.Truth then begin
      StoreValue(v2.V.Deref,v3.V.Deref.V.Field('body').V.Deref);
      Exit(Bool(True).V.Clone);
    end;
    H.Call('tskEnv.get_str',[v1,v2]);
    Exit(H.Lookup('tskEnv.done').V.Clone);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing import provider');
  H.Require(['tskArgs.e_ptr','tskArgs.equ','tskEnv.done','tskEnv.get_str']);
  Result := Body(Args);
end;

function P6_number(H: TImports; const Args: array of ICell): ICell;
  function Body(const A: array of ICell): ICell; { number }
  var
    v1: ICell; { name }
    v2: ICell; { n }
    v3: ICell; { s }
    v4: ICell; { p }
    v5: ICell; { done }
  begin
    Result := nil;
    CheckCount(A,2);
    v1 := A[0];
    v2 := A[1];
    v3 := Scalar('STRING');
    v4 := Scalar('INTEGER');
    v5 := Scalar('BOOLEAN');
    if Unary('NOT',H.Call('tskArgs.string',[v1,v3])).V.Truth then begin
      Exit(Bool(False).V.Clone);
    end;
    v4.V.Put(Num(0));
    H.Call('Strings.iscan',[v2,v3,v4,v5]);
    Exit(v5.V.Clone);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing import provider');
  H.Require(['Strings.iscan','tskArgs.string']);
  Result := Body(Args);
end;

function P7_dispose(H: TImports; const Args: array of ICell): ICell;
  function Body(const A: array of ICell): ICell; { dispose }
  var
    v1: ICell; { i }
    v2: ICell; { f }
    v3: ICell; { e }
    tmp4: Integer;
    tmp5: Integer;
  begin
    Result := nil;
    CheckCount(A,0);
    v1 := Scalar('INTEGER');
    v2 := H.NewValue('tskArgs.f_ptr');
    v3 := H.NewValue('tskArgs.e_ptr');
    v1.V.Put(Num(0));
    tmp4 := Builtin('HIGH',[H.Lookup('tskArgs.words')]).V.N;
    tmp5 := Num(1).V.N;
    while InLoop(v1,tmp4,tmp5) do begin
      ExCheckpoint;
      Builtin('DISPOSE',[H.Lookup('tskArgs.words').V.Item(v1.V.N)]);
      Advance(v1,tmp5);
    end;
    Builtin('DISPOSE',[H.Lookup('tskArgs.words')]);
    while Binary('#',H.Lookup('tskArgs.flags'),Scalar('ADDRESS')).V.Truth do begin
      ExCheckpoint;
      v2.V.Put(H.Lookup('tskArgs.flags'));
      H.Lookup('tskArgs.flags').V.Put(H.Lookup('tskArgs.flags').V.Deref.V.Field('next'));
      Builtin('DISPOSE',[v2]);
    end;
    while Binary('#',H.Lookup('tskArgs.equ'),Scalar('ADDRESS')).V.Truth do begin
      ExCheckpoint;
      v3.V.Put(H.Lookup('tskArgs.equ'));
      H.Lookup('tskArgs.equ').V.Put(H.Lookup('tskArgs.equ').V.Deref.V.Field('next'));
      Builtin('DISPOSE',[v3.V.Deref.V.Field('body')]);
      Builtin('DISPOSE',[v3.V.Deref.V.Field('name')]);
      Builtin('DISPOSE',[v3]);
    end;
  end;
begin
  if H=nil then raise EMxFault.Create('Missing import provider');
  H.Require(['tskArgs.e_ptr','tskArgs.equ','tskArgs.f_ptr','tskArgs.flags','tskArgs.words']);
  Result := Body(Args);
end;

function Invoke(const Name: string; H: TImports; const A: array of ICell): ICell;
begin
  case Name of
    'del_word': Result := P2_del_word(H,A);
    'flag': Result := P4_flag(H,A);
    'string': Result := P5_string(H,A);
    'number': Result := P6_number(H,A);
    'dispose': Result := P7_dispose(H,A);
  else raise EMxFault.Create('Unknown procedure '+Name);
  end;
end;
end.

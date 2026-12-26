unit ExPartsStrings;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function P5_len(H: TImports; const Args: array of ICell): ICell;
function P6_app(H: TImports; const Args: array of ICell): ICell;
function P7_copy(H: TImports; const Args: array of ICell): ICell;
function P8_delete(H: TImports; const Args: array of ICell): ICell;
function P10_sub_str(H: TImports; const Args: array of ICell): ICell;
function P11_sub_arr(H: TImports; const Args: array of ICell): ICell;
function P12_replace(H: TImports; const Args: array of ICell): ICell;
function P13_skip(H: TImports; const Args: array of ICell): ICell;
function P14_search(H: TImports; const Args: array of ICell): ICell;
function P15_scan(H: TImports; const Args: array of ICell): ICell;
function P18_move(H: TImports; const Args: array of ICell): ICell;
function Invoke(const Name: string; H: TImports; const A: array of ICell): ICell;
implementation
uses ExKronos;
function P5_len(H: TImports; const Args: array of ICell): ICell;
  function Body(const A: array of ICell): ICell; { len }
  var
    v1: ICell; { s }
    v2: ICell; { i }
  begin
    Result := nil;
    CheckCount(A,1);
    v1 := A[0];
    v2 := Scalar('INTEGER');
    v2.V.Put(Num(0));
    while Bool(Binary('<=',v2,Builtin('HIGH',[v1])).V.Truth and Binary('#',v1.V.Item(v2.V.N),Character(0)).V.Truth).V.Truth do begin
      ExCheckpoint;
      Builtin('INC',[v2]);
    end;
    Exit(v2.V.Clone);
  end;
begin
  Result := Body(Args);
end;

function P6_app(H: TImports; const Args: array of ICell): ICell;
  function Body(const A: array of ICell): ICell; { app }
  var
    v1: ICell; { d }
    v2: ICell; { s }
    v3: ICell; { i }
    v4: ICell; { j }
    v5: ICell; { h }
  begin
    Result := nil;
    CheckCount(A,2);
    v1 := A[0];
    v2 := A[1];
    v3 := Scalar('INTEGER');
    v4 := Scalar('INTEGER');
    v5 := Scalar('INTEGER');
    v3.V.Put(Num(0));
    while Bool(Binary('<=',v3,Builtin('HIGH',[v1])).V.Truth and Binary('#',v1.V.Item(v3.V.N),Character(0)).V.Truth).V.Truth do begin
      ExCheckpoint;
      Builtin('INC',[v3]);
    end;
    v5.V.Put(Binary('+',Builtin('HIGH',[v2]),Num(1)));
    if Binary('>',Binary('+',v3,v5),Builtin('HIGH',[v1])).V.Truth then begin
      v5.V.Put(Binary('-',Builtin('HIGH',[v1]),v3));
    end;
    v4.V.Put(Num(0));
    while Bool(Binary('<',v4,v5).V.Truth and Binary('#',v2.V.Item(v4.V.N),Character(0)).V.Truth).V.Truth do begin
      ExCheckpoint;
      v1.V.Item(v3.V.N).V.Put(v2.V.Item(v4.V.N));
      Builtin('INC',[v4]);
      Builtin('INC',[v3]);
    end;
    if Binary('<=',v3,Builtin('HIGH',[v1])).V.Truth then begin
      v1.V.Item(v3.V.N).V.Put(Character(0));
    end;
  end;
begin
  Result := Body(Args);
end;

function P7_copy(H: TImports; const Args: array of ICell): ICell;
  function Body(const A: array of ICell): ICell; { copy }
  var
    v1: ICell; { d }
    v2: ICell; { s }
    v3: ICell; { i }
    v4: ICell; { h }
  begin
    Result := nil;
    CheckCount(A,2);
    v1 := A[0];
    v2 := A[1];
    v3 := Scalar('INTEGER');
    v4 := Scalar('INTEGER');
    v4.V.Put(Binary('+',Builtin('HIGH',[v2]),Num(1)));
    if Binary('>',v4,Builtin('HIGH',[v1])).V.Truth then begin
      v4.V.Put(Builtin('HIGH',[v1]));
    end;
    v3.V.Put(Num(0));
    while Bool(Binary('<',v3,v4).V.Truth and Binary('#',v2.V.Item(v3.V.N),Character(0)).V.Truth).V.Truth do begin
      ExCheckpoint;
      v1.V.Item(v3.V.N).V.Put(v2.V.Item(v3.V.N));
      Builtin('INC',[v3]);
    end;
    if Binary('<=',v3,Builtin('HIGH',[v1])).V.Truth then begin
      v1.V.Item(v3.V.N).V.Put(Character(0));
    end;
  end;
begin
  Result := Body(Args);
end;

function P8_delete(H: TImports; const Args: array of ICell): ICell;
  function Body(const A: array of ICell): ICell; { delete }
  var
    v1: ICell; { s }
    v2: ICell; { pos }
    v3: ICell; { size }
    v4: ICell; { i }
    v5: ICell; { hi }
  begin
    Result := nil;
    CheckCount(A,3);
    v1 := A[0];
    v2 := A[1].V.Clone;
    v3 := A[2].V.Clone;
    v4 := Scalar('INTEGER');
    v5 := Scalar('INTEGER');
    if Binary('<=',v3,Num(0)).V.Truth then begin
      Exit;
    end;
    Builtin('ASSERT',[Binary('>=',v2,Num(0)),Num(79)]);
    v4.V.Put(Binary('+',v2,v3));
    while Bool(Binary('<=',v4,Builtin('HIGH',[v1])).V.Truth and Binary('#',v1.V.Item(v4.V.N),Character(0)).V.Truth).V.Truth do begin
      ExCheckpoint;
      v1.V.Item(v2.V.N).V.Put(v1.V.Item(v4.V.N));
      Builtin('INC',[v2]);
      Builtin('INC',[v4]);
    end;
    if Binary('<=',v2,Builtin('HIGH',[v1])).V.Truth then begin
      v1.V.Item(v2.V.N).V.Put(Character(0));
    end;
  end;
begin
  Result := Body(Args);
end;

function P10_sub_str(H: TImports; const Args: array of ICell): ICell;
  function Body(const A: array of ICell): ICell; { sub_str }
  var
    v1: ICell; { sub }
    v2: ICell; { str }
    v3: ICell; { pos }
    v4: ICell; { size }
    v5: ICell; { i }
    v6: ICell; { l }
  begin
    Result := nil;
    CheckCount(A,4);
    v1 := A[0];
    v2 := A[1];
    v3 := A[2].V.Clone;
    v4 := A[3].V.Clone;
    v5 := Scalar('INTEGER');
    v6 := Scalar('INTEGER');
    Builtin('ASSERT',[Bool(Binary('>=',v3,Num(0)).V.Truth and Binary('>=',v4,Num(0)).V.Truth),Num(79)]);
    v6.V.Put(H.Call('Strings.len',[v2]));
    if Binary('>',Binary('+',v4,v3),v6).V.Truth then begin
      v4.V.Put(Binary('-',v6,v3));
    end;
    if Binary('>',v4,Builtin('HIGH',[v1])).V.Truth then begin
      v4.V.Put(Builtin('HIGH',[v1]));
    end;
    v5.V.Put(Num(0));
    while Binary('<',v5,v4).V.Truth do begin
      ExCheckpoint;
      v1.V.Item(v5.V.N).V.Put(v2.V.Item(Binary('+',v3,v5).V.N));
      Builtin('INC',[v5]);
    end;
    if Binary('<=',v5,Builtin('HIGH',[v1])).V.Truth then begin
      v1.V.Item(v5.V.N).V.Put(Character(0));
    end;
  end;
begin
  if H=nil then raise EMxFault.Create('Missing import provider');
  H.Require(['Strings.len']);
  Result := Body(Args);
end;

function P11_sub_arr(H: TImports; const Args: array of ICell): ICell;
  function Body(const A: array of ICell): ICell; { sub_arr }
  var
    v1: ICell; { sub }
    v2: ICell; { str }
    v3: ICell; { pos }
    v4: ICell; { size }
    v5: ICell; { i }
  begin
    Result := nil;
    CheckCount(A,4);
    v1 := A[0];
    v2 := A[1];
    v3 := A[2].V.Clone;
    v4 := A[3].V.Clone;
    v5 := Scalar('INTEGER');
    Builtin('ASSERT',[Bool(Binary('>=',v3,Num(0)).V.Truth and Binary('>=',v4,Num(0)).V.Truth),Num(79)]);
    if Binary('>',Binary('+',v3,v4),Builtin('HIGH',[v2])).V.Truth then begin
      v4.V.Put(Binary('-',Builtin('HIGH',[v2]),v3));
    end;
    if Binary('>',v4,Builtin('HIGH',[v1])).V.Truth then begin
      v4.V.Put(Builtin('HIGH',[v1]));
    end;
    v5.V.Put(Num(0));
    while Binary('<',v5,v4).V.Truth do begin
      ExCheckpoint;
      v1.V.Item(v5.V.N).V.Put(v2.V.Item(Binary('+',v3,v5).V.N));
      Builtin('INC',[v5]);
    end;
    if Binary('<=',v5,Builtin('HIGH',[v1])).V.Truth then begin
      v1.V.Item(v5.V.N).V.Put(Character(0));
    end;
  end;
begin
  Result := Body(Args);
end;

function P12_replace(H: TImports; const Args: array of ICell): ICell;
  function Body(const A: array of ICell): ICell; { replace }
  var
    v1: ICell; { d }
    v2: ICell; { s }
    v3: ICell; { pos }
    v4: ICell; { size }
    v5: ICell; { i }
    v6: ICell; { lim }
  begin
    Result := nil;
    CheckCount(A,4);
    v1 := A[0];
    v2 := A[1];
    v3 := A[2].V.Clone;
    v4 := A[3].V.Clone;
    v5 := Scalar('INTEGER');
    v6 := Scalar('INTEGER');
    if Binary('>',v4,Builtin('HIGH',[v2])).V.Truth then begin
      v4.V.Put(Binary('+',Builtin('HIGH',[v2]),Num(1)));
    end;
    v6.V.Put(Binary('-',Binary('+',v3,v4),Num(1)));
    if Binary('>',v6,Builtin('HIGH',[v1])).V.Truth then begin
      v6.V.Put(Builtin('HIGH',[v1]));
    end;
    v5.V.Put(Num(0));
    while Bool(Binary('<=',v3,v6).V.Truth and Binary('#',v2.V.Item(v5.V.N),Character(0)).V.Truth).V.Truth do begin
      ExCheckpoint;
      v1.V.Item(v3.V.N).V.Put(v2.V.Item(v5.V.N));
      Builtin('INC',[v5]);
      Builtin('INC',[v3]);
    end;
  end;
begin
  Result := Body(Args);
end;

function P13_skip(H: TImports; const Args: array of ICell): ICell;
  function Body(const A: array of ICell): ICell; { skip }
  var
    v1: ICell; { s }
    v2: ICell; { pos }
    v3: ICell; { ch }
  begin
    Result := nil;
    CheckCount(A,3);
    v1 := A[0];
    v2 := A[1];
    v3 := A[2].V.Clone;
    Builtin('ASSERT',[Binary('>=',v2,Num(0))]);
    while Bool(Binary('<=',v2,Builtin('HIGH',[v1])).V.Truth and Binary('=',v1.V.Item(v2.V.N),v3).V.Truth).V.Truth do begin
      ExCheckpoint;
      Builtin('INC',[v2]);
    end;
  end;
begin
  Result := Body(Args);
end;

function P14_search(H: TImports; const Args: array of ICell): ICell;
  function Body(const A: array of ICell): ICell; { search }
  var
    v1: ICell; { s }
    v2: ICell; { pos }
    v3: ICell; { ch }
  begin
    Result := nil;
    CheckCount(A,3);
    v1 := A[0];
    v2 := A[1];
    v3 := A[2].V.Clone;
    Builtin('ASSERT',[Binary('>=',v2,Num(0))]);
    while Bool(Bool(Binary('<=',v2,Builtin('HIGH',[v1])).V.Truth and Binary('#',v1.V.Item(v2.V.N),v3).V.Truth).V.Truth and Binary('#',v1.V.Item(v2.V.N),Character(0)).V.Truth).V.Truth do begin
      ExCheckpoint;
      Builtin('INC',[v2]);
    end;
  end;
begin
  Result := Body(Args);
end;

function P15_scan(H: TImports; const Args: array of ICell): ICell;
  function Body(const A: array of ICell): ICell; { scan }
  var
    v1: ICell; { s }
    v2: ICell; { pos }
    v3: ICell; { p }
    v4: ICell; { done }
    v5: ICell; { i }
  begin
    Result := nil;
    CheckCount(A,4);
    v1 := A[0];
    v2 := A[1];
    v3 := A[2];
    v4 := A[3];
    v5 := Scalar('INTEGER');
    Builtin('ASSERT',[Binary('>=',v2,Num(0))]);
    v5.V.Put(Num(0));
    while Bool(Bool(Bool(Binary('<=',v2,Builtin('HIGH',[v1])).V.Truth and Binary('<=',v5,Builtin('HIGH',[v3])).V.Truth).V.Truth and Binary('#',v3.V.Item(v5.V.N),Character(0)).V.Truth).V.Truth and Binary('=',v1.V.Item(v2.V.N),v3.V.Item(v5.V.N)).V.Truth).V.Truth do begin
      ExCheckpoint;
      Builtin('INC',[v2]);
      Builtin('INC',[v5]);
    end;
    v4.V.Put(Bool(Binary('>',v5,Builtin('HIGH',[v3])).V.Truth or Binary('=',v3.V.Item(v5.V.N),Character(0)).V.Truth));
  end;
begin
  Result := Body(Args);
end;

function P18_move(H: TImports; const Args: array of ICell): ICell;
  function Body(const A: array of ICell): ICell; { move }
  var
    v1: ICell; { d }
    v2: ICell; { dp }
    v3: ICell; { s }
    v4: ICell; { sp }
    v5: ICell; { len }
  begin
    Result := nil;
    CheckCount(A,5);
    v1 := A[0];
    v2 := A[1].V.Clone;
    v3 := A[2];
    v4 := A[3].V.Clone;
    v5 := A[4].V.Clone;
    if Binary('>',Binary('+',v4,v5),Builtin('BYTES',[v3])).V.Truth then begin
      v5.V.Put(Binary('-',Builtin('BYTES',[v3]),v4));
    end;
    if Binary('>',Binary('+',v2,v5),Builtin('BYTES',[v1])).V.Truth then begin
      v5.V.Put(Binary('-',Builtin('BYTES',[v1]),v2));
    end;
    if Binary('>',v5,Num(0)).V.Truth then begin
      H.Call('lowLevel.cmove',[Builtin('ADR',[v1]),v2,Builtin('ADR',[v3]),v4,v5]);
    end;
  end;
begin
  if H=nil then raise EMxFault.Create('Missing import provider');
  H.Require(['lowLevel.cmove']);
  Result := Body(Args);
end;

function Invoke(const Name: string; H: TImports; const A: array of ICell): ICell;
begin
  case Name of
    'len': Result := P5_len(H,A);
    'app': Result := P6_app(H,A);
    'copy': Result := P7_copy(H,A);
    'delete': Result := P8_delete(H,A);
    'sub_str': Result := P10_sub_str(H,A);
    'sub_arr': Result := P11_sub_arr(H,A);
    'replace': Result := P12_replace(H,A);
    'skip': Result := P13_skip(H,A);
    'search': Result := P14_search(H,A);
    'scan': Result := P15_scan(H,A);
    'move': Result := P18_move(H,A);
  else raise EMxFault.Create('Unknown procedure '+Name);
  end;
end;
end.

unit ExPartsTerminal;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function P1_bioctl(H: TImports; const Args: array of ICell): ICell;
function P2_start(H: TImports; const Args: array of ICell): ICell;
function P4_START(H: TImports; const Args: array of ICell): ICell;
function P5_ioctl(H: TImports; const Args: array of ICell): ICell;
function P6_restore(H: TImports; const Args: array of ICell): ICell;
function P7_finish(H: TImports; const Args: array of ICell): ICell;
function P8_Write(H: TImports; const Args: array of ICell): ICell;
function P10_write(H: TImports; const Args: array of ICell): ICell;
function P11_ws(H: TImports; const Args: array of ICell): ICell;
function P12_print(H: TImports; const Args: array of ICell): ICell;
function P15_Show(H: TImports; const Args: array of ICell): ICell;
function P16_home(H: TImports; const Args: array of ICell): ICell;
function P17_bottom(H: TImports; const Args: array of ICell): ICell;
function P18_erase(H: TImports; const Args: array of ICell): ICell;
function P19_erase_line(H: TImports; const Args: array of ICell): ICell;
function P20_erase_chars(H: TImports; const Args: array of ICell): ICell;
function P21_repeat(H: TImports; const Args: array of ICell): ICell;
function P22_roll_down(H: TImports; const Args: array of ICell): ICell;
function P23_roll_up(H: TImports; const Args: array of ICell): ICell;
function P24_scroll_down(H: TImports; const Args: array of ICell): ICell;
function P25_scroll_up(H: TImports; const Args: array of ICell): ICell;
function P26_set_pos(H: TImports; const Args: array of ICell): ICell;
function P27_up(H: TImports; const Args: array of ICell): ICell;
function P28_down(H: TImports; const Args: array of ICell): ICell;
function P29_left(H: TImports; const Args: array of ICell): ICell;
function P30_right(H: TImports; const Args: array of ICell): ICell;
function P31_ins_char(H: TImports; const Args: array of ICell): ICell;
function P32_del_char(H: TImports; const Args: array of ICell): ICell;
function P33_ins_line(H: TImports; const Args: array of ICell): ICell;
function P34_del_line(H: TImports; const Args: array of ICell): ICell;
function P35_get_state(H: TImports; const Args: array of ICell): ICell;
function P36_set_smooth(H: TImports; const Args: array of ICell): ICell;
function P37_set_awp(H: TImports; const Args: array of ICell): ICell;
function P38_set_raw(H: TImports; const Args: array of ICell): ICell;
function P39_set_scr(H: TImports; const Args: array of ICell): ICell;
function P40_set_cursor(H: TImports; const Args: array of ICell): ICell;
function P41_set_reverse(H: TImports; const Args: array of ICell): ICell;
function P42_set_underline(H: TImports; const Args: array of ICell): ICell;
function P43_set_color(H: TImports; const Args: array of ICell): ICell;
function P44_set_back(H: TImports; const Args: array of ICell): ICell;
function P45_set_blinking(H: TImports; const Args: array of ICell): ICell;
function P46_set_something(H: TImports; const Args: array of ICell): ICell;
function P47_set_cinter(H: TImports; const Args: array of ICell): ICell;
function P48_set_font(H: TImports; const Args: array of ICell): ICell;
function P49_load_font(H: TImports; const Args: array of ICell): ICell;
function P50_set_attr(H: TImports; const Args: array of ICell): ICell;
function P51_get_attr(H: TImports; const Args: array of ICell): ICell;
function P52_reset(H: TImports; const Args: array of ICell): ICell;
function P53_nop(H: TImports; const Args: array of ICell): ICell;
function P54_init(H: TImports; const Args: array of ICell): ICell;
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
    H.Lookup('Terminal.done').V.Put(H.Lookup('BIO.done'));
    if Unary('NOT',H.Lookup('Terminal.done')).V.Truth then begin
      H.Lookup('Terminal.error').V.Put(H.Lookup('BIO.error'));
    end;
  end;
begin
  if H=nil then raise EMxFault.Create('Missing import provider');
  H.Require(['BIO.doio','BIO.done','BIO.error','Terminal.done','Terminal.error','defRequest.CONTROL','defRequest.REQUEST']);
  Result := Body(Args);
end;

function P2_start(H: TImports; const Args: array of ICell): ICell;
  function Body(const A: array of ICell): ICell; { start }
  var
    v1: ICell; { xxx }
    v2: ICell; { r }
    v3: ICell; { info }
  begin
    Result := nil;
    CheckCount(A,2);
    v1 := A[0].V.Clone;
    v2 := A[1];
    v3 := H.NewValue('defTerminal.STATE');
    H.Lookup('Terminal.doio').V.Put(H.Lookup('BIO.doio'));
    H.Call('Terminal.ioctl',[H.Lookup('defTerminal._reset')]);
    H.Call('Terminal.doio',[H.Lookup('Terminal.file'),v2]);
    H.Lookup('Terminal.done').V.Put(H.Lookup('BIO.done'));
    if Unary('NOT',H.Lookup('Terminal.done')).V.Truth then begin
      H.Lookup('Terminal.error').V.Put(H.Lookup('BIO.error'));
    end;
  end;
begin
  if H=nil then raise EMxFault.Create('Missing import provider');
  H.Require(['BIO.doio','BIO.done','BIO.error','Terminal.doio','Terminal.done','Terminal.error','Terminal.file','Terminal.ioctl','defTerminal.STATE','defTerminal._reset']);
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
    H.Call('tskEnv.get_str',[H.Lookup('tskEnv.tty'),v3]);
    if H.Lookup('tskEnv.done').V.Truth then begin
      H.Call('Terminal.attach',[v3]);
    end
    else begin
      H.Lookup('Terminal.done').V.Put(Bool(False));
      H.Lookup('Terminal.error').V.Put(H.Lookup('tskEnv.error'));
      Exit;
    end;
    if H.Lookup('Terminal.done').V.Truth then begin
      H.Call('Terminal.start',[H.Lookup('Terminal.file'),v2]);
    end;
  end;
begin
  if H=nil then raise EMxFault.Create('Missing import provider');
  H.Require(['Terminal.attach','Terminal.done','Terminal.error','Terminal.file','Terminal.start','tskEnv.done','tskEnv.error','tskEnv.get_str','tskEnv.tty']);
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
    H.Call('Terminal.doio',[H.Lookup('Terminal.file'),v3]);
    H.Lookup('Terminal.done').V.Put(H.Lookup('BIO.done'));
    if Unary('NOT',H.Lookup('Terminal.done')).V.Truth then begin
      H.Lookup('Terminal.error').V.Put(H.Lookup('BIO.error'));
    end;
  end;
begin
  if H=nil then raise EMxFault.Create('Missing import provider');
  H.Require(['BIO.done','BIO.error','Terminal.doio','Terminal.done','Terminal.error','Terminal.file','defRequest.CONTROL','defRequest.REQUEST']);
  Result := Body(Args);
end;

function P6_restore(H: TImports; const Args: array of ICell): ICell;
  function Body(const A: array of ICell): ICell; { restore }
  var
    v1: ICell; { st }
  begin
    Result := nil;
    CheckCount(A,1);
    v1 := A[0];
    H.Call('Terminal.ioctl',[H.Lookup('defTerminal._restore'),v1]);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing import provider');
  H.Require(['Terminal.ioctl','defTerminal._restore']);
  Result := Body(Args);
end;

function P7_finish(H: TImports; const Args: array of ICell): ICell;
  function Body(const A: array of ICell): ICell; { finish }
  begin
    Result := nil;
    CheckCount(A,0);
    if H.Lookup('Terminal.restore?').V.Truth then begin
      H.Call('Terminal.restore',[H.Lookup('Terminal.save')]);
    end;
  end;
begin
  if H=nil then raise EMxFault.Create('Missing import provider');
  H.Require(['Terminal.restore','Terminal.restore?','Terminal.save']);
  Result := Body(Args);
end;

function P8_Write(H: TImports; const Args: array of ICell): ICell;
  function Body(const A: array of ICell): ICell; { Write }
  var
    v1: ICell; { ch }
    v2: ICell; { r }
  begin
    Result := nil;
    CheckCount(A,1);
    v1 := A[0].V.Clone;
    v2 := H.NewValue('defRequest.REQUEST');
    v2.V.Field('op').V.Put(H.Lookup('defRequest.WRITE'));
    v2.V.Field('buf').V.Put(Builtin('ADR',[v1]));
    v2.V.Field('pos').V.Put(Num(0));
    v2.V.Field('len').V.Put(Num(1));
    v2.V.Field('ofs').V.Put(Num(0));
    H.Lookup('Terminal.done').V.Put(Bool(True));
    H.Call('Terminal.doio',[H.Lookup('Terminal.file'),v2]);
    H.Lookup('Terminal.iolen').V.Put(v2.V.Field('len'));
    if Bool(H.Lookup('Terminal.done').V.Truth and Unary('NOT',H.Lookup('BIO.done')).V.Truth).V.Truth then begin
      H.Lookup('Terminal.done').V.Put(Bool(False));
      H.Lookup('Terminal.error').V.Put(H.Lookup('BIO.error'));
    end;
  end;
begin
  if H=nil then raise EMxFault.Create('Missing import provider');
  H.Require(['BIO.done','BIO.error','Terminal.doio','Terminal.done','Terminal.error','Terminal.file','Terminal.iolen','defRequest.REQUEST','defRequest.WRITE']);
  Result := Body(Args);
end;

function P10_write(H: TImports; const Args: array of ICell): ICell;
  function Body(const A: array of ICell): ICell; { write }
  var
    v1: ICell; { s }
    v2: ICell; { pos }
    v3: ICell; { len }
    v4: ICell; { r }
  begin
    Result := nil;
    CheckCount(A,3);
    v1 := A[0];
    v2 := A[1].V.Clone;
    v3 := A[2].V.Clone;
    v4 := H.NewValue('defRequest.REQUEST');
    v4.V.Field('op').V.Put(H.Lookup('defRequest.WRITE'));
    v4.V.Field('buf').V.Put(Builtin('ADR',[v1]));
    v4.V.Field('pos').V.Put(v2);
    v4.V.Field('len').V.Put(v3);
    v4.V.Field('ofs').V.Put(Num(0));
    H.Lookup('Terminal.done').V.Put(Bool(True));
    H.Call('Terminal.doio',[H.Lookup('Terminal.file'),v4]);
    H.Lookup('Terminal.iolen').V.Put(v4.V.Field('len'));
    if Bool(H.Lookup('Terminal.done').V.Truth and Unary('NOT',H.Lookup('BIO.done')).V.Truth).V.Truth then begin
      H.Lookup('Terminal.done').V.Put(Bool(False));
      H.Lookup('Terminal.error').V.Put(H.Lookup('BIO.error'));
    end;
  end;
begin
  if H=nil then raise EMxFault.Create('Missing import provider');
  H.Require(['BIO.done','BIO.error','Terminal.doio','Terminal.done','Terminal.error','Terminal.file','Terminal.iolen','defRequest.REQUEST','defRequest.WRITE']);
  Result := Body(Args);
end;

function P11_ws(H: TImports; const Args: array of ICell): ICell;
  function Body(const A: array of ICell): ICell; { ws }
  var
    v1: ICell; { x }
    v2: ICell; { s }
    v3: ICell; { pos }
    v4: ICell; { len }
    v5: ICell; { r }
  begin
    Result := nil;
    CheckCount(A,4);
    v1 := A[0].V.Clone;
    v2 := A[1];
    v3 := A[2].V.Clone;
    v4 := A[3].V.Clone;
    v5 := H.NewValue('defRequest.REQUEST');
    v5.V.Field('op').V.Put(H.Lookup('defRequest.WRITE'));
    v5.V.Field('buf').V.Put(Builtin('ADR',[v2]));
    v5.V.Field('pos').V.Put(v3);
    v5.V.Field('len').V.Put(v4);
    v5.V.Field('ofs').V.Put(Num(0));
    H.Lookup('Terminal.done').V.Put(Bool(True));
    H.Call('Terminal.doio',[H.Lookup('Terminal.file'),v5]);
    Builtin('INC',[H.Lookup('Terminal.iolen'),v5.V.Field('len')]);
    if Bool(H.Lookup('Terminal.done').V.Truth and Unary('NOT',H.Lookup('BIO.done')).V.Truth).V.Truth then begin
      H.Lookup('Terminal.done').V.Put(Bool(False));
      H.Lookup('Terminal.error').V.Put(H.Lookup('BIO.error'));
    end;
  end;
begin
  if H=nil then raise EMxFault.Create('Missing import provider');
  H.Require(['BIO.done','BIO.error','Terminal.doio','Terminal.done','Terminal.error','Terminal.file','Terminal.iolen','defRequest.REQUEST','defRequest.WRITE']);
  Result := Body(Args);
end;

function P12_print(H: TImports; const Args: array of ICell): ICell;
  function Body(const A: array of ICell): ICell; { print }
  var
    v1: ICell; { format }
    v2: ICell; { args }
  begin
    Result := nil;
    CheckCount(A,2);
    v1 := A[0];
    v2 := A[1];
    H.Lookup('Terminal.done').V.Put(Bool(True));
    H.Lookup('Terminal.iolen').V.Put(Num(0));
    H.Call('Formats.format',[Num(0),H.Lookup('Terminal.ws'),v1,v2]);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing import provider');
  H.Require(['Formats.format','Terminal.done','Terminal.iolen','Terminal.ws']);
  Result := Body(Args);
end;

function P15_Show(H: TImports; const Args: array of ICell): ICell;
  function Body(const A: array of ICell): ICell; { Show }
  var
    v1: ICell; { s }
  begin
    Result := nil;
    CheckCount(A,1);
    v1 := A[0];
    H.Call('Terminal.WriteString',[v1]);
    H.Call('Terminal.WriteLn',[]);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing import provider');
  H.Require(['Terminal.WriteLn','Terminal.WriteString']);
  Result := Body(Args);
end;

function P16_home(H: TImports; const Args: array of ICell): ICell;
  function Body(const A: array of ICell): ICell; { home }
  begin
    Result := nil;
    CheckCount(A,0);
    H.Call('Terminal.ioctl',[H.Lookup('defTerminal._home')]);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing import provider');
  H.Require(['Terminal.ioctl','defTerminal._home']);
  Result := Body(Args);
end;

function P17_bottom(H: TImports; const Args: array of ICell): ICell;
  function Body(const A: array of ICell): ICell; { bottom }
  begin
    Result := nil;
    CheckCount(A,0);
    H.Call('Terminal.ioctl',[H.Lookup('defTerminal._bottom')]);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing import provider');
  H.Require(['Terminal.ioctl','defTerminal._bottom']);
  Result := Body(Args);
end;

function P18_erase(H: TImports; const Args: array of ICell): ICell;
  function Body(const A: array of ICell): ICell; { erase }
  var
    v1: ICell; { how }
  begin
    Result := nil;
    CheckCount(A,1);
    v1 := A[0].V.Clone;
    H.Call('Terminal.ioctl',[H.Lookup('defTerminal._erase'),v1]);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing import provider');
  H.Require(['Terminal.ioctl','defTerminal._erase']);
  Result := Body(Args);
end;

function P19_erase_line(H: TImports; const Args: array of ICell): ICell;
  function Body(const A: array of ICell): ICell; { erase_line }
  var
    v1: ICell; { how }
  begin
    Result := nil;
    CheckCount(A,1);
    v1 := A[0].V.Clone;
    H.Call('Terminal.ioctl',[H.Lookup('defTerminal._erase_line'),v1]);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing import provider');
  H.Require(['Terminal.ioctl','defTerminal._erase_line']);
  Result := Body(Args);
end;

function P20_erase_chars(H: TImports; const Args: array of ICell): ICell;
  function Body(const A: array of ICell): ICell; { erase_chars }
  var
    v1: ICell; { no }
  begin
    Result := nil;
    CheckCount(A,1);
    v1 := A[0].V.Clone;
    H.Call('Terminal.ioctl',[H.Lookup('defTerminal._erase_chars'),v1]);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing import provider');
  H.Require(['Terminal.ioctl','defTerminal._erase_chars']);
  Result := Body(Args);
end;

function P21_repeat(H: TImports; const Args: array of ICell): ICell;
  function Body(const A: array of ICell): ICell; { repeat }
  var
    v1: ICell; { ch }
    v2: ICell; { no }
  begin
    Result := nil;
    CheckCount(A,2);
    v1 := A[0].V.Clone;
    v2 := A[1].V.Clone;
    H.Call('Terminal.ioctl',[H.Lookup('defTerminal._repeat'),v1,v2]);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing import provider');
  H.Require(['Terminal.ioctl','defTerminal._repeat']);
  Result := Body(Args);
end;

function P22_roll_down(H: TImports; const Args: array of ICell): ICell;
  function Body(const A: array of ICell): ICell; { roll_down }
  var
    v1: ICell; { n }
  begin
    Result := nil;
    CheckCount(A,1);
    v1 := A[0].V.Clone;
    H.Call('Terminal.ioctl',[H.Lookup('defTerminal._roll_down'),v1]);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing import provider');
  H.Require(['Terminal.ioctl','defTerminal._roll_down']);
  Result := Body(Args);
end;

function P23_roll_up(H: TImports; const Args: array of ICell): ICell;
  function Body(const A: array of ICell): ICell; { roll_up }
  var
    v1: ICell; { n }
  begin
    Result := nil;
    CheckCount(A,1);
    v1 := A[0].V.Clone;
    H.Call('Terminal.ioctl',[H.Lookup('defTerminal._roll_up'),v1]);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing import provider');
  H.Require(['Terminal.ioctl','defTerminal._roll_up']);
  Result := Body(Args);
end;

function P24_scroll_down(H: TImports; const Args: array of ICell): ICell;
  function Body(const A: array of ICell): ICell; { scroll_down }
  var
    v1: ICell; { n }
  begin
    Result := nil;
    CheckCount(A,1);
    v1 := A[0].V.Clone;
    H.Call('Terminal.ioctl',[H.Lookup('defTerminal._scroll_down'),v1]);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing import provider');
  H.Require(['Terminal.ioctl','defTerminal._scroll_down']);
  Result := Body(Args);
end;

function P25_scroll_up(H: TImports; const Args: array of ICell): ICell;
  function Body(const A: array of ICell): ICell; { scroll_up }
  var
    v1: ICell; { n }
  begin
    Result := nil;
    CheckCount(A,1);
    v1 := A[0].V.Clone;
    H.Call('Terminal.ioctl',[H.Lookup('defTerminal._scroll_up'),v1]);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing import provider');
  H.Require(['Terminal.ioctl','defTerminal._scroll_up']);
  Result := Body(Args);
end;

function P26_set_pos(H: TImports; const Args: array of ICell): ICell;
  function Body(const A: array of ICell): ICell; { set_pos }
  var
    v1: ICell; { line }
    v2: ICell; { col }
  begin
    Result := nil;
    CheckCount(A,2);
    v1 := A[0].V.Clone;
    v2 := A[1].V.Clone;
    H.Call('Terminal.ioctl',[H.Lookup('defTerminal._set_pos'),v1,v2]);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing import provider');
  H.Require(['Terminal.ioctl','defTerminal._set_pos']);
  Result := Body(Args);
end;

function P27_up(H: TImports; const Args: array of ICell): ICell;
  function Body(const A: array of ICell): ICell; { up }
  var
    v1: ICell; { n }
  begin
    Result := nil;
    CheckCount(A,1);
    v1 := A[0].V.Clone;
    H.Call('Terminal.ioctl',[H.Lookup('defTerminal._up'),v1]);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing import provider');
  H.Require(['Terminal.ioctl','defTerminal._up']);
  Result := Body(Args);
end;

function P28_down(H: TImports; const Args: array of ICell): ICell;
  function Body(const A: array of ICell): ICell; { down }
  var
    v1: ICell; { n }
  begin
    Result := nil;
    CheckCount(A,1);
    v1 := A[0].V.Clone;
    H.Call('Terminal.ioctl',[H.Lookup('defTerminal._down'),v1]);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing import provider');
  H.Require(['Terminal.ioctl','defTerminal._down']);
  Result := Body(Args);
end;

function P29_left(H: TImports; const Args: array of ICell): ICell;
  function Body(const A: array of ICell): ICell; { left }
  var
    v1: ICell; { n }
  begin
    Result := nil;
    CheckCount(A,1);
    v1 := A[0].V.Clone;
    H.Call('Terminal.ioctl',[H.Lookup('defTerminal._left'),v1]);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing import provider');
  H.Require(['Terminal.ioctl','defTerminal._left']);
  Result := Body(Args);
end;

function P30_right(H: TImports; const Args: array of ICell): ICell;
  function Body(const A: array of ICell): ICell; { right }
  var
    v1: ICell; { n }
  begin
    Result := nil;
    CheckCount(A,1);
    v1 := A[0].V.Clone;
    H.Call('Terminal.ioctl',[H.Lookup('defTerminal._right'),v1]);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing import provider');
  H.Require(['Terminal.ioctl','defTerminal._right']);
  Result := Body(Args);
end;

function P31_ins_char(H: TImports; const Args: array of ICell): ICell;
  function Body(const A: array of ICell): ICell; { ins_char }
  var
    v1: ICell; { n }
  begin
    Result := nil;
    CheckCount(A,1);
    v1 := A[0].V.Clone;
    H.Call('Terminal.ioctl',[H.Lookup('defTerminal._ins_char'),v1]);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing import provider');
  H.Require(['Terminal.ioctl','defTerminal._ins_char']);
  Result := Body(Args);
end;

function P32_del_char(H: TImports; const Args: array of ICell): ICell;
  function Body(const A: array of ICell): ICell; { del_char }
  var
    v1: ICell; { n }
  begin
    Result := nil;
    CheckCount(A,1);
    v1 := A[0].V.Clone;
    H.Call('Terminal.ioctl',[H.Lookup('defTerminal._del_char'),v1]);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing import provider');
  H.Require(['Terminal.ioctl','defTerminal._del_char']);
  Result := Body(Args);
end;

function P33_ins_line(H: TImports; const Args: array of ICell): ICell;
  function Body(const A: array of ICell): ICell; { ins_line }
  var
    v1: ICell; { n }
  begin
    Result := nil;
    CheckCount(A,1);
    v1 := A[0].V.Clone;
    H.Call('Terminal.ioctl',[H.Lookup('defTerminal._ins_line'),v1]);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing import provider');
  H.Require(['Terminal.ioctl','defTerminal._ins_line']);
  Result := Body(Args);
end;

function P34_del_line(H: TImports; const Args: array of ICell): ICell;
  function Body(const A: array of ICell): ICell; { del_line }
  var
    v1: ICell; { n }
  begin
    Result := nil;
    CheckCount(A,1);
    v1 := A[0].V.Clone;
    H.Call('Terminal.ioctl',[H.Lookup('defTerminal._del_line'),v1]);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing import provider');
  H.Require(['Terminal.ioctl','defTerminal._del_line']);
  Result := Body(Args);
end;

function P35_get_state(H: TImports; const Args: array of ICell): ICell;
  function Body(const A: array of ICell): ICell; { get_state }
  var
    v1: ICell; { s }
  begin
    Result := nil;
    CheckCount(A,1);
    v1 := A[0];
    H.Call('Terminal.ioctl',[H.Lookup('defTerminal._info'),v1]);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing import provider');
  H.Require(['Terminal.ioctl','defTerminal._info']);
  Result := Body(Args);
end;

function P36_set_smooth(H: TImports; const Args: array of ICell): ICell;
  function Body(const A: array of ICell): ICell; { set_smooth }
  var
    v1: ICell; { on }
  begin
    Result := nil;
    CheckCount(A,1);
    v1 := A[0].V.Clone;
    H.Call('Terminal.ioctl',[H.Lookup('defTerminal._smooth_scroll'),v1]);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing import provider');
  H.Require(['Terminal.ioctl','defTerminal._smooth_scroll']);
  Result := Body(Args);
end;

function P37_set_awp(H: TImports; const Args: array of ICell): ICell;
  function Body(const A: array of ICell): ICell; { set_awp }
  var
    v1: ICell; { on }
  begin
    Result := nil;
    CheckCount(A,1);
    v1 := A[0].V.Clone;
    H.Call('Terminal.ioctl',[H.Lookup('defTerminal._autowrap'),v1]);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing import provider');
  H.Require(['Terminal.ioctl','defTerminal._autowrap']);
  Result := Body(Args);
end;

function P38_set_raw(H: TImports; const Args: array of ICell): ICell;
  function Body(const A: array of ICell): ICell; { set_raw }
  var
    v1: ICell; { on }
  begin
    Result := nil;
    CheckCount(A,1);
    v1 := A[0].V.Clone;
    H.Call('Terminal.ioctl',[H.Lookup('defTerminal._raw'),v1]);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing import provider');
  H.Require(['Terminal.ioctl','defTerminal._raw']);
  Result := Body(Args);
end;

function P39_set_scr(H: TImports; const Args: array of ICell): ICell;
  function Body(const A: array of ICell): ICell; { set_scr }
  var
    v1: ICell; { no }
  begin
    Result := nil;
    CheckCount(A,1);
    v1 := A[0].V.Clone;
    H.Call('Terminal.ioctl',[H.Lookup('defTerminal._screen'),v1]);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing import provider');
  H.Require(['Terminal.ioctl','defTerminal._screen']);
  Result := Body(Args);
end;

function P40_set_cursor(H: TImports; const Args: array of ICell): ICell;
  function Body(const A: array of ICell): ICell; { set_cursor }
  var
    v1: ICell; { on }
  begin
    Result := nil;
    CheckCount(A,1);
    v1 := A[0].V.Clone;
    H.Call('Terminal.ioctl',[H.Lookup('defTerminal._cursor'),v1]);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing import provider');
  H.Require(['Terminal.ioctl','defTerminal._cursor']);
  Result := Body(Args);
end;

function P41_set_reverse(H: TImports; const Args: array of ICell): ICell;
  function Body(const A: array of ICell): ICell; { set_reverse }
  var
    v1: ICell; { on }
  begin
    Result := nil;
    CheckCount(A,1);
    v1 := A[0].V.Clone;
    H.Call('Terminal.ioctl',[H.Lookup('defTerminal._reverse'),v1]);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing import provider');
  H.Require(['Terminal.ioctl','defTerminal._reverse']);
  Result := Body(Args);
end;

function P42_set_underline(H: TImports; const Args: array of ICell): ICell;
  function Body(const A: array of ICell): ICell; { set_underline }
  var
    v1: ICell; { on }
  begin
    Result := nil;
    CheckCount(A,1);
    v1 := A[0].V.Clone;
    H.Call('Terminal.ioctl',[H.Lookup('defTerminal._underline'),v1]);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing import provider');
  H.Require(['Terminal.ioctl','defTerminal._underline']);
  Result := Body(Args);
end;

function P43_set_color(H: TImports; const Args: array of ICell): ICell;
  function Body(const A: array of ICell): ICell; { set_color }
  var
    v1: ICell; { c }
  begin
    Result := nil;
    CheckCount(A,1);
    v1 := A[0].V.Clone;
    H.Call('Terminal.ioctl',[H.Lookup('defTerminal._color'),v1]);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing import provider');
  H.Require(['Terminal.ioctl','defTerminal._color']);
  Result := Body(Args);
end;

function P44_set_back(H: TImports; const Args: array of ICell): ICell;
  function Body(const A: array of ICell): ICell; { set_back }
  var
    v1: ICell; { c }
  begin
    Result := nil;
    CheckCount(A,1);
    v1 := A[0].V.Clone;
    H.Call('Terminal.ioctl',[H.Lookup('defTerminal._background'),v1]);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing import provider');
  H.Require(['Terminal.ioctl','defTerminal._background']);
  Result := Body(Args);
end;

function P45_set_blinking(H: TImports; const Args: array of ICell): ICell;
  function Body(const A: array of ICell): ICell; { set_blinking }
  var
    v1: ICell; { on }
  begin
    Result := nil;
    CheckCount(A,1);
    v1 := A[0].V.Clone;
    H.Call('Terminal.ioctl',[H.Lookup('defTerminal._blinking'),v1]);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing import provider');
  H.Require(['Terminal.ioctl','defTerminal._blinking']);
  Result := Body(Args);
end;

function P46_set_something(H: TImports; const Args: array of ICell): ICell;
  function Body(const A: array of ICell): ICell; { set_something }
  var
    v1: ICell; { on }
  begin
    Result := nil;
    CheckCount(A,1);
    v1 := A[0].V.Clone;
    H.Call('Terminal.ioctl',[H.Lookup('defTerminal._something'),v1]);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing import provider');
  H.Require(['Terminal.ioctl','defTerminal._something']);
  Result := Body(Args);
end;

function P47_set_cinter(H: TImports; const Args: array of ICell): ICell;
  function Body(const A: array of ICell): ICell; { set_cinter }
  var
    v1: ICell; { on }
  begin
    Result := nil;
    CheckCount(A,1);
    v1 := A[0].V.Clone;
    H.Call('Terminal.ioctl',[H.Lookup('defTerminal._cinter'),v1]);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing import provider');
  H.Require(['Terminal.ioctl','defTerminal._cinter']);
  Result := Body(Args);
end;

function P48_set_font(H: TImports; const Args: array of ICell): ICell;
  function Body(const A: array of ICell): ICell; { set_font }
  var
    v1: ICell; { no }
  begin
    Result := nil;
    CheckCount(A,1);
    v1 := A[0].V.Clone;
    H.Call('Terminal.ioctl',[H.Lookup('defTerminal._font'),v1]);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing import provider');
  H.Require(['Terminal.ioctl','defTerminal._font']);
  Result := Body(Args);
end;

function P49_load_font(H: TImports; const Args: array of ICell): ICell;
  function Body(const A: array of ICell): ICell; { load_font }
  var
    v1: ICell; { no }
    v2: ICell; { from }
    v3: ICell; { to }
    v4: ICell; { font }
  begin
    Result := nil;
    CheckCount(A,4);
    v1 := A[0].V.Clone;
    v2 := A[1].V.Clone;
    v3 := A[2].V.Clone;
    v4 := A[3];
    H.Call('Terminal.ioctl',[H.Lookup('defTerminal._load_font'),v1,v2,v3,v4,Builtin('SIZE',[v4])]);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing import provider');
  H.Require(['Terminal.ioctl','defTerminal._load_font']);
  Result := Body(Args);
end;

function P50_set_attr(H: TImports; const Args: array of ICell): ICell;
  function Body(const A: array of ICell): ICell; { set_attr }
  var
    v1: ICell; { no }
    v2: ICell; { val }
  begin
    Result := nil;
    CheckCount(A,2);
    v1 := A[0].V.Clone;
    v2 := A[1].V.Clone;
    H.Call('Terminal.ioctl',[H.Lookup('defTerminal._set_attr'),v1,v2]);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing import provider');
  H.Require(['Terminal.ioctl','defTerminal._set_attr']);
  Result := Body(Args);
end;

function P51_get_attr(H: TImports; const Args: array of ICell): ICell;
  function Body(const A: array of ICell): ICell; { get_attr }
  var
    v1: ICell; { no }
    v2: ICell; { val }
  begin
    Result := nil;
    CheckCount(A,1);
    v1 := A[0].V.Clone;
    v2 := Scalar('INTEGER');
    H.Call('Terminal.ioctl',[H.Lookup('defTerminal._get_attr'),v1,Builtin('ADR',[v2])]);
    if H.Lookup('Terminal.done').V.Truth then begin
      Exit(v2.V.Clone);
    end
    else begin
      Exit(Num(0).V.Clone);
    end;
  end;
begin
  if H=nil then raise EMxFault.Create('Missing import provider');
  H.Require(['Terminal.done','Terminal.ioctl','defTerminal._get_attr']);
  Result := Body(Args);
end;

function P52_reset(H: TImports; const Args: array of ICell): ICell;
  function Body(const A: array of ICell): ICell; { reset }
  var
    v1: ICell; { ignore }
  begin
    Result := nil;
    CheckCount(A,0);
    v1 := H.NewValue('defTerminal.STATE');
    H.Call('Terminal.ioctl',[H.Lookup('defTerminal._reset')]);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing import provider');
  H.Require(['Terminal.ioctl','defTerminal.STATE','defTerminal._reset']);
  Result := Body(Args);
end;

function P53_nop(H: TImports; const Args: array of ICell): ICell;
  function Body(const A: array of ICell): ICell; { nop }
  var
    v1: ICell; { r }
  begin
    Result := nil;
    CheckCount(A,0);
    v1 := H.NewValue('defRequest.REQUEST');
    v1.V.Field('op').V.Put(H.Lookup('defRequest.NOP'));
    H.Call('Terminal.doio',[H.Lookup('Terminal.file'),v1]);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing import provider');
  H.Require(['Terminal.doio','Terminal.file','defRequest.NOP','defRequest.REQUEST']);
  Result := Body(Args);
end;

function P54_init(H: TImports; const Args: array of ICell): ICell;
  function Body(const A: array of ICell): ICell; { init }
  begin
    Result := nil;
    CheckCount(A,0);
    H.Call('lowLevel.zero',[H.Lookup('Terminal.dummy')]);
    H.Lookup('Terminal.file').V.Put(H.Lookup('BIO.null'));
    H.Lookup('Terminal.restore?').V.Put(Bool(False));
    H.Lookup('Terminal.doio').V.Put(H.Lookup('Terminal.START'));
    H.Lookup('Terminal.error').V.Put(H.Lookup('Terminal.ok'));
    H.Lookup('Terminal.state').V.Put(Builtin('ADR',[H.Lookup('Terminal.dummy')]));
    H.Call('tskEnv.final',[H.Lookup('Terminal.finish')]);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing import provider');
  H.Require(['BIO.null','Terminal.START','Terminal.doio','Terminal.dummy','Terminal.error','Terminal.file','Terminal.finish','Terminal.ok','Terminal.restore?','Terminal.state','lowLevel.zero','tskEnv.final']);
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
    'Write': Result := P8_Write(H,A);
    'write': Result := P10_write(H,A);
    'ws': Result := P11_ws(H,A);
    'print': Result := P12_print(H,A);
    'Show': Result := P15_Show(H,A);
    'home': Result := P16_home(H,A);
    'bottom': Result := P17_bottom(H,A);
    'erase': Result := P18_erase(H,A);
    'erase_line': Result := P19_erase_line(H,A);
    'erase_chars': Result := P20_erase_chars(H,A);
    'repeat': Result := P21_repeat(H,A);
    'roll_down': Result := P22_roll_down(H,A);
    'roll_up': Result := P23_roll_up(H,A);
    'scroll_down': Result := P24_scroll_down(H,A);
    'scroll_up': Result := P25_scroll_up(H,A);
    'set_pos': Result := P26_set_pos(H,A);
    'up': Result := P27_up(H,A);
    'down': Result := P28_down(H,A);
    'left': Result := P29_left(H,A);
    'right': Result := P30_right(H,A);
    'ins_char': Result := P31_ins_char(H,A);
    'del_char': Result := P32_del_char(H,A);
    'ins_line': Result := P33_ins_line(H,A);
    'del_line': Result := P34_del_line(H,A);
    'get_state': Result := P35_get_state(H,A);
    'set_smooth': Result := P36_set_smooth(H,A);
    'set_awp': Result := P37_set_awp(H,A);
    'set_raw': Result := P38_set_raw(H,A);
    'set_scr': Result := P39_set_scr(H,A);
    'set_cursor': Result := P40_set_cursor(H,A);
    'set_reverse': Result := P41_set_reverse(H,A);
    'set_underline': Result := P42_set_underline(H,A);
    'set_color': Result := P43_set_color(H,A);
    'set_back': Result := P44_set_back(H,A);
    'set_blinking': Result := P45_set_blinking(H,A);
    'set_something': Result := P46_set_something(H,A);
    'set_cinter': Result := P47_set_cinter(H,A);
    'set_font': Result := P48_set_font(H,A);
    'load_font': Result := P49_load_font(H,A);
    'set_attr': Result := P50_set_attr(H,A);
    'get_attr': Result := P51_get_attr(H,A);
    'reset': Result := P52_reset(H,A);
    'nop': Result := P53_nop(H,A);
    'init': Result := P54_init(H,A);
  else raise EMxFault.Create('Unknown procedure '+Name);
  end;
end;
end.

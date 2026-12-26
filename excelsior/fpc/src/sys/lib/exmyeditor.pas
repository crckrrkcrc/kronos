unit ExmyEditor;
{$mode objfpc}
interface
uses ExKronos;
type TCallbacks = record
  f_f_name: procedure(var p0: array of TExChar);
  f_last: function(): TExInteger;
  f_jump: procedure(p0: TExInteger);
  f_crs_pos: procedure(var p0: TExInteger; var p1: TExInteger);
  f_get: procedure(var p0: array of TExChar; var p1: TExInteger);
  f_put: procedure(const p0: array of TExChar; p1: TExInteger);
  f_app: function(const p0: array of TExChar; p1: TExInteger): Boolean;
  f_del: procedure(p0: TExInteger);
  f_ins: procedure(p0: TExInteger);
  f_adr: function(): TExAddress;
  f_size: function(): TExInteger;
  f_refresh: procedure();
  f_goto: procedure(p0: TExInteger; p1: TExInteger);
  f_frame: procedure(var p0: TExInteger; var p1: TExInteger; var p2: TExInteger; var p3: TExInteger);
  f_message: procedure(p0: Boolean; const p1: array of TExChar; const p2: array of TExWord);
  f_mark: procedure(p0: TExInteger; p1: TExInteger; const p2: array of TExChar; const p3: array of TExWord);
  f_onread: function(const p0: array of TExChar): Boolean;
  f_onwrite: function(const p0: array of TExChar; p1: Boolean): Boolean;
  f_onbreak: function(): Boolean;
  f_start: procedure();
end;
procedure Init(out Hooks: TCallbacks);
implementation
uses SysUtils;
procedure local_start0();
begin
end;

function local_write0(const p_name: array of TExChar; p_exit: Boolean): Boolean;
begin
  Exit(True);
end;

function local_read0(const p_name: array of TExChar): Boolean;
begin
  Exit(True);
end;

function local_break0(): Boolean;
begin
  Exit(True);
end;

procedure local_empty();
begin
  if not False then raise ERangeError.Create('mx ASSERT 51h');
end;

procedure unset_crs_pos(var p0: TExInteger; var p1: TExInteger);
begin
  local_empty();
end;

function unset_last(): TExInteger;
begin
  Result := Default(TExInteger);
  local_empty();
end;

procedure unset_refresh();
begin
  local_empty();
end;

procedure unset_jump(p0: TExInteger);
begin
  local_empty();
end;

procedure unset_goto(p0: TExInteger; p1: TExInteger);
begin
  local_empty();
end;

procedure unset_get(var p0: array of TExChar; var p1: TExInteger);
begin
  local_empty();
end;

procedure unset_frame(var p0: TExInteger; var p1: TExInteger; var p2: TExInteger; var p3: TExInteger);
begin
  local_empty();
end;

procedure unset_put(const p0: array of TExChar; p1: TExInteger);
begin
  local_empty();
end;

procedure unset_message(p0: Boolean; const p1: array of TExChar; const p2: array of TExWord);
begin
  local_empty();
end;

function unset_app(const p0: array of TExChar; p1: TExInteger): Boolean;
begin
  Result := Default(Boolean);
  local_empty();
end;

procedure unset_mark(p0: TExInteger; p1: TExInteger; const p2: array of TExChar; const p3: array of TExWord);
begin
  local_empty();
end;

procedure unset_del(p0: TExInteger);
begin
  local_empty();
end;

function unset_adr(): TExAddress;
begin
  Result := Default(TExAddress);
  local_empty();
end;

procedure unset_ins(p0: TExInteger);
begin
  local_empty();
end;

procedure unset_f_name(var p0: array of TExChar);
begin
  local_empty();
end;

function unset_size(): TExInteger;
begin
  Result := Default(TExInteger);
  local_empty();
end;

procedure Init(out Hooks: TCallbacks);
begin
  Hooks.f_crs_pos := @unset_crs_pos;
  Hooks.f_last := @unset_last;
  Hooks.f_refresh := @unset_refresh;
  Hooks.f_jump := @unset_jump;
  Hooks.f_goto := @unset_goto;
  Hooks.f_get := @unset_get;
  Hooks.f_frame := @unset_frame;
  Hooks.f_put := @unset_put;
  Hooks.f_message := @unset_message;
  Hooks.f_app := @unset_app;
  Hooks.f_mark := @unset_mark;
  Hooks.f_del := @unset_del;
  Hooks.f_adr := @unset_adr;
  Hooks.f_ins := @unset_ins;
  Hooks.f_f_name := @unset_f_name;
  Hooks.f_size := @unset_size;
  Hooks.f_start := @local_start0;
  Hooks.f_onread := @local_read0;
  Hooks.f_onwrite := @local_write0;
  Hooks.f_onbreak := @local_break0;
end;
end.

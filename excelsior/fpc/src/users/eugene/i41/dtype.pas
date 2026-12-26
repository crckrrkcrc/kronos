unit dtype;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
implementation
uses ExArchive,ExKronos;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { dtype }
  var
    v1: ICell;
    v2: ICell;
    v3: ICell;
  begin
    Result:=nil;
    v1:=ArcRecord(['h','t','sec','secsize'],[Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER')]);
    v2:=ArcVector(Num(0),Num(79),Scalar('CHAR'));
    v3:=Scalar('INTEGER');
    v1.V.Field('t').V.Put(Num(0));
    v1.V.Field('h').V.Put(Num(0));
    v1.V.Field('sec').V.Put(Num(0));
    v1.V.Field('secsize').V.Put(Num(0));
    if H.Call('Args.NumFlag?',[TextValue(#116),v1.V.Field('t')]).V.Truth then begin
    end;
    if H.Call('Args.NumFlag?',[TextValue(#104),v1.V.Field('h')]).V.Truth then begin
    end;
    if H.Call('Args.NumFlag?',[TextValue(#115),v1.V.Field('sec')]).V.Truth then begin
    end;
    if H.Call('Args.NumFlag?',[TextValue(#122),v1.V.Field('secsize')]).V.Truth then begin
    end;
    H.Call('Args.TakeWord',[v2]);
    if ArcBinary('=',v2,TextValue('')).V.Truth then begin
      H.Call('Terminal.print',[TextValue(#32#32#100#116#121#112#101#32#60#100#101#118#32#110#97#109#101#62#32#116#61#60#116#114#97#99#107#115#62#32#104#61#60#104#101#97#100#115#62#32#115#61#60#115#101#99#110#111#62#32#122#61#60#115#101#99#115#105#122#101#62#92#110)]);
      Builtin('HALT',[]);
    end;
    if H.Call('FsDrv.DevDrv',[v2,v3]).V.Truth then begin
      H.Call('Terminal.print',[TextValue(#78#111#32#115#117#99#104#32#100#114#105#118#101#46#92#110)]);
      Builtin('HALT',[]);
    end;
    if H.Call('FsDrv.DoCFE',[v3,Num(6),Builtin('ADR',[v1])]).V.Truth then begin
      H.Call('Terminal.print',[TextValue(#78#111#32#115#117#99#104#32#67#70#69#46#92#110)]);
      Builtin('HALT',[]);
    end;
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['Args.NumFlag?']);
  H.Require(['Args.TakeWord']);
  H.Require(['FsDrv.DevDrv']);
  H.Require(['FsDrv.DoCFE']);
  H.Require(['Terminal.print']);
  Result:=Main([]);
end;
end.

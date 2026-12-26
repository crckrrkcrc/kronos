unit ExProgramfnt;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H: TImports): Integer;
implementation
uses ExKronos;
function Run(H: TImports): Integer;
  function Main(const A: array of ICell): ICell; { fnt }
  var
    v1: ICell; { nm }
    v2: ICell; { f }
    v3: ICell; { i }
    v4: ICell; { buf }
    tmp5: Integer;
    tmp6: Integer;
  begin
    Result := nil;
    v1 := H.NewValue('FsPublic.FileName');
    v2 := H.NewValue('FsPublic.File');
    v3 := Scalar('INTEGER');
    v4 := Vector(Num(10000).V.N+1-(Num(0).V.N),Scalar('INTEGER'),Num(0).V.N);
    v1.V.Put(TextValue(#103#116#46#102#110#116));
    H.Call('BIO.checkHALT',[H.Call('BIO.OpenOnDir',[H.Call('BIO.CD',[]),v2,v1]),TextValue('')]);
    H.Call('BIO.checkHALT',[H.Call('BIO.bRead',[v2,Num(0),Builtin('ADR',[v4]),H.Call('BIO.GetEof',[v2])]),TextValue('')]);
    H.Call('StdIO.print',[TextValue(#37#100#44#32#37#100#44#32#37#100#44#92#110),v4.V.Item(Num(0).V.N),v4.V.Item(Num(1).V.N),v4.V.Item(Num(2).V.N)]);
    v3.V.Put(Num(3));
    tmp5 := Binary('-',Binary('DIV',H.Call('BIO.GetEof',[v2]),Num(4)),Num(1)).V.N;
    tmp6 := Num(1).V.N;
    while InLoop(v3,tmp5,tmp6) do begin
      ExCheckpoint;
      H.Call('StdIO.print',[TextValue(#37#51#36#104#104#44),v4.V.Item(v3.V.N)]);
      if Binary('=',Binary('MOD',Binary('-',v3,Num(3)),Num(12)),Num(11)).V.Truth then begin
        H.Call('StdIO.print',[TextValue(#92#110)]);
      end;
      Advance(v3,tmp6);
    end;
    H.Call('StdIO.print',[TextValue(#92#110)]);
    H.Call('BIO.checkHALT',[H.Call('BIO.Close',[v2]),TextValue('')]);
  end;
begin
  Result := 0;
  try
    if H=nil then raise EMxFault.Create('Missing import provider');
    H.Require(['BIO.CD','BIO.Close','BIO.GetEof','BIO.OpenOnDir','BIO.bRead','BIO.checkHALT','FsPublic.File','FsPublic.FileName','StdIO.print']);
    Main([]);
  except
    on E: EMxHalt do Result := E.Status;
  end;
end;
end.

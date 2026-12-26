unit ExProgramstat;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H: TImports): Integer;
implementation
uses ExKronos;
function Run(H: TImports): Integer;
  function Main(const A: array of ICell): ICell; { stat }
  var
    v5: ICell; { Name }
    v6: ICell; { u }
    v7: ICell; { i }
    v8: ICell; { info }
    v9: ICell; { ino }
    v10: ICell; { blo }
    v11: ICell; { ic }
    v12: ICell; { bc }
    v13: ICell; { k }
    tmp14: Integer;
    tmp15: Integer;
    tmp16: Integer;
    tmp17: Integer;
    function proc1(const A: array of ICell): ICell; { err }
    var
      v2: ICell; { r }
      v3: ICell; { head }
      v4: ICell; { msg }
    begin
      Result := nil;
      CheckCount(A,2);
      v2 := A[0].V.Clone;
      v3 := A[1];
      v4 := Vector(Num(63).V.N+1-(Num(0).V.N),Scalar('CHAR'),Num(0).V.N);
      if Binary('=',v2,H.Lookup('FsPublic.ok')).V.Truth then begin
        Exit;
      end;
      H.Call('FsPublic.VisFSerr',[v2,v4]);
      H.Call('StdIO.print',[TextValue(#37#115#32#37#115#92#110),v3,v4]);
    end;
  begin
    Result := nil;
    v5 := Vector(Num(15).V.N+1-(Num(0).V.N),Scalar('CHAR'),Num(0).V.N);
    v6 := Scalar('INTEGER');
    v7 := Scalar('INTEGER');
    v8 := Scalar('ADDRESS');
    v9 := Scalar('ADDRESS');
    v10 := Scalar('ADDRESS');
    v11 := Scalar('INTEGER');
    v12 := Scalar('INTEGER');
    v13 := Scalar('INTEGER');
    H.Call('Args.ScanFlags',[]);
    H.Call('Args.TakeWord',[v5]);
    if Binary('=',v5.V.Item(Num(0).V.N),Character(0)).V.Truth then begin
      proc1([Bool(H.Call('BIO.Driver',[H.Call('BIO.CD',[]),v6]).V.Truth or H.Call('Media.DrvVol',[v6,v5]).V.Truth),TextValue(#99#100)]);
    end;
    proc1([H.Call('Media.VolDrv',[v5,v6]),v5]);
    proc1([H.Call('FsSets.TakeSets',[v6,v8,v10,v9]),v5]);
    v11.V.Put(Num(0));
    v7.V.Put(Num(0));
    tmp14 := Binary('-',H.Call('FsDrv.ISetSize',[v6]),Num(1)).V.N;
    tmp15 := Num(1).V.N;
    while InLoop(v7,tmp14,tmp15) do begin
      ExCheckpoint;
      if Binary('IN',Binary('MOD',v7,Num(32)),v9.V.Deref.V.Item(Binary('DIV',v7,Num(32)).V.N)).V.Truth then begin
        Builtin('INC',[v11]);
      end;
      Advance(v7,tmp15);
    end;
    v12.V.Put(Num(0));
    v13.V.Put(Binary('DIV',Binary('+',H.Call('FsDrv.ISetSize',[v6]),Num(63)),Num(64)));
    v7.V.Put(Num(0));
    tmp16 := Binary('-',Binary('-',H.Call('FsDrv.DeviceSize',[v6]),Num(1)),v13).V.N;
    tmp17 := Num(1).V.N;
    while InLoop(v7,tmp16,tmp17) do begin
      ExCheckpoint;
      if Binary('IN',Binary('MOD',v7,Num(32)),v10.V.Deref.V.Item(Binary('DIV',v7,Num(32)).V.N)).V.Truth then begin
        Builtin('INC',[v12]);
      end;
      Advance(v7,tmp17);
    end;
    proc1([H.Call('FsSets.FreezeSets',[Bool(False)]),v5]);
    H.Call('StdIO.print',[TextValue(#77#97#120#32#35#32#111#102#32#98#108#111#99#107#115#58#32#37#100#44#32#117#115#101#100#47#102#114#101#101#32#37#100#47#37#100#92#110),H.Call('FsDrv.DeviceSize',[v6]),Binary('-',H.Call('FsDrv.DeviceSize',[v6]),v12),v12]);
    H.Call('StdIO.print',[TextValue(#77#97#120#32#35#32#111#102#32#102#105#108#101#115#58#32#32#37#100#44#32#117#115#101#100#47#102#114#101#101#32#37#100#47#37#100#92#110),H.Call('FsDrv.ISetSize',[v6]),Binary('-',H.Call('FsDrv.ISetSize',[v6]),v11),v11]);
  end;
begin
  Result := 0;
  try
    if H=nil then raise EMxFault.Create('Missing import provider');
    H.Require(['Args.ScanFlags','Args.TakeWord','BIO.CD','BIO.Driver','FsDrv.DeviceSize','FsDrv.ISetSize','FsPublic.VisFSerr','FsPublic.ok','FsSets.FreezeSets','FsSets.TakeSets','Media.DrvVol','Media.VolDrv','StdIO.print']);
    Main([]);
  except
    on E: EMxHalt do Result := E.Status;
  end;
end;
end.

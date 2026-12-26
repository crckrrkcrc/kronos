unit intMemory;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
implementation
uses ExArchive,ExKronos;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { intMemory }
  var
    v1: ICell;
    v2: ICell;
    v3: ICell;
    v4: ICell;
    v5: ICell;
    v6: ICell;
    v7: ICell;
    v8: ICell;
    v9: ICell;
    v10: ICell;
    v11: ICell;
    v60: ICell;
    v61: ICell;
    tmp62: Integer;
    tmp63: Integer;
    tmp64: Integer;
    tmp65: Integer;
    function p12(const A: array of ICell): ICell; { Index }
    var
      v13: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v13:=A[0].V.Clone;
      Result:=H.Call('intMemory.CODE.Index.9438a61593',A);
    end;
    function p14(const A: array of ICell): ICell; { Fail }
    begin
      Result:=nil;
      CheckCount(A,0);
      Builtin('INC',[v10]);
      H.Call('intExcp.RaiseInMe',[H.Lookup('intExcp.NoPage')]);
    end;
    function p15(const A: array of ICell): ICell; { WrFail }
    begin
      Result:=nil;
      CheckCount(A,0);
      Builtin('INC',[v11]);
      H.Call('intExcp.RaiseInMe',[H.Lookup('intExcp.WriteProtect')]);
    end;
    function p16(const A: array of ICell): ICell; { CoreWR }
    var
      v17: ICell;
      v18: ICell;
      v19: ICell;
      v20: ICell;
      v21: ICell;
      tmp22: Integer;
      tmp23: Integer;
      tmp24: Integer;
      tmp25: Integer;
    begin
      Result:=nil;
      CheckCount(A,2);
      v17:=A[0].V.Clone;
      v18:=A[1].V.Clone;
      v19:=Scalar('ADDRESS');
      v20:=Scalar('INTEGER');
      v21:=Scalar('INTEGER');
      Builtin('INC',[v8]);
      v19.V.Put(Builtin('ADR',[v5.V.Item(p12([v17]).V.N)]));
      v20.V.Put(Num(0));
      tmp22 := Builtin('HIGH',[v19.V.Deref]).V.N;
      tmp23 := Num(1).V.N;
      while InLoop(v20,tmp22,tmp23) do begin
        ExCheckpoint;
        if ArcBinary('=',v19.V.Deref.V.Item(v20.V.N).V.Field('Vadr'),v17).V.Truth then begin
          if ArcUnary('NOT',v19.V.Deref.V.Item(v20.V.N).V.Field('Wren')).V.Truth then begin
            p15([]);
          end;
          StoreValue(v19.V.Deref.V.Item(v20.V.N).V.Field('Val'),v18);
          StoreValue(v4.V.Item(ArcBinary('+',ArcBinary('*',v19.V.Deref.V.Item(v20.V.N).V.Field('Padr'),Num(1024)),ArcBinary('MOD',v17,Num(1024))).V.N),v18);
          Exit;
        end;
        Advance(v20,tmp23);
      end;
      v20.V.Put(Num(0));
      tmp24 := Builtin('HIGH',[v19.V.Deref]).V.N;
      tmp25 := Num(1).V.N;
      while InLoop(v20,tmp24,tmp25) do begin
        ExCheckpoint;
        if ArcBinary('=',ArcBinary('*',ArcBinary('/',CastTo(Scalar('BITSET'),v19.V.Deref.V.Item(v20.V.N).V.Field('Vadr')),CastTo(Scalar('BITSET'),v17)),AddRange(Scalar('BITSET'),Num(10),Num(31))),Scalar('BITSET')).V.Truth then begin
          if ArcUnary('NOT',v19.V.Deref.V.Item(v20.V.N).V.Field('Wren')).V.Truth then begin
            p15([]);
          end;
          v21.V.Put(v19.V.Deref.V.Item(v20.V.N).V.Field('Padr'));
          v20.V.Put(v6);
          v6.V.Put(ArcBinary('MOD',ArcBinary('+',v6,Num(1)),v3));
          StoreValue(v19.V.Deref.V.Item(v20.V.N).V.Field('Vadr'),v17);
          StoreValue(v19.V.Deref.V.Item(v20.V.N).V.Field('Padr'),v21);
          StoreValue(v19.V.Deref.V.Item(v20.V.N).V.Field('Wren'),Bool(True));
          StoreValue(v19.V.Deref.V.Item(v20.V.N).V.Field('Val'),v18);
          StoreValue(v4.V.Item(ArcBinary('+',ArcBinary('*',v19.V.Deref.V.Item(v20.V.N).V.Field('Padr'),Num(1024)),ArcBinary('MOD',v17,Num(1024))).V.N),v18);
          Exit;
        end;
        Advance(v20,tmp25);
      end;
      p14([]);
    end;
    function p26(const A: array of ICell): ICell; { CoreRD }
    var
      v27: ICell;
      v28: ICell;
      v29: ICell;
      v30: ICell;
      v31: ICell;
      tmp32: Integer;
      tmp33: Integer;
      tmp34: Integer;
      tmp35: Integer;
    begin
      Result:=nil;
      CheckCount(A,1);
      v27:=A[0].V.Clone;
      v28:=Scalar('ADDRESS');
      v29:=Scalar('INTEGER');
      v30:=Scalar('INTEGER');
      v31:=Scalar('BOOLEAN');
      Builtin('INC',[v7]);
      v28.V.Put(Builtin('ADR',[v5.V.Item(p12([v27]).V.N)]));
      v29.V.Put(Num(0));
      tmp32 := Builtin('HIGH',[v28.V.Deref]).V.N;
      tmp33 := Num(1).V.N;
      while InLoop(v29,tmp32,tmp33) do begin
        ExCheckpoint;
        if ArcBinary('=',v28.V.Deref.V.Item(v29.V.N).V.Field('Vadr'),v27).V.Truth then begin
          Exit(v28.V.Deref.V.Item(v29.V.N).V.Field('Val').V.Clone);
        end;
        Advance(v29,tmp33);
      end;
      v29.V.Put(Num(0));
      tmp34 := Builtin('HIGH',[v28.V.Deref]).V.N;
      tmp35 := Num(1).V.N;
      while InLoop(v29,tmp34,tmp35) do begin
        ExCheckpoint;
        if ArcBinary('=',ArcBinary('*',ArcBinary('/',CastTo(Scalar('BITSET'),v28.V.Deref.V.Item(v29.V.N).V.Field('Vadr')),CastTo(Scalar('BITSET'),v27)),AddRange(Scalar('BITSET'),Num(10),Num(31))),Scalar('BITSET')).V.Truth then begin
          v30.V.Put(v28.V.Deref.V.Item(v29.V.N).V.Field('Padr'));
          v31.V.Put(v28.V.Deref.V.Item(v29.V.N).V.Field('Wren'));
          v29.V.Put(v6);
          v6.V.Put(ArcBinary('MOD',ArcBinary('+',v6,Num(1)),v3));
          StoreValue(v28.V.Deref.V.Item(v29.V.N).V.Field('Vadr'),v27);
          StoreValue(v28.V.Deref.V.Item(v29.V.N).V.Field('Padr'),v30);
          StoreValue(v28.V.Deref.V.Item(v29.V.N).V.Field('Wren'),v31);
          Builtin('INC',[v9]);
          StoreValue(v28.V.Deref.V.Item(v29.V.N).V.Field('Val'),v4.V.Item(ArcBinary('+',ArcBinary('*',v28.V.Deref.V.Item(v29.V.N).V.Field('Padr'),Num(1024)),ArcBinary('MOD',v27,Num(1024))).V.N));
          Exit(v28.V.Deref.V.Item(v29.V.N).V.Field('Val').V.Clone);
        end;
        Advance(v29,tmp35);
      end;
      p14([]);
    end;
    function p36(const A: array of ICell): ICell; { RDdirect }
    var
      v37: ICell;
      v38: ICell;
      v39: ICell;
      tmp40: Integer;
      tmp41: Integer;
    begin
      Result:=nil;
      CheckCount(A,1);
      v37:=A[0].V.Clone;
      v38:=Scalar('ADDRESS');
      v39:=Scalar('INTEGER');
      Builtin('INC',[v7]);
      v38.V.Put(Builtin('ADR',[v5.V.Item(p12([v37]).V.N)]));
      v39.V.Put(Num(0));
      tmp40 := Builtin('HIGH',[v38.V.Deref]).V.N;
      tmp41 := Num(1).V.N;
      while InLoop(v39,tmp40,tmp41) do begin
        ExCheckpoint;
        if ArcBinary('=',ArcBinary('*',ArcBinary('/',CastTo(Scalar('BITSET'),v38.V.Deref.V.Item(v39.V.N).V.Field('Vadr')),CastTo(Scalar('BITSET'),v37)),AddRange(Scalar('BITSET'),Num(10),Num(31))),Scalar('BITSET')).V.Truth then begin
          Builtin('INC',[v9]);
          StoreValue(v38.V.Deref.V.Item(v39.V.N).V.Field('Val'),v4.V.Item(ArcBinary('+',ArcBinary('*',v38.V.Deref.V.Item(v39.V.N).V.Field('Padr'),Num(1024)),ArcBinary('MOD',v37,Num(1024))).V.N));
          Exit(v38.V.Deref.V.Item(v39.V.N).V.Field('Val').V.Clone);
        end;
        Advance(v39,tmp41);
      end;
      p14([]);
    end;
    function p42(const A: array of ICell): ICell; { Check }
    var
      v43: ICell;
      v44: ICell;
      v45: ICell;
      tmp46: Integer;
      tmp47: Integer;
    begin
      Result:=nil;
      CheckCount(A,1);
      v43:=A[0].V.Clone;
      v44:=Scalar('ADDRESS');
      v45:=Scalar('INTEGER');
      v44.V.Put(Builtin('ADR',[v5.V.Item(p12([v43]).V.N)]));
      v45.V.Put(Num(0));
      tmp46 := Builtin('HIGH',[v44.V.Deref]).V.N;
      tmp47 := Num(1).V.N;
      while InLoop(v45,tmp46,tmp47) do begin
        ExCheckpoint;
        if ArcBinary('=',ArcBinary('*',ArcBinary('/',CastTo(Scalar('BITSET'),v44.V.Deref.V.Item(v45.V.N).V.Field('Vadr')),CastTo(Scalar('BITSET'),v43)),AddRange(Scalar('BITSET'),Num(10),Num(31))),Scalar('BITSET')).V.Truth then begin
          Exit(Bool(True).V.Clone);
        end;
        Advance(v45,tmp47);
      end;
      Exit(Bool(False).V.Clone);
    end;
    function p48(const A: array of ICell): ICell; { SetAdr }
    var
      v49: ICell;
      v50: ICell;
      v51: ICell;
      v52: ICell;
      v53: ICell;
      v54: ICell;
      tmp55: Integer;
      tmp56: Integer;
    begin
      Result:=nil;
      CheckCount(A,3);
      v49:=A[0].V.Clone;
      v50:=A[1].V.Clone;
      v51:=A[2].V.Clone;
      v52:=Scalar('ADDRESS');
      v53:=Scalar('INTEGER');
      v54:=Scalar('INTEGER');
      v52.V.Put(Builtin('ADR',[v5.V.Item(p12([v49]).V.N)]));
      v54.V.Put(Num(0));
      v53.V.Put(Num(0));
      tmp55 := Builtin('HIGH',[v52.V.Deref]).V.N;
      tmp56 := Num(1).V.N;
      while InLoop(v53,tmp55,tmp56) do begin
        ExCheckpoint;
        if ArcBinary('=',ArcBinary('*',ArcBinary('/',CastTo(Scalar('BITSET'),v52.V.Deref.V.Item(v53.V.N).V.Field('Vadr')),CastTo(Scalar('BITSET'),v49)),AddRange(Scalar('BITSET'),Num(10),Num(31))),Scalar('BITSET')).V.Truth then begin
          StoreValue(v52.V.Deref.V.Item(v53.V.N).V.Field('Wren'),v51);
          Builtin('INC',[v54]);
        end;
        Advance(v53,tmp56);
      end;
      if ArcBinary('=',v54,Num(0)).V.Truth then begin
        v53.V.Put(v6);
        v6.V.Put(ArcBinary('MOD',ArcBinary('+',v6,Num(1)),v3));
        StoreValue(v52.V.Deref.V.Item(v53.V.N).V.Field('Vadr'),v49);
        StoreValue(v52.V.Deref.V.Item(v53.V.N).V.Field('Padr'),v50);
        StoreValue(v52.V.Deref.V.Item(v53.V.N).V.Field('Wren'),v51);
      end;
    end;
    function p57(const A: array of ICell): ICell; { ShowStat }
    begin
      Result:=nil;
      CheckCount(A,0);
      H.Call('Terminal.print',[TextValue(#243#212#193#212#201#211#212#201#203#193#32#203#197#219#193#58#92#110)]);
      H.Call('Terminal.print',[TextValue(#32#32#215#211#197#199#207#32#207#208#197#210#193#195#201#202#32#218#193#208#201#211#201#32#32#58#32#37#53#100#92#110),v8]);
      H.Call('Terminal.print',[TextValue(#32#32#215#211#197#199#207#32#207#208#197#210#193#195#201#202#32#222#212#197#206#201#209#32#32#58#32#37#53#100#92#110),v7]);
      H.Call('Terminal.print',[TextValue(#32#32#222#212#197#206#201#202#32#201#218#32#239#250#245#32#32#32#32#32#32#32#32#32#32#58#32#37#53#100#92#110),v9]);
      H.Call('Terminal.print',[TextValue(#32#32#215#217#222#201#211#204#197#206#201#202#32#198#201#218#46#32#193#196#210#197#211#193#32#58#32#37#53#100#92#110),v10]);
      H.Call('Terminal.print',[TextValue(#32#32#206#193#210#213#219#197#206#201#202#32#218#193#221#201#212#217#32#218#193#208#201#211#201#58#32#37#53#100#92#110),v11]);
    end;
    function p58(const A: array of ICell): ICell; { GetCode }
    var
      v59: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v59:=A[0].V.Clone;
      Exit(Builtin('ADR',[v4.V.Item(v59.V.N)]).V.Clone);
    end;
  begin
    Result:=nil;
    v1:=Num(65535);
    v2:=Num(64);
    v3:=Num(16);
    v4:=ArcVector(Num(0),v1,Scalar('WORD'));
    v5:=ArcVector(Num(0),ArcBinary('-',v2,Num(1)),ArcVector(Num(0),ArcBinary('-',v3,Num(1)),ArcRecord(['Vadr','Padr','Val','Wren'],[Scalar('INTEGER'),Scalar('INTEGER'),Scalar('WORD'),Scalar('BOOLEAN')])));
    v6:=Scalar('INTEGER');
    v7:=Scalar('INTEGER');
    v8:=Scalar('INTEGER');
    v9:=Scalar('INTEGER');
    v10:=Scalar('INTEGER');
    v11:=Scalar('INTEGER');
    v60:=Scalar('INTEGER');
    v61:=Scalar('INTEGER');
    v60.V.Put(Num(0));
    tmp62 := Builtin('HIGH',[v5]).V.N;
    tmp63 := Num(1).V.N;
    while InLoop(v60,tmp62,tmp63) do begin
      ExCheckpoint;
      v61.V.Put(Num(0));
      tmp64 := Builtin('HIGH',[v5.V.Item(v60.V.N)]).V.N;
      tmp65 := Num(1).V.N;
      while InLoop(v61,tmp64,tmp65) do begin
        ExCheckpoint;
        v5.V.Item(v60.V.N).V.Item(v61.V.N).V.Field('Vadr').V.Put(CastTo(Scalar('INTEGER'),AddRange(AddRange(Scalar('BITSET'),Num(31),nil),Num(30),nil)));
        Advance(v61,tmp65);
      end;
      Advance(v60,tmp63);
    end;
    v6.V.Put(Num(0));
    v8.V.Put(Num(0));
    v7.V.Put(Num(0));
    v9.V.Put(Num(0));
    v10.V.Put(Num(0));
    v11.V.Put(Num(0));
    if Entry='Index' then Exit(p12(Args));
    if Entry='Fail' then Exit(p14(Args));
    if Entry='WrFail' then Exit(p15(Args));
    if Entry='CoreWR' then Exit(p16(Args));
    if Entry='CoreRD' then Exit(p26(Args));
    if Entry='RDdirect' then Exit(p36(Args));
    if Entry='Check' then Exit(p42(Args));
    if Entry='SetAdr' then Exit(p48(Args));
    if Entry='ShowStat' then Exit(p57(Args));
    if Entry='GetCode' then Exit(p58(Args));
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['Terminal.print']);
  H.Require(['intExcp.NoPage']);
  H.Require(['intExcp.RaiseInMe']);
  H.Require(['intExcp.WriteProtect']);
  H.Require(['intMemory.CODE.Index.9438a61593']);
  Result:=Main([]);
end;
end.

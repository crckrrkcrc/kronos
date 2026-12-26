unit ExProgramprg48;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H: TImports): Integer;
implementation
uses ExKronos;
function Run(H: TImports): Integer;
  function Main(const A: array of ICell): ICell; { prg48 }
  var
    v1: ICell; { rom }
    function proc2(const A: array of ICell): ICell; { readROM }
    var
      v3: ICell; { inp }
      v4: ICell; { Name }
    begin
      Result := nil;
      CheckCount(A,0);
      v3 := H.NewValue('FsPublic.File');
      v4 := H.NewValue('FsPublic.FileName');
      H.Call('Args.TakeWord',[v4]);
      H.Call('BIO.checkHALT',[H.Call('BIO.OpenOnDir',[H.Call('BIO.CD',[]),v3,v4]),v4]);
      H.Call('BIO.checkHALT',[H.Call('BIO.bRead',[v3,Num(0),Builtin('ADR',[v1]),Binary('*',Builtin('SIZE',[v1]),Num(4))]),v4]);
      H.Call('BIO.checkHALT',[H.Call('BIO.Close',[v3]),v4]);
    end;
    function proc5(const A: array of ICell): ICell; { writeROM }
    var
      v6: ICell; { out }
      v7: ICell; { Name }
    begin
      Result := nil;
      CheckCount(A,0);
      v6 := H.NewValue('FsPublic.File');
      v7 := H.NewValue('FsPublic.FileName');
      v7.V.Put(TextValue(''));
      H.Call('Edit.ReadString',[TextValue(#79#117#116#112#117#116#32#102#105#108#101#58#32),v7]);
      H.Call('Terminal.print',[TextValue(#92#110)]);
      H.Call('BIO.checkHALT',[H.Call('BIO.Create',[v6]),v7]);
      H.Call('BIO.checkHALT',[H.Call('BIO.bWrite',[v6,Num(0),Builtin('ADR',[v1]),Binary('*',Builtin('SIZE',[v1]),Num(4))]),v7]);
      H.Call('BIO.checkHALT',[H.Call('BIO.Link',[H.Call('BIO.CD',[]),v7,v6]),v7]);
      H.Call('BIO.SetEof',[v6,Binary('*',Builtin('SIZE',[v1]),Num(4))]);
      H.Call('BIO.checkHALT',[H.Call('BIO.Close',[v6]),v7]);
    end;
    function proc8(const A: array of ICell): ICell; { readABS }
    var
      v9: ICell; { buf }
      v10: ICell; { blk }
      v11: ICell; { cnt }
      v12: ICell; { eof }
      v13: ICell; { inp }
      v14: ICell; { Name }
      v15: ICell; { summ }
      v17: ICell; { len }
      v18: ICell; { adr }
      tmp19: Integer;
      tmp20: Integer;
      function proc16(const A: array of ICell): ICell; { get }
      begin
        Result := nil;
        CheckCount(A,0);
        if Binary('<=',v12,Num(0)).V.Truth then begin
          Exit(Character(0).V.Clone);
        end;
        if Binary('>=',v11,Num(4096)).V.Truth then begin
          Builtin('INC',[v10]);
          v11.V.Put(Num(0));
          H.Call('BIO.checkHALT',[H.Call('BIO.bRead',[v13,v10,Builtin('ADR',[v9]),Num(4096)]),v14]);
        end;
        Builtin('INC',[v15,Builtin('ORD',[v9.V.Item(v11.V.N)])]);
        Builtin('DEC',[v12]);
        Builtin('INC',[v11]);
        Exit(v9.V.Item(Binary('-',v11,Num(1)).V.N).V.Clone);
      end;
    begin
      Result := nil;
      CheckCount(A,0);
      v9 := Vector(Num(4095).V.N+1-(Num(0).V.N),Scalar('CHAR'),Num(0).V.N);
      v10 := Scalar('INTEGER');
      v11 := Scalar('INTEGER');
      v12 := Scalar('INTEGER');
      v13 := H.NewValue('FsPublic.File');
      v14 := H.NewValue('FsPublic.FileName');
      v15 := Scalar('INTEGER');
      v17 := Scalar('INTEGER');
      v18 := Scalar('INTEGER');
      v11.V.Put(Num(0));
      tmp19 := Builtin('HIGH',[v1]).V.N;
      tmp20 := Num(1).V.N;
      while InLoop(v11,tmp19,tmp20) do begin
        ExCheckpoint;
        v1.V.Item(v11.V.N).V.Item(Num(0).V.N).V.Put(Character(255));
        Advance(v11,tmp20);
      end;
      H.Call('Args.TakeWord',[v14]);
      H.Call('BIO.checkHALT',[H.Call('BIO.OpenOnDir',[H.Call('BIO.CD',[]),v13,v14]),v14]);
      v10.V.Put(Num(0));
      v11.V.Put(Num(0));
      v12.V.Put(H.Call('BIO.GetEof',[v13]));
      if Binary('>',v12,Num(0)).V.Truth then begin
        H.Call('BIO.checkHALT',[H.Call('BIO.bRead',[v13,v10,Builtin('ADR',[v9]),Num(4096)]),v14]);
      end;
      while Binary('>',v12,Num(0)).V.Truth do begin
        ExCheckpoint;
        v15.V.Put(Num(0));
        if Binary('=',proc16([]),Character(1)).V.Truth then begin
          if Binary('#',proc16([]),Character(0)).V.Truth then begin
            H.Call('Terminal.print',[TextValue(#73#108#108#101#103#97#108#32#114#101#99#111#114#100#32#102#111#114#109#97#116#46#92#110)]);
            Builtin('HALT',[]);
          end;
          v17.V.Put(Binary('+',Builtin('ORD',[proc16([])]),Binary('*',Builtin('ORD',[proc16([])]),Num(256))));
          v18.V.Put(Binary('+',Builtin('ORD',[proc16([])]),Binary('*',Builtin('ORD',[proc16([])]),Num(256))));
          while Binary('>',v17,Num(6)).V.Truth do begin
            ExCheckpoint;
            Builtin('DEC',[v17]);
            v1.V.Item(v18.V.N).V.Item(Num(0).V.N).V.Put(proc16([]));
            Builtin('INC',[v18]);
          end;
          if Binary('=',proc16([]),Character(0)).V.Truth then begin
          end;
          if Binary('#',Binary('MOD',v15,Num(256)),Num(0)).V.Truth then begin
            H.Call('Terminal.print',[TextValue(#67#104#101#99#107#32#115#117#109#109#32#101#114#114#111#114#46#92#110)]);
            Builtin('HALT',[]);
          end;
        end;
      end;
      H.Call('BIO.checkHALT',[H.Call('BIO.Close',[v13]),v14]);
    end;
    function proc21(const A: array of ICell): ICell; { writeABS }
    var
      v22: ICell; { buf }
      v23: ICell; { blk }
      v24: ICell; { cnt }
      v25: ICell; { out }
      v26: ICell; { Name }
      v27: ICell; { summ }
      v30: ICell; { i }
      v31: ICell; { j }
      tmp32: Integer;
      tmp33: Integer;
      tmp34: Integer;
      tmp35: Integer;
      function proc28(const A: array of ICell): ICell; { put }
      var
        v29: ICell; { c }
      begin
        Result := nil;
        CheckCount(A,1);
        v29 := A[0].V.Clone;
        if Binary('>=',v24,Num(4096)).V.Truth then begin
          H.Call('BIO.checkHALT',[H.Call('BIO.bWrite',[v25,v23,Builtin('ADR',[v22]),Num(4096)]),v26]);
          Builtin('INC',[v23]);
          v24.V.Put(Num(0));
        end;
        v22.V.Item(v24.V.N).V.Put(v29);
        Builtin('INC',[v24]);
        Builtin('INC',[v27,Builtin('ORD',[v29])]);
      end;
    begin
      Result := nil;
      CheckCount(A,0);
      v22 := Vector(Num(4095).V.N+1-(Num(0).V.N),Scalar('CHAR'),Num(0).V.N);
      v23 := Scalar('INTEGER');
      v24 := Scalar('INTEGER');
      v25 := H.NewValue('FsPublic.File');
      v26 := H.NewValue('FsPublic.FileName');
      v27 := Scalar('INTEGER');
      v30 := Scalar('INTEGER');
      v31 := Scalar('INTEGER');
      v26.V.Put(TextValue(''));
      H.Call('Edit.ReadString',[TextValue(#79#117#116#112#117#116#32#110#97#109#101#63#32),v26]);
      H.Call('Terminal.print',[TextValue(#92#110)]);
      H.Call('BIO.checkHALT',[H.Call('BIO.Create',[v25]),v26]);
      v23.V.Put(Num(0));
      v24.V.Put(Num(0));
      v27.V.Put(Num(0));
      v31.V.Put(Num(0));
      tmp32 := Binary('-',Binary('DIV',Num(2048),Num(32)),Num(1)).V.N;
      tmp33 := Num(1).V.N;
      while InLoop(v31,tmp32,tmp33) do begin
        ExCheckpoint;
        proc28([Character(1)]);
        proc28([Character(0)]);
        proc28([Character(38)]);
        proc28([Character(0)]);
        proc28([Builtin('CHAR',[Binary('*',v31,Num(32))])]);
        proc28([Builtin('CHAR',[Binary('DIV',v31,Num(8))])]);
        v30.V.Put(Num(0));
        tmp34 := Num(31).V.N;
        tmp35 := Num(1).V.N;
        while InLoop(v30,tmp34,tmp35) do begin
          ExCheckpoint;
          proc28([v1.V.Item(Binary('+',v30,Binary('*',v31,Num(32))).V.N).V.Item(Num(0).V.N)]);
          Advance(v30,tmp35);
        end;
        proc28([Builtin('CHAR',[Unary('-',v27)])]);
        v27.V.Put(Num(0));
        Advance(v31,tmp33);
      end;
      proc28([Character(1)]);
      proc28([Character(0)]);
      proc28([Character(6)]);
      proc28([Character(0)]);
      proc28([Character(0)]);
      proc28([Character(0)]);
      proc28([Builtin('CHAR',[Unary('-',v27)])]);
      v27.V.Put(Num(0));
      if Binary('>',v24,Num(0)).V.Truth then begin
        H.Call('BIO.checkHALT',[H.Call('BIO.bWrite',[v25,v23,Builtin('ADR',[v22]),v24]),v26]);
      end;
      H.Call('BIO.SetEof',[v25,Binary('+',Binary('*',v23,Num(4096)),v24)]);
      H.Call('BIO.checkHALT',[H.Call('BIO.Link',[H.Call('BIO.CD',[]),v26,v25]),v26]);
      H.Call('BIO.checkHALT',[H.Call('BIO.Close',[v25]),v26]);
    end;
    function proc36(const A: array of ICell): ICell; { check }
    var
      v37: ICell; { i }
      v38: ICell; { j }
      v39: ICell; { b }
      v40: ICell; { r }
      v41: ICell; { t }
      tmp42: Integer;
      tmp43: Integer;
      tmp44: Integer;
      tmp45: Integer;
      tmp46: Integer;
      tmp47: Integer;
      tmp48: Integer;
      tmp49: Integer;
      tmp50: Integer;
      tmp51: Integer;
    begin
      Result := nil;
      CheckCount(A,0);
      v37 := Scalar('INTEGER');
      v38 := Scalar('INTEGER');
      v39 := Scalar('INTEGER');
      v40 := Scalar('BITSET');
      v41 := Vector(Num(7).V.N+1-(Num(0).V.N),Scalar('INTEGER'),Num(0).V.N);
      v37.V.Put(Num(0));
      tmp42 := Num(2047).V.N;
      tmp43 := Num(1).V.N;
      while InLoop(v37,tmp42,tmp43) do begin
        ExCheckpoint;
        v39.V.Put(Num(0));
        tmp44 := Num(7).V.N;
        tmp45 := Num(1).V.N;
        while InLoop(v39,tmp44,tmp45) do begin
          ExCheckpoint;
          v41.V.Item(v39.V.N).V.Put(Num(0));
          Advance(v39,tmp45);
        end;
        v38.V.Put(Num(0));
        tmp46 := Num(7).V.N;
        tmp47 := Num(1).V.N;
        while InLoop(v38,tmp46,tmp47) do begin
          ExCheckpoint;
          v39.V.Put(Num(0));
          tmp48 := Num(7).V.N;
          tmp49 := Num(1).V.N;
          while InLoop(v39,tmp48,tmp49) do begin
            ExCheckpoint;
            if Binary('IN',v39,Builtin('BITSET',[v1.V.Item(v37.V.N).V.Item(v38.V.N)])).V.Truth then begin
              Builtin('INC',[v41.V.Item(v39.V.N)]);
            end;
            Advance(v39,tmp49);
          end;
          Advance(v38,tmp47);
        end;
        v40.V.Put(Scalar('BITSET'));
        v39.V.Put(Num(0));
        tmp50 := Num(7).V.N;
        tmp51 := Num(1).V.N;
        while InLoop(v39,tmp50,tmp51) do begin
          ExCheckpoint;
          if Binary('>=',v41.V.Item(v39.V.N),Num(7)).V.Truth then begin
            Builtin('INCL',[v40,v39]);
          end
          else
          if Binary('>=',v41.V.Item(v39.V.N),Num(2)).V.Truth then begin
            H.Call('Terminal.print',[TextValue(#66#97#100#32#37#36#51#104#58#32#37#100#92#110),v37,v41.V.Item(v39.V.N)]);
          end;
          Advance(v39,tmp51);
        end;
        v1.V.Item(v37.V.N).V.Item(Num(0).V.N).V.Put(Builtin('CHAR',[v40]));
        Advance(v37,tmp43);
      end;
    end;
  begin
    Result := nil;
    v1 := Vector(Num(2047).V.N+1-(Num(0).V.N),Vector(Num(7).V.N+1-(Num(0).V.N),Scalar('CHAR'),Num(0).V.N),Num(0).V.N);
    H.Call('Args.ScanFlags',[]);
    if H.Call('Args.Flag?',[TextValue(#119)]).V.Truth then begin
      proc2([]);
      proc36([]);
      proc21([]);
    end
    else
    if H.Call('Args.Flag?',[TextValue(#114)]).V.Truth then begin
      proc8([]);
      proc5([]);
    end;
  end;
begin
  Result := 0;
  try
    if H=nil then raise EMxFault.Create('Missing import provider');
    H.Require(['Args.Flag?','Args.ScanFlags','Args.TakeWord','BIO.CD','BIO.Close','BIO.Create','BIO.GetEof','BIO.Link','BIO.OpenOnDir','BIO.SetEof','BIO.bRead','BIO.bWrite','BIO.checkHALT','Edit.ReadString','FsPublic.File','FsPublic.FileName','Terminal.print']);
    Main([]);
  except
    on E: EMxHalt do Result := E.Status;
  end;
end;
end.

unit lowLevel;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
implementation
uses ExArchive,ExKronos;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { lowLevel }
    function p1(const A: array of ICell): ICell; { bblt_rep_code }
    begin
      Result:=nil;
      CheckCount(A,0);
      Result:=H.Call('lowLevel.CODE.bblt_rep_code.6af2e5480b',A);
    end;
    function p2(const A: array of ICell): ICell; { bblt_or_code }
    begin
      Result:=nil;
      CheckCount(A,0);
      Result:=H.Call('lowLevel.CODE.bblt_or_code.ce173e0a5b',A);
    end;
    function p3(const A: array of ICell): ICell; { bblt_xor_code }
    begin
      Result:=nil;
      CheckCount(A,0);
      Result:=H.Call('lowLevel.CODE.bblt_xor_code.6462c735f5',A);
    end;
    function p4(const A: array of ICell): ICell; { bblt_bic_code }
    begin
      Result:=nil;
      CheckCount(A,0);
      Result:=H.Call('lowLevel.CODE.bblt_bic_code.b7b8ba92d0',A);
    end;
    function p5(const A: array of ICell): ICell; { move_code }
    var
      v6: ICell;
      v7: ICell;
      v8: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v6:=A[0].V.Clone;
      v7:=A[1].V.Clone;
      v8:=A[2].V.Clone;
      Result:=H.Call('lowLevel.CODE.move_code.9040999cc1',A);
    end;
    function p9(const A: array of ICell): ICell; { fill_code }
    var
      v10: ICell;
      v11: ICell;
      v12: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v10:=A[0].V.Clone;
      v11:=A[1].V.Clone;
      v12:=A[2].V.Clone;
      Result:=H.Call('lowLevel.CODE.fill_code.69c75556c4',A);
    end;
    function p13(const A: array of ICell): ICell; { move }
    var
      v14: ICell;
      v15: ICell;
      v16: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v14:=A[0].V.Clone;
      v15:=A[1].V.Clone;
      v16:=A[2].V.Clone;
      if ArcBinary('<=',v16,Num(0)).V.Truth then begin
        Exit;
      end;
      p5([v14,v15,v16]);
    end;
    function p17(const A: array of ICell): ICell; { bblt_rep }
    var
      v18: ICell;
      v19: ICell;
      v20: ICell;
      v21: ICell;
      v22: ICell;
    begin
      Result:=nil;
      CheckCount(A,5);
      v18:=A[0].V.Clone;
      v19:=A[1].V.Clone;
      v20:=A[2].V.Clone;
      v21:=A[3].V.Clone;
      v22:=A[4].V.Clone;
      if ArcBinary('<=',v22,Num(0)).V.Truth then begin
        Exit;
      end;
      Builtin('ASSERT',[ArcBinary('<',v22,Num(32768))]);
      p1([]);
    end;
    function p23(const A: array of ICell): ICell; { bblt_or }
    var
      v24: ICell;
      v25: ICell;
      v26: ICell;
      v27: ICell;
      v28: ICell;
    begin
      Result:=nil;
      CheckCount(A,5);
      v24:=A[0].V.Clone;
      v25:=A[1].V.Clone;
      v26:=A[2].V.Clone;
      v27:=A[3].V.Clone;
      v28:=A[4].V.Clone;
      if ArcBinary('<=',v28,Num(0)).V.Truth then begin
        Exit;
      end;
      Builtin('ASSERT',[ArcBinary('<',v28,Num(32768))]);
      p2([]);
    end;
    function p29(const A: array of ICell): ICell; { bblt_xor }
    var
      v30: ICell;
      v31: ICell;
      v32: ICell;
      v33: ICell;
      v34: ICell;
    begin
      Result:=nil;
      CheckCount(A,5);
      v30:=A[0].V.Clone;
      v31:=A[1].V.Clone;
      v32:=A[2].V.Clone;
      v33:=A[3].V.Clone;
      v34:=A[4].V.Clone;
      if ArcBinary('<=',v34,Num(0)).V.Truth then begin
        Exit;
      end;
      Builtin('ASSERT',[ArcBinary('<',v34,Num(32768))]);
      p3([]);
    end;
    function p35(const A: array of ICell): ICell; { bblt_bic }
    var
      v36: ICell;
      v37: ICell;
      v38: ICell;
      v39: ICell;
      v40: ICell;
    begin
      Result:=nil;
      CheckCount(A,5);
      v36:=A[0].V.Clone;
      v37:=A[1].V.Clone;
      v38:=A[2].V.Clone;
      v39:=A[3].V.Clone;
      v40:=A[4].V.Clone;
      if ArcBinary('<=',v40,Num(0)).V.Truth then begin
        Exit;
      end;
      Builtin('ASSERT',[ArcBinary('<',v40,Num(32768))]);
      p4([]);
    end;
    function p41(const A: array of ICell): ICell; { _zero }
    var
      v42: ICell;
      v43: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v42:=A[0].V.Clone;
      v43:=A[1].V.Clone;
      if ArcBinary('>',v43,Num(0)).V.Truth then begin
        p9([v42,v43,Character(0)]);
      end;
    end;
    function p44(const A: array of ICell): ICell; { _fill }
    var
      v45: ICell;
      v46: ICell;
      v47: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v45:=A[0].V.Clone;
      v46:=A[1].V.Clone;
      v47:=A[2].V.Clone;
      if ArcBinary('>',v46,Num(0)).V.Truth then begin
        p9([v45,v46,CastTo(Scalar('CHAR'),v47)]);
      end;
    end;
    function p48(const A: array of ICell): ICell; { zero }
    var
      v49: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v49:=A[0];
      if ArcBinary('>=',Builtin('HIGH',[v49]),Num(0)).V.Truth then begin
        p9([Builtin('ADR',[v49]),Builtin('SIZE',[v49]),Num(0)]);
      end;
    end;
    function p50(const A: array of ICell): ICell; { fill }
    var
      v51: ICell;
      v52: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v51:=A[0];
      v52:=A[1].V.Clone;
      if ArcBinary('>=',Builtin('HIGH',[v51]),Num(0)).V.Truth then begin
        p9([Builtin('ADR',[v51]),Builtin('SIZE',[v51]),CastTo(Scalar('CHAR'),v52)]);
      end;
    end;
    function p53(const A: array of ICell): ICell; { cmove }
    var
      v54: ICell;
      v55: ICell;
      v56: ICell;
      v57: ICell;
      v58: ICell;
    begin
      Result:=nil;
      CheckCount(A,5);
      v54:=A[0].V.Clone;
      v55:=A[1].V.Clone;
      v56:=A[2].V.Clone;
      v57:=A[3].V.Clone;
      v58:=A[4].V.Clone;
      p13([ArcBinary('+',v54,v55),ArcBinary('+',v56,v57),v58]);
    end;
    function p59(const A: array of ICell): ICell; { quit }
    begin
      Result:=nil;
      CheckCount(A,0);
      Result:=H.Call('lowLevel.CODE.quit.601e1d6311',A);
    end;
    function p60(const A: array of ICell): ICell; { QUIT }
    begin
      Result:=nil;
      CheckCount(A,0);
      p59([]);
    end;
  begin
    Result:=nil;
    H.Lookup('lowLevel.cpu_type').V.Put(Num(2));
    H.Lookup('lowLevel.cpu_mode').V.Put(Num(1));
    if Entry='bblt_rep_code' then Exit(p1(Args));
    if Entry='bblt_or_code' then Exit(p2(Args));
    if Entry='bblt_xor_code' then Exit(p3(Args));
    if Entry='bblt_bic_code' then Exit(p4(Args));
    if Entry='move_code' then Exit(p5(Args));
    if Entry='fill_code' then Exit(p9(Args));
    if Entry='move' then Exit(p13(Args));
    if Entry='bblt_rep' then Exit(p17(Args));
    if Entry='bblt_or' then Exit(p23(Args));
    if Entry='bblt_xor' then Exit(p29(Args));
    if Entry='bblt_bic' then Exit(p35(Args));
    if Entry='_zero' then Exit(p41(Args));
    if Entry='_fill' then Exit(p44(Args));
    if Entry='zero' then Exit(p48(Args));
    if Entry='fill' then Exit(p50(Args));
    if Entry='cmove' then Exit(p53(Args));
    if Entry='quit' then Exit(p59(Args));
    if Entry='QUIT' then Exit(p60(Args));
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['lowLevel.CODE.bblt_bic_code.b7b8ba92d0']);
  H.Require(['lowLevel.CODE.bblt_or_code.ce173e0a5b']);
  H.Require(['lowLevel.CODE.bblt_rep_code.6af2e5480b']);
  H.Require(['lowLevel.CODE.bblt_xor_code.6462c735f5']);
  H.Require(['lowLevel.CODE.fill_code.69c75556c4']);
  H.Require(['lowLevel.CODE.move_code.9040999cc1']);
  H.Require(['lowLevel.CODE.quit.601e1d6311']);
  H.Require(['lowLevel.cpu_mode']);
  H.Require(['lowLevel.cpu_type']);
  Result:=Main([]);
end;
end.

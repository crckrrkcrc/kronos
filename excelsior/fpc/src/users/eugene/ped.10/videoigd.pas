unit videoigd;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
implementation
uses ExArchive,ExKronos;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { VIDEO }
    function p1(const A: array of ICell): ICell; { setclip }
    var
      v2: ICell;
      v3: ICell;
      v4: ICell;
      v5: ICell;
      v6: ICell;
    begin
      Result:=nil;
      CheckCount(A,4);
      v2:=A[0].V.Clone;
      v3:=A[1].V.Clone;
      v4:=A[2].V.Clone;
      v5:=A[3].V.Clone;
      v6:=Scalar('INTEGER');
      if ArcBinary('>',v2,v4).V.Truth then begin
        v6.V.Put(v2);
        v2.V.Put(v4);
        v4.V.Put(v6);
      end;
      if ArcBinary('>',v3,v5).V.Truth then begin
        v6.V.Put(v3);
        v3.V.Put(v5);
        v5.V.Put(v6);
      end;
      H.Lookup('VIDEO.clipW').V.Put(H.Call('Misc.Max',[Num(0),H.Call('Misc.Min',[ArcBinary('-',H.Lookup('VIDEO.Dots'),Num(1)),v2])]));
      H.Lookup('VIDEO.clipS').V.Put(H.Call('Misc.Max',[Num(0),H.Call('Misc.Min',[ArcBinary('-',H.Lookup('VIDEO.Lins'),Num(1)),v3])]));
      H.Lookup('VIDEO.clipE').V.Put(H.Call('Misc.Max',[Num(0),H.Call('Misc.Min',[ArcBinary('-',H.Lookup('VIDEO.Dots'),Num(1)),v4])]));
      H.Lookup('VIDEO.clipN').V.Put(H.Call('Misc.Max',[Num(0),H.Call('Misc.Min',[ArcBinary('-',H.Lookup('VIDEO.Lins'),Num(1)),v5])]));
    end;
    function p7(const A: array of ICell): ICell; { color }
    var
      v8: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v8:=A[0].V.Clone;
      if Bool(ArcBinary('>=',v8,Num(0)).V.Truth and ArcBinary('<',v8,H.Lookup('VIDEO.Colors')).V.Truth).V.Truth then begin
        H.Lookup('VIDEO.Color').V.Put(v8);
      end;
    end;
    function p9(const A: array of ICell): ICell; { mode }
    var
      v10: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v10:=A[0].V.Clone;
      H.Lookup('VIDEO.Mode').V.Put(v10);
    end;
    function p11(const A: array of ICell): ICell; { patt }
    var
      v12: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v12:=A[0].V.Clone;
    end;
    function p13(const A: array of ICell): ICell; { vect }
    var
      v14: ICell;
      v15: ICell;
      v16: ICell;
      v17: ICell;
    begin
      Result:=nil;
      CheckCount(A,4);
      v14:=A[0].V.Clone;
      v15:=A[1].V.Clone;
      v16:=A[2].V.Clone;
      v17:=A[3].V.Clone;
    end;
    function p18(const A: array of ICell): ICell; { dot }
    var
      v19: ICell;
      v20: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v19:=A[0].V.Clone;
      v20:=A[1].V.Clone;
    end;
    function p21(const A: array of ICell): ICell; { frame }
    var
      v22: ICell;
      v23: ICell;
      v24: ICell;
      v25: ICell;
    begin
      Result:=nil;
      CheckCount(A,4);
      v22:=A[0].V.Clone;
      v23:=A[1].V.Clone;
      v24:=A[2].V.Clone;
      v25:=A[3].V.Clone;
      if ArcBinary('>=',Builtin('ABS',[ArcBinary('-',v22,v24)]),Num(2)).V.Truth then begin
        p13([ArcBinary('-',v24,Num(1)),v25,ArcBinary('+',v22,Num(1)),v25]);
        if ArcBinary('#',v23,v25).V.Truth then begin
          p13([ArcBinary('+',v22,Num(1)),v23,ArcBinary('-',v24,Num(1)),v23]);
        end;
      end;
      p13([v24,v23,v24,v25]);
      if ArcBinary('#',v22,v24).V.Truth then begin
        p13([v22,v25,v22,v23]);
      end;
    end;
    function p26(const A: array of ICell): ICell; { rect }
    var
      v27: ICell;
      v28: ICell;
      v29: ICell;
      v30: ICell;
    begin
      Result:=nil;
      CheckCount(A,4);
      v27:=A[0].V.Clone;
      v28:=A[1].V.Clone;
      v29:=A[2].V.Clone;
      v30:=A[3].V.Clone;
    end;
    function p31(const A: array of ICell): ICell; { print }
    var
      v32: ICell;
      v33: ICell;
      v34: ICell;
      v35: ICell;
      v36: ICell;
    begin
      Result:=nil;
      CheckCount(A,4);
      v32:=A[0].V.Clone;
      v33:=A[1].V.Clone;
      v34:=A[2].V.Clone;
      v35:=A[3];
      v36:=ArcVector(Num(0),Num(83),Scalar('CHAR'));
      if Bool(ArcBinary('<',v32,Num(0)).V.Truth or ArcBinary('>',v32,Num(3)).V.Truth).V.Truth then begin
        Exit;
      end;
      H.Call('Image.image0',[v36,v34,v35]);
      if ArcBinary('>',H.Call('Strings.Len',[v36]),ArcBinary('-',ArcBinary('DIV',H.Lookup('VIDEO.Dots'),H.Lookup('VIDEO.charszX')),v33)).V.Truth then begin
        H.Call('Strings.Truncate',[v36,ArcBinary('-',ArcBinary('DIV',H.Lookup('VIDEO.Dots'),H.Lookup('VIDEO.charszX')),v33)]);
      end;
      H.Lookup('VIDEO.TV').V.Field('WriteString').V.Invoke([v32,v33,v36]).V.Invoke([]);
    end;
    function p37(const A: array of ICell): ICell; { circ }
    var
      v38: ICell;
      v39: ICell;
      v40: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v38:=A[0].V.Clone;
      v39:=A[1].V.Clone;
      v40:=A[2].V.Clone;
    end;
    function p41(const A: array of ICell): ICell; { fill }
    var
      v42: ICell;
      v43: ICell;
      v44: ICell;
      tmp45: Integer;
      tmp46: Integer;
    begin
      Result:=nil;
      CheckCount(A,1);
      v42:=A[0].V.Clone;
      v43:=Scalar('ADDRESS');
      v44:=Scalar('INTEGER');
      if Bool(ArcBinary('<',v42,Num(0)).V.Truth and ArcBinary('>=',v42,H.Lookup('VIDEO.Colors')).V.Truth).V.Truth then begin
        v42.V.Put(Num(0));
      end;
      v43.V.Put(H.Lookup('VIDEO.base'));
      v44.V.Put(Num(0));
      tmp45 := Num(359).V.N;
      tmp46 := Num(1).V.N;
      while InLoop(v44,tmp45,tmp46) do begin
        ExCheckpoint;
        if ArcBinary('IN',Num(0),CastTo(Scalar('BITSET'),v44)).V.Truth then begin
          StoreValue(v43.V.Deref,ArcUnary('-',Num(1)));
        end
        else begin
          StoreValue(v43.V.Deref,Num(0));
        end;
        H.Call('VIDEO.MOVE',[ArcBinary('+',v43,Num(1)),v43,Num(14)]);
        Builtin('INC',[v43,ArcBinary('*',Num(16),Num(512))]);
        if ArcBinary('IN',Num(1),CastTo(Scalar('BITSET'),v44)).V.Truth then begin
          StoreValue(v43.V.Deref,ArcUnary('-',Num(1)));
        end
        else begin
          StoreValue(v43.V.Deref,Num(0));
        end;
        H.Call('VIDEO.MOVE',[ArcBinary('+',v43,Num(1)),v43,Num(14)]);
        Builtin('INC',[v43,ArcBinary('*',Num(16),Num(512))]);
        if ArcBinary('IN',Num(2),CastTo(Scalar('BITSET'),v44)).V.Truth then begin
          StoreValue(v43.V.Deref,ArcUnary('-',Num(1)));
        end
        else begin
          StoreValue(v43.V.Deref,Num(0));
        end;
        H.Call('VIDEO.MOVE',[ArcBinary('+',v43,Num(1)),v43,Num(14)]);
        Builtin('INC',[v43,ArcBinary('*',Num(16),Num(512))]);
        if ArcBinary('IN',Num(3),CastTo(Scalar('BITSET'),v44)).V.Truth then begin
          StoreValue(v43.V.Deref,ArcUnary('-',Num(1)));
        end
        else begin
          StoreValue(v43.V.Deref,Num(0));
        end;
        H.Call('VIDEO.MOVE',[ArcBinary('+',v43,Num(1)),v43,Num(14)]);
        Builtin('DEC',[v43,ArcBinary('*',ArcBinary('-',ArcBinary('*',Num(3),Num(512)),Num(1)),Num(16))]);
        Advance(v44,tmp46);
      end;
    end;
    function p47(const A: array of ICell): ICell; { rollN }
    var
      v48: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v48:=A[0].V.Clone;
    end;
    function p49(const A: array of ICell): ICell; { rollE }
    var
      v50: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v50:=A[0].V.Clone;
    end;
    function p51(const A: array of ICell): ICell; { rollS }
    var
      v52: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v52:=A[0].V.Clone;
    end;
    function p53(const A: array of ICell): ICell; { rollW }
    var
      v54: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v54:=A[0].V.Clone;
    end;
    function p55(const A: array of ICell): ICell; { cursor }
    var
      v56: ICell;
      v57: ICell;
      v58: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v56:=A[0].V.Clone;
      v57:=A[1].V.Clone;
      v58:=A[2].V.Clone;
      if Bool(Bool(Bool(ArcBinary('<',v56,H.Lookup('VIDEO.clipW')).V.Truth or ArcBinary('>',v56,H.Lookup('VIDEO.clipE')).V.Truth).V.Truth or ArcBinary('<',v57,H.Lookup('VIDEO.clipS')).V.Truth).V.Truth or ArcBinary('>',v57,H.Lookup('VIDEO.clipN')).V.Truth).V.Truth then begin
        Exit;
      end;
      H.Lookup('VIDEO.TV').V.Field('pos').V.Invoke([v56,v57]).V.Invoke([]);
      H.Lookup('VIDEO.TV').V.Field('cursor').V.Invoke([ArcBinary('MOD',v58,H.Lookup('VIDEO.Cursors'))]).V.Invoke([]);
    end;
    function p59(const A: array of ICell): ICell; { start }
    begin
      Result:=nil;
      CheckCount(A,0);
      if H.Lookup('VIDEO.Activ').V.Truth then begin
        Exit;
      end;
      H.Lookup('VIDEO.Colors').V.Put(Num(16));
      H.Lookup('VIDEO.Lines').V.Put(Num(360));
      H.Lookup('VIDEO.Dots').V.Put(Num(480));
      H.Lookup('VIDEO.dotszY').V.Put(Num(1));
      H.Lookup('VIDEO.Color').V.Put(Num(4));
      H.Lookup('VIDEO.dotszX').V.Put(Num(1));
      H.Lookup('VIDEO.charszY').V.Put(Num(12));
      H.Lookup('VIDEO.charszX').V.Put(Num(10));
      H.Lookup('VIDEO.Mode').V.Put(H.Lookup('VIDEO.rep'));
      H.Lookup('VIDEO.rollX').V.Put(Num(10));
      H.Lookup('VIDEO.rollY').V.Put(Num(12));
      H.Lookup('VIDEO.Cursors').V.Put(Num(1));
      H.Lookup('VIDEO.Activ').V.Put(Bool(True));
      p1([Num(0),Num(0),ArcBinary('-',H.Lookup('VIDEO.Dots'),Num(1)),ArcBinary('-',ArcBinary('-',H.Lookup('VIDEO.Lines'),Num(1)),ArcBinary('*',Num(4),H.Lookup('VIDEO.charszY')))]);
    end;
    function p60(const A: array of ICell): ICell; { finish }
    begin
      Result:=nil;
      CheckCount(A,0);
      H.Lookup('VIDEO.Activ').V.Put(Bool(False));
    end;
  begin
    Result:=nil;
    H.Lookup('VIDEO.Activ').V.Put(Bool(False));
    if Entry='setclip' then Exit(p1(Args));
    if Entry='color' then Exit(p7(Args));
    if Entry='mode' then Exit(p9(Args));
    if Entry='patt' then Exit(p11(Args));
    if Entry='vect' then Exit(p13(Args));
    if Entry='dot' then Exit(p18(Args));
    if Entry='frame' then Exit(p21(Args));
    if Entry='rect' then Exit(p26(Args));
    if Entry='print' then Exit(p31(Args));
    if Entry='circ' then Exit(p37(Args));
    if Entry='fill' then Exit(p41(Args));
    if Entry='rollN' then Exit(p47(Args));
    if Entry='rollE' then Exit(p49(Args));
    if Entry='rollS' then Exit(p51(Args));
    if Entry='rollW' then Exit(p53(Args));
    if Entry='cursor' then Exit(p55(Args));
    if Entry='start' then Exit(p59(Args));
    if Entry='finish' then Exit(p60(Args));
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['Image.image0']);
  H.Require(['Misc.Max']);
  H.Require(['Misc.Min']);
  H.Require(['Strings.Len']);
  H.Require(['Strings.Truncate']);
  H.Require(['VIDEO.Activ']);
  H.Require(['VIDEO.Color']);
  H.Require(['VIDEO.Colors']);
  H.Require(['VIDEO.Cursors']);
  H.Require(['VIDEO.Dots']);
  H.Require(['VIDEO.Lines']);
  H.Require(['VIDEO.Lins']);
  H.Require(['VIDEO.MOVE']);
  H.Require(['VIDEO.Mode']);
  H.Require(['VIDEO.TV']);
  H.Require(['VIDEO.base']);
  H.Require(['VIDEO.charszX']);
  H.Require(['VIDEO.charszY']);
  H.Require(['VIDEO.clipE']);
  H.Require(['VIDEO.clipN']);
  H.Require(['VIDEO.clipS']);
  H.Require(['VIDEO.clipW']);
  H.Require(['VIDEO.dotszX']);
  H.Require(['VIDEO.dotszY']);
  H.Require(['VIDEO.rep']);
  H.Require(['VIDEO.rollX']);
  H.Require(['VIDEO.rollY']);
  Result:=Main([]);
end;
end.

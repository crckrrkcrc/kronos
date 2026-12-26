unit Poly;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
implementation
uses ExArchive,ExKronos;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { Poly }
  var
    v1: ICell;
    v2: ICell;
    function p3(const A: array of ICell): ICell; { check }
    var
      v4: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v4:=A[0].V.Clone;
      Builtin('ASSERT',[Bool(ArcBinary('#',v4,Scalar('ADDRESS')).V.Truth and ArcBinary('=',Builtin('ABS',[v4.V.Deref.V.Field('tag')]),v1).V.Truth)]);
    end;
    function p5(const A: array of ICell): ICell; { Memory }
    var
      v6: ICell;
      v7: ICell;
      function p8(const A: array of ICell): ICell; { newm }
      var
        v9: ICell;
      begin
        Result:=nil;
        CheckCount(A,1);
        v9:=A[0];
        if ArcBinary('=',v6,Scalar('ADDRESS')).V.Truth then begin
          H.Call('Heap.ALLOCATE',[v9,Builtin('SIZE',[v9.V.Deref])]);
          Builtin('ASSERT',[ArcBinary('#',v9,Scalar('ADDRESS'))]);
          Builtin('INC',[v7]);
        end
        else begin
          v9.V.Put(v6);
          v6.V.Put(v6.V.Deref.V.Field('next'));
        end;
        StoreValue(v9.V.Deref.V.Field('next'),Scalar('ADDRESS'));
      end;
      function p10(const A: array of ICell): ICell; { newp }
      var
        v11: ICell;
      begin
        Result:=nil;
        CheckCount(A,1);
        v11:=A[0];
        if ArcBinary('=',v6,Scalar('ADDRESS')).V.Truth then begin
          H.Call('Heap.ALLOCATE',[v11,Builtin('SIZE',[v11.V.Deref])]);
          Builtin('ASSERT',[ArcBinary('#',v11,Scalar('ADDRESS'))]);
          Builtin('INC',[v7]);
        end
        else begin
          v11.V.Put(v6);
          v6.V.Put(v6.V.Deref.V.Field('next'));
        end;
        StoreValue(v11.V.Deref.V.Field('next'),Scalar('ADDRESS'));
        StoreValue(v11.V.Deref.V.Field('tag'),v1);
      end;
      function p12(const A: array of ICell): ICell; { dropm }
      var
        v13: ICell;
        v14: ICell;
      begin
        Result:=nil;
        CheckCount(A,1);
        v13:=A[0];
        v14:=Scalar('ADDRESS');
        if ArcBinary('=',v13,Scalar('ADDRESS')).V.Truth then begin
          Exit;
        end;
        v14.V.Put(v13);
        while ArcBinary('#',v14.V.Deref.V.Field('next'),Scalar('ADDRESS')).V.Truth do begin
          ExCheckpoint;
          v14.V.Put(v14.V.Deref.V.Field('next'));
        end;
        StoreValue(v14.V.Deref.V.Field('next'),v6);
        v6.V.Put(v13);
        v13.V.Put(Scalar('ADDRESS'));
      end;
      function p15(const A: array of ICell): ICell; { dropp }
      var
        v16: ICell;
        v17: ICell;
      begin
        Result:=nil;
        CheckCount(A,1);
        v16:=A[0];
        v17:=Scalar('ADDRESS');
        if ArcBinary('<',v16.V.Deref.V.Field('tag'),Num(0)).V.Truth then begin
          Exit;
        end;
        v17.V.Put(v16);
        while ArcBinary('#',v17.V.Deref.V.Field('next'),Scalar('ADDRESS')).V.Truth do begin
          ExCheckpoint;
          v17.V.Put(v17.V.Deref.V.Field('next'));
        end;
        StoreValue(v17.V.Deref.V.Field('next'),v6);
        v6.V.Put(v16);
        v16.V.Put(Scalar('ADDRESS'));
      end;
    begin
      Result:=nil;
      CheckCount(A,0);
      v6:=Scalar('ADDRESS');
      v7:=Scalar('INTEGER');
      v6.V.Put(Scalar('ADDRESS'));
      v7.V.Put(Num(0));
    end;
    function p18(const A: array of ICell): ICell; { drop }
    var
      v19: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v19:=A[0];
      p3([v19]);
      H.Call('Poly.dropm',[v19]);
    end;
    function p20(const A: array of ICell): ICell; { tmp }
    var
      v21: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v21:=A[0].V.Clone;
      p3([v21]);
      StoreValue(v21.V.Deref.V.Field('tag'),v1);
    end;
    function p22(const A: array of ICell): ICell; { ! }
    var
      v23: ICell;
      v24: ICell;
      v25: ICell;
      v26: ICell;
      v27: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v23:=A[0];
      v24:=Scalar('ADDRESS');
      v25:=Scalar('INTEGER');
      v26:=Scalar('INTEGER');
      v27:=Scalar('ADDRESS');
      H.Call('Poly.newp',[v24]);
      v27.V.Put(v24);
      v25.V.Put(Builtin('HIGH',[v23]));
      v26.V.Put(Num(0));
      while ArcBinary('>=',v25,Num(0)).V.Truth do begin
        ExCheckpoint;
        if ArcBinary('#',v23.V.Item(v26.V.N),ArcReal(0.0)).V.Truth then begin
          H.Call('Poly.newm',[v27.V.Deref.V.Field('next')]);
          v27.V.Put(v27.V.Deref.V.Field('next'));
          StoreValue(v27.V.Deref.V.Field('deg'),v25);
          StoreValue(v27.V.Deref.V.Field('coef'),v23.V.Item(v26.V.N));
        end;
        Builtin('DEC',[v25]);
        Builtin('INC',[v26]);
      end;
      Exit(v24.V.Clone);
    end;
    function p28(const A: array of ICell): ICell; { mono }
    var
      v29: ICell;
      v30: ICell;
      v31: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v29:=A[0].V.Clone;
      v30:=A[1].V.Clone;
      v31:=Scalar('ADDRESS');
      H.Call('Poly.newp',[v31]);
      if Bool(ArcBinary('#',v30,ArcReal(0.0)).V.Truth and ArcBinary('>=',v29,Num(0)).V.Truth).V.Truth then begin
        H.Call('Poly.newm',[v31.V.Deref.V.Field('next')]);
        StoreValue(v31.V.Deref.V.Field('next').V.Deref.V.Field('deg'),v29);
        StoreValue(v31.V.Deref.V.Field('next').V.Deref.V.Field('coef'),v30);
      end;
      Exit(v31.V.Clone);
    end;
    function p32(const A: array of ICell): ICell; { asg }
    var
      v33: ICell;
      v34: ICell;
      v35: ICell;
      v36: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v33:=A[0];
      v34:=A[1].V.Clone;
      v35:=Scalar('ADDRESS');
      v36:=Scalar('ADDRESS');
      p3([v33]);
      p3([v34]);
      if ArcBinary('=',v34.V.Deref.V.Field('tag'),v1).V.Truth then begin
        H.Call('Poly.dropm',[v33]);
        v33.V.Put(v34);
        StoreValue(v33.V.Deref.V.Field('tag'),v2);
        Exit;
      end;
      StoreValue(v33.V.Deref.V.Field('tag'),v2);
      v35.V.Put(v33);
      v36.V.Put(v34.V.Deref.V.Field('next'));
      while ArcBinary('#',v36,Scalar('ADDRESS')).V.Truth do begin
        ExCheckpoint;
        if ArcBinary('=',v35.V.Deref.V.Field('next'),Scalar('ADDRESS')).V.Truth then begin
          H.Call('Poly.newm',[v35.V.Deref.V.Field('next')]);
        end;
        v35.V.Put(v35.V.Deref.V.Field('next'));
        StoreValue(v35.V.Deref.V.Field('deg'),v36.V.Deref.V.Field('deg'));
        StoreValue(v35.V.Deref.V.Field('coef'),v36.V.Deref.V.Field('coef'));
        v36.V.Put(v36.V.Deref.V.Field('next'));
      end;
      H.Call('Poly.dropm',[v35.V.Deref.V.Field('next')]);
      H.Call('Poly.dropp',[v34]);
    end;
    function p37(const A: array of ICell): ICell; { ini }
    var
      v38: ICell;
      v39: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v38:=A[0];
      v39:=A[1];
      H.Call('Poly.newp',[v38]);
      p32([v38,p22([SequenceOf([v39])])]);
    end;
    function p40(const A: array of ICell): ICell; { add }
    var
      v41: ICell;
      v42: ICell;
      v43: ICell;
      v44: ICell;
      v45: ICell;
      v46: ICell;
      v47: ICell;
      v48: ICell;
      v49: ICell;
      v50: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v41:=A[0].V.Clone;
      v42:=A[1].V.Clone;
      v43:=Scalar('ADDRESS');
      v44:=Scalar('ADDRESS');
      v45:=Scalar('ADDRESS');
      v46:=Scalar('ADDRESS');
      v47:=Scalar('INTEGER');
      v48:=Scalar('INTEGER');
      v49:=Scalar('INTEGER');
      v50:=Scalar('REAL');
      p3([v41]);
      p3([v42]);
      H.Call('Poly.newp',[v43]);
      v45.V.Put(v41.V.Deref.V.Field('next'));
      v46.V.Put(v42.V.Deref.V.Field('next'));
      v44.V.Put(v43);
      while Bool(ArcBinary('#',v45,Scalar('ADDRESS')).V.Truth or ArcBinary('#',v46,Scalar('ADDRESS')).V.Truth).V.Truth do begin
        ExCheckpoint;
        if ArcBinary('#',v45,Scalar('ADDRESS')).V.Truth then begin
          v48.V.Put(v45.V.Deref.V.Field('deg'));
        end
        else begin
          v48.V.Put(Builtin('MIN',[Scalar('INTEGER')]));
        end;
        if ArcBinary('#',v46,Scalar('ADDRESS')).V.Truth then begin
          v49.V.Put(v46.V.Deref.V.Field('deg'));
        end
        else begin
          v49.V.Put(Builtin('MIN',[Scalar('INTEGER')]));
        end;
        v50.V.Put(ArcReal(0.0));
        if ArcBinary('>=',v48,v49).V.Truth then begin
          v50.V.Put(v45.V.Deref.V.Field('coef'));
          v45.V.Put(v45.V.Deref.V.Field('next'));
          v47.V.Put(v48);
        end;
        if ArcBinary('>=',v49,v48).V.Truth then begin
          v50.V.Put(ArcBinary('+',v50,v46.V.Deref.V.Field('coef')));
          v46.V.Put(v46.V.Deref.V.Field('next'));
          v47.V.Put(v49);
        end;
        if ArcBinary('#',v50,ArcReal(0.0)).V.Truth then begin
          H.Call('Poly.newm',[v44.V.Deref.V.Field('next')]);
          v44.V.Put(v44.V.Deref.V.Field('next'));
          StoreValue(v44.V.Deref.V.Field('deg'),v47);
          StoreValue(v44.V.Deref.V.Field('coef'),v50);
        end;
      end;
      H.Call('Poly.dropp',[v41]);
      H.Call('Poly.dropp',[v42]);
      Exit(v43.V.Clone);
    end;
    function p51(const A: array of ICell): ICell; { sub }
    var
      v52: ICell;
      v53: ICell;
      v54: ICell;
      v55: ICell;
      v56: ICell;
      v57: ICell;
      v58: ICell;
      v59: ICell;
      v60: ICell;
      v61: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v52:=A[0].V.Clone;
      v53:=A[1].V.Clone;
      v54:=Scalar('ADDRESS');
      v55:=Scalar('ADDRESS');
      v56:=Scalar('ADDRESS');
      v57:=Scalar('ADDRESS');
      v58:=Scalar('INTEGER');
      v59:=Scalar('INTEGER');
      v60:=Scalar('INTEGER');
      v61:=Scalar('REAL');
      p3([v52]);
      p3([v53]);
      H.Call('Poly.newp',[v54]);
      v56.V.Put(v52.V.Deref.V.Field('next'));
      v57.V.Put(v53.V.Deref.V.Field('next'));
      v55.V.Put(v54);
      while Bool(ArcBinary('#',v56,Scalar('ADDRESS')).V.Truth or ArcBinary('#',v57,Scalar('ADDRESS')).V.Truth).V.Truth do begin
        ExCheckpoint;
        if ArcBinary('#',v56,Scalar('ADDRESS')).V.Truth then begin
          v59.V.Put(v56.V.Deref.V.Field('deg'));
        end
        else begin
          v59.V.Put(Builtin('MIN',[Scalar('INTEGER')]));
        end;
        if ArcBinary('#',v57,Scalar('ADDRESS')).V.Truth then begin
          v60.V.Put(v57.V.Deref.V.Field('deg'));
        end
        else begin
          v60.V.Put(Builtin('MIN',[Scalar('INTEGER')]));
        end;
        v61.V.Put(ArcReal(0.0));
        if ArcBinary('>=',v59,v60).V.Truth then begin
          v61.V.Put(v56.V.Deref.V.Field('coef'));
          v56.V.Put(v56.V.Deref.V.Field('next'));
          v58.V.Put(v59);
        end;
        if ArcBinary('>=',v60,v59).V.Truth then begin
          v61.V.Put(ArcBinary('-',v61,v57.V.Deref.V.Field('coef')));
          v57.V.Put(v57.V.Deref.V.Field('next'));
          v58.V.Put(v60);
        end;
        if ArcBinary('#',v61,ArcReal(0.0)).V.Truth then begin
          H.Call('Poly.newm',[v55.V.Deref.V.Field('next')]);
          v55.V.Put(v55.V.Deref.V.Field('next'));
          StoreValue(v55.V.Deref.V.Field('deg'),v58);
          StoreValue(v55.V.Deref.V.Field('coef'),v61);
        end;
      end;
      H.Call('Poly.dropp',[v52]);
      H.Call('Poly.dropp',[v53]);
      Exit(v54.V.Clone);
    end;
    function p62(const A: array of ICell): ICell; { mul1 }
    var
      v63: ICell;
      v64: ICell;
      v65: ICell;
      v66: ICell;
      v67: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v63:=A[0].V.Clone;
      v64:=A[1].V.Clone;
      v65:=Scalar('ADDRESS');
      v66:=Scalar('ADDRESS');
      v67:=Scalar('ADDRESS');
      H.Call('Poly.newp',[v65]);
      v66.V.Put(v65);
      v67.V.Put(v63.V.Deref.V.Field('next'));
      while ArcBinary('#',v67,Scalar('ADDRESS')).V.Truth do begin
        ExCheckpoint;
        H.Call('Poly.newm',[v66.V.Deref.V.Field('next')]);
        v66.V.Put(v66.V.Deref.V.Field('next'));
        StoreValue(v66.V.Deref.V.Field('deg'),ArcBinary('+',v67.V.Deref.V.Field('deg'),v64.V.Deref.V.Field('deg')));
        StoreValue(v66.V.Deref.V.Field('coef'),ArcBinary('*',v67.V.Deref.V.Field('coef'),v64.V.Deref.V.Field('coef')));
        v67.V.Put(v67.V.Deref.V.Field('next'));
      end;
      Exit(v65.V.Clone);
    end;
    function p68(const A: array of ICell): ICell; { mul }
    var
      v69: ICell;
      v70: ICell;
      v71: ICell;
      v72: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v69:=A[0].V.Clone;
      v70:=A[1].V.Clone;
      v71:=Scalar('ADDRESS');
      v72:=Scalar('ADDRESS');
      p3([v69]);
      p3([v70]);
      H.Call('Poly.newp',[v71]);
      StoreValue(v71.V.Deref.V.Field('tag'),v2);
      if Bool(ArcBinary('#',v69.V.Deref.V.Field('next'),Scalar('ADDRESS')).V.Truth and ArcBinary('#',v70.V.Deref.V.Field('next'),Scalar('ADDRESS')).V.Truth).V.Truth then begin
        v72.V.Put(v70.V.Deref.V.Field('next'));
        repeat
          ExCheckpoint;
          p32([v71,p40([v71,p62([v69,v72])])]);
          v72.V.Put(v72.V.Deref.V.Field('next'));
        until ArcBinary('=',v72,Scalar('ADDRESS')).V.Truth;
      end;
      StoreValue(v71.V.Deref.V.Field('tag'),v1);
      H.Call('Poly.dropp',[v69]);
      H.Call('Poly.dropp',[v70]);
      Exit(v71.V.Clone);
    end;
    function p73(const A: array of ICell): ICell; { eq }
    var
      v74: ICell;
      v75: ICell;
      v76: ICell;
      v77: ICell;
      v78: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v74:=A[0].V.Clone;
      v75:=A[1].V.Clone;
      v76:=Scalar('BOOLEAN');
      v77:=Scalar('ADDRESS');
      v78:=Scalar('ADDRESS');
      p3([v74]);
      p3([v75]);
      v77.V.Put(v74.V.Deref.V.Field('next'));
      v78.V.Put(v75.V.Deref.V.Field('next'));
      while True do begin
        ExCheckpoint;
        if Bool(ArcBinary('=',v77,Scalar('ADDRESS')).V.Truth or ArcBinary('=',v78,Scalar('ADDRESS')).V.Truth).V.Truth then begin
          v76.V.Put(ArcBinary('=',v77,v78));
          Break;
        end;
        if Bool(ArcBinary('#',v77.V.Deref.V.Field('deg'),v78.V.Deref.V.Field('deg')).V.Truth or ArcBinary('#',v77.V.Deref.V.Field('coef'),v78.V.Deref.V.Field('coef')).V.Truth).V.Truth then begin
          v76.V.Put(Bool(False));
          Break;
        end;
        v77.V.Put(v77.V.Deref.V.Field('next'));
        v78.V.Put(v78.V.Deref.V.Field('next'));
      end;
      H.Call('Poly.dropp',[v74]);
      H.Call('Poly.dropp',[v75]);
      Exit(v76.V.Clone);
    end;
    function p79(const A: array of ICell): ICell; { eval }
    var
      v80: ICell;
      v81: ICell;
      v82: ICell;
      v83: ICell;
      v84: ICell;
      v85: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v80:=A[0].V.Clone;
      v81:=A[1].V.Clone;
      v82:=Scalar('INTEGER');
      v83:=Scalar('INTEGER');
      v84:=Scalar('REAL');
      v85:=Scalar('ADDRESS');
      p3([v80]);
      v85.V.Put(v80.V.Deref.V.Field('next'));
      if ArcBinary('=',v85,Scalar('ADDRESS')).V.Truth then begin
        H.Call('Poly.dropp',[v80]);
        Exit(ArcReal(0.0).V.Clone);
      end;
      v82.V.Put(v85.V.Deref.V.Field('deg'));
      v84.V.Put(ArcReal(0.0));
      repeat
        ExCheckpoint;
        v84.V.Put(ArcBinary('+',v84,v85.V.Deref.V.Field('coef')));
        v85.V.Put(v85.V.Deref.V.Field('next'));
        if ArcBinary('=',v85,Scalar('ADDRESS')).V.Truth then begin
          v83.V.Put(Num(0));
        end
        else begin
          v83.V.Put(v85.V.Deref.V.Field('deg'));
        end;
        while ArcBinary('>',v82,v83).V.Truth do begin
          ExCheckpoint;
          v84.V.Put(ArcBinary('*',v84,v81));
          Builtin('DEC',[v82]);
        end;
      until ArcBinary('=',v85,Scalar('ADDRESS')).V.Truth;
      H.Call('Poly.dropp',[v80]);
      Exit(v84.V.Clone);
    end;
    function p86(const A: array of ICell): ICell; { deg? }
    var
      v87: ICell;
      v88: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v87:=A[0].V.Clone;
      v88:=Scalar('INTEGER');
      p3([v87]);
      if ArcBinary('=',v87.V.Deref.V.Field('next'),Scalar('ADDRESS')).V.Truth then begin
        v88.V.Put(ArcUnary('-',Num(1)));
      end
      else begin
        v88.V.Put(v87.V.Deref.V.Field('next').V.Deref.V.Field('deg'));
      end;
      H.Call('Poly.dropp',[v87]);
      Exit(v88.V.Clone);
    end;
    function p89(const A: array of ICell): ICell; { coef? }
    var
      v90: ICell;
      v91: ICell;
      v92: ICell;
      v93: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v90:=A[0].V.Clone;
      v91:=A[1].V.Clone;
      v92:=Scalar('ADDRESS');
      v93:=Scalar('REAL');
      p3([v90]);
      v92.V.Put(v90.V.Deref.V.Field('next'));
      while Bool(ArcBinary('#',v92,Scalar('ADDRESS')).V.Truth and ArcBinary('<',v91,v92.V.Deref.V.Field('deg')).V.Truth).V.Truth do begin
        ExCheckpoint;
        v92.V.Put(v92.V.Deref.V.Field('next'));
      end;
      if Bool(ArcBinary('=',v92,Scalar('ADDRESS')).V.Truth or ArcBinary('#',v91,v92.V.Deref.V.Field('deg')).V.Truth).V.Truth then begin
        v93.V.Put(ArcReal(0.0));
      end
      else begin
        v93.V.Put(v92.V.Deref.V.Field('coef'));
      end;
      H.Call('Poly.dropp',[v90]);
      Exit(v93.V.Clone);
    end;
    function p94(const A: array of ICell): ICell; { Print }
      function p95(const A: array of ICell): ICell; { append }
      var
        v96: ICell;
        v97: ICell;
        v98: ICell;
        v99: ICell;
        v102: ICell;
        function p100(const A: array of ICell): ICell; { body }
        var
          v101: ICell;
        begin
          Result:=nil;
          CheckCount(A,1);
          v101:=A[0].V.Clone;
          if Bool(ArcBinary('#',Builtin('ABS',[v101.V.Deref.V.Field('coef')]),ArcReal(1.0)).V.Truth or ArcBinary('=',v101.V.Deref.V.Field('deg'),Num(0)).V.Truth).V.Truth then begin
            H.Call('Image.image',[v96,TextValue(#37#103),Builtin('ABS',[v101.V.Deref.V.Field('coef')])]);
          end;
          if ArcBinary('#',v101.V.Deref.V.Field('deg'),Num(0)).V.Truth then begin
            H.Call('Strings.App',[v96,v97]);
          end;
          if ArcBinary('>',v101.V.Deref.V.Field('deg'),Num(1)).V.Truth then begin
            if ArcBinary('#',v98,TextValue(#32)).V.Truth then begin
              H.Call('Strings.App',[v96,v98]);
            end;
            H.Call('Image.image',[v96,TextValue(#37#100),v101.V.Deref.V.Field('deg')]);
          end;
        end;
      begin
        Result:=nil;
        CheckCount(A,4);
        v96:=A[0];
        v97:=A[1].V.Clone;
        v98:=A[2].V.Clone;
        v99:=A[3].V.Clone;
        v102:=Scalar('ADDRESS');
        p3([v99]);
        H.Call('Strings.Str2',[v96]);
        v102.V.Put(v99.V.Deref.V.Field('next'));
        if ArcBinary('=',v102,Scalar('ADDRESS')).V.Truth then begin
          H.Call('Strings.App',[v96,TextValue(#48)]);
        end
        else
        if ArcBinary('<',v102.V.Deref.V.Field('coef'),ArcReal(0.0)).V.Truth then begin
          H.Call('Strings.App',[v96,TextValue(#45)]);
        end;
        while ArcBinary('#',v102,Scalar('ADDRESS')).V.Truth do begin
          ExCheckpoint;
          p100([v102]);
          v102.V.Put(v102.V.Deref.V.Field('next'));
          if ArcBinary('#',v102,Scalar('ADDRESS')).V.Truth then begin
            if ArcBinary('>',v102.V.Deref.V.Field('coef'),ArcReal(0.0)).V.Truth then begin
              H.Call('Strings.App',[v96,TextValue(#43)]);
            end
            else begin
              H.Call('Strings.App',[v96,TextValue(#45)]);
            end;
          end;
        end;
        H.Call('Poly.dropp',[v99]);
      end;
      function p103(const A: array of ICell): ICell; { appoly }
      var
        v104: ICell;
        v105: ICell;
        v106: ICell;
        v107: ICell;
        v108: ICell;
        v109: ICell;
        v110: ICell;
        v111: ICell;
      begin
        Result:=nil;
        CheckCount(A,3);
        v104:=A[0];
        v105:=A[1].V.Clone;
        v106:=A[2];
        v107:=Scalar('INTEGER');
        v108:=Scalar('INTEGER');
        v109:=Scalar('CHAR');
        v110:=Scalar('CHAR');
        v111:=Scalar('CHAR');
        v107.V.Put(Num(0));
        v108.V.Put(Num(0));
        H.Call('Strings.Str2',[v104]);
        while Bool(ArcBinary('<=',v107,Builtin('HIGH',[v105])).V.Truth and ArcBinary('#',v105.V.Item(v107.V.N),Character(0)).V.Truth).V.Truth do begin
          ExCheckpoint;
          v111.V.Put(v105.V.Item(v107.V.N));
          if ArcBinary('=',v111,TextValue(#37)).V.Truth then begin
            Builtin('INC',[v107]);
            v111.V.Put(v105.V.Item(v107.V.N));
            if ArcBinary('=',v111,TextValue(#37)).V.Truth then begin
              H.Call('Strings.App',[v104,TextValue(#37)]);
              Builtin('INC',[v107]);
            end
            else begin
              if ArcBinary('=',v111,TextValue(#112)).V.Truth then begin
                v109.V.Put(TextValue(#120));
                v110.V.Put(TextValue(#94));
                Builtin('INC',[v107]);
              end
              else begin
                v110.V.Put(v111);
                v109.V.Put(v105.V.Item(ArcBinary('+',v107,Num(1)).V.N));
                Builtin('INC',[v107,Num(3)]);
              end;
              p95([v104,v109,v110,v106.V.Item(v108.V.N)]);
              Builtin('INC',[v108]);
            end;
          end
          else begin
            H.Call('Strings.App',[v104,v111]);
            Builtin('INC',[v107]);
          end;
        end;
      end;
    begin
      Result:=nil;
      CheckCount(A,0);
    end;
    function p112(const A: array of ICell): ICell; { finish }
    begin
      Result:=nil;
      CheckCount(A,0);
      H.Call('Terminal.print',[TextValue(#92#110#37#100#32#97#108#108#111#99#97#116#105#111#110#115#92#110),H.Lookup('Poly.alloc')]);
    end;
  begin
    Result:=nil;
    v1:=Num(123456789);
    v2:=ArcUnary('-',v1);
    p5([]);
    p94([]);
    H.Call('Resource.Final',[Callback(@p112)]);
    if Entry='check' then Exit(p3(Args));
    if Entry='Memory' then Exit(p5(Args));
    if Entry='drop' then Exit(p18(Args));
    if Entry='tmp' then Exit(p20(Args));
    if Entry='!' then Exit(p22(Args));
    if Entry='mono' then Exit(p28(Args));
    if Entry='asg' then Exit(p32(Args));
    if Entry='ini' then Exit(p37(Args));
    if Entry='add' then Exit(p40(Args));
    if Entry='sub' then Exit(p51(Args));
    if Entry='mul1' then Exit(p62(Args));
    if Entry='mul' then Exit(p68(Args));
    if Entry='eq' then Exit(p73(Args));
    if Entry='eval' then Exit(p79(Args));
    if Entry='deg?' then Exit(p86(Args));
    if Entry='coef?' then Exit(p89(Args));
    if Entry='Print' then Exit(p94(Args));
    if Entry='finish' then Exit(p112(Args));
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['Heap.ALLOCATE']);
  H.Require(['Image.image']);
  H.Require(['Poly.alloc']);
  H.Require(['Poly.dropm']);
  H.Require(['Poly.dropp']);
  H.Require(['Poly.monom']);
  H.Require(['Poly.newm']);
  H.Require(['Poly.newp']);
  H.Require(['Poly.variant.12']);
  H.Require(['Resource.Final']);
  H.Require(['Strings.App']);
  H.Require(['Strings.Str2']);
  H.Require(['Terminal.print']);
  Result:=Main([]);
end;
end.

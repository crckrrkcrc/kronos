unit Time;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
implementation
uses ExArchive,ExKronos;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { Time }
  var
    v1: ICell;
    v2: ICell;
    v3: ICell;
    v4: ICell;
    v5: ICell;
    v6: ICell;
    v7: ICell;
    v34: ICell;
    v35: ICell;
    v36: ICell;
    v37: ICell;
    v38: ICell;
    v39: ICell;
    v40: ICell;
    function p8(const A: array of ICell): ICell; { get_time }
      function p9(const A: array of ICell): ICell; { get_code }
      begin
        Result:=nil;
        CheckCount(A,0);
        Result:=H.Call('Time.CODE.get_code.23a21feb20',A);
      end;
    begin
      Result:=nil;
      CheckCount(A,0);
      p9([]);
    end;
    function p10(const A: array of ICell): ICell; { bcb_integer }
    var
      v11: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v11:=A[0].V.Clone;
      Result:=H.Call('Time.CODE.bcb_integer.21ce7f0ec3',A);
    end;
    function p12(const A: array of ICell): ICell; { set_time }
    var
      v13: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v13:=A[0].V.Clone;
    end;
    function p14(const A: array of ICell): ICell; { time }
    begin
      Result:=nil;
      CheckCount(A,0);
      p8([]);
      Exit(H.Call('Time.pack',[ArcBinary('-',p10([v7]),Num(86)),p10([v6]),p10([v5]),p10([v4]),p10([v3]),p10([v2])]).V.Clone);
    end;
    function p15(const A: array of ICell): ICell; { set_zone }
    var
      v16: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v16:=A[0].V.Clone;
    end;
    function p17(const A: array of ICell): ICell; { zone }
    begin
      Result:=nil;
      CheckCount(A,0);
      Exit(Num(0).V.Clone);
    end;
    function p18(const A: array of ICell): ICell; { os_timer }
    var
      v20: ICell;
      function p19(const A: array of ICell): ICell; { get_ticker }
      begin
        Result:=nil;
        CheckCount(A,0);
        Result:=H.Call('Time.CODE.get_ticker.8bda324f90',A);
      end;
    begin
      Result:=nil;
      CheckCount(A,0);
      v20:=Scalar('INTEGER');
      v20.V.Put(ArcBinary('MOD',p19([]),Num(1573040)));
      Exit(ArcBinary('DIV',ArcBinary('*',v20,Num(180000)),Num(65543)).V.Clone);
    end;
    function p21(const A: array of ICell): ICell; { eval }
    var
      v22: ICell;
      v23: ICell;
      v24: ICell;
      v25: ICell;
      tmp26: ICell;
      tmp27: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v22:=A[0].V.Clone;
      v23:=A[1].V.Clone;
      v24:=A[2].V.Clone;
      v25:=Scalar('INTEGER');
      if ArcBinary('<',v23,Num(0)).V.Truth then begin
        Exit(v23.V.Clone);
      end;
      if ArcBinary('=',v22,v24).V.Truth then begin
        Exit(v23.V.Clone);
      end;
      v25.V.Put(Num(1));
      tmp26 := v22.V.Clone;
      if Matches(tmp26,H.Lookup('Time.tick'),nil) then begin
      end else
      if Matches(tmp26,H.Lookup('Time.microsec'),nil) then begin
        v23.V.Put(ArcBinary('DIV',ArcBinary('-',ArcBinary('+',v23,ArcBinary('*',Num(1000),v1)),Num(1)),ArcBinary('*',Num(1000),v1)));
      end else
      if Matches(tmp26,H.Lookup('Time.milisec'),nil) then begin
        v23.V.Put(ArcBinary('DIV',ArcBinary('-',ArcBinary('+',v23,v1),Num(1)),v1));
      end else
      if Matches(tmp26,H.Lookup('Time.sec'),nil) then begin
        v23.V.Put(ArcBinary('*',v23,ArcBinary('DIV',Num(1000),v1)));
      end else
      if Matches(tmp26,H.Lookup('Time.minute'),nil) then begin
        v23.V.Put(ArcBinary('*',v23,ArcBinary('DIV',Num(1000),v1)));
        v25.V.Put(Num(60));
      end else
      if Matches(tmp26,H.Lookup('Time.hour'),nil) then begin
        v23.V.Put(ArcBinary('*',v23,ArcBinary('DIV',Num(1000),v1)));
        v25.V.Put(Num(3600));
      end else
      begin
        Builtin('ASSERT',[Bool(False),Num(79)]);
        Exit(ArcUnary('-',Num(1)).V.Clone);
      end;
      tmp27 := v24.V.Clone;
      if Matches(tmp27,H.Lookup('Time.tick'),nil) then begin
      end else
      if Matches(tmp27,H.Lookup('Time.microsec'),nil) then begin
        v23.V.Put(ArcBinary('*',ArcBinary('*',v23,v1),Num(1000)));
      end else
      if Matches(tmp27,H.Lookup('Time.milisec'),nil) then begin
        v23.V.Put(ArcBinary('*',v23,v1));
      end else
      if Matches(tmp27,H.Lookup('Time.sec'),nil) then begin
        v23.V.Put(ArcBinary('DIV',ArcBinary('-',ArcBinary('+',ArcBinary('*',v23,v1),Num(1000)),Num(1)),Num(1000)));
      end else
      if Matches(tmp27,H.Lookup('Time.minute'),nil) then begin
        v23.V.Put(ArcBinary('*',ArcBinary('DIV',ArcBinary('-',ArcBinary('+',ArcBinary('*',v23,v1),ArcBinary('*',Num(60),Num(1000))),Num(1)),Num(60)),Num(1000)));
      end else
      if Matches(tmp27,H.Lookup('Time.hour'),nil) then begin
        v23.V.Put(ArcBinary('*',ArcBinary('DIV',ArcBinary('-',ArcBinary('+',ArcBinary('*',v23,v1),ArcBinary('*',Num(3600),Num(1000))),Num(1)),Num(3600)),Num(1000)));
      end else
      begin
        Builtin('ASSERT',[Bool(False),Num(79)]);
        Exit(ArcUnary('-',Num(1)).V.Clone);
      end;
      Exit(ArcBinary('*',v23,v25).V.Clone);
    end;
    function p28(const A: array of ICell): ICell; { sys_time }
    var
      v29: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v29:=A[0].V.Clone;
      Exit(p21([H.Lookup('Time.tick'),p18([]),v29]).V.Clone);
    end;
    function p30(const A: array of ICell): ICell; { delay }
    var
      v31: ICell;
      v32: ICell;
      v33: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v31:=A[0].V.Clone;
      v32:=A[1].V.Clone;
      v33:=Scalar('INTEGER');
      if ArcBinary('#',v32,H.Lookup('Time.tick')).V.Truth then begin
        v31.V.Put(p21([v32,v31,H.Lookup('Time.tick')]));
      end;
      v33.V.Put(ArcBinary('+',p18([]),v31));
      repeat
        ExCheckpoint;
      until ArcBinary('>=',p18([]),v33).V.Truth;
    end;
    function p41(const A: array of ICell): ICell; { long? }
    var
      v42: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v42:=A[0].V.Clone;
      Builtin('ASSERT',[ArcBinary('IN',ArcBinary('-',v42,v34),AddRange(Scalar('BITSET'),Num(0),Num(31)))]);
      Exit(ArcBinary('IN',ArcBinary('-',v42,v34),v38).V.Clone);
    end;
    function p43(const A: array of ICell): ICell; { jf }
    var
      v44: ICell;
      v45: ICell;
      v46: ICell;
      v47: ICell;
      v48: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v44:=A[0].V.Clone;
      v45:=A[1].V.Clone;
      v46:=A[2].V.Clone;
      v47:=Scalar('INTEGER');
      v48:=Scalar('INTEGER');
      if ArcBinary('<',v44,v34).V.Truth then begin
        v47.V.Put(Num(0));
      end
      else begin
        v47.V.Put(v37.V.Item(ArcBinary('-',v44,v34).V.N));
      end;
      v48.V.Put(ArcBinary('*',Builtin('ORD',[ArcBinary('IN',ArcBinary('-',v44,v34),v38)]),Builtin('ORD',[ArcBinary('>',v45,Num(2))])));
      Exit(ArcBinary('+',ArcBinary('+',ArcBinary('+',ArcBinary('+',ArcBinary('+',ArcBinary('*',v44,Num(365)),v47),ArcBinary('*',ArcBinary('-',v45,Num(1)),Num(30))),v36.V.Item(ArcBinary('-',v45,Num(1)).V.N)),v48),v46).V.Clone);
    end;
    function p49(const A: array of ICell): ICell; { mf }
    var
      v50: ICell;
      v51: ICell;
      v52: ICell;
      v53: ICell;
    begin
      Result:=nil;
      CheckCount(A,4);
      v50:=A[0].V.Clone;
      v51:=A[1];
      v52:=A[2];
      v53:=A[3];
      Builtin('ASSERT',[ArcBinary('>=',v50,Num(0))]);
      v51.V.Put(ArcBinary('DIV',v50,Num(366)));
      if ArcBinary('>',v51,v35).V.Truth then begin
        v51.V.Put(v34);
        v52.V.Put(Num(1));
        v53.V.Put(Num(1));
        Exit;
      end;
      while Bool(ArcBinary('<=',v51,v35).V.Truth and ArcBinary('<=',p43([v51,Num(1),Num(1)]),v50).V.Truth).V.Truth do begin
        ExCheckpoint;
        Builtin('INC',[v51]);
      end;
      Builtin('DEC',[v51]);
      v52.V.Put(ArcBinary('+',ArcBinary('DIV',ArcBinary('-',v50,p43([v51,Num(1),Num(1)])),Num(28)),Num(1)));
      if ArcBinary('>',v52,Num(12)).V.Truth then begin
        v52.V.Put(Num(12));
      end;
      while Bool(ArcBinary('<=',v52,Num(12)).V.Truth and ArcBinary('<=',p43([v51,v52,Num(1)]),v50).V.Truth).V.Truth do begin
        ExCheckpoint;
        Builtin('INC',[v52]);
      end;
      if ArcBinary('>',v52,Num(1)).V.Truth then begin
        Builtin('DEC',[v52]);
      end;
      v53.V.Put(ArcBinary('+',ArcBinary('-',v50,p43([v51,v52,Num(1)])),Num(1)));
      Builtin('ASSERT',[ArcBinary('=',p43([v51,v52,v53]),v50)]);
    end;
    function p54(const A: array of ICell): ICell; { pack }
    var
      v55: ICell;
      v56: ICell;
      v57: ICell;
      v58: ICell;
      v59: ICell;
      v60: ICell;
    begin
      Result:=nil;
      CheckCount(A,6);
      v55:=A[0].V.Clone;
      v56:=A[1].V.Clone;
      v57:=A[2].V.Clone;
      v58:=A[3].V.Clone;
      v59:=A[4].V.Clone;
      v60:=A[5].V.Clone;
      if Bool(ArcBinary('<',v55,v34).V.Truth or ArcBinary('>',v55,v35).V.Truth).V.Truth then begin
        Exit(ArcUnary('-',Num(1)).V.Clone);
      end
      else
      if Bool(ArcBinary('IN',v56,AddRange(AddRange(AddRange(AddRange(AddRange(AddRange(AddRange(Scalar('BITSET'),Num(1),nil),Num(3),nil),Num(5),nil),Num(7),nil),Num(8),nil),Num(10),nil),Num(12),nil)).V.Truth and ArcBinary('>',v57,Num(31)).V.Truth).V.Truth then begin
        Exit(ArcUnary('-',Num(1)).V.Clone);
      end
      else
      if Bool(ArcBinary('IN',v56,AddRange(AddRange(AddRange(AddRange(Scalar('BITSET'),Num(4),nil),Num(6),nil),Num(9),nil),Num(11),nil)).V.Truth and ArcBinary('>',v57,Num(30)).V.Truth).V.Truth then begin
        Exit(ArcUnary('-',Num(1)).V.Clone);
      end
      else
      if Bool(ArcBinary('=',v56,Num(2)).V.Truth and ArcBinary('>',v57,ArcBinary('+',Num(28),Builtin('ORD',[p41([v55])]))).V.Truth).V.Truth then begin
        Exit(ArcUnary('-',Num(1)).V.Clone);
      end
      else
      if ArcUnary('NOT',ArcBinary('IN',v56,AddRange(Scalar('BITSET'),Num(1),Num(12)))).V.Truth then begin
        Exit(ArcUnary('-',Num(1)).V.Clone);
      end;
      if Bool(Bool(Bool(Bool(Bool(Bool(ArcBinary('<',v57,Num(0)).V.Truth or ArcBinary('<',v58,Num(0)).V.Truth).V.Truth or ArcBinary('>',v58,Num(23)).V.Truth).V.Truth or ArcBinary('<',v59,Num(0)).V.Truth).V.Truth or ArcBinary('>',v59,Num(59)).V.Truth).V.Truth or ArcBinary('<',v60,Num(0)).V.Truth).V.Truth or ArcBinary('>',v60,Num(59)).V.Truth).V.Truth then begin
        Exit(ArcUnary('-',Num(1)).V.Clone);
      end;
      Exit(ArcBinary('+',ArcBinary('*',ArcBinary('+',ArcBinary('*',ArcBinary('+',ArcBinary('*',ArcBinary('-',p43([v55,v56,v57]),v39),Num(24)),v58),Num(60)),v59),Num(60)),v60).V.Clone);
    end;
    function p61(const A: array of ICell): ICell; { unpack }
    var
      v62: ICell;
      v63: ICell;
      v64: ICell;
      v65: ICell;
      v66: ICell;
      v67: ICell;
      v68: ICell;
      v69: ICell;
      v70: ICell;
      v71: ICell;
      v72: ICell;
      v73: ICell;
      v74: ICell;
    begin
      Result:=nil;
      CheckCount(A,7);
      v62:=A[0].V.Clone;
      v63:=A[1];
      v64:=A[2];
      v65:=A[3];
      v66:=A[4];
      v67:=A[5];
      v68:=A[6];
      v69:=Scalar('INTEGER');
      v70:=Scalar('INTEGER');
      v71:=Scalar('INTEGER');
      v72:=Scalar('INTEGER');
      v73:=Scalar('INTEGER');
      v74:=Scalar('INTEGER');
      if ArcBinary('<',v62,Num(0)).V.Truth then begin
        v69.V.Put(Num(0));
        v70.V.Put(Num(1));
        v71.V.Put(Num(1));
        v72.V.Put(Num(0));
        v73.V.Put(Num(0));
        v74.V.Put(Num(0));
        Exit;
      end;
      v74.V.Put(ArcBinary('MOD',v62,Num(60)));
      v62.V.Put(ArcBinary('DIV',v62,Num(60)));
      v73.V.Put(ArcBinary('MOD',v62,Num(60)));
      v62.V.Put(ArcBinary('DIV',v62,Num(60)));
      v72.V.Put(ArcBinary('MOD',v62,Num(24)));
      v62.V.Put(ArcBinary('DIV',v62,Num(24)));
      p49([ArcBinary('+',v62,v39),v69,v70,v71]);
      if ArcBinary('>',v69,v35).V.Truth then begin
        v63.V.Put(Num(0));
        v64.V.Put(Num(1));
        v65.V.Put(Num(1));
        v66.V.Put(Num(0));
        v67.V.Put(Num(0));
        v68.V.Put(Num(0));
        Exit;
      end;
      v63.V.Put(v69);
      v64.V.Put(v70);
      v65.V.Put(v71);
      v66.V.Put(v72);
      v67.V.Put(v73);
      v68.V.Put(v74);
    end;
    function p75(const A: array of ICell): ICell; { day }
    var
      v76: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v76:=A[0].V.Clone;
      Exit(ArcBinary('+',ArcBinary('MOD',ArcBinary('+',ArcBinary('+',ArcBinary('DIV',v76,ArcBinary('*',ArcBinary('*',Num(60),Num(60)),Num(24))),v39),v40),Num(7)),Num(1)).V.Clone);
    end;
    function p77(const A: array of ICell): ICell; { scan_date }
    var
      v78: ICell;
      v79: ICell;
      v80: ICell;
      v81: ICell;
      v82: ICell;
      v83: ICell;
      v84: ICell;
      v85: ICell;
      v86: ICell;
      v87: ICell;
      v88: ICell;
      v89: ICell;
      v90: ICell;
      v91: ICell;
      function p92(const A: array of ICell): ICell; { get }
      var
        v93: ICell;
      begin
        Result:=nil;
        CheckCount(A,0);
        v93:=Scalar('INTEGER');
        v93.V.Put(Num(0));
        while Bool(ArcBinary('<=',v84,Builtin('HIGH',[v79])).V.Truth and ArcBinary('=',v79.V.Item(v84.V.N),TextValue(#32)).V.Truth).V.Truth do begin
          ExCheckpoint;
          Builtin('INC',[v84]);
        end;
        if Bool(ArcBinary('<',v79.V.Item(v84.V.N),TextValue(#48)).V.Truth or ArcBinary('>',v79.V.Item(v84.V.N),TextValue(#57)).V.Truth).V.Truth then begin
          v83.V.Put(Bool(True));
          Exit(Bool(False).V.Clone);
        end;
        while Bool(Bool(ArcBinary('<',v84,Builtin('HIGH',[v79])).V.Truth and ArcBinary('<=',TextValue(#48),v79.V.Item(v84.V.N)).V.Truth).V.Truth and ArcBinary('<=',v79.V.Item(v84.V.N),TextValue(#57)).V.Truth).V.Truth do begin
          ExCheckpoint;
          v93.V.Put(ArcBinary('-',ArcBinary('+',ArcBinary('*',v93,Num(10)),Builtin('ORD',[v79.V.Item(v84.V.N)])),Builtin('ORD',[TextValue(#48)])));
          Builtin('INC',[v84]);
          if ArcBinary('>',v93,Num(9999)).V.Truth then begin
            v83.V.Put(Bool(True));
            Exit(Bool(False).V.Clone);
          end;
        end;
        v82.V.Item(v85.V.N).V.Put(v93);
        if ArcBinary('>',v84,Builtin('HIGH',[v79])).V.Truth then begin
          v81.V.Item(v85.V.N).V.Put(Character(0));
        end
        else begin
          v81.V.Item(v85.V.N).V.Put(v79.V.Item(v84.V.N));
          Builtin('INC',[v84]);
        end;
        Exit(ArcBinary('#',v81.V.Item(v85.V.N),Character(0)).V.Clone);
      end;
    begin
      Result:=nil;
      CheckCount(A,3);
      v78:=A[0];
      v79:=A[1].V.Clone;
      v80:=A[2].V.Clone;
      v81:=ArcVector(Num(0),Num(7),Scalar('CHAR'));
      v82:=ArcVector(Num(0),Num(7),Scalar('INTEGER'));
      v83:=Scalar('BOOLEAN');
      v84:=Scalar('INTEGER');
      v85:=Scalar('INTEGER');
      v86:=Scalar('INTEGER');
      v87:=Scalar('INTEGER');
      v88:=Scalar('INTEGER');
      v89:=Scalar('INTEGER');
      v90:=Scalar('INTEGER');
      v91:=Scalar('INTEGER');
      if Bool(ArcBinary('<',Builtin('HIGH',[v79]),Num(0)).V.Truth or ArcBinary('=',v79,TextValue('')).V.Truth).V.Truth then begin
        v78.V.Put(ArcUnary('-',Num(1)));
        Exit;
      end;
      v84.V.Put(Num(0));
      v85.V.Put(Num(0));
      v83.V.Put(Bool(False));
      while Bool(ArcBinary('<',v85,Num(6)).V.Truth and p92([]).V.Truth).V.Truth do begin
        ExCheckpoint;
        Builtin('INC',[v85]);
      end;
      Builtin('INC',[v85]);
      if Bool(v83.V.Truth or ArcBinary('<',v85,Num(2)).V.Truth).V.Truth then begin
        v78.V.Put(ArcUnary('-',Num(1)));
        Exit;
      end;
      p61([p14([]),v89,v90,v91,v86,v87,v88]);
      v84.V.Put(Num(0));
      if Bool(Bool(ArcBinary('=',v81.V.Item(Num(0).V.N),TextValue(#35)).V.Truth and ArcBinary('=',v81.V.Item(Num(1).V.N),TextValue(#35)).V.Truth).V.Truth and ArcBinary('>=',v85,Num(3)).V.Truth).V.Truth then begin
        v89.V.Put(v82.V.Item(Num(0).V.N));
        v91.V.Put(v82.V.Item(Num(1).V.N));
        v90.V.Put(v82.V.Item(Num(2).V.N));
        v84.V.Put(Num(3));
      end
      else
      if Bool(Bool(ArcBinary('=',v81.V.Item(Num(0).V.N),TextValue(#47)).V.Truth and ArcBinary('=',v81.V.Item(Num(1).V.N),TextValue(#47)).V.Truth).V.Truth and ArcBinary('>=',v85,Num(3)).V.Truth).V.Truth then begin
        v91.V.Put(v82.V.Item(Num(0).V.N));
        v90.V.Put(v82.V.Item(Num(1).V.N));
        v89.V.Put(v82.V.Item(Num(2).V.N));
        v84.V.Put(Num(3));
      end;
      v86.V.Put(Num(0));
      v87.V.Put(Num(0));
      v88.V.Put(Num(0));
      if ArcBinary('>=',v84,v85).V.Truth then begin
        if v80.V.Truth then begin
          v86.V.Put(Num(23));
          v87.V.Put(Num(59));
          v88.V.Put(Num(59));
        end;
      end
      else begin
        if Bool(ArcBinary('<',v85,ArcBinary('+',v84,Num(2))).V.Truth or ArcBinary('#',v81.V.Item(v84.V.N),TextValue(#58)).V.Truth).V.Truth then begin
          v78.V.Put(ArcUnary('-',Num(1)));
          Exit;
        end;
        v86.V.Put(v82.V.Item(v84.V.N));
        v87.V.Put(v82.V.Item(ArcBinary('+',v84,Num(1)).V.N));
        if ArcBinary('>',v85,ArcBinary('+',v84,Num(2))).V.Truth then begin
          if ArcBinary('#',v81.V.Item(ArcBinary('+',v84,Num(1)).V.N),TextValue(#46)).V.Truth then begin
            v78.V.Put(ArcUnary('-',Num(1)));
            Exit;
          end;
          v88.V.Put(v82.V.Item(ArcBinary('+',v84,Num(2)).V.N));
        end
        else
        if v80.V.Truth then begin
          v88.V.Put(Num(59));
        end;
      end;
      if ArcBinary('<',v89,Num(1900)).V.Truth then begin
        v89.V.Put(ArcBinary('+',v89,Num(1900)));
      end;
      v78.V.Put(p54([v89,v90,v91,v86,v87,v88]));
    end;
  begin
    Result:=nil;
    v1:=Num(20);
    v2:=Scalar('INTEGER');
    v3:=Scalar('INTEGER');
    v4:=Scalar('INTEGER');
    v5:=Scalar('INTEGER');
    v6:=Scalar('INTEGER');
    v7:=Scalar('INTEGER');
    v34:=Num(1986);
    v35:=ArcBinary('+',v34,Num(31));
    v36:=ArcArray(ArcVector(Num(0),Num(-1),Scalar('INTEGER')),[Num(0),Num(1),ArcUnary('-',Num(1)),Num(0),Num(0),Num(1),Num(1),Num(2),Num(3),Num(3),Num(4),Num(4)]);
    v37:=ArcArray(ArcVector(Num(0),Num(-1),Scalar('INTEGER')),[Num(0),Num(0),Num(0),Num(1),Num(1),Num(1),Num(1),Num(2),Num(2),Num(2),Num(2),Num(3),Num(3),Num(3),Num(3),Num(4),Num(4),Num(4),Num(4),Num(5),Num(5),Num(5),Num(5),Num(6),Num(6),Num(6),Num(6),Num(7),Num(7),Num(7),Num(7),Num(8),Num(8),Num(8)]);
    v38:=CastTo(Scalar('BITSET'),Num(1145324612));
    v39:=ArcBinary('+',ArcBinary('*',v34,Num(365)),Num(1));
    v40:=Num(3);
    if Entry='get_time' then Exit(p8(Args));
    if Entry='bcb_integer' then Exit(p10(Args));
    if Entry='set_time' then Exit(p12(Args));
    if Entry='time' then Exit(p14(Args));
    if Entry='set_zone' then Exit(p15(Args));
    if Entry='zone' then Exit(p17(Args));
    if Entry='os_timer' then Exit(p18(Args));
    if Entry='eval' then Exit(p21(Args));
    if Entry='sys_time' then Exit(p28(Args));
    if Entry='delay' then Exit(p30(Args));
    if Entry='long?' then Exit(p41(Args));
    if Entry='jf' then Exit(p43(Args));
    if Entry='mf' then Exit(p49(Args));
    if Entry='pack' then Exit(p54(Args));
    if Entry='unpack' then Exit(p61(Args));
    if Entry='day' then Exit(p75(Args));
    if Entry='scan_date' then Exit(p77(Args));
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['Time.CODE.bcb_integer.21ce7f0ec3']);
  H.Require(['Time.CODE.get_code.23a21feb20']);
  H.Require(['Time.CODE.get_ticker.8bda324f90']);
  H.Require(['Time.UNIT']);
  H.Require(['Time.hour']);
  H.Require(['Time.microsec']);
  H.Require(['Time.milisec']);
  H.Require(['Time.minute']);
  H.Require(['Time.pack']);
  H.Require(['Time.sec']);
  H.Require(['Time.tick']);
  Result:=Main([]);
end;
end.

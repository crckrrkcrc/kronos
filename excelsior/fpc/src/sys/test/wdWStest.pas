unit wdWStest;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
implementation
uses ExArchive,ExKronos;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { wdWStest }
  var
    v6: ICell;
    v7: ICell;
    v19: ICell;
    v54: ICell;
    v55: ICell;
    v56: ICell;
    v57: ICell;
    v135: ICell;
    v136: ICell;
    v137: ICell;
    v138: ICell;
    v155: ICell;
    v156: ICell;
    v157: ICell;
    v158: ICell;
    function p1(const A: array of ICell): ICell; { getm }
    begin
      Result:=nil;
      CheckCount(A,0);
      Result:=H.Call('wdWStest.CODE.getm.a66b56f450',A);
    end;
    function p2(const A: array of ICell): ICell; { setm }
    var
      v3: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v3:=A[0].V.Clone;
      Result:=H.Call('wdWStest.CODE.setm.0b9ad13b44',A);
    end;
    function p4(const A: array of ICell): ICell; { dt }
    begin
      Result:=nil;
      CheckCount(A,0);
      Result:=H.Call('wdWStest.CODE.dt.bca2f71d8d',A);
    end;
    function p5(const A: array of ICell): ICell; { et }
    begin
      Result:=nil;
      CheckCount(A,0);
      Result:=H.Call('wdWStest.CODE.et.1d0a735633',A);
    end;
    function p8(const A: array of ICell): ICell; { Home }
    begin
      Result:=nil;
      CheckCount(A,0);
      p4([]);
      H.Call('SPOws.setpos',[Num(0),Num(0)]);
      p5([]);
    end;
    function p9(const A: array of ICell): ICell; { ws }
    var
      v10: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v10:=A[0].V.Clone;
      p4([]);
      H.Call('SPOws.setpos',[v6,Num(0)]);
      H.Call('SPOws.print',[TextValue(#37#115),v10]);
      Builtin('INC',[v6]);
      H.Call('SPOws.eraseline',[]);
      H.Call('SPOws.setpos',[ArcBinary('+',v6,Num(1)),Num(0)]);
      H.Call('SPOws.eraseline',[]);
      p8([]);
      if ArcBinary('>',v6,Num(34)).V.Truth then begin
        v6.V.Put(Num(9));
      end;
      p5([]);
    end;
    function p11(const A: array of ICell): ICell; { clearnext }
    var
      v12: ICell;
      v13: ICell;
      tmp14: Integer;
      tmp15: Integer;
    begin
      Result:=nil;
      CheckCount(A,1);
      v12:=A[0].V.Clone;
      v13:=Scalar('INTEGER');
      p4([]);
      v13.V.Put(v6);
      tmp14 := ArcBinary('-',ArcBinary('+',v6,v12),Num(1)).V.N;
      tmp15 := Num(1).V.N;
      while InLoop(v13,tmp14,tmp15) do begin
        ExCheckpoint;
        H.Call('SPOws.setpos',[v13,Num(0)]);
        H.Call('SPOws.eraseline',[]);
        Advance(v13,tmp15);
      end;
      p8([]);
      p5([]);
    end;
    function p16(const A: array of ICell): ICell; { info }
    var
      v17: ICell;
      v18: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v17:=A[0].V.Clone;
      v18:=A[1].V.Clone;
      p4([]);
      H.Call('SPOws.setpos',[v17,Num(0)]);
      H.Call('SPOws.print',[TextValue(#32#37#115),v18]);
      H.Call('SPOws.eraseline',[]);
      p8([]);
      p5([]);
    end;
    function p20(const A: array of ICell): ICell; { mark }
    var
      v21: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v21:=A[0].V.Clone;
      p4([]);
      H.Call('SPOws.setpos',[v21,Num(0)]);
      H.Call('SPOws.print',[TextValue(#42)]);
      p8([]);
      p5([]);
    end;
    function p22(const A: array of ICell): ICell; { unmark }
    var
      v23: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v23:=A[0].V.Clone;
      p4([]);
      H.Call('SPOws.setpos',[v23,Num(0)]);
      H.Call('SPOws.print',[TextValue(#32)]);
      p8([]);
      p5([]);
    end;
    function p24(const A: array of ICell): ICell; { header }
    var
      v25: ICell;
      tmp26: Integer;
      tmp27: Integer;
    begin
      Result:=nil;
      CheckCount(A,0);
      v25:=Scalar('INTEGER');
      v19.V.Item(Num(0).V.N).V.Put(TextValue(#84#69#83#84#32#35#48#58#32#82#101#97#100#32#65#102#116#101#114#32#87#114#105#116#101#32#32#32#32#32#32));
      v19.V.Item(Num(1).V.N).V.Put(TextValue(#84#69#83#84#32#35#49#58#32#87#114#105#116#101#32#65#108#108#32#97#110#100#32#82#101#97#100#32#32#32#32));
      v19.V.Item(Num(2).V.N).V.Put(TextValue(#84#69#83#84#32#35#50#58#32#67#114#111#119#108#32#87#114#105#116#101#32#97#110#100#32#82#101#97#100#32#32));
      v19.V.Item(Num(3).V.N).V.Put(TextValue(#84#69#83#84#32#35#51#58#32#70#97#115#116#32#65#100#100#114#101#115#115#101#115#32#85#112#32#32#32#32#32));
      v19.V.Item(Num(4).V.N).V.Put(TextValue(#84#69#83#84#32#35#52#58#32#70#97#115#116#32#65#100#100#114#101#115#115#101#115#32#68#111#119#110#32#32#32));
      v19.V.Item(Num(5).V.N).V.Put(TextValue(#84#69#83#84#32#35#53#58#32#79#118#101#114#108#97#112#32#32#32#84#101#115#116#32#32#32#32#32#32#32#32));
      v19.V.Item(Num(6).V.N).V.Put(TextValue(#84#69#83#84#32#35#54#58#32#65#100#100#114#101#115#115#101#115#32#84#101#115#116#32#32#32#32#32#32#32#32));
      v25.V.Put(Num(0));
      tmp26 := Num(6).V.N;
      tmp27 := Num(1).V.N;
      while InLoop(v25,tmp26,tmp27) do begin
        ExCheckpoint;
        p16([ArcBinary('+',v25,Num(2)),v19.V.Item(v25.V.N)]);
        Advance(v25,tmp27);
      end;
    end;
    function p28(const A: array of ICell): ICell; { bits }
    var
      v29: ICell;
      v30: ICell;
      v31: ICell;
      v32: ICell;
      v33: ICell;
      v34: ICell;
      tmp35: Integer;
      tmp36: Integer;
    begin
      Result:=nil;
      CheckCount(A,5);
      v29:=A[0];
      v30:=A[1];
      v31:=A[2].V.Clone;
      v32:=A[3].V.Clone;
      v33:=A[4].V.Clone;
      v34:=Scalar('INTEGER');
      v34.V.Put(Num(31));
      tmp35 := Num(0).V.N;
      tmp36 := ArcUnary('-',Num(1)).V.N;
      while InLoop(v34,tmp35,tmp36) do begin
        ExCheckpoint;
        if ArcBinary('IN',v34,CastTo(Scalar('BITSET'),v33)).V.Truth then begin
          v29.V.Item(v30.V.N).V.Put(v32);
        end
        else begin
          v29.V.Item(v30.V.N).V.Put(v31);
        end;
        Builtin('INC',[v30]);
        Advance(v34,tmp36);
      end;
      v29.V.Item(v30.V.N).V.Put(Character(0));
      if ArcBinary('=',v31,TextValue(#32)).V.Truth then begin
        Builtin('INC',[v7]);
      end;
    end;
    function p37(const A: array of ICell): ICell; { hex8 }
    var
      v38: ICell;
      v39: ICell;
      v40: ICell;
      v41: ICell;
      v42: ICell;
      tmp43: Integer;
      tmp44: Integer;
    begin
      Result:=nil;
      CheckCount(A,3);
      v38:=A[0];
      v39:=A[1];
      v40:=A[2].V.Clone;
      v41:=Scalar('INTEGER');
      v42:=Scalar('INTEGER');
      v41.V.Put(Num(0));
      tmp43 := Num(7).V.N;
      tmp44 := Num(1).V.N;
      while InLoop(v41,tmp43,tmp44) do begin
        ExCheckpoint;
        v40.V.Put(ArcBinary('<<',v40,Num(4)));
        v42.V.Put(CastTo(Scalar('INTEGER'),ArcBinary('*',CastTo(Scalar('BITSET'),v40),AddRange(Scalar('BITSET'),Num(0),Num(3)))));
        if ArcBinary('>=',v42,Num(10)).V.Truth then begin
          v38.V.Item(v39.V.N).V.Put(CastTo(Scalar('CHAR'),ArcBinary('+',ArcBinary('-',Builtin('ORD',[TextValue(#65)]),Num(10)),v42)));
        end
        else begin
          v38.V.Item(v39.V.N).V.Put(CastTo(Scalar('CHAR'),ArcBinary('+',Builtin('ORD',[TextValue(#48)]),v42)));
        end;
        Builtin('INC',[v39]);
        Advance(v41,tmp44);
      end;
      v38.V.Item(v39.V.N).V.Put(Character(0));
    end;
    function p45(const A: array of ICell): ICell; { rep }
    var
      v46: ICell;
      v47: ICell;
      v48: ICell;
      v49: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v46:=A[0];
      v47:=A[1];
      v48:=A[2].V.Clone;
      v49:=Scalar('INTEGER');
      v49.V.Put(Num(0));
      while Bool(ArcBinary('<=',v49,Builtin('HIGH',[v48])).V.Truth and ArcBinary('#',v48.V.Item(v49.V.N),Character(0)).V.Truth).V.Truth do begin
        ExCheckpoint;
        v46.V.Item(v47.V.N).V.Put(v48.V.Item(v49.V.N));
        Builtin('INC',[v47]);
        Builtin('INC',[v49]);
      end;
    end;
    function p50(const A: array of ICell): ICell; { app }
    var
      v51: ICell;
      v52: ICell;
      v53: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v51:=A[0];
      v52:=A[1];
      v53:=A[2].V.Clone;
      p45([v51,v52,v53]);
      v51.V.Item(v52.V.N).V.Put(Character(0));
    end;
    function p58(const A: array of ICell): ICell; { break }
    begin
      Result:=nil;
      CheckCount(A,0);
      p9([TextValue(#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#45#49#48#57#56#55#54#53#52#51#50#49#48#57#56#55#54#53#52#51#50#49#48#57#56#55#54#53#52#51#50#49#48#45#43)]);
      p11([Num(5)]);
    end;
    function p59(const A: array of ICell): ICell; { err0 }
    var
      v60: ICell;
      v61: ICell;
      v62: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v60:=A[0];
      v61:=A[1];
      v62:=A[2].V.Clone;
      v61.V.Put(Num(0));
      p37([v60,v61,v62]);
      p50([v60,v61,TextValue(#32#47#32#32)]);
    end;
    function p63(const A: array of ICell): ICell; { errR }
    var
      v64: ICell;
      v65: ICell;
      v66: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v64:=A[0];
      v65:=A[1];
      v66:=A[2].V.Clone;
      v65.V.Put(Num(0));
      p50([v64,v65,TextValue(#82#69#65#68#32#32#32#32#32#58#32#32)]);
      p37([v64,v65,v66]);
      p50([v64,v65,TextValue(#32#32)]);
      p28([v64,v65,TextValue(#48),TextValue(#49),v66]);
    end;
    function p67(const A: array of ICell): ICell; { errW }
    var
      v68: ICell;
      v69: ICell;
      v70: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v68:=A[0];
      v69:=A[1];
      v70:=A[2].V.Clone;
      v69.V.Put(Num(0));
      p50([v68,v69,TextValue(#87#82#73#84#69#32#32#32#32#58#32#32)]);
      p37([v68,v69,v70]);
      p50([v68,v69,TextValue(#32#32)]);
      p28([v68,v69,TextValue(#48),TextValue(#49),v70]);
    end;
    function p71(const A: array of ICell): ICell; { errCH }
    var
      v72: ICell;
      v73: ICell;
      v74: ICell;
      v75: ICell;
    begin
      Result:=nil;
      CheckCount(A,4);
      v72:=A[0];
      v73:=A[1];
      v74:=A[2].V.Clone;
      v75:=A[3].V.Clone;
      v73.V.Put(Num(0));
      p50([v72,v73,TextValue(#67#72#65#78#71#69#83#32#32#58#32#32#32#32#32#32#32#32#32#32#32#32)]);
      p28([v72,v73,TextValue(#32),TextValue(#42),ArcBinary('/',v74,v75)]);
    end;
    function p76(const A: array of ICell): ICell; { errorS }
    var
      v77: ICell;
      v78: ICell;
      v79: ICell;
      v80: ICell;
      v81: ICell;
      v82: ICell;
    begin
      Result:=nil;
      CheckCount(A,4);
      v77:=A[0].V.Clone;
      v78:=A[1].V.Clone;
      v79:=A[2].V.Clone;
      v80:=A[3].V.Clone;
      v81:=ArcVector(Num(0),Num(127),Scalar('CHAR'));
      v82:=Scalar('INTEGER');
      p59([v81,v82,v77]);
      p50([v81,v82,v80]);
      p9([v81]);
      v82.V.Put(Num(0));
      p63([v81,v82,v78]);
      p9([v81]);
      v82.V.Put(Num(0));
      p67([v81,v82,v79]);
      p9([v81]);
      v82.V.Put(Num(0));
      p71([v81,v82,v78,v79]);
      p9([v81]);
      v82.V.Put(Num(0));
      p58([]);
      Exit(Bool(False).V.Clone);
    end;
    function p83(const A: array of ICell): ICell; { ErrorRAW }
    var
      v84: ICell;
      v85: ICell;
      v86: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v84:=A[0].V.Clone;
      v85:=A[1].V.Clone;
      v86:=A[2].V.Clone;
      Exit(p76([v84,v85,v86,TextValue(#84#69#83#84#32#35#32#48)]).V.Clone);
    end;
    function p87(const A: array of ICell): ICell; { ErrorWAAR }
    var
      v88: ICell;
      v89: ICell;
      v90: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v88:=A[0].V.Clone;
      v89:=A[1].V.Clone;
      v90:=A[2].V.Clone;
      Exit(p76([v88,v89,v90,TextValue(#84#69#83#84#32#35#32#49)]).V.Clone);
    end;
    function p91(const A: array of ICell): ICell; { ErrorCWAR }
    var
      v92: ICell;
      v93: ICell;
      v94: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v92:=A[0].V.Clone;
      v93:=A[1].V.Clone;
      v94:=A[2].V.Clone;
      Exit(p76([v92,v93,v94,TextValue(#84#69#83#84#32#35#32#50)]).V.Clone);
    end;
    function p95(const A: array of ICell): ICell; { ErrorAdr }
    var
      v96: ICell;
      v97: ICell;
      v98: ICell;
      v99: ICell;
      v100: ICell;
      v101: ICell;
    begin
      Result:=nil;
      CheckCount(A,4);
      v96:=A[0].V.Clone;
      v97:=A[1].V.Clone;
      v98:=A[2].V.Clone;
      v99:=A[3].V.Clone;
      v100:=ArcVector(Num(0),Num(127),Scalar('CHAR'));
      v101:=Scalar('INTEGER');
      p59([v100,v101,v96]);
      p50([v100,v101,TextValue(#84#69#83#84#32#35#54#32#32#97#102#116#101#114#32#105#110#118#101#114#116#32#99#111#110#116#101#110#99#101#32#97#116#32)]);
      p37([v100,v101,v99]);
      p9([v100]);
      v101.V.Put(Num(0));
      p63([v100,v101,v97]);
      p9([v100]);
      v101.V.Put(Num(0));
      p67([v100,v101,v98]);
      p9([v100]);
      v101.V.Put(Num(0));
      p71([v100,v101,v97,v98]);
      p9([v100]);
      v101.V.Put(Num(0));
      p58([]);
      Exit(Bool(False).V.Clone);
    end;
    function p102(const A: array of ICell): ICell; { errorA }
    var
      v103: ICell;
      v104: ICell;
      v105: ICell;
      v106: ICell;
      v107: ICell;
      v108: ICell;
      v109: ICell;
    begin
      Result:=nil;
      CheckCount(A,4);
      v103:=A[0].V.Clone;
      v104:=A[1].V.Clone;
      v105:=A[2].V.Clone;
      v106:=A[3].V.Clone;
      v107:=ArcVector(Num(0),Num(127),Scalar('CHAR'));
      v108:=Scalar('INTEGER');
      v109:=Scalar('BITSET');
      p59([v107,v108,v103]);
      p50([v107,v108,v106]);
      p9([v107]);
      v108.V.Put(Num(0));
      v109.V.Put(ArcBinary('/',CastTo(Scalar('BITSET'),v103),CastTo(Scalar('BITSET'),v105)));
      p63([v107,v108,v104]);
      p50([v107,v108,TextValue(#32#32)]);
      p37([v107,v108,ArcBinary('/',CastTo(Scalar('BITSET'),v104),CastTo(Scalar('BITSET'),v109))]);
      p50([v107,v108,TextValue(#32#88#79#82#32)]);
      p37([v107,v108,v109]);
      p9([v107]);
      v108.V.Put(Num(0));
      p67([v107,v108,v105]);
      p50([v107,v108,TextValue(#32#32)]);
      p37([v107,v108,v103]);
      p50([v107,v108,TextValue(#32#88#79#82#32)]);
      p37([v107,v108,v109]);
      p9([v107]);
      v108.V.Put(Num(0));
      p71([v107,v108,v104,v105]);
      p9([v107]);
      v108.V.Put(Num(0));
      p58([]);
      Exit(Bool(False).V.Clone);
    end;
    function p110(const A: array of ICell): ICell; { ErrorAF }
    var
      v111: ICell;
      v112: ICell;
      v113: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v111:=A[0].V.Clone;
      v112:=A[1].V.Clone;
      v113:=A[2].V.Clone;
      Exit(p102([v111,v112,v113,TextValue(#84#69#83#84#32#35#51)]).V.Clone);
    end;
    function p114(const A: array of ICell): ICell; { ErrorAB }
    var
      v115: ICell;
      v116: ICell;
      v117: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v115:=A[0].V.Clone;
      v116:=A[1].V.Clone;
      v117:=A[2].V.Clone;
      Exit(p102([v115,v116,v117,TextValue(#84#69#83#84#32#35#52)]).V.Clone);
    end;
    function p118(const A: array of ICell): ICell; { ErrorO }
    var
      v119: ICell;
      v120: ICell;
      v121: ICell;
      v122: ICell;
      v123: ICell;
      v124: ICell;
      v125: ICell;
    begin
      Result:=nil;
      CheckCount(A,5);
      v119:=A[0].V.Clone;
      v120:=A[1].V.Clone;
      v121:=A[2].V.Clone;
      v122:=A[3].V.Clone;
      v123:=A[4].V.Clone;
      v124:=ArcVector(Num(0),Num(127),Scalar('CHAR'));
      v125:=Scalar('INTEGER');
      p59([v124,v125,v119]);
      p50([v124,v125,TextValue(#84#69#83#84#32#35#53#32#32#97#102#116#101#114#32#105#110#118#101#114#116#32#99#111#110#116#101#110#99#101#32#97#116#32)]);
      p37([v124,v125,v122]);
      p50([v124,v125,TextValue(#46#46)]);
      p37([v124,v125,v123]);
      p9([v124]);
      v125.V.Put(Num(0));
      p63([v124,v125,v120]);
      p9([v124]);
      v125.V.Put(Num(0));
      p67([v124,v125,v121]);
      p9([v124]);
      v125.V.Put(Num(0));
      p71([v124,v125,v120,v121]);
      p9([v124]);
      v125.V.Put(Num(0));
      p58([]);
      Exit(Bool(False).V.Clone);
    end;
    function p126(const A: array of ICell): ICell; { AllOrder }
    var
      v127: ICell;
      v128: ICell;
      v129: ICell;
      v130: ICell;
      v131: ICell;
      v132: ICell;
      tmp133: Integer;
      tmp134: Integer;
    begin
      Result:=nil;
      CheckCount(A,5);
      v127:=A[0].V.Clone;
      v128:=A[1].V.Clone;
      v129:=A[2].V.Clone;
      v130:=A[3].V.Clone;
      v131:=A[4].V.Clone;
      v132:=Scalar('INTEGER');
      if ArcBinary('>',v127,v128).V.Truth then begin
        Exit;
      end;
      v132.V.Put(Num(0));
      tmp133 := ArcBinary('-',v131,Num(1)).V.N;
      tmp134 := Num(1).V.N;
      while InLoop(v132,tmp133,tmp134) do begin
        ExCheckpoint;
        p20([Num(2)]);
        H.Call('memTest.ReadAfterWrite',[v127,v128,v129,Callback(@p83)]);
        p22([Num(2)]);
        p20([Num(3)]);
        H.Call('memTest.WriteAllAndRead',[v127,v128,v129,Callback(@p87)]);
        p22([Num(3)]);
        p20([Num(4)]);
        H.Call('memTest.CrowlWriteAndRead',[v127,v128,v129,Callback(@p91)]);
        p22([Num(4)]);
        p20([Num(5)]);
        H.Call('memTest.FastAddresses',[v127,v128,v129,ArcUnary('+',Num(1)),Callback(@p110)]);
        p22([Num(5)]);
        p20([Num(6)]);
        H.Call('memTest.FastAddresses',[v127,v128,v129,ArcUnary('-',Num(1)),Callback(@p114)]);
        p22([Num(6)]);
        p20([Num(7)]);
        H.Call('memTest.Overlap',[v127,v128,v129,Callback(@p118)]);
        p22([Num(7)]);
        if v130.V.Truth then begin
          p20([Num(8)]);
          H.Call('memTest.Addresses',[v127,v128,v129,Callback(@p95)]);
          p22([Num(8)]);
        end;
        Advance(v132,tmp134);
      end;
    end;
    function p139(const A: array of ICell): ICell; { show }
    var
      v140: ICell;
      v141: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v140:=ArcVector(Num(0),Num(15),Scalar('CHAR'));
      v141:=Scalar('INTEGER');
      if ArcBinary('#',ArcBinary('MOD',H.Lookup('dryStone.tick'),Num(64)),Num(0)).V.Truth then begin
        Exit;
      end;
      v141.V.Put(Num(0));
      p37([v140,v141,H.Lookup('memTest.checked')]);
      v141.V.Put(v137);
      p45([v135,v141,v140]);
      v141.V.Put(Num(0));
      p37([v140,v141,v7]);
      v141.V.Put(v138);
      p45([v135,v141,v140]);
      p16([Num(1),v135]);
    end;
    function p142(const A: array of ICell): ICell; { TEST }
    var
      v143: ICell;
      v144: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v143:=A[0].V.Clone;
      v144:=A[1].V.Clone;
      p4([]);
      v136.V.Put(Num(0));
      p50([v135,v136,TextValue(#91)]);
      p37([v135,v136,v54]);
      p50([v135,v136,TextValue(#93#32#32#32#32#32#32#32)]);
      p37([v135,v136,v56]);
      p50([v135,v136,TextValue(#46#46)]);
      p37([v135,v136,v57]);
      p50([v135,v136,TextValue(#32#32)]);
      v137.V.Put(v136);
      p37([v135,v136,Num(0)]);
      p50([v135,v136,TextValue(#32#32#69#82#82#79#82#83#58#32)]);
      v138.V.Put(v136);
      p37([v135,v136,v7]);
      p50([v135,v136,TextValue(#32#32)]);
      p50([v135,v136,v143]);
      p16([Num(1),v135]);
      p5([]);
      p126([v56,v57,v54,Bool(ArcBinary('>',v144,Num(1)).V.Truth or ArcBinary('=',ArcBinary('MOD',v55,Num(16)),Num(15)).V.Truth),v144]);
    end;
    function p145(const A: array of ICell): ICell; { present }
    var
      v146: ICell;
      v147: ICell;
      v148: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v146:=A[0].V.Clone;
      v147:=Scalar('INTEGER');
      v148:=Scalar('INTEGER');
      v147.V.Put(v146.V.Deref);
      StoreValue(v146.V.Deref,Num(305419896));
      v148.V.Put(v146.V.Deref);
      StoreValue(v146.V.Deref,v147);
      Exit(ArcBinary('=',v148,Num(305419896)).V.Clone);
    end;
    function p149(const A: array of ICell): ICell; { memtop }
    var
      v150: ICell;
      function p151(const A: array of ICell): ICell; { move }
      var
        v152: ICell;
        v153: ICell;
        v154: ICell;
      begin
        Result:=nil;
        CheckCount(A,3);
        v152:=A[0].V.Clone;
        v153:=A[1].V.Clone;
        v154:=A[2].V.Clone;
        ArcMove(A[0],A[1],A[2]);
      end;
    begin
      Result:=nil;
      CheckCount(A,0);
      v150:=Scalar('ADDRESS');
      v150.V.Put(Num(131072));
      while True do begin
        ExCheckpoint;
        if ArcBinary('>=',v150,Num(4194304)).V.Truth then begin
          Break;
        end;
        StoreValue(v150.V.Deref,ArcUnary('-',Num(1)));
        if ArcBinary('#',v150.V.Deref,ArcUnary('-',Num(1))).V.Truth then begin
          Break;
        end;
        Builtin('INC',[v150,Num(131072)]);
      end;
      Builtin('DEC',[v150]);
      p151([CastTo(Scalar('ADDRESS'),Num(131072)),CastTo(Scalar('ADDRESS'),Num(131071)),ArcBinary('-',CastTo(Scalar('INTEGER'),v150),Num(131071))]);
      Exit(v150.V.Clone);
    end;
    function p159(const A: array of ICell): ICell; { vers }
    begin
      Result:=nil;
      CheckCount(A,0);
      Result:=H.Call('wdWStest.CODE.vers.3db0d1673a',A);
    end;
  begin
    Result:=nil;
    v6:=Scalar('INTEGER');
    v7:=Scalar('INTEGER');
    v19:=ArcVector(Num(0),Num(6),ArcVector(Num(0),Num(31),Scalar('CHAR')));
    v54:=Scalar('BITSET');
    v55:=Scalar('INTEGER');
    v56:=Scalar('ADDRESS');
    v57:=Scalar('ADDRESS');
    v135:=ArcVector(Num(0),Num(79),Scalar('CHAR'));
    v136:=Scalar('INTEGER');
    v137:=Scalar('INTEGER');
    v138:=Scalar('INTEGER');
    v155:=Scalar('ADDRESS');
    v156:=Scalar('INTEGER');
    v157:=Scalar('INTEGER');
    v158:=Scalar('INTEGER');
    v7.V.Put(Num(0));
    p8([]);
    if ArcBinary('#',ArcBinary('*',p1([]),AddRange(Scalar('BITSET'),Num(0),Num(1))),Scalar('BITSET')).V.Truth then begin
      H.Call('SPOws.print',[TextValue(#67#97#110#96#116#32#98#101#32#114#117#110#110#101#100#32#117#110#100#101#114#32#69#120#99#101#108#115#105#111#114#32#79#83#92#110#92#110#77#97#121#32#98#101#32#98#111#111#116#115#116#114#97#112#112#101#100#32#111#110#108#121#33#92#110#92#110#82#101#98#111#111#116#32#97#110#100#32#98#111#111#116#115#116#114#97#112#32#34#109#101#109#87#83#116#101#115#116#46#98#111#111#116#34)]);
      p2([Scalar('BITSET')]);
      while True do begin
        ExCheckpoint;
      end;
    end;
    v155.V.Put(p149([]));
    H.Call('SPOws.erase',[]);
    H.Call('SPOws.setpos',[Num(43),Num(0)]);
    H.Call('SPOws.print',[TextValue(#75#82#79#78#79#83#45#50#46#54#32#32#77#65#73#78#32#83#89#83#84#69#77#32#84#69#83#84#32#32#32#40#99#41#32#75#82#79#78#79#83#46#32#72#97#99#107#101#100#32#98#121#32#76#101#111#112#111#108#100#32#49#55#45#65#117#103#45#57#49)]);
    H.Call('dryStone.dry',[v156,v157]);
    H.Call('SPOws.setpos',[Num(35),Num(0)]);
    H.Call('SPOws.print',[TextValue(#75#82#79#78#79#83#45#50#46#54#87#83#32#91#37#100#93#46#92#110#92#110#37#100#32#100#114#121#115#116#111#110#101#115#47#115#101#99#111#110#100#46#92#110#92#110#67#108#111#99#107#32#61#32#37#100#32#110#97#110#111#115#101#99#46#92#110#92#110#77#69#77#79#82#89#61#37#100#32#75#66),p159([]),v156,v157,ArcBinary('DIV',ArcBinary('+',v155,Num(1)),Num(256))]);
    v6.V.Put(Num(9));
    v54.V.Put(AddRange(Scalar('BITSET'),Num(0),nil));
    v55.V.Put(Num(0));
    v158.V.Put(Num(0));
    p24([]);
    H.Lookup('dryStone.action').V.Put(Callback(@p139));
    p2([ArcBinary('+',p1([]),AddRange(Scalar('BITSET'),Num(1),nil))]);
    while True do begin
      ExCheckpoint;
      if p145([Num(9437184)]).V.Truth then begin
        v56.V.Put(Num(9437184));
        v57.V.Put(ArcBinary('-',ArcBinary('+',v56,ArcBinary('*',Num(128),Num(7))),Num(1)));
        p142([TextValue(#87#68#32#98#117#102#102#101#114),Num(8)]);
      end;
      if Builtin('ODD',[v55]).V.Truth then begin
        v54.V.Put(ArcBinary('<<',v54,Num(1)));
      end
      else begin
        v54.V.Put(ArcBinary('/',AddRange(Scalar('BITSET'),Num(0),Num(31)),v54));
      end;
      Builtin('INC',[v55]);
    end;
    if Entry='getm' then Exit(p1(Args));
    if Entry='setm' then Exit(p2(Args));
    if Entry='dt' then Exit(p4(Args));
    if Entry='et' then Exit(p5(Args));
    if Entry='Home' then Exit(p8(Args));
    if Entry='ws' then Exit(p9(Args));
    if Entry='clearnext' then Exit(p11(Args));
    if Entry='info' then Exit(p16(Args));
    if Entry='mark' then Exit(p20(Args));
    if Entry='unmark' then Exit(p22(Args));
    if Entry='header' then Exit(p24(Args));
    if Entry='bits' then Exit(p28(Args));
    if Entry='hex8' then Exit(p37(Args));
    if Entry='rep' then Exit(p45(Args));
    if Entry='app' then Exit(p50(Args));
    if Entry='break' then Exit(p58(Args));
    if Entry='err0' then Exit(p59(Args));
    if Entry='errR' then Exit(p63(Args));
    if Entry='errW' then Exit(p67(Args));
    if Entry='errCH' then Exit(p71(Args));
    if Entry='errorS' then Exit(p76(Args));
    if Entry='ErrorRAW' then Exit(p83(Args));
    if Entry='ErrorWAAR' then Exit(p87(Args));
    if Entry='ErrorCWAR' then Exit(p91(Args));
    if Entry='ErrorAdr' then Exit(p95(Args));
    if Entry='errorA' then Exit(p102(Args));
    if Entry='ErrorAF' then Exit(p110(Args));
    if Entry='ErrorAB' then Exit(p114(Args));
    if Entry='ErrorO' then Exit(p118(Args));
    if Entry='AllOrder' then Exit(p126(Args));
    if Entry='show' then Exit(p139(Args));
    if Entry='TEST' then Exit(p142(Args));
    if Entry='present' then Exit(p145(Args));
    if Entry='memtop' then Exit(p149(Args));
    if Entry='vers' then Exit(p159(Args));
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['SPOws.erase']);
  H.Require(['SPOws.eraseline']);
  H.Require(['SPOws.print']);
  H.Require(['SPOws.setpos']);
  H.Require(['dryStone.action']);
  H.Require(['dryStone.dry']);
  H.Require(['dryStone.tick']);
  H.Require(['memTest.Addresses']);
  H.Require(['memTest.CrowlWriteAndRead']);
  H.Require(['memTest.FastAddresses']);
  H.Require(['memTest.Overlap']);
  H.Require(['memTest.ReadAfterWrite']);
  H.Require(['memTest.WriteAllAndRead']);
  H.Require(['memTest.checked']);
  H.Require(['wdWStest.CODE.dt.bca2f71d8d']);
  H.Require(['wdWStest.CODE.et.1d0a735633']);
  H.Require(['wdWStest.CODE.getm.a66b56f450']);
  H.Require(['wdWStest.CODE.setm.0b9ad13b44']);
  H.Require(['wdWStest.CODE.vers.3db0d1673a']);
  Result:=Main([]);
end;
end.

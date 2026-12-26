unit gtekws;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
implementation
uses ExArchive,ExKronos;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { Gtek }
  var
    v1: ICell;
    v2: ICell;
    v24: ICell;
    function p3(const A: array of ICell): ICell; { ReadChar1 }
    var
      v4: ICell;
      v5: ICell;
      v6: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v4:=A[0].V.Clone;
      v5:=Scalar('CHAR');
      v6:=H.NewValue('defRequest.REQUEST');
      v4.V.Put(ArcBinary('*',v4,Num(20)));
      if ArcBinary('<',v4,Num(0)).V.Truth then begin
        v4.V.Put(Num(0));
      end;
      v6.V.Field('op').V.Put(H.Lookup('defRequest.WAIT'));
      v6.V.Field('buf').V.Put(Scalar('ADDRESS'));
      v6.V.Field('len').V.Put(v4);
      v6.V.Field('pos').V.Put(Num(0));
      v6.V.Field('ofs').V.Put(Num(0));
      v6.V.Field('res').V.Put(H.Lookup('defErrors.ok'));
      H.Call('BIO.doio',[v1,v6]);
      if ArcBinary('=',v6.V.Field('res'),H.Lookup('defErrors.time_out')).V.Truth then begin
        Exit(Character(1).V.Clone);
      end
      else
      if ArcBinary('=',v6.V.Field('res'),H.Lookup('defErrors.ok')).V.Truth then begin
        v6.V.Field('op').V.Put(H.Lookup('defRequest.READ'));
        v6.V.Field('buf').V.Put(Builtin('ADR',[v5]));
        v6.V.Field('len').V.Put(Num(1));
        v6.V.Field('pos').V.Put(Num(0));
        v6.V.Field('ofs').V.Put(Num(0));
        v6.V.Field('res').V.Put(H.Lookup('defErrors.ok'));
        H.Call('BIO.doio',[v1,v6]);
        Exit(CastTo(Scalar('CHAR'),ArcBinary('*',CastTo(Scalar('BITSET'),v5),AddRange(Scalar('BITSET'),Num(0),Num(7)))).V.Clone);
      end
      else begin
        Builtin('HALT',[]);
      end;
    end;
    function p7(const A: array of ICell): ICell; { sh }
    var
      v8: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v8:=A[0].V.Clone;
      if ArcBinary('<',v8,Character(32)).V.Truth then begin
        H.Call('Terminal.print',[TextValue(#37#98#99#92#110),v8]);
      end
      else begin
        H.Call('Terminal.print',[TextValue(#37#99#92#110),v8]);
      end;
    end;
    function p9(const A: array of ICell): ICell; { ReadChar }
    var
      v10: ICell;
      v11: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v10:=A[0].V.Clone;
      v11:=Scalar('CHAR');
      v11.V.Put(p3([v10]));
      Exit(v11.V.Clone);
    end;
    function p12(const A: array of ICell): ICell; { Put }
    var
      v13: ICell;
      v14: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v13:=A[0].V.Clone;
      v14:=H.NewValue('defRequest.REQUEST');
      v14.V.Field('op').V.Put(H.Lookup('defRequest.WRITE'));
      v14.V.Field('buf').V.Put(Builtin('ADR',[v13]));
      v14.V.Field('len').V.Put(Num(1));
      v14.V.Field('pos').V.Put(Num(0));
      v14.V.Field('ofs').V.Put(Num(0));
      v14.V.Field('res').V.Put(H.Lookup('defErrors.ok'));
      H.Call('BIO.doio',[v2,v14]);
    end;
    function p15(const A: array of ICell): ICell; { PutGet }
    var
      v16: ICell;
      v17: ICell;
      v18: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v16:=A[0].V.Clone;
      v17:=A[1].V.Clone;
      v18:=Scalar('CHAR');
      p12([v16]);
      v18.V.Put(p9([Num(50)]));
      if ArcBinary('=',v18,Character(1)).V.Truth then begin
        v17.V.Invoke([TextValue(#238#197#212#32#207#212#215#197#212#193#32#207#212#32#208#210#207#199#210#193#205#205#193#212#207#210#193#46)]);
        Exit(Bool(True).V.Clone);
      end;
      if ArcBinary('#',v18,v16).V.Truth then begin
        v17.V.Invoke([TextValue(#238#197#215#197#210#206#217#202#32#207#212#215#197#212#32#207#212#32#208#210#207#199#210#193#205#205#193#212#207#210#193#46#32#80#117#116#71#101#116)]);
        Exit(Bool(True).V.Clone);
      end;
      Exit(Bool(False).V.Clone);
    end;
    function p19(const A: array of ICell): ICell; { Clear? }
    var
      v20: ICell;
      v21: ICell;
      v22: ICell;
      v23: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v20:=A[0].V.Clone;
      v21:=Scalar('CHAR');
      v22:=Scalar('INTEGER');
      v23:=ArcVector(Num(0),Num(79),Scalar('CHAR'));
      repeat
        ExCheckpoint;
        v21.V.Put(p9([Num(10)]));
      until ArcBinary('=',v21,Character(1)).V.Truth;
      if p15([TextValue(#86),v20]).V.Truth then begin
        Exit;
      end;
      p12([Character(13)]);
      v22.V.Put(Num(0));
      while True do begin
        ExCheckpoint;
        v21.V.Put(p9([Num(3000)]));
        if ArcBinary('=',v21,TextValue(#62)).V.Truth then begin
          Exit;
        end;
        if Bool(ArcBinary('=',v21,Character(13)).V.Truth or ArcBinary('=',v21,Character(10)).V.Truth).V.Truth then begin
          v23.V.Item(v22.V.N).V.Put(Character(0));
          if ArcBinary('>',v22,Num(0)).V.Truth then begin
            v20.V.Invoke([v23]);
            v22.V.Put(Num(0));
          end;
        end
        else
        if ArcBinary('=',v21,Character(1)).V.Truth then begin
          v20.V.Invoke([TextValue(#238#197#212#32#207#212#215#197#212#193#32#207#212#32#208#210#207#199#210#193#205#205#193#212#207#210#193#46)]);
          Exit;
        end
        else
        if ArcBinary('<',v22,Builtin('HIGH',[v23])).V.Truth then begin
          v23.V.Item(v22.V.N).V.Put(v21);
          Builtin('INC',[v22]);
        end;
      end;
    end;
    function p25(const A: array of ICell): ICell; { WriteDig }
    var
      v26: ICell;
      v27: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v26:=A[0].V.Clone;
      v27:=Scalar('CHAR');
      v26.V.Put(CastTo(Scalar('INTEGER'),ArcBinary('*',CastTo(Scalar('BITSET'),v26),AddRange(Scalar('BITSET'),Num(0),Num(3)))));
      if ArcBinary('>',v26,Num(9)).V.Truth then begin
        Builtin('INC',[v26,Num(7)]);
      end;
      v27.V.Put(CastTo(Scalar('CHAR'),ArcBinary('+',v26,Builtin('ORD',[TextValue(#48)]))));
      Exit(p15([v27,v24]).V.Clone);
    end;
    function p28(const A: array of ICell): ICell; { WriteHex }
    var
      v29: ICell;
      v30: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v29:=A[0].V.Clone;
      v30:=Scalar('INTEGER');
      if p25([Num(0)]).V.Truth then begin
        Exit(Bool(True).V.Clone);
      end;
      v30.V.Put(Num(0));
      repeat
        ExCheckpoint;
        Builtin('INC',[v30]);
        v29.V.Put(ArcBinary('<<',v29,Num(4)));
      until Bool(ArcBinary('=',v30,Num(9)).V.Truth or ArcBinary('#',ArcBinary('*',CastTo(Scalar('BITSET'),v29),AddRange(Scalar('BITSET'),Num(0),Num(3))),Scalar('BITSET')).V.Truth).V.Truth;
      while ArcBinary('<',v30,Num(9)).V.Truth do begin
        ExCheckpoint;
        if p25([v29]).V.Truth then begin
          Exit(Bool(True).V.Clone);
        end;
        Builtin('INC',[v30]);
        v29.V.Put(ArcBinary('<<',v29,Num(4)));
      end;
      Exit(Bool(False).V.Clone);
    end;
    function p31(const A: array of ICell): ICell; { PutByte }
    var
      v32: ICell;
      v33: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v32:=A[0].V.Clone;
      v33:=Scalar('INTEGER');
      v33.V.Put(CastTo(Scalar('INTEGER'),ArcBinary('*',CastTo(Scalar('BITSET'),ArcBinary('>>',v32,Num(4))),AddRange(Scalar('BITSET'),Num(0),Num(3)))));
      if ArcBinary('>',v33,Num(9)).V.Truth then begin
        Builtin('INC',[v33,Num(7)]);
      end;
      p12([CastTo(Scalar('CHAR'),ArcBinary('+',v33,Builtin('ORD',[TextValue(#48)])))]);
      v33.V.Put(CastTo(Scalar('INTEGER'),ArcBinary('*',CastTo(Scalar('BITSET'),v32),AddRange(Scalar('BITSET'),Num(0),Num(3)))));
      if ArcBinary('>',v33,Num(9)).V.Truth then begin
        Builtin('INC',[v33,Num(7)]);
      end;
      p12([CastTo(Scalar('CHAR'),ArcBinary('+',v33,Builtin('ORD',[TextValue(#48)])))]);
    end;
    function p34(const A: array of ICell): ICell; { Line }
    var
      v35: ICell;
      v36: ICell;
      v37: ICell;
      v38: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v35:=A[0].V.Clone;
      v36:=Scalar('INTEGER');
      v37:=ArcVector(Num(0),Num(79),Scalar('CHAR'));
      v38:=Scalar('CHAR');
      v36.V.Put(Num(0));
      while True do begin
        ExCheckpoint;
        v38.V.Put(p9([Num(25)]));
        if Bool(Bool(ArcBinary('=',v38,Character(1)).V.Truth or ArcBinary('=',v38,Character(13)).V.Truth).V.Truth or ArcBinary('=',v38,Character(10)).V.Truth).V.Truth then begin
          Break;
        end;
        if ArcBinary('<',v36,Builtin('HIGH',[v37])).V.Truth then begin
          v37.V.Item(v36.V.N).V.Put(v38);
          Builtin('INC',[v36]);
        end;
      end;
      v37.V.Item(v36.V.N).V.Put(Character(0));
      v35.V.Invoke([v37]);
      if ArcBinary('=',v38,Character(1)).V.Truth then begin
        Exit;
      end;
      repeat
        ExCheckpoint;
        v38.V.Put(p9([Num(25)]));
      until Bool(ArcBinary('=',v38,Character(1)).V.Truth or ArcBinary('=',v38,TextValue(#62)).V.Truth).V.Truth;
    end;
    function p39(const A: array of ICell): ICell; { Skip }
    var
      v40: ICell;
      v41: ICell;
      v42: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v40:=A[0].V.Clone;
      v41:=A[1].V.Clone;
      v42:=Scalar('CHAR');
      v42.V.Put(p9([Num(50)]));
      if ArcBinary('=',v42,TextValue(#42)).V.Truth then begin
        p34([v41]);
        Exit(Bool(True).V.Clone);
      end;
      if ArcBinary('=',v42,Character(1)).V.Truth then begin
        v41.V.Invoke([TextValue(#238#197#212#32#207#212#215#197#212#193#32#207#212#32#208#210#207#199#210#193#205#205#193#212#207#210#193#46)]);
        Exit(Bool(True).V.Clone);
      end;
      if ArcBinary('#',v42,v40).V.Truth then begin
        v41.V.Invoke([TextValue(#238#197#215#197#210#206#217#202#32#207#212#215#197#212#32#207#212#32#208#210#207#199#210#193#205#205#193#212#207#210#193#46#32#83#107#105#112)]);
        Exit(Bool(True).V.Clone);
      end;
      Exit(Bool(False).V.Clone);
    end;
    function p43(const A: array of ICell): ICell; { Check }
    var
      v44: ICell;
      v45: ICell;
      v46: ICell;
      v47: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v44:=A[0].V.Clone;
      v45:=A[1].V.Clone;
      v46:=Scalar('INTEGER');
      v47:=Scalar('CHAR');
      v46.V.Put(CastTo(Scalar('INTEGER'),ArcBinary('*',CastTo(Scalar('BITSET'),ArcBinary('>>',v44,Num(4))),AddRange(Scalar('BITSET'),Num(0),Num(3)))));
      if ArcBinary('>',v46,Num(9)).V.Truth then begin
        Builtin('INC',[v46,Num(7)]);
      end;
      v47.V.Put(CastTo(Scalar('CHAR'),ArcBinary('+',v46,Builtin('ORD',[TextValue(#48)]))));
      if p39([v47,v45]).V.Truth then begin
        Exit(Bool(True).V.Clone);
      end;
      v46.V.Put(CastTo(Scalar('INTEGER'),ArcBinary('*',CastTo(Scalar('BITSET'),v44),AddRange(Scalar('BITSET'),Num(0),Num(3)))));
      if ArcBinary('>',v46,Num(9)).V.Truth then begin
        Builtin('INC',[v46,Num(7)]);
      end;
      v47.V.Put(CastTo(Scalar('CHAR'),ArcBinary('+',v46,Builtin('ORD',[TextValue(#48)]))));
      Exit(p39([v47,v45]).V.Clone);
    end;
    function p48(const A: array of ICell): ICell; { Write }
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
      CheckCount(A,4);
      v49:=A[0].V.Clone;
      v50:=A[1].V.Clone;
      v51:=A[2].V.Clone;
      v52:=A[3].V.Clone;
      v53:=Scalar('INTEGER');
      v54:=Scalar('CHAR');
      v24.V.Put(v52);
      repeat
        ExCheckpoint;
        v54.V.Put(p9([Num(10)]));
      until ArcBinary('=',v54,Character(1)).V.Truth;
      if Bool(Bool(p15([TextValue(#80),v52]).V.Truth or p28([v49]).V.Truth).V.Truth or p15([TextValue(#45),v52]).V.Truth).V.Truth then begin
        Exit;
      end;
      v53.V.Put(v49);
      tmp55 := v50.V.N;
      tmp56 := Num(1).V.N;
      while InLoop(v53,tmp55,tmp56) do begin
        ExCheckpoint;
        if ArcBinary('=',v53,v49).V.Truth then begin
          p31([v51.V.Invoke([v53])]);
        end;
        if ArcBinary('#',v53,v50).V.Truth then begin
          p31([v51.V.Invoke([ArcBinary('+',v53,Num(1))])]);
        end;
        if p43([v51.V.Invoke([v53]),v52]).V.Truth then begin
          Exit;
        end;
        Advance(v53,tmp56);
      end;
      repeat
        ExCheckpoint;
        v54.V.Put(p9([Num(50)]));
      until Bool(ArcBinary('#',v54,Character(10)).V.Truth and ArcBinary('#',v54,Character(13)).V.Truth).V.Truth;
      if ArcBinary('=',v54,TextValue(#42)).V.Truth then begin
        p34([v52]);
      end
      else begin
        if p15([TextValue(#36),v52]).V.Truth then begin
          Exit;
        end;
      end;
      repeat
        ExCheckpoint;
        v54.V.Put(p9([Num(50)]));
      until Bool(ArcBinary('=',v54,Character(1)).V.Truth or ArcBinary('=',v54,TextValue(#62)).V.Truth).V.Truth;
    end;
    function p57(const A: array of ICell): ICell; { GetDig }
    var
      v58: ICell;
      v59: ICell;
      v60: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v58:=A[0];
      v59:=A[1].V.Clone;
      v60:=Scalar('CHAR');
      v60.V.Put(p9([Num(25)]));
      if Bool(ArcBinary('>=',v60,TextValue(#48)).V.Truth and ArcBinary('<=',v60,TextValue(#57)).V.Truth).V.Truth then begin
        v58.V.Put(ArcBinary('-',Builtin('ORD',[v60]),Builtin('ORD',[TextValue(#48)])));
        Exit(Bool(False).V.Clone);
      end;
      if Bool(ArcBinary('>=',v60,TextValue(#65)).V.Truth and ArcBinary('<=',v60,TextValue(#70)).V.Truth).V.Truth then begin
        v58.V.Put(ArcBinary('+',ArcBinary('-',Builtin('ORD',[v60]),Builtin('ORD',[TextValue(#65)])),Num(10)));
        Exit(Bool(False).V.Clone);
      end;
      if ArcBinary('=',v60,Character(1)).V.Truth then begin
        v59.V.Invoke([TextValue(#238#197#212#32#207#212#215#197#212#193#32#207#212#32#208#210#207#199#210#193#205#205#193#212#207#210#193#46)]);
        Exit(Bool(True).V.Clone);
      end;
      if ArcBinary('=',v60,TextValue(#42)).V.Truth then begin
        p34([v59]);
        Exit(Bool(True).V.Clone);
      end;
      H.Call('Terminal.print',[TextValue(#71#101#116#68#105#103#32#99#104#61#37#99#44#37#98#99#92#110),v60,ArcBinary('MOD',Builtin('ORD',[v60]),Num(256))]);
      v59.V.Invoke([TextValue(#238#197#215#197#210#206#217#202#32#207#212#215#197#212#32#207#212#32#208#210#207#199#210#193#205#205#193#212#207#210#193#46#32#71#101#116#68#105#103)]);
      Exit(Bool(True).V.Clone);
    end;
    function p61(const A: array of ICell): ICell; { Read }
    var
      v62: ICell;
      v63: ICell;
      v64: ICell;
      v65: ICell;
      v66: ICell;
      v67: ICell;
      v68: ICell;
      v69: ICell;
      tmp70: Integer;
      tmp71: Integer;
    begin
      Result:=nil;
      CheckCount(A,4);
      v62:=A[0].V.Clone;
      v63:=A[1].V.Clone;
      v64:=A[2].V.Clone;
      v65:=A[3].V.Clone;
      v66:=Scalar('CHAR');
      v67:=Scalar('INTEGER');
      v68:=Scalar('INTEGER');
      v69:=Scalar('INTEGER');
      repeat
        ExCheckpoint;
        v66.V.Put(p9([Num(10)]));
      until ArcBinary('=',v66,Character(1)).V.Truth;
      if Bool(p15([TextValue(#82),v65]).V.Truth or p28([v62]).V.Truth).V.Truth then begin
        Exit;
      end;
      if Bool(p15([TextValue(#44),v65]).V.Truth or p28([v63]).V.Truth).V.Truth then begin
        Exit;
      end;
      if p15([Character(13),v65]).V.Truth then begin
        Exit;
      end;
      v69.V.Put(v62);
      tmp70 := v63.V.N;
      tmp71 := Num(1).V.N;
      while InLoop(v69,tmp70,tmp71) do begin
        ExCheckpoint;
        if Bool(p57([v67,v65]).V.Truth or p57([v68,v65]).V.Truth).V.Truth then begin
          Exit;
        end;
        v64.V.Invoke([v69,ArcBinary('+',ArcBinary('*',v67,Num(16)),v68)]);
        Advance(v69,tmp71);
      end;
      repeat
        ExCheckpoint;
        v66.V.Put(p9([Num(50)]));
      until Bool(ArcBinary('=',v66,Character(1)).V.Truth or ArcBinary('=',v66,TextValue(#62)).V.Truth).V.Truth;
    end;
    function p72(const A: array of ICell): ICell; { SetType }
    var
      v73: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v73:=A[0].V.Clone;
    end;
    function p74(const A: array of ICell): ICell; { IllegalType }
    var
      v75: ICell;
      tmp76: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v75:=A[0].V.Clone;
      tmp76 := v75.V.Clone;
      if Matches(tmp76,TextValue(#65),nil) or Matches(tmp76,TextValue(#71),nil) or Matches(tmp76,TextValue(#76),nil) or Matches(tmp76,TextValue(#80),nil) or Matches(tmp76,TextValue(#82),nil) or Matches(tmp76,TextValue(#66),nil) or Matches(tmp76,TextValue(#72),nil) or Matches(tmp76,TextValue(#77),nil) or Matches(tmp76,TextValue(#81),nil) or Matches(tmp76,TextValue(#83),nil) or Matches(tmp76,TextValue(#67),nil) or Matches(tmp76,TextValue(#73),nil) or Matches(tmp76,TextValue(#78),nil) or Matches(tmp76,TextValue(#88),nil) or Matches(tmp76,TextValue(#84),nil) or Matches(tmp76,TextValue(#68),nil) or Matches(tmp76,TextValue(#74),nil) or Matches(tmp76,TextValue(#79),nil) or Matches(tmp76,TextValue(#89),nil) or Matches(tmp76,TextValue(#85),nil) or Matches(tmp76,TextValue(#69),nil) or Matches(tmp76,TextValue(#75),nil) or Matches(tmp76,TextValue(#48),nil) or Matches(tmp76,TextValue(#51),nil) or Matches(tmp76,TextValue(#86),nil) or Matches(tmp76,TextValue(#49),nil) or Matches(tmp76,TextValue(#56),nil) or Matches(tmp76,TextValue(#57),nil) or Matches(tmp76,TextValue(#87),nil) or Matches(tmp76,TextValue(#70),nil) or Matches(tmp76,TextValue(#50),nil) or Matches(tmp76,TextValue(#90),nil) or Matches(tmp76,TextValue(#55),nil) then begin
        Exit(Bool(False).V.Clone);
      end else
      begin
        Exit(Bool(True).V.Clone);
      end;
    end;
    function p77(const A: array of ICell): ICell; { Init }
    var
      v78: ICell;
      v79: ICell;
      v80: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v78:=A[0].V.Clone;
      v79:=Scalar('CHAR');
      v80:=Scalar('ADDRESS');
      if p74([v78]).V.Truth then begin
        Exit(Bool(False).V.Clone);
      end;
      repeat
        ExCheckpoint;
        repeat
          ExCheckpoint;
          repeat
            ExCheckpoint;
            repeat
              ExCheckpoint;
              v79.V.Put(p9([Num(25)]));
              if ArcBinary('=',v79,Character(1)).V.Truth then begin
                H.Call('Terminal.print',[TextValue(#73#110#105#116#32#71#116#101#107#46#46#46#92#110)]);
                p12([TextValue(#32)]);
              end;
            until ArcBinary('=',v79,TextValue(#62)).V.Truth;
            p12([TextValue(#77)]);
            v79.V.Put(p9([Num(25)]));
          until ArcBinary('=',v79,TextValue(#77)).V.Truth;
          p12([Character(13)]);
          repeat
            ExCheckpoint;
            v79.V.Put(p9([Num(25)]));
          until Bool(ArcBinary('=',v79,Character(1)).V.Truth or ArcBinary('=',v79,TextValue(#62)).V.Truth).V.Truth;
        until ArcBinary('=',v79,TextValue(#62)).V.Truth;
        p12([v78]);
        v79.V.Put(p9([Num(25)]));
      until ArcBinary('=',v79,v78).V.Truth;
      repeat
        ExCheckpoint;
        v79.V.Put(p9([Num(50)]));
      until Bool(ArcBinary('=',v79,Character(1)).V.Truth or ArcBinary('=',v79,TextValue(#62)).V.Truth).V.Truth;
      Exit(Bool(True).V.Clone);
    end;
    function p81(const A: array of ICell): ICell; { Stop }
    begin
      Result:=nil;
      CheckCount(A,0);
    end;
  begin
    Result:=nil;
    v1:=H.NewValue('BIO.FILE');
    v2:=H.NewValue('BIO.FILE');
    v24:=H.NewValue('Gtek.ErrProc');
    H.Call('BIO.open',[v1,TextValue(#47#100#101#118#47#115#99#105#49),TextValue(#114)]);
    if ArcUnary('NOT',H.Lookup('BIO.done')).V.Truth then begin
      H.Call('Terminal.print',[TextValue(#73#110#112#117#116#32#100#114#105#118#101#114#32#110#111#116#32#102#111#117#110#100#92#110)]);
      Builtin('HALT',[]);
    end;
    H.Call('BIO.open',[v2,TextValue(#47#100#101#118#47#115#99#111#49),TextValue(#119)]);
    if ArcUnary('NOT',H.Lookup('BIO.done')).V.Truth then begin
      H.Call('Terminal.print',[TextValue(#79#117#116#112#117#116#32#100#114#105#118#101#114#32#110#111#116#32#102#111#117#110#100#92#110)]);
      Builtin('HALT',[]);
    end;
    if Entry='ReadChar1' then Exit(p3(Args));
    if Entry='sh' then Exit(p7(Args));
    if Entry='ReadChar' then Exit(p9(Args));
    if Entry='Put' then Exit(p12(Args));
    if Entry='PutGet' then Exit(p15(Args));
    if Entry='Clear?' then Exit(p19(Args));
    if Entry='WriteDig' then Exit(p25(Args));
    if Entry='WriteHex' then Exit(p28(Args));
    if Entry='PutByte' then Exit(p31(Args));
    if Entry='Line' then Exit(p34(Args));
    if Entry='Skip' then Exit(p39(Args));
    if Entry='Check' then Exit(p43(Args));
    if Entry='Write' then Exit(p48(Args));
    if Entry='GetDig' then Exit(p57(Args));
    if Entry='Read' then Exit(p61(Args));
    if Entry='SetType' then Exit(p72(Args));
    if Entry='IllegalType' then Exit(p74(Args));
    if Entry='Init' then Exit(p77(Args));
    if Entry='Stop' then Exit(p81(Args));
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['BIO.FILE']);
  H.Require(['BIO.doio']);
  H.Require(['BIO.done']);
  H.Require(['BIO.open']);
  H.Require(['Gtek.ErrProc']);
  H.Require(['Gtek.GetProc']);
  H.Require(['Gtek.SetProc']);
  H.Require(['Terminal.print']);
  H.Require(['defErrors.ok']);
  H.Require(['defErrors.time_out']);
  H.Require(['defRequest.READ']);
  H.Require(['defRequest.REQUEST']);
  H.Require(['defRequest.WAIT']);
  H.Require(['defRequest.WRITE']);
  Result:=Main([]);
end;
end.

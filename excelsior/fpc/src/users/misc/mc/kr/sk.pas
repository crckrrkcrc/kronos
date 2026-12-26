unit sk;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
implementation
uses ExArchive,ExKronos;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { sk }
  var
    v1: ICell;
    v2: ICell;
    v3: ICell;
    v4: ICell;
    v15: ICell;
    v16: ICell;
    v17: ICell;
    v18: ICell;
    v110: ICell;
    v111: ICell;
    function p5(const A: array of ICell): ICell; { g }
    var
      v6: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v6:=Scalar('CHAR');
      H.Call('BIO.getch',[v1,v6]);
      Exit(Builtin('ORD',[v6]).V.Clone);
    end;
    function p7(const A: array of ICell): ICell; { g2 }
    begin
      Result:=nil;
      CheckCount(A,0);
      Exit(ArcBinary('+',p5([]),ArcBinary('*',p5([]),Num(256))).V.Clone);
    end;
    function p8(const A: array of ICell): ICell; { g4 }
    begin
      Result:=nil;
      CheckCount(A,0);
      Exit(CastTo(Scalar('INTEGER'),ArcBinary('+',CastTo(Scalar('BITSET'),p7([])),CastTo(Scalar('BITSET'),ArcBinary('<<',p7([]),Num(16))))).V.Clone);
    end;
    function p9(const A: array of ICell): ICell; { gX }
    var
      v10: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v10:=Scalar('INTEGER');
      v10.V.Put(p5([]));
      if ArcBinary('>=',v10,Num(8)).V.Truth then begin
        Exit(ArcBinary('-',v10,Num(128)).V.Clone);
      end
      else
      if ArcBinary('=',v10,Num(0)).V.Truth then begin
        Exit(p5([]).V.Clone);
      end
      else
      if ArcBinary('=',v10,Num(1)).V.Truth then begin
        Exit(ArcUnary('-',p5([])).V.Clone);
      end
      else
      if ArcBinary('=',v10,Num(2)).V.Truth then begin
        Exit(p7([]).V.Clone);
      end
      else
      if ArcBinary('=',v10,Num(3)).V.Truth then begin
        Exit(p8([]).V.Clone);
      end
      else begin
        Builtin('ASSERT',[Bool(False)]);
      end;
    end;
    function p11(const A: array of ICell): ICell; { gName }
    var
      v12: ICell;
      v13: ICell;
      v14: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v12:=A[0];
      v13:=Scalar('INTEGER');
      v14:=Scalar('CHAR');
      v13.V.Put(Num(0));
      v14.V.Put(CastTo(Scalar('CHAR'),p5([])));
      while Bool(ArcBinary('<',v13,Builtin('HIGH',[v12])).V.Truth and ArcBinary('#',v14,Character(0)).V.Truth).V.Truth do begin
        ExCheckpoint;
        v12.V.Item(v13.V.N).V.Put(v14);
        v14.V.Put(CastTo(Scalar('CHAR'),p5([])));
        Builtin('INC',[v13]);
      end;
      Builtin('ASSERT',[ArcBinary('=',v14,Character(0))]);
      v12.V.Item(v13.V.N).V.Put(v14);
    end;
    function p19(const A: array of ICell): ICell; { initVis }
    begin
      Result:=nil;
      CheckCount(A,0);
      v18.V.Put(Num(32));
      v16.V.Put(Num(0));
      H.Call('Strings.image',[v15,v16,TextValue(#32#32#32#32#32)]);
    end;
    function p20(const A: array of ICell): ICell; { pr }
    var
      v21: ICell;
      v22: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v21:=A[0].V.Clone;
      v22:=A[1];
      H.Call('Strings.image',[v15,v16,v21,v22]);
    end;
    function p23(const A: array of ICell): ICell; { nl }
    begin
      Result:=nil;
      CheckCount(A,0);
      H.Call('StdIO.print',[TextValue(#37#115#92#110),v15]);
      v16.V.Put(Num(0));
      H.Call('Strings.image',[v15,v16,TextValue(#32#32#32#32#32)]);
    end;
    function p24(const A: array of ICell): ICell; { WriteTime }
    var
      v25: ICell;
      v26: ICell;
      v27: ICell;
      v28: ICell;
      v29: ICell;
      v30: ICell;
      v31: ICell;
      v32: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v25:=A[0].V.Clone;
      v26:=ArcVector(Num(0),Num(63),Scalar('CHAR'));
      v27:=Scalar('INTEGER');
      v28:=Scalar('INTEGER');
      v29:=Scalar('INTEGER');
      v30:=Scalar('INTEGER');
      v31:=Scalar('INTEGER');
      v32:=Scalar('INTEGER');
      H.Call('Time.unpack',[v25,v27,v28,v29,v30,v31,v32]);
      H.Call('Strings.print',[v26,TextValue(#37#48#50#100#45#37#48#50#100#45#37#48#50#100#32#37#48#50#100#58#37#48#50#100#46#37#48#50#100),v28,v29,ArcBinary('MOD',v27,Num(100)),v30,v31,v32]);
      p20([TextValue(#37#115),SequenceOf([v26])]);
    end;
    function p33(const A: array of ICell): ICell; { ws }
    var
      v34: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v34:=A[0].V.Clone;
      p20([TextValue(#37#115),SequenceOf([v34])]);
    end;
    function p35(const A: array of ICell): ICell; { tag }
    var
      v36: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v36:=A[0].V.Clone;
      p20([TextValue(#37#45#49#48#46#56#115),SequenceOf([v36])]);
    end;
    function p37(const A: array of ICell): ICell; { atr }
    var
      v38: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v38:=A[0].V.Clone;
      p20([TextValue(#37#45#53#46#53#115#61),SequenceOf([v38])]);
    end;
    function p39(const A: array of ICell): ICell; { t }
    var
      v40: ICell;
      tmp41: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v40:=A[0].V.Clone;
      tmp41 := v40.V.Clone;
      if Matches(tmp41,H.Lookup('coSym.int'),nil) then begin
        p33([TextValue(#73#78#84#32#32#32)]);
      end else
      if Matches(tmp41,H.Lookup('coSym.bool'),nil) then begin
        p33([TextValue(#66#79#79#76#32#32)]);
      end else
      if Matches(tmp41,H.Lookup('coSym.char'),nil) then begin
        p33([TextValue(#67#72#65#82#32#32)]);
      end else
      if Matches(tmp41,H.Lookup('coSym.bitset'),nil) then begin
        p33([TextValue(#66#73#84#83#32#32)]);
      end else
      if Matches(tmp41,H.Lookup('coSym.real'),nil) then begin
        p33([TextValue(#82#69#65#76#32#32)]);
      end else
      if Matches(tmp41,H.Lookup('coSym.addr'),nil) then begin
        p33([TextValue(#65#68#68#82#32#32)]);
      end else
      if Matches(tmp41,H.Lookup('coSym.word'),nil) then begin
        p33([TextValue(#87#79#82#68#32#32)]);
      end else
      if Matches(tmp41,H.Lookup('coSym.nan'),nil) then begin
        p33([TextValue(#78#65#78#32#32#32)]);
      end else
      begin
        p20([TextValue(#37#51#35#104#32#32#32),SequenceOf([v40])]);
      end;
    end;
    function p42(const A: array of ICell): ICell; { type }
    begin
      Result:=nil;
      CheckCount(A,0);
      p37([TextValue(#116#121#112#101)]);
      p39([p9([])]);
    end;
    function p43(const A: array of ICell): ICell; { base }
    begin
      Result:=nil;
      CheckCount(A,0);
      p37([TextValue(#98#97#115#101)]);
      p39([p9([])]);
    end;
    function p44(const A: array of ICell): ICell; { skip_to }
    var
      v45: ICell;
      v46: ICell;
      tmp47: Integer;
      tmp48: Integer;
    begin
      Result:=nil;
      CheckCount(A,1);
      v45:=A[0].V.Clone;
      v46:=Scalar('INTEGER');
      v46.V.Put(H.Call('Strings.len',[v15]));
      tmp47 := v45.V.N;
      tmp48 := Num(1).V.N;
      while InLoop(v46,tmp47,tmp48) do begin
        ExCheckpoint;
        H.Call('Strings.image',[v15,v16,TextValue(#32)]);
        Advance(v46,tmp48);
      end;
    end;
    function p49(const A: array of ICell): ICell; { vname }
    begin
      Result:=nil;
      CheckCount(A,0);
      p44([Num(54)]);
      p20([TextValue(#39#37#115#39),SequenceOf([v3])]);
    end;
    function p50(const A: array of ICell): ICell; { vX }
    var
      v51: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v51:=A[0].V.Clone;
      p37([v51]);
      p20([TextValue(#37#51#100#32#32),SequenceOf([p9([])])]);
    end;
    function p52(const A: array of ICell): ICell; { typetag }
    var
      v53: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v53:=A[0].V.Clone;
      v16.V.Put(Num(0));
      p20([TextValue(#37#51#36#35#104#32#32),SequenceOf([v18])]);
      p35([v53]);
      Builtin('INC',[v18]);
    end;
    function p54(const A: array of ICell): ICell; { importno }
    begin
      Result:=nil;
      CheckCount(A,0);
      v16.V.Put(Num(0));
      p20([TextValue(#37#51#36#35#104#32#32),SequenceOf([v17])]);
      Builtin('INC',[v17]);
    end;
    function p55(const A: array of ICell): ICell; { id }
    begin
      Result:=nil;
      CheckCount(A,0);
      p11([v3]);
    end;
    function p56(const A: array of ICell): ICell; { vis_args }
    var
      v57: ICell;
      v58: ICell;
      tmp59: Integer;
      tmp60: Integer;
    begin
      Result:=nil;
      CheckCount(A,0);
      v57:=Scalar('INTEGER');
      v58:=Scalar('INTEGER');
      v58.V.Put(p5([]));
      p23([]);
      p20([TextValue(#111#112#116#105#111#110#115#32#91#37#100#93#58#32),SequenceOf([v58])]);
      p23([]);
      v57.V.Put(Num(1));
      tmp59 := v58.V.N;
      tmp60 := Num(1).V.N;
      while InLoop(v57,tmp59,tmp60) do begin
        ExCheckpoint;
        p20([TextValue(#32#37#48#56#104#32),SequenceOf([p9([])])]);
        Advance(v57,tmp60);
      end;
    end;
    function p61(const A: array of ICell): ICell; { show_val }
    var
      v62: ICell;
      tmp63: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v62:=A[0];
      p20([TextValue(#32#91#32),SequenceOf([])]);
      Builtin('ASSERT',[ArcBinary('=',ArcBinary('MOD',v62.V.Field('disp'),Num(32)),Num(0))]);
      v62.V.Field('disp').V.Put(ArcBinary('DIV',v62.V.Field('disp'),Num(32)));
      tmp63 := v62.V.Field('am').V.Clone;
      if Matches(tmp63,H.Lookup('krSym.am_G'),nil) then begin
        p20([TextValue(#103#108#111#32#32#37#100#44#37#100),SequenceOf([v62.V.Field('lvl'),v62.V.Field('disp')])]);
      end else
      if Matches(tmp63,H.Lookup('krSym.am_aG'),nil) then begin
        p20([TextValue(#103#108#111#94#32#37#100#44#37#100#44#37#100),SequenceOf([v62.V.Field('lvl'),v62.V.Field('no'),v62.V.Field('disp')])]);
      end else
      if Matches(tmp63,H.Lookup('krSym.am_L'),nil) then begin
        p20([TextValue(#108#111#99#32#32#37#100#44#37#100),SequenceOf([v62.V.Field('lvl'),v62.V.Field('disp')])]);
      end else
      if Matches(tmp63,H.Lookup('krSym.am_aL'),nil) then begin
        p20([TextValue(#108#111#99#94#32#37#100#44#37#100#44#37#100),SequenceOf([v62.V.Field('lvl'),v62.V.Field('no'),v62.V.Field('disp')])]);
      end else
      if Matches(tmp63,H.Lookup('krSym.am_STR'),nil) then begin
        p20([TextValue(#115#116#114#32#32#37#100#44#37#100),SequenceOf([v62.V.Field('lvl'),v62.V.Field('disp')])]);
      end else
      if Matches(tmp63,H.Lookup('krSym.am_adr'),nil) then begin
        p20([TextValue(#114#101#108#32#32#37#100),SequenceOf([v62.V.Field('disp')])]);
      end else
      if Matches(tmp63,H.Lookup('krSym.am_imm'),nil) then begin
        p20([TextValue(#105#109#109#32#32#37#100),SequenceOf([v62.V.Field('no')])]);
      end else
      begin
        Builtin('ASSERT',[Bool(False)]);
      end;
      p20([TextValue(#32#93#32),SequenceOf([])]);
    end;
    function p64(const A: array of ICell): ICell; { skip }
    var
      v65: ICell;
      v66: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v65:=A[0].V.Clone;
      v66:=Scalar('CHAR');
      while ArcBinary('>',v65,Num(0)).V.Truth do begin
        ExCheckpoint;
        H.Call('BIO.getch',[v1,v66]);
        Builtin('DEC',[v65]);
      end;
    end;
    function p67(const A: array of ICell): ICell; { access_val }
    var
      v68: ICell;
      v69: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v68:=H.NewValue('krSym.access');
      v69:=Scalar('INTEGER');
      v69.V.Put(p9([]));
      if ArcBinary('#',v69,Builtin('BYTES',[v68])).V.Truth then begin
        p20([TextValue(#91#32#42#42#42#32#37#100#32#42#42#42#32#93),SequenceOf([v69])]);
        p64([v69]);
      end;
      H.Call('BIO.get',[v1,v68,Builtin('BYTES',[v68])]);
      p61([v68]);
    end;
    function p70(const A: array of ICell): ICell; { access_range }
    var
      v71: ICell;
      v72: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v71:=H.NewValue('krSym.access');
      v72:=Scalar('INTEGER');
      v72.V.Put(p9([]));
      if ArcBinary('#',v72,ArcBinary('*',Builtin('BYTES',[v71]),Num(2))).V.Truth then begin
        p20([TextValue(#91#32#42#42#42#32#37#100#32#42#42#42#32#93),SequenceOf([v72])]);
        p64([v72]);
      end;
      H.Call('BIO.get',[v1,v71,Builtin('BYTES',[v71])]);
      p61([v71]);
      H.Call('BIO.get',[v1,v71,Builtin('BYTES',[v71])]);
      p61([v71]);
    end;
    function p73(const A: array of ICell): ICell; { access_proc }
    var
      v74: ICell;
      v75: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v74:=H.NewValue('krSym.access_proc');
      v75:=Scalar('INTEGER');
      v75.V.Put(p9([]));
      if ArcBinary('#',v75,Builtin('BYTES',[v74])).V.Truth then begin
        p20([TextValue(#91#32#42#42#42#32#37#100#32#42#42#42#32#93),SequenceOf([v75])]);
        p64([v75]);
      end;
      H.Call('BIO.get',[v1,v74,Builtin('BYTES',[v74])]);
      p23([]);
      p20([TextValue(#91#32#109#111#100#61#37#100#32#108#101#118#61#37#100#32#100#105#115#112#61#37#100#32#108#111#99#95#115#122#61#37#100#32#93#32),SequenceOf([v74.V.Field('mod'),v74.V.Field('lvl'),v74.V.Field('disp'),v74.V.Field('loc_sz')])]);
    end;
    function p76(const A: array of ICell): ICell; { access_import }
    var
      v77: ICell;
      v78: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v77:=H.NewValue('krSym.access_import');
      v78:=Scalar('INTEGER');
      v78.V.Put(p9([]));
      if ArcBinary('#',v78,Builtin('BYTES',[v77])).V.Truth then begin
        p20([TextValue(#91#32#42#42#42#32#37#100#32#42#42#42#32#93),SequenceOf([v78])]);
        p64([v78]);
      end;
      H.Call('BIO.get',[v1,v77,Builtin('BYTES',[v77])]);
      p20([TextValue(#91#32#37#100#32#93#32),SequenceOf([v77.V.Field('offset')])]);
    end;
    function p79(const A: array of ICell): ICell; { access_cu }
    var
      v80: ICell;
      v81: ICell;
      v82: ICell;
      v83: ICell;
      v84: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v80:=A[0].V.Clone;
      v81:=H.NewValue('krSym.access_cu');
      v82:=Scalar('INTEGER');
      v83:=ArcVector(Num(0),Num(-1),Scalar('WORD'));
      v84:=Scalar('INTEGER');
      p23([]);
      v82.V.Put(p9([]));
      if ArcBinary('>=',v82,Builtin('BYTES',[v81])).V.Truth then begin
        H.Call('BIO.get',[v1,v81,Builtin('BYTES',[v81])]);
        p20([TextValue(#91#32#112#114#99#61#37#100#32#115#116#114#61#37#100#32#105#110#105#61#37#100#32#109#103#61#37#100#32#103#108#111#95#115#122#61#37#100#32#116#97#105#108#61#37#100#32#93),SequenceOf([v81.V.Field('prc_sz'),v81.V.Field('str_sz'),v81.V.Field('ini_sz'),v81.V.Field('mg_sz'),v81.V.Field('glo_sz'),ArcBinary('-',v82,Builtin('BYTES',[v81]))])]);
        Builtin('DEC',[v82,Builtin('BYTES',[v81])]);
        if Bool(v80.V.Truth and ArcBinary('>',v82,Num(0)).V.Truth).V.Truth then begin
          Builtin('ASSERT',[ArcBinary('=',ArcBinary('MOD',v82,Num(4)),Num(0))]);
          H.Call('sk.STORAGE.NEW.Heap.NEW',[v83,ArcBinary('DIV',v82,Num(4))]);
          H.Call('BIO.get',[v1,v83,v82]);
          v84.V.Put(Num(0));
          p23([]);
          p20([TextValue(#80#79#79#76#58#32),SequenceOf([])]);
          v82.V.Put(v81.V.Field('str_sz'));
          while ArcBinary('>',v82,Num(0)).V.Truth do begin
            ExCheckpoint;
            p20([TextValue(#32#37#48#56#104),SequenceOf([v83.V.Item(v84.V.N)])]);
            Builtin('INC',[v84]);
            Builtin('DEC',[v82]);
          end;
          if ArcBinary('>',v81.V.Field('ini_sz'),Num(0)).V.Truth then begin
            p23([]);
            p20([TextValue(#67#79#68#69#58#32),SequenceOf([])]);
            v82.V.Put(ArcBinary('DIV',ArcBinary('+',v81.V.Field('ini_sz'),Num(3)),Num(4)));
            while ArcBinary('>',v82,Num(0)).V.Truth do begin
              ExCheckpoint;
              p20([TextValue(#32#37#48#56#104),SequenceOf([v83.V.Item(v84.V.N)])]);
              Builtin('INC',[v84]);
              Builtin('DEC',[v82]);
            end;
          end;
          if ArcBinary('>',v81.V.Field('mg_sz'),Num(0)).V.Truth then begin
            p23([]);
            p20([TextValue(#77#71#76#79#58#32),SequenceOf([])]);
            v82.V.Put(v81.V.Field('mg_sz'));
            while ArcBinary('>',v82,Num(0)).V.Truth do begin
              ExCheckpoint;
              p20([TextValue(#32#37#100#44#37#100#32),SequenceOf([v83.V.Item(v84.V.N),v83.V.Item(ArcBinary('+',v84,Num(1)).V.N)])]);
              Builtin('INC',[v84,Num(2)]);
              Builtin('DEC',[v82]);
            end;
          end;
          H.Call('sk.STORAGE.DISPOSE.Heap.DISPOSE',[v83]);
        end
        else begin
          p64([v82]);
        end;
      end
      else begin
        p20([TextValue(#91#32#42#42#42#32#37#100#32#42#42#42#32#93),SequenceOf([v82])]);
        p64([v82]);
      end;
    end;
    function p85(const A: array of ICell): ICell; { import }
    var
      v86: ICell;
      v87: ICell;
      v88: ICell;
      v89: ICell;
      tmp90: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v86:=Scalar('INTEGER');
      v87:=Scalar('INTEGER');
      v88:=ArcVector(Num(0),Num(255),Scalar('CHAR'));
      v89:=ArcVector(Num(0),Num(15),Scalar('CHAR'));
      p54([]);
      p55([]);
      p11([v88]);
      v87.V.Put(p9([]));
      v86.V.Put(p5([]));
      tmp90 := v86.V.Clone;
      if Matches(tmp90,H.Lookup('coSym.def'),nil) then begin
        v89.V.Put(TextValue(#100#101#102));
      end else
      if Matches(tmp90,H.Lookup('coSym.imp'),nil) then begin
        v89.V.Put(TextValue(#105#109#112));
      end else
      if Matches(tmp90,H.Lookup('coSym.prog'),nil) then begin
        v89.V.Put(TextValue(#112#114#111#103));
      end else
      begin
        H.Call('Strings.print',[v89,TextValue(#42#37#100#42),v86]);
      end;
      p20([TextValue(#73#77#80#79#82#84#32#37#115#32#37#115#59#32),SequenceOf([v89,v3])]);
      p44([Num(30)]);
      p76([]);
      p20([TextValue(#40#42#32#37#115#46#32),SequenceOf([v88])]);
      p24([v87]);
      p20([TextValue(#32#42#41),SequenceOf([])]);
    end;
    function p91(const A: array of ICell): ICell; { header }
    var
      v92: ICell;
      v93: ICell;
      v94: ICell;
      tmp95: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v92:=Scalar('INTEGER');
      v93:=Scalar('INTEGER');
      v94:=ArcVector(Num(0),Num(255),Scalar('CHAR'));
      v17.V.Put(Num(1));
      v16.V.Put(Num(0));
      p55([]);
      p11([v94]);
      v93.V.Put(p9([]));
      v92.V.Put(p5([]));
      tmp95 := v92.V.Clone;
      if Matches(tmp95,Num(0),nil) then begin
        p20([TextValue(#68#69#70#73#78#73#84#73#79#78#32),SequenceOf([])]);
      end else
      if Matches(tmp95,Num(1),nil) then begin
        p20([TextValue(#73#77#80#76#69#77#69#78#84#65#84#73#79#78#32),SequenceOf([])]);
      end else
      if Matches(tmp95,Num(2),nil) then begin
      end else
      begin
        p20([TextValue(#37#100#32),SequenceOf([v92])]);
      end;
      p20([TextValue(#77#79#68#85#76#69#32#37#115#59#32),SequenceOf([v3])]);
      p44([Num(30)]);
      p76([]);
      p20([TextValue(#40#42#32#37#115#46#32),SequenceOf([v94])]);
      p24([v93]);
      p20([TextValue(#32#42#41),SequenceOf([])]);
    end;
    function p96(const A: array of ICell): ICell; { vKind }
    var
      v97: ICell;
      v98: ICell;
      v99: ICell;
      tmp100: Integer;
      tmp101: Integer;
      tmp102: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v97:=Scalar('INTEGER');
      v98:=Scalar('INTEGER');
      v99:=Scalar('BITSET');
      v98.V.Put(Num(0));
      v99.V.Put(CastTo(Scalar('BITSET'),p9([])));
      p33([TextValue(#123)]);
      v97.V.Put(Num(0));
      tmp100 := ArcBinary('-',H.Call('sk.BITS',[v99]),Num(1)).V.N;
      tmp101 := Num(1).V.N;
      while InLoop(v97,tmp100,tmp101) do begin
        ExCheckpoint;
        if ArcBinary('IN',v97,v99).V.Truth then begin
          if ArcBinary('#',v98,Num(0)).V.Truth then begin
            p33([TextValue(#44)]);
          end;
          tmp102 := v97.V.Clone;
          if Matches(tmp102,H.Lookup('coSym.varparam'),nil) then begin
            p33([TextValue(#118#97#114)]);
          end else
          if Matches(tmp102,H.Lookup('coSym.seqparam'),nil) then begin
            p33([TextValue(#115#101#113)]);
          end else
          if Matches(tmp102,H.Lookup('coSym.readonly'),nil) then begin
            p33([TextValue(#82#79)]);
          end else
          begin
            p20([TextValue(#37#100),SequenceOf([v97])]);
          end;
          Builtin('INC',[v98]);
        end;
        Advance(v97,tmp101);
      end;
      p33([TextValue(#125#32#32)]);
    end;
    function p103(const A: array of ICell): ICell; { scan }
    var
      v104: ICell;
      v105: ICell;
      v106: ICell;
      tmp107: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v104:=Scalar('INTEGER');
      v105:=Scalar('INTEGER');
      v106:=Scalar('BOOLEAN');
      while True do begin
        ExCheckpoint;
        v104.V.Put(p5([]));
        if ArcBinary('=',v104,H.Lookup('coSym.atrs')).V.Truth then begin
          p56([]);
          v104.V.Put(p5([]));
        end;
        if v106.V.Truth then begin
          p23([]);
        end;
        v106.V.Put(Bool(True));
        tmp107 := v104.V.Clone;
        if Matches(tmp107,H.Lookup('coSym.enumtype'),nil) then begin
          p52([TextValue(#101#110#117#109#116#121#112#101)]);
        end else
        if Matches(tmp107,H.Lookup('coSym.range'),nil) then begin
          p52([TextValue(#114#97#110#103#101)]);
          p43([]);
          p70([]);
        end else
        if Matches(tmp107,H.Lookup('coSym.array'),nil) then begin
          p52([TextValue(#97#114#114#97#121)]);
          p20([TextValue(#105#110#100#101#120#61#37#51#35#104#32#32),SequenceOf([p9([])])]);
          p43([]);
        end else
        if Matches(tmp107,H.Lookup('coSym.openarr'),nil) then begin
          p52([TextValue(#111#112#101#110#97#114#114)]);
          p43([]);
        end else
        if Matches(tmp107,H.Lookup('coSym.dynarr'),nil) then begin
          p52([TextValue(#100#121#110#97#114#114)]);
          p43([]);
          p50([TextValue(#100#105#109)]);
        end else
        if Matches(tmp107,H.Lookup('coSym.pointer'),nil) then begin
          p52([TextValue(#112#111#105#110#116#101#114)]);
        end else
        if Matches(tmp107,H.Lookup('coSym.record'),nil) then begin
          p52([TextValue(#114#101#99#111#114#100)]);
          p43([]);
        end else
        if Matches(tmp107,H.Lookup('coSym.set'),nil) then begin
          p52([TextValue(#115#101#116)]);
          p43([]);
        end else
        if Matches(tmp107,H.Lookup('coSym.proctype'),nil) then begin
          p52([TextValue(#112#114#111#99#116#121#112#101)]);
        end else
        if Matches(tmp107,H.Lookup('coSym.functype'),nil) then begin
          p52([TextValue(#102#117#110#99#116#121#112#101)]);
          p43([]);
        end else
        if Matches(tmp107,H.Lookup('coSym.hidden'),nil) then begin
          p52([TextValue(#104#105#100#100#101#110)]);
        end else
        if Matches(tmp107,H.Lookup('coSym.linkage'),nil) then begin
          p35([TextValue(#108#105#110#107#97#103#101)]);
          p20([TextValue(#112#116#114#61#37#51#35#104#32#32),SequenceOf([p9([])])]);
          p43([]);
        end else
        if Matches(tmp107,H.Lookup('coSym.parm'),nil) then begin
          p55([]);
          p35([TextValue(#112#97#114#109)]);
          p42([]);
          p96([]);
          p67([]);
          p49([]);
        end else
        if Matches(tmp107,H.Lookup('coSym.field'),nil) then begin
          p55([]);
          p35([TextValue(#102#105#101#108#100)]);
          p42([]);
          p67([]);
          p49([]);
        end else
        if Matches(tmp107,H.Lookup('coSym.enum'),nil) then begin
          p55([]);
          p35([TextValue(#101#110#117#109)]);
          p42([]);
          p50([TextValue(#109#111#100#110#111)]);
          p67([]);
          p49([]);
        end else
        if Matches(tmp107,H.Lookup('coSym.const'),nil) then begin
          p55([]);
          p35([TextValue(#99#111#110#115#116)]);
          p42([]);
          p50([TextValue(#109#111#100#110#111)]);
          p67([]);
          p49([]);
        end else
        if Matches(tmp107,H.Lookup('coSym.var'),nil) then begin
          p55([]);
          p35([TextValue(#118#97#114)]);
          p42([]);
          p96([]);
          p67([]);
          p49([]);
        end else
        if Matches(tmp107,H.Lookup('coSym.proc'),nil) then begin
          p55([]);
          p35([TextValue(#112#114#111#99)]);
          p42([]);
          p50([TextValue(#112#110#111)]);
          p73([]);
          p49([]);
        end else
        if Matches(tmp107,H.Lookup('coSym.type'),nil) then begin
          p55([]);
          p35([TextValue(#116#121#112#101)]);
          p42([]);
          p50([TextValue(#109#111#100#110#111)]);
          p49([]);
        end else
        if Matches(tmp107,H.Lookup('coSym.module'),nil) then begin
          p55([]);
          p35([TextValue(#109#111#100#117#108#101)]);
          p50([TextValue(#109#111#100#110#111)]);
          p49([]);
        end else
        if Matches(tmp107,H.Lookup('coSym.import'),nil) then begin
          p85([]);
        end else
        if Matches(tmp107,H.Lookup('coSym.endproc'),nil) then begin
          p35([TextValue(#101#110#100#112#114#111#99)]);
          p50([TextValue(#112#110#111)]);
        end else
        if Matches(tmp107,H.Lookup('coSym.endmodule'),nil) then begin
          p35([TextValue(#101#110#100#109#111#100#32)]);
          p50([TextValue(#109#111#100#110#111)]);
        end else
        if Matches(tmp107,H.Lookup('coSym.packed'),nil) then begin
          p35([TextValue(#112#97#99#107#101#100#32)]);
        end else
        if Matches(tmp107,H.Lookup('coSym.xpos'),nil) then begin
          if v4.V.Truth then begin
            p35([TextValue(#120#112#111#115)]);
            p20([TextValue(#99#111#100#101#61#91#37#51#36#35#104#44#37#52#36#35#104#93#32#32#116#101#120#116#61#91#37#52#100#44#37#50#100#93),SequenceOf([p9([]),p9([]),p7([]),p5([])])]);
          end
          else begin
            v105.V.Put(p9([]));
            v105.V.Put(p9([]));
            v105.V.Put(p7([]));
            v105.V.Put(p5([]));
            v106.V.Put(Bool(False));
          end;
        end else
        if Matches(tmp107,H.Lookup('coSym.end_CU'),nil) then begin
          p35([TextValue(#101#110#100#95#67#85)]);
          p79([Bool(True)]);
        end else
        begin
          if ArcBinary('#',v104,H.Lookup('coSym.eosf')).V.Truth then begin
            H.Call('StdIO.print',[TextValue(#238#197#203#207#210#210#197#203#212#206#217#202#32#212#197#199#32#215#32#211#201#205#198#193#202#204#197#58#32#37#35#104#92#110),v104]);
          end;
          Exit;
        end;
      end;
    end;
    function p108(const A: array of ICell): ICell; { vis_sym }
    var
      v109: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v109:=H.NewValue('coSym.header');
      H.Call('BIO.get',[v1,v109,Builtin('BYTES',[v109])]);
      if ArcBinary('#',v109.V.Field('magic'),H.Lookup('coSym.MAGIC')).V.Truth then begin
        H.Call('StdIO.print',[TextValue(#238#197#203#207#210#210#197#203#212#206#217#202#32#218#193#199#207#204#207#215#207#203#32#211#201#205#198#193#202#204#193#32#37#115#92#110),v2]);
        Exit;
      end;
      if ArcBinary('#',v109.V.Field('vers'),H.Lookup('coSym.VERSION')).V.Truth then begin
        H.Call('StdIO.print',[TextValue(#240#242#229#228#245#240#242#229#246#228#229#238#233#229#58#32#238#197#203#207#210#210#197#203#212#206#193#209#32#215#197#210#211#201#209#32#211#201#205#198#193#202#204#193#32#37#115#32#40#37#100#32#215#205#197#211#212#207#32#37#100#41#92#110),v2,v109.V.Field('vers'),H.Lookup('coSym.VERSION')]);
      end
      else begin
        H.Call('StdIO.print',[TextValue(#215#197#210#211#201#209#32#211#201#205#198#193#202#204#193#58#32#37#100#92#110),v109.V.Field('vers')]);
      end;
      H.Call('BIO.seek',[v1,v109.V.Field('offset'),Num(0)]);
      if ArcBinary('#',p5([]),H.Lookup('coSym.import')).V.Truth then begin
        H.Call('StdIO.print',[TextValue(#238#197#203#207#210#210#197#203#212#206#217#202#32#218#193#199#207#204#207#215#207#203#32#211#201#205#198#193#202#204#193#32#37#115#92#110),v2]);
        Exit;
      end;
      p19([]);
      p91([]);
      p103([]);
      H.Call('StdIO.print',[TextValue(#92#110)]);
    end;
  begin
    Result:=nil;
    v1:=H.NewValue('BIO.FILE');
    v2:=ArcVector(Num(0),Num(255),Scalar('CHAR'));
    v3:=ArcVector(Num(0),Num(255),Scalar('CHAR'));
    v4:=Scalar('BOOLEAN');
    v15:=ArcVector(Num(0),Num(255),Scalar('CHAR'));
    v16:=Scalar('INTEGER');
    v17:=Scalar('INTEGER');
    v18:=Scalar('INTEGER');
    v110:=ArcVector(Num(0),Num(7),Scalar('CHAR'));
    v111:=H.NewValue('BIO.PATHs');
    if ArcBinary('<',Builtin('HIGH',[H.Lookup('tskArgs.words')]),Num(0)).V.Truth then begin
      Builtin('HALT',[]);
    end;
    v4.V.Put(ArcUnary('NOT',H.Call('tskArgs.flag',[TextValue(#45),TextValue(#120)])));
    if H.Call('tskArgs.flag',[TextValue(#45),TextValue(#114)]).V.Truth then begin
      H.Call('BIO.get_paths',[v111,H.Lookup('tskEnv.ref')]);
      v110.V.Put(TextValue(#114#101#102));
    end
    else begin
      H.Call('BIO.get_paths',[v111,H.Lookup('tskEnv.sym')]);
      v110.V.Put(TextValue(#115#121#109));
    end;
    H.Call('Strings.print',[v2,TextValue(#37#115#46#37#115),H.Lookup('tskArgs.words').V.Item(Num(0).V.N),v110]);
    H.Call('BIO.check_io',[Bool(True)]);
    H.Call('BIO.lookup',[v111,v1,v2,TextValue(#114)]);
    if ArcUnary('NOT',H.Lookup('BIO.done')).V.Truth then begin
      H.Call('StdIO.perror',[H.Lookup('BIO.error'),TextValue(#37#115#32#37#37#115#92#110),v2]);
      Builtin('HALT',[]);
    end;
    p108([]);
    H.Call('BIO.close',[v1]);
    if ArcUnary('NOT',H.Lookup('BIO.done')).V.Truth then begin
      H.Call('StdIO.perror',[H.Lookup('BIO.error'),TextValue(#37#115#32#37#37#115#92#110),v2]);
    end;
    if Entry='g' then Exit(p5(Args));
    if Entry='g2' then Exit(p7(Args));
    if Entry='g4' then Exit(p8(Args));
    if Entry='gX' then Exit(p9(Args));
    if Entry='gName' then Exit(p11(Args));
    if Entry='initVis' then Exit(p19(Args));
    if Entry='pr' then Exit(p20(Args));
    if Entry='nl' then Exit(p23(Args));
    if Entry='WriteTime' then Exit(p24(Args));
    if Entry='ws' then Exit(p33(Args));
    if Entry='tag' then Exit(p35(Args));
    if Entry='atr' then Exit(p37(Args));
    if Entry='t' then Exit(p39(Args));
    if Entry='type' then Exit(p42(Args));
    if Entry='base' then Exit(p43(Args));
    if Entry='skip_to' then Exit(p44(Args));
    if Entry='vname' then Exit(p49(Args));
    if Entry='vX' then Exit(p50(Args));
    if Entry='typetag' then Exit(p52(Args));
    if Entry='importno' then Exit(p54(Args));
    if Entry='id' then Exit(p55(Args));
    if Entry='vis_args' then Exit(p56(Args));
    if Entry='show_val' then Exit(p61(Args));
    if Entry='skip' then Exit(p64(Args));
    if Entry='access_val' then Exit(p67(Args));
    if Entry='access_range' then Exit(p70(Args));
    if Entry='access_proc' then Exit(p73(Args));
    if Entry='access_import' then Exit(p76(Args));
    if Entry='access_cu' then Exit(p79(Args));
    if Entry='import' then Exit(p85(Args));
    if Entry='header' then Exit(p91(Args));
    if Entry='vKind' then Exit(p96(Args));
    if Entry='scan' then Exit(p103(Args));
    if Entry='vis_sym' then Exit(p108(Args));
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['BIO.FILE']);
  H.Require(['BIO.PATHs']);
  H.Require(['BIO.check_io']);
  H.Require(['BIO.close']);
  H.Require(['BIO.done']);
  H.Require(['BIO.error']);
  H.Require(['BIO.get']);
  H.Require(['BIO.get_paths']);
  H.Require(['BIO.getch']);
  H.Require(['BIO.lookup']);
  H.Require(['BIO.seek']);
  H.Require(['StdIO.perror']);
  H.Require(['StdIO.print']);
  H.Require(['Strings.image']);
  H.Require(['Strings.len']);
  H.Require(['Strings.print']);
  H.Require(['Time.unpack']);
  H.Require(['coSym.MAGIC']);
  H.Require(['coSym.VERSION']);
  H.Require(['coSym.addr']);
  H.Require(['coSym.array']);
  H.Require(['coSym.atrs']);
  H.Require(['coSym.bitset']);
  H.Require(['coSym.bool']);
  H.Require(['coSym.char']);
  H.Require(['coSym.const']);
  H.Require(['coSym.def']);
  H.Require(['coSym.dynarr']);
  H.Require(['coSym.end_CU']);
  H.Require(['coSym.endmodule']);
  H.Require(['coSym.endproc']);
  H.Require(['coSym.enum']);
  H.Require(['coSym.enumtype']);
  H.Require(['coSym.eosf']);
  H.Require(['coSym.field']);
  H.Require(['coSym.functype']);
  H.Require(['coSym.header']);
  H.Require(['coSym.hidden']);
  H.Require(['coSym.imp']);
  H.Require(['coSym.import']);
  H.Require(['coSym.int']);
  H.Require(['coSym.linkage']);
  H.Require(['coSym.module']);
  H.Require(['coSym.nan']);
  H.Require(['coSym.openarr']);
  H.Require(['coSym.packed']);
  H.Require(['coSym.parm']);
  H.Require(['coSym.pointer']);
  H.Require(['coSym.proc']);
  H.Require(['coSym.proctype']);
  H.Require(['coSym.prog']);
  H.Require(['coSym.range']);
  H.Require(['coSym.readonly']);
  H.Require(['coSym.real']);
  H.Require(['coSym.record']);
  H.Require(['coSym.seqparam']);
  H.Require(['coSym.set']);
  H.Require(['coSym.type']);
  H.Require(['coSym.var']);
  H.Require(['coSym.varparam']);
  H.Require(['coSym.word']);
  H.Require(['coSym.xpos']);
  H.Require(['krSym.access']);
  H.Require(['krSym.access_cu']);
  H.Require(['krSym.access_import']);
  H.Require(['krSym.access_proc']);
  H.Require(['krSym.am_G']);
  H.Require(['krSym.am_L']);
  H.Require(['krSym.am_STR']);
  H.Require(['krSym.am_aG']);
  H.Require(['krSym.am_aL']);
  H.Require(['krSym.am_adr']);
  H.Require(['krSym.am_imm']);
  H.Require(['sk.BITS']);
  H.Require(['sk.STORAGE.DISPOSE.Heap.DISPOSE']);
  H.Require(['sk.STORAGE.NEW.Heap.NEW']);
  H.Require(['tskArgs.flag']);
  H.Require(['tskArgs.words']);
  H.Require(['tskEnv.ref']);
  H.Require(['tskEnv.sym']);
  Result:=Main([]);
end;
end.

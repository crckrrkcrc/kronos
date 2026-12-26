unit TTwsCMlrm;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
implementation
uses ExArchive,ExKronos;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { TTwsCMlrm }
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
    v12: ICell;
    v13: ICell;
    v57: ICell;
    v58: ICell;
    v59: ICell;
    v60: ICell;
    v61: ICell;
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
    v75: ICell;
    v76: ICell;
    v77: ICell;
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
    v146: ICell;
    v147: ICell;
    v148: ICell;
    v149: ICell;
    function p14(const A: array of ICell): ICell; { tt_reset }
    var
      tmp18: ICell;
      function p15(const A: array of ICell): ICell; { set }
      var
        v16: ICell;
        v17: ICell;
      begin
        Result:=nil;
        CheckCount(A,2);
        v16:=A[0];
        v17:=A[1].V.Clone;
        v16.V.Item(Num(0).V.N).V.Put(v17.V.Item(Num(0).V.N));
        v16.V.Item(Num(1).V.N).V.Put(v17.V.Item(Num(1).V.N));
        v16.V.Item(Num(2).V.N).V.Put(v17.V.Item(Num(2).V.N));
      end;
    begin
      Result:=nil;
      CheckCount(A,0);
      H.Call('lowLevel.zero',[v8]);
      tmp18:=v8;
      H.Call('KTVcm.RESET',[]);
      ArcField(H,[tmp18],'type','TTwsCMlrm.type').V.Put(Num(481));
      ArcField(H,[tmp18],'hbar','TTwsCMlrm.hbar').V.Put(v3);
      p15([ArcField(H,[tmp18],'bars','TTwsCMlrm.bars').V.Item(Num(0).V.N),v5]);
      ArcField(H,[tmp18],'lines','TTwsCMlrm.lines').V.Put(H.Lookup('KTVcm.lines'));
      ArcField(H,[tmp18],'vbar','TTwsCMlrm.vbar').V.Put(v4);
      p15([ArcField(H,[tmp18],'bars','TTwsCMlrm.bars').V.Item(Num(1).V.N),v6]);
      ArcField(H,[tmp18],'columns','TTwsCMlrm.columns').V.Put(H.Lookup('KTVcm.columns'));
      p15([ArcField(H,[tmp18],'bars','TTwsCMlrm.bars').V.Item(Num(2).V.N),v7]);
      ArcField(H,[tmp18],'min_color','TTwsCMlrm.min_color').V.Put(H.Lookup('KTVcm.gmin'));
      ArcField(H,[tmp18],'max_color','TTwsCMlrm.max_color').V.Put(H.Lookup('KTVcm.gmax'));
      H.Call('KTVcm.set_reverse',[Num(0)]);
      H.Call('KTVcm.set_color',[Num(0)]);
      ArcField(H,[tmp18],'color','TTwsCMlrm.color').V.Put(H.Lookup('KTVcm.color'));
      ArcField(H,[tmp18],'back','TTwsCMlrm.back').V.Put(H.Lookup('KTVcm.gmin'));
      ArcField(H,[tmp18],'fonts','TTwsCMlrm.fonts').V.Put(Num(1));
      ArcField(H,[tmp18],'screens','TTwsCMlrm.screens').V.Put(Num(1));
      ArcField(H,[tmp18],'cursor','TTwsCMlrm.cursor').V.Put(Num(1));
      ArcField(H,[tmp18],'awp','TTwsCMlrm.awp').V.Put(Num(1));
    end;
    function p19(const A: array of ICell): ICell; { ttcontrol }
    var
      v20: ICell;
      v21: ICell;
      v40: ICell;
      v41: ICell;
      v42: ICell;
      v43: ICell;
      v44: ICell;
      v45: ICell;
      tmp46: ICell;
      tmp47: ICell;
      function p22(const A: array of ICell): ICell; { ss }
      var
        v23: ICell;
        v24: ICell;
      begin
        Result:=nil;
        CheckCount(A,2);
        v23:=A[0].V.Clone;
        v24:=A[1];
        v23.V.Put(p19([v23,v24]));
      end;
      function p25(const A: array of ICell): ICell; { tt_restore }
      var
        v26: ICell;
        tmp31: ICell;
        function p27(const A: array of ICell): ICell; { set }
        var
          v28: ICell;
          v29: ICell;
          v30: ICell;
        begin
          Result:=nil;
          CheckCount(A,3);
          v28:=A[0].V.Clone;
          v29:=A[1].V.Clone;
          v30:=A[2].V.Clone;
          if ArcBinary('#',v29,v30).V.Truth then begin
            p22([v28,SequenceOf([v30])]);
          end;
        end;
      begin
        Result:=nil;
        CheckCount(A,1);
        v26:=A[0].V.Clone;
        tmp31:=v8;
        p27([H.Lookup('defTerminal._background'),ArcField(H,[tmp31],'back','TTwsCMlrm.back'),v26.V.Field('back')]);
        p27([H.Lookup('defTerminal._color'),ArcField(H,[tmp31],'color','TTwsCMlrm.color'),v26.V.Field('color')]);
        p27([H.Lookup('defTerminal._font'),ArcField(H,[tmp31],'font','TTwsCMlrm.font'),v26.V.Field('font')]);
        p27([H.Lookup('defTerminal._cursor'),ArcField(H,[tmp31],'cursor','TTwsCMlrm.cursor'),v26.V.Field('cursor')]);
        p27([H.Lookup('defTerminal._reverse'),ArcField(H,[tmp31],'reverse','TTwsCMlrm.reverse'),v26.V.Field('reverse')]);
        p27([H.Lookup('defTerminal._underline'),ArcField(H,[tmp31],'underline','TTwsCMlrm.underline'),v26.V.Field('underline')]);
        p27([H.Lookup('defTerminal._autowrap'),ArcField(H,[tmp31],'awp','TTwsCMlrm.awp'),v26.V.Field('awp')]);
        p27([H.Lookup('defTerminal._raw'),ArcField(H,[tmp31],'raw','TTwsCMlrm.raw'),v26.V.Field('raw')]);
        p27([H.Lookup('defTerminal._smooth_scroll'),ArcField(H,[tmp31],'smooth','TTwsCMlrm.smooth'),v26.V.Field('smooth')]);
        p27([H.Lookup('defTerminal._blinking'),ArcField(H,[tmp31],'blinking','TTwsCMlrm.blinking'),v26.V.Field('blinking')]);
        p27([H.Lookup('defTerminal._cinter'),ArcField(H,[tmp31],'cinter','TTwsCMlrm.cinter'),v26.V.Field('cinter')]);
        Exit(H.Lookup('defErrors.ok').V.Clone);
      end;
      function p32(const A: array of ICell): ICell; { Repeat }
      var
        v33: ICell;
        v34: ICell;
        v35: ICell;
        v36: ICell;
        v37: ICell;
        tmp38: Integer;
        tmp39: Integer;
      begin
        Result:=nil;
        CheckCount(A,2);
        v33:=A[0].V.Clone;
        v34:=A[1].V.Clone;
        v35:=Scalar('INTEGER');
        v36:=Scalar('INTEGER');
        v37:=ArcVector(Num(0),Num(79),Scalar('CHAR'));
        v35.V.Put(Builtin('BYTES',[v37]));
        if ArcBinary('>=',v35,v34).V.Truth then begin
          v35.V.Put(v34);
        end;
        v36.V.Put(Num(0));
        tmp38 := ArcBinary('-',v35,Num(1)).V.N;
        tmp39 := Num(1).V.N;
        while InLoop(v36,tmp38,tmp39) do begin
          ExCheckpoint;
          v37.V.Item(v36.V.N).V.Put(v33);
          Advance(v36,tmp39);
        end;
        while True do begin
          ExCheckpoint;
          v35.V.Put(Builtin('BYTES',[v37]));
          if ArcBinary('>=',v35,v34).V.Truth then begin
            v35.V.Put(v34);
          end;
          H.Call('KTVcm.write',[v37,Num(0),v35]);
          Builtin('DEC',[v34,v35]);
          if ArcBinary('=',v34,Num(0)).V.Truth then begin
            Break;
          end;
        end;
        Exit(H.Lookup('defErrors.ok').V.Clone);
      end;
    begin
      Result:=nil;
      CheckCount(A,2);
      v20:=A[0].V.Clone;
      v21:=A[1].V.Clone;
      v40:=Scalar('INTEGER');
      v41:=Scalar('ADDRESS');
      v42:=Scalar('ADDRESS');
      v43:=Scalar('INTEGER');
      v44:=Scalar('INTEGER');
      v45:=Scalar('ADDRESS');
      v43.V.Put(ArcUnary('-',Num(1)));
      v44.V.Put(ArcUnary('-',Num(1)));
      if ArcBinary('>=',Builtin('HIGH',[v21]),Num(0)).V.Truth then begin
        v43.V.Put(v21.V.Item(Num(0).V.N));
      end;
      v40.V.Put(v43);
      if ArcBinary('>=',Builtin('HIGH',[v21]),Num(1)).V.Truth then begin
        v44.V.Put(v21.V.Item(Num(1).V.N));
      end;
      tmp46:=v8;
      tmp47 := v20.V.Clone;
      if Matches(tmp47,H.Lookup('defTerminal._info'),nil) then begin
        if ArcBinary('<=',v40,Num(0)).V.Truth then begin
          Exit(H.Lookup('defErrors.bad_parm').V.Clone);
        end;
        v41.V.Put(v40);
        v45.V.Put(v41);
        StoreValue(v45.V.Deref,Builtin('ADR',[v8]));
        Exit(v1.V.Clone);
      end else
      if Matches(tmp47,H.Lookup('defTerminal._reset'),nil) then begin
        p14([]);
        Exit(v1.V.Clone);
      end else
      if Matches(tmp47,H.Lookup('defTerminal._restore'),nil) then begin
        if ArcBinary('<=',v40,Num(0)).V.Truth then begin
          Exit(H.Lookup('defErrors.bad_parm').V.Clone);
        end;
        v41.V.Put(v40);
        v42.V.Put(v41);
        Exit(p25([v42.V.Deref]).V.Clone);
      end else
      if Matches(tmp47,H.Lookup('defTerminal._raw'),nil) then begin
        if ArcBinary('<=',v40,Num(0)).V.Truth then begin
          ArcField(H,[tmp46],'raw','TTwsCMlrm.raw').V.Put(Num(0));
        end
        else begin
          ArcField(H,[tmp46],'raw','TTwsCMlrm.raw').V.Put(Num(1));
        end;
      end else
      if Matches(tmp47,H.Lookup('defTerminal._up'),nil) then begin
        H.Call('KTVcm.set_lc',[ArcBinary('-',H.Lookup('KTVcm.ln'),v40),H.Lookup('KTVcm.cl')]);
      end else
      if Matches(tmp47,H.Lookup('defTerminal._down'),nil) then begin
        H.Call('KTVcm.set_lc',[ArcBinary('+',H.Lookup('KTVcm.ln'),v40),H.Lookup('KTVcm.cl')]);
      end else
      if Matches(tmp47,H.Lookup('defTerminal._right'),nil) then begin
        H.Call('KTVcm.set_lc',[H.Lookup('KTVcm.ln'),ArcBinary('+',H.Lookup('KTVcm.cl'),v40)]);
      end else
      if Matches(tmp47,H.Lookup('defTerminal._left'),nil) then begin
        H.Call('KTVcm.set_lc',[H.Lookup('KTVcm.ln'),ArcBinary('-',H.Lookup('KTVcm.cl'),v40)]);
      end else
      if Matches(tmp47,H.Lookup('defTerminal._home'),nil) then begin
        H.Call('KTVcm.set_lc',[Num(0),Num(0)]);
      end else
      if Matches(tmp47,H.Lookup('defTerminal._bottom'),nil) then begin
        H.Call('KTVcm.set_lc',[ArcBinary('-',H.Lookup('KTVcm.lines'),Num(1)),Num(0)]);
      end else
      if Matches(tmp47,H.Lookup('defTerminal._repeat'),nil) then begin
        Exit(p32([CastTo(Scalar('CHAR'),v43),v44]).V.Clone);
      end else
      if Matches(tmp47,H.Lookup('defTerminal._erase'),nil) then begin
        H.Call('KTVcm.erase',[v40]);
      end else
      if Matches(tmp47,H.Lookup('defTerminal._erase_line'),nil) then begin
        H.Call('KTVcm.eraln',[v40]);
      end else
      if Matches(tmp47,H.Lookup('defTerminal._erase_chars'),nil) then begin
        H.Call('KTVcm.erach',[v40]);
      end else
      if Matches(tmp47,H.Lookup('defTerminal._set_pos'),nil) then begin
        H.Call('KTVcm.set_lc',[v43,v44]);
      end else
      if Matches(tmp47,H.Lookup('defTerminal._roll_up'),nil) then begin
        H.Call('KTVcm.set_lc',[ArcBinary('-',H.Lookup('KTVcm.lines'),Num(1)),Num(0)]);
        H.Call('KTVcm.scrollup',[v40]);
      end else
      if Matches(tmp47,H.Lookup('defTerminal._roll_down'),nil) then begin
        H.Call('KTVcm.set_lc',[Num(0),Num(0)]);
        H.Call('KTVcm.scrolldw',[v40]);
      end else
      if Matches(tmp47,H.Lookup('defTerminal._scroll_up'),nil) then begin
        H.Call('KTVcm.scrollup',[v40]);
      end else
      if Matches(tmp47,H.Lookup('defTerminal._scroll_down'),nil) then begin
        H.Call('KTVcm.scrolldw',[v40]);
      end else
      if Matches(tmp47,H.Lookup('defTerminal._ins_char'),nil) then begin
        H.Call('KTVcm.insch',[v40]);
      end else
      if Matches(tmp47,H.Lookup('defTerminal._del_char'),nil) then begin
        H.Call('KTVcm.delch',[v40]);
      end else
      if Matches(tmp47,H.Lookup('defTerminal._ins_line'),nil) then begin
        H.Call('KTVcm.insln',[v40]);
      end else
      if Matches(tmp47,H.Lookup('defTerminal._del_line'),nil) then begin
        H.Call('KTVcm.delln',[v40]);
      end else
      if Matches(tmp47,H.Lookup('defTerminal._cursor'),nil) then begin
        if ArcBinary('<=',v40,Num(0)).V.Truth then begin
          v40.V.Put(Num(0));
        end
        else begin
          v40.V.Put(Num(1));
        end;
        if ArcBinary('=',ArcField(H,[tmp46],'cursor','TTwsCMlrm.cursor'),v40).V.Truth then begin
          Exit(v1.V.Clone);
        end;
        H.Call('KTVcm.toggle_carret',[]);
        if H.Lookup('KTVcm.car').V.Truth then begin
          ArcField(H,[tmp46],'cursor','TTwsCMlrm.cursor').V.Put(Num(1));
        end
        else begin
          ArcField(H,[tmp46],'cursor','TTwsCMlrm.cursor').V.Put(Num(0));
        end;
      end else
      if Matches(tmp47,H.Lookup('defTerminal._reverse'),nil) or Matches(tmp47,H.Lookup('defTerminal._something'),nil) then begin
        if ArcBinary('<=',v40,Num(0)).V.Truth then begin
          v40.V.Put(Num(0));
        end
        else begin
          v40.V.Put(Num(1));
        end;
        if ArcBinary('=',v40,ArcField(H,[tmp46],'reverse','TTwsCMlrm.reverse')).V.Truth then begin
          Exit(v1.V.Clone);
        end;
        H.Call('KTVcm.set_reverse',[v40]);
        if H.Lookup('KTVcm.reverse').V.Truth then begin
          ArcField(H,[tmp46],'reverse','TTwsCMlrm.reverse').V.Put(Num(1));
        end
        else begin
          ArcField(H,[tmp46],'reverse','TTwsCMlrm.reverse').V.Put(Num(0));
        end;
      end else
      if Matches(tmp47,H.Lookup('defTerminal._underline'),nil) then begin
        if ArcBinary('<=',v40,Num(0)).V.Truth then begin
          v40.V.Put(Num(0));
        end
        else begin
          v40.V.Put(Num(1));
        end;
        H.Lookup('KTVcm.undl').V.Put(ArcBinary('=',v40,Num(1)));
        ArcField(H,[tmp46],'underline','TTwsCMlrm.underline').V.Put(v40);
      end else
      if Matches(tmp47,H.Lookup('defTerminal._color'),nil) then begin
        if ArcBinary('=',v40,ArcField(H,[tmp46],'color','TTwsCMlrm.color')).V.Truth then begin
          Exit(v1.V.Clone);
        end;
        H.Call('KTVcm.set_color',[v40]);
        ArcField(H,[tmp46],'color','TTwsCMlrm.color').V.Put(H.Lookup('KTVcm.color'));
      end else
      if Matches(tmp47,H.Lookup('defTerminal._background'),nil) then begin
        Exit(H.Lookup('defErrors.inv_op').V.Clone);
      end else
      if Matches(tmp47,H.Lookup('defTerminal._font'),nil) then begin
        Exit(H.Lookup('defErrors.inv_op').V.Clone);
      end else
      if Matches(tmp47,H.Lookup('defTerminal._autowrap'),nil) then begin
        if ArcBinary('<=',v40,Num(0)).V.Truth then begin
          v40.V.Put(Num(0));
        end
        else begin
          v40.V.Put(Num(1));
        end;
        H.Lookup('KTVcm.awp').V.Put(ArcBinary('=',v40,Num(1)));
        ArcField(H,[tmp46],'awp','TTwsCMlrm.awp').V.Put(v40);
      end else
      if Matches(tmp47,H.Lookup('defTerminal._blinking'),nil) then begin
        Exit(H.Lookup('defErrors.inv_op').V.Clone);
      end else
      if Matches(tmp47,H.Lookup('defTerminal._screen'),nil) then begin
        Exit(H.Lookup('defErrors.inv_op').V.Clone);
      end else
      if Matches(tmp47,H.Lookup('defTerminal._smooth_scroll'),nil) then begin
        Exit(H.Lookup('defErrors.inv_op').V.Clone);
      end else
      begin
        Exit(H.Lookup('defErrors.inv_op').V.Clone);
      end;
      Exit(v1.V.Clone);
    end;
    function p48(const A: array of ICell): ICell; { tt_doio }
    var
      v49: ICell;
      v50: ICell;
      v51: ICell;
      tmp52: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v49:=A[0];
      v50:=Scalar('STRING');
      v51:=ArcVector(Num(0),Num(-1),Scalar('WORD'));
      v49.V.Field('res').V.Put(v1);
      tmp52 := ArcBinary('MOD',v49.V.Field('op'),Num(256)).V.Clone;
      if Matches(tmp52,H.Lookup('defRequest.CONTROL'),nil) then begin
        StoreValue(v51.V.Deref.V.Field('ADR'),v49.V.Field('buf'));
        StoreValue(v51.V.Deref.V.Field('HIGH'),ArcBinary('-',v49.V.Field('len'),Num(1)));
        v49.V.Field('res').V.Put(p19([ArcBinary('DIV',v49.V.Field('op'),Num(256)),v51]));
      end else
      if Matches(tmp52,H.Lookup('defRequest.POWER_OFF'),nil) then begin
        H.Call('KTVcm.final',[]);
      end else
      if Matches(tmp52,H.Lookup('defRequest.GET_SPEC'),nil) then begin
        v49.V.Field('baud').V.Put(Num(0));
        v49.V.Field('xon').V.Put(Character(0));
        v49.V.Field('xoff').V.Put(Character(0));
        v49.V.Field('smode').V.Put(Scalar('BITSET'));
      end else
      if Matches(tmp52,H.Lookup('defRequest.WRITE'),nil) then begin
        if v12.V.Truth then begin
          v49.V.Field('res').V.Put(H.Call('osKernel.wait_del',[ArcUnary('-',Num(1)),v13]));
        end;
        if ArcBinary('=',v49.V.Field('res'),v1).V.Truth then begin
          StoreValue(v50.V.Deref.V.Field('ADR'),v49.V.Field('buf'));
          StoreValue(v50.V.Deref.V.Field('HIGH'),ArcBinary('-',ArcBinary('+',v49.V.Field('pos'),v49.V.Field('len')),Num(1)));
          H.Call('KTVcm.write',[v50,v49.V.Field('pos'),v49.V.Field('len')]);
          Builtin('INC',[v49.V.Field('pos'),v49.V.Field('len')]);
        end
        else begin
          v49.V.Field('res').V.Put(H.Lookup('defErrors.ipted_op'));
        end;
      end else
      begin
        v49.V.Field('res').V.Put(H.Lookup('defErrors.inv_op'));
      end;
    end;
    function p53(const A: array of ICell): ICell; { break0 }
    var
      v54: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v54:=A[0].V.Clone;
    end;
    function p55(const A: array of ICell): ICell; { break }
    var
      v56: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v56:=A[0].V.Clone;
      if ArcBinary('#',v9.V.Field('breakon'),Num(0)).V.Truth then begin
        v9.V.Field('ubrk').V.Invoke([v56]).V.Invoke([]);
      end;
    end;
    function p90(const A: array of ICell): ICell; { repeat_key }
    begin
      Result:=nil;
      CheckCount(A,0);
      if ArcBinary('=',v87,Character(0)).V.Truth then begin
        Exit;
      end;
      if ArcBinary('<',H.Lookup('osKernel.timer'),v89).V.Truth then begin
        Exit;
      end;
      H.Call('SIOcm.put',[CastTo(Scalar('BITSET'),v87)]);
      v89.V.Put(ArcBinary('+',H.Lookup('osKernel.timer'),Num(3)));
    end;
    function p91(const A: array of ICell): ICell; { set_trt }
    var
      v92: ICell;
      function p93(const A: array of ICell): ICell; { high }
      var
        v94: ICell;
      begin
        Result:=nil;
        CheckCount(A,1);
        v94:=A[0].V.Clone;
        Result:=H.Call('TTwsCMlrm.CODE.high.e3b0c44298',A);
      end;
      function p95(const A: array of ICell): ICell; { adr }
      begin
        Result:=nil;
        CheckCount(A,0);
        Result:=H.Call('TTwsCMlrm.CODE.adr.e3b0c44298',A);
      end;
    begin
      Result:=nil;
      CheckCount(A,1);
      v92:=A[0].V.Clone;
      v85.V.Put(p93([v92]));
      v84.V.Put(p95([]));
    end;
    function p96(const A: array of ICell): ICell; { change_trt }
    begin
      Result:=nil;
      CheckCount(A,0);
      if ArcBinary('#',v9.V.Field('foreign'),Num(0)).V.Truth then begin
        if ArcBinary('=',ArcBinary('*',v83,AddRange(AddRange(AddRange(Scalar('BITSET'),v60,nil),v58,nil),v62,nil)),AddRange(AddRange(Scalar('BITSET'),v60,nil),v62,nil)).V.Truth then begin
          p91([v82]);
        end
        else
        if ArcBinary('=',ArcBinary('*',v83,AddRange(AddRange(AddRange(Scalar('BITSET'),v60,nil),v58,nil),v62,nil)),AddRange(AddRange(Scalar('BITSET'),v58,nil),v62,nil)).V.Truth then begin
          p91([v82]);
        end
        else
        if ArcBinary('#',ArcBinary('*',v83,AddRange(Scalar('BITSET'),v62,nil)),Scalar('BITSET')).V.Truth then begin
          p91([v81]);
        end
        else
        if ArcBinary('#',ArcBinary('*',v83,AddRange(AddRange(Scalar('BITSET'),v60,nil),v58,nil)),Scalar('BITSET')).V.Truth then begin
          p91([v80]);
        end
        else begin
          p91([v79]);
        end;
      end
      else begin
        if ArcBinary('=',ArcBinary('*',v83,AddRange(AddRange(AddRange(Scalar('BITSET'),v60,nil),v58,nil),v62,nil)),AddRange(AddRange(Scalar('BITSET'),v60,nil),v62,nil)).V.Truth then begin
          p91([v78]);
        end
        else
        if ArcBinary('=',ArcBinary('*',v83,AddRange(AddRange(AddRange(Scalar('BITSET'),v60,nil),v58,nil),v62,nil)),AddRange(AddRange(Scalar('BITSET'),v58,nil),v62,nil)).V.Truth then begin
          p91([v78]);
        end
        else
        if ArcBinary('#',ArcBinary('*',v83,AddRange(Scalar('BITSET'),v62,nil)),Scalar('BITSET')).V.Truth then begin
          p91([v77]);
        end
        else
        if ArcBinary('#',ArcBinary('*',v83,AddRange(AddRange(Scalar('BITSET'),v60,nil),v58,nil)),Scalar('BITSET')).V.Truth then begin
          p91([v76]);
        end
        else begin
          p91([v75]);
        end;
      end;
    end;
    function p97(const A: array of ICell): ICell; { press }
    var
      v98: ICell;
      v99: ICell;
      tmp100: ICell;
      tmp101: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v98:=A[0].V.Clone;
      v99:=Scalar('INTEGER');
      v99.V.Put(Builtin('ORD',[v73.V.Item(Builtin('ORD',[v98]).V.N)]));
      if Bool(ArcBinary('>=',v99,Num(32)).V.Truth or ArcBinary('IN',v99,v83).V.Truth).V.Truth then begin
        Exit;
      end;
      tmp100:=v9;
      tmp101 := v99.V.Clone;
      if Matches(tmp101,v68,nil) then begin
        v12.V.Put(Bool(True));
      end else
      if Matches(tmp101,v66,nil) then begin
        v86.V.Put(ArcUnary('NOT',v86));
      end else
      if Matches(tmp101,v64,nil) then begin
        ArcField(H,[tmp100],'caps','TTwsCMlrm.caps').V.Put(ArcBinary('-',Num(1),ArcField(H,[tmp100],'caps','TTwsCMlrm.caps')));
      end else
      if Matches(tmp101,v60,nil) then begin
        if ArcBinary('#',ArcBinary('*',v83,AddRange(Scalar('BITSET'),v58,nil)),Scalar('BITSET')).V.Truth then begin
          ArcField(H,[tmp100],'foreign','TTwsCMlrm.foreign').V.Put(Num(1));
          H.Call('SIOcm.put',[CastTo(Scalar('BITSET'),Character(14))]);
        end;
      end else
      if Matches(tmp101,v58,nil) then begin
        if ArcBinary('#',ArcBinary('*',v83,AddRange(Scalar('BITSET'),v60,nil)),Scalar('BITSET')).V.Truth then begin
          ArcField(H,[tmp100],'foreign','TTwsCMlrm.foreign').V.Put(Num(0));
          H.Call('SIOcm.put',[CastTo(Scalar('BITSET'),Character(15))]);
        end;
      end else
      if Matches(tmp101,v72,nil) then begin
        ArcField(H,[tmp100],'foreign','TTwsCMlrm.foreign').V.Put(ArcBinary('-',Num(1),ArcField(H,[tmp100],'foreign','TTwsCMlrm.foreign')));
        if ArcBinary('#',ArcField(H,[tmp100],'foreign','TTwsCMlrm.foreign'),Num(0)).V.Truth then begin
          H.Call('SIOcm.put',[CastTo(Scalar('BITSET'),Character(14))]);
        end
        else begin
          H.Call('SIOcm.put',[CastTo(Scalar('BITSET'),Character(15))]);
        end;
      end else
      begin
      end;
      Builtin('INCL',[v83,v99]);
      p96([]);
    end;
    function p102(const A: array of ICell): ICell; { unstop }
    begin
      Result:=nil;
      CheckCount(A,0);
      if v12.V.Truth then begin
        H.Call('osKernel.send',[v13]);
        v12.V.Put(Bool(False));
      end;
    end;
    function p103(const A: array of ICell): ICell; { lost }
    begin
      Result:=nil;
      CheckCount(A,0);
      v83.V.Put(Scalar('BITSET'));
      v9.V.Field('caps').V.Put(Num(0));
      v9.V.Field('foreign').V.Put(Num(0));
      p91([v75]);
      p102([]);
    end;
    function p104(const A: array of ICell): ICell; { release }
    var
      v105: ICell;
      v106: ICell;
      v107: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v105:=A[0].V.Clone;
      v106:=Scalar('INTEGER');
      v107:=Scalar('CHAR');
      if ArcBinary('#',ArcBinary('-',v105,AddRange(Scalar('BITSET'),Num(0),Num(7))),Scalar('BITSET')).V.Truth then begin
        p103([]);
        Exit;
      end;
      v107.V.Put(CastTo(Scalar('CHAR'),ArcBinary('*',v105,AddRange(Scalar('BITSET'),Num(0),Num(6)))));
      if ArcBinary('>',Builtin('ORD',[v107]),Builtin('HIGH',[v73])).V.Truth then begin
        v87.V.Put(Character(0));
        Exit;
      end;
      v106.V.Put(Builtin('ORD',[v73.V.Item(Builtin('ORD',[v107]).V.N)]));
      if Bool(Bool(ArcBinary('=',v106,Num(0)).V.Truth or ArcBinary('>=',v106,Num(32)).V.Truth).V.Truth or ArcUnary('NOT',ArcBinary('IN',v106,v83)).V.Truth).V.Truth then begin
        Exit;
      end;
      Builtin('EXCL',[v83,v106]);
      if ArcBinary('=',v107,v67).V.Truth then begin
        p102([]);
      end;
      p96([]);
    end;
    function p108(const A: array of ICell): ICell; { translate_keyboard }
    var
      v109: ICell;
      v112: ICell;
      v113: ICell;
      tmp114: ICell;
      function p110(const A: array of ICell): ICell; { put_key }
      var
        v111: ICell;
      begin
        Result:=nil;
        CheckCount(A,1);
        v111:=A[0].V.Clone;
        H.Call('SIOcm.put',[v111]);
        v87.V.Put(CastTo(Scalar('CHAR'),v111));
        v88.V.Put(v109);
        v89.V.Put(ArcBinary('+',H.Lookup('osKernel.timer'),Num(30)));
      end;
    begin
      Result:=nil;
      CheckCount(A,0);
      v109:=Scalar('BITSET');
      v112:=Scalar('INTEGER');
      v113:=Scalar('CHAR');
      v109.V.Put(H.Call('SIOcm.get',[]));
      if ArcBinary('=',ArcBinary('-',v109,AddRange(Scalar('BITSET'),Num(7),nil)),CastTo(Scalar('BITSET'),Num(60))).V.Truth then begin
        v109.V.Put(ArcBinary('/',v109,AddRange(Scalar('BITSET'),Num(7),nil)));
      end;
      if ArcBinary('#',v9.V.Field('raw'),Num(0)).V.Truth then begin
        H.Call('SIOcm.put',[v109]);
        Exit;
      end;
      if ArcBinary('=',ArcBinary('-',v109,AddRange(Scalar('BITSET'),Num(0),Num(7))),Scalar('BITSET')).V.Truth then begin
        v113.V.Put(CastTo(Scalar('CHAR'),ArcBinary('*',v109,AddRange(Scalar('BITSET'),Num(0),Num(7)))));
      end
      else begin
        p103([]);
        v113.V.Put(CastTo(Scalar('CHAR'),ArcBinary('/',v88,AddRange(Scalar('BITSET'),Num(7),nil))));
      end;
      v112.V.Put(ArcBinary('MOD',Builtin('ORD',[v113]),Num(128)));
      if Bool(ArcBinary('<=',v112,Builtin('HIGH',[v73])).V.Truth and ArcBinary('#',v73.V.Item(v112.V.N),Character(0)).V.Truth).V.Truth then begin
        if ArcBinary('<',v113,Character(128)).V.Truth then begin
          p104([CastTo(Scalar('BITSET'),v112)]);
        end
        else begin
          p97([CastTo(Scalar('CHAR'),v112)]);
        end;
        Exit;
      end;
      if ArcBinary('=',ArcBinary('*',v109,AddRange(Scalar('BITSET'),Num(7),nil)),Scalar('BITSET')).V.Truth then begin
        v87.V.Put(Character(0));
        Exit;
      end;
      if ArcBinary('>',v112,v85).V.Truth then begin
        Exit;
      end;
      v113.V.Put(v84.V.Deref.V.Item(v112.V.N));
      if ArcBinary('=',v113,H.Lookup('defKeyboard.del')).V.Truth then begin
        if ArcBinary('#',ArcBinary('*',v83,AddRange(Scalar('BITSET'),v70,nil)),Scalar('BITSET')).V.Truth then begin
          p55([Num(1)]);
          H.Call('SIOcm.put',[CastTo(Scalar('BITSET'),Character(21))]);
          Exit;
        end;
        if ArcBinary('#',ArcBinary('*',v83,AddRange(Scalar('BITSET'),v62,nil)),Scalar('BITSET')).V.Truth then begin
          p55([Num(2)]);
          H.Call('SIOcm.put',[CastTo(Scalar('BITSET'),Character(24))]);
          Exit;
        end;
      end;
      if Bool(Bool(v86.V.Truth and ArcBinary('<=',v112,Builtin('HIGH',[v74])).V.Truth).V.Truth and ArcBinary('#',v74.V.Item(v112.V.N),Character(0)).V.Truth).V.Truth then begin
        p110([CastTo(Scalar('BITSET'),v74.V.Item(v112.V.N))]);
        Exit;
      end;
      if Bool(ArcBinary('<',v113,Character(32)).V.Truth or Bool(Bool(Bool(ArcBinary('#',ArcBinary('*',v83,AddRange(Scalar('BITSET'),v70,nil)),Scalar('BITSET')).V.Truth and ArcBinary('<=',v112,Builtin('HIGH',[v75])).V.Truth).V.Truth and ArcBinary('<=',Character(64),v75.V.Item(v112.V.N)).V.Truth).V.Truth and ArcBinary('<=',v75.V.Item(v112.V.N),Character(127)).V.Truth).V.Truth).V.Truth then begin
        v113.V.Put(CastTo(Scalar('CHAR'),ArcBinary('MOD',Builtin('ORD',[v75.V.Item(v112.V.N)]),Num(32))));
        tmp114 := v113.V.Clone;
        if Matches(tmp114,Character(3),nil) then begin
          p55([Num(0)]);
        end else
        if Matches(tmp114,Character(17),nil) then begin
          if v12.V.Truth then begin
            p102([]);
            Exit;
          end;
        end else
        if Matches(tmp114,Character(19),nil) then begin
          if ArcUnary('NOT',v12).V.Truth then begin
            v12.V.Put(Bool(True));
            Exit;
          end;
        end else
        if Matches(tmp114,Character(21),nil) then begin
          p55([Num(1)]);
        end else
        if Matches(tmp114,Character(24),nil) then begin
          p55([Num(2)]);
        end else
        begin
        end;
        H.Call('SIOcm.put',[CastTo(Scalar('BITSET'),v113)]);
        Exit;
      end;
      if ArcBinary('#',v9.V.Field('caps'),Num(0)).V.Truth then begin
        if Bool(ArcBinary('<=',TextValue(#97),v113).V.Truth and ArcBinary('<=',v113,TextValue(#122)).V.Truth).V.Truth then begin
          Builtin('DEC',[v113,Num(32)]);
          p110([CastTo(Scalar('BITSET'),v113)]);
          Exit;
        end;
        if Bool(ArcBinary('<=',Character(192),v113).V.Truth and ArcBinary('<=',v113,Character(255)).V.Truth).V.Truth then begin
          Builtin('INC',[v113,Num(32)]);
          p110([CastTo(Scalar('BITSET'),v113)]);
          Exit;
        end;
      end;
      p110([CastTo(Scalar('BITSET'),v113)]);
    end;
    function p115(const A: array of ICell): ICell; { kb_init_state }
    begin
      Result:=nil;
      CheckCount(A,0);
      v12.V.Put(Bool(False));
      H.Call('osKernel.ini_signal',[v13,H.Lookup('osKernel.break'),Num(0)]);
      v83.V.Put(Scalar('BITSET'));
      p91([v75]);
      v86.V.Put(Bool(False));
    end;
    function p116(const A: array of ICell): ICell; { kb_reset }
    var
      v117: ICell;
      tmp118: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v117:=H.NewValue('defKeyboard.BREAK');
      v117.V.Put(v9.V.Field('ubrk'));
      H.Call('lowLevel.zero',[v9]);
      v9.V.Field('ubrk').V.Put(v117);
      tmp118:=v9;
      ArcField(H,[tmp118],'type','TTwsCMlrm.type').V.Put(Num(2));
      ArcField(H,[tmp118],'fkeys','TTwsCMlrm.fkeys').V.Put(Num(14));
      ArcField(H,[tmp118],'breakon','TTwsCMlrm.breakon').V.Put(Num(1));
    end;
    function p119(const A: array of ICell): ICell; { kbcontrol }
    var
      v120: ICell;
      v121: ICell;
      v128: ICell;
      v129: ICell;
      v130: ICell;
      v131: ICell;
      v132: ICell;
      v133: ICell;
      tmp134: ICell;
      tmp135: ICell;
      function p122(const A: array of ICell): ICell; { ss }
      var
        v123: ICell;
        v124: ICell;
      begin
        Result:=nil;
        CheckCount(A,2);
        v123:=A[0].V.Clone;
        v124:=A[1];
        v123.V.Put(p119([v123,v124]));
      end;
      function p125(const A: array of ICell): ICell; { kb_restore }
      var
        v126: ICell;
        tmp127: ICell;
      begin
        Result:=nil;
        CheckCount(A,1);
        v126:=A[0].V.Clone;
        tmp127:=v126;
        if ArcBinary('#',v9.V.Field('ubrk'),ArcField(H,[tmp127],'ubrk','TTwsCMlrm.ubrk')).V.Truth then begin
          p122([H.Lookup('defKeyboard._ubreak'),SequenceOf([ArcField(H,[tmp127],'ubrk','TTwsCMlrm.ubrk')])]);
        end;
        if ArcBinary('#',v9.V.Field('breakon'),ArcField(H,[tmp127],'breakon','TTwsCMlrm.breakon')).V.Truth then begin
          p122([H.Lookup('defKeyboard._break'),SequenceOf([ArcField(H,[tmp127],'breakon','TTwsCMlrm.breakon')])]);
        end;
        if ArcBinary('#',v9.V.Field('foreign'),ArcField(H,[tmp127],'foreign','TTwsCMlrm.foreign')).V.Truth then begin
          p122([H.Lookup('defKeyboard._foreign'),SequenceOf([ArcField(H,[tmp127],'foreign','TTwsCMlrm.foreign')])]);
        end;
        if ArcBinary('#',v9.V.Field('caps'),ArcField(H,[tmp127],'caps','TTwsCMlrm.caps')).V.Truth then begin
          p122([H.Lookup('defKeyboard._caps'),SequenceOf([ArcField(H,[tmp127],'caps','TTwsCMlrm.caps')])]);
        end;
        if ArcBinary('#',v9.V.Field('shift'),ArcField(H,[tmp127],'shift','TTwsCMlrm.shift')).V.Truth then begin
          p122([H.Lookup('defKeyboard._shift'),SequenceOf([ArcField(H,[tmp127],'shift','TTwsCMlrm.shift')])]);
        end;
        if ArcBinary('#',v9.V.Field('raw'),ArcField(H,[tmp127],'raw','TTwsCMlrm.raw')).V.Truth then begin
          p122([H.Lookup('defKeyboard._raw'),SequenceOf([ArcField(H,[tmp127],'raw','TTwsCMlrm.raw')])]);
        end;
        if ArcBinary('#',v9.V.Field('autorep'),ArcField(H,[tmp127],'autorep','TTwsCMlrm.autorep')).V.Truth then begin
          p122([H.Lookup('defKeyboard._autorep'),SequenceOf([ArcField(H,[tmp127],'autorep','TTwsCMlrm.autorep')])]);
        end;
      end;
    begin
      Result:=nil;
      CheckCount(A,2);
      v120:=A[0].V.Clone;
      v121:=A[1].V.Clone;
      v128:=Scalar('INTEGER');
      v129:=Scalar('ADDRESS');
      v130:=Scalar('INTEGER');
      v131:=Scalar('INTEGER');
      v132:=Scalar('ADDRESS');
      v133:=Scalar('ADDRESS');
      v130.V.Put(ArcUnary('-',Num(1)));
      v131.V.Put(ArcUnary('-',Num(1)));
      if ArcBinary('>=',Builtin('HIGH',[v121]),Num(0)).V.Truth then begin
        v130.V.Put(v121.V.Item(Num(0).V.N));
      end;
      v128.V.Put(v130);
      if ArcBinary('>=',Builtin('HIGH',[v121]),Num(1)).V.Truth then begin
        v131.V.Put(v121.V.Item(Num(1).V.N));
      end;
      tmp134:=v9;
      tmp135 := v120.V.Clone;
      if Matches(tmp135,H.Lookup('defKeyboard._reset'),nil) then begin
        p116([]);
      end else
      if Matches(tmp135,H.Lookup('defKeyboard._info'),nil) then begin
        if ArcBinary('<=',v130,Num(0)).V.Truth then begin
          Exit(H.Lookup('defErrors.bad_parm').V.Clone);
        end;
        v129.V.Put(v121.V.Item(Num(0).V.N));
        v133.V.Put(v129);
        StoreValue(v133.V.Deref,Builtin('ADR',[v9]));
      end else
      if Matches(tmp135,H.Lookup('defKeyboard._restore'),nil) then begin
        if ArcBinary('<=',v130,Num(0)).V.Truth then begin
          Exit(H.Lookup('defErrors.bad_parm').V.Clone);
        end;
        v129.V.Put(v121.V.Item(Num(0).V.N));
        v132.V.Put(v129);
        p125([v132.V.Deref]);
      end else
      if Matches(tmp135,H.Lookup('defKeyboard._raw'),nil) then begin
        if ArcBinary('<=',v128,Num(0)).V.Truth then begin
          ArcField(H,[tmp134],'raw','TTwsCMlrm.raw').V.Put(Num(0));
        end
        else begin
          ArcField(H,[tmp134],'raw','TTwsCMlrm.raw').V.Put(Num(1));
        end;
      end else
      if Matches(tmp135,H.Lookup('defKeyboard._break'),nil) then begin
        if ArcBinary('<=',v128,Num(0)).V.Truth then begin
          ArcField(H,[tmp134],'breakon','TTwsCMlrm.breakon').V.Put(Num(0));
        end
        else begin
          ArcField(H,[tmp134],'breakon','TTwsCMlrm.breakon').V.Put(Num(1));
        end;
      end else
      if Matches(tmp135,H.Lookup('defKeyboard._ubreak'),nil) then begin
        if ArcBinary('>',v128,Num(0)).V.Truth then begin
          ArcField(H,[tmp134],'ubrk','TTwsCMlrm.ubrk').V.Put(H.Call('defKeyboard.BREAK',[v128]));
        end;
      end else
      if Matches(tmp135,H.Lookup('defKeyboard._bell_fd'),nil) then begin
      end else
      if Matches(tmp135,H.Lookup('defKeyboard._bell'),nil) then begin
      end else
      if Matches(tmp135,H.Lookup('defKeyboard._foreign'),nil) then begin
        if ArcBinary('<=',v130,Num(0)).V.Truth then begin
          ArcField(H,[tmp134],'foreign','TTwsCMlrm.foreign').V.Put(Num(0));
        end
        else begin
          ArcField(H,[tmp134],'foreign','TTwsCMlrm.foreign').V.Put(Num(1));
        end;
      end else
      if Matches(tmp135,H.Lookup('defKeyboard._shift'),nil) then begin
        if ArcBinary('<=',v130,Num(0)).V.Truth then begin
          ArcField(H,[tmp134],'shift','TTwsCMlrm.shift').V.Put(Num(0));
        end
        else begin
          ArcField(H,[tmp134],'shift','TTwsCMlrm.shift').V.Put(Num(1));
        end;
      end else
      if Matches(tmp135,H.Lookup('defKeyboard._caps'),nil) then begin
        if ArcBinary('<=',v130,Num(0)).V.Truth then begin
          ArcField(H,[tmp134],'caps','TTwsCMlrm.caps').V.Put(Num(0));
        end
        else begin
          ArcField(H,[tmp134],'caps','TTwsCMlrm.caps').V.Put(Num(1));
        end;
      end else
      begin
        Exit(H.Lookup('defErrors.inv_op').V.Clone);
      end;
      Exit(v1.V.Clone);
    end;
    function p136(const A: array of ICell): ICell; { kb_doio }
    var
      v137: ICell;
      v138: ICell;
      tmp139: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v137:=A[0];
      v138:=ArcVector(Num(0),Num(-1),Scalar('WORD'));
      v137.V.Field('res').V.Put(v1);
      tmp139 := ArcBinary('MOD',v137.V.Field('op'),Num(256)).V.Clone;
      if Matches(tmp139,H.Lookup('defRequest.CONTROL'),nil) then begin
        StoreValue(v138.V.Deref.V.Field('ADR'),v137.V.Field('buf'));
        StoreValue(v138.V.Deref.V.Field('HIGH'),ArcBinary('-',v137.V.Field('len'),Num(1)));
        v137.V.Field('res').V.Put(p119([ArcBinary('DIV',v137.V.Field('op'),Num(256)),v138]));
      end else
      if Matches(tmp139,H.Lookup('defRequest.GET_SPEC'),nil) then begin
        v137.V.Field('baud').V.Put(Num(0));
        v137.V.Field('xon').V.Put(Character(0));
        v137.V.Field('xoff').V.Put(Character(0));
        v137.V.Field('smode').V.Put(Scalar('BITSET'));
      end else
      if Matches(tmp139,H.Lookup('defRequest.POWER_OFF'),nil) then begin
        H.Call('osKernel.remove_action',[Callback(@p90)]);
        H.Call('SIOcm.stop',[]);
      end else
      begin
        H.Call('SIOcm.doio',[v137]);
      end;
    end;
    function p140(const A: array of ICell): ICell; { halt }
    begin
      Result:=nil;
      CheckCount(A,0);
      H.Call('osKernel.remove_action',[Callback(@p90)]);
    end;
    function p141(const A: array of ICell): ICell; { init }
    var
      v142: ICell;
      v143: ICell;
      v144: ICell;
      v145: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v142:=A[0].V.Clone;
      v143:=Scalar('INTEGER');
      v144:=ArcVector(Num(0),Num(79),Scalar('CHAR'));
      v145:=ArcVector(Num(0),Num(7),Scalar('CHAR'));
      p115([]);
      v10.V.Put(TextValue(#107#101#121#48));
      v11.V.Put(TextValue(#116#116#121#48));
      v10.V.Item(Num(3).V.N).V.Put(v142);
      v11.V.Item(Num(3).V.N).V.Put(v142);
      H.Call('SIOcm.init',[]);
      v87.V.Put(Character(0));
      v88.V.Put(Scalar('BITSET'));
      v89.V.Put(Num(0));
      H.Call('tskEnv.final',[Callback(@p140)]);
      v143.V.Put(H.Call('osKernel.insert_action',[Callback(@p90)]));
      if ArcBinary('#',v143,v1).V.Truth then begin
        Builtin('HALT',[v143]);
      end;
      v9.V.Field('ubrk').V.Put(Callback(@p53));
      p116([]);
      p14([]);
      v143.V.Put(H.Call('osFiles.define_driver',[v11,TextValue(''),Num(0),H.Lookup('osFiles.tty'),Callback(@p48)]));
      if ArcBinary('#',v143,v1).V.Truth then begin
        Builtin('HALT',[v143]);
      end;
      v145.V.Put(TextValue(#83#89#83#76#79#71#48));
      v145.V.Item(Num(6).V.N).V.Put(v142);
      v143.V.Put(H.Call('osFiles.define_driver',[v145,v11,Num(0),H.Lookup('osFiles.tty'),Callback(@p48)]));
      if ArcBinary('#',v143,v1).V.Truth then begin
        Builtin('HALT',[v143]);
      end;
      v143.V.Put(H.Call('osFiles.define_driver',[v10,TextValue(''),Num(0),H.Lookup('osFiles.tty'),Callback(@p136)]));
      if ArcBinary('#',v143,v1).V.Truth then begin
        Builtin('HALT',[v143]);
      end;
      v144.V.Put(v11);
      H.Call('Strings.app',[v144,TextValue(#32)]);
      H.Call('Strings.app',[v144,v10]);
      H.Call('tskEnv.put_str',[H.Lookup('tskEnv.info'),v144,Bool(True)]);
    end;
  begin
    Result:=nil;
    v1:=H.Lookup('defErrors.ok');
    v2:=Num(25);
    v3:=Character(148);
    v4:=Character(131);
    v5:=ArcArray(ArcVector(Num(0),Num(-1),Scalar('CHAR')),[Character(170),Character(146),Character(143)]);
    v6:=ArcArray(ArcVector(Num(0),Num(-1),Scalar('CHAR')),[Character(147),Character(149),Character(132)]);
    v7:=ArcArray(ArcVector(Num(0),Num(-1),Scalar('CHAR')),[Character(144),Character(145),Character(169)]);
    v8:=H.NewValue('defTerminal.STATE');
    v9:=H.NewValue('defKeyboard.STATE');
    v10:=ArcVector(Num(0),Num(7),Scalar('CHAR'));
    v11:=ArcVector(Num(0),Num(7),Scalar('CHAR'));
    v12:=Scalar('BOOLEAN');
    v13:=H.NewValue('osKernel.signal_rec');
    v57:=Character(100);
    v58:=Num(1);
    v59:=Character(46);
    v60:=Num(2);
    v61:=Character(108);
    v62:=Num(3);
    v63:=Character(102);
    v64:=Num(4);
    v65:=Character(8);
    v66:=Num(5);
    v67:=Character(126);
    v68:=Num(6);
    v69:=Character(103);
    v70:=Num(7);
    v71:=Character(110);
    v72:=Num(8);
    v73:=ArcArray(ArcVector(Num(0),Num(-1),Scalar('CHAR')),[Character(0),Character(0),Character(0),Character(0),Character(0),Character(0),Character(0),Character(0),Character(5),Character(0),Character(0),Character(0),Character(0),Character(0),Character(0),Character(0),Character(0),Character(0),Character(0),Character(0),Character(0),Character(0),Character(0),Character(0),Character(0),Character(0),Character(0),Character(0),Character(0),Character(0),Character(0),Character(0),Character(0),Character(0),Character(0),Character(0),Character(0),Character(0),Character(0),Character(0),Character(0),Character(0),Character(0),Character(0),Character(0),Character(0),Character(2),Character(0),Character(0),Character(0),Character(0),Character(0),Character(0),Character(0),Character(0),Character(0),Character(0),Character(0),Character(0),Character(0),Character(0),Character(0),Character(0),Character(0),Character(0),Character(0),Character(0),Character(0),Character(0),Character(0),Character(0),Character(0),Character(0),Character(0),Character(0),Character(0),Character(0),Character(0),Character(0),Character(0),Character(0),Character(0),Character(0),Character(0),Character(0),Character(0),Character(0),Character(0),Character(0),Character(0),Character(0),Character(0),Character(0),Character(0),Character(0),Character(0),Character(0),Character(0),Character(0),Character(0),Character(1),Character(0),Character(4),Character(7),Character(0),Character(0),Character(0),Character(0),Character(3),Character(0),Character(8),Character(0),Character(0),Character(0),Character(0),Character(0),Character(0),Character(0),Character(0),Character(0),Character(0),Character(0),Character(0),Character(0),Character(0),Character(0),Character(6)]);
    v74:=ArcArray(ArcVector(Num(0),Num(-1),Scalar('CHAR')),[Character(0),Character(0),Character(0),Character(0),Character(51),Character(56),Character(54),Character(53),Character(0),Character(0),Character(0),Character(55),Character(48),Character(52),Character(50),Character(49),Character(0),Character(0),Character(0),Character(0),Character(0),Character(0),Character(0),Character(0),Character(0),Character(0),Character(0),Character(0),Character(0),Character(0),Character(0),Character(0),Character(0),Character(0),Character(0),Character(57)]);
    v75:=ArcArray(ArcVector(Num(0),Num(-1),Scalar('CHAR')),[Character(0),Character(0),Character(0),Character(138),Character(133),Character(128),Character(130),Character(159),Character(0),Character(0),Character(10),Character(134),Character(137),Character(131),Character(129),Character(135),Character(133),Character(136),Character(0),Character(132),Character(0),Character(0),Character(129),Character(130),Character(134),Character(137),Character(144),Character(135),Character(0),Character(128),Character(131),Character(0),Character(10),Character(3),Character(0),Character(132),Character(139),Character(44),Character(46),Character(45),Character(8),Character(0),Character(157),Character(126),Character(0),Character(13),Character(0),Character(0),Character(125),Character(156),Character(155),Character(27),Character(63),Character(42),Character(95),Character(223),Character(48),Character(154),Character(0),Character(45),Character(62),Character(104),Character(92),Character(118),Character(56),Character(57),Character(153),Character(122),Character(60),Character(100),Character(64),Character(108),Character(55),Character(152),Character(151),Character(91),Character(98),Character(93),Character(120),Character(111),Character(110),Character(54),Character(150),Character(103),Character(32),Character(114),Character(105),Character(116),Character(101),Character(53),Character(149),Character(112),Character(0),Character(97),Character(0),Character(109),Character(123),Character(144),Character(145),Character(59),Character(0),Character(9),Character(0),Character(0),Character(49),Character(147),Character(146),Character(106),Character(0),Character(99),Character(0),Character(102),Character(50),Character(0),Character(148),Character(117),Character(0),Character(121),Character(113),Character(94),Character(52),Character(51),Character(0),Character(107),Character(0),Character(119),Character(0),Character(115)]);
    v76:=ArcArray(ArcVector(Num(0),Num(-1),Scalar('CHAR')),[Character(0),Character(0),Character(0),Character(138),Character(133),Character(128),Character(130),Character(159),Character(0),Character(0),Character(10),Character(134),Character(137),Character(131),Character(129),Character(135),Character(133),Character(136),Character(0),Character(132),Character(0),Character(0),Character(129),Character(130),Character(134),Character(137),Character(144),Character(135),Character(0),Character(128),Character(131),Character(0),Character(10),Character(3),Character(0),Character(132),Character(139),Character(44),Character(46),Character(45),Character(8),Character(0),Character(157),Character(96),Character(0),Character(13),Character(0),Character(0),Character(125),Character(156),Character(155),Character(27),Character(47),Character(58),Character(95),Character(255),Character(48),Character(154),Character(0),Character(61),Character(46),Character(72),Character(92),Character(86),Character(40),Character(41),Character(153),Character(90),Character(44),Character(68),Character(64),Character(76),Character(39),Character(152),Character(151),Character(123),Character(66),Character(125),Character(88),Character(79),Character(78),Character(38),Character(150),Character(71),Character(32),Character(82),Character(73),Character(84),Character(69),Character(37),Character(149),Character(80),Character(0),Character(65),Character(0),Character(77),Character(124),Character(144),Character(145),Character(43),Character(0),Character(9),Character(0),Character(0),Character(33),Character(147),Character(146),Character(74),Character(0),Character(67),Character(0),Character(70),Character(34),Character(0),Character(148),Character(85),Character(0),Character(89),Character(81),Character(94),Character(36),Character(35),Character(0),Character(75),Character(0),Character(87),Character(0),Character(83)]);
    v77:=ArcArray(ArcVector(Num(0),Num(-1),Scalar('CHAR')),[Character(0),Character(0),Character(0),Character(138),Character(133),Character(128),Character(130),Character(159),Character(0),Character(0),Character(10),Character(134),Character(137),Character(131),Character(129),Character(135),Character(133),Character(136),Character(0),Character(132),Character(0),Character(0),Character(129),Character(130),Character(134),Character(137),Character(144),Character(135),Character(0),Character(128),Character(131),Character(0),Character(10),Character(3),Character(0),Character(132),Character(139),Character(44),Character(46),Character(45),Character(8),Character(0),Character(157),Character(158),Character(0),Character(13),Character(0),Character(0),Character(157),Character(156),Character(155),Character(27),Character(63),Character(42),Character(95),Character(223),Character(48),Character(154),Character(0),Character(45),Character(62),Character(136),Character(92),Character(150),Character(56),Character(57),Character(153),Character(154),Character(60),Character(132),Character(64),Character(140),Character(55),Character(152),Character(151),Character(91),Character(130),Character(93),Character(152),Character(143),Character(142),Character(54),Character(150),Character(135),Character(32),Character(146),Character(137),Character(148),Character(133),Character(53),Character(149),Character(144),Character(0),Character(129),Character(0),Character(141),Character(155),Character(144),Character(145),Character(59),Character(0),Character(9),Character(0),Character(0),Character(49),Character(147),Character(146),Character(138),Character(0),Character(131),Character(0),Character(134),Character(50),Character(0),Character(148),Character(149),Character(0),Character(153),Character(145),Character(94),Character(52),Character(51),Character(0),Character(139),Character(0),Character(151),Character(0),Character(147)]);
    v78:=ArcArray(ArcVector(Num(0),Num(-1),Scalar('CHAR')),[Character(0),Character(0),Character(0),Character(138),Character(133),Character(128),Character(130),Character(159),Character(0),Character(0),Character(10),Character(134),Character(137),Character(131),Character(129),Character(135),Character(133),Character(136),Character(0),Character(132),Character(0),Character(0),Character(129),Character(130),Character(134),Character(137),Character(144),Character(135),Character(0),Character(128),Character(131),Character(0),Character(10),Character(3),Character(0),Character(132),Character(139),Character(44),Character(46),Character(45),Character(8),Character(0),Character(157),Character(190),Character(0),Character(13),Character(0),Character(0),Character(189),Character(156),Character(155),Character(27),Character(47),Character(58),Character(95),Character(255),Character(48),Character(154),Character(0),Character(61),Character(46),Character(168),Character(92),Character(182),Character(40),Character(41),Character(153),Character(186),Character(44),Character(164),Character(64),Character(172),Character(39),Character(152),Character(151),Character(123),Character(162),Character(125),Character(184),Character(175),Character(174),Character(38),Character(150),Character(167),Character(32),Character(178),Character(169),Character(180),Character(165),Character(37),Character(149),Character(176),Character(0),Character(161),Character(0),Character(173),Character(187),Character(144),Character(145),Character(43),Character(0),Character(9),Character(0),Character(0),Character(33),Character(147),Character(146),Character(170),Character(0),Character(163),Character(0),Character(166),Character(34),Character(0),Character(148),Character(181),Character(0),Character(185),Character(177),Character(94),Character(36),Character(35),Character(0),Character(171),Character(0),Character(183),Character(0),Character(179)]);
    v79:=ArcArray(ArcVector(Num(0),Num(-1),Scalar('CHAR')),[Character(0),Character(0),Character(0),Character(138),Character(133),Character(128),Character(130),Character(159),Character(0),Character(0),Character(10),Character(134),Character(137),Character(131),Character(129),Character(135),Character(133),Character(136),Character(0),Character(132),Character(0),Character(0),Character(129),Character(130),Character(134),Character(137),Character(144),Character(135),Character(0),Character(128),Character(131),Character(0),Character(10),Character(3),Character(0),Character(132),Character(139),Character(44),Character(46),Character(45),Character(8),Character(0),Character(157),Character(126),Character(0),Character(13),Character(0),Character(0),Character(125),Character(156),Character(155),Character(27),Character(63),Character(42),Character(95),Character(223),Character(48),Character(154),Character(0),Character(45),Character(62),Character(200),Character(220),Character(214),Character(56),Character(57),Character(153),Character(218),Character(60),Character(196),Character(192),Character(204),Character(55),Character(152),Character(151),Character(219),Character(194),Character(221),Character(216),Character(207),Character(206),Character(54),Character(150),Character(199),Character(32),Character(210),Character(201),Character(212),Character(197),Character(53),Character(149),Character(208),Character(0),Character(193),Character(0),Character(205),Character(123),Character(144),Character(145),Character(59),Character(0),Character(9),Character(0),Character(0),Character(49),Character(147),Character(146),Character(202),Character(0),Character(195),Character(0),Character(198),Character(50),Character(0),Character(148),Character(213),Character(0),Character(217),Character(209),Character(222),Character(52),Character(51),Character(0),Character(203),Character(0),Character(215),Character(0),Character(211)]);
    v80:=ArcArray(ArcVector(Num(0),Num(-1),Scalar('CHAR')),[Character(0),Character(0),Character(0),Character(138),Character(133),Character(128),Character(130),Character(159),Character(0),Character(0),Character(10),Character(134),Character(137),Character(131),Character(129),Character(135),Character(133),Character(136),Character(0),Character(132),Character(0),Character(0),Character(129),Character(130),Character(134),Character(137),Character(144),Character(135),Character(0),Character(128),Character(131),Character(0),Character(10),Character(3),Character(0),Character(132),Character(139),Character(44),Character(46),Character(45),Character(8),Character(0),Character(157),Character(96),Character(0),Character(13),Character(0),Character(0),Character(125),Character(156),Character(155),Character(27),Character(47),Character(58),Character(95),Character(255),Character(48),Character(154),Character(0),Character(61),Character(46),Character(232),Character(252),Character(246),Character(40),Character(41),Character(153),Character(250),Character(44),Character(228),Character(224),Character(236),Character(39),Character(152),Character(151),Character(251),Character(226),Character(253),Character(248),Character(239),Character(238),Character(38),Character(150),Character(231),Character(32),Character(242),Character(233),Character(244),Character(229),Character(37),Character(149),Character(240),Character(0),Character(225),Character(0),Character(237),Character(124),Character(144),Character(145),Character(43),Character(0),Character(9),Character(0),Character(0),Character(33),Character(147),Character(146),Character(234),Character(0),Character(227),Character(0),Character(230),Character(34),Character(0),Character(148),Character(245),Character(0),Character(249),Character(241),Character(254),Character(36),Character(35),Character(0),Character(235),Character(0),Character(247),Character(0),Character(243)]);
    v81:=ArcArray(ArcVector(Num(0),Num(-1),Scalar('CHAR')),[Character(0),Character(0),Character(0),Character(138),Character(133),Character(128),Character(130),Character(159),Character(0),Character(0),Character(10),Character(134),Character(137),Character(131),Character(129),Character(135),Character(133),Character(136),Character(0),Character(132),Character(0),Character(0),Character(129),Character(130),Character(134),Character(137),Character(144),Character(135),Character(0),Character(128),Character(131),Character(0),Character(10),Character(3),Character(0),Character(132),Character(139),Character(44),Character(46),Character(45),Character(8),Character(0),Character(157),Character(158),Character(0),Character(13),Character(0),Character(0),Character(157),Character(156),Character(155),Character(27),Character(63),Character(42),Character(95),Character(223),Character(48),Character(154),Character(0),Character(45),Character(62),Character(104),Character(92),Character(118),Character(56),Character(57),Character(153),Character(122),Character(60),Character(100),Character(64),Character(108),Character(55),Character(152),Character(151),Character(91),Character(98),Character(93),Character(120),Character(111),Character(110),Character(54),Character(150),Character(103),Character(32),Character(114),Character(105),Character(116),Character(101),Character(53),Character(149),Character(112),Character(0),Character(97),Character(0),Character(109),Character(155),Character(144),Character(145),Character(59),Character(0),Character(9),Character(0),Character(0),Character(49),Character(147),Character(146),Character(106),Character(0),Character(99),Character(0),Character(102),Character(50),Character(0),Character(148),Character(117),Character(0),Character(121),Character(113),Character(94),Character(52),Character(51),Character(0),Character(107),Character(0),Character(119),Character(0),Character(115)]);
    v82:=ArcArray(ArcVector(Num(0),Num(-1),Scalar('CHAR')),[Character(0),Character(0),Character(0),Character(138),Character(133),Character(128),Character(130),Character(159),Character(0),Character(0),Character(10),Character(134),Character(137),Character(131),Character(129),Character(135),Character(133),Character(136),Character(0),Character(132),Character(0),Character(0),Character(129),Character(130),Character(134),Character(137),Character(144),Character(135),Character(0),Character(128),Character(131),Character(0),Character(10),Character(3),Character(0),Character(132),Character(139),Character(44),Character(46),Character(45),Character(8),Character(0),Character(157),Character(158),Character(0),Character(13),Character(0),Character(0),Character(157),Character(156),Character(155),Character(27),Character(63),Character(42),Character(95),Character(255),Character(48),Character(154),Character(0),Character(45),Character(62),Character(72),Character(92),Character(86),Character(56),Character(57),Character(153),Character(90),Character(60),Character(68),Character(64),Character(76),Character(55),Character(152),Character(151),Character(123),Character(66),Character(125),Character(88),Character(79),Character(78),Character(54),Character(150),Character(71),Character(32),Character(82),Character(73),Character(84),Character(69),Character(53),Character(149),Character(80),Character(0),Character(65),Character(0),Character(77),Character(155),Character(144),Character(145),Character(59),Character(0),Character(9),Character(0),Character(0),Character(49),Character(147),Character(146),Character(74),Character(0),Character(67),Character(0),Character(70),Character(50),Character(0),Character(148),Character(85),Character(0),Character(89),Character(81),Character(94),Character(52),Character(51),Character(0),Character(75),Character(0),Character(87),Character(0),Character(83)]);
    v83:=Scalar('BITSET');
    v84:=Scalar('ADDRESS');
    v85:=Scalar('INTEGER');
    v86:=Scalar('BOOLEAN');
    v87:=Scalar('CHAR');
    v88:=Scalar('BITSET');
    v89:=Scalar('INTEGER');
    v146:=Scalar('INTEGER');
    v147:=Scalar('INTEGER');
    v148:=Scalar('STRING');
    v149:=Scalar('BOOLEAN');
    H.Call('tskEnv.get_str',[H.Lookup('tskEnv.args'),v148]);
    if H.Lookup('tskEnv.done').V.Truth then begin
      v146.V.Put(Num(0));
      H.Call('Strings.iscan',[v147,v148,v146,v149]);
      if ArcUnary('NOT',v149).V.Truth then begin
        v147.V.Put(Num(0));
      end;
    end
    else begin
      v147.V.Put(Num(0));
    end;
    p141([CastTo(Scalar('CHAR'),ArcBinary('+',Builtin('ORD',[TextValue(#48)]),v147))]);
    H.Call('tskEnv.become_ipr',[]);
    H.Call('SIOcm.monitor',[Callback(@p108)]);
    if Entry='tt_reset' then Exit(p14(Args));
    if Entry='ttcontrol' then Exit(p19(Args));
    if Entry='tt_doio' then Exit(p48(Args));
    if Entry='break0' then Exit(p53(Args));
    if Entry='break' then Exit(p55(Args));
    if Entry='repeat_key' then Exit(p90(Args));
    if Entry='set_trt' then Exit(p91(Args));
    if Entry='change_trt' then Exit(p96(Args));
    if Entry='press' then Exit(p97(Args));
    if Entry='unstop' then Exit(p102(Args));
    if Entry='lost' then Exit(p103(Args));
    if Entry='release' then Exit(p104(Args));
    if Entry='translate_keyboard' then Exit(p108(Args));
    if Entry='kb_init_state' then Exit(p115(Args));
    if Entry='kb_reset' then Exit(p116(Args));
    if Entry='kbcontrol' then Exit(p119(Args));
    if Entry='kb_doio' then Exit(p136(Args));
    if Entry='halt' then Exit(p140(Args));
    if Entry='init' then Exit(p141(Args));
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['KTVcm.RESET']);
  H.Require(['KTVcm.awp']);
  H.Require(['KTVcm.car']);
  H.Require(['KTVcm.cl']);
  H.Require(['KTVcm.color']);
  H.Require(['KTVcm.columns']);
  H.Require(['KTVcm.delch']);
  H.Require(['KTVcm.delln']);
  H.Require(['KTVcm.erach']);
  H.Require(['KTVcm.eraln']);
  H.Require(['KTVcm.erase']);
  H.Require(['KTVcm.final']);
  H.Require(['KTVcm.gmax']);
  H.Require(['KTVcm.gmin']);
  H.Require(['KTVcm.insch']);
  H.Require(['KTVcm.insln']);
  H.Require(['KTVcm.lines']);
  H.Require(['KTVcm.ln']);
  H.Require(['KTVcm.reverse']);
  H.Require(['KTVcm.scrolldw']);
  H.Require(['KTVcm.scrollup']);
  H.Require(['KTVcm.set_color']);
  H.Require(['KTVcm.set_lc']);
  H.Require(['KTVcm.set_reverse']);
  H.Require(['KTVcm.toggle_carret']);
  H.Require(['KTVcm.undl']);
  H.Require(['KTVcm.write']);
  H.Require(['SIOcm.doio']);
  H.Require(['SIOcm.get']);
  H.Require(['SIOcm.init']);
  H.Require(['SIOcm.monitor']);
  H.Require(['SIOcm.put']);
  H.Require(['SIOcm.stop']);
  H.Require(['Strings.app']);
  H.Require(['Strings.iscan']);
  H.Require(['TTwsCMlrm.CODE.adr.e3b0c44298']);
  H.Require(['TTwsCMlrm.CODE.high.e3b0c44298']);
  H.Require(['defErrors.bad_parm']);
  H.Require(['defErrors.inv_op']);
  H.Require(['defErrors.ipted_op']);
  H.Require(['defErrors.ok']);
  H.Require(['defKeyboard.BREAK']);
  H.Require(['defKeyboard.STATE']);
  H.Require(['defKeyboard._autorep']);
  H.Require(['defKeyboard._bell']);
  H.Require(['defKeyboard._bell_fd']);
  H.Require(['defKeyboard._break']);
  H.Require(['defKeyboard._caps']);
  H.Require(['defKeyboard._foreign']);
  H.Require(['defKeyboard._info']);
  H.Require(['defKeyboard._raw']);
  H.Require(['defKeyboard._reset']);
  H.Require(['defKeyboard._restore']);
  H.Require(['defKeyboard._shift']);
  H.Require(['defKeyboard._ubreak']);
  H.Require(['defKeyboard.del']);
  H.Require(['defRequest.CONTROL']);
  H.Require(['defRequest.GET_SPEC']);
  H.Require(['defRequest.POWER_OFF']);
  H.Require(['defRequest.REQUEST']);
  H.Require(['defRequest.WRITE']);
  H.Require(['defTerminal.STATE']);
  H.Require(['defTerminal._autowrap']);
  H.Require(['defTerminal._background']);
  H.Require(['defTerminal._blinking']);
  H.Require(['defTerminal._bottom']);
  H.Require(['defTerminal._cinter']);
  H.Require(['defTerminal._color']);
  H.Require(['defTerminal._cursor']);
  H.Require(['defTerminal._del_char']);
  H.Require(['defTerminal._del_line']);
  H.Require(['defTerminal._down']);
  H.Require(['defTerminal._erase']);
  H.Require(['defTerminal._erase_chars']);
  H.Require(['defTerminal._erase_line']);
  H.Require(['defTerminal._font']);
  H.Require(['defTerminal._home']);
  H.Require(['defTerminal._info']);
  H.Require(['defTerminal._ins_char']);
  H.Require(['defTerminal._ins_line']);
  H.Require(['defTerminal._left']);
  H.Require(['defTerminal._raw']);
  H.Require(['defTerminal._repeat']);
  H.Require(['defTerminal._reset']);
  H.Require(['defTerminal._restore']);
  H.Require(['defTerminal._reverse']);
  H.Require(['defTerminal._right']);
  H.Require(['defTerminal._roll_down']);
  H.Require(['defTerminal._roll_up']);
  H.Require(['defTerminal._screen']);
  H.Require(['defTerminal._scroll_down']);
  H.Require(['defTerminal._scroll_up']);
  H.Require(['defTerminal._set_pos']);
  H.Require(['defTerminal._smooth_scroll']);
  H.Require(['defTerminal._something']);
  H.Require(['defTerminal._underline']);
  H.Require(['defTerminal._up']);
  H.Require(['lowLevel.zero']);
  H.Require(['osFiles.define_driver']);
  H.Require(['osFiles.tty']);
  H.Require(['osKernel.break']);
  H.Require(['osKernel.ini_signal']);
  H.Require(['osKernel.insert_action']);
  H.Require(['osKernel.remove_action']);
  H.Require(['osKernel.send']);
  H.Require(['osKernel.signal_rec']);
  H.Require(['osKernel.timer']);
  H.Require(['osKernel.wait_del']);
  H.Require(['tskEnv.args']);
  H.Require(['tskEnv.become_ipr']);
  H.Require(['tskEnv.done']);
  H.Require(['tskEnv.final']);
  H.Require(['tskEnv.get_str']);
  H.Require(['tskEnv.info']);
  H.Require(['tskEnv.put_str']);
  Result:=Main([]);
end;
end.

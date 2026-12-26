unit DK6fd4110;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
implementation
uses ExArchive,ExKronos;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { DK6fd4110 }
  var
    v16: ICell;
    v17: ICell;
    v18: ICell;
    v19: ICell;
    v20: ICell;
    v21: ICell;
    v22: ICell;
    v23: ICell;
    v24: ICell;
    v25: ICell;
    v26: ICell;
    v27: ICell;
    v28: ICell;
    v29: ICell;
    v30: ICell;
    v31: ICell;
    v32: ICell;
    v33: ICell;
    v34: ICell;
    v35: ICell;
    v36: ICell;
    v37: ICell;
    v38: ICell;
    v39: ICell;
    v67: ICell;
    v81: ICell;
    v89: ICell;
    function p1(const A: array of ICell): ICell; { inp }
    var
      v2: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v2:=A[0].V.Clone;
      Result:=H.Call('DK6fd4110.CODE.inp.e01f0ec0ae',A);
    end;
    function p3(const A: array of ICell): ICell; { out }
    var
      v4: ICell;
      v5: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v4:=A[0].V.Clone;
      v5:=A[1].V.Clone;
      Result:=H.Call('DK6fd4110.CODE.out.577a97afab',A);
    end;
    function p6(const A: array of ICell): ICell; { setm }
    var
      v7: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v7:=A[0].V.Clone;
      Result:=H.Call('DK6fd4110.CODE.setm.0b9ad13b44',A);
    end;
    function p8(const A: array of ICell): ICell; { getm }
    begin
      Result:=nil;
      CheckCount(A,0);
      Result:=H.Call('DK6fd4110.CODE.getm.a66b56f450',A);
    end;
    function p9(const A: array of ICell): ICell; { move }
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
      ArcMove(A[0],A[1],A[2]);
    end;
    function p13(const A: array of ICell): ICell; { transfer }
    var
      v14: ICell;
      v15: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v14:=A[0];
      v15:=A[1];
      Result:=H.Call('DK6fd4110.CODE.transfer.ecb09ad4c6',A);
    end;
    function p40(const A: array of ICell): ICell; { rdy }
    var
      v41: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v41:=A[0].V.Clone;
      repeat
        ExCheckpoint;
      until ArcBinary('#',ArcBinary('*',v41,CastTo(Scalar('BITSET'),p1([v16]))),Scalar('BITSET')).V.Truth;
    end;
    function p42(const A: array of ICell): ICell; { geterror }
    var
      v43: ICell;
      v44: ICell;
      v45: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v43:=A[0].V.Clone;
      v44:=ArcArray(ArcVector(Num(0),Num(-1),Scalar('INTEGER')),[H.Lookup('defErrors.ok'),H.Lookup('defErrors.seek_0'),H.Lookup('defErrors.seek_0'),H.Lookup('defErrors.hw_fail'),H.Lookup('defErrors.bad_block'),H.Lookup('defErrors.hw_fail'),H.Lookup('defErrors.hw_fail'),H.Lookup('defErrors.miss_sid'),H.Lookup('defErrors.write_pro'),H.Lookup('defErrors.miss_sid'),H.Lookup('defErrors.miss_sid'),H.Lookup('defErrors.miss_sid'),H.Lookup('defErrors.head_crc'),H.Lookup('defErrors.seek_err'),H.Lookup('defErrors.miss_sid'),H.Lookup('defErrors.miss_sid'),H.Lookup('defErrors.data_crc'),H.Lookup('defErrors.hw_fail'),H.Lookup('defErrors.hw_fail'),H.Lookup('defErrors.inv_dad'),H.Lookup('defErrors.io_error'),H.Lookup('defErrors.inv_dad'),H.Lookup('defErrors.io_error'),H.Lookup('defErrors.hw_fail'),H.Lookup('defErrors.hw_fail'),H.Lookup('defErrors.hw_fail'),H.Lookup('defErrors.hw_fail'),H.Lookup('defErrors.hw_fail'),H.Lookup('defErrors.hw_fail'),H.Lookup('defErrors.inv_dma'),H.Lookup('defErrors.not_ready'),H.Lookup('defErrors.hw_fail')]);
      v45:=Scalar('BITSET');
      v45.V.Put(p8([]));
      p40([AddRange(Scalar('BITSET'),Num(5),nil)]);
      p6([ArcBinary('-',v45,AddRange(AddRange(Scalar('BITSET'),Num(0),nil),Num(1),nil))]);
      p3([v16,ArcBinary('+',ArcBinary('+',ArcBinary('+',v30,v35),ArcBinary('*',v43,Num(16))),Num(64))]);
      p13([v38,v37]);
      p6([v45]);
      if ArcBinary('#',ArcBinary('*',AddRange(Scalar('BITSET'),Num(15),nil),CastTo(Scalar('BITSET'),p1([v16]))),Scalar('BITSET')).V.Truth then begin
        Exit(CastTo(Scalar('BITSET'),H.Lookup('defErrors.io_error')).V.Clone);
      end;
      if ArcBinary('=',ArcBinary('*',AddRange(Scalar('BITSET'),Num(7),nil),CastTo(Scalar('BITSET'),p1([v17]))),Scalar('BITSET')).V.Truth then begin
        Exit(CastTo(Scalar('BITSET'),H.Lookup('defErrors.not_ready')).V.Clone);
      end;
      p40([AddRange(Scalar('BITSET'),Num(5),nil)]);
      p3([v16,ArcBinary('+',v31,Num(64))]);
      p40([AddRange(Scalar('BITSET'),Num(7),nil)]);
      p6([ArcBinary('-',v45,AddRange(AddRange(Scalar('BITSET'),Num(0),nil),Num(1),nil))]);
      p3([v17,ArcBinary('*',CastTo(Scalar('INTEGER'),v32),Num(4))]);
      p13([v38,v37]);
      p6([v45]);
      Exit(CastTo(Scalar('BITSET'),v44.V.Item(ArcBinary('DIV',CastTo(Scalar('INTEGER'),v32.V.Deref.V.Item(Num(0).V.N)),Num(8)).V.N)).V.Clone);
    end;
    function p46(const A: array of ICell): ICell; { reset }
    var
      v47: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v47:=A[0].V.Clone;
      p3([v16,ArcBinary('+',Num(16384),ArcBinary('*',v47,Num(16)))]);
      p40([AddRange(Scalar('BITSET'),Num(5),nil)]);
    end;
    function p48(const A: array of ICell): ICell; { put_cmd }
    var
      v49: ICell;
      v50: ICell;
      v51: ICell;
      v52: ICell;
      v53: ICell;
    begin
      Result:=nil;
      CheckCount(A,4);
      v49:=A[0].V.Clone;
      v50:=A[1].V.Clone;
      v51:=A[2].V.Clone;
      v52:=A[3].V.Clone;
      v53:=Scalar('BITSET');
      v53.V.Put(p8([]));
      p40([AddRange(Scalar('BITSET'),Num(5),nil)]);
      p3([v16,ArcBinary('+',ArcBinary('+',ArcBinary('+',v49,Num(64)),ArcBinary('*',v50,Num(16))),v35)]);
      p40([AddRange(Scalar('BITSET'),Num(7),nil)]);
      p3([v17,v51]);
      p40([AddRange(Scalar('BITSET'),Num(7),nil)]);
      p6([ArcBinary('-',v53,AddRange(AddRange(Scalar('BITSET'),Num(0),nil),Num(1),nil))]);
      p3([v17,v52]);
      p13([v38,v37]);
      p6([v53]);
      if ArcBinary('#',ArcBinary('*',AddRange(Scalar('BITSET'),Num(15),nil),CastTo(Scalar('BITSET'),p1([v16]))),Scalar('BITSET')).V.Truth then begin
        Exit(p42([v50]).V.Clone);
      end;
      Exit(CastTo(Scalar('BITSET'),H.Lookup('defErrors.ok')).V.Clone);
    end;
    function p54(const A: array of ICell): ICell; { read_sec }
    var
      v55: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v55:=A[0];
      v55.V.Field('err').V.Put(CastTo(Scalar('BITSET'),H.Lookup('defErrors.ok')));
      v55.V.Field('err').V.Put(p48([v28,v55.V.Field('drv'),ArcBinary('+',v55.V.Field('sec'),Num(1)),v55.V.Field('track')]));
      if ArcBinary('#',v55.V.Field('err'),CastTo(Scalar('BITSET'),H.Lookup('defErrors.ok'))).V.Truth then begin
        Exit;
      end;
      v55.V.Field('err').V.Put(p48([v26,v55.V.Field('drv'),ArcBinary('DIV',v34,Num(2)),ArcBinary('*',CastTo(Scalar('INTEGER'),v32),Num(4))]));
      p9([v55.V.Field('buf'),v32,ArcBinary('DIV',v34,Num(4))]);
    end;
    function p56(const A: array of ICell): ICell; { write_sec }
    var
      v57: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v57:=A[0];
      v57.V.Field('err').V.Put(CastTo(Scalar('BITSET'),H.Lookup('defErrors.ok')));
      p9([v32,v57.V.Field('buf'),ArcBinary('DIV',v34,Num(4))]);
      v57.V.Field('err').V.Put(p48([v25,v57.V.Field('drv'),ArcBinary('DIV',v34,Num(2)),ArcBinary('*',CastTo(Scalar('INTEGER'),v32),Num(4))]));
      if ArcBinary('#',v57.V.Field('err'),CastTo(Scalar('BITSET'),H.Lookup('defErrors.ok'))).V.Truth then begin
        Exit;
      end;
      v57.V.Field('err').V.Put(p48([v27,v57.V.Field('drv'),ArcBinary('+',v57.V.Field('sec'),Num(1)),v57.V.Field('track')]));
    end;
    function p58(const A: array of ICell): ICell; { Retry }
    var
      v59: ICell;
      v60: ICell;
      v61: ICell;
      tmp62: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v59:=A[0];
      v60:=A[1].V.Clone;
      v61:=ArcRecord(['cmd','drv','sec','track','buf','err'],[Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('ADDRESS'),Scalar('BITSET')]);
      v61.V.Field('drv').V.Put(v59.V.Field('drv'));
      v61.V.Field('buf').V.Put(v33);
      v61.V.Field('sec').V.Put(v59.V.Field('sec'));
      v61.V.Field('track').V.Put(v59.V.Field('track'));
      tmp62 := ArcBinary('MOD',v60,Num(3)).V.Clone;
      if Matches(tmp62,Num(0),nil) then begin
        Builtin('INC',[v61.V.Field('track')]);
        if ArcBinary('>=',v61.V.Field('track'),v24).V.Truth then begin
          Exit;
        end;
      end else
      if Matches(tmp62,Num(1),nil) then begin
        Builtin('DEC',[v61.V.Field('track')]);
        if ArcBinary('<',v61.V.Field('track'),Num(0)).V.Truth then begin
          Exit;
        end;
      end else
      if Matches(tmp62,Num(2),nil) then begin
        p46([v61.V.Field('drv')]);
        Exit;
      end else
      begin
      end;
      p54([v61]);
    end;
    function p63(const A: array of ICell): ICell; { TryIO }
    var
      v64: ICell;
      v65: ICell;
      v66: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v64:=A[0];
      v65:=ArcBinary('-',ArcBinary('+',ArcBinary('+',ArcBinary('+',CastTo(Scalar('BITSET'),H.Lookup('defErrors.write_pro')),CastTo(Scalar('BITSET'),H.Lookup('defErrors.seek_0'))),CastTo(Scalar('BITSET'),H.Lookup('defErrors.hw_fail'))),CastTo(Scalar('BITSET'),H.Lookup('defErrors.not_ready'))),AddRange(Scalar('BITSET'),Num(8),nil));
      v66:=Scalar('INTEGER');
      v64.V.Field('err').V.Put(CastTo(Scalar('BITSET'),H.Lookup('defErrors.ok')));
      v66.V.Put(ArcBinary('*',v36,Num(3)));
      while True do begin
        ExCheckpoint;
        if ArcBinary('=',v64.V.Field('cmd'),H.Lookup('defRequest.READ')).V.Truth then begin
          p54([v64]);
        end
        else begin
          p56([v64]);
        end;
        if Bool(Bool(ArcBinary('#',ArcBinary('*',v64.V.Field('err'),v65),Scalar('BITSET')).V.Truth or ArcBinary('=',v64.V.Field('err'),CastTo(Scalar('BITSET'),H.Lookup('defErrors.ok'))).V.Truth).V.Truth or ArcBinary('<=',v66,Num(0)).V.Truth).V.Truth then begin
          Exit;
        end;
        p58([v64,v66]);
        Builtin('DEC',[v66]);
      end;
    end;
    function p68(const A: array of ICell): ICell; { rw }
    var
      v69: ICell;
      v70: ICell;
      v71: ICell;
      v72: ICell;
      v73: ICell;
      v74: ICell;
      v75: ICell;
      v76: ICell;
      tmp77: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v69:=ArcRecord(['cmd','drv','sec','track','buf','err'],[Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('ADDRESS'),Scalar('BITSET')]);
      v70:=Scalar('INTEGER');
      v71:=Scalar('INTEGER');
      v72:=Scalar('INTEGER');
      v73:=Scalar('INTEGER');
      v74:=Scalar('INTEGER');
      v75:=Scalar('INTEGER');
      v76:=Scalar('INTEGER');
      tmp77:=v67.V.Deref;
      v70.V.Put(ArcField(H,[tmp77],'len','DK6fd4110.len'));
      v71.V.Put(ArcBinary('MOD',ArcField(H,[tmp77],'ofs','DK6fd4110.ofs'),v23));
      v72.V.Put(v71);
      v73.V.Put(Num(0));
      v69.V.Field('cmd').V.Put(ArcField(H,[tmp77],'op','DK6fd4110.op'));
      v69.V.Field('drv').V.Put(ArcField(H,[tmp77],'drn','DK6fd4110.drn'));
      v69.V.Field('track').V.Put(ArcBinary('DIV',ArcField(H,[tmp77],'ofs','DK6fd4110.ofs'),v23));
      v75.V.Put(ArcBinary('+',ArcField(H,[tmp77],'len','DK6fd4110.len'),v71));
      if ArcBinary('>',v75,v23).V.Truth then begin
        v75.V.Put(v23);
      end;
      while ArcBinary('>',v70,Num(0)).V.Truth do begin
        ExCheckpoint;
        v74.V.Put(ArcBinary('+',v73,Num(1)));
        v69.V.Field('sec').V.Put(ArcBinary('+',v72,Num(1)));
        v76.V.Put(Num(0));
        while ArcBinary('<',v76,Num(2)).V.Truth do begin
          ExCheckpoint;
          while ArcBinary('<',v69.V.Field('sec'),v75).V.Truth do begin
            ExCheckpoint;
            v69.V.Field('buf').V.Put(ArcBinary('+',ArcField(H,[tmp77],'buf','DK6fd4110.buf'),ArcBinary('*',v74,ArcBinary('DIV',v34,Num(4)))));
            p63([v69]);
            ArcField(H,[tmp77],'res','DK6fd4110.res').V.Put(CastTo(Scalar('INTEGER'),ArcBinary('+',CastTo(Scalar('BITSET'),ArcField(H,[tmp77],'res','DK6fd4110.res')),v69.V.Field('err'))));
            Builtin('INC',[v74,Num(2)]);
            Builtin('INC',[v69.V.Field('sec'),Num(2)]);
            Builtin('DEC',[v70]);
          end;
          Builtin('INC',[v76]);
          v74.V.Put(v73);
          v69.V.Field('sec').V.Put(v72);
        end;
        Builtin('INC',[v69.V.Field('track')]);
        v73.V.Put(ArcBinary('-',v23,v71));
        v72.V.Put(Num(0));
        v75.V.Put(ArcBinary('-',ArcBinary('+',ArcField(H,[tmp77],'len','DK6fd4110.len'),v71),v23));
      end;
    end;
    function p78(const A: array of ICell): ICell; { form }
    var
      v79: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v79:=Scalar('BITSET');
      v79.V.Put(p8([]));
      p40([AddRange(Scalar('BITSET'),Num(5),nil)]);
      p3([v16,ArcBinary('+',ArcBinary('+',ArcBinary('+',v29,ArcBinary('*',v67.V.Deref.V.Field('drn'),Num(16))),v19),Num(64))]);
      p40([AddRange(Scalar('BITSET'),Num(7),nil)]);
      p6([ArcBinary('-',v79,AddRange(AddRange(Scalar('BITSET'),Num(0),nil),Num(1),nil))]);
      p3([v17,Num(73)]);
      p13([v38,v37]);
      p6([v79]);
      if ArcBinary('#',ArcBinary('*',AddRange(Scalar('BITSET'),Num(15),nil),CastTo(Scalar('BITSET'),p1([v16]))),Scalar('BITSET')).V.Truth then begin
        StoreValue(v67.V.Deref.V.Field('res'),CastTo(Scalar('INTEGER'),p42([v67.V.Deref.V.Field('drn')])));
      end;
    end;
    function p80(const A: array of ICell): ICell; { monitor }
    begin
      Result:=nil;
      CheckCount(A,0);
      while True do begin
        ExCheckpoint;
        if Bool(ArcBinary('=',v67.V.Deref.V.Field('op'),H.Lookup('defRequest.READ')).V.Truth or ArcBinary('=',v67.V.Deref.V.Field('op'),H.Lookup('defRequest.WRITE')).V.Truth).V.Truth then begin
          p68([]);
        end
        else
        if ArcBinary('=',v67.V.Deref.V.Field('op'),H.Lookup('defRequest.FORMAT')).V.Truth then begin
          p78([]);
        end
        else begin
          StoreValue(v67.V.Deref.V.Field('res'),H.Lookup('defErrors.bad_parm'));
        end;
        H.Call('osKernel.send',[v39]);
        p13([v38,v37]);
      end;
    end;
    function p82(const A: array of ICell): ICell; { fill_spec }
    begin
      Result:=nil;
      CheckCount(A,0);
      StoreValue(v81.V.Deref.V.Field('drn'),Num(0));
      StoreValue(v81.V.Deref.V.Field('state'),Scalar('BITSET'));
      StoreValue(v81.V.Deref.V.Field('dsize'),ArcBinary('*',ArcBinary('*',Num(26),Num(256)),Num(77)));
      StoreValue(v81.V.Deref.V.Field('cyls'),Num(77));
      StoreValue(v81.V.Deref.V.Field('heads'),Num(1));
      StoreValue(v81.V.Deref.V.Field('secs'),Num(26));
      StoreValue(v81.V.Deref.V.Field('ssc'),Num(8));
      StoreValue(v81.V.Deref.V.Field('secsize'),Num(256));
      StoreValue(v81.V.Deref.V.Field('res_sec'),Num(0));
    end;
    function p83(const A: array of ICell): ICell; { doio }
    var
      v84: ICell;
      tmp85: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v84:=A[0];
      v84.V.Field('res').V.Put(H.Lookup('defErrors.ok'));
      tmp85 := v84.V.Field('op').V.Clone;
      if Matches(tmp85,H.Lookup('defRequest.NOP'),nil) then begin
      end else
      if Matches(tmp85,H.Lookup('defRequest.READ'),nil) or Matches(tmp85,H.Lookup('defRequest.WRITE'),nil) then begin
        v67.V.Put(Builtin('ADR',[v84]));
        p13([v37,v38]);
        H.Call('osKernel.wait',[v39]);
      end else
      if Matches(tmp85,H.Lookup('defRequest.MOUNT'),nil) then begin
      end else
      if Matches(tmp85,H.Lookup('defRequest.UNMOUNT'),nil) then begin
      end else
      if Matches(tmp85,H.Lookup('defRequest.POWER_OFF'),nil) then begin
      end else
      if Matches(tmp85,H.Lookup('defRequest.GET_SPEC'),nil) then begin
        p82([]);
      end else
      if Matches(tmp85,H.Lookup('defRequest.SET_SPEC'),nil) then begin
        p82([]);
        v84.V.Field('res').V.Put(H.Lookup('defErrors.inv_op'));
        Exit;
      end else
      if Matches(tmp85,H.Lookup('defRequest.FORMAT'),nil) then begin
        if ArcBinary('#',v84.V.Field('ofs'),Num(0)).V.Truth then begin
          v84.V.Field('res').V.Put(H.Lookup('defErrors.ok'));
          Exit;
        end;
        v67.V.Put(Builtin('ADR',[v84]));
        p13([v37,v38]);
        H.Call('osKernel.wait',[v39]);
      end else
      begin
        v84.V.Field('res').V.Put(H.Lookup('defErrors.inv_op'));
        Exit;
      end;
    end;
    function p86(const A: array of ICell): ICell; { define }
    var
      v87: ICell;
      v88: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v87:=Scalar('INTEGER');
      v88:=ArcVector(Num(0),Num(0),H.NewValue('osDrivers.port_ptr'));
      v32.V.Put(CastTo(Scalar('ADDRESS'),Num(4198400)));
      v33.V.Put(CastTo(Scalar('ADDRESS'),Num(4198912)));
      v35.V.Put(v19);
      v34.V.Put(v21);
      v36.V.Put(Num(2));
      if ArcBinary('#',H.Call('osDrivers.prepare',[Bool(True),AddRange(Scalar('BITSET'),Num(0),nil),v88]),H.Lookup('defErrors.ok')).V.Truth then begin
        Builtin('HALT',[Num(1)]);
      end;
      v81.V.Put(v88.V.Item(Num(0).V.N));
      Builtin('ASSERT',[ArcBinary('#',v81,Scalar('ADDRESS'))]);
      StoreValue(v81.V.Deref.V.Field('mode'),H.Lookup('osDrivers.disk'));
      StoreValue(v81.V.Deref.V.Field('doio'),Callback(@p83));
      StoreValue(v81.V.Deref.V.Field('name'),TextValue(#102#100));
      p82([]);
      if ArcBinary('#',H.Call('osDrivers.define',[v88]),H.Lookup('defErrors.ok')).V.Truth then begin
        Builtin('HALT',[Num(1)]);
      end;
      p46([Num(0)]);
    end;
    function p90(const A: array of ICell): ICell; { waitIPT }
      function p91(const A: array of ICell): ICell; { self }
      begin
        Result:=nil;
        CheckCount(A,0);
        Result:=H.Call('DK6fd4110.CODE.self.013824e3ba',A);
      end;
      function p92(const A: array of ICell): ICell; { setIPT }
      var
        v93: ICell;
      begin
        Result:=nil;
        CheckCount(A,0);
        v93:=Scalar('ADDRESS');
        v38.V.Put(p91([]));
        v93.V.Put(ArcBinary('*',v18,Num(2)));
        StoreValue(v93.V.Deref,v38);
        v93.V.Put(ArcBinary('+',v93,Num(1)));
        StoreValue(v93.V.Deref,Builtin('ADR',[v37]));
      end;
    begin
      Result:=nil;
      CheckCount(A,0);
      H.Call('osKernel.ini_signal',[v39,Scalar('BITSET'),Num(0)]);
      p92([]);
      H.Call('osKernel.suspend',[H.Call('osKernel.active',[]),ArcUnary('-',Num(1))]);
      p6([ArcBinary('-',v89,AddRange(Scalar('BITSET'),Num(1),nil))]);
      p80([]);
    end;
  begin
    Result:=nil;
    v16:=ArcBinary('DIV',Num(65144),Num(2));
    v17:=ArcBinary('+',v16,Num(1));
    v18:=ArcBinary('DIV',Num(180),Num(4));
    v19:=Num(256);
    v20:=Num(0);
    v21:=Num(256);
    v22:=Num(128);
    v23:=Num(26);
    v24:=Num(77);
    v25:=Num(1);
    v26:=Num(3);
    v27:=Num(5);
    v28:=Num(7);
    v29:=Num(9);
    v30:=Num(11);
    v31:=Num(15);
    v32:=Scalar('ADDRESS');
    v33:=Scalar('ADDRESS');
    v34:=Scalar('INTEGER');
    v35:=Scalar('INTEGER');
    v36:=Scalar('INTEGER');
    v37:=Scalar('ADDRESS');
    v38:=Scalar('ADDRESS');
    v39:=H.NewValue('osKernel.signal_rec');
    v67:=Scalar('ADDRESS');
    v81:=H.NewValue('osDrivers.port_ptr');
    v89:=Scalar('BITSET');
    v89.V.Put(p8([]));
    p6([ArcBinary('-',v89,AddRange(Scalar('BITSET'),Num(0),Num(1)))]);
    p86([]);
    p90([]);
    if Entry='inp' then Exit(p1(Args));
    if Entry='out' then Exit(p3(Args));
    if Entry='setm' then Exit(p6(Args));
    if Entry='getm' then Exit(p8(Args));
    if Entry='move' then Exit(p9(Args));
    if Entry='transfer' then Exit(p13(Args));
    if Entry='rdy' then Exit(p40(Args));
    if Entry='geterror' then Exit(p42(Args));
    if Entry='reset' then Exit(p46(Args));
    if Entry='put_cmd' then Exit(p48(Args));
    if Entry='read_sec' then Exit(p54(Args));
    if Entry='write_sec' then Exit(p56(Args));
    if Entry='Retry' then Exit(p58(Args));
    if Entry='TryIO' then Exit(p63(Args));
    if Entry='rw' then Exit(p68(Args));
    if Entry='form' then Exit(p78(Args));
    if Entry='monitor' then Exit(p80(Args));
    if Entry='fill_spec' then Exit(p82(Args));
    if Entry='doio' then Exit(p83(Args));
    if Entry='define' then Exit(p86(Args));
    if Entry='waitIPT' then Exit(p90(Args));
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['DK6fd4110.CODE.getm.a66b56f450']);
  H.Require(['DK6fd4110.CODE.inp.e01f0ec0ae']);
  H.Require(['DK6fd4110.CODE.out.577a97afab']);
  H.Require(['DK6fd4110.CODE.self.013824e3ba']);
  H.Require(['DK6fd4110.CODE.setm.0b9ad13b44']);
  H.Require(['DK6fd4110.CODE.transfer.ecb09ad4c6']);
  H.Require(['defErrors.bad_block']);
  H.Require(['defErrors.bad_parm']);
  H.Require(['defErrors.data_crc']);
  H.Require(['defErrors.head_crc']);
  H.Require(['defErrors.hw_fail']);
  H.Require(['defErrors.inv_dad']);
  H.Require(['defErrors.inv_dma']);
  H.Require(['defErrors.inv_op']);
  H.Require(['defErrors.io_error']);
  H.Require(['defErrors.miss_sid']);
  H.Require(['defErrors.not_ready']);
  H.Require(['defErrors.ok']);
  H.Require(['defErrors.seek_0']);
  H.Require(['defErrors.seek_err']);
  H.Require(['defErrors.write_pro']);
  H.Require(['defRequest.FORMAT']);
  H.Require(['defRequest.GET_SPEC']);
  H.Require(['defRequest.MOUNT']);
  H.Require(['defRequest.NOP']);
  H.Require(['defRequest.POWER_OFF']);
  H.Require(['defRequest.READ']);
  H.Require(['defRequest.REQUEST']);
  H.Require(['defRequest.SET_SPEC']);
  H.Require(['defRequest.UNMOUNT']);
  H.Require(['defRequest.WRITE']);
  H.Require(['osDrivers.define']);
  H.Require(['osDrivers.disk']);
  H.Require(['osDrivers.port_ptr']);
  H.Require(['osDrivers.prepare']);
  H.Require(['osKernel.active']);
  H.Require(['osKernel.ini_signal']);
  H.Require(['osKernel.send']);
  H.Require(['osKernel.signal_rec']);
  H.Require(['osKernel.suspend']);
  H.Require(['osKernel.wait']);
  Result:=Main([]);
end;
end.

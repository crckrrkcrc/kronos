unit DK6dq615;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
implementation
uses ExArchive,ExKronos;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { DK6dq615 }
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
    v14: ICell;
    v15: ICell;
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
    v99: ICell;
    v102: ICell;
    function p40(const A: array of ICell): ICell; { inp }
    var
      v41: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v41:=A[0].V.Clone;
      Result:=H.Call('DK6dq615.CODE.inp.e01f0ec0ae',A);
    end;
    function p42(const A: array of ICell): ICell; { out }
    var
      v43: ICell;
      v44: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v43:=A[0].V.Clone;
      v44:=A[1].V.Clone;
      Result:=H.Call('DK6dq615.CODE.out.577a97afab',A);
    end;
    function p45(const A: array of ICell): ICell; { getm }
    begin
      Result:=nil;
      CheckCount(A,0);
      Result:=H.Call('DK6dq615.CODE.getm.a66b56f450',A);
    end;
    function p46(const A: array of ICell): ICell; { setm }
    var
      v47: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v47:=A[0].V.Clone;
      Result:=H.Call('DK6dq615.CODE.setm.0b9ad13b44',A);
    end;
    function p48(const A: array of ICell): ICell; { transfer }
    var
      v49: ICell;
      v50: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v49:=A[0];
      v50:=A[1];
      Result:=H.Call('DK6dq615.CODE.transfer.ecb09ad4c6',A);
    end;
    function p51(const A: array of ICell): ICell; { move }
    var
      v52: ICell;
      v53: ICell;
      v54: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v52:=A[0].V.Clone;
      v53:=A[1].V.Clone;
      v54:=A[2].V.Clone;
      ArcMove(A[0],A[1],A[2]);
    end;
    function p55(const A: array of ICell): ICell; { not_ready }
    var
      v56: ICell;
      v57: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v56:=A[0].V.Clone;
      v57:=Scalar('INTEGER');
      v57.V.Put(Num(128));
      repeat
        ExCheckpoint;
        Builtin('DEC',[v57]);
      until Bool(ArcBinary('#',ArcBinary('*',AddRange(Scalar('BITSET'),Num(7),nil),p40([v2])),Scalar('BITSET')).V.Truth or ArcBinary('=',v57,Num(0)).V.Truth).V.Truth;
      while Bool(ArcBinary('=',ArcBinary('*',AddRange(Scalar('BITSET'),Num(7),nil),p40([v2])),Scalar('BITSET')).V.Truth and ArcBinary('>',v56,Num(0)).V.Truth).V.Truth do begin
        ExCheckpoint;
        H.Call('osKernel.delay',[Num(1)]);
        Builtin('DEC',[v56]);
      end;
      Exit(ArcBinary('=',ArcBinary('*',AddRange(Scalar('BITSET'),Num(7),nil),p40([v2])),Scalar('BITSET')).V.Clone);
    end;
    function p58(const A: array of ICell): ICell; { reset }
    var
      v59: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v59:=Scalar('BITSET');
      v59.V.Put(p45([]));
      p46([ArcBinary('-',v59,AddRange(AddRange(Scalar('BITSET'),Num(0),nil),Num(1),nil))]);
      p42([v6,v33]);
      p46([v59]);
      if p55([Num(100)]).V.Truth then begin
        Exit;
      end;
      p42([v2,ArcBinary('-',v28,Num(64))]);
      if p55([Num(50)]).V.Truth then begin
      end;
      p42([v2,Num(32768)]);
    end;
    function p60(const A: array of ICell): ICell; { error }
    var
      v61: ICell;
      function p62(const A: array of ICell): ICell; { unpack }
      var
        v63: ICell;
        v64: ICell;
        v65: ICell;
      begin
        Result:=nil;
        CheckCount(A,2);
        v63:=A[0].V.Clone;
        v64:=A[1].V.Clone;
        v65:=Scalar('INTEGER');
        v65.V.Put(Num(0));
        while ArcBinary('<=',v65,Builtin('HIGH',[v64])).V.Truth do begin
          ExCheckpoint;
          if ArcBinary('#',ArcBinary('*',v63,AddRange(Scalar('BITSET'),Num(0),nil)),Scalar('BITSET')).V.Truth then begin
            v61.V.Put(ArcBinary('+',v61,CastTo(Scalar('BITSET'),v64.V.Item(v65.V.N))));
          end;
          v63.V.Put(ArcBinary('>>',v63,Num(1)));
          Builtin('INC',[v65]);
        end;
      end;
    begin
      Result:=nil;
      CheckCount(A,0);
      v61:=Scalar('BITSET');
      v61.V.Put(CastTo(Scalar('BITSET'),H.Lookup('defErrors.io_error')));
      p62([ArcBinary('>>',p40([v6]),Num(10)),v7]);
      p62([p40([v9]),v10]);
      p42([v2,Num(32768)]);
      Exit(v61.V.Clone);
    end;
    function p66(const A: array of ICell): ICell; { dma }
    var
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
    begin
      Result:=nil;
      CheckCount(A,5);
      v67:=A[0].V.Clone;
      v68:=A[1].V.Clone;
      v69:=A[2].V.Clone;
      v70:=A[3].V.Clone;
      v71:=A[4].V.Clone;
      v72:=Scalar('INTEGER');
      v73:=Scalar('INTEGER');
      v74:=Scalar('INTEGER');
      v75:=Scalar('INTEGER');
      v76:=Scalar('INTEGER');
      v77:=Scalar('INTEGER');
      v72.V.Put(ArcBinary('MOD',v69,v25));
      v77.V.Put(ArcBinary('DIV',v69,v25));
      v73.V.Put(ArcBinary('DIV',v77,v22));
      v77.V.Put(ArcBinary('MOD',v77,v22));
      v74.V.Put(CastTo(Scalar('INTEGER'),ArcBinary('*',CastTo(Scalar('BITSET'),ArcBinary('>>',ArcBinary('*',v70,Num(4)),Num(16))),AddRange(Scalar('BITSET'),Num(0),Num(5)))));
      v76.V.Put(ArcBinary('<<',CastTo(Scalar('INTEGER'),ArcBinary('*',CastTo(Scalar('BITSET'),v74),AddRange(Scalar('BITSET'),Num(0),Num(1)))),Num(8)));
      v75.V.Put(v27);
      while True do begin
        ExCheckpoint;
        if p55([Num(50)]).V.Truth then begin
          Exit(CastTo(Scalar('BITSET'),H.Lookup('defErrors.time_out')).V.Clone);
        end;
        p42([v4,ArcBinary('*',v70,Num(4))]);
        p42([v3,ArcUnary('-',ArcBinary('*',v71,ArcBinary('DIV',v23,Num(2))))]);
        p42([v12,ArcBinary('+',v73,Num(32768))]);
        p42([v5,ArcBinary('+',v72,CastTo(Scalar('INTEGER'),ArcBinary('<<',v77,Num(8))))]);
        p42([v13,v74]);
        p42([v2,ArcBinary('+',CastTo(Scalar('INTEGER'),CastTo(Scalar('BITSET'),v67)),v76)]);
        H.Call('osKernel.wait',[v37]);
        if ArcBinary('=',ArcBinary('*',AddRange(Scalar('BITSET'),Num(15),nil),p40([v2])),Scalar('BITSET')).V.Truth then begin
          Exit(Scalar('BITSET').V.Clone);
        end;
        if ArcBinary('=',v75,Num(0)).V.Truth then begin
          Exit(p60([]).V.Clone);
        end;
        p42([v2,Num(32768)]);
        Builtin('DEC',[v75]);
        if ArcBinary('=',ArcBinary('MOD',v75,Num(4)),Num(0)).V.Truth then begin
          p58([]);
        end;
      end;
      Exit(CastTo(Scalar('BITSET'),H.Lookup('defErrors.ok')).V.Clone);
    end;
    function p78(const A: array of ICell): ICell; { read }
    var
      v79: ICell;
      v80: ICell;
      v81: ICell;
      v82: ICell;
      v83: ICell;
      v84: ICell;
      v85: ICell;
      v86: ICell;
      tmp87: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v79:=A[0];
      v80:=Scalar('INTEGER');
      v81:=Scalar('INTEGER');
      v82:=Scalar('BOOLEAN');
      v83:=Scalar('ADDRESS');
      v84:=Scalar('INTEGER');
      v85:=Scalar('BITSET');
      v86:=Scalar('INTEGER');
      v82.V.Put(Bool(ArcBinary('>=',v79.V.Field('buf'),v34).V.Truth and ArcBinary('<',ArcBinary('+',v79.V.Field('buf'),ArcBinary('*',v79.V.Field('len'),v24)),ArcBinary('+',v34,v35)).V.Truth));
      if v82.V.Truth then begin
        v86.V.Put(ArcBinary('DIV',ArcBinary('*',Num(64),v20),v24));
      end
      else begin
        v86.V.Put(ArcBinary('DIV',ArcBinary('*',Num(4),v20),v24));
      end;
      tmp87:=v79;
      v83.V.Put(ArcField(H,[tmp87],'buf','DK6dq615.buf'));
      v84.V.Put(ArcField(H,[tmp87],'len','DK6dq615.len'));
      v85.V.Put(Scalar('BITSET'));
      while ArcBinary('>',v84,Num(0)).V.Truth do begin
        ExCheckpoint;
        if ArcBinary('>',v84,v86).V.Truth then begin
          v80.V.Put(v86);
        end
        else begin
          v80.V.Put(v84);
        end;
        if v82.V.Truth then begin
          v85.V.Put(ArcBinary('+',p66([v30,ArcField(H,[tmp87],'drn','DK6dq615.drn'),ArcField(H,[tmp87],'ofs','DK6dq615.ofs'),v83,v80]),v85));
        end
        else begin
          v85.V.Put(ArcBinary('+',p66([v30,ArcField(H,[tmp87],'drn','DK6dq615.drn'),ArcField(H,[tmp87],'ofs','DK6dq615.ofs'),v36,v80]),v85));
          p51([v83,v36,ArcBinary('*',v80,v24)]);
        end;
        Builtin('INC',[ArcField(H,[tmp87],'ofs','DK6dq615.ofs'),v80]);
        Builtin('DEC',[v84,v80]);
        Builtin('INC',[v83,v24]);
      end;
      ArcField(H,[tmp87],'res','DK6dq615.res').V.Put(CastTo(Scalar('INTEGER'),v85));
    end;
    function p88(const A: array of ICell): ICell; { write }
    var
      v89: ICell;
      v90: ICell;
      v91: ICell;
      v92: ICell;
      v93: ICell;
      v94: ICell;
      v95: ICell;
      v96: ICell;
      v97: ICell;
      tmp98: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v89:=A[0];
      v90:=Scalar('INTEGER');
      v91:=Scalar('ADDRESS');
      v92:=Scalar('INTEGER');
      v93:=Scalar('BOOLEAN');
      v94:=Scalar('ADDRESS');
      v95:=Scalar('INTEGER');
      v96:=Scalar('BITSET');
      v97:=Scalar('INTEGER');
      v93.V.Put(Bool(ArcBinary('>=',v89.V.Field('buf'),v34).V.Truth and ArcBinary('<',ArcBinary('+',v89.V.Field('buf'),ArcBinary('*',v89.V.Field('len'),v24)),ArcBinary('+',v34,v35)).V.Truth));
      if v93.V.Truth then begin
        v97.V.Put(ArcBinary('DIV',ArcBinary('*',Num(64),v20),v24));
      end
      else begin
        v97.V.Put(ArcBinary('DIV',ArcBinary('*',Num(4),v20),v24));
      end;
      tmp98:=v89;
      v94.V.Put(ArcField(H,[tmp98],'buf','DK6dq615.buf'));
      v95.V.Put(ArcField(H,[tmp98],'len','DK6dq615.len'));
      v96.V.Put(Scalar('BITSET'));
      while ArcBinary('>',v95,Num(0)).V.Truth do begin
        ExCheckpoint;
        if ArcBinary('>',v95,v97).V.Truth then begin
          v90.V.Put(v97);
        end
        else begin
          v90.V.Put(v95);
        end;
        if v93.V.Truth then begin
          v91.V.Put(v94);
        end
        else begin
          v91.V.Put(v36);
          p51([v91,v94,ArcBinary('*',v90,v24)]);
        end;
        v96.V.Put(ArcBinary('+',p66([v31,ArcField(H,[tmp98],'drn','DK6dq615.drn'),ArcField(H,[tmp98],'ofs','DK6dq615.ofs'),v91,v90]),v96));
        Builtin('INC',[ArcField(H,[tmp98],'ofs','DK6dq615.ofs'),v90]);
        Builtin('DEC',[v95,v90]);
        Builtin('INC',[v94,v24]);
      end;
      ArcField(H,[tmp98],'res','DK6dq615.res').V.Put(CastTo(Scalar('INTEGER'),v96));
    end;
    function p100(const A: array of ICell): ICell; { park_drv }
    var
      v101: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v101:=H.NewValue('defRequest.REQUEST');
      v101.V.Field('buf').V.Put(CastTo(Scalar('ADDRESS'),v36));
      v101.V.Field('drn').V.Put(Num(0));
      v101.V.Field('op').V.Put(H.Lookup('defRequest.READ'));
      v101.V.Field('pos').V.Put(Num(0));
      v101.V.Field('res').V.Put(H.Lookup('defErrors.ok'));
      v101.V.Field('len').V.Put(Num(1));
      v101.V.Field('ofs').V.Put(ArcBinary('+',ArcBinary('*',ArcBinary('+',Num(0),ArcBinary('*',v22,Num(1024))),v25),Num(0)));
      p78([v101]);
      v99.V.Put(Bool(True));
    end;
    function p103(const A: array of ICell): ICell; { fill_spec }
    begin
      Result:=nil;
      CheckCount(A,0);
      StoreValue(v102.V.Deref.V.Field('state'),Scalar('BITSET'));
      StoreValue(v102.V.Deref.V.Field('dsize'),ArcBinary('*',ArcBinary('*',ArcBinary('*',v22,v26),v25),v23));
      StoreValue(v102.V.Deref.V.Field('cyls'),v26);
      StoreValue(v102.V.Deref.V.Field('heads'),v22);
      StoreValue(v102.V.Deref.V.Field('secs'),v25);
      StoreValue(v102.V.Deref.V.Field('ssc'),v21);
      StoreValue(v102.V.Deref.V.Field('secsize'),v23);
      StoreValue(v102.V.Deref.V.Field('res_sec'),Num(0));
    end;
    function p104(const A: array of ICell): ICell; { doio }
    var
      v105: ICell;
      tmp106: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v105:=A[0];
      if Bool(v99.V.Truth and ArcBinary('#',v105.V.Field('op'),H.Lookup('defRequest.POWER_OFF')).V.Truth).V.Truth then begin
        v105.V.Field('res').V.Put(H.Lookup('defErrors.ill_access'));
        Exit;
      end;
      v105.V.Field('res').V.Put(H.Lookup('defErrors.ok'));
      tmp106 := v105.V.Field('op').V.Clone;
      if Matches(tmp106,H.Lookup('defRequest.NOP'),nil) then begin
      end else
      if Matches(tmp106,H.Lookup('defRequest.READ'),nil) then begin
        p78([v105]);
      end else
      if Matches(tmp106,H.Lookup('defRequest.WRITE'),nil) then begin
        p88([v105]);
      end else
      if Matches(tmp106,H.Lookup('defRequest.MOUNT'),nil) then begin
        p58([]);
      end else
      if Matches(tmp106,H.Lookup('defRequest.UNMOUNT'),nil) then begin
        p58([]);
      end else
      if Matches(tmp106,H.Lookup('defRequest.POWER_OFF'),nil) then begin
        p100([]);
      end else
      if Matches(tmp106,H.Lookup('defRequest.GET_SPEC'),nil) then begin
        p103([]);
      end else
      if Matches(tmp106,H.Lookup('defRequest.SET_SPEC'),nil) then begin
        p103([]);
        v105.V.Field('res').V.Put(H.Lookup('defErrors.inv_op'));
        Exit;
      end else
      begin
        v105.V.Field('res').V.Put(H.Lookup('defErrors.inv_op'));
        Exit;
      end;
    end;
    function p107(const A: array of ICell): ICell; { WaitIPT }
      function p108(const A: array of ICell): ICell; { self }
      begin
        Result:=nil;
        CheckCount(A,0);
        Result:=H.Call('DK6dq615.CODE.self.013824e3ba',A);
      end;
      function p109(const A: array of ICell): ICell; { setIPT }
      var
        v110: ICell;
      begin
        Result:=nil;
        CheckCount(A,0);
        v110:=Scalar('ADDRESS');
        v39.V.Put(p108([]));
        v110.V.Put(ArcBinary('*',v1,Num(2)));
        StoreValue(v110.V.Deref,v39);
        v110.V.Put(ArcBinary('+',v110,Num(1)));
        StoreValue(v110.V.Deref,Builtin('ADR',[v38]));
      end;
    begin
      Result:=nil;
      CheckCount(A,0);
      H.Call('osKernel.ini_signal',[v37,Scalar('BITSET'),Num(0)]);
      p46([ArcBinary('-',p45([]),AddRange(Scalar('BITSET'),Num(0),Num(1)))]);
      p109([]);
      H.Call('osKernel.suspend',[H.Call('osKernel.active',[]),ArcUnary('-',Num(1))]);
      while True do begin
        ExCheckpoint;
        H.Call('osKernel.send',[v37]);
        p48([v39,v38]);
      end;
    end;
    function p111(const A: array of ICell): ICell; { define }
    var
      v112: ICell;
      v113: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v112:=Scalar('INTEGER');
      v113:=ArcVector(Num(0),Num(0),H.NewValue('osDrivers.port_ptr'));
      v99.V.Put(Bool(False));
      if ArcBinary('#',H.Call('osDrivers.prepare',[Bool(True),AddRange(Scalar('BITSET'),Num(0),nil),v113]),H.Lookup('defErrors.ok')).V.Truth then begin
        Builtin('HALT',[Num(1)]);
      end;
      v102.V.Put(v113.V.Item(Num(0).V.N));
      Builtin('ASSERT',[ArcBinary('#',v102,Scalar('ADDRESS'))]);
      StoreValue(v102.V.Deref.V.Field('mode'),H.Lookup('osDrivers.disk'));
      StoreValue(v102.V.Deref.V.Field('doio'),Callback(@p104));
      StoreValue(v102.V.Deref.V.Field('name'),TextValue(#100#107));
      StoreValue(v102.V.Deref.V.Field('drn'),Num(0));
      p103([]);
      if ArcBinary('#',H.Call('osDrivers.define',[v113]),H.Lookup('defErrors.ok')).V.Truth then begin
        Builtin('HALT',[Num(1)]);
      end;
      p42([v6,v33]);
    end;
  begin
    Result:=nil;
    v1:=ArcBinary('DIV',Num(136),Num(4));
    v2:=ArcBinary('DIV',Num(65312),Num(2));
    v3:=ArcBinary('DIV',Num(65314),Num(2));
    v4:=ArcBinary('DIV',Num(65316),Num(2));
    v5:=ArcBinary('DIV',Num(65318),Num(2));
    v6:=ArcBinary('DIV',Num(65320),Num(2));
    v7:=ArcArray(ArcVector(Num(0),Num(-1),Scalar('INTEGER')),[H.Lookup('defErrors.prog_err'),H.Lookup('defErrors.inv_dma'),H.Lookup('defErrors.inv_dad'),H.Lookup('defErrors.ok'),H.Lookup('defErrors.chk_err')]);
    v8:=ArcBinary('DIV',Num(65322),Num(2));
    v9:=ArcBinary('DIV',Num(65324),Num(2));
    v10:=ArcArray(ArcVector(Num(0),Num(-1),Scalar('INTEGER')),[H.Lookup('defErrors.inv_op'),H.Lookup('defErrors.seek_err'),H.Lookup('defErrors.ok'),H.Lookup('defErrors.ok'),H.Lookup('defErrors.ok'),H.Lookup('defErrors.hw_fail'),H.Lookup('defErrors.ecc_err'),H.Lookup('defErrors.bad_block'),H.Lookup('defErrors.head_crc'),H.Lookup('defErrors.inv_dad'),H.Lookup('defErrors.inv_dad'),H.Lookup('defErrors.write_pro'),H.Lookup('defErrors.ok'),H.Lookup('defErrors.miss_sid'),H.Lookup('defErrors.unsafe'),H.Lookup('defErrors.data_crc')]);
    v11:=ArcBinary('DIV',Num(65326),Num(2));
    v12:=ArcBinary('DIV',Num(65328),Num(2));
    v13:=ArcBinary('DIV',Num(65330),Num(2));
    v14:=ArcBinary('DIV',Num(65332),Num(2));
    v15:=ArcBinary('DIV',Num(65334),Num(2));
    v16:=ArcBinary('DIV',Num(65336),Num(2));
    v17:=ArcBinary('DIV',Num(65338),Num(2));
    v18:=ArcBinary('DIV',Num(65340),Num(2));
    v19:=ArcBinary('DIV',Num(65342),Num(2));
    v20:=Num(256);
    v21:=Num(9);
    v22:=Num(5);
    v23:=CastTo(Scalar('INTEGER'),ArcBinary('<<',Num(1),v21));
    v24:=ArcBinary('DIV',v23,Num(4));
    v25:=Num(16);
    v26:=Num(1024);
    v27:=Num(16);
    v28:=Num(69);
    v29:=Num(75);
    v30:=Num(81);
    v31:=Num(83);
    v32:=Num(89);
    v33:=Num(32);
    v34:=Num(4194304);
    v35:=Num(1048576);
    v36:=Num(4194304);
    v37:=H.NewValue('osKernel.signal_rec');
    v38:=H.NewValue('osKernel.process');
    v39:=H.NewValue('osKernel.process');
    v99:=Scalar('BOOLEAN');
    v102:=H.NewValue('osDrivers.port_ptr');
    Builtin('ASSERT',[ArcBinary('>',v27,Num(0))]);
    p111([]);
    p107([]);
    if Entry='inp' then Exit(p40(Args));
    if Entry='out' then Exit(p42(Args));
    if Entry='getm' then Exit(p45(Args));
    if Entry='setm' then Exit(p46(Args));
    if Entry='transfer' then Exit(p48(Args));
    if Entry='move' then Exit(p51(Args));
    if Entry='not_ready' then Exit(p55(Args));
    if Entry='reset' then Exit(p58(Args));
    if Entry='error' then Exit(p60(Args));
    if Entry='dma' then Exit(p66(Args));
    if Entry='read' then Exit(p78(Args));
    if Entry='write' then Exit(p88(Args));
    if Entry='park_drv' then Exit(p100(Args));
    if Entry='fill_spec' then Exit(p103(Args));
    if Entry='doio' then Exit(p104(Args));
    if Entry='WaitIPT' then Exit(p107(Args));
    if Entry='define' then Exit(p111(Args));
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['DK6dq615.CODE.getm.a66b56f450']);
  H.Require(['DK6dq615.CODE.inp.e01f0ec0ae']);
  H.Require(['DK6dq615.CODE.out.577a97afab']);
  H.Require(['DK6dq615.CODE.self.013824e3ba']);
  H.Require(['DK6dq615.CODE.setm.0b9ad13b44']);
  H.Require(['DK6dq615.CODE.transfer.ecb09ad4c6']);
  H.Require(['defErrors.bad_block']);
  H.Require(['defErrors.chk_err']);
  H.Require(['defErrors.data_crc']);
  H.Require(['defErrors.ecc_err']);
  H.Require(['defErrors.head_crc']);
  H.Require(['defErrors.hw_fail']);
  H.Require(['defErrors.ill_access']);
  H.Require(['defErrors.inv_dad']);
  H.Require(['defErrors.inv_dma']);
  H.Require(['defErrors.inv_op']);
  H.Require(['defErrors.io_error']);
  H.Require(['defErrors.miss_sid']);
  H.Require(['defErrors.ok']);
  H.Require(['defErrors.prog_err']);
  H.Require(['defErrors.seek_err']);
  H.Require(['defErrors.time_out']);
  H.Require(['defErrors.unsafe']);
  H.Require(['defErrors.write_pro']);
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
  H.Require(['osKernel.delay']);
  H.Require(['osKernel.ini_signal']);
  H.Require(['osKernel.process']);
  H.Require(['osKernel.send']);
  H.Require(['osKernel.signal_rec']);
  H.Require(['osKernel.suspend']);
  H.Require(['osKernel.wait']);
  Result:=Main([]);
end;
end.

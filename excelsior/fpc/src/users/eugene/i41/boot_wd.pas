unit boot_wd;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
implementation
uses ExArchive,ExKronos;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { bootDSK }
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
    v40: ICell;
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
    v51: ICell;
    v52: ICell;
    v53: ICell;
    v54: ICell;
    v55: ICell;
    function p56(const A: array of ICell): ICell; { out }
    var
      v57: ICell;
      v58: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v57:=A[0].V.Clone;
      v58:=A[1].V.Clone;
      Result:=H.Call('bootDSK.CODE.out.3bb4221452',A);
    end;
    function p59(const A: array of ICell): ICell; { inp }
    var
      v60: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v60:=A[0].V.Clone;
      Result:=H.Call('bootDSK.CODE.inp.c9a459984f',A);
    end;
    function p61(const A: array of ICell): ICell; { setm }
    var
      v62: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v62:=A[0].V.Clone;
      Result:=H.Call('bootDSK.CODE.setm.f6f1f148ad',A);
    end;
    function p63(const A: array of ICell): ICell; { getm }
    begin
      Result:=nil;
      CheckCount(A,0);
      Result:=H.Call('bootDSK.CODE.getm.30891d1675',A);
    end;
    function p64(const A: array of ICell): ICell; { MOVE }
    var
      v65: ICell;
      v66: ICell;
      v67: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v65:=A[0].V.Clone;
      v66:=A[1].V.Clone;
      v67:=A[2].V.Clone;
      ArcMove(A[0],A[1],A[2]);
    end;
    function p68(const A: array of ICell): ICell; { put }
    var
      v69: ICell;
      v70: ICell;
      v71: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v69:=A[0].V.Clone;
      v70:=A[1].V.Clone;
      v71:=Scalar('ADDRESS');
      if Builtin('ODD',[v69]).V.Truth then begin
        v71.V.Put(CastTo(Scalar('ADDRESS'),Num(15954432)));
        Builtin('DEC',[v69]);
      end
      else begin
        v71.V.Put(CastTo(Scalar('ADDRESS'),Num(15953920)));
      end;
      StoreValue(v71.V.Deref.V.Item(v69.V.N),v70);
    end;
    function p72(const A: array of ICell): ICell; { get }
    var
      v73: ICell;
      v74: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v73:=A[0].V.Clone;
      v74:=Scalar('ADDRESS');
      if Builtin('ODD',[v73]).V.Truth then begin
        v74.V.Put(CastTo(Scalar('ADDRESS'),Num(15954432)));
        Builtin('DEC',[v73]);
      end
      else begin
        v74.V.Put(CastTo(Scalar('ADDRESS'),Num(15953920)));
      end;
      Exit(v74.V.Deref.V.Item(v73.V.N).V.Clone);
    end;
    function p75(const A: array of ICell): ICell; { seek0 }
    var
      v76: ICell;
      v77: ICell;
      v78: ICell;
      tmp79: Integer;
      tmp80: Integer;
    begin
      Result:=nil;
      CheckCount(A,1);
      v76:=A[0].V.Clone;
      v77:=Scalar('INTEGER');
      v78:=Scalar('INTEGER');
      v52.V.Item(v76.V.N).V.Put(ArcUnary('-',Num(1)));
      if ArcBinary('=',v76,Num(0)).V.Truth then begin
        v53.V.Put(ArcBinary('-',ArcBinary('+',v53,AddRange(Scalar('BITSET'),v11,nil)),AddRange(Scalar('BITSET'),v12,nil)));
      end
      else begin
        v53.V.Put(ArcBinary('+',ArcBinary('-',v53,AddRange(Scalar('BITSET'),v11,nil)),AddRange(Scalar('BITSET'),v12,nil)));
      end;
      Builtin('EXCL',[v53,v17]);
      p56([v7,v53]);
      if ArcBinary('IN',Num(1),p59([v9])).V.Truth then begin
        Exit(v50.V.Clone);
      end;
      if ArcBinary('IN',Num(3),p59([v9])).V.Truth then begin
        Exit(v50.V.Clone);
      end;
      v77.V.Put(Num(4000));
      while ArcBinary('IN',Num(0),p59([v9])).V.Truth do begin
        ExCheckpoint;
        if ArcBinary('=',v77,Num(0)).V.Truth then begin
          Exit(v44.V.Clone);
        end;
        Builtin('INCL',[v53,v13]);
        p56([v7,v53]);
        Builtin('EXCL',[v53,v13]);
        p56([v7,v53]);
        v78.V.Put(Num(0));
        tmp79 := v5.V.N;
        tmp80 := Num(1).V.N;
        while InLoop(v78,tmp79,tmp80) do begin
          ExCheckpoint;
          Advance(v78,tmp80);
        end;
        Builtin('DEC',[v77]);
      end;
      v78.V.Put(Num(50000));
      repeat
        ExCheckpoint;
        Builtin('DEC',[v78]);
        if ArcBinary('=',v78,Num(0)).V.Truth then begin
          Exit(v43.V.Clone);
        end;
      until ArcUnary('NOT',ArcBinary('IN',Num(2),p59([v9]))).V.Truth;
      v52.V.Item(v76.V.N).V.Put(Num(0));
      Exit(Bool(False).V.Clone);
    end;
    function p81(const A: array of ICell): ICell; { seek }
    var
      v82: ICell;
      v83: ICell;
      v84: ICell;
      v85: ICell;
      v86: ICell;
      tmp87: Integer;
      tmp88: Integer;
    begin
      Result:=nil;
      CheckCount(A,2);
      v82:=A[0].V.Clone;
      v83:=A[1].V.Clone;
      v84:=Scalar('INTEGER');
      v85:=Scalar('INTEGER');
      v86:=Scalar('BOOLEAN');
      if ArcBinary('<',v52.V.Item(v82.V.N),Num(0)).V.Truth then begin
        v86.V.Put(p75([v82]));
        if v86.V.Truth then begin
          Exit(v86.V.Clone);
        end;
        v52.V.Item(v82.V.N).V.Put(Num(0));
      end;
      v84.V.Put(ArcBinary('-',v83,v52.V.Item(v82.V.N)));
      v52.V.Item(v82.V.N).V.Put(ArcUnary('-',Num(1)));
      if ArcBinary('=',v82,Num(0)).V.Truth then begin
        v53.V.Put(ArcBinary('-',ArcBinary('+',v53,AddRange(Scalar('BITSET'),v11,nil)),AddRange(Scalar('BITSET'),v12,nil)));
      end
      else begin
        v53.V.Put(ArcBinary('+',ArcBinary('-',v53,AddRange(Scalar('BITSET'),v11,nil)),AddRange(Scalar('BITSET'),v12,nil)));
      end;
      p56([v7,v53]);
      if ArcBinary('IN',Num(1),p59([v9])).V.Truth then begin
        Exit(v50.V.Clone);
      end;
      if ArcBinary('IN',Num(3),p59([v9])).V.Truth then begin
        Exit(v50.V.Clone);
      end;
      if ArcBinary('<',v84,Num(0)).V.Truth then begin
        v84.V.Put(ArcUnary('-',v84));
        Builtin('EXCL',[v53,v17]);
      end
      else begin
        Builtin('INCL',[v53,v17]);
      end;
      p56([v7,v53]);
      while ArcBinary('>',v84,Num(0)).V.Truth do begin
        ExCheckpoint;
        Builtin('INCL',[v53,v13]);
        p56([v7,v53]);
        Builtin('EXCL',[v53,v13]);
        p56([v7,v53]);
        Builtin('DEC',[v84]);
        v85.V.Put(Num(0));
        tmp87 := v5.V.N;
        tmp88 := Num(1).V.N;
        while InLoop(v85,tmp87,tmp88) do begin
          ExCheckpoint;
          Advance(v85,tmp88);
        end;
      end;
      v85.V.Put(Num(20000));
      repeat
        ExCheckpoint;
        Builtin('DEC',[v85]);
        if ArcBinary('=',v85,Num(0)).V.Truth then begin
          Exit(v43.V.Clone);
        end;
      until ArcUnary('NOT',ArcBinary('IN',Num(2),p59([v9]))).V.Truth;
      v52.V.Item(v82.V.N).V.Put(v83);
      Exit(Bool(False).V.Clone);
    end;
    function p89(const A: array of ICell): ICell; { move_head }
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
      v92:=Scalar('BOOLEAN');
      v93:=Scalar('INTEGER');
      v93.V.Put(ArcBinary('MOD',v91,v54.V.Item(v90.V.N).V.Field('heads')));
      v92.V.Put(p81([v90,ArcBinary('DIV',v91,v54.V.Item(v90.V.N).V.Field('heads'))]));
      if ArcBinary('IN',Num(0),CastTo(Scalar('BITSET'),v93)).V.Truth then begin
        Builtin('INCL',[v53,v14]);
      end
      else begin
        Builtin('EXCL',[v53,v14]);
      end;
      if ArcBinary('IN',Num(1),CastTo(Scalar('BITSET'),v93)).V.Truth then begin
        Builtin('INCL',[v53,v15]);
      end
      else begin
        Builtin('EXCL',[v53,v15]);
      end;
      p56([v7,v53]);
      Exit(v92.V.Clone);
    end;
    function p94(const A: array of ICell): ICell; { read_sec }
    var
      v95: ICell;
      v96: ICell;
      v97: ICell;
      v98: ICell;
      v99: ICell;
      v100: ICell;
      v101: ICell;
      v102: ICell;
      v103: ICell;
      v104: ICell;
      tmp105: Integer;
      tmp106: Integer;
      tmp107: Integer;
      tmp108: Integer;
      tmp109: Integer;
      tmp110: Integer;
    begin
      Result:=nil;
      CheckCount(A,3);
      v95:=A[0].V.Clone;
      v96:=A[1].V.Clone;
      v97:=A[2].V.Clone;
      v98:=Scalar('BOOLEAN');
      v99:=Scalar('INTEGER');
      v100:=Scalar('INTEGER');
      v101:=Scalar('INTEGER');
      v102:=Scalar('ADDRESS');
      v103:=Scalar('ADDRESS');
      v104:=Scalar('ADDRESS');
      v101.V.Put(ArcBinary('DIV',v96,v54.V.Item(v95.V.N).V.Field('secno')));
      v96.V.Put(ArcBinary('MOD',v96,v54.V.Item(v95.V.N).V.Field('secno')));
      v98.V.Put(p89([v95,v101]));
      if v98.V.Truth then begin
        Exit(v98.V.Clone);
      end;
      v103.V.Put(CastTo(Scalar('ADDRESS'),Num(15953920)));
      v104.V.Put(CastTo(Scalar('ADDRESS'),Num(15954432)));
      p56([v10,Num(0)]);
      Builtin('EXCL',[v53,v18]);
      p56([v7,v53]);
      v100.V.Put(ArcBinary('MOD',v101,v54.V.Item(v95.V.N).V.Field('heads')));
      v101.V.Put(ArcBinary('DIV',v101,v54.V.Item(v95.V.N).V.Field('heads')));
      StoreValue(v103.V.Deref.V.Item(Num(0).V.N),Character(0));
      StoreValue(v104.V.Deref.V.Item(Num(0).V.N),Character(0));
      p68([Num(2),Num(161)]);
      p68([Num(3),Num(254)]);
      p68([Num(4),v101]);
      p68([Num(5),v100]);
      p68([Num(6),v96]);
      v99.V.Put(Num(7));
      tmp105 := Num(33).V.N;
      tmp106 := Num(1).V.N;
      while InLoop(v99,tmp105,tmp106) do begin
        ExCheckpoint;
        p68([v99,Num(17)]);
        Advance(v99,tmp106);
      end;
      p68([Num(34),Num(161)]);
      p68([Num(35),v96]);
      p56([v10,Num(64)]);
      Builtin('INCL',[v53,v18]);
      p56([v7,v53]);
      p56([v10,Num(72)]);
      repeat
        ExCheckpoint;
      until Bool(ArcBinary('IN',Num(0),p59([v8])).V.Truth or ArcUnary('NOT',ArcBinary('IN',Num(1),p59([v8]))).V.Truth).V.Truth;
      v53.V.Put(ArcBinary('-',v53,AddRange(AddRange(AddRange(Scalar('BITSET'),v11,nil),v12,nil),v18,nil)));
      p56([v7,v53]);
      if ArcUnary('NOT',ArcBinary('IN',Num(1),p59([v8]))).V.Truth then begin
        v98.V.Put(Bool(False));
      end
      else
      if ArcBinary('IN',Num(3),p59([v8])).V.Truth then begin
        v98.V.Put(v47);
      end
      else begin
        v98.V.Put(v48);
      end;
      p56([v10,Num(0)]);
      v102.V.Put(v97);
      v99.V.Put(Num(0));
      tmp107 := Num(511).V.N;
      tmp108 := Num(2).V.N;
      while InLoop(v99,tmp107,tmp108) do begin
        ExCheckpoint;
        StoreValue(v102.V.Deref.V.Item(v99.V.N),v103.V.Deref.V.Item(ArcBinary('+',v99,Num(36)).V.N));
        Advance(v99,tmp108);
      end;
      v99.V.Put(Num(1));
      tmp109 := Num(511).V.N;
      tmp110 := Num(2).V.N;
      while InLoop(v99,tmp109,tmp110) do begin
        ExCheckpoint;
        StoreValue(v102.V.Deref.V.Item(v99.V.N),v104.V.Deref.V.Item(ArcBinary('+',v99,Num(35)).V.N));
        Advance(v99,tmp110);
      end;
      Exit(v98.V.Clone);
    end;
    function p111(const A: array of ICell): ICell; { init_drv }
    var
      v112: ICell;
      tmp113: Integer;
      tmp114: Integer;
    begin
      Result:=nil;
      CheckCount(A,0);
      v112:=Scalar('INTEGER');
      p56([v6,AddRange(AddRange(AddRange(AddRange(Scalar('BITSET'),Num(7),nil),Num(3),nil),Num(1),nil),Num(0),nil)]);
      v53.V.Put(Scalar('BITSET'));
      p56([v10,Scalar('BITSET')]);
      v112.V.Put(Num(0));
      tmp113 := Num(1).V.N;
      tmp114 := Num(1).V.N;
      while InLoop(v112,tmp113,tmp114) do begin
        ExCheckpoint;
        v52.V.Item(v112.V.N).V.Put(ArcUnary('-',Num(1)));
        v54.V.Item(v112.V.N).V.Field('heads').V.Put(v2);
        v54.V.Item(v112.V.N).V.Field('tracks').V.Put(v3);
        v54.V.Item(v112.V.N).V.Field('secno').V.Put(v4);
        Advance(v112,tmp114);
      end;
    end;
    function p115(const A: array of ICell): ICell; { read_block }
    var
      v116: ICell;
      v117: ICell;
      v118: ICell;
      v119: ICell;
      v120: ICell;
      v121: ICell;
      v122: ICell;
      tmp123: Integer;
      tmp124: Integer;
    begin
      Result:=nil;
      CheckCount(A,3);
      v116:=A[0].V.Clone;
      v117:=A[1].V.Clone;
      v118:=A[2];
      v119:=Scalar('BOOLEAN');
      v120:=Scalar('BOOLEAN');
      v121:=Scalar('INTEGER');
      v122:=Scalar('INTEGER');
      if ArcUnary('NOT',v55).V.Truth then begin
        p111([]);
        v55.V.Put(Bool(True));
      end;
      v118.V.Put(Num(0));
      v119.V.Put(Bool(False));
      v122.V.Put(ArcBinary('*',v116,Num(8)));
      tmp123 := ArcBinary('+',ArcBinary('*',v116,Num(8)),Num(7)).V.N;
      tmp124 := Num(1).V.N;
      while InLoop(v122,tmp123,tmp124) do begin
        ExCheckpoint;
        v121.V.Put(v19);
        repeat
          ExCheckpoint;
          v120.V.Put(p94([v1,v122,v117]));
          Builtin('DEC',[v121]);
          if Bool(v120.V.Truth and p75([v1]).V.Truth).V.Truth then begin
          end;
        until Bool(ArcUnary('NOT',v120).V.Truth or ArcBinary('=',v121,Num(0)).V.Truth).V.Truth;
        v119.V.Put(Bool(v119.V.Truth or v120.V.Truth));
        Builtin('INC',[v117,Num(128)]);
        Advance(v122,tmp124);
      end;
      if v119.V.Truth then begin
        v118.V.Put(CastTo(Scalar('INTEGER'),v119));
      end;
    end;
  begin
    Result:=nil;
    v1:=Num(0);
    v2:=Num(4);
    v3:=Num(306);
    v4:=Num(16);
    v5:=Num(400);
    v6:=ArcBinary('<<',Num(902),Num(30));
    v7:=ArcBinary('<<',Num(896),Num(30));
    v8:=ArcBinary('<<',Num(898),Num(30));
    v9:=ArcBinary('<<',Num(900),Num(30));
    v10:=ArcBinary('<<',Num(904),Num(30));
    v11:=Num(0);
    v12:=Num(1);
    v13:=Num(2);
    v14:=Num(3);
    v15:=Num(4);
    v16:=Num(5);
    v17:=Num(6);
    v18:=Num(7);
    v19:=Num(15);
    v20:=Num(30);
    v21:=CastTo(Scalar('BOOLEAN'),ArcBinary('+',v20,Num(0)));
    v22:=CastTo(Scalar('BOOLEAN'),ArcBinary('+',v20,Num(1)));
    v23:=CastTo(Scalar('BOOLEAN'),ArcBinary('+',v20,Num(2)));
    v24:=CastTo(Scalar('BOOLEAN'),ArcBinary('+',v20,Num(3)));
    v25:=CastTo(Scalar('BOOLEAN'),ArcBinary('+',v20,Num(4)));
    v26:=CastTo(Scalar('BOOLEAN'),ArcBinary('+',v20,Num(5)));
    v27:=CastTo(Scalar('BOOLEAN'),ArcBinary('+',v20,Num(6)));
    v28:=CastTo(Scalar('BOOLEAN'),ArcBinary('+',v20,Num(7)));
    v29:=CastTo(Scalar('BOOLEAN'),ArcBinary('+',v20,Num(8)));
    v30:=CastTo(Scalar('BOOLEAN'),ArcBinary('+',v20,Num(9)));
    v31:=CastTo(Scalar('BOOLEAN'),ArcBinary('+',v20,Num(10)));
    v32:=CastTo(Scalar('BOOLEAN'),ArcBinary('+',v20,Num(11)));
    v33:=CastTo(Scalar('BOOLEAN'),ArcBinary('+',v20,Num(12)));
    v34:=CastTo(Scalar('BOOLEAN'),ArcBinary('+',v20,Num(13)));
    v35:=CastTo(Scalar('BOOLEAN'),ArcBinary('+',v20,Num(14)));
    v36:=CastTo(Scalar('BOOLEAN'),ArcBinary('+',v20,Num(15)));
    v37:=CastTo(Scalar('BOOLEAN'),ArcBinary('+',v20,Num(16)));
    v38:=CastTo(Scalar('BOOLEAN'),ArcBinary('+',v20,Num(17)));
    v39:=CastTo(Scalar('BOOLEAN'),ArcBinary('+',v20,Num(18)));
    v40:=CastTo(Scalar('BOOLEAN'),ArcBinary('+',v20,Num(19)));
    v41:=CastTo(Scalar('BOOLEAN'),ArcBinary('+',v20,Num(20)));
    v42:=CastTo(Scalar('BOOLEAN'),ArcBinary('+',v20,Num(21)));
    v43:=CastTo(Scalar('BOOLEAN'),ArcBinary('+',v20,Num(25)));
    v44:=CastTo(Scalar('BOOLEAN'),ArcBinary('+',v20,Num(26)));
    v45:=CastTo(Scalar('BOOLEAN'),ArcBinary('+',v20,Num(27)));
    v46:=CastTo(Scalar('BOOLEAN'),ArcBinary('+',v20,Num(28)));
    v47:=CastTo(Scalar('BOOLEAN'),ArcBinary('+',v20,Num(29)));
    v48:=CastTo(Scalar('BOOLEAN'),ArcBinary('+',v20,Num(30)));
    v49:=CastTo(Scalar('BOOLEAN'),ArcBinary('+',v20,Num(31)));
    v50:=CastTo(Scalar('BOOLEAN'),ArcBinary('+',v20,Num(32)));
    v51:=CastTo(Scalar('BOOLEAN'),ArcBinary('+',v20,Num(33)));
    v52:=ArcVector(Num(0),Num(1),Scalar('INTEGER'));
    v53:=Scalar('BITSET');
    v54:=ArcVector(Num(0),Num(1),ArcRecord(['heads','tracks','secno'],[Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER')]));
    v55:=Scalar('BOOLEAN');
    v55.V.Put(Bool(False));
    H.Lookup('bootDSK.boot_device').V.Put(TextValue(#100#107#48));
    H.Lookup('bootDSK.boot_device').V.Item(Num(2).V.N).V.Put(CastTo(Scalar('CHAR'),ArcBinary('+',Builtin('ORD',[TextValue(#48)]),v1)));
    if Entry='out' then Exit(p56(Args));
    if Entry='inp' then Exit(p59(Args));
    if Entry='setm' then Exit(p61(Args));
    if Entry='getm' then Exit(p63(Args));
    if Entry='MOVE' then Exit(p64(Args));
    if Entry='put' then Exit(p68(Args));
    if Entry='get' then Exit(p72(Args));
    if Entry='seek0' then Exit(p75(Args));
    if Entry='seek' then Exit(p81(Args));
    if Entry='move_head' then Exit(p89(Args));
    if Entry='read_sec' then Exit(p94(Args));
    if Entry='init_drv' then Exit(p111(Args));
    if Entry='read_block' then Exit(p115(Args));
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['bootDSK.CODE.getm.30891d1675']);
  H.Require(['bootDSK.CODE.inp.c9a459984f']);
  H.Require(['bootDSK.CODE.out.3bb4221452']);
  H.Require(['bootDSK.CODE.setm.f6f1f148ad']);
  H.Require(['bootDSK.boot_device']);
  Result:=Main([]);
end;
end.

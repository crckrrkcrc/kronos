unit wd;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
implementation
uses ExArchive,ExKronos;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { wd }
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
    v175: ICell;
    function p22(const A: array of ICell): ICell; { out }
    var
      v23: ICell;
      v24: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v23:=A[0].V.Clone;
      v24:=A[1].V.Clone;
      Result:=H.Call('wd.CODE.out.3bb4221452',A);
    end;
    function p25(const A: array of ICell): ICell; { inp }
    var
      v26: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v26:=A[0].V.Clone;
      Result:=H.Call('wd.CODE.inp.c9a459984f',A);
    end;
    function p27(const A: array of ICell): ICell; { setm }
    var
      v28: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v28:=A[0].V.Clone;
      Result:=H.Call('wd.CODE.setm.f6f1f148ad',A);
    end;
    function p29(const A: array of ICell): ICell; { getm }
    begin
      Result:=nil;
      CheckCount(A,0);
      Result:=H.Call('wd.CODE.getm.30891d1675',A);
    end;
    function p30(const A: array of ICell): ICell; { MOVE }
    var
      v31: ICell;
      v32: ICell;
      v33: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v31:=A[0].V.Clone;
      v32:=A[1].V.Clone;
      v33:=A[2].V.Clone;
      ArcMove(A[0],A[1],A[2]);
    end;
    function p34(const A: array of ICell): ICell; { put }
    var
      v35: ICell;
      v36: ICell;
      v37: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v35:=A[0].V.Clone;
      v36:=A[1].V.Clone;
      v37:=Scalar('ADDRESS');
      if Builtin('ODD',[v35]).V.Truth then begin
        v37.V.Put(CastTo(Scalar('ADDRESS'),Num(15954432)));
        Builtin('DEC',[v35]);
      end
      else begin
        v37.V.Put(CastTo(Scalar('ADDRESS'),Num(15953920)));
      end;
      StoreValue(v37.V.Deref.V.Item(v35.V.N),v36);
    end;
    function p38(const A: array of ICell): ICell; { get }
    var
      v39: ICell;
      v40: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v39:=A[0].V.Clone;
      v40:=Scalar('ADDRESS');
      if Builtin('ODD',[v39]).V.Truth then begin
        v40.V.Put(CastTo(Scalar('ADDRESS'),Num(15954432)));
        Builtin('DEC',[v39]);
      end
      else begin
        v40.V.Put(CastTo(Scalar('ADDRESS'),Num(15953920)));
      end;
      Exit(v40.V.Deref.V.Item(v39.V.N).V.Clone);
    end;
    function p41(const A: array of ICell): ICell; { seek0 }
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
      v43:=Scalar('INTEGER');
      v44:=Scalar('INTEGER');
      v15.V.Item(v42.V.N).V.Put(ArcUnary('-',Num(1)));
      if ArcBinary('=',v42,Num(0)).V.Truth then begin
        v16.V.Put(ArcBinary('-',ArcBinary('+',v16,AddRange(Scalar('BITSET'),v7,nil)),AddRange(Scalar('BITSET'),v8,nil)));
      end
      else begin
        v16.V.Put(ArcBinary('+',ArcBinary('-',v16,AddRange(Scalar('BITSET'),v7,nil)),AddRange(Scalar('BITSET'),v8,nil)));
      end;
      Builtin('EXCL',[v16,v13]);
      p22([v3,v16]);
      if ArcBinary('IN',Num(1),p25([v5])).V.Truth then begin
        Exit(H.Lookup('FsPublic.NotReady').V.Clone);
      end;
      if ArcBinary('IN',Num(3),p25([v5])).V.Truth then begin
        Exit(H.Lookup('FsPublic.NotReady').V.Clone);
      end;
      v43.V.Put(Num(4000));
      while ArcBinary('IN',Num(0),p25([v5])).V.Truth do begin
        ExCheckpoint;
        if ArcBinary('=',v43,Num(0)).V.Truth then begin
          Exit(H.Lookup('FsPublic.NotFoundTrack0').V.Clone);
        end;
        Builtin('INCL',[v16,v9]);
        p22([v3,v16]);
        Builtin('EXCL',[v16,v9]);
        p22([v3,v16]);
        v44.V.Put(Num(0));
        tmp45 := v1.V.N;
        tmp46 := Num(1).V.N;
        while InLoop(v44,tmp45,tmp46) do begin
          ExCheckpoint;
          Advance(v44,tmp46);
        end;
        Builtin('DEC',[v43]);
      end;
      v44.V.Put(Num(50000));
      repeat
        ExCheckpoint;
        Builtin('DEC',[v44]);
        if ArcBinary('=',v44,Num(0)).V.Truth then begin
          Exit(H.Lookup('FsPublic.SeekError').V.Clone);
        end;
      until ArcUnary('NOT',ArcBinary('IN',Num(2),p25([v5]))).V.Truth;
      v15.V.Item(v42.V.N).V.Put(Num(0));
      Exit(Bool(False).V.Clone);
    end;
    function p47(const A: array of ICell): ICell; { seek }
    var
      v48: ICell;
      v49: ICell;
      v50: ICell;
      v51: ICell;
      v52: ICell;
      tmp53: Integer;
      tmp54: Integer;
    begin
      Result:=nil;
      CheckCount(A,2);
      v48:=A[0].V.Clone;
      v49:=A[1].V.Clone;
      v50:=Scalar('INTEGER');
      v51:=Scalar('INTEGER');
      v52:=Scalar('BOOLEAN');
      if ArcBinary('<',v15.V.Item(v48.V.N),Num(0)).V.Truth then begin
        v52.V.Put(p41([v48]));
        if v52.V.Truth then begin
          Exit(v52.V.Clone);
        end;
        v15.V.Item(v48.V.N).V.Put(Num(0));
      end;
      v50.V.Put(ArcBinary('-',v49,v15.V.Item(v48.V.N)));
      v15.V.Item(v48.V.N).V.Put(ArcUnary('-',Num(1)));
      if ArcBinary('=',v48,Num(0)).V.Truth then begin
        v16.V.Put(ArcBinary('-',ArcBinary('+',v16,AddRange(Scalar('BITSET'),v7,nil)),AddRange(Scalar('BITSET'),v8,nil)));
      end
      else begin
        v16.V.Put(ArcBinary('+',ArcBinary('-',v16,AddRange(Scalar('BITSET'),v7,nil)),AddRange(Scalar('BITSET'),v8,nil)));
      end;
      p22([v3,v16]);
      if ArcBinary('IN',Num(1),p25([v5])).V.Truth then begin
        Exit(H.Lookup('FsPublic.NotReady').V.Clone);
      end;
      if ArcBinary('IN',Num(3),p25([v5])).V.Truth then begin
        Exit(H.Lookup('FsPublic.NotReady').V.Clone);
      end;
      if ArcBinary('<',v50,Num(0)).V.Truth then begin
        v50.V.Put(ArcUnary('-',v50));
        Builtin('EXCL',[v16,v13]);
      end
      else begin
        Builtin('INCL',[v16,v13]);
      end;
      p22([v3,v16]);
      while ArcBinary('>',v50,Num(0)).V.Truth do begin
        ExCheckpoint;
        Builtin('INCL',[v16,v9]);
        p22([v3,v16]);
        Builtin('EXCL',[v16,v9]);
        p22([v3,v16]);
        Builtin('DEC',[v50]);
        v51.V.Put(Num(0));
        tmp53 := v1.V.N;
        tmp54 := Num(1).V.N;
        while InLoop(v51,tmp53,tmp54) do begin
          ExCheckpoint;
          Advance(v51,tmp54);
        end;
      end;
      v51.V.Put(Num(20000));
      repeat
        ExCheckpoint;
        Builtin('DEC',[v51]);
        if ArcBinary('=',v51,Num(0)).V.Truth then begin
          Exit(H.Lookup('FsPublic.SeekError').V.Clone);
        end;
      until ArcUnary('NOT',ArcBinary('IN',Num(2),p25([v5]))).V.Truth;
      v15.V.Item(v48.V.N).V.Put(v49);
      Exit(Bool(False).V.Clone);
    end;
    function p55(const A: array of ICell): ICell; { move_head }
    var
      v56: ICell;
      v57: ICell;
      v58: ICell;
      v59: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v56:=A[0].V.Clone;
      v57:=A[1].V.Clone;
      v58:=Scalar('BOOLEAN');
      v59:=Scalar('INTEGER');
      v59.V.Put(ArcBinary('MOD',v57,v17.V.Item(v56.V.N).V.Field('heads')));
      v58.V.Put(p47([v56,ArcBinary('DIV',v57,v17.V.Item(v56.V.N).V.Field('heads'))]));
      if ArcBinary('IN',Num(0),CastTo(Scalar('BITSET'),v59)).V.Truth then begin
        Builtin('INCL',[v16,v10]);
      end
      else begin
        Builtin('EXCL',[v16,v10]);
      end;
      if ArcBinary('IN',Num(1),CastTo(Scalar('BITSET'),v59)).V.Truth then begin
        Builtin('INCL',[v16,v11]);
      end
      else begin
        Builtin('EXCL',[v16,v11]);
      end;
      p22([v3,v16]);
      Exit(v58.V.Clone);
    end;
    function p60(const A: array of ICell): ICell; { test_buf }
    var
      v61: ICell;
      v62: ICell;
      v63: ICell;
      tmp64: Integer;
      tmp65: Integer;
      tmp66: Integer;
      tmp67: Integer;
      tmp68: Integer;
      tmp69: Integer;
    begin
      Result:=nil;
      CheckCount(A,0);
      v61:=Scalar('INTEGER');
      v62:=Scalar('INTEGER');
      v63:=Scalar('INTEGER');
      v61.V.Put(Num(0));
      tmp64 := Num(15).V.N;
      tmp65 := Num(1).V.N;
      while InLoop(v61,tmp64,tmp65) do begin
        ExCheckpoint;
        v62.V.Put(Num(0));
        tmp66 := Num(2047).V.N;
        tmp67 := Num(1).V.N;
        while InLoop(v62,tmp66,tmp67) do begin
          ExCheckpoint;
          p34([v62,CastTo(Scalar('CHAR'),ArcBinary('MOD',ArcBinary('+',v62,v61),Num(255)))]);
          Advance(v62,tmp67);
        end;
        v62.V.Put(Num(0));
        tmp68 := Num(2047).V.N;
        tmp69 := Num(1).V.N;
        while InLoop(v62,tmp68,tmp69) do begin
          ExCheckpoint;
          v63.V.Put(CastTo(Scalar('INTEGER'),p38([v62])));
          if ArcBinary('#',v63,ArcBinary('MOD',ArcBinary('+',v62,v61),Num(255))).V.Truth then begin
            H.Call('Terminal.print',[TextValue(#101#114#114#111#114#32#37#54#104#32#37#36#51#104#45#62#37#36#51#104#44#37#36#51#104#92#110),v62,ArcBinary('MOD',ArcBinary('+',v62,v61),Num(255)),v63,p38([v62])]);
          end;
          Advance(v62,tmp69);
        end;
        Advance(v61,tmp65);
      end;
    end;
    function p70(const A: array of ICell): ICell; { print_buf }
    var
      v71: ICell;
      tmp72: Integer;
      tmp73: Integer;
    begin
      Result:=nil;
      CheckCount(A,0);
      v71:=Scalar('INTEGER');
      H.Call('Terminal.print',[TextValue(#92#110)]);
      v71.V.Put(Num(0));
      tmp72 := Num(2047).V.N;
      tmp73 := Num(1).V.N;
      while InLoop(v71,tmp72,tmp73) do begin
        ExCheckpoint;
        H.Call('Terminal.print',[TextValue(#32#37#36#50#104),p38([v71])]);
        if ArcBinary('=',ArcBinary('MOD',v71,Num(16)),Num(15)).V.Truth then begin
          H.Call('Terminal.print',[TextValue(#92#110)]);
        end;
        Advance(v71,tmp73);
      end;
    end;
    function p74(const A: array of ICell): ICell; { format }
    var
      v75: ICell;
      v76: ICell;
      v77: ICell;
      v78: ICell;
      v79: ICell;
      v80: ICell;
      v81: ICell;
      v82: ICell;
      tmp83: Integer;
      tmp84: Integer;
      tmp85: Integer;
      tmp86: Integer;
      tmp87: Integer;
      tmp88: Integer;
    begin
      Result:=nil;
      CheckCount(A,2);
      v75:=A[0].V.Clone;
      v76:=A[1].V.Clone;
      v77:=Scalar('BOOLEAN');
      v78:=Scalar('INTEGER');
      v79:=Scalar('INTEGER');
      v80:=Scalar('INTEGER');
      v81:=Scalar('BITSET');
      v82:=Scalar('ADDRESS');
      H.Call('Scheduler.?1',[]);
      v77.V.Put(p55([v75,v76]));
      if v77.V.Truth then begin
        H.Call('Scheduler.?0',[]);
        Exit(v77.V.Clone);
      end;
      p22([v6,Scalar('BITSET')]);
      Builtin('EXCL',[v16,v14]);
      p22([v3,v16]);
      v80.V.Put(ArcBinary('MOD',v76,v17.V.Item(v75.V.N).V.Field('heads')));
      v76.V.Put(ArcBinary('DIV',v76,v17.V.Item(v75.V.N).V.Field('heads')));
      v79.V.Put(Num(0));
      tmp83 := Num(9).V.N;
      tmp84 := Num(1).V.N;
      while InLoop(v79,tmp83,tmp84) do begin
        ExCheckpoint;
        p34([v79,Num(78)]);
        Advance(v79,tmp84);
      end;
      v79.V.Put(Num(10));
      tmp85 := Num(649).V.N;
      tmp86 := Num(1).V.N;
      while InLoop(v79,tmp85,tmp86) do begin
        ExCheckpoint;
        p34([v79,Num(0)]);
        Advance(v79,tmp86);
      end;
      v79.V.Put(Num(49));
      tmp87 := Num(560).V.N;
      tmp88 := Num(1).V.N;
      while InLoop(v79,tmp87,tmp88) do begin
        ExCheckpoint;
        p34([v79,Num(78)]);
        Advance(v79,tmp88);
      end;
      p34([Num(22),Num(161)]);
      p34([Num(23),Num(254)]);
      p34([Num(24),v76]);
      p34([Num(25),v80]);
      p34([Num(26),Num(0)]);
      p34([Num(47),Num(161)]);
      p34([Num(48),Num(0)]);
      v81.V.Put(p29([]));
      v78.V.Put(Num(0));
      v82.V.Put(CastTo(Scalar('ADDRESS'),Num(15953920)));
      p22([v6,Num(64)]);
      p27([ArcBinary('-',v81,AddRange(AddRange(Scalar('BITSET'),Num(0),nil),Num(1),nil))]);
      repeat
        ExCheckpoint;
      until ArcBinary('IN',Num(6),p25([v4])).V.Truth;
      while ArcBinary('IN',Num(6),p25([v4])).V.Truth do begin
        ExCheckpoint;
      end;
      p22([v6,Num(125)]);
      repeat
        ExCheckpoint;
        repeat
          ExCheckpoint;
        until ArcBinary('IN',Num(7),p25([v4])).V.Truth;
        Builtin('INC',[v78]);
        StoreValue(v82.V.Deref.V.Item(Num(26).V.N),CastTo(Scalar('CHAR'),v78));
        StoreValue(v82.V.Deref.V.Item(Num(48).V.N),CastTo(Scalar('CHAR'),v78));
        repeat
          ExCheckpoint;
        until ArcUnary('NOT',ArcBinary('IN',Num(7),p25([v4]))).V.Truth;
      until ArcBinary('=',v78,ArcBinary('-',v17.V.Item(v75.V.N).V.Field('secno'),Num(1))).V.Truth;
      repeat
        ExCheckpoint;
      until ArcBinary('IN',Num(7),p25([v4])).V.Truth;
      p22([v6,Num(93)]);
      repeat
        ExCheckpoint;
      until ArcUnary('NOT',ArcBinary('IN',Num(1),p25([v4]))).V.Truth;
      v16.V.Put(ArcBinary('-',v16,AddRange(AddRange(AddRange(Scalar('BITSET'),v7,nil),v8,nil),v14,nil)));
      p22([v3,v16]);
      p27([v81]);
      H.Call('Scheduler.?0',[]);
      p22([v6,Num(0)]);
      Exit(Bool(False).V.Clone);
    end;
    function p89(const A: array of ICell): ICell; { read_sec }
    var
      v90: ICell;
      v91: ICell;
      v92: ICell;
      v93: ICell;
      v94: ICell;
      v95: ICell;
      v96: ICell;
      v97: ICell;
      v98: ICell;
      v99: ICell;
      tmp100: Integer;
      tmp101: Integer;
      tmp102: Integer;
      tmp103: Integer;
      tmp104: Integer;
      tmp105: Integer;
    begin
      Result:=nil;
      CheckCount(A,3);
      v90:=A[0].V.Clone;
      v91:=A[1].V.Clone;
      v92:=A[2].V.Clone;
      v93:=Scalar('BOOLEAN');
      v94:=Scalar('INTEGER');
      v95:=Scalar('INTEGER');
      v96:=Scalar('INTEGER');
      v97:=Scalar('ADDRESS');
      v98:=Scalar('ADDRESS');
      v99:=Scalar('ADDRESS');
      H.Call('Scheduler.?1',[]);
      v96.V.Put(ArcBinary('DIV',v91,v17.V.Item(v90.V.N).V.Field('secno')));
      v91.V.Put(ArcBinary('MOD',v91,v17.V.Item(v90.V.N).V.Field('secno')));
      v93.V.Put(p55([v90,v96]));
      if v93.V.Truth then begin
        H.Call('Scheduler.?0',[]);
        Exit(v93.V.Clone);
      end;
      v98.V.Put(CastTo(Scalar('ADDRESS'),Num(15953920)));
      v99.V.Put(CastTo(Scalar('ADDRESS'),Num(15954432)));
      p22([v6,Num(0)]);
      Builtin('EXCL',[v16,v14]);
      p22([v3,v16]);
      v95.V.Put(ArcBinary('MOD',v96,v17.V.Item(v90.V.N).V.Field('heads')));
      v96.V.Put(ArcBinary('DIV',v96,v17.V.Item(v90.V.N).V.Field('heads')));
      StoreValue(v98.V.Deref.V.Item(Num(0).V.N),Character(0));
      StoreValue(v99.V.Deref.V.Item(Num(0).V.N),Character(0));
      p34([Num(2),Num(161)]);
      p34([Num(3),Num(254)]);
      p34([Num(4),v96]);
      p34([Num(5),v95]);
      p34([Num(6),v91]);
      v94.V.Put(Num(7));
      tmp100 := Num(33).V.N;
      tmp101 := Num(1).V.N;
      while InLoop(v94,tmp100,tmp101) do begin
        ExCheckpoint;
        p34([v94,Num(17)]);
        Advance(v94,tmp101);
      end;
      p34([Num(34),Num(161)]);
      p34([Num(35),v91]);
      p22([v6,Num(64)]);
      Builtin('INCL',[v16,v14]);
      p22([v3,v16]);
      p22([v6,Num(72)]);
      repeat
        ExCheckpoint;
      until Bool(ArcBinary('IN',Num(0),p25([v4])).V.Truth or ArcUnary('NOT',ArcBinary('IN',Num(1),p25([v4]))).V.Truth).V.Truth;
      v16.V.Put(ArcBinary('-',v16,AddRange(AddRange(AddRange(Scalar('BITSET'),v7,nil),v8,nil),v14,nil)));
      p22([v3,v16]);
      if ArcUnary('NOT',ArcBinary('IN',Num(1),p25([v4]))).V.Truth then begin
        v93.V.Put(Bool(False));
      end
      else
      if ArcBinary('IN',Num(3),p25([v4])).V.Truth then begin
        v93.V.Put(H.Lookup('FsPublic.DataCRC'));
      end
      else begin
        v93.V.Put(H.Lookup('FsPublic.NotFoundSID'));
      end;
      p22([v6,Num(0)]);
      v97.V.Put(v92);
      v94.V.Put(Num(0));
      tmp102 := Num(511).V.N;
      tmp103 := Num(2).V.N;
      while InLoop(v94,tmp102,tmp103) do begin
        ExCheckpoint;
        StoreValue(v97.V.Deref.V.Item(v94.V.N),v98.V.Deref.V.Item(ArcBinary('+',v94,Num(36)).V.N));
        Advance(v94,tmp103);
      end;
      v94.V.Put(Num(1));
      tmp104 := Num(511).V.N;
      tmp105 := Num(2).V.N;
      while InLoop(v94,tmp104,tmp105) do begin
        ExCheckpoint;
        StoreValue(v97.V.Deref.V.Item(v94.V.N),v99.V.Deref.V.Item(ArcBinary('+',v94,Num(35)).V.N));
        Advance(v94,tmp105);
      end;
      H.Call('Scheduler.?0',[]);
      Exit(v93.V.Clone);
    end;
    function p106(const A: array of ICell): ICell; { write_sec }
    var
      v107: ICell;
      v108: ICell;
      v109: ICell;
      v110: ICell;
      v111: ICell;
      v112: ICell;
      v113: ICell;
      v114: ICell;
      tmp115: Integer;
      tmp116: Integer;
      tmp117: Integer;
      tmp118: Integer;
    begin
      Result:=nil;
      CheckCount(A,3);
      v107:=A[0].V.Clone;
      v108:=A[1].V.Clone;
      v109:=A[2].V.Clone;
      v110:=Scalar('BOOLEAN');
      v111:=Scalar('INTEGER');
      v112:=Scalar('INTEGER');
      v113:=Scalar('INTEGER');
      v114:=Scalar('ADDRESS');
      H.Call('Scheduler.?1',[]);
      v113.V.Put(ArcBinary('DIV',v108,v17.V.Item(v107.V.N).V.Field('secno')));
      v108.V.Put(ArcBinary('MOD',v108,v17.V.Item(v107.V.N).V.Field('secno')));
      v110.V.Put(p55([v107,v113]));
      if v110.V.Truth then begin
        H.Call('Scheduler.?0',[]);
        Exit(v110.V.Clone);
      end;
      p22([v6,Num(0)]);
      Builtin('EXCL',[v16,v14]);
      p22([v3,v16]);
      v112.V.Put(ArcBinary('MOD',v113,v17.V.Item(v107.V.N).V.Field('heads')));
      v113.V.Put(ArcBinary('DIV',v113,v17.V.Item(v107.V.N).V.Field('heads')));
      v111.V.Put(Num(0));
      tmp115 := Num(639).V.N;
      tmp116 := Num(1).V.N;
      while InLoop(v111,tmp115,tmp116) do begin
        ExCheckpoint;
        p34([v111,Num(0)]);
        Advance(v111,tmp116);
      end;
      v114.V.Put(v109);
      v111.V.Put(Num(0));
      tmp117 := Num(511).V.N;
      tmp118 := Num(1).V.N;
      while InLoop(v111,tmp117,tmp118) do begin
        ExCheckpoint;
        p34([ArcBinary('+',v111,Num(28)),v114.V.Deref.V.Item(v111.V.N)]);
        Advance(v111,tmp118);
      end;
      p34([Num(2),Num(161)]);
      p34([Num(3),Num(254)]);
      p34([Num(4),v113]);
      p34([Num(5),v112]);
      p34([Num(6),v108]);
      p34([Num(26),Num(161)]);
      p34([Num(27),Num(128)]);
      while ArcBinary('#',p38([Num(128)]),v114.V.Deref.V.Item(ArcBinary('-',Num(128),Num(28)).V.N)).V.Truth do begin
        ExCheckpoint;
        p34([Num(128),v114.V.Deref.V.Item(ArcBinary('-',Num(128),Num(28)).V.N)]);
      end;
      p22([v6,Num(64)]);
      Builtin('INCL',[v16,v14]);
      p22([v3,v16]);
      p22([v6,Num(76)]);
      repeat
        ExCheckpoint;
      until Bool(ArcBinary('IN',Num(0),p25([v4])).V.Truth or ArcUnary('NOT',ArcBinary('IN',Num(1),p25([v4]))).V.Truth).V.Truth;
      v16.V.Put(ArcBinary('-',v16,AddRange(AddRange(AddRange(Scalar('BITSET'),v7,nil),v8,nil),v14,nil)));
      p22([v3,v16]);
      if ArcUnary('NOT',ArcBinary('IN',Num(1),p25([v4]))).V.Truth then begin
        v110.V.Put(Bool(False));
      end
      else begin
        v110.V.Put(H.Lookup('FsPublic.NotFoundSID'));
      end;
      p22([v6,Num(0)]);
      H.Call('Scheduler.?0',[]);
      Exit(v110.V.Clone);
    end;
    function p119(const A: array of ICell): ICell; { DKRead }
    var
      v120: ICell;
      v121: ICell;
      v122: ICell;
      v123: ICell;
      v124: ICell;
      v125: ICell;
      v126: ICell;
      v127: ICell;
      v128: ICell;
      v129: ICell;
      tmp130: Integer;
      tmp131: Integer;
    begin
      Result:=nil;
      CheckCount(A,4);
      v120:=A[0].V.Clone;
      v121:=A[1].V.Clone;
      v122:=A[2].V.Clone;
      v123:=A[3].V.Clone;
      v124:=Scalar('BOOLEAN');
      v125:=Scalar('BOOLEAN');
      v126:=Scalar('INTEGER');
      v127:=Scalar('INTEGER');
      v128:=Scalar('INTEGER');
      v129:=Scalar('ADDRESS');
      H.Call('Scheduler.EnterGate',[v20]);
      v124.V.Put(Bool(False));
      v127.V.Put(ArcBinary('*',v121,Num(8)));
      while ArcBinary('>=',v123,Num(512)).V.Truth do begin
        ExCheckpoint;
        v126.V.Put(v21);
        repeat
          ExCheckpoint;
          v125.V.Put(p89([v120,v127,v122]));
          if Bool(Bool(v125.V.Truth and ArcBinary('=',v126,v21).V.Truth).V.Truth and p41([v120]).V.Truth).V.Truth then begin
          end;
          Builtin('DEC',[v126]);
        until Bool(ArcUnary('NOT',v125).V.Truth or ArcBinary('=',v126,Num(0)).V.Truth).V.Truth;
        Builtin('INC',[v122,Num(128)]);
        Builtin('INC',[v127]);
        Builtin('DEC',[v123,Num(512)]);
        v124.V.Put(Bool(v124.V.Truth or v125.V.Truth));
      end;
      if ArcBinary('>',v123,Num(0)).V.Truth then begin
        v126.V.Put(v21);
        repeat
          ExCheckpoint;
          v125.V.Put(p89([v120,v127,Builtin('ADR',[v19])]));
          if Bool(Bool(v125.V.Truth and ArcBinary('=',v126,v21).V.Truth).V.Truth and p41([v120]).V.Truth).V.Truth then begin
          end;
          Builtin('DEC',[v126]);
        until Bool(ArcUnary('NOT',v125).V.Truth or ArcBinary('=',v126,Num(0)).V.Truth).V.Truth;
        v129.V.Put(v122);
        v128.V.Put(Num(0));
        tmp130 := ArcBinary('-',v123,Num(1)).V.N;
        tmp131 := Num(1).V.N;
        while InLoop(v128,tmp130,tmp131) do begin
          ExCheckpoint;
          StoreValue(v129.V.Deref.V.Item(v128.V.N),v19.V.Item(v128.V.N));
          Advance(v128,tmp131);
        end;
        v124.V.Put(Bool(v124.V.Truth or v125.V.Truth));
      end;
      H.Call('Scheduler.ExitGate',[v20]);
      Exit(v124.V.Clone);
    end;
    function p132(const A: array of ICell): ICell; { DKWrite }
    var
      v133: ICell;
      v134: ICell;
      v135: ICell;
      v136: ICell;
      v137: ICell;
      v138: ICell;
      v139: ICell;
      v140: ICell;
      v141: ICell;
      v142: ICell;
      tmp143: Integer;
      tmp144: Integer;
    begin
      Result:=nil;
      CheckCount(A,4);
      v133:=A[0].V.Clone;
      v134:=A[1].V.Clone;
      v135:=A[2].V.Clone;
      v136:=A[3].V.Clone;
      v137:=Scalar('BOOLEAN');
      v138:=Scalar('BOOLEAN');
      v139:=Scalar('INTEGER');
      v140:=Scalar('INTEGER');
      v141:=Scalar('INTEGER');
      v142:=Scalar('ADDRESS');
      H.Call('Scheduler.EnterGate',[v20]);
      v137.V.Put(Bool(False));
      v140.V.Put(ArcBinary('*',v134,Num(8)));
      while ArcBinary('>=',v136,Num(512)).V.Truth do begin
        ExCheckpoint;
        v139.V.Put(v21);
        repeat
          ExCheckpoint;
          v138.V.Put(p106([v133,v140,v135]));
          if Bool(Bool(v138.V.Truth and ArcBinary('=',v139,v21).V.Truth).V.Truth and p41([v133]).V.Truth).V.Truth then begin
          end;
          Builtin('DEC',[v139]);
        until Bool(ArcUnary('NOT',v138).V.Truth or ArcBinary('=',v139,Num(0)).V.Truth).V.Truth;
        Builtin('INC',[v135,Num(128)]);
        Builtin('INC',[v140]);
        Builtin('DEC',[v136,Num(512)]);
        v137.V.Put(Bool(v137.V.Truth or v138.V.Truth));
      end;
      if ArcBinary('>',v136,Num(0)).V.Truth then begin
        v139.V.Put(v21);
        repeat
          ExCheckpoint;
          v138.V.Put(p89([v133,v140,Builtin('ADR',[v19])]));
          if Bool(Bool(v138.V.Truth and ArcBinary('=',v139,v21).V.Truth).V.Truth and p41([v133]).V.Truth).V.Truth then begin
          end;
          Builtin('DEC',[v139]);
        until Bool(ArcUnary('NOT',v138).V.Truth or ArcBinary('=',v139,Num(0)).V.Truth).V.Truth;
        if ArcUnary('NOT',v138).V.Truth then begin
          v142.V.Put(v135);
          v141.V.Put(Num(0));
          tmp143 := ArcBinary('-',v136,Num(1)).V.N;
          tmp144 := Num(1).V.N;
          while InLoop(v141,tmp143,tmp144) do begin
            ExCheckpoint;
            v19.V.Item(v141.V.N).V.Put(v142.V.Deref.V.Item(v141.V.N));
            Advance(v141,tmp144);
          end;
          v139.V.Put(v21);
          repeat
            ExCheckpoint;
            v138.V.Put(p106([v133,v140,Builtin('ADR',[v19])]));
            if Bool(Bool(v138.V.Truth and ArcBinary('=',v139,v21).V.Truth).V.Truth and p41([v133]).V.Truth).V.Truth then begin
            end;
            Builtin('DEC',[v139]);
          until Bool(ArcUnary('NOT',v138).V.Truth or ArcBinary('=',v139,Num(0)).V.Truth).V.Truth;
        end;
        v137.V.Put(Bool(v137.V.Truth or v138.V.Truth));
      end;
      H.Call('Scheduler.ExitGate',[v20]);
      Exit(v137.V.Clone);
    end;
    function p145(const A: array of ICell): ICell; { DKFormat }
    var
      v146: ICell;
      v147: ICell;
      v148: ICell;
      v149: ICell;
      v150: ICell;
      v151: ICell;
      v152: ICell;
      tmp153: Integer;
      tmp154: Integer;
      tmp155: Integer;
      tmp156: Integer;
    begin
      Result:=nil;
      CheckCount(A,2);
      v146:=A[0].V.Clone;
      v147:=A[1].V.Clone;
      v148:=Scalar('BOOLEAN');
      v149:=Scalar('INTEGER');
      v150:=Scalar('INTEGER');
      v151:=Scalar('INTEGER');
      v152:=Scalar('INTEGER');
      if ArcUnary('NOT',ArcBinary('IN',v146,AddRange(Scalar('BITSET'),Num(0),Num(1)))).V.Truth then begin
        Exit(H.Lookup('FsPublic.NoSuchDrive').V.Clone);
      end;
      if ArcBinary('#',v147,Num(0)).V.Truth then begin
        Exit(Bool(False).V.Clone);
      end;
      v149.V.Put(Num(0));
      tmp153 := ArcBinary('-',ArcBinary('*',v17.V.Item(v146.V.N).V.Field('heads'),v17.V.Item(v146.V.N).V.Field('tracks')),Num(1)).V.N;
      tmp154 := Num(1).V.N;
      while InLoop(v149,tmp153,tmp154) do begin
        ExCheckpoint;
        v151.V.Put(Num(4));
        repeat
          ExCheckpoint;
          v148.V.Put(p74([v146,v149]));
          v150.V.Put(ArcBinary('*',v149,v17.V.Item(v146.V.N).V.Field('secno')));
          v152.V.Put(v150);
          tmp155 := ArcBinary('-',ArcBinary('+',v150,v17.V.Item(v146.V.N).V.Field('secno')),Num(1)).V.N;
          tmp156 := Num(1).V.N;
          while InLoop(v152,tmp155,tmp156) do begin
            ExCheckpoint;
            v148.V.Put(Bool(v148.V.Truth or p89([v146,v152,Builtin('ADR',[v19])]).V.Truth));
            Advance(v152,tmp156);
          end;
          Builtin('DEC',[v151]);
        until Bool(ArcUnary('NOT',v148).V.Truth or ArcBinary('=',v151,Num(0)).V.Truth).V.Truth;
        H.Call('Terminal.print',[TextValue(#37#54#100#92#114),v149]);
        Advance(v149,tmp154);
      end;
      Exit(Bool(False).V.Clone);
    end;
    function p157(const A: array of ICell): ICell; { DKCFE }
    var
      v158: ICell;
      v159: ICell;
      v160: ICell;
      v161: ICell;
      v162: ICell;
      v163: ICell;
      v164: ICell;
      v165: ICell;
      tmp166: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v158:=A[0].V.Clone;
      v159:=A[1].V.Clone;
      v160:=A[2].V.Clone;
      v161:=Scalar('BOOLEAN');
      v162:=Scalar('INTEGER');
      v163:=Scalar('INTEGER');
      v164:=Scalar('ADDRESS');
      v165:=Scalar('ADDRESS');
      H.Call('Scheduler.EnterGate',[v20]);
      v161.V.Put(Bool(False));
      tmp166 := v159.V.Clone;
      if Matches(tmp166,Num(0),nil) then begin
        StoreValue(v160.V.Deref,ArcBinary('DIV',ArcBinary('*',ArcBinary('*',v17.V.Item(v158.V.N).V.Field('heads'),v17.V.Item(v158.V.N).V.Field('tracks')),v17.V.Item(v158.V.N).V.Field('secno')),Num(8)));
      end else
      if Matches(tmp166,Num(1),nil) then begin
        v164.V.Put(v160);
        StoreValue(v164.V.Deref,TextValue(#68#75#54#87#68));
      end else
      if Matches(tmp166,Num(2),nil) then begin
      end else
      if Matches(tmp166,Num(3),nil) then begin
        v21.V.Put(v160.V.Deref);
        if ArcBinary('<',v21,Num(1)).V.Truth then begin
          v21.V.Put(Num(1));
        end;
        if ArcBinary('>',v21,Num(20)).V.Truth then begin
          v21.V.Put(Num(20));
        end;
      end else
      if Matches(tmp166,Num(4),nil) then begin
      end else
      if Matches(tmp166,Num(5),nil) then begin
        if ArcBinary('#',v160,Scalar('ADDRESS')).V.Truth then begin
          v162.V.Put(v160.V.Deref);
        end
        else begin
          v162.V.Put(ArcUnary('-',Num(1)));
        end;
        v161.V.Put(p145([v158,v162]));
      end else
      if Matches(tmp166,Num(6),nil) then begin
        if ArcBinary('=',v160,Scalar('ADDRESS')).V.Truth then begin
          v161.V.Put(H.Lookup('FsPublic.NoSuchCFE'));
        end
        else begin
          v165.V.Put(v160);
          if ArcBinary('>',v165.V.Deref.V.Field('h'),Num(0)).V.Truth then begin
            v17.V.Item(v158.V.N).V.Field('heads').V.Put(v165.V.Deref.V.Field('h'));
          end;
          if ArcBinary('>',v165.V.Deref.V.Field('t'),Num(0)).V.Truth then begin
            v17.V.Item(v158.V.N).V.Field('tracks').V.Put(v165.V.Deref.V.Field('t'));
          end;
          if ArcBinary('>',v165.V.Deref.V.Field('s'),Num(0)).V.Truth then begin
            v17.V.Item(v158.V.N).V.Field('secno').V.Put(v165.V.Deref.V.Field('s'));
          end;
          if ArcBinary('>',v17.V.Item(v158.V.N).V.Field('heads'),Num(4)).V.Truth then begin
            v17.V.Item(v158.V.N).V.Field('heads').V.Put(Num(4));
          end;
          if ArcBinary('>',v17.V.Item(v158.V.N).V.Field('secno'),Num(18)).V.Truth then begin
            v17.V.Item(v158.V.N).V.Field('secno').V.Put(Num(18));
          end;
          H.Call('Terminal.print',[TextValue(#87#105#110#99#104#101#115#116#101#114#32#37#100#58#32#37#100#32#104#101#97#100#115#44#32#37#100#32#116#114#97#99#107#115#44#32#37#100#32#115#101#99#116#111#114#115#32#112#101#114#32#116#114#97#99#107#46#92#110),v158,v17.V.Item(v158.V.N).V.Field('heads'),v17.V.Item(v158.V.N).V.Field('tracks'),v17.V.Item(v158.V.N).V.Field('secno')]);
        end;
      end else
      if Matches(tmp166,Num(10),nil) then begin
      end else
      begin
        v161.V.Put(H.Lookup('FsPublic.NoSuchCFE'));
      end;
      H.Call('Scheduler.ExitGate',[v20]);
      Exit(v161.V.Clone);
    end;
    function p167(const A: array of ICell): ICell; { stop }
    begin
      Result:=nil;
      CheckCount(A,0);
      if H.Call('FsDrv.RemDriver',[v18]).V.Truth then begin
      end;
    end;
    function p168(const A: array of ICell): ICell; { init_drv }
    var
      v169: ICell;
      v170: ICell;
      v171: ICell;
      v172: ICell;
      tmp173: Integer;
      tmp174: Integer;
    begin
      Result:=nil;
      CheckCount(A,0);
      v169:=Scalar('INTEGER');
      v170:=H.NewValue('Scheduler.ProcessId');
      v171:=Scalar('BOOLEAN');
      v172:=ArcVector(Num(0),Num(79),Scalar('CHAR'));
      p22([v2,AddRange(AddRange(AddRange(AddRange(Scalar('BITSET'),Num(7),nil),Num(3),nil),Num(1),nil),Num(0),nil)]);
      v16.V.Put(Scalar('BITSET'));
      p22([v6,Scalar('BITSET')]);
      v169.V.Put(Num(0));
      tmp173 := Num(1).V.N;
      tmp174 := Num(1).V.N;
      while InLoop(v169,tmp173,tmp174) do begin
        ExCheckpoint;
        v15.V.Item(v169.V.N).V.Put(ArcUnary('-',Num(1)));
        v17.V.Item(v169.V.N).V.Field('heads').V.Put(Num(4));
        v17.V.Item(v169.V.N).V.Field('tracks').V.Put(Num(306));
        v17.V.Item(v169.V.N).V.Field('secno').V.Put(Num(16));
        Advance(v169,tmp174);
      end;
      v21.V.Put(Num(16));
      H.Call('Scheduler.InitGate',[v20]);
      v170.V.Put(H.Call('Scheduler.MyTask',[]));
      p30([Builtin('ADR',[v18]),v170.V.Deref.V.Field('ParmLink'),Num(1)]);
      v18.V.Item(Num(2).V.N).V.Put(Character(0));
      if ArcBinary('=',v18,TextValue('')).V.Truth then begin
        v18.V.Put(TextValue(#100#107));
      end;
      v171.V.Put(H.Call('FsDrv.IamDriver',[v18,AddRange(AddRange(Scalar('BITSET'),Num(0),nil),Num(1),nil),H.Lookup('wd.blocked'),Callback(@p119),Callback(@p132),Callback(@p157)]));
      if v171.V.Truth then begin
        H.Call('FsPublic.VisFSerr',[v171,v172]);
        H.Call('Terminal.print',[TextValue(#37#115#92#110),v172]);
        Builtin('HALT',[Num(1)]);
      end;
      H.Call('Resource.Final',[Callback(@p167)]);
      H.Call('Scheduler.EnterGate',[v20]);
      H.Call('Scheduler.ExitGate',[v20]);
    end;
  begin
    Result:=nil;
    v1:=Num(400);
    v2:=ArcBinary('<<',Num(902),Num(30));
    v3:=ArcBinary('<<',Num(896),Num(30));
    v4:=ArcBinary('<<',Num(898),Num(30));
    v5:=ArcBinary('<<',Num(900),Num(30));
    v6:=ArcBinary('<<',Num(904),Num(30));
    v7:=Num(0);
    v8:=Num(1);
    v9:=Num(2);
    v10:=Num(3);
    v11:=Num(4);
    v12:=Num(5);
    v13:=Num(6);
    v14:=Num(7);
    v15:=ArcVector(Num(0),Num(1),Scalar('INTEGER'));
    v16:=Scalar('BITSET');
    v17:=ArcVector(Num(0),Num(1),ArcRecord(['heads','tracks','secno'],[Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER')]));
    v18:=ArcVector(Num(0),Num(63),Scalar('CHAR'));
    v19:=ArcVector(Num(0),Num(511),Scalar('CHAR'));
    v20:=H.NewValue('Scheduler.Gate');
    v21:=Scalar('INTEGER');
    v175:=H.NewValue('Scheduler.Signal');
    p168([]);
    H.Call('Scheduler.InitSignal',[v175]);
    H.Call('Scheduler.Wait',[v175]);
    if Entry='out' then Exit(p22(Args));
    if Entry='inp' then Exit(p25(Args));
    if Entry='setm' then Exit(p27(Args));
    if Entry='getm' then Exit(p29(Args));
    if Entry='MOVE' then Exit(p30(Args));
    if Entry='put' then Exit(p34(Args));
    if Entry='get' then Exit(p38(Args));
    if Entry='seek0' then Exit(p41(Args));
    if Entry='seek' then Exit(p47(Args));
    if Entry='move_head' then Exit(p55(Args));
    if Entry='test_buf' then Exit(p60(Args));
    if Entry='print_buf' then Exit(p70(Args));
    if Entry='format' then Exit(p74(Args));
    if Entry='read_sec' then Exit(p89(Args));
    if Entry='write_sec' then Exit(p106(Args));
    if Entry='DKRead' then Exit(p119(Args));
    if Entry='DKWrite' then Exit(p132(Args));
    if Entry='DKFormat' then Exit(p145(Args));
    if Entry='DKCFE' then Exit(p157(Args));
    if Entry='stop' then Exit(p167(Args));
    if Entry='init_drv' then Exit(p168(Args));
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['FsDrv.IamDriver']);
  H.Require(['FsDrv.RemDriver']);
  H.Require(['FsPublic.DataCRC']);
  H.Require(['FsPublic.NoSuchCFE']);
  H.Require(['FsPublic.NoSuchDrive']);
  H.Require(['FsPublic.NotFoundSID']);
  H.Require(['FsPublic.NotFoundTrack0']);
  H.Require(['FsPublic.NotReady']);
  H.Require(['FsPublic.SeekError']);
  H.Require(['FsPublic.VisFSerr']);
  H.Require(['Resource.Final']);
  H.Require(['Scheduler.?0']);
  H.Require(['Scheduler.?1']);
  H.Require(['Scheduler.EnterGate']);
  H.Require(['Scheduler.ExitGate']);
  H.Require(['Scheduler.Gate']);
  H.Require(['Scheduler.InitGate']);
  H.Require(['Scheduler.InitSignal']);
  H.Require(['Scheduler.MyTask']);
  H.Require(['Scheduler.ProcessId']);
  H.Require(['Scheduler.Signal']);
  H.Require(['Scheduler.Wait']);
  H.Require(['Terminal.print']);
  H.Require(['wd.CODE.getm.30891d1675']);
  H.Require(['wd.CODE.inp.c9a459984f']);
  H.Require(['wd.CODE.out.3bb4221452']);
  H.Require(['wd.CODE.setm.f6f1f148ad']);
  H.Require(['wd.blocked']);
  Result:=Main([]);
end;
end.

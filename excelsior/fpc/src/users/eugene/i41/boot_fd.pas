unit boot_fd;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
implementation
uses ExArchive,ExKronos;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { bootDSK }
  var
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
    v56: ICell;
    v57: ICell;
    v58: ICell;
    v59: ICell;
    v60: ICell;
    v61: ICell;
    v62: ICell;
    v63: ICell;
    v64: ICell;
    function p1(const A: array of ICell): ICell; { SETM }
    var
      v2: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v2:=A[0].V.Clone;
      Result:=H.Call('bootDSK.CODE.SETM.f6f1f148ad',A);
    end;
    function p3(const A: array of ICell): ICell; { GETM }
    begin
      Result:=nil;
      CheckCount(A,0);
      Result:=H.Call('bootDSK.CODE.GETM.30891d1675',A);
    end;
    function p4(const A: array of ICell): ICell; { MOVE }
    var
      v5: ICell;
      v6: ICell;
      v7: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v5:=A[0].V.Clone;
      v6:=A[1].V.Clone;
      v7:=A[2].V.Clone;
      ArcMove(A[0],A[1],A[2]);
    end;
    function p65(const A: array of ICell): ICell; { out0 }
    var
      v66: ICell;
      v67: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v66:=A[0].V.Clone;
      v67:=A[1].V.Clone;
      Result:=H.Call('bootDSK.CODE.out0.3bb4221452',A);
    end;
    function p68(const A: array of ICell): ICell; { inp0 }
    var
      v69: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v69:=A[0].V.Clone;
      Result:=H.Call('bootDSK.CODE.inp0.c9a459984f',A);
    end;
    function p70(const A: array of ICell): ICell; { out }
    var
      v71: ICell;
      v72: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v71:=A[0].V.Clone;
      v72:=A[1].V.Clone;
      if ArcBinary('IN',Num(30),CastTo(Scalar('BITSET'),v71)).V.Truth then begin
        p65([v71,ArcBinary('<<',v72,Num(8))]);
      end
      else begin
        p65([v71,v72]);
      end;
    end;
    function p73(const A: array of ICell): ICell; { inp }
    var
      v74: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v74:=A[0].V.Clone;
      if ArcBinary('IN',Num(30),CastTo(Scalar('BITSET'),v74)).V.Truth then begin
        Exit(ArcBinary('>>',p68([v74]),Num(8)).V.Clone);
      end
      else begin
        Exit(p68([v74]).V.Clone);
      end;
    end;
    function p75(const A: array of ICell): ICell; { exec }
    var
      v76: ICell;
      v77: ICell;
      v78: ICell;
      v79: ICell;
      tmp80: Integer;
      tmp81: Integer;
    begin
      Result:=nil;
      CheckCount(A,2);
      v76:=A[0].V.Clone;
      v77:=A[1].V.Clone;
      v78:=Scalar('INTEGER');
      v79:=Scalar('BITSET');
      p70([v25,v63]);
      p70([v12,v76]);
      repeat
        ExCheckpoint;
        repeat
          ExCheckpoint;
          v78.V.Put(Num(0));
          tmp80 := Num(99).V.N;
          tmp81 := Num(1).V.N;
          while InLoop(v78,tmp80,tmp81) do begin
            ExCheckpoint;
            Advance(v78,tmp81);
          end;
          v79.V.Put(CastTo(Scalar('BITSET'),p73([v12])));
        until ArcUnary('NOT',ArcBinary('IN',Num(0),v79)).V.Truth;
        v79.V.Put(CastTo(Scalar('BITSET'),p73([v12])));
      until ArcUnary('NOT',ArcBinary('IN',Num(0),v79)).V.Truth;
    end;
    function p82(const A: array of ICell): ICell; { select }
    var
      v83: ICell;
      v84: ICell;
      v85: ICell;
      v86: ICell;
      tmp87: Integer;
      tmp88: Integer;
    begin
      Result:=nil;
      CheckCount(A,1);
      v83:=A[0].V.Clone;
      v84:=Scalar('BITSET');
      v85:=Scalar('BITSET');
      v86:=Scalar('INTEGER');
      v84.V.Put(p3([]));
      p1([ArcBinary('-',v84,AddRange(Scalar('BITSET'),Num(0),Num(1)))]);
      if ArcBinary('=',p73([v25]),Num(0)).V.Truth then begin
      end;
      if ArcBinary('=',v61,v83).V.Truth then begin
        p1([v84]);
        Exit;
      end;
      v85.V.Put(AddRange(Scalar('BITSET'),Num(2),nil));
      p70([v26,v85]);
      v61.V.Put(v83);
      v85.V.Put(ArcBinary('+',ArcBinary('+',v85,CastTo(Scalar('BITSET'),ArcBinary('+',v83,Num(2)))),AddRange(Scalar('BITSET'),ArcBinary('+',v83,Num(6)),nil)));
      p70([v26,v85]);
      v86.V.Put(Num(0));
      tmp87 := Num(20000).V.N;
      tmp88 := Num(1).V.N;
      while InLoop(v86,tmp87,tmp88) do begin
        ExCheckpoint;
        Advance(v86,tmp88);
      end;
      if ArcBinary('>=',v60.V.Item(v83.V.N),Num(0)).V.Truth then begin
        p70([v13,v60.V.Item(v83.V.N)]);
      end;
      if ArcBinary('=',p73([v25]),Num(0)).V.Truth then begin
      end;
      p1([v84]);
    end;
    function p89(const A: array of ICell): ICell; { seek00 }
    var
      v90: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v90:=A[0].V.Clone;
      p82([v90]);
      p75([AddRange(AddRange(AddRange(Scalar('BITSET'),Num(3),nil),Num(1),nil),Num(0),nil),Num(150)]);
      if ArcBinary('IN',Num(0),CastTo(Scalar('BITSET'),p73([v12]))).V.Truth then begin
        Exit(v40.V.Clone);
      end;
      if ArcBinary('IN',Num(7),CastTo(Scalar('BITSET'),p73([v12]))).V.Truth then begin
        Exit(v35.V.Clone);
      end;
      if ArcUnary('NOT',ArcBinary('IN',Num(2),CastTo(Scalar('BITSET'),p73([v12])))).V.Truth then begin
        Exit(v51.V.Clone);
      end;
      v60.V.Item(v61.V.N).V.Put(Num(0));
      p70([v13,Num(0)]);
      Exit(Bool(False).V.Clone);
    end;
    function p91(const A: array of ICell): ICell; { step }
    var
      v92: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v92:=A[0].V.Clone;
      p82([v92]);
      p75([AddRange(AddRange(AddRange(AddRange(AddRange(Scalar('BITSET'),Num(6),nil),Num(4),nil),Num(3),nil),Num(1),nil),Num(0),nil),Num(50)]);
      if ArcBinary('IN',Num(0),CastTo(Scalar('BITSET'),p73([v12]))).V.Truth then begin
        Exit(v40.V.Clone);
      end;
      if ArcBinary('IN',Num(7),CastTo(Scalar('BITSET'),p73([v12]))).V.Truth then begin
        Exit(v35.V.Clone);
      end;
      Builtin('INC',[v60.V.Item(v61.V.N)]);
      if ArcBinary('#',v60.V.Item(v61.V.N),p73([v13])).V.Truth then begin
        Exit(v50.V.Clone);
      end;
      Exit(Bool(False).V.Clone);
    end;
    function p93(const A: array of ICell): ICell; { move_head }
    var
      v94: ICell;
      v95: ICell;
      v96: ICell;
      v97: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v94:=A[0].V.Clone;
      v95:=A[1].V.Clone;
      v96:=Scalar('INTEGER');
      v97:=Scalar('BOOLEAN');
      p82([v94]);
      if ArcBinary('IN',Num(0),CastTo(Scalar('BITSET'),p73([v12]))).V.Truth then begin
        Exit(v40.V.Clone);
      end;
      if ArcBinary('#',v95,v60.V.Item(v61.V.N)).V.Truth then begin
        if ArcBinary('<',v60.V.Item(v61.V.N),Num(0)).V.Truth then begin
          v97.V.Put(p89([v94]));
          if v97.V.Truth then begin
            Exit(v97.V.Clone);
          end;
        end;
        p70([v13,v60.V.Item(v61.V.N)]);
        p70([v15,v95]);
        p75([AddRange(AddRange(AddRange(Scalar('BITSET'),Num(4),nil),Num(3),nil),Num(2),nil),Num(200)]);
        v60.V.Item(v61.V.N).V.Put(ArcUnary('-',Num(1)));
        if ArcBinary('IN',Num(0),CastTo(Scalar('BITSET'),p73([v12]))).V.Truth then begin
          Exit(v40.V.Clone);
        end;
        if ArcBinary('IN',Num(7),CastTo(Scalar('BITSET'),p73([v12]))).V.Truth then begin
          Exit(v35.V.Clone);
        end;
        if ArcBinary('IN',Num(4),CastTo(Scalar('BITSET'),p73([v12]))).V.Truth then begin
          Exit(v55.V.Clone);
        end;
        if Bool(ArcBinary('=',v95,Num(0)).V.Truth and ArcUnary('NOT',ArcBinary('IN',Num(2),CastTo(Scalar('BITSET'),p73([v12])))).V.Truth).V.Truth then begin
          Exit(v51.V.Clone);
        end;
        v60.V.Item(v61.V.N).V.Put(v95);
        p70([v13,v95]);
      end;
      Exit(Bool(False).V.Clone);
    end;
    function p98(const A: array of ICell): ICell; { fd_buf }
    begin
      Result:=nil;
      CheckCount(A,0);
      p70([v24,Num(0)]);
      p70([v20,v8]);
      p70([v20,ArcBinary('>>',v8,Num(8))]);
      p70([v21,Num(0)]);
      p70([v21,Num(84)]);
      p70([v25,v63]);
      p70([v24,Num(4)]);
    end;
    function p99(const A: array of ICell): ICell; { read }
    var
      v100: ICell;
      v101: ICell;
      v102: ICell;
      v103: ICell;
      v104: ICell;
      v105: ICell;
      v106: ICell;
      v107: ICell;
      v108: ICell;
      v109: ICell;
      v110: ICell;
      v111: ICell;
      v112: ICell;
      v113: ICell;
      tmp114: ICell;
      tmp115: Integer;
      tmp116: Integer;
    begin
      Result:=nil;
      CheckCount(A,4);
      v100:=A[0].V.Clone;
      v101:=A[1].V.Clone;
      v102:=A[2].V.Clone;
      v103:=A[3].V.Clone;
      v104:=Scalar('INTEGER');
      v105:=Scalar('INTEGER');
      v106:=Scalar('INTEGER');
      v107:=Scalar('INTEGER');
      v108:=Scalar('INTEGER');
      v109:=Scalar('INTEGER');
      v110:=Scalar('BOOLEAN');
      v111:=Scalar('ADDRESS');
      v112:=Scalar('ADDRESS');
      v113:=Scalar('BITSET');
      if Bool(ArcBinary('<',v100,Num(0)).V.Truth or ArcBinary('>',v100,Builtin('HIGH',[v62])).V.Truth).V.Truth then begin
        Exit(v33.V.Clone);
      end;
      tmp114:=v62.V.Item(v100.V.N);
      v106.V.Put(ArcBinary('*',v101,ArcBinary('DIV',Num(4096),ArcField(H,[tmp114],'secsize','bootDSK.secsize'))));
      v104.V.Put(ArcBinary('DIV',v106,ArcField(H,[tmp114],'secno','bootDSK.secno')));
      v105.V.Put(ArcBinary('MOD',v104,ArcField(H,[tmp114],'heads','bootDSK.heads')));
      v104.V.Put(ArcBinary('+',ArcBinary('DIV',v104,ArcField(H,[tmp114],'heads','bootDSK.heads')),ArcField(H,[tmp114],'restrk','bootDSK.restrk')));
      v106.V.Put(ArcBinary('MOD',v106,ArcField(H,[tmp114],'secno','bootDSK.secno')));
      while True do begin
        ExCheckpoint;
        v110.V.Put(p93([v100,v104]));
        if v110.V.Truth then begin
          Exit(v110.V.Clone);
        end;
        if ArcBinary('>',v105,Num(0)).V.Truth then begin
          Builtin('INCL',[v63,Num(6)]);
        end
        else begin
          Builtin('EXCL',[v63,Num(6)]);
        end;
        p98([]);
        v107.V.Put(ArcBinary('DIV',ArcBinary('-',ArcBinary('+',v103,ArcField(H,[tmp114],'secsize','bootDSK.secsize')),Num(1)),ArcField(H,[tmp114],'secsize','bootDSK.secsize')));
        if ArcBinary('>',v107,ArcBinary('-',ArcField(H,[tmp114],'secno','bootDSK.secno'),v106)).V.Truth then begin
          v107.V.Put(ArcBinary('-',ArcField(H,[tmp114],'secno','bootDSK.secno'),v106));
        end;
        v108.V.Put(v107);
        p70([v14,ArcBinary('+',v106,Num(1))]);
        Builtin('INC',[v106,v107]);
        repeat
          ExCheckpoint;
          if ArcBinary('=',v105,Num(0)).V.Truth then begin
            p70([v12,AddRange(Scalar('BITSET'),Num(7),nil)]);
          end
          else begin
            p70([v12,AddRange(AddRange(Scalar('BITSET'),Num(7),nil),Num(3),nil)]);
          end;
          repeat
            ExCheckpoint;
            repeat
              ExCheckpoint;
              v109.V.Put(Num(0));
              tmp115 := Num(99).V.N;
              tmp116 := Num(1).V.N;
              while InLoop(v109,tmp115,tmp116) do begin
                ExCheckpoint;
                Advance(v109,tmp116);
              end;
              v113.V.Put(CastTo(Scalar('BITSET'),p73([v12])));
            until ArcUnary('NOT',ArcBinary('IN',Num(0),v113)).V.Truth;
            v113.V.Put(CastTo(Scalar('BITSET'),p73([v12])));
          until ArcUnary('NOT',ArcBinary('IN',Num(0),v113)).V.Truth;
          if ArcBinary('IN',Num(7),v113).V.Truth then begin
            Exit(v35.V.Clone);
          end;
          if ArcBinary('#',ArcBinary('*',v113,AddRange(AddRange(Scalar('BITSET'),Num(1),nil),Num(2),nil)),Scalar('BITSET')).V.Truth then begin
            Exit(v52.V.Clone);
          end;
          if ArcBinary('#',ArcBinary('*',v113,AddRange(AddRange(AddRange(Scalar('BITSET'),Num(4),nil),Num(5),nil),Num(3),nil)),Scalar('BITSET')).V.Truth then begin
            Exit(v28.V.Clone);
          end;
          p70([v14,ArcBinary('+',CastTo(Scalar('INTEGER'),p73([v14])),Num(1))]);
          Builtin('DEC',[v107]);
        until ArcBinary('=',v107,Num(0)).V.Truth;
        v108.V.Put(ArcBinary('*',ArcBinary('DIV',ArcField(H,[tmp114],'secsize','bootDSK.secsize'),Num(4)),v108));
        p4([v102,v59,v108]);
        v102.V.Put(ArcBinary('+',v102,v108));
        Builtin('DEC',[v103,ArcBinary('*',v108,Num(4))]);
        if Bool(ArcBinary('#',p73([v14]),ArcBinary('+',v106,Num(1))).V.Truth or ArcBinary('#',ArcBinary('*',CastTo(Scalar('BITSET'),p73([v12])),AddRange(AddRange(AddRange(Scalar('BITSET'),Num(4),nil),Num(5),nil),Num(3),nil)),Scalar('BITSET')).V.Truth).V.Truth then begin
          Exit(v28.V.Clone);
        end;
        if ArcBinary('<=',v103,Num(0)).V.Truth then begin
          Break;
        end;
        v106.V.Put(Num(0));
        Builtin('INC',[v105]);
        if ArcBinary('=',v105,ArcField(H,[tmp114],'heads','bootDSK.heads')).V.Truth then begin
          v105.V.Put(Num(0));
          Builtin('INC',[v104]);
        end;
      end;
      Exit(Bool(False).V.Clone);
    end;
    function p117(const A: array of ICell): ICell; { init_driver }
    var
      v118: ICell;
      v119: ICell;
      v120: ICell;
      tmp121: Integer;
      tmp122: Integer;
      tmp123: Integer;
      tmp124: Integer;
      tmp125: Integer;
      tmp126: Integer;
      tmp127: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v118:=Scalar('ADDRESS');
      v119:=Scalar('INTEGER');
      v120:=Scalar('INTEGER');
      p70([v26,Num(0)]);
      p70([v26,AddRange(AddRange(Scalar('BITSET'),Num(1),nil),Num(6),nil)]);
      p70([v26,AddRange(AddRange(AddRange(Scalar('BITSET'),Num(1),nil),Num(6),nil),Num(2),nil)]);
      v63.V.Put(CastTo(Scalar('BITSET'),ArcBinary('DIV',v8,ArcBinary('*',Num(1024),Num(64)))));
      p70([v25,v63]);
      v59.V.Put(CastTo(Scalar('ADDRESS'),ArcBinary('+',Num(15728640),ArcBinary('DIV',v8,Num(4)))));
      v119.V.Put(Num(0));
      tmp121 := Builtin('HIGH',[v59.V.Deref]).V.N;
      tmp122 := Num(1).V.N;
      while InLoop(v119,tmp121,tmp122) do begin
        ExCheckpoint;
        StoreValue(v59.V.Deref.V.Item(v119.V.N),Character(0));
        Advance(v119,tmp122);
      end;
      while ArcBinary('IN',Num(0),CastTo(Scalar('BITSET'),p73([v12]))).V.Truth do begin
        ExCheckpoint;
      end;
      p70([v26,Num(4)]);
      v61.V.Put(ArcUnary('-',Num(1)));
      v119.V.Put(Num(0));
      tmp123 := Builtin('HIGH',[v60]).V.N;
      tmp124 := Num(1).V.N;
      while InLoop(v119,tmp123,tmp124) do begin
        ExCheckpoint;
        v60.V.Item(v119.V.N).V.Put(ArcUnary('-',Num(1)));
        Advance(v119,tmp124);
      end;
      p70([v26,AddRange(Scalar('BITSET'),Num(2),nil)]);
      p70([v12,AddRange(AddRange(AddRange(Scalar('BITSET'),Num(7),nil),Num(6),nil),Num(4),nil)]);
      v119.V.Put(Num(0));
      tmp125 := Builtin('HIGH',[v62]).V.N;
      tmp126 := Num(1).V.N;
      while InLoop(v119,tmp125,tmp126) do begin
        ExCheckpoint;
        tmp127:=v62.V.Item(v119.V.N);
        ArcField(H,[tmp127],'tracks','bootDSK.tracks').V.Put(v11);
        ArcField(H,[tmp127],'heads','bootDSK.heads').V.Put(Num(1));
        ArcField(H,[tmp127],'secno','bootDSK.secno').V.Put(Num(5));
        ArcField(H,[tmp127],'secsize','bootDSK.secsize').V.Put(Num(1024));
        ArcField(H,[tmp127],'restrk','bootDSK.restrk').V.Put(Num(0));
        ArcField(H,[tmp127],'status','bootDSK.status').V.Put(Scalar('BITSET'));
        Advance(v119,tmp126);
      end;
    end;
    function p128(const A: array of ICell): ICell; { read_block }
    var
      v129: ICell;
      v130: ICell;
      v131: ICell;
      v132: ICell;
      v133: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v129:=A[0].V.Clone;
      v130:=A[1].V.Clone;
      v131:=A[2];
      v132:=Scalar('BOOLEAN');
      v133:=Scalar('INTEGER');
      if ArcUnary('NOT',v64).V.Truth then begin
        p117([]);
        v64.V.Put(Bool(True));
      end;
      v131.V.Put(Num(0));
      v133.V.Put(v10);
      repeat
        ExCheckpoint;
        v132.V.Put(p99([v9,v129,v130,Num(4096)]));
        Builtin('DEC',[v133]);
        if v132.V.Truth then begin
          v60.V.Item(v9.V.N).V.Put(ArcUnary('-',Num(1)));
        end;
      until Bool(ArcUnary('NOT',v132).V.Truth or ArcBinary('=',v133,Num(0)).V.Truth).V.Truth;
      if v132.V.Truth then begin
        v131.V.Put(CastTo(Scalar('INTEGER'),v132));
      end;
    end;
  begin
    Result:=nil;
    v8:=Num(1007616);
    v9:=Num(0);
    v10:=Num(4);
    v11:=Num(40);
    v12:=ArcBinary('<<',Num(92),Num(30));
    v13:=ArcBinary('<<',Num(89),Num(30));
    v14:=ArcBinary('<<',Num(90),Num(30));
    v15:=ArcBinary('<<',Num(91),Num(30));
    v16:=ArcBinary('<<',Num(80),Num(30));
    v17:=ArcBinary('<<',Num(81),Num(30));
    v18:=ArcBinary('<<',Num(82),Num(30));
    v19:=ArcBinary('<<',Num(83),Num(30));
    v20:=ArcBinary('<<',Num(84),Num(30));
    v21:=ArcBinary('<<',Num(85),Num(30));
    v22:=ArcBinary('<<',Num(86),Num(30));
    v23:=ArcBinary('<<',Num(87),Num(30));
    v24:=ArcBinary('<<',Num(88),Num(30));
    v25:=ArcBinary('<<',Num(94),Num(30));
    v26:=ArcBinary('<<',Num(95),Num(30));
    v27:=Num(30);
    v28:=CastTo(Scalar('BOOLEAN'),ArcBinary('+',v27,Num(0)));
    v29:=CastTo(Scalar('BOOLEAN'),ArcBinary('+',v27,Num(1)));
    v30:=CastTo(Scalar('BOOLEAN'),ArcBinary('+',v27,Num(2)));
    v31:=CastTo(Scalar('BOOLEAN'),ArcBinary('+',v27,Num(3)));
    v32:=CastTo(Scalar('BOOLEAN'),ArcBinary('+',v27,Num(4)));
    v33:=CastTo(Scalar('BOOLEAN'),ArcBinary('+',v27,Num(5)));
    v34:=CastTo(Scalar('BOOLEAN'),ArcBinary('+',v27,Num(6)));
    v35:=CastTo(Scalar('BOOLEAN'),ArcBinary('+',v27,Num(7)));
    v36:=CastTo(Scalar('BOOLEAN'),ArcBinary('+',v27,Num(8)));
    v37:=CastTo(Scalar('BOOLEAN'),ArcBinary('+',v27,Num(9)));
    v38:=CastTo(Scalar('BOOLEAN'),ArcBinary('+',v27,Num(10)));
    v39:=CastTo(Scalar('BOOLEAN'),ArcBinary('+',v27,Num(11)));
    v40:=CastTo(Scalar('BOOLEAN'),ArcBinary('+',v27,Num(12)));
    v41:=CastTo(Scalar('BOOLEAN'),ArcBinary('+',v27,Num(13)));
    v42:=CastTo(Scalar('BOOLEAN'),ArcBinary('+',v27,Num(14)));
    v43:=CastTo(Scalar('BOOLEAN'),ArcBinary('+',v27,Num(15)));
    v44:=CastTo(Scalar('BOOLEAN'),ArcBinary('+',v27,Num(16)));
    v45:=CastTo(Scalar('BOOLEAN'),ArcBinary('+',v27,Num(17)));
    v46:=CastTo(Scalar('BOOLEAN'),ArcBinary('+',v27,Num(18)));
    v47:=CastTo(Scalar('BOOLEAN'),ArcBinary('+',v27,Num(19)));
    v48:=CastTo(Scalar('BOOLEAN'),ArcBinary('+',v27,Num(20)));
    v49:=CastTo(Scalar('BOOLEAN'),ArcBinary('+',v27,Num(21)));
    v50:=CastTo(Scalar('BOOLEAN'),ArcBinary('+',v27,Num(25)));
    v51:=CastTo(Scalar('BOOLEAN'),ArcBinary('+',v27,Num(26)));
    v52:=CastTo(Scalar('BOOLEAN'),ArcBinary('+',v27,Num(27)));
    v53:=CastTo(Scalar('BOOLEAN'),ArcBinary('+',v27,Num(28)));
    v54:=CastTo(Scalar('BOOLEAN'),ArcBinary('+',v27,Num(29)));
    v55:=CastTo(Scalar('BOOLEAN'),ArcBinary('+',v27,Num(30)));
    v56:=CastTo(Scalar('BOOLEAN'),ArcBinary('+',v27,Num(31)));
    v57:=CastTo(Scalar('BOOLEAN'),ArcBinary('+',v27,Num(32)));
    v58:=CastTo(Scalar('BOOLEAN'),ArcBinary('+',v27,Num(33)));
    v59:=Scalar('ADDRESS');
    v60:=ArcVector(Num(0),Num(1),Scalar('INTEGER'));
    v61:=Scalar('INTEGER');
    v62:=ArcVector(Num(0),Builtin('HIGH',[v60]),ArcRecord(['tracks','secno','secsize','heads','restrk','status'],[Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('INTEGER'),Scalar('BITSET')]));
    v63:=Scalar('BITSET');
    v64:=Scalar('BOOLEAN');
    v64.V.Put(Bool(False));
    H.Lookup('bootDSK.boot_device').V.Put(TextValue(#102#100#48));
    H.Lookup('bootDSK.boot_device').V.Item(Num(2).V.N).V.Put(CastTo(Scalar('CHAR'),ArcBinary('+',Builtin('ORD',[TextValue(#48)]),v9)));
    if Entry='SETM' then Exit(p1(Args));
    if Entry='GETM' then Exit(p3(Args));
    if Entry='MOVE' then Exit(p4(Args));
    if Entry='out0' then Exit(p65(Args));
    if Entry='inp0' then Exit(p68(Args));
    if Entry='out' then Exit(p70(Args));
    if Entry='inp' then Exit(p73(Args));
    if Entry='exec' then Exit(p75(Args));
    if Entry='select' then Exit(p82(Args));
    if Entry='seek00' then Exit(p89(Args));
    if Entry='step' then Exit(p91(Args));
    if Entry='move_head' then Exit(p93(Args));
    if Entry='fd_buf' then Exit(p98(Args));
    if Entry='read' then Exit(p99(Args));
    if Entry='init_driver' then Exit(p117(Args));
    if Entry='read_block' then Exit(p128(Args));
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['bootDSK.CODE.GETM.30891d1675']);
  H.Require(['bootDSK.CODE.SETM.f6f1f148ad']);
  H.Require(['bootDSK.CODE.inp0.c9a459984f']);
  H.Require(['bootDSK.CODE.out0.3bb4221452']);
  H.Require(['bootDSK.boot_device']);
  Result:=Main([]);
end;
end.

unit bmu6;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
implementation
uses ExArchive,ExKronos;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { bmu6 }
  var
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
    v56: ICell;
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
    v114: ICell;
    v115: ICell;
    v116: ICell;
    v117: ICell;
    v118: ICell;
    v119: ICell;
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
    v130: ICell;
    v131: ICell;
    v132: ICell;
    v133: ICell;
    v134: ICell;
    v135: ICell;
    v150: ICell;
    v151: ICell;
    v283: ICell;
    tmp284: Integer;
    tmp285: Integer;
    tmp286: Integer;
    tmp287: Integer;
    tmp288: Integer;
    tmp289: Integer;
    function p1(const A: array of ICell): ICell; { MOVE }
    var
      v2: ICell;
      v3: ICell;
      v4: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v2:=A[0].V.Clone;
      v3:=A[1].V.Clone;
      v4:=A[2].V.Clone;
      ArcMove(A[0],A[1],A[2]);
    end;
    function p136(const A: array of ICell): ICell; { b1 }
    var
      v137: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v137:=A[0].V.Clone;
      H.Call('UTK6.b',[v137,Num(1)]);
    end;
    function p138(const A: array of ICell): ICell; { b0 }
    var
      v139: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v139:=A[0].V.Clone;
      H.Call('UTK6.b',[v139,Num(0)]);
    end;
    function p140(const A: array of ICell): ICell; { a1 }
    var
      v141: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v141:=A[0].V.Clone;
      H.Call('UTK6.a',[v141,Num(1)]);
    end;
    function p142(const A: array of ICell): ICell; { a0 }
    var
      v143: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v143:=A[0].V.Clone;
      H.Call('UTK6.a',[v143,Num(0)]);
    end;
    function p144(const A: array of ICell): ICell; { ?0 }
    var
      v145: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v145:=A[0].V.Clone;
      Exit(H.Call('UTK6.b?',[v145,Num(0)]).V.Clone);
    end;
    function p146(const A: array of ICell): ICell; { ?1 }
    var
      v147: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v147:=A[0].V.Clone;
      Exit(H.Call('UTK6.b?',[v147,Num(1)]).V.Clone);
    end;
    function p148(const A: array of ICell): ICell; { takt }
    begin
      Result:=nil;
      CheckCount(A,0);
      H.Call('UTK6.b',[v12,Num(1)]);
      H.Call('UTK6.b',[v13,Num(0)]);
      H.Call('UTK6.b',[v12,Num(0)]);
      H.Call('UTK6.b',[v13,Num(1)]);
    end;
    function p149(const A: array of ICell): ICell; { reset }
    begin
      Result:=nil;
      CheckCount(A,0);
      H.Call('UTK6.b',[v11,Num(0)]);
      p148([]);
      p148([]);
      p148([]);
      H.Call('UTK6.b',[v11,Num(1)]);
      p148([]);
    end;
    function p152(const A: array of ICell): ICell; { getcmd }
      function p153(const A: array of ICell): ICell; { get }
      var
        v154: ICell;
        v155: ICell;
      begin
        Result:=nil;
        CheckCount(A,2);
        v154:=A[0].V.Clone;
        v155:=A[1].V.Clone;
        Builtin('ASSERT',[ArcUnary('NOT',ArcBinary('IN',ArcBinary('MOD',v154,Num(32)),v150.V.Item(ArcBinary('DIV',v154,Num(32)).V.N)))]);
        Builtin('INCL',[v150.V.Item(ArcBinary('DIV',v154,Num(32)).V.N),ArcBinary('MOD',v154,Num(32))]);
        if p146([v155]).V.Truth then begin
          Builtin('INCL',[v151.V.Item(ArcBinary('DIV',v154,Num(32)).V.N),ArcBinary('MOD',v154,Num(32))]);
        end;
      end;
    begin
      Result:=nil;
      CheckCount(A,0);
      H.Call('UTK6.b',[v9,Num(1)]);
      v150.V.Item(Num(0).V.N).V.Put(Scalar('BITSET'));
      v150.V.Item(Num(1).V.N).V.Put(Scalar('BITSET'));
      v151.V.Item(Num(0).V.N).V.Put(Scalar('BITSET'));
      v151.V.Item(Num(1).V.N).V.Put(Scalar('BITSET'));
      p153([Num(49),v42]);
      p153([Num(57),v43]);
      p153([Num(48),v44]);
      p153([Num(42),v45]);
      p153([Num(51),v46]);
      p153([Num(40),v47]);
      p153([Num(41),v48]);
      p153([Num(54),v49]);
      p153([Num(10),v50]);
      p153([Num(9),v51]);
      p153([Num(53),v52]);
      p153([Num(63),v53]);
      p153([Num(44),v54]);
      p153([Num(19),v55]);
      p153([Num(52),v56]);
      p153([Num(45),v57]);
      p153([Num(46),v58]);
      p153([Num(22),v59]);
      p153([Num(17),v60]);
      p153([Num(4),v61]);
      p153([Num(5),v62]);
      p153([Num(6),v63]);
      p153([Num(13),v66]);
      p153([Num(3),v67]);
      p153([Num(7),v64]);
      p153([Num(14),v65]);
      p153([Num(18),v68]);
      p153([Num(2),v69]);
      p153([Num(24),v72]);
      p153([Num(8),v73]);
      p153([Num(1),v70]);
      p153([Num(0),v71]);
      p153([Num(21),v75]);
      p153([Num(12),v74]);
      p153([Num(28),v101]);
      p153([Num(61),v76]);
      p153([Num(62),v77]);
      p153([Num(60),v78]);
      p153([Num(59),v79]);
    end;
    function p156(const A: array of ICell): ICell; { uadr? }
    var
      v157: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v157:=Scalar('BITSET');
      v157.V.Put(Scalar('BITSET'));
      if p146([v80]).V.Truth then begin
        Builtin('INCL',[v157,Num(0)]);
      end;
      if p146([v81]).V.Truth then begin
        Builtin('INCL',[v157,Num(1)]);
      end;
      if p146([v82]).V.Truth then begin
        Builtin('INCL',[v157,Num(2)]);
      end;
      if p146([v83]).V.Truth then begin
        Builtin('INCL',[v157,Num(3)]);
      end;
      if p146([v84]).V.Truth then begin
        Builtin('INCL',[v157,Num(4)]);
      end;
      if p146([v85]).V.Truth then begin
        Builtin('INCL',[v157,Num(5)]);
      end;
      if p146([v86]).V.Truth then begin
        Builtin('INCL',[v157,Num(6)]);
      end;
      if p146([v87]).V.Truth then begin
        Builtin('INCL',[v157,Num(7)]);
      end;
      if p146([v88]).V.Truth then begin
        Builtin('INCL',[v157,Num(8)]);
      end;
      if p146([v89]).V.Truth then begin
        Builtin('INCL',[v157,Num(9)]);
      end;
      if p146([v90]).V.Truth then begin
        Builtin('INCL',[v157,Num(10)]);
      end;
      if p146([v91]).V.Truth then begin
        Builtin('INCL',[v157,Num(11)]);
      end;
      Exit(CastTo(Scalar('INTEGER'),v157).V.Clone);
    end;
    function p158(const A: array of ICell): ICell; { wait }
    var
      v159: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v159:=Scalar('CHAR');
      if H.Call('UTK6.b?',[v12,Num(1)]).V.Truth then begin
      end;
      H.Call('Terminal.print',[TextValue(#32#238#193#214#205#201#212#197#32#204#192#194#213#192#32#203#204#193#215#201#219#213#32#196#204#209#32#208#210#207#196#207#204#214#197#206#201#209#46#46#46#92#114)]);
      v159.V.Put(H.Call('Terminal.Read',[]));
      H.Call('Terminal.print',[TextValue(#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#92#110)]);
    end;
    function p160(const A: array of ICell): ICell; { testrg }
    var
      v174: ICell;
      tmp175: Integer;
      tmp176: Integer;
      tmp177: Integer;
      tmp178: Integer;
      tmp179: Integer;
      tmp180: Integer;
      tmp181: Integer;
      tmp182: Integer;
      function p161(const A: array of ICell): ICell; { reg }
      var
        v162: ICell;
        v163: ICell;
        v164: ICell;
        v165: ICell;
        tmp166: Integer;
        tmp167: Integer;
        tmp168: Integer;
        tmp169: Integer;
        tmp170: Integer;
        tmp171: Integer;
        tmp172: Integer;
        tmp173: Integer;
      begin
        Result:=nil;
        CheckCount(A,0);
        v162:=ArcVector(Num(0),Num(1),Scalar('BITSET'));
        v163:=Scalar('INTEGER');
        v164:=Scalar('INTEGER');
        v165:=Scalar('CHAR');
        p149([]);
        H.Call('UTK6.b',[v7,Num(0)]);
        v163.V.Put(Num(0));
        tmp166 := Num(63).V.N;
        tmp167 := Num(1).V.N;
        while InLoop(v163,tmp166,tmp167) do begin
          ExCheckpoint;
          H.Call('UTK6.b',[v8,Num(1)]);
          H.Call('UTK6.b',[v8,Num(0)]);
          Advance(v163,tmp167);
        end;
        v162.V.Item(Num(0).V.N).V.Put(AddRange(Scalar('BITSET'),Num(0),nil));
        v162.V.Item(Num(1).V.N).V.Put(Scalar('BITSET'));
        H.Call('UTK6.b',[v7,Num(1)]);
        H.Call('UTK6.b',[v8,Num(1)]);
        H.Call('UTK6.b',[v8,Num(0)]);
        H.Call('UTK6.b',[v7,Num(0)]);
        v163.V.Put(Num(0));
        tmp168 := Num(63).V.N;
        tmp169 := Num(1).V.N;
        while InLoop(v163,tmp168,tmp169) do begin
          ExCheckpoint;
          p152([]);
          if Bool(ArcBinary('#',ArcBinary('*',v162.V.Item(Num(0).V.N),v150.V.Item(Num(0).V.N)),v151.V.Item(Num(0).V.N)).V.Truth or ArcBinary('#',ArcBinary('*',v162.V.Item(Num(1).V.N),v150.V.Item(Num(1).V.N)),v151.V.Item(Num(1).V.N)).V.Truth).V.Truth then begin
            H.Call('Terminal.print',[TextValue(#239#219#201#194#203#193#32#215#32#210#197#199#201#211#212#210#197#32#205#201#203#210#207#203#207#205#193#206#196#217#58#92#110)]);
            v164.V.Put(Num(0));
            tmp170 := Num(31).V.N;
            tmp171 := Num(1).V.N;
            while InLoop(v164,tmp170,tmp171) do begin
              ExCheckpoint;
              if ArcBinary('IN',v164,ArcBinary('/',ArcBinary('*',v162.V.Item(Num(0).V.N),v150.V.Item(Num(0).V.N)),v151.V.Item(Num(0).V.N))).V.Truth then begin
                H.Call('Terminal.print',[TextValue(#32#32#194#201#212#32#37#100#32#196#207#204#214#197#206#32#194#217#212#216#32#37#100#46#92#110),v164,ArcBinary('=',v164,v163)]);
              end;
              Advance(v164,tmp171);
            end;
            v164.V.Put(Num(0));
            tmp172 := Num(31).V.N;
            tmp173 := Num(1).V.N;
            while InLoop(v164,tmp172,tmp173) do begin
              ExCheckpoint;
              if ArcBinary('IN',v164,ArcBinary('/',ArcBinary('*',v162.V.Item(Num(1).V.N),v150.V.Item(Num(1).V.N)),v151.V.Item(Num(1).V.N))).V.Truth then begin
                H.Call('Terminal.print',[TextValue(#32#32#194#201#212#32#37#100#32#196#207#204#214#197#206#32#194#217#212#216#32#37#100#46#92#110),ArcBinary('+',v164,Num(32)),ArcBinary('=',ArcBinary('+',v164,Num(32)),v163)]);
              end;
              Advance(v164,tmp173);
            end;
            p158([]);
          end
          else begin
            p148([]);
            if p144([v92]).V.Truth then begin
              H.Call('Terminal.print',[TextValue(#235#193#203#207#199#207#32#222#197#210#212#193#32#215#207#218#206#201#203#32#67#82#65#83#72#63#32#237#201#203#210#207#203#207#205#193#206#196#193#32#123#37#100#125#46#92#110),v163]);
              p158([]);
            end;
          end;
          H.Call('UTK6.b',[v8,Num(1)]);
          H.Call('UTK6.b',[v8,Num(0)]);
          if ArcBinary('IN',Num(31),v162.V.Item(Num(0).V.N)).V.Truth then begin
            v162.V.Item(Num(0).V.N).V.Put(Scalar('BITSET'));
            v162.V.Item(Num(1).V.N).V.Put(AddRange(Scalar('BITSET'),Num(0),nil));
          end
          else begin
            v162.V.Item(Num(0).V.N).V.Put(ArcBinary('<<',v162.V.Item(Num(0).V.N),Num(1)));
            v162.V.Item(Num(1).V.N).V.Put(ArcBinary('<<',v162.V.Item(Num(1).V.N),Num(1)));
          end;
          Advance(v163,tmp169);
        end;
        Exit(Bool(True).V.Clone);
      end;
    begin
      Result:=nil;
      CheckCount(A,0);
      v174:=Scalar('INTEGER');
      H.Call('UTK6.b',[v11,Num(1)]);
      H.Call('UTK6.b',[v13,Num(1)]);
      H.Call('UTK6.b',[v12,Num(0)]);
      H.Call('UTK6.b',[v8,Num(0)]);
      H.Call('UTK6.b',[v10,Num(0)]);
      H.Call('UTK6.b',[v5,Num(0)]);
      H.Call('UTK6.b',[v6,Num(0)]);
      v174.V.Put(Num(63));
      tmp175 := Num(0).V.N;
      tmp176 := ArcUnary('-',Num(1)).V.N;
      while InLoop(v174,tmp175,tmp176) do begin
        ExCheckpoint;
        H.Call('UTK6.b',[v7,CastTo(Scalar('INTEGER'),ArcBinary('=',v174,Num(11)))]);
        H.Call('UTK6.b',[v8,Num(1)]);
        H.Call('UTK6.b',[v8,Num(0)]);
        Advance(v174,tmp176);
      end;
      H.Call('UTK6.b',[v13,Num(0)]);
      H.Call('UTK6.b',[v13,Num(1)]);
      H.Call('UTK6.b',[v13,Num(0)]);
      H.Call('UTK6.b',[v13,Num(1)]);
      while True do begin
        ExCheckpoint;
        if p161([]).V.Truth then begin
          Exit;
        end;
        while True do begin
          ExCheckpoint;
          H.Call('UTK6.b',[v7,Num(0)]);
          H.Call('UTK6.b',[v8,Num(1)]);
          H.Call('UTK6.b',[v8,Num(0)]);
          H.Call('UTK6.b',[v7,Num(1)]);
          H.Call('UTK6.b',[v8,Num(1)]);
          H.Call('UTK6.b',[v8,Num(0)]);
          if ArcBinary('#',H.Call('Terminal.BusyRead',[]),Character(0)).V.Truth then begin
            Break;
          end;
        end;
      end;
      v174.V.Put(Num(63));
      tmp177 := Num(0).V.N;
      tmp178 := ArcUnary('-',Num(1)).V.N;
      while InLoop(v174,tmp177,tmp178) do begin
        ExCheckpoint;
        H.Call('UTK6.b',[v7,CastTo(Scalar('INTEGER'),ArcBinary('=',v174,Num(11)))]);
        H.Call('UTK6.b',[v8,Num(1)]);
        H.Call('UTK6.b',[v8,Num(0)]);
        Advance(v174,tmp178);
      end;
      p149([]);
      H.Call('UTK6.b',[v7,Num(1)]);
      H.Call('UTK6.b',[v8,Num(1)]);
      H.Call('UTK6.b',[v8,Num(0)]);
      H.Call('UTK6.b',[v8,Num(1)]);
      H.Call('UTK6.b',[v8,Num(0)]);
      H.Call('UTK6.b',[v7,Num(0)]);
      v174.V.Put(Num(0));
      tmp179 := Num(62).V.N;
      tmp180 := Num(1).V.N;
      while InLoop(v174,tmp179,tmp180) do begin
        ExCheckpoint;
        p148([]);
        if p146([v92]).V.Truth then begin
          H.Call('Terminal.print',[TextValue(#240#207#222#197#205#213#45#212#207#32#206#197#212#32#211#201#199#206#193#204#193#32#66#67#82#65#83#72#46#32#237#201#203#210#207#203#207#205#193#206#196#193#32#123#37#100#44#37#100#125#46#92#110),v174,ArcBinary('+',v174,Num(1))]);
          p158([]);
        end
        else begin
          H.Call('UTK6.b',[v11,Num(0)]);
          p148([]);
          H.Call('UTK6.b',[v11,Num(1)]);
          p148([]);
          if p144([v92]).V.Truth then begin
            H.Call('Terminal.print',[TextValue(#238#197#32#205#207#199#213#32#211#194#210#207#211#201#212#216#32#67#82#65#83#72#46#92#110)]);
            p158([]);
          end;
        end;
        H.Call('UTK6.b',[v8,Num(1)]);
        H.Call('UTK6.b',[v8,Num(0)]);
        Advance(v174,tmp180);
      end;
      v174.V.Put(Num(63));
      tmp181 := Num(0).V.N;
      tmp182 := ArcUnary('-',Num(1)).V.N;
      while InLoop(v174,tmp181,tmp182) do begin
        ExCheckpoint;
        H.Call('UTK6.b',[v7,CastTo(Scalar('INTEGER'),ArcBinary('=',v174,Num(11)))]);
        H.Call('UTK6.b',[v8,Num(1)]);
        H.Call('UTK6.b',[v8,Num(0)]);
        Advance(v174,tmp182);
      end;
      p149([]);
    end;
    function p183(const A: array of ICell): ICell; { testconst }
    var
      v186: ICell;
      v187: ICell;
      v188: ICell;
      v189: ICell;
      v190: ICell;
      tmp191: Integer;
      tmp192: Integer;
      tmp193: Integer;
      tmp194: Integer;
      tmp195: ICell;
      tmp196: Integer;
      tmp197: Integer;
      function p184(const A: array of ICell): ICell; { const? }
      var
        v185: ICell;
      begin
        Result:=nil;
        CheckCount(A,0);
        v185:=Scalar('BITSET');
        v185.V.Put(Scalar('BITSET'));
        if p146([v93]).V.Truth then begin
          Builtin('INCL',[v185,Num(0)]);
        end;
        if p146([v94]).V.Truth then begin
          Builtin('INCL',[v185,Num(1)]);
        end;
        if p146([v95]).V.Truth then begin
          Builtin('INCL',[v185,Num(2)]);
        end;
        if p146([v96]).V.Truth then begin
          Builtin('INCL',[v185,Num(3)]);
        end;
        if p146([v97]).V.Truth then begin
          Builtin('INCL',[v185,Num(4)]);
        end;
        if p146([v98]).V.Truth then begin
          Builtin('INCL',[v185,Num(5)]);
        end;
        if p146([v99]).V.Truth then begin
          Builtin('INCL',[v185,Num(6)]);
        end;
        if p146([v100]).V.Truth then begin
          Builtin('INCL',[v185,Num(7)]);
        end;
        Exit(CastTo(Scalar('INTEGER'),v185).V.Clone);
      end;
    begin
      Result:=nil;
      CheckCount(A,0);
      v186:=Scalar('INTEGER');
      v187:=Scalar('INTEGER');
      v188:=Scalar('INTEGER');
      v189:=Scalar('INTEGER');
      v190:=Scalar('INTEGER');
      H.Call('UTK6.b',[v11,Num(1)]);
      H.Call('UTK6.b',[v13,Num(1)]);
      H.Call('UTK6.b',[v12,Num(0)]);
      H.Call('UTK6.b',[v8,Num(0)]);
      H.Call('UTK6.b',[v10,Num(0)]);
      H.Call('UTK6.b',[v5,Num(0)]);
      H.Call('UTK6.input',[v30,v31,v32,v33,v34,v35,v36,v37,v38,v39,v40,v41]);
      H.Call('UTK6.b',[v6,Num(1)]);
      v190.V.Put(Num(0));
      tmp191 := Num(7).V.N;
      tmp192 := Num(1).V.N;
      while InLoop(v190,tmp191,tmp192) do begin
        ExCheckpoint;
        v189.V.Put(CastTo(Scalar('INTEGER'),AddRange(Scalar('BITSET'),v190,nil)));
        v186.V.Put(Num(63));
        tmp193 := Num(0).V.N;
        tmp194 := ArcUnary('-',Num(1)).V.N;
        while InLoop(v186,tmp193,tmp194) do begin
          ExCheckpoint;
          tmp195 := v186.V.Clone;
          if Matches(tmp195,Num(47),nil) then begin
            if ArcBinary('IN',Num(0),CastTo(Scalar('BITSET'),v189)).V.Truth then begin
              H.Call('UTK6.b',[v7,Num(1)]);
            end
            else begin
              H.Call('UTK6.b',[v7,Num(0)]);
            end;
          end else
          if Matches(tmp195,Num(50),nil) then begin
            if ArcBinary('IN',Num(1),CastTo(Scalar('BITSET'),v189)).V.Truth then begin
              H.Call('UTK6.b',[v7,Num(1)]);
            end
            else begin
              H.Call('UTK6.b',[v7,Num(0)]);
            end;
          end else
          if Matches(tmp195,Num(43),nil) then begin
            if ArcBinary('IN',Num(2),CastTo(Scalar('BITSET'),v189)).V.Truth then begin
              H.Call('UTK6.b',[v7,Num(1)]);
            end
            else begin
              H.Call('UTK6.b',[v7,Num(0)]);
            end;
          end else
          if Matches(tmp195,Num(31),nil) then begin
            if ArcBinary('IN',Num(3),CastTo(Scalar('BITSET'),v189)).V.Truth then begin
              H.Call('UTK6.b',[v7,Num(1)]);
            end
            else begin
              H.Call('UTK6.b',[v7,Num(0)]);
            end;
          end else
          if Matches(tmp195,Num(30),nil) then begin
            if ArcBinary('IN',Num(4),CastTo(Scalar('BITSET'),v189)).V.Truth then begin
              H.Call('UTK6.b',[v7,Num(1)]);
            end
            else begin
              H.Call('UTK6.b',[v7,Num(0)]);
            end;
          end else
          if Matches(tmp195,Num(26),nil) then begin
            if ArcBinary('IN',Num(5),CastTo(Scalar('BITSET'),v189)).V.Truth then begin
              H.Call('UTK6.b',[v7,Num(1)]);
            end
            else begin
              H.Call('UTK6.b',[v7,Num(0)]);
            end;
          end else
          if Matches(tmp195,Num(29),nil) then begin
            if ArcBinary('IN',Num(6),CastTo(Scalar('BITSET'),v189)).V.Truth then begin
              H.Call('UTK6.b',[v7,Num(1)]);
            end
            else begin
              H.Call('UTK6.b',[v7,Num(0)]);
            end;
          end else
          if Matches(tmp195,Num(20),nil) then begin
            if ArcBinary('IN',Num(7),CastTo(Scalar('BITSET'),v189)).V.Truth then begin
              H.Call('UTK6.b',[v7,Num(1)]);
            end
            else begin
              H.Call('UTK6.b',[v7,Num(0)]);
            end;
          end else
          if Matches(tmp195,Num(11),nil) then begin
            v188.V.Put(Num(0));
            v187.V.Put(Num(0));
            tmp196 := Num(7).V.N;
            tmp197 := Num(1).V.N;
            while InLoop(v187,tmp196,tmp197) do begin
              ExCheckpoint;
              if ArcBinary('IN',v187,CastTo(Scalar('BITSET'),v189)).V.Truth then begin
                Builtin('INC',[v188]);
              end;
              Advance(v187,tmp197);
            end;
            if Builtin('ODD',[v188]).V.Truth then begin
              H.Call('UTK6.b',[v7,Num(0)]);
            end
            else begin
              H.Call('UTK6.b',[v7,Num(1)]);
            end;
          end else
          begin
            H.Call('UTK6.b',[v7,Num(0)]);
          end;
          H.Call('UTK6.b',[v8,Num(1)]);
          H.Call('UTK6.b',[v8,Num(0)]);
          Advance(v186,tmp194);
        end;
        p149([]);
        p148([]);
        if p144([v92]).V.Truth then begin
          H.Call('Terminal.print',[TextValue(#235#193#203#207#199#207#32#222#197#210#212#193#32#215#207#218#206#201#203#32#67#82#65#83#72#63#46#92#110)]);
          p158([]);
        end;
        v186.V.Put(p184([]));
        if ArcBinary('#',v186,v189).V.Truth then begin
          H.Call('Terminal.print',[TextValue(#239#219#201#194#203#193#32#199#197#206#197#210#193#212#207#210#193#32#203#207#206#211#212#193#206#212#58)]);
          H.Call('Terminal.print',[TextValue(#32#32#196#207#204#214#206#207#32#194#217#212#216#32#37#51#36#104#44#32#208#210#207#222#201#212#193#206#207#32#37#51#36#104#92#110),v189,v186]);
          p158([]);
        end;
        Advance(v190,tmp192);
      end;
    end;
    function p198(const A: array of ICell): ICell; { testcsh }
    var
      v203: ICell;
      v204: ICell;
      v205: ICell;
      tmp206: Integer;
      tmp207: Integer;
      tmp208: Integer;
      tmp209: Integer;
      tmp210: Integer;
      tmp211: Integer;
      tmp212: Integer;
      tmp213: Integer;
      tmp214: ICell;
      tmp215: Integer;
      tmp216: Integer;
      function p199(const A: array of ICell): ICell; { csh }
      var
        v200: ICell;
      begin
        Result:=nil;
        CheckCount(A,1);
        v200:=A[0].V.Clone;
        H.Call('UTK6.b',[v14,CastTo(Scalar('INTEGER'),ArcBinary('IN',Num(0),CastTo(Scalar('BITSET'),v200)))]);
        H.Call('UTK6.b',[v15,CastTo(Scalar('INTEGER'),ArcBinary('IN',Num(1),CastTo(Scalar('BITSET'),v200)))]);
        H.Call('UTK6.b',[v16,CastTo(Scalar('INTEGER'),ArcBinary('IN',Num(2),CastTo(Scalar('BITSET'),v200)))]);
        H.Call('UTK6.b',[v17,CastTo(Scalar('INTEGER'),ArcBinary('IN',Num(3),CastTo(Scalar('BITSET'),v200)))]);
        H.Call('UTK6.b',[v18,CastTo(Scalar('INTEGER'),ArcBinary('IN',Num(4),CastTo(Scalar('BITSET'),v200)))]);
        H.Call('UTK6.b',[v19,CastTo(Scalar('INTEGER'),ArcBinary('IN',Num(5),CastTo(Scalar('BITSET'),v200)))]);
        H.Call('UTK6.b',[v20,CastTo(Scalar('INTEGER'),ArcBinary('IN',Num(6),CastTo(Scalar('BITSET'),v200)))]);
        H.Call('UTK6.b',[v21,CastTo(Scalar('INTEGER'),ArcBinary('IN',Num(7),CastTo(Scalar('BITSET'),v200)))]);
      end;
      function p201(const A: array of ICell): ICell; { const? }
      var
        v202: ICell;
      begin
        Result:=nil;
        CheckCount(A,0);
        v202:=Scalar('BITSET');
        v202.V.Put(Scalar('BITSET'));
        if p146([v93]).V.Truth then begin
          Builtin('INCL',[v202,Num(0)]);
        end;
        if p146([v94]).V.Truth then begin
          Builtin('INCL',[v202,Num(1)]);
        end;
        if p146([v95]).V.Truth then begin
          Builtin('INCL',[v202,Num(2)]);
        end;
        if p146([v96]).V.Truth then begin
          Builtin('INCL',[v202,Num(3)]);
        end;
        if p146([v97]).V.Truth then begin
          Builtin('INCL',[v202,Num(4)]);
        end;
        if p146([v98]).V.Truth then begin
          Builtin('INCL',[v202,Num(5)]);
        end;
        if p146([v99]).V.Truth then begin
          Builtin('INCL',[v202,Num(6)]);
        end;
        if p146([v100]).V.Truth then begin
          Builtin('INCL',[v202,Num(7)]);
        end;
        Exit(CastTo(Scalar('INTEGER'),v202).V.Clone);
      end;
    begin
      Result:=nil;
      CheckCount(A,0);
      v203:=Scalar('INTEGER');
      v204:=Scalar('INTEGER');
      v205:=Scalar('CHAR');
      H.Call('UTK6.b',[v11,Num(1)]);
      H.Call('UTK6.b',[v13,Num(1)]);
      H.Call('UTK6.b',[v12,Num(0)]);
      H.Call('UTK6.b',[v8,Num(0)]);
      H.Call('UTK6.b',[v10,Num(0)]);
      H.Call('UTK6.b',[v5,Num(0)]);
      H.Call('UTK6.input',[v30,v31,v32,v33,v34,v35,v36,v37,v38,v39,v40,v41]);
      H.Call('UTK6.b',[v6,Num(1)]);
      v203.V.Put(Num(63));
      tmp206 := Num(0).V.N;
      tmp207 := ArcUnary('-',Num(1)).V.N;
      while InLoop(v203,tmp206,tmp207) do begin
        ExCheckpoint;
        if Bool(Bool(ArcBinary('=',v203,Num(34)).V.Truth or ArcBinary('=',v203,Num(33)).V.Truth).V.Truth or ArcBinary('=',v203,Num(56)).V.Truth).V.Truth then begin
          H.Call('UTK6.b',[v7,Num(1)]);
        end
        else begin
          H.Call('UTK6.b',[v7,Num(0)]);
        end;
        H.Call('UTK6.b',[v8,Num(1)]);
        H.Call('UTK6.b',[v8,Num(0)]);
        Advance(v203,tmp207);
      end;
      p149([]);
      p148([]);
      if p144([v92]).V.Truth then begin
        H.Call('Terminal.print',[TextValue(#235#193#203#207#199#207#32#222#197#210#212#193#32#215#207#218#206#201#203#32#67#82#65#83#72#63#32#237#201#203#210#207#203#207#205#193#206#196#193#32#123#51#51#44#51#52#44#53#54#125#46#92#110)]);
        p158([]);
      end;
      v204.V.Put(p201([]));
      if ArcBinary('#',v204,Num(0)).V.Truth then begin
        H.Call('Terminal.print',[TextValue(#239#219#201#194#203#193#32#199#197#206#197#210#193#212#207#210#193#32#203#207#206#211#212#193#206#212#58)]);
        H.Call('Terminal.print',[TextValue(#32#32#196#207#204#214#206#207#32#194#217#212#216#32#48#48#48#44#32#208#210#207#222#201#212#193#206#207#32#37#51#36#104#92#110),v204]);
        p158([]);
      end;
      H.Call('UTK6.b',[v22,Num(0)]);
      v203.V.Put(Num(0));
      tmp208 := Num(7).V.N;
      tmp209 := Num(1).V.N;
      while InLoop(v203,tmp208,tmp209) do begin
        ExCheckpoint;
        p199([ArcBinary('<<',Num(1),v203)]);
        p148([]);
        v204.V.Put(p156([]));
        if ArcBinary('#',v204,ArcBinary('+',ArcBinary('*',ArcBinary('-',Num(255),CastTo(Scalar('INTEGER'),ArcBinary('<<',Num(1),v203))),Num(2)),Num(512))).V.Truth then begin
          H.Call('Terminal.print',[TextValue(#239#219#201#194#203#193#32#205#201#203#210#207#193#196#210#197#211#193#32#40#99#97#115#104#56#61#48#41#58)]);
          H.Call('Terminal.print',[TextValue(#32#32#196#207#204#214#206#207#32#194#217#212#216#32#37#51#36#104#44#32#208#210#207#222#201#212#193#206#207#32#37#51#36#104#92#110),ArcBinary('+',ArcBinary('*',ArcBinary('-',Num(255),CastTo(Scalar('INTEGER'),ArcBinary('<<',Num(1),v203))),Num(2)),Num(512)),v204]);
          p158([]);
        end;
        Advance(v203,tmp209);
      end;
      H.Call('UTK6.b',[v22,Num(1)]);
      v203.V.Put(Num(0));
      tmp210 := Num(7).V.N;
      tmp211 := Num(1).V.N;
      while InLoop(v203,tmp210,tmp211) do begin
        ExCheckpoint;
        p199([ArcBinary('<<',Num(1),v203)]);
        p148([]);
        v204.V.Put(p156([]));
        if ArcBinary('#',v204,ArcBinary('+',ArcBinary('*',ArcBinary('-',Num(255),CastTo(Scalar('INTEGER'),ArcBinary('<<',Num(1),v203))),Num(2)),Num(1024))).V.Truth then begin
          H.Call('Terminal.print',[TextValue(#239#219#201#194#203#193#32#205#201#203#210#207#193#196#210#197#211#193#32#40#99#97#115#104#56#61#49#41#58)]);
          H.Call('Terminal.print',[TextValue(#32#32#196#207#204#214#206#207#32#194#217#212#216#32#37#51#36#104#44#32#208#210#207#222#201#212#193#206#207#32#37#51#36#104#92#110),ArcBinary('+',ArcBinary('*',ArcBinary('-',Num(255),CastTo(Scalar('INTEGER'),ArcBinary('<<',Num(1),v203))),Num(2)),Num(1024)),v204]);
          p158([]);
        end;
        Advance(v203,tmp211);
      end;
      H.Call('UTK6.b',[v23,Num(0)]);
      v203.V.Put(Num(63));
      tmp212 := Num(0).V.N;
      tmp213 := ArcUnary('-',Num(1)).V.N;
      while InLoop(v203,tmp212,tmp213) do begin
        ExCheckpoint;
        tmp214 := v203.V.Clone;
        if Matches(tmp214,Num(23),nil) or Matches(tmp214,Num(11),nil) or Matches(tmp214,Num(34),nil) or Matches(tmp214,Num(33),nil) or Matches(tmp214,Num(56),nil) then begin
          H.Call('UTK6.b',[v7,Num(1)]);
        end else
        begin
          H.Call('UTK6.b',[v7,Num(0)]);
        end;
        H.Call('UTK6.b',[v8,Num(1)]);
        H.Call('UTK6.b',[v8,Num(0)]);
        Advance(v203,tmp213);
      end;
      H.Call('UTK6.b',[v23,Num(1)]);
      p148([]);
      v204.V.Put(p156([]));
      if ArcBinary('#',v204,Num(4095)).V.Truth then begin
        H.Call('Terminal.print',[TextValue(#239#219#201#194#203#193#32#205#201#203#210#207#193#196#210#197#211#193#58)]);
        H.Call('Terminal.print',[TextValue(#32#32#196#207#204#214#206#207#32#194#217#212#216#32#48#70#70#70#44#32#208#210#207#222#201#212#193#206#207#32#37#51#36#104#92#110),v204]);
        p158([]);
      end;
      v203.V.Put(Num(0));
      tmp215 := Num(7).V.N;
      tmp216 := Num(1).V.N;
      while InLoop(v203,tmp215,tmp216) do begin
        ExCheckpoint;
        p199([ArcBinary('<<',Num(1),v203)]);
        v204.V.Put(p201([]));
        if ArcBinary('#',v204,CastTo(Scalar('INTEGER'),ArcBinary('<<',Num(1),v203))).V.Truth then begin
          H.Call('Terminal.print',[TextValue(#239#219#201#194#203#193#32#199#197#206#197#210#193#212#207#210#193#32#203#207#206#211#212#193#206#212#58)]);
          H.Call('Terminal.print',[TextValue(#32#32#196#207#204#214#206#207#32#194#217#212#216#32#37#51#36#104#44#32#208#210#207#222#201#212#193#206#207#32#37#51#36#104#92#110),CastTo(Scalar('INTEGER'),ArcBinary('<<',Num(1),v203)),v204]);
          p158([]);
        end;
        Advance(v203,tmp216);
      end;
    end;
    function p217(const A: array of ICell): ICell; { testinhib }
    var
      v218: ICell;
      tmp219: Integer;
      tmp220: Integer;
    begin
      Result:=nil;
      CheckCount(A,0);
      v218:=Scalar('INTEGER');
      H.Call('UTK6.b',[v11,Num(1)]);
      H.Call('UTK6.b',[v13,Num(1)]);
      H.Call('UTK6.b',[v12,Num(0)]);
      H.Call('UTK6.b',[v8,Num(0)]);
      H.Call('UTK6.b',[v10,Num(0)]);
      H.Call('UTK6.b',[v5,Num(0)]);
      H.Call('UTK6.b',[v6,Num(0)]);
      v218.V.Put(Num(0));
      tmp219 := Num(63).V.N;
      tmp220 := Num(1).V.N;
      while InLoop(v218,tmp219,tmp220) do begin
        ExCheckpoint;
        if p144([v102]).V.Truth then begin
          H.Call('Terminal.print',[TextValue(#235#193#203#207#199#207#32#222#197#210#212#193#32#215#207#218#206#201#203#32#66#73#78#72#73#66#73#84#63#92#110)]);
          p158([]);
          Exit;
        end;
        Advance(v218,tmp220);
      end;
    end;
    function p221(const A: array of ICell): ICell; { testROM }
    var
      v224: ICell;
      v225: ICell;
      v226: ICell;
      v227: ICell;
      v228: ICell;
      v229: ICell;
      v230: ICell;
      v231: ICell;
      v232: ICell;
      v233: ICell;
      v234: ICell;
      v235: ICell;
      tmp236: Integer;
      tmp237: Integer;
      tmp238: Integer;
      tmp239: Integer;
      tmp240: Integer;
      tmp241: Integer;
      function p222(const A: array of ICell): ICell; { ma }
      var
        v223: ICell;
      begin
        Result:=nil;
        CheckCount(A,1);
        v223:=A[0].V.Clone;
        H.Call('UTK6.a',[v30,CastTo(Scalar('INTEGER'),ArcBinary('IN',Num(0),CastTo(Scalar('BITSET'),v223)))]);
        H.Call('UTK6.a',[v31,CastTo(Scalar('INTEGER'),ArcBinary('IN',Num(1),CastTo(Scalar('BITSET'),v223)))]);
        H.Call('UTK6.a',[v32,CastTo(Scalar('INTEGER'),ArcBinary('IN',Num(2),CastTo(Scalar('BITSET'),v223)))]);
        H.Call('UTK6.a',[v33,CastTo(Scalar('INTEGER'),ArcBinary('IN',Num(3),CastTo(Scalar('BITSET'),v223)))]);
        H.Call('UTK6.a',[v34,CastTo(Scalar('INTEGER'),ArcBinary('IN',Num(4),CastTo(Scalar('BITSET'),v223)))]);
        H.Call('UTK6.a',[v35,CastTo(Scalar('INTEGER'),ArcBinary('IN',Num(5),CastTo(Scalar('BITSET'),v223)))]);
        H.Call('UTK6.a',[v36,CastTo(Scalar('INTEGER'),ArcBinary('IN',Num(6),CastTo(Scalar('BITSET'),v223)))]);
        H.Call('UTK6.a',[v37,CastTo(Scalar('INTEGER'),ArcBinary('IN',Num(7),CastTo(Scalar('BITSET'),v223)))]);
        H.Call('UTK6.a',[v38,CastTo(Scalar('INTEGER'),ArcBinary('IN',Num(8),CastTo(Scalar('BITSET'),v223)))]);
        H.Call('UTK6.a',[v39,CastTo(Scalar('INTEGER'),ArcBinary('IN',Num(9),CastTo(Scalar('BITSET'),v223)))]);
        H.Call('UTK6.a',[v40,CastTo(Scalar('INTEGER'),ArcBinary('IN',Num(10),CastTo(Scalar('BITSET'),v223)))]);
        H.Call('UTK6.a',[v41,CastTo(Scalar('INTEGER'),ArcBinary('IN',Num(11),CastTo(Scalar('BITSET'),v223)))]);
      end;
    begin
      Result:=nil;
      CheckCount(A,0);
      v224:=ArcVector(Num(0),Num(4095),ArcVector(Num(0),Num(7),Scalar('CHAR')));
      v225:=H.NewValue('FsPublic.FileName');
      v226:=H.NewValue('FsPublic.File');
      v227:=Scalar('INTEGER');
      v228:=Scalar('INTEGER');
      v229:=Scalar('INTEGER');
      v230:=Scalar('INTEGER');
      v231:=Scalar('INTEGER');
      v232:=Scalar('BOOLEAN');
      v233:=ArcVector(Num(0),Num(1),Scalar('BITSET'));
      v234:=ArcVector(Num(0),Num(1),Scalar('BITSET'));
      v235:=ArcVector(Num(0),Num(1),Scalar('BITSET'));
      if H.Call('Args.Flag?',[TextValue(#49)]).V.Truth then begin
        v225.V.Put(TextValue(#107#114#54#49#46#114#111#109));
      end
      else
      if H.Call('Args.Flag?',[TextValue(#50)]).V.Truth then begin
        v225.V.Put(TextValue(#107#114#54#50#46#114#111#109));
      end
      else
      if H.Call('Args.Flag?',[TextValue(#51)]).V.Truth then begin
        v225.V.Put(TextValue(#107#114#54#51#46#114#111#109));
      end
      else
      if H.Call('Args.Flag?',[TextValue(#52)]).V.Truth then begin
        v225.V.Put(TextValue(#107#114#54#52#46#114#111#109));
      end
      else
      if H.Call('Args.Flag?',[TextValue(#53)]).V.Truth then begin
        v225.V.Put(TextValue(#107#114#54#53#46#114#111#109));
      end
      else
      if H.Call('Args.Flag?',[TextValue(#54)]).V.Truth then begin
        v225.V.Put(TextValue(#107#114#54#54#46#114#111#109));
      end
      else begin
        v225.V.Put(TextValue(#107#114#54#46#114#111#109));
      end;
      v224.V.Item(Num(0).V.N).V.Item(Num(0).V.N).V.Put(Character(0));
      v224.V.Item(Num(0).V.N).V.Item(Num(1).V.N).V.Put(Character(0));
      v224.V.Item(Num(0).V.N).V.Item(Num(2).V.N).V.Put(Character(0));
      v224.V.Item(Num(0).V.N).V.Item(Num(3).V.N).V.Put(Character(0));
      p1([ArcBinary('+',Builtin('ADR',[v224]),Num(1)),Builtin('ADR',[v224]),ArcBinary('-',Builtin('SIZE',[v224]),Num(1))]);
      v232.V.Put(H.Call('BIO.OpenOnDir',[H.Call('BIO.CD',[]),v226,v225]));
      if v232.V.Truth then begin
        H.Call('Terminal.print',[TextValue(#67#97#110#32#110#111#116#32#114#101#97#100#32#102#105#108#101#32#37#115#92#110),v225]);
        v227.V.Put(Num(0));
      end
      else begin
        v227.V.Put(ArcBinary('*',Builtin('SIZE',[v224]),Num(4)));
        if ArcBinary('>',v227,H.Call('BIO.GetEof',[v226])).V.Truth then begin
          v227.V.Put(H.Call('BIO.GetEof',[v226]));
        end;
        H.Call('BIO.checkHALT',[H.Call('BIO.bRead',[v226,Num(0),Builtin('ADR',[v224]),v227]),v225]);
        H.Call('BIO.checkHALT',[H.Call('BIO.Close',[v226]),v225]);
      end;
      H.Call('UTK6.b',[v11,Num(1)]);
      H.Call('UTK6.b',[v13,Num(1)]);
      H.Call('UTK6.b',[v12,Num(0)]);
      H.Call('UTK6.b',[v8,Num(0)]);
      H.Call('UTK6.b',[v10,Num(0)]);
      H.Call('UTK6.b',[v5,Num(0)]);
      H.Call('UTK6.b',[v6,Num(0)]);
      H.Call('UTK6.output',[v30,v31,v32,v33,v34,v35,v36,v37,v38,v39,v40,v41]);
      v228.V.Put(Num(0));
      tmp236 := Num(11).V.N;
      tmp237 := Num(1).V.N;
      while InLoop(v228,tmp236,tmp237) do begin
        ExCheckpoint;
        p222([ArcBinary('<<',Num(1),v228)]);
        v229.V.Put(p156([]));
        if ArcBinary('#',v229,CastTo(Scalar('INTEGER'),ArcBinary('<<',Num(1),v228))).V.Truth then begin
          H.Call('Terminal.print',[TextValue(#239#219#201#194#203#193#32#205#201#203#210#207#193#196#210#197#211#193#58)]);
          H.Call('Terminal.print',[TextValue(#32#32#196#207#204#214#206#207#32#194#217#212#216#32#37#51#36#104#44#32#208#210#207#222#201#212#193#206#207#32#37#51#36#104#92#110),ArcBinary('<<',Num(1),v228),v229]);
          p158([]);
        end;
        Advance(v228,tmp237);
      end;
      v234.V.Item(Num(0).V.N).V.Put(AddRange(Scalar('BITSET'),Num(0),Num(31)));
      v234.V.Item(Num(1).V.N).V.Put(AddRange(Scalar('BITSET'),Num(0),Num(31)));
      v228.V.Put(Num(0));
      tmp238 := Num(4095).V.N;
      tmp239 := Num(1).V.N;
      while InLoop(v228,tmp238,tmp239) do begin
        ExCheckpoint;
        if ArcBinary('=',ArcBinary('MOD',v228,Num(40)),Num(0)).V.Truth then begin
          H.Call('Terminal.print',[TextValue(#37#52#100#92#114),v228]);
        end;
        p222([v228]);
        H.Call('UTK6.b',[v5,Num(1)]);
        H.Call('UTK6.b',[v8,Num(1)]);
        H.Call('UTK6.b',[v8,Num(0)]);
        H.Call('UTK6.b',[v5,Num(0)]);
        H.Call('UTK6.b',[v23,Num(0)]);
        v231.V.Put(Num(0));
        v229.V.Put(Num(63));
        tmp240 := Num(42).V.N;
        tmp241 := ArcUnary('-',Num(1)).V.N;
        while InLoop(v229,tmp240,tmp241) do begin
          ExCheckpoint;
          if ArcBinary('>',v227,Num(0)).V.Truth then begin
            if ArcBinary('#',H.Call('UTK6.b?',[v53,Num(1)]),ArcBinary('IN',ArcBinary('MOD',v229,Num(8)),CastTo(Scalar('BITSET'),v224.V.Item(v228.V.N).V.Item(ArcBinary('DIV',v229,Num(8)).V.N)))).V.Truth then begin
              H.Call('Terminal.print',[TextValue(#225#196#210#197#211#32#37#52#36#104#44#32),v228]);
              H.Call('Terminal.print',[TextValue(#207#219#201#194#203#193#32#215#32#240#250#245#32#35#37#100#46#37#100#44#32#194#201#212#32#35#37#100#46#92#110),ArcBinary('DIV',v228,Num(2048)),ArcBinary('DIV',v229,Num(8)),ArcBinary('MOD',v229,Num(8))]);
              p158([]);
            end;
            v230.V.Put(ArcBinary('-',v229,Num(22)));
            if ArcBinary('#',H.Call('UTK6.b?',[v48,Num(1)]),ArcBinary('IN',ArcBinary('MOD',v230,Num(8)),CastTo(Scalar('BITSET'),v224.V.Item(v228.V.N).V.Item(ArcBinary('DIV',v230,Num(8)).V.N)))).V.Truth then begin
              H.Call('Terminal.print',[TextValue(#225#196#210#197#211#32#37#52#36#104#44#32),v228]);
              H.Call('Terminal.print',[TextValue(#207#219#201#194#203#193#32#215#32#240#250#245#32#35#37#100#46#37#100#44#32#194#201#212#32#35#37#100#46#92#110),ArcBinary('DIV',v228,Num(2048)),ArcBinary('DIV',v230,Num(8)),ArcBinary('MOD',v230,Num(8))]);
              p158([]);
            end;
            v230.V.Put(ArcBinary('-',v229,Num(44)));
            if Bool(ArcBinary('>=',v230,Num(0)).V.Truth and ArcBinary('#',H.Call('UTK6.b?',[v55,Num(1)]),ArcBinary('IN',ArcBinary('MOD',v230,Num(8)),CastTo(Scalar('BITSET'),v224.V.Item(v228.V.N).V.Item(ArcBinary('DIV',v230,Num(8)).V.N)))).V.Truth).V.Truth then begin
              H.Call('Terminal.print',[TextValue(#225#196#210#197#211#32#37#52#36#104#44#32),v228]);
              H.Call('Terminal.print',[TextValue(#207#219#201#194#203#193#32#215#32#240#250#245#32#35#37#100#46#37#100#44#32#194#201#212#32#35#37#100#46#92#110),ArcBinary('DIV',v228,Num(2048)),ArcBinary('DIV',v230,Num(8)),ArcBinary('MOD',v230,Num(8))]);
              p158([]);
            end;
          end
          else begin
            if H.Call('UTK6.b?',[v53,Num(1)]).V.Truth then begin
              Builtin('INCL',[v233.V.Item(ArcBinary('DIV',v229,Num(32)).V.N),ArcBinary('MOD',v229,Num(32))]);
              Builtin('INC',[v231]);
            end
            else begin
              Builtin('EXCL',[v233.V.Item(ArcBinary('DIV',v229,Num(32)).V.N),ArcBinary('MOD',v229,Num(32))]);
            end;
            v230.V.Put(ArcBinary('-',v229,Num(22)));
            if H.Call('UTK6.b?',[v48,Num(1)]).V.Truth then begin
              Builtin('INCL',[v233.V.Item(ArcBinary('DIV',v230,Num(32)).V.N),ArcBinary('MOD',v230,Num(32))]);
              Builtin('INC',[v231]);
            end
            else begin
              Builtin('EXCL',[v233.V.Item(ArcBinary('DIV',v230,Num(32)).V.N),ArcBinary('MOD',v230,Num(32))]);
            end;
            v230.V.Put(ArcBinary('-',v229,Num(22)));
            if ArcBinary('>=',v230,Num(0)).V.Truth then begin
              if H.Call('UTK6.b?',[v48,Num(1)]).V.Truth then begin
                Builtin('INCL',[v233.V.Item(ArcBinary('DIV',v230,Num(32)).V.N),ArcBinary('MOD',v230,Num(32))]);
                Builtin('INC',[v231]);
              end
              else begin
                Builtin('EXCL',[v233.V.Item(ArcBinary('DIV',v230,Num(32)).V.N),ArcBinary('MOD',v230,Num(32))]);
              end;
            end;
          end;
          H.Call('UTK6.b',[v8,Num(1)]);
          H.Call('UTK6.b',[v8,Num(0)]);
          Advance(v229,tmp241);
        end;
        if ArcBinary('=',v227,Num(0)).V.Truth then begin
          if ArcBinary('>',v228,Num(0)).V.Truth then begin
            v234.V.Item(Num(0).V.N).V.Put(ArcBinary('-',v234.V.Item(Num(0).V.N),ArcBinary('/',v235.V.Item(Num(0).V.N),v233.V.Item(Num(0).V.N))));
            v234.V.Item(Num(1).V.N).V.Put(ArcBinary('-',v234.V.Item(Num(1).V.N),ArcBinary('/',v235.V.Item(Num(1).V.N),v233.V.Item(Num(1).V.N))));
          end;
          H.Call('Terminal.print',[TextValue(#37#52#36#104#32#32#37#56#36#104#37#56#36#104#32#37#56#36#104#37#56#36#104),v228,v233.V.Item(Num(1).V.N),v233.V.Item(Num(0).V.N),v234.V.Item(Num(1).V.N),v234.V.Item(Num(0).V.N)]);
          if Builtin('ODD',[v231]).V.Truth then begin
            H.Call('Terminal.print',[TextValue(#92#110)]);
          end
          else begin
            H.Call('Terminal.print',[TextValue(#32#32#112#97#114#105#116#121#32#101#114#114#111#114#92#110)]);
          end;
          v235.V.Put(v233);
        end;
        Advance(v228,tmp239);
      end;
      H.Call('UTK6.input',[v30,v31,v32,v33,v34,v35,v36,v37,v38,v39,v40,v41]);
      H.Call('UTK6.b',[v6,Num(1)]);
    end;
    function p242(const A: array of ICell): ICell; { resipt }
    var
      v243: ICell;
      v244: ICell;
      v245: ICell;
      v246: ICell;
      tmp247: Integer;
      tmp248: Integer;
      tmp249: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v243:=A[0].V.Clone;
      v244:=A[1].V.Clone;
      v245:=Scalar('INTEGER');
      v246:=Scalar('BOOLEAN');
      v246.V.Put(Bool(False));
      v245.V.Put(Num(63));
      tmp247 := Num(0).V.N;
      tmp248 := ArcUnary('-',Num(1)).V.N;
      while InLoop(v245,tmp247,tmp248) do begin
        ExCheckpoint;
        tmp249 := v245.V.Clone;
        if Matches(tmp249,Num(55),nil) or Matches(tmp249,Num(56),nil) or Matches(tmp249,Num(58),nil) then begin
          H.Call('UTK6.a',[v7,Num(1)]);
          v246.V.Put(ArcUnary('NOT',v246));
        end else
        if Matches(tmp249,Num(47),nil) then begin
          if ArcBinary('IN',v243,AddRange(AddRange(Scalar('BITSET'),Num(1),nil),Num(3),nil)).V.Truth then begin
            H.Call('UTK6.a',[v7,Num(1)]);
            v246.V.Put(ArcUnary('NOT',v246));
          end
          else begin
            H.Call('UTK6.a',[v7,Num(0)]);
          end;
        end else
        if Matches(tmp249,Num(50),nil) then begin
          if ArcBinary('IN',v243,AddRange(AddRange(Scalar('BITSET'),Num(2),nil),Num(3),nil)).V.Truth then begin
            H.Call('UTK6.a',[v7,Num(1)]);
            v246.V.Put(ArcUnary('NOT',v246));
          end
          else begin
            H.Call('UTK6.a',[v7,Num(0)]);
          end;
        end else
        if Matches(tmp249,Num(63),nil) then begin
          if ArcUnary('NOT',v246).V.Truth then begin
            H.Call('UTK6.a',[v7,Num(1)]);
          end
          else begin
            H.Call('UTK6.a',[v7,Num(0)]);
          end;
        end else
        if Matches(tmp249,Num(31),nil) then begin
          if ArcBinary('IN',Num(4),v244).V.Truth then begin
            H.Call('UTK6.a',[v7,Num(1)]);
            v246.V.Put(ArcUnary('NOT',v246));
          end
          else begin
            H.Call('UTK6.a',[v7,Num(0)]);
          end;
        end else
        if Matches(tmp249,Num(43),nil) then begin
          if ArcUnary('NOT',ArcBinary('IN',Num(5),v244)).V.Truth then begin
            H.Call('UTK6.a',[v7,Num(1)]);
            v246.V.Put(ArcUnary('NOT',v246));
          end
          else begin
            H.Call('UTK6.a',[v7,Num(0)]);
          end;
        end else
        begin
          H.Call('UTK6.a',[v7,Num(0)]);
        end;
        H.Call('UTK6.a',[v8,Num(1)]);
        H.Call('UTK6.b',[v8,Num(0)]);
        Advance(v245,tmp248);
      end;
      H.Call('UTK6.a',[v104,CastTo(Scalar('INTEGER'),ArcUnary('NOT',ArcBinary('IN',Num(0),v244)))]);
      H.Call('UTK6.a',[v124,CastTo(Scalar('INTEGER'),ArcUnary('NOT',ArcBinary('IN',Num(1),v244)))]);
      H.Call('UTK6.a',[v126,CastTo(Scalar('INTEGER'),ArcUnary('NOT',ArcBinary('IN',Num(2),v244)))]);
      H.Call('UTK6.a',[v128,CastTo(Scalar('INTEGER'),ArcUnary('NOT',ArcBinary('IN',Num(3),v244)))]);
      p148([]);
      if p144([v92]).V.Truth then begin
        H.Call('Terminal.print',[TextValue(#235#193#203#207#199#207#32#222#197#210#212#193#32#215#207#218#206#201#203#32#67#82#65#83#72#63#92#110)]);
        p158([]);
      end;
    end;
    function p250(const A: array of ICell): ICell; { testipt }
    var
      v251: ICell;
      v252: ICell;
      v253: ICell;
      v254: ICell;
      v255: ICell;
      v256: ICell;
      tmp257: Integer;
      tmp258: Integer;
      tmp259: Integer;
      tmp260: Integer;
      tmp261: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v251:=Scalar('BITSET');
      v252:=Scalar('INTEGER');
      v253:=Scalar('INTEGER');
      v254:=Scalar('INTEGER');
      v255:=Scalar('INTEGER');
      v256:=Scalar('INTEGER');
      H.Call('UTK6.b',[v11,Num(1)]);
      H.Call('UTK6.b',[v13,Num(1)]);
      H.Call('UTK6.b',[v12,Num(0)]);
      H.Call('UTK6.b',[v8,Num(0)]);
      H.Call('UTK6.b',[v10,Num(0)]);
      H.Call('UTK6.b',[v5,Num(0)]);
      H.Call('UTK6.input',[v30,v31,v32,v33,v34,v35,v36,v37,v38,v39,v40,v41]);
      H.Call('UTK6.b',[v6,Num(1)]);
      p242([Num(0),v251]);
      p242([Num(1),v251]);
      p242([Num(2),v251]);
      p242([Num(3),v251]);
      v255.V.Put(Num(0));
      v256.V.Put(Num(0));
      v254.V.Put(Num(0));
      tmp257 := Num(19).V.N;
      tmp258 := Num(1).V.N;
      while InLoop(v254,tmp257,tmp258) do begin
        ExCheckpoint;
        v252.V.Put(Num(63));
        tmp259 := Num(0).V.N;
        tmp260 := ArcUnary('-',Num(1)).V.N;
        while InLoop(v252,tmp259,tmp260) do begin
          ExCheckpoint;
          tmp261 := v252.V.Clone;
          if Matches(tmp261,Num(25),nil) or Matches(tmp261,Num(23),nil) or Matches(tmp261,Num(33),nil) or Matches(tmp261,Num(34),nil) or Matches(tmp261,Num(56),nil) then begin
            H.Call('UTK6.b',[v7,Num(1)]);
          end else
          begin
            H.Call('UTK6.b',[v7,Num(0)]);
          end;
          H.Call('UTK6.b',[v8,Num(1)]);
          H.Call('UTK6.b',[v8,Num(0)]);
          Advance(v252,tmp260);
        end;
        H.Call('UTK6.b',[v12,Num(1)]);
        v253.V.Put(p156([]));
        if Bool(ArcBinary('#',v253,Num(4092)).V.Truth and ArcBinary('#',v253,Num(4095)).V.Truth).V.Truth then begin
          H.Call('Terminal.print',[TextValue(#244#197#211#212#32#208#210#207#200#207#214#196#197#206#201#209#32#208#210#197#210#217#215#193#206#201#202#32#207#212#32#212#193#202#205#197#210#193#46#92#110)]);
          H.Call('Terminal.print',[TextValue(#239#214#201#196#193#204#207#211#216#32#208#207#209#215#204#197#206#201#197#32#215#197#203#212#207#210#193#32#206#193#32#219#201#206#197#32#205#201#203#210#207#193#196#210#197#211#193#46#92#110)]);
          H.Call('Terminal.print',[TextValue(#239#214#201#196#193#204#207#211#216#32#48#70#70#67#32#201#204#201#32#48#70#70#70#44#32#208#210#207#222#201#212#193#206#207#32#37#52#36#104#46#92#110),v253]);
          p158([]);
        end;
        H.Call('UTK6.b',[v13,Num(0)]);
        H.Call('UTK6.b',[v12,Num(0)]);
        H.Call('UTK6.b',[v13,Num(1)]);
        if p144([v92]).V.Truth then begin
          H.Call('Terminal.print',[TextValue(#235#193#203#207#199#207#32#222#197#210#212#193#32#215#207#218#206#201#203#32#67#82#65#83#72#63#32#237#201#203#210#207#203#207#205#193#206#196#193#32#123#50#53#44#50#51#44#51#51#44#51#52#44#53#54#125#46#92#110)]);
          p158([]);
        end;
        if ArcBinary('=',v253,Num(4092)).V.Truth then begin
          p242([Num(1),v251]);
          Builtin('INC',[v256]);
        end
        else begin
          if ArcBinary('#',v253,Num(4095)).V.Truth then begin
            p242([Num(0),v251]);
            p242([Num(1),v251]);
            p242([Num(2),v251]);
            p242([Num(3),v251]);
          end
          else begin
            Builtin('INC',[v255]);
          end;
        end;
        Advance(v254,tmp258);
      end;
      if ArcBinary('=',v256,Num(0)).V.Truth then begin
        H.Call('Terminal.print',[TextValue(#238#197#212#32#208#210#197#210#217#215#193#206#201#202#32#207#212#32#212#193#202#205#197#210#193#46#92#110)]);
        p158([]);
      end;
      if ArcBinary('=',v255,Num(0)).V.Truth then begin
        p242([Num(1),v251]);
        H.Call('UTK6.b',[v12,Num(1)]);
        H.Call('UTK6.b',[v13,Num(0)]);
        H.Call('Terminal.print',[TextValue(#238#197#32#208#210#207#200#207#196#201#212#32#211#194#210#207#211#32#218#193#208#210#207#211#193#32#207#212#32#212#193#202#205#197#210#193#46#92#110)]);
        p158([]);
        H.Call('UTK6.b',[v12,Num(0)]);
        H.Call('UTK6.b',[v13,Num(1)]);
      end;
      p149([]);
    end;
    function p262(const A: array of ICell): ICell; { testWU2 }
    var
      v278: ICell;
      v279: ICell;
      v280: ICell;
      tmp281: Integer;
      tmp282: Integer;
      function p263(const A: array of ICell): ICell; { cmd }
      var
        v264: ICell;
        v265: ICell;
        v266: ICell;
        v267: ICell;
        v268: ICell;
        v269: ICell;
        v270: ICell;
        v271: ICell;
        tmp272: Integer;
        tmp273: Integer;
        tmp274: ICell;
      begin
        Result:=nil;
        CheckCount(A,5);
        v264:=A[0].V.Clone;
        v265:=A[1].V.Clone;
        v266:=A[2].V.Clone;
        v267:=A[3].V.Clone;
        v268:=A[4].V.Clone;
        v269:=Scalar('INTEGER');
        v270:=Scalar('INTEGER');
        v271:=Scalar('BOOLEAN');
        H.Call('UTK6.b',[v12,Num(0)]);
        v270.V.Put(Num(0));
        v269.V.Put(Num(63));
        tmp272 := Num(0).V.N;
        tmp273 := ArcUnary('-',Num(1)).V.N;
        while InLoop(v269,tmp272,tmp273) do begin
          ExCheckpoint;
          tmp274 := v269.V.Clone;
          if Matches(tmp274,Num(58),nil) then begin
            v271.V.Put(ArcBinary('IN',Num(0),CastTo(Scalar('BITSET'),v266)));
          end else
          if Matches(tmp274,Num(55),nil) then begin
            v271.V.Put(ArcBinary('IN',Num(1),CastTo(Scalar('BITSET'),v266)));
          end else
          if Matches(tmp274,Num(56),nil) then begin
            v271.V.Put(ArcBinary('IN',Num(2),CastTo(Scalar('BITSET'),v266)));
          end else
          if Matches(tmp274,Num(23),nil) then begin
            v271.V.Put(Bool(True));
          end else
          if Matches(tmp274,Num(47),nil) then begin
            v271.V.Put(ArcUnary('NOT',ArcBinary('IN',Num(0),CastTo(Scalar('BITSET'),v264))));
          end else
          if Matches(tmp274,Num(50),nil) then begin
            v271.V.Put(ArcUnary('NOT',ArcBinary('IN',Num(1),CastTo(Scalar('BITSET'),v264))));
          end else
          if Matches(tmp274,Num(43),nil) then begin
            v271.V.Put(ArcUnary('NOT',ArcBinary('IN',Num(2),CastTo(Scalar('BITSET'),v264))));
          end else
          if Matches(tmp274,Num(31),nil) then begin
            v271.V.Put(ArcUnary('NOT',ArcBinary('IN',Num(3),CastTo(Scalar('BITSET'),v264))));
          end else
          if Matches(tmp274,Num(30),nil) then begin
            v271.V.Put(ArcUnary('NOT',ArcBinary('IN',Num(4),CastTo(Scalar('BITSET'),v264))));
          end else
          if Matches(tmp274,Num(26),nil) then begin
            v271.V.Put(ArcUnary('NOT',ArcBinary('IN',Num(5),CastTo(Scalar('BITSET'),v264))));
          end else
          if Matches(tmp274,Num(29),nil) then begin
            v271.V.Put(ArcUnary('NOT',ArcBinary('IN',Num(6),CastTo(Scalar('BITSET'),v264))));
          end else
          if Matches(tmp274,Num(20),nil) then begin
            v271.V.Put(ArcUnary('NOT',ArcBinary('IN',Num(7),CastTo(Scalar('BITSET'),v264))));
          end else
          if Matches(tmp274,Num(37),nil) then begin
            v271.V.Put(ArcUnary('NOT',ArcBinary('IN',Num(8),CastTo(Scalar('BITSET'),v264))));
          end else
          if Matches(tmp274,Num(38),nil) then begin
            v271.V.Put(ArcUnary('NOT',ArcBinary('IN',Num(9),CastTo(Scalar('BITSET'),v264))));
          end else
          if Matches(tmp274,Num(32),nil) then begin
            v271.V.Put(ArcUnary('NOT',ArcBinary('IN',Num(10),CastTo(Scalar('BITSET'),v264))));
          end else
          if Matches(tmp274,Num(39),nil) then begin
            v271.V.Put(ArcUnary('NOT',ArcBinary('IN',Num(11),CastTo(Scalar('BITSET'),v264))));
          end else
          if Matches(tmp274,Num(34),nil) then begin
            v271.V.Put(ArcBinary('IN',Num(0),CastTo(Scalar('BITSET'),v265)));
          end else
          if Matches(tmp274,Num(33),nil) then begin
            v271.V.Put(ArcBinary('IN',Num(1),CastTo(Scalar('BITSET'),v265)));
          end else
          if Matches(tmp274,Num(35),nil) then begin
            v271.V.Put(v267);
          end else
          if Matches(tmp274,Num(36),nil) then begin
            v271.V.Put(v268);
          end else
          if Matches(tmp274,Num(0),nil) then begin
            v271.V.Put(ArcUnary('NOT',Builtin('ODD',[v270])));
          end else
          begin
            v271.V.Put(Bool(False));
          end;
          if v271.V.Truth then begin
            Builtin('INC',[v270]);
            H.Call('UTK6.a',[v7,Num(1)]);
          end
          else begin
            H.Call('UTK6.a',[v7,Num(0)]);
          end;
          H.Call('UTK6.a',[v8,Num(1)]);
          H.Call('UTK6.b',[v8,Num(0)]);
          Advance(v269,tmp273);
        end;
      end;
      function p275(const A: array of ICell): ICell; { check }
      var
        v276: ICell;
        v277: ICell;
      begin
        Result:=nil;
        CheckCount(A,1);
        v276:=A[0].V.Clone;
        v277:=Scalar('INTEGER');
        v277.V.Put(p156([]));
        if ArcBinary('#',v277,v276).V.Truth then begin
          H.Call('Terminal.print',[TextValue(#239#219#201#194#203#193#32#208#210#207#200#207#214#196#197#206#201#209#32#205#201#203#210#207#193#196#210#197#211#193#44#32#207#214#201#196#207#204#207#211#216#32#37#36#51#104#44#32#208#207#204#213#222#197#206#207#32#37#36#51#104#92#110),v276,v277]);
          p158([]);
        end;
      end;
    begin
      Result:=nil;
      CheckCount(A,0);
      v278:=Scalar('INTEGER');
      v279:=Scalar('INTEGER');
      v280:=Scalar('INTEGER');
      H.Call('UTK6.input',[v30,v31,v32,v33,v34,v35,v36,v37,v38,v39,v40,v41]);
      H.Call('UTK6.b',[v6,Num(1)]);
      H.Call('UTK6.b',[v13,Num(1)]);
      H.Call('UTK6.b',[v12,Num(0)]);
      v280.V.Put(Num(0));
      tmp281 := Num(11).V.N;
      tmp282 := Num(1).V.N;
      while InLoop(v280,tmp281,tmp282) do begin
        ExCheckpoint;
        v278.V.Put(CastTo(Scalar('INTEGER'),AddRange(Scalar('BITSET'),v280,nil)));
        p263([v278,Num(3),Num(4),Bool(False),Bool(False)]);
        H.Call('UTK6.b',[v12,Num(1)]);
        p275([v278]);
        H.Call('UTK6.b',[v13,Num(0)]);
        p275([v278]);
        H.Call('UTK6.b',[v12,Num(0)]);
        p275([v278]);
        H.Call('UTK6.b',[v13,Num(1)]);
        p275([v278]);
        p263([v278,Num(3),Num(1),Bool(False),Bool(False)]);
        H.Call('UTK6.b',[v12,Num(1)]);
        H.Call('UTK6.b',[v24,Num(1)]);
        p275([v278]);
        H.Call('UTK6.b',[v24,Num(0)]);
        p275([ArcBinary('MOD',ArcBinary('+',v278,Num(1)),Num(4096))]);
        H.Call('UTK6.b',[v13,Num(0)]);
        H.Call('UTK6.b',[v12,Num(0)]);
        H.Call('UTK6.b',[v13,Num(1)]);
        p263([v278,Num(3),Num(0),Bool(False),Bool(False)]);
        H.Call('UTK6.b',[v12,Num(1)]);
        H.Call('UTK6.b',[v24,Num(0)]);
        p275([v278]);
        H.Call('UTK6.b',[v24,Num(1)]);
        p275([ArcBinary('MOD',ArcBinary('+',v278,Num(2)),Num(4096))]);
        H.Call('UTK6.b',[v13,Num(0)]);
        H.Call('UTK6.b',[v12,Num(0)]);
        H.Call('UTK6.b',[v13,Num(1)]);
        p263([v278,Num(3),Num(2),Bool(False),Bool(False)]);
        H.Call('UTK6.b',[v12,Num(1)]);
        H.Call('UTK6.b',[v24,Num(0)]);
        H.Call('UTK6.b',[v25,Num(0)]);
        p275([v278]);
        H.Call('UTK6.b',[v24,Num(1)]);
        H.Call('UTK6.b',[v25,Num(0)]);
        p275([v278]);
        H.Call('UTK6.b',[v24,Num(0)]);
        H.Call('UTK6.b',[v25,Num(1)]);
        p275([ArcBinary('MOD',ArcBinary('+',v278,Num(3)),Num(4096))]);
        H.Call('UTK6.b',[v24,Num(1)]);
        H.Call('UTK6.b',[v25,Num(1)]);
        p275([ArcBinary('MOD',ArcBinary('+',v278,Num(3)),Num(4096))]);
        H.Call('UTK6.b',[v13,Num(0)]);
        H.Call('UTK6.b',[v12,Num(0)]);
        H.Call('UTK6.b',[v13,Num(1)]);
        p263([v278,Num(3),Num(3),Bool(False),Bool(False)]);
        H.Call('UTK6.b',[v12,Num(1)]);
        H.Call('UTK6.b',[v25,Num(1)]);
        p275([v278]);
        H.Call('UTK6.b',[v25,Num(0)]);
        p275([ArcBinary('MOD',ArcBinary('+',v278,Num(4)),Num(4096))]);
        H.Call('UTK6.b',[v13,Num(0)]);
        H.Call('UTK6.b',[v12,Num(0)]);
        H.Call('UTK6.b',[v13,Num(1)]);
        p263([v278,Num(0),Num(4),Bool(False),Bool(True)]);
        H.Call('UTK6.b',[v12,Num(1)]);
        p275([ArcBinary('MOD',ArcBinary('+',v278,Num(5)),Num(4096))]);
        H.Call('UTK6.b',[v13,Num(0)]);
        p275([ArcBinary('MOD',ArcBinary('+',v278,Num(5)),Num(4096))]);
        H.Call('UTK6.b',[v12,Num(0)]);
        p275([ArcBinary('MOD',ArcBinary('+',v278,Num(5)),Num(4096))]);
        H.Call('UTK6.b',[v13,Num(1)]);
        p275([ArcBinary('MOD',ArcBinary('+',v278,Num(5)),Num(4096))]);
        p263([Num(0),Num(1),Num(4),Bool(False),Bool(False)]);
        H.Call('UTK6.b',[v12,Num(1)]);
        p275([v278]);
        H.Call('UTK6.b',[v13,Num(0)]);
        p275([v278]);
        H.Call('UTK6.b',[v12,Num(0)]);
        p275([v278]);
        H.Call('UTK6.b',[v13,Num(1)]);
        p275([v278]);
        p263([CastTo(Scalar('INTEGER'),ArcBinary('/',CastTo(Scalar('BITSET'),v278),AddRange(Scalar('BITSET'),Num(0),Num(11)))),Num(3),Num(4),Bool(True),Bool(False)]);
        H.Call('UTK6.b',[v12,Num(1)]);
        H.Call('UTK6.b',[v13,Num(0)]);
        H.Call('UTK6.b',[v12,Num(0)]);
        H.Call('UTK6.b',[v13,Num(1)]);
        p263([ArcBinary('+',v278,Num(3)),Num(3),Num(4),Bool(True),Bool(False)]);
        H.Call('UTK6.b',[v12,Num(1)]);
        H.Call('UTK6.b',[v13,Num(0)]);
        H.Call('UTK6.b',[v12,Num(0)]);
        H.Call('UTK6.b',[v13,Num(1)]);
        p263([CastTo(Scalar('INTEGER'),ArcBinary('/',CastTo(Scalar('BITSET'),ArcBinary('+',v278,Num(5))),AddRange(Scalar('BITSET'),Num(0),Num(11)))),Num(3),Num(4),Bool(True),Bool(False)]);
        H.Call('UTK6.b',[v12,Num(1)]);
        H.Call('UTK6.b',[v13,Num(0)]);
        H.Call('UTK6.b',[v12,Num(0)]);
        H.Call('UTK6.b',[v13,Num(1)]);
        p263([Num(0),Num(3),Num(4),Bool(True),Bool(False)]);
        H.Call('UTK6.b',[v12,Num(1)]);
        H.Call('UTK6.b',[v13,Num(0)]);
        H.Call('UTK6.b',[v12,Num(0)]);
        H.Call('UTK6.b',[v13,Num(1)]);
        p275([Num(0)]);
        p263([Num(4095),Num(2),Num(4),Bool(True),Bool(False)]);
        H.Call('UTK6.b',[v12,Num(1)]);
        H.Call('UTK6.b',[v13,Num(0)]);
        H.Call('UTK6.b',[v12,Num(0)]);
        H.Call('UTK6.b',[v13,Num(1)]);
        p275([ArcBinary('MOD',ArcBinary('+',CastTo(Scalar('INTEGER'),ArcBinary('/',CastTo(Scalar('BITSET'),ArcBinary('+',v278,Num(5))),AddRange(Scalar('BITSET'),Num(0),Num(11)))),Num(1)),Num(4096))]);
        p263([Num(4095),Num(2),Num(4),Bool(True),Bool(False)]);
        H.Call('UTK6.b',[v12,Num(1)]);
        H.Call('UTK6.b',[v13,Num(0)]);
        H.Call('UTK6.b',[v12,Num(0)]);
        H.Call('UTK6.b',[v13,Num(1)]);
        p275([ArcBinary('MOD',ArcBinary('+',v278,Num(4)),Num(4096))]);
        p263([Num(4095),Num(2),Num(4),Bool(True),Bool(False)]);
        H.Call('UTK6.b',[v12,Num(1)]);
        H.Call('UTK6.b',[v13,Num(0)]);
        H.Call('UTK6.b',[v12,Num(0)]);
        H.Call('UTK6.b',[v13,Num(1)]);
        p275([ArcBinary('MOD',ArcBinary('+',CastTo(Scalar('INTEGER'),ArcBinary('/',CastTo(Scalar('BITSET'),v278),AddRange(Scalar('BITSET'),Num(0),Num(11)))),Num(1)),Num(4096))]);
        p263([Num(4095),Num(2),Num(4),Bool(True),Bool(False)]);
        H.Call('UTK6.b',[v12,Num(1)]);
        H.Call('UTK6.b',[v13,Num(0)]);
        H.Call('UTK6.b',[v12,Num(0)]);
        H.Call('UTK6.b',[v13,Num(1)]);
        p275([ArcBinary('MOD',ArcBinary('+',v278,Num(1)),Num(4096))]);
        Advance(v280,tmp282);
      end;
      H.Call('UTK6.b',[v25,Num(1)]);
      H.Call('UTK6.b',[v24,Num(1)]);
      p242([Num(0),Scalar('BITSET')]);
      p242([Num(2),Scalar('BITSET')]);
      p242([Num(3),Scalar('BITSET')]);
      p263([Num(0),Num(3),Num(4),Bool(False),Bool(False)]);
      p148([]);
      p275([Num(0)]);
      p242([Num(1),AddRange(Scalar('BITSET'),Num(0),nil)]);
      p275([Num(1)]);
      p263([Num(333),Num(3),Num(6),Bool(False),Bool(False)]);
      H.Call('UTK6.b',[v26,Num(1)]);
      H.Call('UTK6.b',[v12,Num(1)]);
      H.Call('UTK6.b',[v12,Num(0)]);
      if ArcBinary('=',p156([]),Num(111)).V.Truth then begin
        H.Call('Terminal.print',[TextValue(#240#210#207#215#197#210#203#193#32#208#210#207#200#207#214#196#197#206#201#209#32#211#201#199#206#193#204#193#32#66#73#78#84#46#92#110)]);
        H.Call('Terminal.print',[TextValue(#235#51#40#48#55#41#32#196#207#204#214#197#206#32#194#217#212#216#32#48#46#92#110)]);
        p158([]);
      end
      else begin
        p275([Num(2)]);
      end;
      H.Call('UTK6.b',[v26,Num(0)]);
      H.Call('UTK6.b',[v12,Num(1)]);
      H.Call('UTK6.b',[v12,Num(0)]);
      if ArcBinary('=',p156([]),Num(2)).V.Truth then begin
        H.Call('Terminal.print',[TextValue(#240#210#207#215#197#210#203#193#32#208#210#207#200#207#214#196#197#206#201#209#32#211#201#199#206#193#204#193#32#66#73#78#84#46#92#110)]);
        H.Call('Terminal.print',[TextValue(#235#51#40#48#55#41#32#196#207#204#214#197#206#32#194#217#212#216#32#49#46#92#110)]);
        p158([]);
      end
      else begin
        p275([Num(333)]);
      end;
      H.Call('UTK6.b',[v26,Num(1)]);
      p263([Num(0),Num(3),Num(4),Bool(False),Bool(False)]);
      p148([]);
      p275([Num(0)]);
      p242([Num(1),AddRange(Scalar('BITSET'),Num(1),nil)]);
      p275([Num(1)]);
      p263([Num(333),Num(3),Num(6),Bool(False),Bool(False)]);
      H.Call('UTK6.b',[v27,Num(1)]);
      H.Call('UTK6.b',[v12,Num(1)]);
      H.Call('UTK6.b',[v12,Num(0)]);
      if ArcBinary('=',p156([]),Num(111)).V.Truth then begin
        H.Call('Terminal.print',[TextValue(#240#210#207#215#197#210#203#193#32#208#210#207#200#207#214#196#197#206#201#209#32#211#201#199#206#193#204#193#32#66#67#73#78#84#46#92#110)]);
        H.Call('Terminal.print',[TextValue(#235#51#40#48#55#41#32#196#207#204#214#197#206#32#194#217#212#216#32#48#46#92#110)]);
        p158([]);
      end
      else begin
        p275([Num(2)]);
      end;
      H.Call('UTK6.b',[v27,Num(0)]);
      H.Call('UTK6.b',[v12,Num(1)]);
      H.Call('UTK6.b',[v12,Num(0)]);
      if ArcBinary('=',p156([]),Num(2)).V.Truth then begin
        H.Call('Terminal.print',[TextValue(#240#210#207#215#197#210#203#193#32#208#210#207#200#207#214#196#197#206#201#209#32#211#201#199#206#193#204#193#32#66#67#73#78#84#46#92#110)]);
        H.Call('Terminal.print',[TextValue(#235#51#40#48#55#41#32#196#207#204#214#197#206#32#194#217#212#216#32#49#46#92#110)]);
        p158([]);
      end
      else begin
        p275([Num(333)]);
      end;
      H.Call('UTK6.b',[v27,Num(1)]);
      p263([Num(0),Num(3),Num(4),Bool(False),Bool(False)]);
      p148([]);
      p275([Num(0)]);
      p242([Num(1),Scalar('BITSET')]);
      p275([Num(1)]);
      p263([Num(333),Num(3),Num(6),Bool(False),Bool(False)]);
      H.Call('UTK6.b',[v29,Num(1)]);
      H.Call('UTK6.b',[v12,Num(1)]);
      H.Call('UTK6.b',[v12,Num(0)]);
      if ArcBinary('=',p156([]),Num(111)).V.Truth then begin
        H.Call('Terminal.print',[TextValue(#240#210#207#215#197#210#203#193#32#208#210#207#200#207#214#196#197#206#201#209#32#211#201#199#206#193#204#193#32#66#67#79#78#83#79#76#69#46#92#110)]);
        H.Call('Terminal.print',[TextValue(#235#51#40#48#55#41#32#196#207#204#214#197#206#32#194#217#212#216#32#48#46#92#110)]);
        p158([]);
      end
      else begin
        p275([Num(2)]);
      end;
      H.Call('UTK6.b',[v29,Num(0)]);
      H.Call('UTK6.b',[v12,Num(1)]);
      H.Call('UTK6.b',[v12,Num(0)]);
      if ArcBinary('=',p156([]),Num(2)).V.Truth then begin
        H.Call('Terminal.print',[TextValue(#240#210#207#215#197#210#203#193#32#208#210#207#200#207#214#196#197#206#201#209#32#211#201#199#206#193#204#193#32#66#67#79#78#83#79#76#69#46#92#110)]);
        H.Call('Terminal.print',[TextValue(#235#51#40#48#55#41#32#196#207#204#214#197#206#32#194#217#212#216#32#49#46#92#110)]);
        p158([]);
      end
      else begin
        p275([Num(333)]);
      end;
      H.Call('UTK6.b',[v29,Num(1)]);
      p263([Num(0),Num(3),Num(4),Bool(False),Bool(False)]);
      p148([]);
      p275([Num(0)]);
      p242([Num(1),Scalar('BITSET')]);
      p275([Num(1)]);
      p263([Num(333),Num(3),Num(6),Bool(False),Bool(False)]);
      H.Call('UTK6.b',[v12,Num(1)]);
      H.Call('UTK6.b',[v12,Num(0)]);
      if ArcBinary('=',p156([]),Num(111)).V.Truth then begin
        H.Call('Terminal.print',[TextValue(#240#210#207#215#197#210#203#193#32#208#210#207#200#207#214#196#197#206#201#209#32#211#201#199#206#193#204#193#32#66#65#67#76#46#92#110)]);
        H.Call('Terminal.print',[TextValue(#235#51#40#48#55#41#32#196#207#204#214#197#206#32#194#217#212#216#32#48#46#92#110)]);
        p158([]);
      end
      else begin
        p275([Num(2)]);
      end;
      H.Call('UTK6.b',[v28,Num(0)]);
      H.Call('UTK6.b',[v28,Num(1)]);
      H.Call('UTK6.b',[v12,Num(1)]);
      H.Call('UTK6.b',[v12,Num(0)]);
      if ArcBinary('=',p156([]),Num(2)).V.Truth then begin
        H.Call('Terminal.print',[TextValue(#240#210#207#215#197#210#203#193#32#208#210#207#200#207#214#196#197#206#201#209#32#211#201#199#206#193#204#193#32#66#65#67#76#46#92#110)]);
        H.Call('Terminal.print',[TextValue(#235#51#40#48#55#41#32#196#207#204#214#197#206#32#194#217#212#216#32#49#46#92#110)]);
        p158([]);
      end
      else begin
        p275([Num(333)]);
      end;
      H.Call('UTK6.b',[v29,Num(1)]);
    end;
  begin
    Result:=nil;
    v5:=Num(187);
    v6:=Num(141);
    v7:=Num(186);
    v8:=Num(185);
    v9:=Num(142);
    v10:=Num(143);
    v11:=Num(78);
    v12:=Num(71);
    v13:=Num(19);
    v14:=Num(177);
    v15:=Num(178);
    v16:=Num(179);
    v17:=Num(180);
    v18:=Num(181);
    v19:=Num(182);
    v20:=Num(183);
    v21:=Num(184);
    v22:=Num(192);
    v23:=Num(128);
    v24:=Num(175);
    v25:=Num(176);
    v26:=Num(76);
    v27:=Num(25);
    v28:=Num(27);
    v29:=Num(77);
    v30:=Num(129);
    v31:=Num(130);
    v32:=Num(131);
    v33:=Num(132);
    v34:=Num(133);
    v35:=Num(134);
    v36:=Num(135);
    v37:=Num(136);
    v38:=Num(137);
    v39:=Num(138);
    v40:=Num(139);
    v41:=Num(140);
    v42:=Num(97);
    v43:=Num(98);
    v44:=Num(99);
    v45:=Num(100);
    v46:=Num(101);
    v47:=Num(102);
    v48:=Num(103);
    v49:=Num(104);
    v50:=Num(117);
    v51:=Num(118);
    v52:=Num(169);
    v53:=Num(170);
    v54:=Num(171);
    v55:=Num(172);
    v56:=Num(105);
    v57:=Num(106);
    v58:=Num(107);
    v59:=Num(108);
    v60:=Num(109);
    v61:=Num(110);
    v62:=Num(111);
    v63:=Num(112);
    v64:=Num(113);
    v65:=Num(114);
    v66:=Num(115);
    v67:=Num(116);
    v68:=Num(119);
    v69:=Num(120);
    v70:=Num(121);
    v71:=Num(122);
    v72:=Num(123);
    v73:=Num(124);
    v74:=Num(126);
    v75:=Num(173);
    v76:=Num(20);
    v77:=Num(72);
    v78:=Num(21);
    v79:=Num(73);
    v80:=Num(129);
    v81:=Num(130);
    v82:=Num(131);
    v83:=Num(132);
    v84:=Num(133);
    v85:=Num(134);
    v86:=Num(135);
    v87:=Num(136);
    v88:=Num(137);
    v89:=Num(138);
    v90:=Num(139);
    v91:=Num(140);
    v92:=Num(24);
    v93:=Num(161);
    v94:=Num(162);
    v95:=Num(163);
    v96:=Num(164);
    v97:=Num(165);
    v98:=Num(166);
    v99:=Num(167);
    v100:=Num(168);
    v101:=Num(127);
    v102:=Num(75);
    v103:=Num(78);
    v104:=Num(3);
    v105:=Num(11);
    v106:=Num(55);
    v107:=Num(63);
    v108:=Num(4);
    v109:=Num(12);
    v110:=Num(56);
    v111:=Num(64);
    v112:=Num(5);
    v113:=Num(13);
    v114:=Num(57);
    v115:=Num(65);
    v116:=Num(6);
    v117:=Num(14);
    v118:=Num(58);
    v119:=Num(66);
    v120:=Num(7);
    v121:=Num(15);
    v122:=Num(59);
    v123:=Num(67);
    v124:=Num(8);
    v125:=Num(16);
    v126:=Num(60);
    v127:=Num(68);
    v128:=Num(9);
    v129:=Num(17);
    v130:=Num(61);
    v131:=Num(69);
    v132:=Num(10);
    v133:=Num(18);
    v134:=Num(62);
    v135:=Num(70);
    v150:=ArcVector(Num(0),Num(1),Scalar('BITSET'));
    v151:=ArcVector(Num(0),Num(1),Scalar('BITSET'));
    v283:=Scalar('INTEGER');
    H.Call('UTK6.power',[Bool(True),ArcUnary('-',Num(2))]);
    v283.V.Put(Num(1));
    tmp284 := Num(192).V.N;
    tmp285 := Num(1).V.N;
    while InLoop(v283,tmp284,tmp285) do begin
      ExCheckpoint;
      H.Call('UTK6.input',[v283]);
      Advance(v283,tmp285);
    end;
    v283.V.Put(Num(1));
    tmp286 := Num(192).V.N;
    tmp287 := Num(1).V.N;
    while InLoop(v283,tmp286,tmp287) do begin
      ExCheckpoint;
      H.Call('UTK6.a',[v283,Num(0)]);
      Advance(v283,tmp287);
    end;
    H.Call('UTK6.output',[v5,v6,v7,v8,v9,v10,v11,v12,v13,v14,v15,v16,v17,v18,v19,v20,v21,v22,v24,v25,v26,v27,v29,v28,v104,v106,v108,v110,v112,v114,v116,v118,v120,v122,v124,v126,v128,v130,v132,v134,v105,v107,v109,v111,v113,v115,v117,v119,v121,v123,v125,v127,v129,v131,v133,v135]);
    H.Call('UTK6.a',[v26,Num(1)]);
    H.Call('UTK6.a',[v27,Num(1)]);
    H.Call('UTK6.a',[v29,Num(1)]);
    H.Call('UTK6.a',[v28,Num(1)]);
    H.Call('UTK6.b',[v11,Num(0)]);
    if p146([v103]).V.Truth then begin
      H.Call('Terminal.print',[TextValue(#244#217#32#213#215#197#210#197#206#32#222#212#207#32#215#211#212#193#215#201#204#32#206#213#214#206#217#202#32#203#193#194#197#204#216#63#92#110)]);
      p158([]);
      while p146([v103]).V.Truth do begin
        ExCheckpoint;
        H.Call('Terminal.print',[TextValue(#242#193#218#194#197#210#201#211#216#32#208#207#222#197#205#213#32#206#197#212#32#211#201#199#206#193#204#193#32#66#77#67#76#46#92#110)]);
        p158([]);
      end;
    end;
    H.Call('UTK6.b',[v11,Num(1)]);
    if p144([v103]).V.Truth then begin
      H.Call('Terminal.print',[TextValue(#247#217#203#204#192#222#201#32#212#213#205#194#204#197#210#32#77#67#76#33#92#114)]);
      repeat
        ExCheckpoint;
      until p146([v103]).V.Truth;
      H.Call('Terminal.print',[TextValue(#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#92#114)]);
    end;
    H.Call('Args.ScanFlags',[]);
    if H.Call('Args.Flag?',[TextValue(#102)]).V.Truth then begin
      H.Call('UTK6.power',[Bool(True),Num(2)]);
      H.Call('Terminal.print',[TextValue(#116#101#115#116#32#82#79#77#32#32#32#32#32#32#32#92#114)]);
      p221([]);
    end
    else begin
      v283.V.Put(ArcUnary('-',Num(2)));
      tmp288 := Num(2).V.N;
      tmp289 := Num(4).V.N;
      while InLoop(v283,tmp288,tmp289) do begin
        ExCheckpoint;
        H.Call('UTK6.power',[Bool(True),v283]);
        H.Call('Terminal.print',[TextValue(#116#101#115#116#32#105#110#104#105#98#105#116#32#32#32#92#114)]);
        p217([]);
        H.Call('Terminal.print',[TextValue(#116#101#115#116#32#114#103#32#32#32#32#32#32#32#32#92#114)]);
        p160([]);
        H.Call('Terminal.print',[TextValue(#116#101#115#116#32#49#56#48#52#247#245#50#32#32#32#92#114)]);
        p262([]);
        H.Call('Terminal.print',[TextValue(#116#101#115#116#32#99#111#110#115#116#32#32#32#32#32#92#114)]);
        p183([]);
        H.Call('Terminal.print',[TextValue(#116#101#115#116#32#99#115#104#32#32#32#32#32#32#32#92#114)]);
        p198([]);
        H.Call('Terminal.print',[TextValue(#116#101#115#116#32#105#110#116#101#114#114#117#112#116#32#92#114)]);
        p250([]);
        Advance(v283,tmp289);
      end;
      H.Call('Terminal.print',[TextValue(#116#101#115#116#32#82#79#77#32#32#32#32#32#32#32#92#114)]);
      p221([]);
    end;
    if Entry='MOVE' then Exit(p1(Args));
    if Entry='b1' then Exit(p136(Args));
    if Entry='b0' then Exit(p138(Args));
    if Entry='a1' then Exit(p140(Args));
    if Entry='a0' then Exit(p142(Args));
    if Entry='?0' then Exit(p144(Args));
    if Entry='?1' then Exit(p146(Args));
    if Entry='takt' then Exit(p148(Args));
    if Entry='reset' then Exit(p149(Args));
    if Entry='getcmd' then Exit(p152(Args));
    if Entry='uadr?' then Exit(p156(Args));
    if Entry='wait' then Exit(p158(Args));
    if Entry='testrg' then Exit(p160(Args));
    if Entry='testconst' then Exit(p183(Args));
    if Entry='testcsh' then Exit(p198(Args));
    if Entry='testinhib' then Exit(p217(Args));
    if Entry='testROM' then Exit(p221(Args));
    if Entry='resipt' then Exit(p242(Args));
    if Entry='testipt' then Exit(p250(Args));
    if Entry='testWU2' then Exit(p262(Args));
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['Args.Flag?']);
  H.Require(['Args.ScanFlags']);
  H.Require(['BIO.CD']);
  H.Require(['BIO.Close']);
  H.Require(['BIO.GetEof']);
  H.Require(['BIO.OpenOnDir']);
  H.Require(['BIO.bRead']);
  H.Require(['BIO.checkHALT']);
  H.Require(['FsPublic.File']);
  H.Require(['FsPublic.FileName']);
  H.Require(['Terminal.BusyRead']);
  H.Require(['Terminal.Read']);
  H.Require(['Terminal.print']);
  H.Require(['UTK6.a']);
  H.Require(['UTK6.b']);
  H.Require(['UTK6.b?']);
  H.Require(['UTK6.input']);
  H.Require(['UTK6.output']);
  H.Require(['UTK6.power']);
  Result:=Main([]);
end;
end.

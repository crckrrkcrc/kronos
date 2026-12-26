unit ExProgramvObj;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H: TImports): Integer;
implementation
uses ExKronos;
function Run(H: TImports): Integer;
  function Main(const A: array of ICell): ICell; { vObj }
  var
    v1: ICell; { name }
    v2: ICell; { fn }
    v3: ICell; { line }
    v4: ICell; { sou }
    v5: ICell; { cmd }
    v6: ICell; { proc }
    v7: ICell; { parno }
    v8: ICell; { noalt }
    v9: ICell; { tp }
    v10: ICell; { length }
    v11: ICell; { moffs }
    v12: ICell; { label }
    v13: ICell; { fixed }
    v14: ICell; { offset }
    v15: ICell; { cdlen }
    v16: ICell; { nocmd }
    v53: ICell; { w }
    function proc17(const A: array of ICell): ICell; { initVis }
    begin
      Result := nil;
      CheckCount(A,0);
      H.Call('Strings.Str1',[v3,TextValue(#32#32#32#32)]);
      v16.V.Put(Num(0));
    end;
    function proc18(const A: array of ICell): ICell; { pr }
    var
      v19: ICell; { format }
      v20: ICell; { x }
    begin
      Result := nil;
      CheckCount(A,2);
      v19 := A[0];
      v20 := A[1];
      H.Call('Image.image',[v3,v19,v20]);
    end;
    function proc21(const A: array of ICell): ICell; { nl }
    begin
      Result := nil;
      CheckCount(A,0);
      H.Call('StdIO.Show',[v3]);
      H.Call('Strings.Str1',[v3,TextValue(#32#32#32#32)]);
      v16.V.Put(Num(0));
    end;
    function proc22(const A: array of ICell): ICell; { pos0 }
    begin
      Result := nil;
      CheckCount(A,0);
      H.Call('Strings.Str0',[v3]);
    end;
    function proc23(const A: array of ICell): ICell; { Next }
    begin
      Result := nil;
      CheckCount(A,0);
      Builtin('DEC',[v15]);
      Exit(H.Call('objFile.gTag',[]).V.Clone);
    end;
    function proc24(const A: array of ICell): ICell; { Next2 }
    begin
      Result := nil;
      CheckCount(A,0);
      Exit(Binary('+',proc23([]),Binary('*',proc23([]),Num(256))).V.Clone);
    end;
    function proc25(const A: array of ICell): ICell; { Next4 }
    begin
      Result := nil;
      CheckCount(A,0);
      Exit(Binary('+',proc24([]),Builtin('INTEGER',[Binary('<<',Builtin('BITSET',[proc24([])]),Num(16))])).V.Clone);
    end;
    function proc26(const A: array of ICell): ICell; { addcmd }
    begin
      Result := nil;
      CheckCount(A,0);
      proc18([TextValue(#37#45#55#115),SequenceOf([v5])]);
      Builtin('INC',[v16]);
      if Binary('=',v16,Num(4)).V.Truth then begin
        proc21([]);
      end;
    end;
    function proc27(const A: array of ICell): ICell; { addcmd1 }
    begin
      Result := nil;
      CheckCount(A,0);
      proc18([TextValue(#37#45#55#115),SequenceOf([v5])]);
      proc18([TextValue(#37#45#51#100),SequenceOf([proc23([])])]);
      Builtin('INC',[v16]);
      if Binary('=',v16,Num(4)).V.Truth then begin
        proc21([]);
      end;
    end;
    function proc28(const A: array of ICell): ICell; { addcmd11 }
    begin
      Result := nil;
      CheckCount(A,0);
      proc18([TextValue(#37#45#55#115),SequenceOf([v5])]);
      proc18([TextValue(#37#45#51#100),SequenceOf([proc23([])])]);
      proc18([TextValue(#37#45#51#100),SequenceOf([proc23([])])]);
      Builtin('INC',[v16]);
      if Binary('=',v16,Num(4)).V.Truth then begin
        proc21([]);
      end;
    end;
    function proc29(const A: array of ICell): ICell; { addcmd12 }
    begin
      Result := nil;
      CheckCount(A,0);
      proc18([TextValue(#37#45#55#115),SequenceOf([v5])]);
      proc18([TextValue(#37#45#51#100),SequenceOf([proc23([])])]);
      proc18([TextValue(#37#45#54#100),SequenceOf([proc24([])])]);
      Builtin('INC',[v16]);
      if Binary('=',v16,Num(4)).V.Truth then begin
        proc21([]);
      end;
    end;
    function proc30(const A: array of ICell): ICell; { addcmd2 }
    begin
      Result := nil;
      CheckCount(A,0);
      proc18([TextValue(#37#45#55#115),SequenceOf([v5])]);
      proc18([TextValue(#37#45#54#100),SequenceOf([proc24([])])]);
      Builtin('INC',[v16]);
      if Binary('=',v16,Num(4)).V.Truth then begin
        proc21([]);
      end;
    end;
    function proc31(const A: array of ICell): ICell; { addcmd4 }
    begin
      Result := nil;
      CheckCount(A,0);
      proc18([TextValue(#37#45#55#115),SequenceOf([v5])]);
      proc18([TextValue(#37#56#36#35#104#32),SequenceOf([proc25([])])]);
      Builtin('INC',[v16]);
      if Binary('=',v16,Num(4)).V.Truth then begin
        proc21([]);
      end;
    end;
    function proc32(const A: array of ICell): ICell; { VisCode }
    var
      v33: ICell; { cod }
      tmp34: ICell;
    begin
      Result := nil;
      CheckCount(A,0);
      v33 := Scalar('INTEGER');
      while Binary('>',v15,Num(0)).V.Truth do begin
        ExCheckpoint;
        v33.V.Put(H.Call('objFile.gTag',[]));
        Builtin('DEC',[v15]);
        H.Call('mCode.VisCommand',[v33,v5]);
        tmp34 := v33.V.Clone;
        if Matches(tmp34,Num(0),Num(15)) then begin
          proc26([]);
        end else
        if Matches(tmp34,Num(16),nil) then begin
          proc27([]);
        end else
        if Matches(tmp34,Num(17),nil) then begin
          proc30([]);
        end else
        if Matches(tmp34,Num(18),nil) then begin
          proc31([]);
        end else
        if Matches(tmp34,Num(19),nil) then begin
          proc26([]);
        end else
        if Matches(tmp34,Num(20),Num(22)) then begin
          proc27([]);
        end else
        if Matches(tmp34,Num(23),nil) then begin
          proc28([]);
        end else
        if Matches(tmp34,Num(24),Num(25)) then begin
          proc30([]);
        end else
        if Matches(tmp34,Num(26),Num(27)) then begin
          proc27([]);
        end else
        if Matches(tmp34,Num(28),Num(29)) then begin
          proc30([]);
        end else
        if Matches(tmp34,Num(30),Num(33)) then begin
          proc27([]);
        end else
        if Matches(tmp34,Num(34),nil) then begin
          proc28([]);
        end else
        if Matches(tmp34,Num(35),nil) then begin
          proc27([]);
        end else
        if Matches(tmp34,Num(36),Num(47)) then begin
          proc26([]);
        end else
        if Matches(tmp34,Num(48),Num(49)) then begin
          proc27([]);
        end else
        if Matches(tmp34,Num(50),nil) then begin
          proc28([]);
        end else
        if Matches(tmp34,Num(51),nil) then begin
          proc27([]);
        end else
        if Matches(tmp34,Num(52),Num(158)) then begin
          proc26([]);
        end else
        if Matches(tmp34,Num(159),nil) then begin
          proc27([]);
        end else
        if Matches(tmp34,Num(160),Num(181)) then begin
          proc26([]);
        end else
        if Matches(tmp34,Num(182),Num(183)) then begin
          proc27([]);
        end else
        if Matches(tmp34,Num(184),Num(185)) then begin
          proc29([]);
        end else
        if Matches(tmp34,Num(186),nil) then begin
          proc30([]);
        end else
        if Matches(tmp34,Num(187),nil) then begin
          proc26([]);
        end else
        if Matches(tmp34,Num(188),nil) then begin
          proc30([]);
        end else
        if Matches(tmp34,Num(190),Num(191)) then begin
          proc27([]);
        end else
        if Matches(tmp34,Num(192),nil) then begin
          proc26([]);
        end else
        if Matches(tmp34,Num(193),nil) then begin
          proc27([]);
        end else
        if Matches(tmp34,Num(194),nil) then begin
          proc30([]);
        end else
        if Matches(tmp34,Num(195),Num(200)) then begin
          proc26([]);
        end else
        if Matches(tmp34,Num(201),nil) then begin
          proc27([]);
        end else
        if Matches(tmp34,Num(202),Num(203)) then begin
          proc26([]);
        end else
        if Matches(tmp34,Num(204),nil) then begin
          proc28([]);
        end else
        if Matches(tmp34,Num(205),nil) then begin
          proc27([]);
        end else
        if Matches(tmp34,Num(206),nil) then begin
          proc26([]);
        end else
        if Matches(tmp34,Num(207),nil) then begin
          proc27([]);
        end else
        if Matches(tmp34,Num(208),Num(234)) then begin
          proc26([]);
        end else
        if Matches(tmp34,Num(235),nil) then begin
          proc30([]);
        end else
        if Matches(tmp34,Num(236),Num(240)) then begin
          proc26([]);
        end else
        if Matches(tmp34,Num(241),Num(243)) then begin
          proc27([]);
        end else
        if Matches(tmp34,Num(244),Num(250)) then begin
          proc26([]);
        end else
        if Matches(tmp34,Num(251),Num(252)) then begin
          proc27([]);
        end else
        if Matches(tmp34,Num(253),Num(255)) then begin
          proc26([]);
        end else
        begin
        end;
      end;
    end;
    function proc35(const A: array of ICell): ICell; { tag }
    var
      v36: ICell; { s }
    begin
      Result := nil;
      CheckCount(A,1);
      v36 := A[0];
      proc18([TextValue(#37#45#49#48#46#56#115),SequenceOf([v36])]);
    end;
    function proc37(const A: array of ICell): ICell; { vname }
    begin
      Result := nil;
      CheckCount(A,0);
      proc18([TextValue(#39#37#45#49#48#115#39),SequenceOf([v1])]);
    end;
    function proc38(const A: array of ICell): ICell; { id }
    begin
      Result := nil;
      CheckCount(A,0);
      H.Call('objFile.gName',[v1]);
    end;
    function proc39(const A: array of ICell): ICell; { vx }
    begin
      Result := nil;
      CheckCount(A,0);
      proc18([TextValue(#32#37#45#53#100#32),SequenceOf([H.Call('objFile.gxTag',[])])]);
    end;
    function proc40(const A: array of ICell): ICell; { vnum }
    var
      v41: ICell; { val }
    begin
      Result := nil;
      CheckCount(A,1);
      v41 := A[0].V.Clone;
      proc18([TextValue(#32#37#45#56#100#32),SequenceOf([v41])]);
    end;
    function proc42(const A: array of ICell): ICell; { scan }
    var
      v43: ICell; { byte }
      v44: ICell; { i }
      v45: ICell; { len }
      v46: ICell; { j }
      v47: ICell; { k }
      tmp48: ICell;
      tmp49: Integer;
      tmp50: Integer;
    begin
      Result := nil;
      CheckCount(A,0);
      v43 := Scalar('INTEGER');
      v44 := Scalar('INTEGER');
      v45 := Scalar('INTEGER');
      v46 := Scalar('INTEGER');
      v47 := Scalar('INTEGER');
      while True do begin
        ExCheckpoint;
        v43.V.Put(H.Call('objFile.gTag',[]));
        tmp48 := v43.V.Clone;
        if Matches(tmp48,H.Lookup('objFile.FILE'),nil) then begin
          proc35([TextValue(#70#73#76#69)]);
          proc38([]);
          proc37([]);
          proc21([]);
        end else
        if Matches(tmp48,H.Lookup('objFile.SPOOL'),nil) then begin
          proc35([TextValue(#83#80#79#79#76)]);
          v45.V.Put(H.Call('objFile.gxTag',[]));
          proc18([TextValue(#32#37#53#100#32),SequenceOf([v45])]);
          proc21([]);
          v47.V.Put(Num(0));
          v44.V.Put(Num(0));
          tmp49 := Binary('-',Binary('*',v45,Num(4)),Num(1)).V.N;
          tmp50 := Num(1).V.N;
          while InLoop(v44,tmp49,tmp50) do begin
            ExCheckpoint;
            v46.V.Put(H.Call('objFile.gTag',[]));
            proc18([TextValue(#37#52#36#35#104#32),SequenceOf([v46])]);
            Builtin('INC',[v47]);
            if Binary('=',v47,Num(12)).V.Truth then begin
              proc21([]);
              v47.V.Put(Num(0));
            end;
            Advance(v44,tmp50);
          end;
          proc21([]);
        end else
        if Matches(tmp48,H.Lookup('objFile.PROG'),nil) then begin
          proc35([TextValue(#80#82#79#71)]);
          H.Call('objFile.gProg',[v1,v6]);
          proc37([]);
          proc40([v6]);
          proc21([]);
        end else
        if Matches(tmp48,H.Lookup('objFile.FUNC'),nil) then begin
          proc35([TextValue(#70#85#78#67)]);
          H.Call('objFile.gFunc',[v1,v6,v7,v9]);
          proc37([]);
          proc40([v6]);
          proc40([v7]);
          proc40([v9]);
          proc21([]);
        end else
        if Matches(tmp48,H.Lookup('objFile.SUBR'),nil) then begin
          proc35([TextValue(#83#85#66#82)]);
          H.Call('objFile.gSubr',[v1,v6,v7]);
          proc37([]);
          proc40([v6]);
          proc40([v7]);
          proc21([]);
        end else
        if Matches(tmp48,H.Lookup('objFile.SUBRA'),nil) then begin
          proc35([TextValue(#83#85#66#82#65)]);
          H.Call('objFile.gSubra',[v1,v6,v7,v8]);
          proc37([]);
          proc40([v6]);
          proc40([v7]);
          proc40([v8]);
          proc21([]);
        end else
        if Matches(tmp48,H.Lookup('objFile.BDATA'),nil) then begin
          proc35([TextValue(#66#68#65#84#65)]);
          H.Call('objFile.gBData',[v1,v6]);
          proc37([]);
          proc40([v6]);
          proc21([]);
        end else
        if Matches(tmp48,H.Lookup('objFile.ENTRY'),nil) then begin
          proc35([TextValue(#69#78#84#82#89)]);
          H.Call('objFile.gSubra',[v1,v6,v7,v8]);
          proc37([]);
          proc40([v6]);
          proc40([v7]);
          proc40([v8]);
          proc21([]);
        end else
        if Matches(tmp48,H.Lookup('objFile.ENDP'),nil) then begin
          proc35([TextValue(#69#78#68#80)]);
          H.Call('objFile.gEndproc',[v1,v11,v10,v8]);
          proc37([]);
          proc40([v11]);
          proc40([v10]);
          proc40([v8]);
          proc21([]);
        end else
        if Matches(tmp48,H.Lookup('objFile.aRRAY'),nil) then begin
          proc35([TextValue(#65#82#82#65#89)]);
          H.Call('objFile.gArray',[v8,v11,v10]);
          proc40([v8]);
          proc40([v11]);
          proc40([v10]);
          proc21([]);
        end else
        if Matches(tmp48,H.Lookup('objFile.COMMON'),nil) then begin
          proc35([TextValue(#67#79#77#77#79#78)]);
          H.Call('objFile.gCommon',[v1,v11,v10]);
          proc37([]);
          proc40([v11]);
          proc40([v10]);
          proc21([]);
        end else
        if Matches(tmp48,H.Lookup('objFile.EXTERNAL'),nil) then begin
          proc35([TextValue(#69#88#84#69#82#78#65#76)]);
          proc38([]);
          proc37([]);
          proc21([]);
        end else
        if Matches(tmp48,H.Lookup('objFile.CALL'),nil) then begin
          proc35([TextValue(#67#65#76#76)]);
          H.Call('objFile.gCall',[v1,v7,v8]);
          proc37([]);
          proc40([v7]);
          proc40([v8]);
          proc21([]);
        end else
        if Matches(tmp48,H.Lookup('objFile.DCODE'),nil) then begin
          proc35([TextValue(#68#67#79#68#69)]);
          v45.V.Put(H.Call('objFile.gxTag',[]));
          proc18([TextValue(#32#37#53#100#32),SequenceOf([v45])]);
          proc21([]);
          v15.V.Put(v45);
          proc32([]);
          proc21([]);
        end else
        if Matches(tmp48,H.Lookup('objFile.PCODE'),nil) then begin
          proc35([TextValue(#80#67#79#68#69)]);
          v45.V.Put(H.Call('objFile.gxTag',[]));
          proc18([TextValue(#32#37#53#100#32),SequenceOf([v45])]);
          proc21([]);
          v15.V.Put(v45);
          proc32([]);
          proc21([]);
        end else
        if Matches(tmp48,H.Lookup('objFile.BCODE'),nil) then begin
          proc35([TextValue(#66#67#79#68#69)]);
          v45.V.Put(H.Call('objFile.gxTag',[]));
          proc18([TextValue(#32#37#53#100#32),SequenceOf([v45])]);
          proc21([]);
          v15.V.Put(v45);
          proc32([]);
          proc21([]);
        end else
        if Matches(tmp48,H.Lookup('objFile.LABEL'),nil) then begin
          proc35([TextValue(#76#65#66#69#76)]);
          H.Call('objFile.gLabel',[v12]);
          proc40([v12]);
          proc21([]);
        end else
        if Matches(tmp48,H.Lookup('objFile.ORJUMP'),nil) then begin
          proc35([TextValue(#79#82#74#85#77#80)]);
          proc21([]);
        end else
        if Matches(tmp48,H.Lookup('objFile.ANDJUMP'),nil) then begin
          proc35([TextValue(#65#78#68#74#85#77#80)]);
          proc21([]);
        end else
        if Matches(tmp48,H.Lookup('objFile.eNDLAB'),nil) then begin
          proc35([TextValue(#69#78#68#76#65#66)]);
          proc21([]);
        end else
        if Matches(tmp48,H.Lookup('objFile.JUMP'),nil) then begin
          proc35([TextValue(#74#85#77#80)]);
          H.Call('objFile.gLabel',[v12]);
          v13.V.Put(Builtin('BOOLEAN',[H.Call('objFile.gTag',[])]));
          proc40([v12]);
          proc40([Builtin('INTEGER',[v13])]);
          proc21([]);
        end else
        if Matches(tmp48,H.Lookup('objFile.JUMPC'),nil) then begin
          proc35([TextValue(#74#85#77#80#67)]);
          H.Call('objFile.gLabel',[v12]);
          v13.V.Put(Builtin('BOOLEAN',[H.Call('objFile.gTag',[])]));
          proc40([v12]);
          proc40([Builtin('INTEGER',[v13])]);
          proc21([]);
        end else
        if Matches(tmp48,H.Lookup('objFile.LDFORM'),nil) then begin
          proc35([TextValue(#76#68#70#79#82#77)]);
          H.Call('objFile.gLabel',[v12]);
          proc40([v12]);
          proc21([]);
        end else
        if Matches(tmp48,H.Lookup('objFile.FORMAT'),nil) then begin
          proc35([TextValue(#70#79#82#77#65#84)]);
          H.Call('objFile.gFormat',[v12,v14]);
          proc40([v12]);
          proc40([v14]);
          proc21([]);
        end else
        if Matches(tmp48,H.Lookup('objFile.NEWSTM'),nil) then begin
          proc35([TextValue(#78#69#87#83#84#77)]);
          proc21([]);
        end else
        if Matches(tmp48,H.Lookup('objFile.LPC'),nil) then begin
          proc35([TextValue(#76#80#67)]);
          proc38([]);
          proc37([]);
          proc21([]);
        end else
        begin
          if Binary('#',v43,H.Lookup('objFile.EOF')).V.Truth then begin
            H.Call('StdIO.print',[TextValue(#238#197#203#207#210#210#197#203#212#206#217#202#32#212#197#199#58#32#37#35#104),v43]);
          end;
          Exit;
        end;
      end;
    end;
    function proc51(const A: array of ICell): ICell; { visobj }
    var
      v52: ICell; { nm }
    begin
      Result := nil;
      CheckCount(A,1);
      v52 := A[0];
      H.Call('Image.image0',[v2,TextValue(#37#115),v52]);
      H.Call('FileNames.ChangeExt',[v2,TextValue(#111)]);
      H.Call('objFile.OpenObj',[v2]);
      proc17([]);
      proc42([]);
    end;
  begin
    Result := nil;
    v1 := Vector(Num(255).V.N+1-(Num(0).V.N),Scalar('CHAR'),Num(0).V.N);
    v2 := Vector(Num(255).V.N+1-(Num(0).V.N),Scalar('CHAR'),Num(0).V.N);
    v3 := Vector(Num(255).V.N+1-(Num(0).V.N),Scalar('CHAR'),Num(0).V.N);
    v4 := H.NewValue('StdIO.Stream');
    v5 := Vector(Num(6).V.N+1-(Num(0).V.N),Scalar('CHAR'),Num(0).V.N);
    v6 := Scalar('INTEGER');
    v7 := Scalar('INTEGER');
    v8 := Scalar('INTEGER');
    v9 := Scalar('INTEGER');
    v10 := Scalar('INTEGER');
    v11 := Scalar('INTEGER');
    v12 := Scalar('INTEGER');
    v13 := Scalar('BOOLEAN');
    v14 := Scalar('INTEGER');
    v15 := Scalar('INTEGER');
    v16 := Scalar('INTEGER');
    v53 := Vector(Num(255).V.N+1-(Num(0).V.N),Scalar('CHAR'),Num(0).V.N);
    H.Call('Args.ScanFlags',[]);
    H.Call('Args.TakeWord',[v53]);
    if Binary('=',v53.V.Item(Num(0).V.N),Character(0)).V.Truth then begin
      Builtin('HALT',[]);
    end;
    proc51([v53]);
  end;
begin
  Result := 0;
  try
    if H=nil then raise EMxFault.Create('Missing import provider');
    H.Require(['Args.ScanFlags','Args.TakeWord','FileNames.ChangeExt','Image.image','Image.image0','StdIO.Show','StdIO.Stream','StdIO.print','Strings.Str0','Strings.Str1','mCode.VisCommand','objFile.ANDJUMP','objFile.BCODE','objFile.BDATA','objFile.CALL','objFile.COMMON','objFile.DCODE','objFile.ENDP','objFile.ENTRY','objFile.EOF','objFile.EXTERNAL','objFile.FILE','objFile.FORMAT','objFile.FUNC','objFile.JUMP','objFile.JUMPC','objFile.LABEL','objFile.LDFORM','objFile.LPC','objFile.NEWSTM','objFile.ORJUMP','objFile.OpenObj','objFile.PCODE','objFile.PROG','objFile.SPOOL','objFile.SUBR','objFile.SUBRA','objFile.aRRAY','objFile.eNDLAB','objFile.gArray','objFile.gBData','objFile.gCall','objFile.gCommon','objFile.gEndproc','objFile.gFormat','objFile.gFunc','objFile.gLabel','objFile.gName','objFile.gProg','objFile.gSubr','objFile.gSubra','objFile.gTag','objFile.gxTag']);
    Main([]);
  except
    on E: EMxHalt do Result := E.Status;
  end;
end;
end.

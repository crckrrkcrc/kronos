unit cal;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
implementation
uses ExArchive,ExKronos;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { cal }
  var
    v1: ICell;
    v23: ICell;
    v49: ICell;
    function p2(const A: array of ICell): ICell; { Mode? }
    begin
      Result:=nil;
      CheckCount(A,0);
      Exit(v1.V.Clone);
    end;
    function p3(const A: array of ICell): ICell; { Mode! }
    var
      v4: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v4:=A[0].V.Clone;
      v1.V.Put(v4);
    end;
    function p5(const A: array of ICell): ICell; { Scan }
    var
      v6: ICell;
      v7: ICell;
      v8: ICell;
      v9: ICell;
      v10: ICell;
      v11: ICell;
      v12: ICell;
      function p13(const A: array of ICell): ICell; { GetCh }
      begin
        Result:=nil;
        CheckCount(A,0);
        Builtin('INC',[v11]);
        v12.V.Put(v10.V.Item(v11.V.N));
      end;
      function p14(const A: array of ICell): ICell; { GetNum }
      var
        v15: ICell;
        v16: ICell;
        v17: ICell;
        v18: ICell;
      begin
        Result:=nil;
        CheckCount(A,0);
        v15:=Scalar('WORD');
        v16:=Scalar('WORD');
        v17:=Scalar('INTEGER');
        v18:=Scalar('INTEGER');
        v8.V.Put(Num(13));
        if ArcBinary('IN',ArcBinary('-',Builtin('ORD',[v12]),Builtin('ORD',[TextValue(#48)])),AddRange(Scalar('BITSET'),Num(0),Num(9))).V.Truth then begin
          v17.V.Put(H.Call('Image.PeekNum',[v10,v11,v15]));
          v18.V.Put(H.Call('Image.PeekReal',[v10,v11,v16]));
          if Bool(ArcBinary('<',v17,Num(0)).V.Truth and ArcBinary('<',v18,Num(0)).V.Truth).V.Truth then begin
            v8.V.Put(Num(0));
          end
          else
          if Bool(ArcBinary('>',v18,v17).V.Truth and ArcUnary('NOT',ArcBinary('=',v10.V.Item(ArcBinary('-',v18,Num(1)).V.N),v10.V.Item(v18.V.N))).V.Truth).V.Truth then begin
            v11.V.Put(ArcBinary('-',v18,Num(1)));
            if Bool(ArcBinary('#',v1,H.Lookup('cal.real')).V.Truth and ArcBinary('#',v1,H.Lookup('cal.bitset')).V.Truth).V.Truth then begin
              v9.V.Put(H.Call('cal.TRUNC',[CastTo(Scalar('REAL'),v16)]));
            end
            else begin
              v9.V.Put(v16);
            end;
          end
          else begin
            v11.V.Put(ArcBinary('-',v17,Num(1)));
            if ArcBinary('=',v1,H.Lookup('cal.real')).V.Truth then begin
              v9.V.Put(H.Call('cal.FLOAT',[CastTo(Scalar('INTEGER'),v15)]));
            end
            else begin
              v9.V.Put(v15);
            end;
          end;
        end
        else begin
          v8.V.Put(Num(0));
        end;
      end;
      function p19(const A: array of ICell): ICell; { GetSy }
      var
        tmp20: ICell;
      begin
        Result:=nil;
        CheckCount(A,0);
        while ArcBinary('=',v12,TextValue(#32)).V.Truth do begin
          ExCheckpoint;
          p13([]);
        end;
        tmp20 := v12.V.Clone;
        if Matches(tmp20,Character(0),nil) then begin
          v8.V.Put(Num(1));
        end else
        if Matches(tmp20,TextValue(#40),nil) then begin
          v8.V.Put(Num(4));
        end else
        if Matches(tmp20,TextValue(#41),nil) then begin
          v8.V.Put(Num(5));
        end else
        if Matches(tmp20,TextValue(#123),nil) then begin
          v8.V.Put(Num(6));
        end else
        if Matches(tmp20,TextValue(#125),nil) then begin
          v8.V.Put(Num(7));
        end else
        if Matches(tmp20,TextValue(#44),nil) then begin
          v8.V.Put(Num(8));
        end else
        if Matches(tmp20,TextValue(#46),nil) then begin
          if ArcBinary('=',v10.V.Item(ArcBinary('+',v11,Num(1)).V.N),TextValue(#46)).V.Truth then begin
            v8.V.Put(Num(9));
            Builtin('INC',[v11]);
          end
          else begin
            v8.V.Put(Num(0));
          end;
        end else
        if Matches(tmp20,TextValue(#43),nil) then begin
          v8.V.Put(Num(2));
        end else
        if Matches(tmp20,TextValue(#45),nil) then begin
          v8.V.Put(Num(3));
        end else
        if Matches(tmp20,TextValue(#42),nil) then begin
          v8.V.Put(Num(10));
        end else
        if Matches(tmp20,TextValue(#47),nil) then begin
          v8.V.Put(Num(11));
        end else
        if Matches(tmp20,TextValue(#37),nil) then begin
          v8.V.Put(Num(12));
        end else
        begin
          p14([]);
        end;
        p13([]);
      end;
      function p21(const A: array of ICell): ICell; { Input }
      var
        v22: ICell;
      begin
        Result:=nil;
        CheckCount(A,1);
        v22:=A[0].V.Clone;
        v10.V.Put(v22);
        v11.V.Put(ArcUnary('-',Num(1)));
        p13([]);
      end;
    begin
      Result:=nil;
      CheckCount(A,0);
      v6:=AddRange(AddRange(AddRange(Scalar('BITSET'),Num(10),nil),Num(11),nil),Num(12),nil);
      v7:=AddRange(AddRange(Scalar('BITSET'),Num(2),nil),Num(3),nil);
      v8:=Scalar('INTEGER');
      v9:=Scalar('WORD');
      v10:=ArcVector(Num(0),Num(255),Scalar('CHAR'));
      v11:=Scalar('INTEGER');
      v12:=Scalar('CHAR');
    end;
    function p24(const A: array of ICell): ICell; { Binar }
    var
      v25: ICell;
      v26: ICell;
      v27: ICell;
      tmp28: ICell;
      tmp29: ICell;
      tmp30: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v25:=A[0].V.Clone;
      v26:=A[1].V.Clone;
      v27:=A[2].V.Clone;
      if v23.V.Truth then begin
        Exit(Num(0).V.Clone);
      end;
      if ArcBinary('=',v1,H.Lookup('cal.bitset')).V.Truth then begin
        tmp28 := v25.V.Clone;
        if Matches(tmp28,H.Lookup('cal.plus'),nil) then begin
          Exit(ArcBinary('+',CastTo(Scalar('BITSET'),v26),CastTo(Scalar('BITSET'),v27)).V.Clone);
        end else
        if Matches(tmp28,H.Lookup('cal.minus'),nil) then begin
          Exit(ArcBinary('-',CastTo(Scalar('BITSET'),v26),CastTo(Scalar('BITSET'),v27)).V.Clone);
        end else
        if Matches(tmp28,H.Lookup('cal.mul'),nil) then begin
          Exit(ArcBinary('*',CastTo(Scalar('BITSET'),v26),CastTo(Scalar('BITSET'),v27)).V.Clone);
        end else
        if Matches(tmp28,H.Lookup('cal.div'),nil) then begin
          Exit(ArcBinary('/',CastTo(Scalar('BITSET'),v26),CastTo(Scalar('BITSET'),v27)).V.Clone);
        end else
        begin
          v23.V.Put(Bool(True));
          Exit(Num(0).V.Clone);
        end;
      end
      else
      if ArcBinary('=',v1,H.Lookup('cal.real')).V.Truth then begin
        tmp29 := v25.V.Clone;
        if Matches(tmp29,H.Lookup('cal.plus'),nil) then begin
          Exit(ArcBinary('+',CastTo(Scalar('REAL'),v26),CastTo(Scalar('REAL'),v27)).V.Clone);
        end else
        if Matches(tmp29,H.Lookup('cal.minus'),nil) then begin
          Exit(ArcBinary('-',CastTo(Scalar('REAL'),v26),CastTo(Scalar('REAL'),v27)).V.Clone);
        end else
        if Matches(tmp29,H.Lookup('cal.mul'),nil) then begin
          Exit(ArcBinary('*',CastTo(Scalar('REAL'),v26),CastTo(Scalar('REAL'),v27)).V.Clone);
        end else
        if Matches(tmp29,H.Lookup('cal.div'),nil) then begin
          Exit(ArcBinary('/',CastTo(Scalar('REAL'),v26),CastTo(Scalar('REAL'),v27)).V.Clone);
        end else
        begin
          v23.V.Put(Bool(True));
          Exit(Num(0).V.Clone);
        end;
      end
      else begin
        tmp30 := v25.V.Clone;
        if Matches(tmp30,H.Lookup('cal.plus'),nil) then begin
          Exit(ArcBinary('+',CastTo(Scalar('INTEGER'),v26),CastTo(Scalar('INTEGER'),v27)).V.Clone);
        end else
        if Matches(tmp30,H.Lookup('cal.minus'),nil) then begin
          Exit(ArcBinary('-',CastTo(Scalar('INTEGER'),v26),CastTo(Scalar('INTEGER'),v27)).V.Clone);
        end else
        if Matches(tmp30,H.Lookup('cal.mul'),nil) then begin
          Exit(ArcBinary('*',CastTo(Scalar('INTEGER'),v26),CastTo(Scalar('INTEGER'),v27)).V.Clone);
        end else
        if Matches(tmp30,H.Lookup('cal.div'),nil) then begin
          Exit(ArcBinary('DIV',CastTo(Scalar('INTEGER'),v26),CastTo(Scalar('INTEGER'),v27)).V.Clone);
        end else
        if Matches(tmp30,H.Lookup('cal.mod'),nil) then begin
          Exit(ArcBinary('MOD',CastTo(Scalar('INTEGER'),v26),CastTo(Scalar('INTEGER'),v27)).V.Clone);
        end else
        begin
          v23.V.Put(Bool(True));
          Exit(Num(0).V.Clone);
        end;
      end;
    end;
    function p31(const A:array of ICell):ICell; forward;
    function p32(const A: array of ICell): ICell; { Range }
    var
      v33: ICell;
      v34: ICell;
      v35: ICell;
      v36: ICell;
      tmp37: Integer;
      tmp38: Integer;
    begin
      Result:=nil;
      CheckCount(A,0);
      v33:=Scalar('INTEGER');
      v34:=Scalar('INTEGER');
      v35:=Scalar('INTEGER');
      v36:=Scalar('BITSET');
      v34.V.Put(CastTo(Scalar('INTEGER'),p31([])));
      if ArcBinary('<',v34,Num(0)).V.Truth then begin
        v34.V.Put(Num(0));
      end;
      if ArcBinary('=',H.Lookup('cal.sy'),H.Lookup('cal.range')).V.Truth then begin
        H.Call('cal.GetSy',[]);
        v35.V.Put(CastTo(Scalar('INTEGER'),p31([])));
      end
      else begin
        v35.V.Put(v34);
      end;
      if ArcBinary('>',v35,Num(31)).V.Truth then begin
        v35.V.Put(Num(31));
      end;
      v36.V.Put(Scalar('BITSET'));
      v33.V.Put(v34);
      tmp37 := v35.V.N;
      tmp38 := Num(1).V.N;
      while InLoop(v33,tmp37,tmp38) do begin
        ExCheckpoint;
        Builtin('INCL',[v36,v33]);
        Advance(v33,tmp38);
      end;
      Exit(v36.V.Clone);
    end;
    function p39(const A: array of ICell): ICell; { Set }
    var
      v40: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v40:=Scalar('BITSET');
      if v23.V.Truth then begin
        Exit(Num(0).V.Clone);
      end;
      if ArcBinary('=',H.Lookup('cal.sy'),H.Lookup('cal.rset')).V.Truth then begin
        Exit(Scalar('BITSET').V.Clone);
      end;
      v40.V.Put(p32([]));
      while Bool(ArcUnary('NOT',v23).V.Truth and ArcBinary('=',H.Lookup('cal.sy'),H.Lookup('cal.coma')).V.Truth).V.Truth do begin
        ExCheckpoint;
        H.Call('cal.GetSy',[]);
        v40.V.Put(ArcBinary('+',v40,p32([])));
      end;
      Exit(v40.V.Clone);
    end;
    function p41(const A: array of ICell): ICell; { Factor }
    var
      v42: ICell;
      v43: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v42:=Scalar('WORD');
      v43:=H.NewValue('cal.Mode');
      if v23.V.Truth then begin
        Exit(Num(0).V.Clone);
      end;
      if ArcBinary('=',H.Lookup('cal.sy'),H.Lookup('cal.num')).V.Truth then begin
        v42.V.Put(H.Lookup('cal.val'));
      end
      else
      if ArcBinary('=',H.Lookup('cal.sy'),H.Lookup('cal.lbr')).V.Truth then begin
        H.Call('cal.GetSy',[]);
        v42.V.Put(p31([]));
        if Bool(v23.V.Truth or ArcBinary('#',H.Lookup('cal.sy'),H.Lookup('cal.rbr')).V.Truth).V.Truth then begin
          v23.V.Put(Bool(True));
          Exit(Num(0).V.Clone);
        end;
      end
      else
      if ArcBinary('=',H.Lookup('cal.sy'),H.Lookup('cal.lset')).V.Truth then begin
        v43.V.Put(v1);
        v1.V.Put(H.Lookup('cal.int10'));
        H.Call('cal.GetSy',[]);
        v42.V.Put(p39([]));
        v1.V.Put(v43);
        if Bool(v23.V.Truth or ArcBinary('#',H.Lookup('cal.sy'),H.Lookup('cal.rset')).V.Truth).V.Truth then begin
          v23.V.Put(Bool(True));
          Exit(Num(0).V.Clone);
        end;
      end
      else begin
        v23.V.Put(Bool(True));
        Exit(Num(0).V.Clone);
      end;
      H.Call('cal.GetSy',[]);
      Exit(v42.V.Clone);
    end;
    function p44(const A: array of ICell): ICell; { Term }
    var
      v45: ICell;
      v46: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v45:=Scalar('WORD');
      v46:=H.NewValue('cal.Symbol');
      if v23.V.Truth then begin
        Exit(Num(0).V.Clone);
      end;
      v45.V.Put(p41([]));
      while Bool(ArcUnary('NOT',v23).V.Truth and ArcBinary('IN',H.Lookup('cal.sy'),H.Lookup('cal.mulop')).V.Truth).V.Truth do begin
        ExCheckpoint;
        v46.V.Put(H.Lookup('cal.sy'));
        H.Call('cal.GetSy',[]);
        v45.V.Put(p24([v46,v45,p41([])]));
      end;
      Exit(v45.V.Clone);
    end;
    function p31(const A: array of ICell): ICell; { Sum }
    var
      v47: ICell;
      v48: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v47:=Scalar('WORD');
      v48:=H.NewValue('cal.Symbol');
      if v23.V.Truth then begin
        Exit(Num(0).V.Clone);
      end;
      if ArcBinary('IN',H.Lookup('cal.sy'),H.Lookup('cal.addop')).V.Truth then begin
        if Bool(ArcBinary('=',H.Lookup('cal.sy'),H.Lookup('cal.minus')).V.Truth and ArcBinary('=',v1,H.Lookup('cal.bitset')).V.Truth).V.Truth then begin
          v47.V.Put(AddRange(Scalar('BITSET'),Num(0),Num(31)));
        end
        else begin
          v47.V.Put(Num(0));
        end;
      end
      else begin
        v47.V.Put(p44([]));
      end;
      while Bool(ArcUnary('NOT',v23).V.Truth and ArcBinary('IN',H.Lookup('cal.sy'),H.Lookup('cal.addop')).V.Truth).V.Truth do begin
        ExCheckpoint;
        v48.V.Put(H.Lookup('cal.sy'));
        H.Call('cal.GetSy',[]);
        v47.V.Put(p24([v48,v47,p44([])]));
      end;
      Exit(v47.V.Clone);
    end;
    function p50(const A: array of ICell): ICell; { Kalk }
    var
      v51: ICell;
      v52: ICell;
      v53: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v51:=A[0].V.Clone;
      v52:=A[1];
      v53:=Scalar('WORD');
      H.Call('cal.Input',[v51]);
      H.Call('cal.GetSy',[]);
      v23.V.Put(Bool(False));
      v53.V.Put(p31([]));
      if Bool(v23.V.Truth or ArcBinary('#',H.Lookup('cal.sy'),H.Lookup('cal.eol')).V.Truth).V.Truth then begin
        H.Call('Image.image0',[v52,TextValue(#32#45#32#69#82#82#79#82#83#33)]);
      end
      else begin
        H.Call('Image.image0',[v52,v49.V.Item(v1.V.N),v53]);
      end;
    end;
    function p54(const A: array of ICell): ICell; { Monitor }
    var
      v55: ICell;
      v56: ICell;
      v57: ICell;
      v58: ICell;
      v59: ICell;
      v60: ICell;
      v61: ICell;
      function p62(const A: array of ICell): ICell; { Jump }
      begin
        Result:=nil;
        CheckCount(A,0);
        H.Call('Terminal.SetCrs',[v56,ArcBinary('+',v57,ArcBinary('*',Num(8),CastTo(Scalar('INTEGER'),v1)))]);
      end;
      function p63(const A: array of ICell): ICell; { ToMode }
      var
        v64: ICell;
        v65: ICell;
      begin
        Result:=nil;
        CheckCount(A,1);
        v64:=A[0].V.Clone;
        v65:=Scalar('INTEGER');
        v65.V.Put(H.Call('Terminal.Reverse',[Num(0)]));
        H.Call('Terminal.print',[v55.V.Item(v1.V.N)]);
        v1.V.Put(v64);
        p62([]);
        v65.V.Put(H.Call('Terminal.Reverse',[Num(1)]));
        H.Call('Terminal.print',[v55.V.Item(v1.V.N)]);
        p62([]);
        v65.V.Put(H.Call('Terminal.Reverse',[Num(0)]));
      end;
      function p66(const A: array of ICell): ICell; { SetMode }
      var
        v67: ICell;
      begin
        Result:=nil;
        CheckCount(A,0);
        v67:=Scalar('CHAR');
        p62([]);
        repeat
          ExCheckpoint;
          v67.V.Put(H.Call('Keyboard.ReadKey',[]));
          if Bool(ArcBinary('=',v67,H.Lookup('Keyboard.left')).V.Truth and ArcBinary('#',v1,v60).V.Truth).V.Truth then begin
            p63([H.Call('cal.Mode',[ArcBinary('-',CastTo(Scalar('INTEGER'),v1),Num(1))])]);
          end;
          if Bool(ArcBinary('=',v67,H.Lookup('Keyboard.right')).V.Truth and ArcBinary('#',v1,v61).V.Truth).V.Truth then begin
            p63([H.Call('cal.Mode',[ArcBinary('+',CastTo(Scalar('INTEGER'),v1),Num(1))])]);
          end;
        until ArcBinary('=',v67,H.Lookup('Keyboard.dw')).V.Truth;
        H.Call('Terminal.SetCrs',[v58,v59]);
      end;
      function p68(const A: array of ICell): ICell; { fuck }
      var
        v69: ICell;
        v70: ICell;
        v71: ICell;
        tmp72: Integer;
        tmp73: Integer;
      begin
        Result:=nil;
        CheckCount(A,0);
        v69:=H.NewValue('cal.Mode');
        v70:=ArcVector(Num(0),Num(255),Scalar('CHAR'));
        v71:=ArcVector(Num(0),Num(255),Scalar('CHAR'));
        H.Call('Terminal.Home',[]);
        H.Call('Terminal.Clear',[]);
        H.Call('Terminal.print',[TextValue(#32#32#32#32#32#32#32#32#32#32#32#32#32#32#75#32#65#32#76#32#75#32#85#32#76#32#65#32#84#32#79#32#82)]);
        H.Call('Terminal.SetCrs',[v56,v57]);
        v69.V.Put(v60);
        tmp72 := v61.V.N;
        tmp73 := Num(1).V.N;
        while InLoop(v69,tmp72,tmp73) do begin
          ExCheckpoint;
          H.Call('Terminal.print',[TextValue(#37#45#56#115),v55.V.Item(v69.V.N)]);
          Advance(v69,tmp73);
        end;
        v1.V.Put(H.Lookup('cal.int10'));
        p62([]);
        p63([v1]);
        H.Call('Terminal.SetCrs',[v58,ArcBinary('-',v59,Num(2))]);
        H.Call('Terminal.print',[TextValue(#62#62)]);
        while True do begin
          ExCheckpoint;
          repeat
            ExCheckpoint;
          until ArcBinary('#',H.Call('Keyboard.PeekKey',[]),H.Lookup('Keyboard.empty')).V.Truth;
          H.Call('Terminal.ClearLine',[]);
          if ArcBinary('=',H.Call('Keyboard.PeekKey',[]),H.Lookup('Keyboard.up')).V.Truth then begin
            p66([]);
          end;
          H.Call('Edit.ReadString',[TextValue(''),v70]);
          p50([v70,v71]);
          H.Call('Terminal.print',[v71]);
          H.Call('Terminal.SetCrs',[v58,v59]);
        end;
      end;
    begin
      Result:=nil;
      CheckCount(A,0);
      v55:=ArcVector(Num(0),H.Lookup('cal.HIGH.Mode'),ArcVector(Num(0),Num(7),Scalar('CHAR')));
      v56:=Num(2);
      v57:=Num(0);
      v58:=Num(4);
      v59:=Num(2);
      v60:=H.Lookup('cal.int2');
      v61:=H.Lookup('cal.bitset');
      v55.V.Item(H.Lookup('cal.int2').V.N).V.Put(TextValue(#105#110#116#50));
      v55.V.Item(H.Lookup('cal.int8').V.N).V.Put(TextValue(#105#110#116#56));
      v55.V.Item(H.Lookup('cal.int10').V.N).V.Put(TextValue(#105#110#116#49#48));
      v55.V.Item(H.Lookup('cal.int16').V.N).V.Put(TextValue(#105#110#116#49#54));
      v55.V.Item(H.Lookup('cal.real').V.N).V.Put(TextValue(#114#101#97#108));
      v55.V.Item(H.Lookup('cal.bitset').V.N).V.Put(TextValue(#98#105#116#115#101#116));
    end;
  begin
    Result:=nil;
    v1:=H.NewValue('cal.Mode');
    p5([]);
    v23:=Scalar('BOOLEAN');
    v49:=ArcVector(Num(0),H.Lookup('cal.HIGH.Mode'),ArcVector(Num(0),Num(7),Scalar('CHAR')));
    p54([]);
    v49.V.Item(H.Lookup('cal.int2').V.N).V.Put(TextValue(#32#61#32#37#105));
    v49.V.Item(H.Lookup('cal.int10').V.N).V.Put(TextValue(#32#61#32#37#100));
    v49.V.Item(H.Lookup('cal.int8').V.N).V.Put(TextValue(#32#61#32#37#98));
    v49.V.Item(H.Lookup('cal.int16').V.N).V.Put(TextValue(#32#61#32#37#104));
    v49.V.Item(H.Lookup('cal.real').V.N).V.Put(TextValue(#32#61#32#37#102));
    v49.V.Item(H.Lookup('cal.bitset').V.N).V.Put(TextValue(#32#61#32#37#123#125));
    H.Call('cal.fuck',[]);
    if Entry='Mode?' then Exit(p2(Args));
    if Entry='Mode!' then Exit(p3(Args));
    if Entry='Scan' then Exit(p5(Args));
    if Entry='Binar' then Exit(p24(Args));
    if Entry='Sum' then Exit(p31(Args));
    if Entry='Range' then Exit(p32(Args));
    if Entry='Set' then Exit(p39(Args));
    if Entry='Factor' then Exit(p41(Args));
    if Entry='Term' then Exit(p44(Args));
    if Entry='Kalk' then Exit(p50(Args));
    if Entry='Monitor' then Exit(p54(Args));
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['Edit.ReadString']);
  H.Require(['Image.PeekNum']);
  H.Require(['Image.PeekReal']);
  H.Require(['Image.image0']);
  H.Require(['Keyboard.PeekKey']);
  H.Require(['Keyboard.ReadKey']);
  H.Require(['Keyboard.dw']);
  H.Require(['Keyboard.empty']);
  H.Require(['Keyboard.left']);
  H.Require(['Keyboard.right']);
  H.Require(['Keyboard.up']);
  H.Require(['Terminal.Clear']);
  H.Require(['Terminal.ClearLine']);
  H.Require(['Terminal.Home']);
  H.Require(['Terminal.Reverse']);
  H.Require(['Terminal.SetCrs']);
  H.Require(['Terminal.print']);
  H.Require(['cal.FLOAT']);
  H.Require(['cal.GetSy']);
  H.Require(['cal.HIGH.Mode']);
  H.Require(['cal.Input']);
  H.Require(['cal.Mode']);
  H.Require(['cal.Symbol']);
  H.Require(['cal.TRUNC']);
  H.Require(['cal.addop']);
  H.Require(['cal.bitset']);
  H.Require(['cal.coma']);
  H.Require(['cal.div']);
  H.Require(['cal.eol']);
  H.Require(['cal.fuck']);
  H.Require(['cal.int10']);
  H.Require(['cal.int16']);
  H.Require(['cal.int2']);
  H.Require(['cal.int8']);
  H.Require(['cal.lbr']);
  H.Require(['cal.lset']);
  H.Require(['cal.minus']);
  H.Require(['cal.mod']);
  H.Require(['cal.mul']);
  H.Require(['cal.mulop']);
  H.Require(['cal.num']);
  H.Require(['cal.plus']);
  H.Require(['cal.range']);
  H.Require(['cal.rbr']);
  H.Require(['cal.real']);
  H.Require(['cal.rset']);
  H.Require(['cal.sy']);
  H.Require(['cal.val']);
  Result:=Main([]);
end;
end.

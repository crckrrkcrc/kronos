unit ExProgramdt;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H: TImports): Integer;
implementation
uses ExKronos;
function Run(H: TImports): Integer;
  function Main(const A: array of ICell): ICell; { dt }
  var
    v1: ICell; { time_format }
    v2: ICell; { Margin }
    v3: ICell; { Line }
    v4: ICell; { time }
    v5: ICell; { p_mon }
    v6: ICell; { p_day }
    v7: ICell; { p_hour }
    v8: ICell; { p_min }
    v9: ICell; { p_sec }
    v10: ICell; { p_year }
    v11: ICell; { poss }
    v12: ICell; { monthes }
    v13: ICell; { days }
    v14: ICell; { Mon }
    v15: ICell; { Year }
    v16: ICell; { Hour }
    v17: ICell; { Min }
    v18: ICell; { Sec }
    v19: ICell; { Day }
    v55: ICell; { SYNTAX }
    v57: ICell; { stime }
    v58: ICell; { x }
    function proc20(const A: array of ICell): ICell; { AppTime }
    var
      v21: ICell; { s }
      v22: ICell; { time }
      v23: ICell; { st }
    begin
      Result := nil;
      CheckCount(A,2);
      v21 := A[0];
      v22 := A[1].V.Clone;
      v23 := Scalar('INTEGER');
      H.Call('Time.unpack',[v22,v15,v14,v19,v16,v17,v18]);
      v23.V.Put(Binary('DIV',H.Call('Time.sys_time',[H.Lookup('Time.sec')]),Num(60)));
      H.Call('Strings.print',[v21,v1,v13.V.Item(H.Call('Time.day',[v22]).V.N),v12.V.Item(v14.V.N),v19,v16,v17,v18,v15,Binary('DIV',v23,Num(60)),Binary('MOD',v23,Num(60))]);
    end;
    function proc24(const A: array of ICell): ICell; { wr_time }
    var
      v25: ICell; { tt }
      v26: ICell; { bump }
    begin
      Result := nil;
      CheckCount(A,1);
      v25 := A[0].V.Clone;
      v26 := Vector(Num(80).V.N+1-(Num(0).V.N),Scalar('CHAR'),Num(0).V.N);
      proc20([v26,v4]);
      if Bool(v25.V.Truth or H.Call('StdIO.is_tty',[H.Lookup('StdIO.out')]).V.Truth).V.Truth then begin
        H.Call('Terminal.set_pos',[v3,v2]);
        H.Call('Terminal.set_reverse',[Num(1)]);
        H.Call('Terminal.WriteString',[v26]);
        H.Call('Terminal.set_reverse',[Num(0)]);
        H.Call('Terminal.erase_line',[Num(0)]);
      end
      else begin
        H.Call('StdIO.print',[TextValue(#37#46#42#99#37#115#92#110),v2,TextValue(#32),v26]);
      end;
    end;
    function proc27(const A: array of ICell): ICell; { write_time }
    var
      v28: ICell; { tim }
    begin
      Result := nil;
      CheckCount(A,1);
      v28 := A[0].V.Clone;
      v4.V.Put(v28);
      proc24([Bool(False)]);
    end;
    function proc29(const A: array of ICell): ICell; { edit_time }
    var
      v30: ICell; { tm }
      v31: ICell; { pos }
      v37: ICell; { digits }
      v38: ICell; { ch }
      tmp54: ICell;
      function proc32(const A: array of ICell): ICell; { max_day }
      var
        v33: ICell; { Mon }
        v34: ICell; { Year }
      begin
        Result := nil;
        CheckCount(A,2);
        v33 := A[0].V.Clone;
        v34 := A[1].V.Clone;
        Builtin('ASSERT',[Binary('IN',v33,AddRange(Scalar('BITSET'),Num(1),Num(12)))]);
        if Bool(Bool(Binary('=',v33,Num(2)).V.Truth and Binary('=',Binary('MOD',v34,Num(4)),Num(0)).V.Truth).V.Truth and Bool(Binary('#',Binary('MOD',v34,Num(100)),Num(0)).V.Truth or Binary('=',Binary('MOD',v34,Num(400)),Num(0)).V.Truth).V.Truth).V.Truth then begin
          Exit(Num(29).V.Clone);
        end
        else
        if Binary('=',v33,Num(2)).V.Truth then begin
          Exit(Num(28).V.Clone);
        end
        else
        if Binary('IN',v33,AddRange(AddRange(AddRange(AddRange(AddRange(AddRange(AddRange(Scalar('BITSET'),Num(1),nil),Num(3),nil),Num(5),nil),Num(7),nil),Num(8),nil),Num(10),nil),Num(12),nil)).V.Truth then begin
          Exit(Num(31).V.Clone);
        end
        else begin
          Exit(Num(30).V.Clone);
        end;
      end;
      function proc35(const A: array of ICell): ICell; { sync_time }
      begin
        Result := nil;
        CheckCount(A,0);
        if Binary('>',v19,proc32([v14,v15])).V.Truth then begin
          v19.V.Put(proc32([v14,v15]));
        end;
        v4.V.Put(H.Call('Time.pack',[v15,v14,v19,v16,v17,v18]));
        proc24([Bool(True)]);
      end;
      function proc36(const A: array of ICell): ICell; { sync }
      begin
        Result := nil;
        CheckCount(A,0);
        H.Call('Terminal.set_pos',[v3,v11.V.Item(v31.V.N)]);
      end;
      function proc39(const A: array of ICell): ICell; { edit2 }
      var
        v40: ICell; { val }
        v41: ICell; { l }
        v42: ICell; { h }
        v43: ICell; { d }
        v44: ICell; { p }
        tmp47: ICell;
        function proc45(const A: array of ICell): ICell; { check }
        var
          v46: ICell; { i }
        begin
          Result := nil;
          CheckCount(A,0);
          v46 := Scalar('INTEGER');
          v46.V.Put(Binary('+',Binary('*',v43.V.Item(Num(0).V.N),Num(10)),v43.V.Item(Num(1).V.N)));
          Exit(Bool(Binary('>=',v46,v41).V.Truth and Binary('<=',v46,v42).V.Truth).V.Clone);
        end;
      begin
        Result := nil;
        CheckCount(A,3);
        v40 := A[0];
        v41 := A[1].V.Clone;
        v42 := A[2].V.Clone;
        v43 := Vector(Num(3).V.N+1-(Num(0).V.N),Scalar('INTEGER'),Num(0).V.N);
        v44 := Scalar('INTEGER');
        v44.V.Put(Num(0));
        v40.V.Put(Binary('MOD',v40,Num(100)));
        v43.V.Item(Num(0).V.N).V.Put(Binary('DIV',v40,Num(10)));
        v43.V.Item(Num(1).V.N).V.Put(Binary('MOD',v40,Num(10)));
        H.Call('Terminal.set_reverse',[Num(1)]);
        while True do begin
          ExCheckpoint;
          H.Call('Keyboard.read',[v38]);
          tmp47 := v38.V.Clone;
          if Matches(tmp47,H.Lookup('Keyboard.right'),nil) then begin
            if Binary('>',v44,Num(0)).V.Truth then begin
              Break;
            end;
            H.Call('Terminal.right',[Num(1)]);
            v44.V.Put(Num(1));
          end else
          if Matches(tmp47,H.Lookup('Keyboard.left'),nil) then begin
            if Binary('=',v44,Num(0)).V.Truth then begin
              Break;
            end;
            H.Call('Terminal.left',[Num(1)]);
            v44.V.Put(Num(0));
          end else
          if Matches(tmp47,H.Lookup('Keyboard.up'),nil) or Matches(tmp47,TextValue(#43),nil) then begin
            repeat
              ExCheckpoint;
              v43.V.Item(v44.V.N).V.Put(Binary('MOD',Binary('+',v43.V.Item(v44.V.N),Num(1)),Num(10)));
            until proc45([]).V.Truth;
            H.Call('Terminal.Write',[v37.V.Item(Builtin('ORD',[v43.V.Item(v44.V.N)]).V.N)]);
            H.Call('Terminal.left',[Num(1)]);
          end else
          if Matches(tmp47,H.Lookup('Keyboard.dw'),nil) or Matches(tmp47,TextValue(#45),nil) then begin
            repeat
              ExCheckpoint;
              v43.V.Item(v44.V.N).V.Put(Binary('MOD',Binary('+',v43.V.Item(v44.V.N),Num(9)),Num(10)));
            until proc45([]).V.Truth;
            H.Call('Terminal.Write',[v37.V.Item(Builtin('ORD',[v43.V.Item(v44.V.N)]).V.N)]);
            H.Call('Terminal.left',[Num(1)]);
          end else
          if Matches(tmp47,H.Lookup('Keyboard.cr'),nil) or Matches(tmp47,Character(27),nil) then begin
            Break;
          end else
          begin
          end;
        end;
        H.Call('Terminal.set_reverse',[Num(0)]);
        v40.V.Put(Binary('+',Binary('*',v43.V.Item(Num(0).V.N),Num(10)),v43.V.Item(Num(1).V.N)));
      end;
      function proc48(const A: array of ICell): ICell; { edit_dig }
      var
        v49: ICell; { val }
        v50: ICell; { l }
        v51: ICell; { h }
        v52: ICell; { old }
        v53: ICell; { D }
      begin
        Result := nil;
        CheckCount(A,3);
        v49 := A[0];
        v50 := A[1].V.Clone;
        v51 := A[2].V.Clone;
        v52 := Scalar('INTEGER');
        v53 := Scalar('INTEGER');
        v53.V.Put(Binary('-',v51,v50));
        while True do begin
          ExCheckpoint;
          H.Call('Keyboard.read',[v38]);
          if Bool(Binary('=',v38,TextValue(#43)).V.Truth or Binary('=',v38,H.Lookup('Keyboard.up')).V.Truth).V.Truth then begin
            v49.V.Put(Binary('+',v50,Binary('MOD',Binary('+',Binary('-',v49,v50),Num(1)),Binary('+',v53,Num(1)))));
            proc35([]);
            proc36([]);
          end
          else
          if Bool(Binary('=',v38,TextValue(#45)).V.Truth or Binary('=',v38,H.Lookup('Keyboard.dw')).V.Truth).V.Truth then begin
            v49.V.Put(Binary('+',v50,Binary('MOD',Binary('+',Binary('-',v49,v50),v53),Binary('+',v53,Num(1)))));
            proc35([]);
            proc36([]);
          end
          else
          if Bool(Bool(Bool(Binary('=',v38,Character(27)).V.Truth or Binary('=',v38,H.Lookup('Keyboard.cr')).V.Truth).V.Truth or Binary('=',v38,H.Lookup('Keyboard.left')).V.Truth).V.Truth or Binary('=',v38,H.Lookup('Keyboard.right')).V.Truth).V.Truth then begin
            Break;
          end;
        end;
      end;
    begin
      Result := nil;
      CheckCount(A,1);
      v30 := A[0];
      v31 := Scalar('INTEGER');
      v37 := ArrayValue(Scalar('CHAR'),[TextValue(#48),TextValue(#49),TextValue(#50),TextValue(#51),TextValue(#52),TextValue(#53),TextValue(#54),TextValue(#55),TextValue(#56),TextValue(#57)]);
      v38 := Scalar('CHAR');
      v4.V.Put(v30);
      proc24([Bool(True)]);
      v31.V.Put(v5);
      proc36([]);
      while True do begin
        ExCheckpoint;
        tmp54 := v31.V.Clone;
        if Matches(tmp54,v5,nil) then begin
          proc48([v14,Num(1),Num(12)]);
        end else
        if Matches(tmp54,v6,nil) then begin
          proc48([v19,Num(1),proc32([v14,v15])]);
        end else
        if Matches(tmp54,v7,nil) then begin
          proc39([v16,Num(0),Num(23)]);
        end else
        if Matches(tmp54,v8,nil) then begin
          proc39([v17,Num(0),Num(59)]);
        end else
        if Matches(tmp54,v9,nil) then begin
          proc39([v18,Num(0),Num(59)]);
        end else
        if Matches(tmp54,v10,nil) then begin
          proc48([v15,Num(1986),Num(2017)]);
        end else
        raise EMxFault.Create('CASE range');
        if Binary('=',v38,H.Lookup('Keyboard.left')).V.Truth then begin
          v31.V.Put(Binary('MOD',Binary('+',v31,Num(5)),Num(6)));
          proc36([]);
        end
        else
        if Binary('=',v38,H.Lookup('Keyboard.right')).V.Truth then begin
          v31.V.Put(Binary('MOD',Binary('+',v31,Num(1)),Num(6)));
          proc36([]);
        end
        else
        if Bool(Binary('=',v38,H.Lookup('Keyboard.cr')).V.Truth or Binary('=',v38,Character(27)).V.Truth).V.Truth then begin
          Break;
        end;
      end;
      proc35([]);
      v30.V.Put(v4);
      Exit(Binary('#',v38,Character(27)).V.Clone);
    end;
    function proc56(const A: array of ICell): ICell; { usage }
    begin
      Result := nil;
      CheckCount(A,0);
      H.Call('StdIO.print',[TextValue(#32#32#34#100#116#34#32#32#100#65#84#69#32#38#32#116#73#77#69#32#115#101#114#118#105#99#101#32#117#116#105#108#105#116#121#32#112#114#111#103#114#97#109#32#118#49#46#52#46#49#46#32#40#99#41#32#75#82#79#78#79#83#92#110)]);
      H.Call('StdIO.print',[TextValue(#117#115#97#103#101#58#92#110#32#32#32#100#116#32#32#32#32#32#32#45#45#32#115#104#111#119#32#99#117#114#114#101#110#116#32#116#105#109#101#92#110#32#32#32#100#116#32#45#104#32#32#32#45#45#32#104#101#108#112#92#110#32#32#32#100#116#32#45#35#32#32#32#45#45#32#118#101#114#115#105#111#110#92#110#32#32#32#100#116#32#45#99#32#32#32#45#45#32#116#105#109#101#114#32#40#98#114#101#97#107#115#32#98#121#32#97#110#121#32#107#101#121#32#104#105#116#41#92#110#32#32#32#100#116#32#45#101#32#32#32#45#45#32#101#100#105#116#32#115#121#115#116#101#109#32#116#105#109#101#92#110#32#32#32#100#116#32#84#73#77#69#32#45#45#32#115#101#116#32#116#105#109#101#32#115#112#101#99#105#102#105#101#100#32#98#121#32#115#116#114#105#110#103#32#84#73#77#69#92#110#92#110)]);
      H.Call('StdIO.print',[v55]);
      H.Call('StdIO.print',[TextValue(#45#101#32#107#101#121#115#58#92#110#32#32#32#40#117#112#44#34#43#34#41#32#47#32#40#100#111#119#110#44#34#45#34#41#32#45#45#32#105#110#99#114#101#109#101#110#116#47#100#101#99#114#101#109#101#110#116#92#110#32#32#32#108#101#102#116#44#32#114#105#103#104#116#32#45#45#32#109#111#118#105#101#115#92#110#32#32#32#99#114#32#32#32#32#32#32#32#32#32#32#45#45#32#101#120#105#116#32#97#110#100#32#115#101#116#32#116#105#109#101#92#110#32#32#32#101#115#99#97#112#101#32#32#32#32#32#32#45#45#32#99#97#110#99#101#108#92#110)]);
      H.Call('StdIO.print',[TextValue(#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#32#72#97#100#121#44#32#78#111#118#32#50#51#32#57#48#46#92#110)]);
    end;
  begin
    Result := nil;
    v1 := TextValue(#32#37#51#46#51#115#32#32#37#51#46#51#115#32#37#48#50#100#32#32#37#48#50#100#58#37#48#50#100#46#37#48#50#100#32#32#37#48#52#100#46#32#91#37#100#58#37#48#50#100#93);
    v2 := Num(20);
    v3 := Scalar('INTEGER');
    v4 := Scalar('INTEGER');
    v5 := Num(0);
    v6 := Num(1);
    v7 := Num(2);
    v8 := Num(3);
    v9 := Num(4);
    v10 := Num(5);
    v11 := ArrayValue(Scalar('INTEGER'),[Binary('+',v2,Num(6)),Binary('+',v2,Num(10)),Binary('+',v2,Num(14)),Binary('+',v2,Num(17)),Binary('+',v2,Num(20)),Binary('+',v2,Num(24))]);
    v12 := Vector(Num(12).V.N+1-(Num(1).V.N),Vector(Num(3).V.N+1-(Num(0).V.N),Scalar('CHAR'),Num(0).V.N),Num(1).V.N);
    v13 := Vector(Num(7).V.N+1-(Num(1).V.N),Vector(Num(3).V.N+1-(Num(0).V.N),Scalar('CHAR'),Num(0).V.N),Num(1).V.N);
    v14 := Scalar('INTEGER');
    v15 := Scalar('INTEGER');
    v16 := Scalar('INTEGER');
    v17 := Scalar('INTEGER');
    v18 := Scalar('INTEGER');
    v19 := Scalar('INTEGER');
    v55 := TextValue(#115#121#110#116#97#120#32#111#102#32#115#116#114#105#110#103#32#84#73#77#69#58#92#110#32#32#32#84#73#77#69#32#58#58#61#32#32#32#91#68#68#47#77#78#47#91#49#57#93#89#89#44#93#91#72#72#58#77#77#91#46#83#83#93#93#92#110#32#32#32#32#32#32#32#32#32#32#32#32#124#32#91#91#49#57#93#89#89#35#68#68#35#77#77#44#93#91#72#72#58#77#77#91#46#83#83#93#93#92#110#32#32#32#105#102#32#100#97#116#101#32#105#115#32#111#109#109#105#116#101#100#32#100#101#102#97#117#108#116#32#105#115#32#84#79#68#65#89#92#110#32#32#32#105#102#32#72#72#58#77#77#46#83#83#32#105#115#32#111#109#109#105#116#101#100#32#100#101#102#97#117#108#116#32#105#115#32#48#48#58#48#48#46#48#48#92#110#92#110);
    v57 := Scalar('INTEGER');
    v58 := Scalar('CHAR');
    H.Call('Terminal.nop',[]);
    v3.V.Put(Binary('-',H.Lookup('Terminal.state').V.Deref.V.Field('lines'),Num(1)));
    v12.V.Item(Num(1).V.N).V.Put(TextValue(#74#97#110));
    v12.V.Item(Num(2).V.N).V.Put(TextValue(#70#101#98));
    v12.V.Item(Num(3).V.N).V.Put(TextValue(#77#97#114));
    v12.V.Item(Num(4).V.N).V.Put(TextValue(#65#112#114));
    v12.V.Item(Num(5).V.N).V.Put(TextValue(#77#97#121));
    v12.V.Item(Num(6).V.N).V.Put(TextValue(#74#117#110));
    v12.V.Item(Num(7).V.N).V.Put(TextValue(#74#117#108));
    v12.V.Item(Num(8).V.N).V.Put(TextValue(#65#117#103));
    v12.V.Item(Num(9).V.N).V.Put(TextValue(#83#101#112));
    v12.V.Item(Num(10).V.N).V.Put(TextValue(#79#99#116));
    v12.V.Item(Num(11).V.N).V.Put(TextValue(#78#111#118));
    v12.V.Item(Num(12).V.N).V.Put(TextValue(#68#101#99));
    v13.V.Item(Num(1).V.N).V.Put(TextValue(#77#111#110));
    v13.V.Item(Num(2).V.N).V.Put(TextValue(#84#117#101));
    v13.V.Item(Num(3).V.N).V.Put(TextValue(#87#101#100));
    v13.V.Item(Num(4).V.N).V.Put(TextValue(#84#104#117));
    v13.V.Item(Num(5).V.N).V.Put(TextValue(#70#114#105));
    v13.V.Item(Num(6).V.N).V.Put(TextValue(#83#97#116));
    v13.V.Item(Num(7).V.N).V.Put(TextValue(#83#117#110));
    if H.Call('tskArgs.flag',[TextValue(#45),TextValue(#104)]).V.Truth then begin
      proc56([]);
      Builtin('HALT',[]);
    end;
    if H.Call('tskArgs.flag',[TextValue(#45),TextValue(#35)]).V.Truth then begin
      H.Call('StdIO.print',[TextValue(#32#32#100#116#32#118#49#46#54#46#48#32#47#50#53#45#65#112#114#45#57#49#47#32#40#99#41#32#75#82#79#78#79#83#92#110)]);
      Builtin('HALT',[]);
    end;
    v57.V.Put(H.Call('Time.time',[]));
    if H.Call('tskArgs.flag',[TextValue(#45),TextValue(#101)]).V.Truth then begin
      H.Call('Terminal.reset',[]);
      if proc29([v57]).V.Truth then begin
        H.Call('Time.set_time',[v57]);
      end;
    end
    else
    if H.Call('tskArgs.flag',[TextValue(#45),TextValue(#99)]).V.Truth then begin
      H.Call('Terminal.set_cursor',[Num(0)]);
      repeat
        ExCheckpoint;
        H.Call('Time.delay',[Num(1000),H.Lookup('Time.milisec')]);
        v57.V.Put(H.Call('Time.time',[]));
        proc27([v57]);
      until Binary('>',H.Call('Keyboard.ready',[]),Num(0)).V.Truth;
      H.Call('Keyboard.read',[v58]);
      H.Call('Terminal.set_cursor',[Num(1)]);
    end
    else
    if Binary('>=',Builtin('HIGH',[H.Lookup('tskArgs.words')]),Num(0)).V.Truth then begin
      if Binary('>=',Builtin('HIGH',[H.Lookup('tskArgs.words')]),Num(1)).V.Truth then begin
        H.Call('tskArgs.pack_words',[Num(0),Num(1)]);
      end;
      H.Call('Time.scan_date',[v57,H.Lookup('tskArgs.words').V.Item(Num(0).V.N),Bool(False)]);
      if Binary('<',v57,Num(0)).V.Truth then begin
        H.Call('StdIO.print',[TextValue(#42#42#42#32#105#108#108#101#103#97#108#32#116#105#109#101#47#100#97#116#101#32#115#112#101#99#105#102#105#99#97#116#105#111#110#32#34#37#46#51#50#115#34#32#42#42#42#92#110#92#110),H.Lookup('tskArgs.words').V.Item(Num(0).V.N)]);
        H.Call('StdIO.print',[v55]);
        Builtin('HALT',[]);
      end;
      H.Call('Time.set_time',[v57]);
      proc27([v57]);
    end
    else begin
      proc27([v57]);
    end;
    H.Call('Terminal.WriteLn',[]);
  end;
begin
  Result := 0;
  try
    if H=nil then raise EMxFault.Create('Missing import provider');
    H.Require(['Keyboard.cr','Keyboard.dw','Keyboard.left','Keyboard.read','Keyboard.ready','Keyboard.right','Keyboard.up','StdIO.is_tty','StdIO.out','StdIO.print','Strings.print','Terminal.Write','Terminal.WriteLn','Terminal.WriteString','Terminal.erase_line','Terminal.left','Terminal.nop','Terminal.reset','Terminal.right','Terminal.set_cursor','Terminal.set_pos','Terminal.set_reverse','Terminal.state','Time.day','Time.delay','Time.milisec','Time.pack','Time.scan_date','Time.sec','Time.set_time','Time.sys_time','Time.time','Time.unpack','tskArgs.flag','tskArgs.pack_words','tskArgs.words']);
    Main([]);
  except
    on E: EMxHalt do Result := E.Status;
  end;
end;
end.

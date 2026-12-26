unit adaLex;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
implementation
uses ExArchive,ExKronos;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { adaLex }
  var
    v1: ICell;
    v2: ICell;
    v3: ICell;
    v4: ICell;
    v5: ICell;
    v6: ICell;
    v7: ICell;
    v8: ICell;
    function p9(const A: array of ICell): ICell; { get_ch }
    begin
      Result:=nil;
      CheckCount(A,0);
      v1.V.Put(v2);
      v3.V.Put(H.Lookup('adaInp.ch_pos'));
      v2.V.Put(H.Call('adaInp.get_ch',[]));
    end;
    function p10(const A: array of ICell): ICell; { error_cnt }
    begin
      Result:=nil;
      CheckCount(A,0);
      Exit(v8.V.Clone);
    end;
    function p11(const A: array of ICell): ICell; { put_errors }
    var
      v12: ICell;
      v13: ICell;
      v14: ICell;
      v15: ICell;
      v17: ICell;
      v18: ICell;
      v19: ICell;
      v20: ICell;
      v21: ICell;
      tmp22: Integer;
      tmp23: Integer;
      function p16(const A: array of ICell): ICell; { get_txt }
      begin
        Result:=nil;
        CheckCount(A,0);
        p9([]);
        Builtin('INC',[v15]);
        v13.V.Put(v3);
        v14.V.Put(Num(0));
        while Bool(ArcBinary('#',v1,H.Lookup('ASCII.LF')).V.Truth and ArcBinary('#',v1,H.Lookup('adaInp.eof')).V.Truth).V.Truth do begin
          ExCheckpoint;
          if ArcBinary('<',v14,Builtin('HIGH',[v12])).V.Truth then begin
            v12.V.Item(v14.V.N).V.Put(v1);
            Builtin('INC',[v14]);
          end;
          p9([]);
        end;
        v12.V.Item(v14.V.N).V.Put(Character(0));
      end;
    begin
      Result:=nil;
      CheckCount(A,0);
      v12:=ArcVector(Num(0),Num(79),Scalar('CHAR'));
      v13:=Scalar('INTEGER');
      v14:=Scalar('INTEGER');
      v15:=Scalar('INTEGER');
      v17:=ArcRecord(['pos','txt'],[Scalar('INTEGER'),ArcVector(Num(0),Num(79),Scalar('CHAR'))]);
      v18:=ArcVector(Num(0),Num(79),Scalar('CHAR'));
      v19:=Scalar('INTEGER');
      v20:=Scalar('INTEGER');
      v21:=Scalar('INTEGER');
      if ArcBinary('=',v8,Num(0)).V.Truth then begin
        Exit;
      end;
      v19.V.Put(Num(0));
      while ArcBinary('<',v19,ArcBinary('-',v8,Num(1))).V.Truth do begin
        ExCheckpoint;
        if ArcBinary('<',v7.V.Item(ArcBinary('+',v19,Num(1)).V.N).V.Field('pos'),v7.V.Item(v19.V.N).V.Field('pos')).V.Truth then begin
          v17.V.Put(v7.V.Item(ArcBinary('+',v19,Num(1)).V.N));
          v7.V.Item(ArcBinary('+',v19,Num(1)).V.N).V.Put(v7.V.Item(v19.V.N));
          v7.V.Item(v19.V.N).V.Put(v17);
          if ArcBinary('>',v19,Num(0)).V.Truth then begin
            Builtin('DEC',[v19]);
          end;
        end
        else begin
          Builtin('INC',[v19]);
        end;
      end;
      H.Call('adaInp.set_pos',[Num(0)]);
      p9([]);
      v15.V.Put(ArcUnary('-',Num(1)));
      v19.V.Put(Num(0));
      repeat
        ExCheckpoint;
        repeat
          ExCheckpoint;
          p16([]);
        until Bool(ArcBinary('<=',v7.V.Item(v19.V.N).V.Field('pos'),ArcBinary('+',v13,v14)).V.Truth or ArcBinary('=',v1,H.Lookup('adaInp.eof')).V.Truth).V.Truth;
        v20.V.Put(Num(0));
        tmp22 := Builtin('HIGH',[v18]).V.N;
        tmp23 := Num(1).V.N;
        while InLoop(v20,tmp22,tmp23) do begin
          ExCheckpoint;
          v18.V.Item(v20.V.N).V.Put(TextValue(#45));
          Advance(v20,tmp23);
        end;
        v18.V.Item(Builtin('HIGH',[v18]).V.N).V.Put(Character(0));
        while Bool(ArcBinary('<',v19,v8).V.Truth and Bool(ArcBinary('<=',v7.V.Item(v19.V.N).V.Field('pos'),ArcBinary('+',v13,v14)).V.Truth or ArcBinary('=',v1,H.Lookup('adaInp.eof')).V.Truth).V.Truth).V.Truth do begin
          ExCheckpoint;
          v21.V.Put(ArcBinary('-',v7.V.Item(v19.V.N).V.Field('pos'),v13));
          H.Call('Terminal.print',[TextValue(#91#37#53#100#58#37#51#36#100#32#93#32#37#115#46#92#110),v15,v21,v7.V.Item(v19.V.N).V.Field('txt')]);
          if ArcBinary('<',v21,Builtin('HIGH',[v18])).V.Truth then begin
            v18.V.Item(v21.V.N).V.Put(TextValue(#94));
          end;
          Builtin('INC',[v19]);
        end;
        H.Call('Terminal.print',[TextValue(#37#115#92#110#37#115#92#110),v12,v18]);
      until Bool(ArcBinary('=',v19,v8).V.Truth or ArcBinary('=',v1,H.Lookup('adaInp.eof')).V.Truth).V.Truth;
      v8.V.Put(Num(0));
    end;
    function p24(const A: array of ICell): ICell; { halt }
    begin
      Result:=nil;
      CheckCount(A,0);
      p11([]);
      H.Call('Terminal.print',[TextValue(#42#42#42#42#42#32#67#111#109#112#105#108#97#116#105#111#110#32#97#98#111#114#116#101#100#32#42#42#42#42#42#92#110)]);
      Builtin('HALT',[Num(1)]);
    end;
    function p25(const A: array of ICell): ICell; { error }
    var
      v26: ICell;
      v27: ICell;
      v28: ICell;
      v29: ICell;
      v30: ICell;
      v31: ICell;
      v32: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v26:=A[0].V.Clone;
      v27:=A[1].V.Clone;
      v28:=A[2];
      v29:=Scalar('INTEGER');
      v30:=Scalar('INTEGER');
      v31:=ArcVector(Num(0),Num(255),Scalar('CHAR'));
      v32:=Scalar('BOOLEAN');
      if ArcBinary('>',v8,Builtin('HIGH',[v7])).V.Truth then begin
        p24([]);
      end;
      v29.V.Put(Num(0));
      v30.V.Put(Num(0));
      v32.V.Put(Bool(False));
      while Bool(ArcBinary('<=',v29,Builtin('HIGH',[v27])).V.Truth and ArcBinary('#',v27.V.Item(v29.V.N),Character(0)).V.Truth).V.Truth do begin
        ExCheckpoint;
        if ArcBinary('<',v30,Builtin('HIGH',[v31])).V.Truth then begin
          if Bool(Bool(ArcBinary('=',v27.V.Item(v29.V.N),TextValue(#37)).V.Truth and ArcBinary('<',v29,Builtin('HIGH',[v27])).V.Truth).V.Truth and ArcBinary('=',v27.V.Item(ArcBinary('+',v29,Num(1)).V.N),TextValue(#46)).V.Truth).V.Truth then begin
            Builtin('INC',[v29]);
            v32.V.Put(Bool(True));
          end
          else begin
            v31.V.Item(v30.V.N).V.Put(v27.V.Item(v29.V.N));
            Builtin('INC',[v30]);
          end;
        end;
        Builtin('INC',[v29]);
      end;
      v31.V.Item(v30.V.N).V.Put(Character(0));
      v7.V.Item(v8.V.N).V.Field('pos').V.Put(v26);
      H.Call('Image.image0',[v7.V.Item(v8.V.N).V.Field('txt'),v31,v28]);
      Builtin('INC',[v8]);
      if v32.V.Truth then begin
        p24([]);
      end;
    end;
    function p33(const A: array of ICell): ICell; { get_ident }
    var
      v34: ICell;
      v35: ICell;
      v36: ICell;
      v37: ICell;
      v38: ICell;
      tmp39: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v34:=Scalar('BOOLEAN');
      v35:=Scalar('BOOLEAN');
      v36:=Scalar('CHAR');
      v37:=Scalar('INTEGER');
      v38:=Scalar('INTEGER');
      v37.V.Put(Num(0));
      v38.V.Put(Num(0));
      while True do begin
        ExCheckpoint;
        if Bool(ArcBinary('>=',v1,TextValue(#97)).V.Truth and ArcBinary('<=',v1,TextValue(#122)).V.Truth).V.Truth then begin
          v36.V.Put(CastTo(Scalar('CHAR'),ArcBinary('-',Builtin('ORD',[v1]),Num(32))));
        end
        else begin
          v36.V.Put(v1);
        end;
        if ArcBinary('>=',v37,Builtin('HIGH',[v6.V.Field('str')])).V.Truth then begin
          p25([H.Lookup('adaLex.next_pos'),TextValue(#211#204#201#219#203#207#205#32#196#204#201#206#206#217#202#32#201#196#197#206#212#201#198#201#203#193#212#207#210#37#46),SequenceOf([])]);
        end;
        v34.V.Put(ArcBinary('=',v36,TextValue(#95)));
        v6.V.Field('str').V.Item(v37.V.N).V.Put(v36);
        Builtin('INC',[v37]);
        p9([]);
        v35.V.Put(Bool(Bool(ArcBinary('>=',v1,TextValue(#48)).V.Truth and ArcBinary('<=',v1,TextValue(#57)).V.Truth).V.Truth or ArcBinary('=',v1,TextValue(#95)).V.Truth));
        if v35.V.Truth then begin
          Builtin('INC',[v38]);
        end
        else begin
          v35.V.Put(Bool(Bool(ArcBinary('>=',v1,TextValue(#65)).V.Truth and ArcBinary('<=',v1,TextValue(#90)).V.Truth).V.Truth or Bool(ArcBinary('>=',v1,TextValue(#97)).V.Truth and ArcBinary('<=',v1,TextValue(#122)).V.Truth).V.Truth));
        end;
        if ArcUnary('NOT',v35).V.Truth then begin
          v6.V.Field('str').V.Item(v37.V.N).V.Put(Character(0));
          v6.V.Field('len').V.Put(v37);
          if v34.V.Truth then begin
            p25([v3,TextValue(#212#193#203#207#197#32#201#211#208#207#204#216#218#207#215#193#206#201#197#32#208#207#196#222#197#210#203#201#215#193#206#201#209#32#206#197#32#196#207#208#213#211#212#201#205#207),SequenceOf([])]);
          end;
          if Bool(v5.V.Truth or ArcBinary('>',v38,Num(0)).V.Truth).V.Truth then begin
            Exit(H.Lookup('adaLex.ident').V.Clone);
          end;
          tmp39 := v6.V.Field('str').V.Item(Num(0).V.N).V.Clone;
          if Matches(tmp39,TextValue(#65),nil) then begin
            if ArcBinary('=',v6.V.Field('str'),TextValue(#65#66#79#82#84)).V.Truth then begin
              Exit(H.Lookup('adaLex.abort').V.Clone);
            end;
            if ArcBinary('=',v6.V.Field('str'),TextValue(#65#66#83)).V.Truth then begin
              Exit(H.Lookup('adaLex.abs').V.Clone);
            end;
            if ArcBinary('=',v6.V.Field('str'),TextValue(#65#67#67#69#80#84)).V.Truth then begin
              Exit(H.Lookup('adaLex.accept').V.Clone);
            end;
            if ArcBinary('=',v6.V.Field('str'),TextValue(#65#67#67#69#83#83)).V.Truth then begin
              Exit(H.Lookup('adaLex.access').V.Clone);
            end;
            if ArcBinary('=',v6.V.Field('str'),TextValue(#65#76#76)).V.Truth then begin
              Exit(H.Lookup('adaLex.all').V.Clone);
            end;
            if ArcBinary('=',v6.V.Field('str'),TextValue(#65#78#68)).V.Truth then begin
              Exit(H.Lookup('adaLex.and').V.Clone);
            end;
            if ArcBinary('=',v6.V.Field('str'),TextValue(#65#82#82#65#89)).V.Truth then begin
              Exit(H.Lookup('adaLex.array').V.Clone);
            end;
            if ArcBinary('=',v6.V.Field('str'),TextValue(#65#84)).V.Truth then begin
              Exit(H.Lookup('adaLex.at').V.Clone);
            end;
          end else
          if Matches(tmp39,TextValue(#66),nil) then begin
            if ArcBinary('=',v6.V.Field('str'),TextValue(#66#69#71#73#78)).V.Truth then begin
              Exit(H.Lookup('adaLex.begin').V.Clone);
            end;
            if ArcBinary('=',v6.V.Field('str'),TextValue(#66#79#68#89)).V.Truth then begin
              Exit(H.Lookup('adaLex.body').V.Clone);
            end;
          end else
          if Matches(tmp39,TextValue(#67),nil) then begin
            if ArcBinary('=',v6.V.Field('str'),TextValue(#67#65#83#69)).V.Truth then begin
              Exit(H.Lookup('adaLex.case').V.Clone);
            end;
            if ArcBinary('=',v6.V.Field('str'),TextValue(#67#79#78#83#84#65#78#84)).V.Truth then begin
              Exit(H.Lookup('adaLex.constant').V.Clone);
            end;
          end else
          if Matches(tmp39,TextValue(#68),nil) then begin
            if ArcBinary('=',v6.V.Field('str'),TextValue(#68#69#67#76#65#82#69)).V.Truth then begin
              Exit(H.Lookup('adaLex.declare').V.Clone);
            end;
            if ArcBinary('=',v6.V.Field('str'),TextValue(#68#69#76#65#89)).V.Truth then begin
              Exit(H.Lookup('adaLex.delay').V.Clone);
            end;
            if ArcBinary('=',v6.V.Field('str'),TextValue(#68#69#76#84#65)).V.Truth then begin
              Exit(H.Lookup('adaLex.delta').V.Clone);
            end;
            if ArcBinary('=',v6.V.Field('str'),TextValue(#68#73#71#73#84#83)).V.Truth then begin
              Exit(H.Lookup('adaLex.digits').V.Clone);
            end;
            if ArcBinary('=',v6.V.Field('str'),TextValue(#68#79)).V.Truth then begin
              Exit(H.Lookup('adaLex.do').V.Clone);
            end;
          end else
          if Matches(tmp39,TextValue(#69),nil) then begin
            if ArcBinary('=',v6.V.Field('str'),TextValue(#69#76#83#69)).V.Truth then begin
              Exit(H.Lookup('adaLex.else').V.Clone);
            end;
            if ArcBinary('=',v6.V.Field('str'),TextValue(#69#76#83#73#70)).V.Truth then begin
              Exit(H.Lookup('adaLex.elsif').V.Clone);
            end;
            if ArcBinary('=',v6.V.Field('str'),TextValue(#69#78#68)).V.Truth then begin
              Exit(H.Lookup('adaLex.end').V.Clone);
            end;
            if ArcBinary('=',v6.V.Field('str'),TextValue(#69#78#84#82#89)).V.Truth then begin
              Exit(H.Lookup('adaLex.entry').V.Clone);
            end;
            if ArcBinary('=',v6.V.Field('str'),TextValue(#69#88#67#69#80#84#73#79#78)).V.Truth then begin
              Exit(H.Lookup('adaLex.exception').V.Clone);
            end;
            if ArcBinary('=',v6.V.Field('str'),TextValue(#69#88#73#84)).V.Truth then begin
              Exit(H.Lookup('adaLex.exit').V.Clone);
            end;
          end else
          if Matches(tmp39,TextValue(#70),nil) then begin
            if ArcBinary('=',v6.V.Field('str'),TextValue(#70#79#82)).V.Truth then begin
              Exit(H.Lookup('adaLex.for').V.Clone);
            end;
            if ArcBinary('=',v6.V.Field('str'),TextValue(#70#85#78#67#84#73#79#78)).V.Truth then begin
              Exit(H.Lookup('adaLex.function').V.Clone);
            end;
          end else
          if Matches(tmp39,TextValue(#71),nil) then begin
            if ArcBinary('=',v6.V.Field('str'),TextValue(#71#69#78#69#82#73#67)).V.Truth then begin
              Exit(H.Lookup('adaLex.generic').V.Clone);
            end;
            if ArcBinary('=',v6.V.Field('str'),TextValue(#71#79#84#79)).V.Truth then begin
              Exit(H.Lookup('adaLex.goto').V.Clone);
            end;
          end else
          if Matches(tmp39,TextValue(#73),nil) then begin
            if ArcBinary('#',v6.V.Field('len'),Num(2)).V.Truth then begin
              Exit(H.Lookup('adaLex.ident').V.Clone);
            end;
            if ArcBinary('=',v6.V.Field('str'),TextValue(#73#70)).V.Truth then begin
              Exit(H.Lookup('adaLex.if').V.Clone);
            end;
            if ArcBinary('=',v6.V.Field('str'),TextValue(#73#78)).V.Truth then begin
              Exit(H.Lookup('adaLex.in').V.Clone);
            end;
            if ArcBinary('=',v6.V.Field('str'),TextValue(#73#83)).V.Truth then begin
              Exit(H.Lookup('adaLex.is').V.Clone);
            end;
          end else
          if Matches(tmp39,TextValue(#76),nil) then begin
            if ArcBinary('=',v6.V.Field('str'),TextValue(#76#73#77#73#84#69#68)).V.Truth then begin
              Exit(H.Lookup('adaLex.limited').V.Clone);
            end;
            if ArcBinary('=',v6.V.Field('str'),TextValue(#76#79#79#80)).V.Truth then begin
              Exit(H.Lookup('adaLex.loop').V.Clone);
            end;
          end else
          if Matches(tmp39,TextValue(#77),nil) then begin
            if ArcBinary('=',v6.V.Field('str'),TextValue(#77#79#68)).V.Truth then begin
              Exit(H.Lookup('adaLex.mod').V.Clone);
            end;
          end else
          if Matches(tmp39,TextValue(#78),nil) then begin
            if ArcBinary('=',v6.V.Field('str'),TextValue(#78#69#87)).V.Truth then begin
              Exit(H.Lookup('adaLex.new').V.Clone);
            end;
            if ArcBinary('=',v6.V.Field('str'),TextValue(#78#79#84)).V.Truth then begin
              Exit(H.Lookup('adaLex.not').V.Clone);
            end;
            if ArcBinary('=',v6.V.Field('str'),TextValue(#78#85#76#76)).V.Truth then begin
              Exit(H.Lookup('adaLex.null').V.Clone);
            end;
          end else
          if Matches(tmp39,TextValue(#79),nil) then begin
            if ArcBinary('=',v6.V.Field('str'),TextValue(#79#70)).V.Truth then begin
              Exit(H.Lookup('adaLex.of').V.Clone);
            end;
            if ArcBinary('=',v6.V.Field('str'),TextValue(#79#82)).V.Truth then begin
              Exit(H.Lookup('adaLex.or').V.Clone);
            end;
            if ArcBinary('=',v6.V.Field('str'),TextValue(#79#84#72#69#82#83)).V.Truth then begin
              Exit(H.Lookup('adaLex.others').V.Clone);
            end;
            if ArcBinary('=',v6.V.Field('str'),TextValue(#79#85#84)).V.Truth then begin
              Exit(H.Lookup('adaLex.out').V.Clone);
            end;
          end else
          if Matches(tmp39,TextValue(#80),nil) then begin
            if ArcBinary('=',v6.V.Field('str'),TextValue(#80#65#67#75#65#71#69)).V.Truth then begin
              Exit(H.Lookup('adaLex.package').V.Clone);
            end;
            if ArcBinary('=',v6.V.Field('str'),TextValue(#80#82#65#71#77#65)).V.Truth then begin
              Exit(H.Lookup('adaLex.pragma').V.Clone);
            end;
            if ArcBinary('=',v6.V.Field('str'),TextValue(#80#82#73#86#65#84#69)).V.Truth then begin
              Exit(H.Lookup('adaLex.private').V.Clone);
            end;
            if ArcBinary('=',v6.V.Field('str'),TextValue(#80#82#79#67#69#68#85#82#69)).V.Truth then begin
              Exit(H.Lookup('adaLex.procedure').V.Clone);
            end;
          end else
          if Matches(tmp39,TextValue(#82),nil) then begin
            if ArcBinary('=',v6.V.Field('str'),TextValue(#82#65#73#83#69)).V.Truth then begin
              Exit(H.Lookup('adaLex.raise').V.Clone);
            end;
            if ArcBinary('=',v6.V.Field('str'),TextValue(#82#65#78#71#69)).V.Truth then begin
              Exit(H.Lookup('adaLex.range').V.Clone);
            end;
            if ArcBinary('=',v6.V.Field('str'),TextValue(#82#69#67#79#82#68)).V.Truth then begin
              Exit(H.Lookup('adaLex.record').V.Clone);
            end;
            if ArcBinary('=',v6.V.Field('str'),TextValue(#82#69#77)).V.Truth then begin
              Exit(H.Lookup('adaLex.rem').V.Clone);
            end;
            if ArcBinary('=',v6.V.Field('str'),TextValue(#82#69#78#65#77#69#83)).V.Truth then begin
              Exit(H.Lookup('adaLex.renames').V.Clone);
            end;
            if ArcBinary('=',v6.V.Field('str'),TextValue(#82#69#84#85#82#78)).V.Truth then begin
              Exit(H.Lookup('adaLex.return').V.Clone);
            end;
            if ArcBinary('=',v6.V.Field('str'),TextValue(#82#69#86#69#82#83#69)).V.Truth then begin
              Exit(H.Lookup('adaLex.reverse').V.Clone);
            end;
          end else
          if Matches(tmp39,TextValue(#83),nil) then begin
            if ArcBinary('=',v6.V.Field('str'),TextValue(#83#69#76#69#67#84)).V.Truth then begin
              Exit(H.Lookup('adaLex.select').V.Clone);
            end;
            if ArcBinary('=',v6.V.Field('str'),TextValue(#83#69#80#65#82#65#84#69)).V.Truth then begin
              Exit(H.Lookup('adaLex.separate').V.Clone);
            end;
            if ArcBinary('=',v6.V.Field('str'),TextValue(#83#85#66#84#89#80#69)).V.Truth then begin
              Exit(H.Lookup('adaLex.subtype').V.Clone);
            end;
          end else
          if Matches(tmp39,TextValue(#84),nil) then begin
            if ArcBinary('=',v6.V.Field('str'),TextValue(#84#65#83#75)).V.Truth then begin
              Exit(H.Lookup('adaLex.task').V.Clone);
            end;
            if ArcBinary('=',v6.V.Field('str'),TextValue(#84#69#82#77#73#78#65#84#69)).V.Truth then begin
              Exit(H.Lookup('adaLex.terminate').V.Clone);
            end;
            if ArcBinary('=',v6.V.Field('str'),TextValue(#84#72#69#78)).V.Truth then begin
              Exit(H.Lookup('adaLex.then').V.Clone);
            end;
            if ArcBinary('=',v6.V.Field('str'),TextValue(#84#89#80#69)).V.Truth then begin
              Exit(H.Lookup('adaLex.type').V.Clone);
            end;
          end else
          if Matches(tmp39,TextValue(#85),nil) then begin
            if ArcBinary('=',v6.V.Field('str'),TextValue(#85#83#69)).V.Truth then begin
              Exit(H.Lookup('adaLex.use').V.Clone);
            end;
          end else
          if Matches(tmp39,TextValue(#87),nil) then begin
            if ArcBinary('=',v6.V.Field('str'),TextValue(#87#72#69#78)).V.Truth then begin
              Exit(H.Lookup('adaLex.when').V.Clone);
            end;
            if ArcBinary('=',v6.V.Field('str'),TextValue(#87#72#73#76#69)).V.Truth then begin
              Exit(H.Lookup('adaLex.while').V.Clone);
            end;
            if ArcBinary('=',v6.V.Field('str'),TextValue(#87#73#84#72)).V.Truth then begin
              Exit(H.Lookup('adaLex.with').V.Clone);
            end;
          end else
          if Matches(tmp39,TextValue(#88),nil) then begin
            if ArcBinary('=',v6.V.Field('str'),TextValue(#88#79#82)).V.Truth then begin
              Exit(H.Lookup('adaLex.xor').V.Clone);
            end;
          end else
          begin
            Exit(H.Lookup('adaLex.ident').V.Clone);
          end;
          Exit(H.Lookup('adaLex.ident').V.Clone);
        end;
      end;
    end;
    function p40(const A: array of ICell): ICell; { comment }
    begin
      Result:=nil;
      CheckCount(A,0);
      while Bool(ArcBinary('#',v1,H.Lookup('adaInp.eof')).V.Truth and ArcBinary('#',v1,H.Lookup('ASCII.LF')).V.Truth).V.Truth do begin
        ExCheckpoint;
        p9([]);
      end;
    end;
    function p41(const A: array of ICell): ICell; { get_number_ovr }
    var
      v42: ICell;
      v64: ICell;
      v65: ICell;
      v66: ICell;
      v67: ICell;
      v68: ICell;
      tmp69: Integer;
      tmp70: Integer;
      function p43(const A: array of ICell): ICell; { dig? }
      var
        v44: ICell;
      begin
        Result:=nil;
        CheckCount(A,1);
        v44:=A[0].V.Clone;
        if Bool(ArcBinary('>=',v1,TextValue(#65)).V.Truth and ArcBinary('<=',v1,TextValue(#70)).V.Truth).V.Truth then begin
          v42.V.Put(ArcBinary('+',ArcBinary('-',Builtin('ORD',[v1]),Builtin('ORD',[TextValue(#65)])),Num(10)));
        end
        else
        if Bool(ArcBinary('>=',v1,TextValue(#97)).V.Truth and ArcBinary('<=',v1,TextValue(#102)).V.Truth).V.Truth then begin
          v42.V.Put(ArcBinary('+',ArcBinary('-',Builtin('ORD',[v1]),Builtin('ORD',[TextValue(#97)])),Num(10)));
        end
        else
        if Bool(ArcBinary('>=',v1,TextValue(#48)).V.Truth and ArcBinary('<=',v1,TextValue(#57)).V.Truth).V.Truth then begin
          v42.V.Put(ArcBinary('-',Builtin('ORD',[v1]),Builtin('ORD',[TextValue(#48)])));
        end
        else begin
          Exit(Bool(False).V.Clone);
        end;
        Exit(ArcBinary('<',v42,v44).V.Clone);
      end;
      function p45(const A: array of ICell): ICell; { next_dig? }
      var
        v46: ICell;
      begin
        Result:=nil;
        CheckCount(A,1);
        v46:=A[0].V.Clone;
        if Bool(ArcBinary('>=',v2,TextValue(#65)).V.Truth and ArcBinary('<=',v2,TextValue(#70)).V.Truth).V.Truth then begin
          v42.V.Put(ArcBinary('+',ArcBinary('-',Builtin('ORD',[v2]),Builtin('ORD',[TextValue(#65)])),Num(10)));
        end
        else
        if Bool(ArcBinary('>=',v2,TextValue(#97)).V.Truth and ArcBinary('<=',v2,TextValue(#102)).V.Truth).V.Truth then begin
          v42.V.Put(ArcBinary('+',ArcBinary('-',Builtin('ORD',[v2]),Builtin('ORD',[TextValue(#97)])),Num(10)));
        end
        else
        if Bool(ArcBinary('>=',v2,TextValue(#48)).V.Truth and ArcBinary('<=',v2,TextValue(#57)).V.Truth).V.Truth then begin
          v42.V.Put(ArcBinary('-',Builtin('ORD',[v2]),Builtin('ORD',[TextValue(#48)])));
        end
        else begin
          Exit(Bool(False).V.Clone);
        end;
        Exit(ArcBinary('<',v42,v46).V.Clone);
      end;
      function p47(const A: array of ICell): ICell; { cardinal }
      var
        v48: ICell;
        v49: ICell;
      begin
        Result:=nil;
        CheckCount(A,2);
        v48:=A[0];
        v49:=A[1].V.Clone;
        H.Call('adaLex.long_zero',[v48]);
        if ArcUnary('NOT',p43([v49])).V.Truth then begin
          p25([v3,TextValue(#100#105#103#105#116#32#101#120#112#101#99#116#101#100),SequenceOf([])]);
          Exit;
        end;
        while True do begin
          ExCheckpoint;
          H.Call('adaLex.mul_short',[v48,v49]);
          H.Call('adaLex.add_short',[v48,v42]);
          p9([]);
          if Bool(ArcBinary('=',v1,TextValue(#95)).V.Truth and p45([v49]).V.Truth).V.Truth then begin
            p9([]);
          end
          else
          if ArcUnary('NOT',p43([v49])).V.Truth then begin
            Break;
          end;
        end;
      end;
      function p50(const A: array of ICell): ICell; { exp }
      var
        v51: ICell;
        v52: ICell;
        v53: ICell;
        v54: ICell;
        v55: ICell;
      begin
        Result:=nil;
        CheckCount(A,3);
        v51:=A[0];
        v52:=A[1];
        v53:=A[2].V.Clone;
        v54:=Scalar('INTEGER');
        v55:=Scalar('INTEGER');
        H.Call('adaLex.long_zero',[v51]);
        v51.V.Field('i').V.Item(Num(0).V.N).V.Put(Num(1));
        v52.V.Put(Bool(False));
        if Bool(ArcBinary('#',v1,TextValue(#69)).V.Truth and ArcBinary('#',v1,TextValue(#101)).V.Truth).V.Truth then begin
          Exit;
        end;
        p9([]);
        v54.V.Put(Num(0));
        if ArcBinary('=',v1,TextValue(#45)).V.Truth then begin
          p9([]);
          v52.V.Put(Bool(True));
        end
        else
        if ArcBinary('=',v1,TextValue(#43)).V.Truth then begin
          p9([]);
        end;
        if ArcUnary('NOT',p43([Num(10)])).V.Truth then begin
          p25([v3,TextValue(#100#105#103#105#116#32#101#120#112#101#99#116#101#100),SequenceOf([])]);
          Exit;
        end;
        v55.V.Put(v3);
        while True do begin
          ExCheckpoint;
          if ArcBinary('>',v54,Num(1000)).V.Truth then begin
            p25([v55,TextValue(#116#111#111#32#108#97#114#103#101#32#101#120#112#111#110#101#110#116),SequenceOf([])]);
            v54.V.Put(Num(0));
          end;
          v54.V.Put(ArcBinary('+',ArcBinary('*',v54,Num(10)),v42));
          p9([]);
          if Bool(ArcBinary('=',v1,TextValue(#95)).V.Truth and p45([v53]).V.Truth).V.Truth then begin
            p9([]);
          end
          else
          if ArcUnary('NOT',p43([v53])).V.Truth then begin
            Break;
          end;
        end;
        while ArcBinary('>',v54,Num(0)).V.Truth do begin
          ExCheckpoint;
          H.Call('adaLex.mul_short',[v51,v53]);
          Builtin('DEC',[v54]);
        end;
      end;
      function p56(const A: array of ICell): ICell; { tail }
      var
        v57: ICell;
        v58: ICell;
        v59: ICell;
        v60: ICell;
        v61: ICell;
        v62: ICell;
        v63: ICell;
      begin
        Result:=nil;
        CheckCount(A,3);
        v57:=A[0].V.Clone;
        v58:=A[1].V.Clone;
        v59:=A[2].V.Clone;
        v60:=Scalar('BOOLEAN');
        v61:=H.NewValue('adaLex.long_int');
        v62:=H.NewValue('adaLex.long_float');
        v63:=H.NewValue('adaLex.long_float');
        if Bool(ArcBinary('=',v1,TextValue(#46)).V.Truth and p45([v58]).V.Truth).V.Truth then begin
          p9([]);
          H.Call('adaLex.long_zero',[v61]);
          v61.V.Field('i').V.Item(Num(0).V.N).V.Put(Num(1));
          while True do begin
            ExCheckpoint;
            H.Call('adaLex.mul_short',[v57,v58]);
            H.Call('adaLex.mul_short',[v61,v58]);
            H.Call('adaLex.add_short',[v57,v42]);
            p9([]);
            if Bool(ArcBinary('=',v1,TextValue(#95)).V.Truth and p45([v58]).V.Truth).V.Truth then begin
              p9([]);
            end
            else
            if ArcUnary('NOT',p43([v58])).V.Truth then begin
              Break;
            end;
          end;
          H.Call('adaLex.int_float',[v57,v62]);
          H.Call('adaLex.int_float',[v61,v62]);
          H.Call('adaLex.fdiv',[v62,v63]);
          if ArcBinary('#',v59,TextValue(#32)).V.Truth then begin
            if ArcBinary('#',v1,v59).V.Truth then begin
              p25([v3,TextValue(#34#37#99#34#32#101#120#112#101#99#116#101#100),SequenceOf([v59])]);
            end
            else begin
              p9([]);
            end;
          end;
          p50([v61,v60,v58]);
          H.Call('adaLex.int_float',[v61,v63]);
          if v60.V.Truth then begin
            H.Call('adaLex.fdiv',[v62,v63]);
          end
          else begin
            H.Call('adaLex.fmul',[v62,v63]);
          end;
          v6.V.Field('flo').V.Put(v62);
          Exit(H.Lookup('adaLex.real_number').V.Clone);
        end;
        if ArcBinary('#',v59,TextValue(#32)).V.Truth then begin
          if ArcBinary('#',v1,v59).V.Truth then begin
            p25([v3,TextValue(#34#37#99#34#32#101#120#112#101#99#116#101#100),SequenceOf([v59])]);
          end
          else begin
            p9([]);
          end;
        end;
        p50([v61,v60,v58]);
        if v60.V.Truth then begin
          H.Call('adaLex.div',[v57,v61]);
        end
        else begin
          H.Call('adaLex.mul',[v57,v61]);
        end;
        v6.V.Field('int').V.Put(v57);
        Exit(H.Lookup('adaLex.int_number').V.Clone);
      end;
    begin
      Result:=nil;
      CheckCount(A,0);
      v42:=Scalar('INTEGER');
      v64:=H.NewValue('adaLex.long_int');
      v65:=Scalar('INTEGER');
      v66:=Scalar('INTEGER');
      v67:=Scalar('CHAR');
      v68:=Scalar('BOOLEAN');
      p47([v64,Num(10)]);
      if Bool(ArcBinary('=',v1,TextValue(#35)).V.Truth or ArcBinary('=',v1,TextValue(#58)).V.Truth).V.Truth then begin
        v67.V.Put(v1);
        p9([]);
        v68.V.Put(Bool(False));
        v66.V.Put(Num(1));
        tmp69 := Builtin('HIGH',[v64.V.Field('i')]).V.N;
        tmp70 := Num(1).V.N;
        while InLoop(v66,tmp69,tmp70) do begin
          ExCheckpoint;
          v68.V.Put(Bool(v68.V.Truth or ArcBinary('#',v64.V.Field('i').V.Item(v66.V.N),Num(0)).V.Truth));
          Advance(v66,tmp70);
        end;
        v68.V.Put(Bool(Bool(v68.V.Truth or ArcBinary('<',v64.V.Field('i').V.Item(Num(0).V.N),Num(2)).V.Truth).V.Truth or ArcBinary('>',v64.V.Field('i').V.Item(Num(0).V.N),Num(16)).V.Truth));
        if v68.V.Truth then begin
          v65.V.Put(Num(16));
          p25([H.Lookup('adaLex.next_pos'),TextValue(#196#207#208#213#211#212#201#205#217#32#207#211#206#207#215#193#206#201#209#32#207#212#32#50#32#196#207#32#49#54),SequenceOf([])]);
        end
        else begin
          v65.V.Put(v64.V.Field('i').V.Item(Num(0).V.N));
        end;
        p47([v64,v65]);
      end
      else begin
        v65.V.Put(Num(10));
        v67.V.Put(TextValue(#32));
      end;
      Exit(p56([v64,v65,v67]).V.Clone);
    end;
    function p71(const A: array of ICell): ICell; { get_number }
    var
      v72: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v72:=H.NewValue('adaLex.lex_elem');
      H.Lookup('adaLex.ovr').V.Put(Bool(False));
      v72.V.Put(p41([]));
      if H.Lookup('adaLex.ovr').V.Truth then begin
        H.Lookup('adaLex.ovr').V.Put(Bool(False));
        p25([H.Lookup('adaLex.lex_pos'),TextValue(#105#110#118#97#108#105#100#32#110#117#109#98#101#114),SequenceOf([])]);
      end;
      Exit(v72.V.Clone);
    end;
    function p73(const A: array of ICell): ICell; { get_string }
    var
      v74: ICell;
      v75: ICell;
      v76: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v74:=Scalar('CHAR');
      v75:=Scalar('INTEGER');
      v76:=Scalar('INTEGER');
      Builtin('ASSERT',[Bool(ArcBinary('=',v1,TextValue(#34)).V.Truth or ArcBinary('=',v1,TextValue(#37)).V.Truth)]);
      v76.V.Put(v3);
      v74.V.Put(v1);
      v75.V.Put(Num(0));
      p9([]);
      while True do begin
        ExCheckpoint;
        if Bool(ArcBinary('=',v1,H.Lookup('ASCII.LF')).V.Truth or ArcBinary('=',v1,H.Lookup('adaInp.eof')).V.Truth).V.Truth then begin
          p25([v76,TextValue(#206#197#218#193#203#210#217#212#193#209#32#211#212#210#207#203#193),SequenceOf([])]);
          Break;
        end;
        if ArcBinary('=',v1,v74).V.Truth then begin
          p9([]);
          if ArcBinary('#',v1,v74).V.Truth then begin
            Break;
          end;
        end;
        if ArcBinary('>=',v75,Builtin('HIGH',[v6.V.Field('str')])).V.Truth then begin
          repeat
            ExCheckpoint;
            p9([]);
          until Bool(Bool(ArcBinary('=',v1,v74).V.Truth or ArcBinary('=',v1,H.Lookup('adaInp.eof')).V.Truth).V.Truth or ArcBinary('=',v1,H.Lookup('ASCII.LF')).V.Truth).V.Truth;
          p25([H.Lookup('adaLex.next_pos'),TextValue(#211#204#201#219#203#207#205#32#196#204#201#206#206#193#209#32#211#212#210#207#203#193),SequenceOf([])]);
          Break;
        end;
        v6.V.Field('str').V.Item(v75.V.N).V.Put(v1);
        Builtin('INC',[v75]);
        p9([]);
      end;
      v6.V.Field('str').V.Item(v75.V.N).V.Put(Character(0));
      v6.V.Field('len').V.Put(v75);
      Exit(H.Lookup('adaLex.string').V.Clone);
    end;
    function p77(const A: array of ICell): ICell; { get_char }
    var
      v78: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v78:=Scalar('CHAR');
      p9([]);
      if Bool(ArcBinary('=',v1,H.Lookup('ASCII.LF')).V.Truth or ArcBinary('=',v1,H.Lookup('adaInp.eof')).V.Truth).V.Truth then begin
        p25([v3,TextValue(#211#212#210#193#206#206#217#202#32#211#201#205#215#207#204#216#206#217#202#32#204#201#212#197#210#193#204),SequenceOf([])]);
      end
      else begin
        v78.V.Put(v1);
        p9([]);
        if ArcBinary('#',v1,TextValue(#39)).V.Truth then begin
          p25([v3,TextValue(#211#212#210#193#206#206#217#202#32#211#201#205#215#207#204#216#206#217#202#32#204#201#212#197#210#193#204),SequenceOf([])]);
        end
        else begin
          p9([]);
        end;
      end;
      v6.V.Field('str').V.Item(Num(0).V.N).V.Put(TextValue(#39));
      v6.V.Field('str').V.Item(Num(1).V.N).V.Put(v78);
      v6.V.Field('str').V.Item(Num(2).V.N).V.Put(TextValue(#39));
      v6.V.Field('str').V.Item(Num(3).V.N).V.Put(Character(0));
      v6.V.Field('len').V.Put(Num(3));
      Exit(H.Lookup('adaLex.char').V.Clone);
    end;
    function p79(const A: array of ICell): ICell; { get_lex }
    var
      tmp80: ICell;
      tmp81: ICell;
      tmp82: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      while True do begin
        ExCheckpoint;
        H.Lookup('adaLex.next_pos').V.Put(v3);
        tmp80 := v1.V.Clone;
        if Matches(tmp80,H.Lookup('adaInp.eof'),nil) then begin
          Exit(H.Lookup('adaLex.eot').V.Clone);
        end else
        if Matches(tmp80,TextValue(#32),nil) then begin
          p9([]);
          v4.V.Put(Bool(False));
          v5.V.Put(Bool(False));
        end else
        if Matches(tmp80,H.Lookup('ASCII.LF'),nil) then begin
          p9([]);
          v4.V.Put(Bool(False));
          v5.V.Put(Bool(False));
        end else
        if Matches(tmp80,H.Lookup('ASCII.CR'),nil) then begin
          p9([]);
          v4.V.Put(Bool(False));
          v5.V.Put(Bool(False));
        end else
        if Matches(tmp80,H.Lookup('ASCII.NL'),nil) then begin
          p9([]);
          v4.V.Put(Bool(False));
          v5.V.Put(Bool(False));
        end else
        if Matches(tmp80,H.Lookup('ASCII.HT'),nil) then begin
          p9([]);
          v4.V.Put(Bool(False));
          v5.V.Put(Bool(False));
        end else
        if Matches(tmp80,TextValue(#38),nil) then begin
          p9([]);
          Exit(H.Lookup('adaLex.ampersand').V.Clone);
        end else
        if Matches(tmp80,TextValue(#40),nil) then begin
          p9([]);
          Exit(H.Lookup('adaLex.left_parenthesis').V.Clone);
        end else
        if Matches(tmp80,TextValue(#41),nil) then begin
          p9([]);
          Exit(H.Lookup('adaLex.right_parenthesis').V.Clone);
        end else
        if Matches(tmp80,TextValue(#42),nil) then begin
          p9([]);
          if ArcBinary('#',v1,TextValue(#42)).V.Truth then begin
            Exit(H.Lookup('adaLex.star').V.Clone);
          end;
          p9([]);
          Exit(H.Lookup('adaLex.double_star').V.Clone);
        end else
        if Matches(tmp80,TextValue(#43),nil) then begin
          p9([]);
          Exit(H.Lookup('adaLex.plus').V.Clone);
        end else
        if Matches(tmp80,TextValue(#44),nil) then begin
          p9([]);
          Exit(H.Lookup('adaLex.comma').V.Clone);
        end else
        if Matches(tmp80,TextValue(#45),nil) then begin
          p9([]);
          if ArcBinary('#',v1,TextValue(#45)).V.Truth then begin
            Exit(H.Lookup('adaLex.minus').V.Clone);
          end;
          p40([]);
        end else
        if Matches(tmp80,TextValue(#46),nil) then begin
          p9([]);
          if ArcBinary('#',v1,TextValue(#46)).V.Truth then begin
            Exit(H.Lookup('adaLex.point').V.Clone);
          end;
          p9([]);
          Exit(H.Lookup('adaLex.double_dot').V.Clone);
        end else
        if Matches(tmp80,TextValue(#47),nil) then begin
          p9([]);
          if ArcBinary('#',v1,TextValue(#61)).V.Truth then begin
            Exit(H.Lookup('adaLex.slash').V.Clone);
          end;
          p9([]);
          Exit(H.Lookup('adaLex.inequality').V.Clone);
        end else
        if Matches(tmp80,TextValue(#58),nil) then begin
          p9([]);
          if ArcBinary('#',v1,TextValue(#61)).V.Truth then begin
            Exit(H.Lookup('adaLex.colon').V.Clone);
          end;
          p9([]);
          Exit(H.Lookup('adaLex.assign').V.Clone);
        end else
        if Matches(tmp80,TextValue(#59),nil) then begin
          p9([]);
          Exit(H.Lookup('adaLex.semicolon').V.Clone);
        end else
        if Matches(tmp80,TextValue(#60),nil) then begin
          p9([]);
          tmp81 := v1.V.Clone;
          if Matches(tmp81,TextValue(#61),nil) then begin
            p9([]);
            Exit(H.Lookup('adaLex.less_equal').V.Clone);
          end else
          if Matches(tmp81,TextValue(#60),nil) then begin
            p9([]);
            Exit(H.Lookup('adaLex.label_left').V.Clone);
          end else
          if Matches(tmp81,TextValue(#62),nil) then begin
            p9([]);
            Exit(H.Lookup('adaLex.box').V.Clone);
          end else
          begin
            Exit(H.Lookup('adaLex.less').V.Clone);
          end;
        end else
        if Matches(tmp80,TextValue(#61),nil) then begin
          p9([]);
          if ArcBinary('#',v1,TextValue(#62)).V.Truth then begin
            Exit(H.Lookup('adaLex.equal').V.Clone);
          end;
          p9([]);
          Exit(H.Lookup('adaLex.arrow').V.Clone);
        end else
        if Matches(tmp80,TextValue(#62),nil) then begin
          p9([]);
          tmp82 := v1.V.Clone;
          if Matches(tmp82,TextValue(#61),nil) then begin
            p9([]);
            Exit(H.Lookup('adaLex.greater_equal').V.Clone);
          end else
          if Matches(tmp82,TextValue(#62),nil) then begin
            p9([]);
            Exit(H.Lookup('adaLex.label_right').V.Clone);
          end else
          begin
            Exit(H.Lookup('adaLex.greater').V.Clone);
          end;
        end else
        if Matches(tmp80,TextValue(#124),nil) or Matches(tmp80,TextValue(#33),nil) then begin
          p9([]);
          Exit(H.Lookup('adaLex.bar').V.Clone);
        end else
        if Matches(tmp80,TextValue(#65),TextValue(#90)) or Matches(tmp80,TextValue(#97),TextValue(#122)) then begin
          Exit(p33([]).V.Clone);
        end else
        if Matches(tmp80,TextValue(#48),TextValue(#57)) then begin
          Exit(p71([]).V.Clone);
        end else
        if Matches(tmp80,TextValue(#34),nil) or Matches(tmp80,TextValue(#37),nil) then begin
          Exit(p73([]).V.Clone);
        end else
        if Matches(tmp80,TextValue(#39),nil) then begin
          if v4.V.Truth then begin
            p9([]);
            Exit(H.Lookup('adaLex.apostrophe').V.Clone);
          end;
          Exit(p77([]).V.Clone);
        end else
        begin
          p25([H.Lookup('adaLex.next_pos'),TextValue(#206#197#196#207#208#213#211#212#201#205#217#202#32#211#201#205#215#207#204#58#32#37#36#50#104#104),SequenceOf([v1])]);
          p9([]);
        end;
      end;
    end;
    function p83(const A: array of ICell): ICell; { next }
    begin
      Result:=nil;
      CheckCount(A,0);
      H.Lookup('adaLex.sy').V.Put(H.Lookup('adaLex.next_sy'));
      H.Lookup('adaLex.val').V.Put(v6);
      H.Lookup('adaLex.lex_pos').V.Put(H.Lookup('adaLex.next_pos'));
      H.Lookup('adaLex.next_sy').V.Put(p79([]));
      v4.V.Put(ArcBinary('=',H.Lookup('adaLex.next_sy'),H.Lookup('adaLex.ident')));
      v5.V.Put(ArcBinary('=',H.Lookup('adaLex.next_sy'),H.Lookup('adaLex.apostrophe')));
    end;
    function p84(const A: array of ICell): ICell; { set_pos }
    var
      v85: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v85:=A[0].V.Clone;
      H.Call('adaInp.set_pos',[v85]);
      p9([]);
      p9([]);
      v4.V.Put(Bool(False));
      v5.V.Put(Bool(False));
      p83([]);
      p83([]);
    end;
  begin
    Result:=nil;
    v1:=Scalar('CHAR');
    v2:=Scalar('CHAR');
    v3:=Scalar('INTEGER');
    v4:=Scalar('BOOLEAN');
    v5:=Scalar('BOOLEAN');
    v6:=H.NewValue('adaLex.value');
    v7:=ArcVector(Num(0),Num(5),ArcRecord(['pos','txt'],[Scalar('INTEGER'),ArcVector(Num(0),Num(79),Scalar('CHAR'))]));
    v8:=Scalar('INTEGER');
    H.Lookup('adaLex.ovr').V.Put(Bool(False));
    H.Lookup('adaLex.sy').V.Put(H.Lookup('adaLex.eot'));
    H.Lookup('adaLex.next_sy').V.Put(H.Lookup('adaLex.eot'));
    H.Lookup('adaLex.lex_pos').V.Put(Num(0));
    H.Lookup('adaLex.val').V.Field('len').V.Put(Num(0));
    H.Lookup('adaLex.next_pos').V.Put(Num(0));
    v6.V.Field('len').V.Put(Num(0));
    v4.V.Put(Bool(False));
    v5.V.Put(Bool(False));
    v8.V.Put(Num(0));
    p9([]);
    p9([]);
    if Entry='get_ch' then Exit(p9(Args));
    if Entry='error_cnt' then Exit(p10(Args));
    if Entry='put_errors' then Exit(p11(Args));
    if Entry='halt' then Exit(p24(Args));
    if Entry='error' then Exit(p25(Args));
    if Entry='get_ident' then Exit(p33(Args));
    if Entry='comment' then Exit(p40(Args));
    if Entry='get_number_ovr' then Exit(p41(Args));
    if Entry='get_number' then Exit(p71(Args));
    if Entry='get_string' then Exit(p73(Args));
    if Entry='get_char' then Exit(p77(Args));
    if Entry='get_lex' then Exit(p79(Args));
    if Entry='next' then Exit(p83(Args));
    if Entry='set_pos' then Exit(p84(Args));
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['ASCII.CR']);
  H.Require(['ASCII.HT']);
  H.Require(['ASCII.LF']);
  H.Require(['ASCII.NL']);
  H.Require(['Image.image0']);
  H.Require(['Terminal.print']);
  H.Require(['adaInp.ch_pos']);
  H.Require(['adaInp.eof']);
  H.Require(['adaInp.get_ch']);
  H.Require(['adaInp.set_pos']);
  H.Require(['adaLex.abort']);
  H.Require(['adaLex.abs']);
  H.Require(['adaLex.accept']);
  H.Require(['adaLex.access']);
  H.Require(['adaLex.add_short']);
  H.Require(['adaLex.all']);
  H.Require(['adaLex.ampersand']);
  H.Require(['adaLex.and']);
  H.Require(['adaLex.apostrophe']);
  H.Require(['adaLex.array']);
  H.Require(['adaLex.arrow']);
  H.Require(['adaLex.assign']);
  H.Require(['adaLex.at']);
  H.Require(['adaLex.bar']);
  H.Require(['adaLex.begin']);
  H.Require(['adaLex.body']);
  H.Require(['adaLex.box']);
  H.Require(['adaLex.case']);
  H.Require(['adaLex.char']);
  H.Require(['adaLex.colon']);
  H.Require(['adaLex.comma']);
  H.Require(['adaLex.constant']);
  H.Require(['adaLex.declare']);
  H.Require(['adaLex.delay']);
  H.Require(['adaLex.delta']);
  H.Require(['adaLex.digits']);
  H.Require(['adaLex.div']);
  H.Require(['adaLex.do']);
  H.Require(['adaLex.double_dot']);
  H.Require(['adaLex.double_star']);
  H.Require(['adaLex.else']);
  H.Require(['adaLex.elsif']);
  H.Require(['adaLex.end']);
  H.Require(['adaLex.entry']);
  H.Require(['adaLex.eot']);
  H.Require(['adaLex.equal']);
  H.Require(['adaLex.exception']);
  H.Require(['adaLex.exit']);
  H.Require(['adaLex.fdiv']);
  H.Require(['adaLex.fmul']);
  H.Require(['adaLex.for']);
  H.Require(['adaLex.function']);
  H.Require(['adaLex.generic']);
  H.Require(['adaLex.goto']);
  H.Require(['adaLex.greater']);
  H.Require(['adaLex.greater_equal']);
  H.Require(['adaLex.ident']);
  H.Require(['adaLex.if']);
  H.Require(['adaLex.in']);
  H.Require(['adaLex.inequality']);
  H.Require(['adaLex.int_float']);
  H.Require(['adaLex.int_number']);
  H.Require(['adaLex.is']);
  H.Require(['adaLex.label_left']);
  H.Require(['adaLex.label_right']);
  H.Require(['adaLex.left_parenthesis']);
  H.Require(['adaLex.less']);
  H.Require(['adaLex.less_equal']);
  H.Require(['adaLex.lex_elem']);
  H.Require(['adaLex.lex_pos']);
  H.Require(['adaLex.limited']);
  H.Require(['adaLex.long_float']);
  H.Require(['adaLex.long_int']);
  H.Require(['adaLex.long_zero']);
  H.Require(['adaLex.loop']);
  H.Require(['adaLex.minus']);
  H.Require(['adaLex.mod']);
  H.Require(['adaLex.mul']);
  H.Require(['adaLex.mul_short']);
  H.Require(['adaLex.new']);
  H.Require(['adaLex.next_pos']);
  H.Require(['adaLex.next_sy']);
  H.Require(['adaLex.not']);
  H.Require(['adaLex.null']);
  H.Require(['adaLex.of']);
  H.Require(['adaLex.or']);
  H.Require(['adaLex.others']);
  H.Require(['adaLex.out']);
  H.Require(['adaLex.ovr']);
  H.Require(['adaLex.package']);
  H.Require(['adaLex.plus']);
  H.Require(['adaLex.point']);
  H.Require(['adaLex.pragma']);
  H.Require(['adaLex.private']);
  H.Require(['adaLex.procedure']);
  H.Require(['adaLex.raise']);
  H.Require(['adaLex.range']);
  H.Require(['adaLex.real_number']);
  H.Require(['adaLex.record']);
  H.Require(['adaLex.rem']);
  H.Require(['adaLex.renames']);
  H.Require(['adaLex.return']);
  H.Require(['adaLex.reverse']);
  H.Require(['adaLex.right_parenthesis']);
  H.Require(['adaLex.select']);
  H.Require(['adaLex.semicolon']);
  H.Require(['adaLex.separate']);
  H.Require(['adaLex.slash']);
  H.Require(['adaLex.star']);
  H.Require(['adaLex.string']);
  H.Require(['adaLex.subtype']);
  H.Require(['adaLex.sy']);
  H.Require(['adaLex.task']);
  H.Require(['adaLex.terminate']);
  H.Require(['adaLex.then']);
  H.Require(['adaLex.type']);
  H.Require(['adaLex.use']);
  H.Require(['adaLex.val']);
  H.Require(['adaLex.value']);
  H.Require(['adaLex.when']);
  H.Require(['adaLex.while']);
  H.Require(['adaLex.with']);
  H.Require(['adaLex.xor']);
  Result:=Main([]);
end;
end.

unit GameBoard;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
implementation
uses ExArchive,ExKronos;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { GameBoard }
  var
    v12: ICell;
    v13: ICell;
    v14: ICell;
    v15: ICell;
    v16: ICell;
    v17: ICell;
    v18: ICell;
    v19: ICell;
    v20: ICell;
    function p1(const A: array of ICell): ICell; { Buffer }
    var
      v2: ICell;
      v3: ICell;
      v4: ICell;
      function p5(const A: array of ICell): ICell; { Get }
      var
        v6: ICell;
      begin
        Result:=nil;
        CheckCount(A,1);
        v6:=A[0];
        Builtin('ASSERT',[ArcBinary('#',v4,v3)]);
        v6.V.Put(v2.V.Item(v4.V.N));
        Builtin('INC',[v4]);
        if ArcBinary('>',v4,Builtin('HIGH',[v2])).V.Truth then begin
          v4.V.Put(Num(0));
        end;
      end;
      function p7(const A: array of ICell): ICell; { Put }
      var
        v8: ICell;
        v9: ICell;
      begin
        Result:=nil;
        CheckCount(A,1);
        v8:=A[0].V.Clone;
        v9:=Scalar('INTEGER');
        v9.V.Put(ArcBinary('+',v3,Num(1)));
        if ArcBinary('>',v9,Builtin('HIGH',[v2])).V.Truth then begin
          v9.V.Put(Num(0));
        end;
        Builtin('ASSERT',[ArcBinary('#',v9,v4)]);
        v2.V.Item(v3.V.N).V.Put(v8);
        v3.V.Put(v9);
      end;
      function p10(const A: array of ICell): ICell; { Amount }
      begin
        Result:=nil;
        CheckCount(A,0);
        Exit(ArcBinary('MOD',ArcBinary('-',ArcBinary('+',ArcBinary('+',v3,Builtin('HIGH',[v2])),Num(1)),v4),ArcBinary('+',Builtin('HIGH',[v2]),Num(1))).V.Clone);
      end;
      function p11(const A: array of ICell): ICell; { Full? }
      begin
        Result:=nil;
        CheckCount(A,0);
        Exit(ArcBinary('>=',p10([]),Builtin('HIGH',[v2])).V.Clone);
      end;
    begin
      Result:=nil;
      CheckCount(A,0);
      v2:=ArcVector(Num(0),Num(127),ArcRecord(['key','on'],[Scalar('WORD'),Scalar('BOOLEAN')]));
      v3:=Scalar('CARDINAL');
      v4:=Scalar('CARDINAL');
      v3.V.Put(Num(0));
      v4.V.Put(Num(0));
    end;
    function p21(const A: array of ICell): ICell; { Raw }
    var
      v22: ICell;
      v23: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v22:=A[0].V.Clone;
      v23:=Scalar('CHAR');
      while ArcBinary('>',H.Call('Terminal.Pressed',[]),Num(0)).V.Truth do begin
        ExCheckpoint;
        if ArcBinary('=',H.Call('Terminal.BusyRead',[]),Character(0)).V.Truth then begin
        end;
      end;
      H.Call('Terminal.TransparentIn',[v22]);
      H.Call('Terminal.SetMode',[ArcUnary('NOT',v22)]);
      H.Call('Terminal.print',[TextValue(#27#63#52#54#59#37#100#84),ArcUnary('NOT',ArcUnary('NOT',v22))]);
      v14.V.Put(v22);
      while ArcBinary('>',H.Call('Terminal.Pressed',[]),Num(0)).V.Truth do begin
        ExCheckpoint;
        if ArcBinary('=',H.Call('Terminal.BusyRead',[]),Character(0)).V.Truth then begin
          Exit;
        end;
      end;
    end;
    function p24(const A: array of ICell): ICell; { Reader }
    var
      v25: ICell;
      v26: ICell;
      v27: ICell;
      tmp28: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v25:=Scalar('CHAR');
      v26:=Scalar('CARDINAL');
      v27:=H.NewValue('Scheduler.Signal');
      v26.V.Put(Num(0));
      repeat
        ExCheckpoint;
        if Bool(Bool(v14.V.Truth and Builtin('ODD',[v26]).V.Truth).V.Truth and ArcBinary('>',H.Call('Terminal.Pressed',[]),Num(0)).V.Truth).V.Truth then begin
          v25.V.Put(H.Call('Terminal.Read',[]));
          if ArcBinary('=',v25,v19).V.Truth then begin
            v15.V.Put(Bool(True));
          end;
          tmp28:=v13.V.Item(v25.V.N);
          if Bool(Bool(ArcBinary('>=',CastTo(Scalar('CARDINAL'),ArcField(H,[tmp28],'key','GameBoard.key')),Num(0)).V.Truth and Bool(ArcUnary('NOT',ArcField(H,[tmp28],'on','GameBoard.on')).V.Truth or Bool(ArcField(H,[tmp28],'on','GameBoard.on').V.Truth and ArcUnary('NOT',ArcField(H,[tmp28],'press?','GameBoard.press?').V.Item(CastTo(Scalar('CARDINAL'),ArcField(H,[tmp28],'key','GameBoard.key')).V.N)).V.Truth).V.Truth).V.Truth).V.Truth and ArcUnary('NOT',H.Call('GameBoard.Full?',[])).V.Truth).V.Truth then begin
            H.Call('GameBoard.Put',[v13.V.Item(v25.V.N)]);
            ArcField(H,[tmp28],'press?','GameBoard.press?').V.Item(CastTo(Scalar('CARDINAL'),ArcField(H,[tmp28],'key','GameBoard.key')).V.N).V.Put(ArcField(H,[tmp28],'on','GameBoard.on'));
            if ArcField(H,[tmp28],'on','GameBoard.on').V.Truth then begin
              Builtin('INC',[v16]);
            end
            else begin
              Builtin('DEC',[v16]);
            end;
            H.Call('Scheduler.Send',[v18]);
            H.Call('Scheduler.Sleep',[]);
          end
          else
          if H.Call('GameBoard.Full?',[]).V.Truth then begin
            H.Call('Terminal.Write',[Character(7)]);
          end;
        end;
        H.Call('Scheduler.Sleep',[]);
        Builtin('INC',[v26]);
      until v15.V.Truth;
      while H.Call('Scheduler.Awaited',[v18]).V.Truth do begin
        ExCheckpoint;
        H.Call('Scheduler.Send',[v18]);
      end;
      p21([Bool(False)]);
      H.Call('Scheduler.InitSignal',[v27]);
      H.Call('Scheduler.Send',[v17]);
      H.Call('Scheduler.Wait',[v27]);
    end;
    function p29(const A: array of ICell): ICell; { ReadPair }
    var
      v30: ICell;
      v31: ICell;
      v32: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v30:=A[0];
      v31:=A[1];
      v32:=Scalar('BOOLEAN');
      v32.V.Put(v14);
      if ArcUnary('NOT',v32).V.Truth then begin
        p21([Bool(True)]);
      end;
      v30.V.Put(H.Call('Terminal.Read',[]));
      v31.V.Put(H.Call('Terminal.Read',[]));
      if ArcUnary('NOT',v32).V.Truth then begin
        p21([Bool(False)]);
      end;
      Builtin('ASSERT',[ArcBinary('=',v32,v14)]);
    end;
    function p33(const A: array of ICell): ICell; { LetBe }
    var
      v34: ICell;
      v35: ICell;
      v36: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v34:=A[0].V.Clone;
      v35:=A[1].V.Clone;
      v36:=A[2].V.Clone;
      Builtin('ASSERT',[ArcBinary('=',H.Lookup('GameBoard.press?').V.Item(v36.V.N),v12)]);
      v13.V.Item(v34.V.N).V.Field('key').V.Put(v36);
      v13.V.Item(v34.V.N).V.Field('on').V.Put(Bool(True));
      v13.V.Item(v35.V.N).V.Field('key').V.Put(v36);
      v13.V.Item(v35.V.N).V.Field('on').V.Put(Bool(False));
      H.Lookup('GameBoard.press?').V.Item(v36.V.N).V.Put(Bool(False));
    end;
    function p37(const A: array of ICell): ICell; { SetBreak }
    var
      v38: ICell;
      v39: ICell;
    begin
      Result:=nil;
      CheckCount(A,2);
      v38:=A[0].V.Clone;
      v39:=A[1].V.Clone;
      v19.V.Put(v39);
    end;
    function p40(const A: array of ICell): ICell; { WaitAny }
    var
      v41: ICell;
      v42: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v41:=A[0];
      v42:=ArcRecord(['key','on'],[Scalar('WORD'),Scalar('BOOLEAN')]);
      H.Call('Scheduler.Wait',[v18]);
      if v15.V.Truth then begin
        Builtin('HALT',[]);
      end;
      H.Call('GameBoard.Get',[v42]);
      v41.V.Put(v42.V.Field('key'));
      Exit(v42.V.Field('on').V.Clone);
    end;
    function p43(const A: array of ICell): ICell; { Flush }
    var
      v44: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v44:=Scalar('CARDINAL');
      while ArcBinary('>',H.Call('Scheduler.Sendings',[v18]),Num(0)).V.Truth do begin
        ExCheckpoint;
        if p40([v44]).V.Truth then begin
        end;
      end;
    end;
    function p45(const A: array of ICell): ICell; { Pressed }
    begin
      Result:=nil;
      CheckCount(A,0);
      Exit(v16.V.Clone);
    end;
    function p46(const A: array of ICell): ICell; { finish }
    begin
      Result:=nil;
      CheckCount(A,0);
      v15.V.Put(Bool(True));
      H.Call('Scheduler.Wait',[v17]);
      H.Call('Terminal.print',[TextValue(#92#114#71#97#109#101#66#111#97#114#100#32#79#70#70#92#110)]);
    end;
    function p47(const A: array of ICell): ICell; { start }
    var
      v48: ICell;
      v49: ICell;
      v50: ICell;
      tmp51: Integer;
      tmp52: Integer;
      tmp53: Integer;
      tmp54: Integer;
    begin
      Result:=nil;
      CheckCount(A,0);
      v48:=H.NewValue('Scheduler.ProcessId');
      v49:=Scalar('CHAR');
      v50:=Scalar('CARDINAL');
      v50.V.Put(Num(0));
      tmp51 := H.Lookup('GameBoard.MAXKEY').V.N;
      tmp52 := Num(1).V.N;
      while InLoop(v50,tmp51,tmp52) do begin
        ExCheckpoint;
        H.Lookup('GameBoard.press?').V.Item(v50.V.N).V.Put(v12);
        Advance(v50,tmp52);
      end;
      v49.V.Put(Character(0));
      tmp53 := Character(255).V.N;
      tmp54 := Num(1).V.N;
      while InLoop(v49,tmp53,tmp54) do begin
        ExCheckpoint;
        v13.V.Item(v49.V.N).V.Field('on').V.Put(Bool(False));
        v13.V.Item(v49.V.N).V.Field('key').V.Put(ArcUnary('-',Num(1)));
        Advance(v49,tmp54);
      end;
      H.Call('Scheduler.InitSignal',[v17]);
      H.Call('Scheduler.InitSignal',[v18]);
      v15.V.Put(Bool(False));
      v14.V.Put(Bool(False));
      v16.V.Put(Num(0));
      p37([Character(84),Character(212)]);
      v48.V.Put(H.Call('Scheduler.MakeProcess',[Callback(@p24),Builtin('ADR',[v20]),Builtin('SIZE',[v20])]));
      H.Call('Scheduler.Start',[v48]);
    end;
  begin
    Result:=nil;
    p1([]);
    v12:=CastTo(Scalar('BOOLEAN'),Num(100));
    v13:=ArcVector(Character(0),Character(255),ArcRecord(['key','on'],[Scalar('WORD'),Scalar('BOOLEAN')]));
    v14:=Scalar('BOOLEAN');
    v15:=Scalar('BOOLEAN');
    v16:=Scalar('INTEGER');
    v17:=H.NewValue('Scheduler.Signal');
    v18:=H.NewValue('Scheduler.Signal');
    v19:=Scalar('CHAR');
    v20:=ArcVector(Num(0),Num(1023),Scalar('INTEGER'));
    if ArcBinary('#',H.Call('TTYs.GetTermType',[H.Call('Scheduler.MyTask',[])]),Num(2)).V.Truth then begin
      H.Call('Terminal.print',[TextValue(#212#207#204#216#203#207#32#196#204#209#32#73#66#77#45#80#67#32#203#204#193#215#201#193#212#213#210#217)]);
      Builtin('HALT',[]);
    end;
    H.Call('Resource.Final',[Callback(@p46)]);
    p47([]);
    if Entry='Buffer' then Exit(p1(Args));
    if Entry='Raw' then Exit(p21(Args));
    if Entry='Reader' then Exit(p24(Args));
    if Entry='ReadPair' then Exit(p29(Args));
    if Entry='LetBe' then Exit(p33(Args));
    if Entry='SetBreak' then Exit(p37(Args));
    if Entry='WaitAny' then Exit(p40(Args));
    if Entry='Flush' then Exit(p43(Args));
    if Entry='Pressed' then Exit(p45(Args));
    if Entry='finish' then Exit(p46(Args));
    if Entry='start' then Exit(p47(Args));
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['GameBoard.Full?']);
  H.Require(['GameBoard.Get']);
  H.Require(['GameBoard.MAXKEY']);
  H.Require(['GameBoard.Put']);
  H.Require(['GameBoard.press?']);
  H.Require(['Resource.Final']);
  H.Require(['Scheduler.Awaited']);
  H.Require(['Scheduler.InitSignal']);
  H.Require(['Scheduler.MakeProcess']);
  H.Require(['Scheduler.MyTask']);
  H.Require(['Scheduler.ProcessId']);
  H.Require(['Scheduler.Send']);
  H.Require(['Scheduler.Sendings']);
  H.Require(['Scheduler.Signal']);
  H.Require(['Scheduler.Sleep']);
  H.Require(['Scheduler.Start']);
  H.Require(['Scheduler.Wait']);
  H.Require(['TTYs.GetTermType']);
  H.Require(['Terminal.BusyRead']);
  H.Require(['Terminal.Pressed']);
  H.Require(['Terminal.Read']);
  H.Require(['Terminal.SetMode']);
  H.Require(['Terminal.TransparentIn']);
  H.Require(['Terminal.Write']);
  H.Require(['Terminal.print']);
  Result:=Main([]);
end;
end.

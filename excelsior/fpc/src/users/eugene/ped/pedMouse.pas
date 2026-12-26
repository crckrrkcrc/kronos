unit pedMouse;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
implementation
uses ExArchive,ExKronos;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { pedMouse }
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
    v48: ICell;
    v49: ICell;
    v50: ICell;
    v51: ICell;
    v52: ICell;
    v53: ICell;
    function p12(const A: array of ICell): ICell; { di }
    begin
      Result:=nil;
      CheckCount(A,0);
      Result:=H.Call('pedMouse.CODE.di.129ff6da8d',A);
    end;
    function p13(const A: array of ICell): ICell; { ei }
    var
      v14: ICell;
    begin
      Result:=nil;
      CheckCount(A,1);
      v14:=A[0].V.Clone;
      Result:=H.Call('pedMouse.CODE.ei.0b9ad13b44',A);
    end;
    function p15(const A: array of ICell): ICell; { put }
    var
      v16: ICell;
      v17: ICell;
      v18: ICell;
      v19: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v16:=A[0].V.Clone;
      v17:=A[1].V.Clone;
      v18:=A[2].V.Clone;
      v19:=Scalar('BITSET');
      v19.V.Put(p12([]));
      if ArcBinary('#',v6.V.Field('queue'),H.Call('osKernel.QUEUE',[Scalar('ADDRESS')])).V.Truth then begin
        H.Call('osKernel.send',[v6]);
      end;
      if ArcBinary('#',v8,v4).V.Truth then begin
        v7.V.Put(v5);
        v5.V.Put(v8);
        v8.V.Put(ArcBinary('MOD',ArcBinary('+',v8,Num(1)),v1));
        v3.V.Item(v7.V.N).V.Field('dx').V.Put(v16);
        v3.V.Item(v7.V.N).V.Field('dy').V.Put(v17);
        v3.V.Item(v7.V.N).V.Field('ch').V.Put(v18);
        v9.V.Put(Bool(ArcBinary('=',v18,Character(0)).V.Truth and ArcBinary('#',v7,v4).V.Truth));
      end;
      p13([v19]);
    end;
    function p20(const A: array of ICell): ICell; { mouse }
    var
      v21: ICell;
      v22: ICell;
      v23: ICell;
      v24: ICell;
      v25: ICell;
      v26: ICell;
      tmp27: Integer;
      tmp28: Integer;
      tmp29: ICell;
      tmp30: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v21:=Scalar('BITSET');
      v22:=Scalar('INTEGER');
      v23:=Scalar('INTEGER');
      v24:=Scalar('INTEGER');
      v25:=Scalar('BITSET');
      v26:=Scalar('CHAR');
      while True do begin
        ExCheckpoint;
        H.Call('CPD.read',[v22,v23,v25]);
        if ArcUnary('NOT',H.Lookup('CPD.done')).V.Truth then begin
          Builtin('HALT',[H.Lookup('CPD.error')]);
        end;
        if Bool(ArcBinary('#',v22,Num(0)).V.Truth or ArcBinary('#',v23,Num(0)).V.Truth).V.Truth then begin
          v21.V.Put(p12([]));
          if v9.V.Truth then begin
            Builtin('INC',[v3.V.Item(v7.V.N).V.Field('dx'),v22]);
            Builtin('INC',[v3.V.Item(v7.V.N).V.Field('dy'),v23]);
          end
          else begin
            p15([v22,v23,Character(0)]);
          end;
          p13([v21]);
        end;
        if ArcBinary('#',v25,v2).V.Truth then begin
          v24.V.Put(Num(0));
          tmp27 := Num(2).V.N;
          tmp28 := Num(1).V.N;
          while InLoop(v24,tmp27,tmp28) do begin
            ExCheckpoint;
            if ArcBinary('IN',v24,ArcBinary('/',v25,v2)).V.Truth then begin
              if ArcBinary('IN',v24,v25).V.Truth then begin
                tmp29 := v24.V.Clone;
                if Matches(tmp29,Num(0),nil) then begin
                  v26.V.Put(Character(182));
                end else
                if Matches(tmp29,Num(1),nil) then begin
                  v26.V.Put(Character(182));
                end else
                if Matches(tmp29,Num(2),nil) then begin
                  v26.V.Put(Character(182));
                end else
                raise EMxFault.Create('CASE range');
                Builtin('INCL',[v2,v24]);
              end
              else begin
                tmp30 := v24.V.Clone;
                if Matches(tmp30,Num(0),nil) then begin
                  v26.V.Put(Character(183));
                end else
                if Matches(tmp30,Num(1),nil) then begin
                  v26.V.Put(Character(183));
                end else
                if Matches(tmp30,Num(2),nil) then begin
                  v26.V.Put(Character(183));
                end else
                raise EMxFault.Create('CASE range');
                Builtin('EXCL',[v2,v24]);
              end;
              p15([Num(0),Num(0),v26]);
            end;
            Advance(v24,tmp28);
          end;
        end;
      end;
    end;
    function p31(const A: array of ICell): ICell; { empty? }
    begin
      Result:=nil;
      CheckCount(A,0);
      Exit(ArcBinary('=',v4,v5).V.Clone);
    end;
    function p32(const A: array of ICell): ICell; { first }
    var
      v33: ICell;
      v34: ICell;
      v35: ICell;
    begin
      Result:=nil;
      CheckCount(A,3);
      v33:=A[0];
      v34:=A[1];
      v35:=A[2];
      v33.V.Put(v3.V.Item(v4.V.N).V.Field('dx'));
      v34.V.Put(v3.V.Item(v4.V.N).V.Field('dy'));
      v35.V.Put(v3.V.Item(v4.V.N).V.Field('ch'));
    end;
    function p36(const A: array of ICell): ICell; { drop }
    var
      v37: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v37:=Scalar('BITSET');
      v37.V.Put(p12([]));
      Builtin('ASSERT',[ArcBinary('#',v4,v5)]);
      v4.V.Put(ArcBinary('MOD',ArcBinary('+',v4,Num(1)),v1));
      if ArcBinary('=',v4,v7).V.Truth then begin
        v9.V.Put(Bool(False));
      end;
      p13([v37]);
    end;
    function p38(const A: array of ICell): ICell; { wait }
    var
      v39: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v39:=Scalar('BITSET');
      v39.V.Put(p12([]));
      if ArcBinary('=',v4,v5).V.Truth then begin
        H.Call('osKernel.wait',[v6]);
      end;
      p13([v39]);
    end;
    function p40(const A: array of ICell): ICell; { Read }
    var
      v41: ICell;
      v42: ICell;
      v43: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v41:=Scalar('INTEGER');
      v42:=Scalar('INTEGER');
      v43:=Scalar('CHAR');
      p38([]);
      p32([v41,v42,v43]);
      p36([]);
      Exit(v43.V.Clone);
    end;
    function p44(const A: array of ICell): ICell; { keyboard }
    var
      v45: ICell;
      v46: ICell;
      v47: ICell;
    begin
      Result:=nil;
      CheckCount(A,0);
      v45:=Scalar('CHAR');
      v46:=H.NewValue('defRequest.REQUEST');
      v47:=Scalar('INTEGER');
      while True do begin
        ExCheckpoint;
        v45.V.Put(Character(0));
        v46.V.Field('op').V.Put(H.Lookup('defRequest.READ'));
        v46.V.Field('buf').V.Put(Builtin('ADR',[v45]));
        v46.V.Field('pos').V.Put(Num(0));
        v46.V.Field('len').V.Put(Num(1));
        v46.V.Field('ofs').V.Put(Num(0));
        v47.V.Put(H.Call('osFiles.doio',[v11,v46]));
        if ArcBinary('#',v47,Num(0)).V.Truth then begin
          Builtin('HALT',[v47]);
        end;
        p15([Num(0),Num(0),v45]);
      end;
    end;
  begin
    Result:=nil;
    v1:=Num(32);
    v2:=Scalar('BITSET');
    v3:=ArcVector(Num(0),ArcBinary('-',v1,Num(1)),ArcRecord(['dx','dy','ch'],[Scalar('INTEGER'),Scalar('INTEGER'),Scalar('CHAR')]));
    v4:=Scalar('INTEGER');
    v5:=Scalar('INTEGER');
    v6:=H.NewValue('osKernel.signal_rec');
    v7:=Scalar('INTEGER');
    v8:=Scalar('INTEGER');
    v9:=Scalar('BOOLEAN');
    v10:=H.NewValue('osKernel.process');
    v11:=H.NewValue('osFiles.FILE');
    v48:=Scalar('INTEGER');
    v49:=Scalar('STRING');
    v50:=ArcVector(Num(0),Num(63),Scalar('CHAR'));
    v51:=Scalar('INTEGER');
    v52:=Scalar('INTEGER');
    v53:=H.NewValue('osFiles.FILE');
    H.Call('tskEnv.get_str',[H.Lookup('tskEnv.key'),v49]);
    if ArcUnary('NOT',H.Lookup('tskEnv.done')).V.Truth then begin
      Builtin('HALT',[H.Lookup('tskEnv.error')]);
    end;
    Builtin('ASSERT',[ArcBinary('=',v49.V.Item(Num(0).V.N),TextValue(#47))]);
    v53.V.Put(H.Lookup('osFiles.root'));
    v51.V.Put(Num(1));
    while True do begin
      ExCheckpoint;
      v52.V.Put(Num(0));
      while Bool(ArcBinary('#',v49.V.Item(v51.V.N),TextValue(#47)).V.Truth and ArcBinary('#',v49.V.Item(v51.V.N),Character(0)).V.Truth).V.Truth do begin
        ExCheckpoint;
        v50.V.Item(v52.V.N).V.Put(v49.V.Item(v51.V.N));
        Builtin('INC',[v51]);
        Builtin('INC',[v52]);
      end;
      v50.V.Item(v52.V.N).V.Put(Character(0));
      v48.V.Put(H.Call('osFiles.open',[v53,v11,v50,Scalar('BITSET')]));
      if ArcBinary('#',v48,Num(0)).V.Truth then begin
        Builtin('HALT',[v48]);
      end;
      if ArcBinary('=',v49.V.Item(v51.V.N),Character(0)).V.Truth then begin
        Break;
      end;
      v53.V.Put(v11);
      Builtin('INC',[v51]);
    end;
    v4.V.Put(Num(0));
    v5.V.Put(Num(0));
    v7.V.Put(Num(0));
    v8.V.Put(Num(1));
    v9.V.Put(Bool(False));
    H.Lookup('pedMouse.rel').V.Put(Bool(True));
    v2.V.Put(Scalar('BITSET'));
    H.Call('osKernel.ini_signal',[v6,Scalar('BITSET'),Num(0)]);
    v48.V.Put(H.Call('osKernel.make_process',[v10,Callback(@p44),Num(300)]));
    if ArcBinary('#',v48,Num(0)).V.Truth then begin
      Builtin('HALT',[v48]);
    end;
    H.Call('osKernel.start',[v10]);
    v48.V.Put(H.Call('osKernel.make_process',[v10,Callback(@p20),Num(300)]));
    if ArcBinary('#',v48,Num(0)).V.Truth then begin
      Builtin('HALT',[v48]);
    end;
    H.Call('osKernel.start',[v10]);
    if Entry='di' then Exit(p12(Args));
    if Entry='ei' then Exit(p13(Args));
    if Entry='put' then Exit(p15(Args));
    if Entry='mouse' then Exit(p20(Args));
    if Entry='empty?' then Exit(p31(Args));
    if Entry='first' then Exit(p32(Args));
    if Entry='drop' then Exit(p36(Args));
    if Entry='wait' then Exit(p38(Args));
    if Entry='Read' then Exit(p40(Args));
    if Entry='keyboard' then Exit(p44(Args));
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['CPD.done']);
  H.Require(['CPD.error']);
  H.Require(['CPD.read']);
  H.Require(['defRequest.READ']);
  H.Require(['defRequest.REQUEST']);
  H.Require(['osFiles.FILE']);
  H.Require(['osFiles.doio']);
  H.Require(['osFiles.open']);
  H.Require(['osFiles.root']);
  H.Require(['osKernel.QUEUE']);
  H.Require(['osKernel.ini_signal']);
  H.Require(['osKernel.make_process']);
  H.Require(['osKernel.process']);
  H.Require(['osKernel.send']);
  H.Require(['osKernel.signal_rec']);
  H.Require(['osKernel.start']);
  H.Require(['osKernel.wait']);
  H.Require(['pedMouse.CODE.di.129ff6da8d']);
  H.Require(['pedMouse.CODE.ei.0b9ad13b44']);
  H.Require(['pedMouse.rel']);
  H.Require(['tskEnv.done']);
  H.Require(['tskEnv.error']);
  H.Require(['tskEnv.get_str']);
  H.Require(['tskEnv.key']);
  Result:=Main([]);
end;
end.

unit tskEnv;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
implementation
uses ExArchive,ExKronos;
function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;
  function Main(const A: array of ICell): ICell; { tskEnv }
  var
    v1: ICell;
    function p2(const A: array of ICell): ICell; { get_str }
    var
      v3: ICell;
      v4: ICell;
      v5: ICell;
      v6: ICell;
      v7: ICell;
      v8: ICell;
      v9: ICell;
      tmp10: Integer;
      tmp11: Integer;
      tmp12: Integer;
      tmp13: Integer;
    begin
      Result:=nil;
      CheckCount(A,2);
      v3:=A[0].V.Clone;
      v4:=A[1];
      v5:=Scalar('ADDRESS');
      v6:=Scalar('INTEGER');
      v7:=Scalar('INTEGER');
      v8:=Scalar('INTEGER');
      v9:=Scalar('BOOLEAN');
      H.Lookup('tskEnv.done').V.Put(Bool(True));
      H.Call('tskEnv.STORAGE.NEW.Heap.NEW',[v4]);
      if ArcBinary('=',v3,H.Lookup('tskEnv.args')).V.Truth then begin
        v5.V.Put(H.Lookup('def_GDT.prm_a'));
        v6.V.Put(Num(0));
        while ArcBinary('#',v5.V.Deref.V.Item(v6.V.N),Character(0)).V.Truth do begin
          ExCheckpoint;
          Builtin('INC',[v6]);
        end;
        Builtin('INC',[v6]);
        H.Call('tskEnv.STORAGE.NEW.Heap.NEW',[v4,v6]);
        v7.V.Put(Num(0));
        tmp10 := Builtin('HIGH',[v4]).V.N;
        tmp11 := Num(1).V.N;
        while InLoop(v7,tmp10,tmp11) do begin
          ExCheckpoint;
          v4.V.Item(v7.V.N).V.Put(v5.V.Deref.V.Item(v7.V.N));
          Advance(v7,tmp11);
        end;
      end
      else begin
        v5.V.Put(H.Lookup('def_GDT.env_a'));
        v6.V.Put(Num(0));
        while True do begin
          ExCheckpoint;
          if ArcBinary('=',v5.V.Deref.V.Item(v6.V.N),Character(0)).V.Truth then begin
            H.Lookup('tskEnv.done').V.Put(Bool(False));
            H.Lookup('tskEnv.error').V.Put(H.Lookup('defErrors.bad_name'));
            Exit;
          end;
          v9.V.Put(Bool(True));
          v7.V.Put(Num(0));
          while True do begin
            ExCheckpoint;
            if ArcBinary('=',v5.V.Deref.V.Item(v6.V.N),TextValue(#61)).V.Truth then begin
              Builtin('INC',[v6]);
              Break;
            end;
            if ArcBinary('=',v3.V.Item(v7.V.N),Character(0)).V.Truth then begin
              v9.V.Put(Bool(False));
            end
            else begin
              v9.V.Put(Bool(v9.V.Truth and ArcBinary('=',v3.V.Item(v7.V.N),v5.V.Deref.V.Item(v6.V.N)).V.Truth));
              Builtin('INC',[v7]);
            end;
            Builtin('INC',[v6]);
          end;
          v9.V.Put(Bool(v9.V.Truth and ArcBinary('=',v3.V.Item(v7.V.N),Character(0)).V.Truth));
          if v9.V.Truth then begin
            v7.V.Put(v6);
            while ArcBinary('#',v5.V.Deref.V.Item(v7.V.N),Character(0)).V.Truth do begin
              ExCheckpoint;
              Builtin('INC',[v7]);
            end;
            Builtin('INC',[v7]);
            H.Call('tskEnv.STORAGE.NEW.Heap.NEW',[v4,ArcBinary('-',v7,v6)]);
            v8.V.Put(Num(0));
            tmp12 := Builtin('HIGH',[v4]).V.N;
            tmp13 := Num(1).V.N;
            while InLoop(v8,tmp12,tmp13) do begin
              ExCheckpoint;
              v4.V.Item(v8.V.N).V.Put(v5.V.Deref.V.Item(v6.V.N));
              Builtin('INC',[v6]);
              Advance(v8,tmp13);
            end;
            Exit;
          end
          else begin
            while ArcBinary('#',v5.V.Deref.V.Item(v6.V.N),Character(0)).V.Truth do begin
              ExCheckpoint;
              Builtin('INC',[v6]);
            end;
            Builtin('INC',[v6]);
          end;
        end;
      end;
    end;
    function p14(const A: array of ICell): ICell; { get_env }
    var
      v15: ICell;
      v16: ICell;
      v17: ICell;
      v18: ICell;
    begin
      Result:=nil;
      CheckCount(A,4);
      v15:=A[0].V.Clone;
      v16:=A[1].V.Clone;
      v17:=A[2];
      v18:=A[3];
      H.Lookup('tskEnv.done').V.Put(Bool(True));
      p2([v15,v17]);
      v18.V.Put(Bool(True));
    end;
  begin
    Result:=nil;
    v1:=H.Lookup('defErrors.ok');
    H.Lookup('tskEnv.done').V.Put(Bool(True));
    H.Lookup('tskEnv.error').V.Put(Num(0));
    if Entry='get_str' then Exit(p2(Args));
    if Entry='get_env' then Exit(p14(Args));
    if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);
  end;
begin
  if H=nil then raise EMxFault.Create('Missing archive provider');
  H.Require(['defErrors.bad_name']);
  H.Require(['defErrors.ok']);
  H.Require(['def_GDT.env_a']);
  H.Require(['def_GDT.prm_a']);
  H.Require(['tskEnv.STORAGE.NEW.Heap.NEW']);
  H.Require(['tskEnv.args']);
  H.Require(['tskEnv.done']);
  H.Require(['tskEnv.error']);
  Result:=Main([]);
end;
end.

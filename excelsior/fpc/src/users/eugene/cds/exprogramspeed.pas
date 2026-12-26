unit ExProgramSpeed;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H: TImports): Integer;
implementation
uses ExKronos;
function Run(H: TImports): Integer;
  function Main(const A: array of ICell): ICell; { Speed }
  var
    v1: ICell; { MaxReqs }
    v2: ICell; { ReqSz }
    v3: ICell; { reqs }
    v4: ICell; { ind }
    v23: ICell; { i }
    v24: ICell; { n }
    tmp25: Integer;
    tmp26: Integer;
    function proc5(const A: array of ICell): ICell; { puzzle }
    var
      v6: ICell; { i }
      v7: ICell; { j1 }
      v8: ICell; { j2 }
      v9: ICell; { tmp }
      v10: ICell; { tries }
      tmp11: Integer;
      tmp12: Integer;
      tmp13: Integer;
      tmp14: Integer;
    begin
      Result := nil;
      CheckCount(A,0);
      v6 := Scalar('INTEGER');
      v7 := Scalar('INTEGER');
      v8 := Scalar('INTEGER');
      v9 := Scalar('INTEGER');
      v10 := v1;
      v6.V.Put(Num(0));
      tmp11 := Builtin('HIGH',[v4]).V.N;
      tmp12 := Num(1).V.N;
      while InLoop(v6,tmp11,tmp12) do begin
        ExCheckpoint;
        v4.V.Item(v6.V.N).V.Put(v6);
        Advance(v6,tmp12);
      end;
      v6.V.Put(Num(0));
      tmp13 := v10.V.N;
      tmp14 := Num(1).V.N;
      while InLoop(v6,tmp13,tmp14) do begin
        ExCheckpoint;
        v7.V.Put(H.Call('Random.RanGe',[Num(0),Builtin('HIGH',[v4])]));
        v8.V.Put(H.Call('Random.RanGe',[Num(0),Builtin('HIGH',[v4])]));
        v9.V.Put(v4.V.Item(v7.V.N));
        v4.V.Item(v7.V.N).V.Put(v4.V.Item(v8.V.N));
        v4.V.Item(v8.V.N).V.Put(v9);
        Advance(v6,tmp14);
      end;
    end;
    function proc15(const A: array of ICell): ICell; { ReqMem }
    var
      v16: ICell; { i }
      tmp17: Integer;
      tmp18: Integer;
    begin
      Result := nil;
      CheckCount(A,0);
      v16 := Scalar('INTEGER');
      v16.V.Put(Num(0));
      tmp17 := Builtin('HIGH',[v3]).V.N;
      tmp18 := Num(1).V.N;
      while InLoop(v16,tmp17,tmp18) do begin
        ExCheckpoint;
        H.Call('cdsHeap.Allocate',[v3.V.Item(v16.V.N),v2]);
        Advance(v16,tmp18);
      end;
    end;
    function proc19(const A: array of ICell): ICell; { FreeMem }
    var
      v20: ICell; { i }
      tmp21: Integer;
      tmp22: Integer;
    begin
      Result := nil;
      CheckCount(A,0);
      v20 := Scalar('INTEGER');
      v20.V.Put(Num(0));
      tmp21 := Builtin('HIGH',[v3]).V.N;
      tmp22 := Num(1).V.N;
      while InLoop(v20,tmp21,tmp22) do begin
        ExCheckpoint;
        H.Call('cdsHeap.Deallocate',[v3.V.Item(v4.V.Item(v20.V.N).V.N),v2]);
        Advance(v20,tmp22);
      end;
    end;
  begin
    Result := nil;
    v1 := Num(2048);
    v2 := Num(9);
    v3 := Vector(Binary('-',v1,Num(1)).V.N+1-(Num(0).V.N),Scalar('ADDRESS'),Num(0).V.N);
    v4 := Vector(Binary('-',v1,Num(1)).V.N+1-(Num(0).V.N),Scalar('INTEGER'),Num(0).V.N);
    v23 := Scalar('INTEGER');
    v24 := Scalar('INTEGER');
    proc5([]);
    if H.Call('Args.Num?',[v24]).V.Truth then begin
      v24.V.Put(Num(1));
    end;
    v23.V.Put(Num(0));
    tmp25 := Binary('-',v24,Num(1)).V.N;
    tmp26 := Num(1).V.N;
    while InLoop(v23,tmp25,tmp26) do begin
      ExCheckpoint;
      proc15([]);
      proc19([]);
      Advance(v23,tmp26);
    end;
  end;
begin
  Result := 0;
  try
    if H=nil then raise EMxFault.Create('Missing import provider');
    H.Require(['Args.Num?','Random.RanGe','cdsHeap.Allocate','cdsHeap.Deallocate']);
    Main([]);
  except
    on E: EMxHalt do Result := E.Status;
  end;
end;
end.

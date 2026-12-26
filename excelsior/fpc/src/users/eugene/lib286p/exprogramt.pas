unit ExProgramt;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H: TImports): Integer;
implementation
uses ExKronos;
function Run(H: TImports): Integer;
  function Main(const A: array of ICell): ICell; { t }
  var
    v1: ICell; { s }
    v2: ICell; { i }
    tmp13: Integer;
    tmp14: Integer;
    function proc3(const A: array of ICell): ICell; { test_heap }
    var
      v4: ICell; { a }
      v5: ICell; { n }
      v6: ICell; { al }
      v7: ICell; { de }
      v8: ICell; { pass }
      tmp9: Integer;
      tmp10: Integer;
      tmp11: Integer;
      tmp12: Integer;
    begin
      Result := nil;
      CheckCount(A,0);
      v4 := Vector(Num(999).V.N+1-(Num(0).V.N),Scalar('ADDRESS'),Num(0).V.N);
      v5 := Scalar('INTEGER');
      v6 := Scalar('INTEGER');
      v7 := Scalar('INTEGER');
      v8 := Scalar('INTEGER');
      H.Call('Terminal.write',[TextValue(#104#101#97#112#32#116#101#115#116#13#10),Num(0),Num(11)]);
      v5.V.Put(Num(0));
      tmp9 := Builtin('HIGH',[v4]).V.N;
      tmp10 := Num(1).V.N;
      while InLoop(v5,tmp9,tmp10) do begin
        ExCheckpoint;
        v4.V.Item(v5.V.N).V.Put(Scalar('ADDRESS'));
        Advance(v5,tmp10);
      end;
      v5.V.Put(Num(0));
      v6.V.Put(Num(0));
      v7.V.Put(Num(0));
      v8.V.Put(Num(0));
      tmp11 := Num(9999).V.N;
      tmp12 := Num(1).V.N;
      while InLoop(v8,tmp11,tmp12) do begin
        ExCheckpoint;
        if Binary('=',v4.V.Item(v5.V.N),Scalar('ADDRESS')).V.Truth then begin
          H.Call('Heap.ALLOCATE',[v4.V.Item(v5.V.N),Num(4)]);
          StoreValue(v4.V.Item(v5.V.N).V.Deref,v5);
          Builtin('INC',[v6]);
        end
        else begin
          if Binary('#',Builtin('INTEGER',[v4.V.Item(v5.V.N).V.Deref]),v5).V.Truth then begin
            H.Call('Terminal.print',[TextValue(#97#91#110#93#94#35#110#92#110)]);
          end;
          H.Call('Heap.DEALLOCATE',[v4.V.Item(v5.V.N),Num(4)]);
          Builtin('INC',[v7]);
        end;
        v5.V.Put(Binary('MOD',Binary('*',Binary('+',v5,Num(13)),Num(11)),Builtin('LEN',[v4])));
        Advance(v8,tmp12);
      end;
      H.Call('Terminal.print',[TextValue(#97#108#108#111#99#32#37#100#44#32#100#101#97#108#108#111#99#32#37#100#92#110),v6,v7]);
    end;
  begin
    Result := nil;
    v1 := Scalar('STRING');
    v2 := Scalar('INTEGER');
    if H.Call('tskArgs.number',[TextValue(#110#117#109),v2]).V.Truth then begin
      H.Call('Terminal.print',[TextValue(#110#117#109#61#37#100#92#110),v2]);
    end
    else begin
      H.Call('Terminal.print',[TextValue(#110#117#109#32#117#110#100#101#102#92#110)]);
    end;
    if H.Call('tskArgs.string',[TextValue(#115#116#114),v1]).V.Truth then begin
      H.Call('Terminal.print',[TextValue(#115#116#114#61#37#115#92#110),v1]);
    end
    else begin
      H.Call('Terminal.print',[TextValue(#115#116#114#32#117#110#100#101#102#92#110)]);
    end;
    v2.V.Put(Num(0));
    tmp13 := Builtin('HIGH',[H.Lookup('tskArgs.words')]).V.N;
    tmp14 := Num(1).V.N;
    while InLoop(v2,tmp13,tmp14) do begin
      ExCheckpoint;
      H.Call('Terminal.print',[TextValue(#37#115#92#110),H.Lookup('tskArgs.words').V.Item(v2.V.N)]);
      Advance(v2,tmp14);
    end;
  end;
begin
  Result := 0;
  try
    if H=nil then raise EMxFault.Create('Missing import provider');
    H.Require(['Heap.ALLOCATE','Heap.DEALLOCATE','Terminal.print','Terminal.write','tskArgs.number','tskArgs.string','tskArgs.words']);
    Main([]);
  except
    on E: EMxHalt do Result := E.Status;
  end;
end;
end.

unit ExProgrammem_tst;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H: TImports): Integer;
implementation
uses ExKronos;
function Run(H: TImports): Integer;
  function Main(const A: array of ICell): ICell; { mem_tst }
  var
    v1: ICell; { a }
    v2: ICell; { i }
    v3: ICell; { j }
    tmp4: Integer;
    tmp5: Integer;
    tmp6: Integer;
    tmp7: Integer;
  begin
    Result := nil;
    v1 := Scalar('ADDRESS');
    v2 := Scalar('INTEGER');
    v3 := Scalar('INTEGER');
    v2.V.Put(Num(0));
    tmp4 := Num(63).V.N;
    tmp5 := Num(4).V.N;
    while InLoop(v2,tmp4,tmp5) do begin
      ExCheckpoint;
      v1.V.Put(Binary('+',H.Lookup('def_GDT.mem_a'),Binary('*',v2,Num(65536))));
      H.Call('Terminal.print',[TextValue(#37#36#50#104#48#48#48#48#58#32),Binary('+',v2,Num(16))]);
      v3.V.Put(Num(0));
      tmp6 := Num(3).V.N;
      tmp7 := Num(1).V.N;
      while InLoop(v3,tmp6,tmp7) do begin
        ExCheckpoint;
        H.Call('Terminal.print',[TextValue(#32#37#36#56#104),v1.V.Deref]);
        v1.V.Put(Binary('+',v1,Num(4)));
        Advance(v3,tmp7);
      end;
      H.Call('Terminal.print',[TextValue(#92#110)]);
      Advance(v2,tmp5);
    end;
  end;
begin
  Result := 0;
  try
    if H=nil then raise EMxFault.Create('Missing import provider');
    H.Require(['Terminal.print','def_GDT.mem_a']);
    Main([]);
  except
    on E: EMxHalt do Result := E.Status;
  end;
end;
end.

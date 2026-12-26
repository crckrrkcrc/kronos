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
    v1: ICell; { i }
    v2: ICell; { j }
    v3: ICell; { k }
    tmp4: Integer;
    tmp5: Integer;
    tmp6: Integer;
    tmp7: Integer;
  begin
    Result := nil;
    v1 := Scalar('INTEGER');
    v2 := Scalar('INTEGER');
    v3 := Scalar('INTEGER');
    v1.V.Put(Num(0));
    tmp4 := Num(127).V.N;
    tmp5 := Num(1).V.N;
    while InLoop(v1,tmp4,tmp5) do begin
      ExCheckpoint;
      H.Call('intRAM.CoreWR',[v1,Num(0)]);
      Advance(v1,tmp5);
    end;
    v1.V.Put(Num(0));
    tmp6 := Num(127).V.N;
    tmp7 := Num(1).V.N;
    while InLoop(v1,tmp6,tmp7) do begin
      ExCheckpoint;
      v2.V.Put(H.Call('intRAM.CoreRD',[v1]));
      Advance(v1,tmp7);
    end;
  end;
begin
  Result := 0;
  try
    if H=nil then raise EMxFault.Create('Missing import provider');
    H.Require(['intRAM.CoreRD','intRAM.CoreWR']);
    Main([]);
  except
    on E: EMxHalt do Result := E.Status;
  end;
end;
end.

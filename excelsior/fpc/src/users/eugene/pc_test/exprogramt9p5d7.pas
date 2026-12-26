unit ExProgramT9P5D7;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H: TImports): Integer;
implementation
uses ExKronos;
function Run(H: TImports): Integer;
  function Main(const A: array of ICell): ICell; { T9P5D7 }
  var
    v1: ICell; { A }
    v2: ICell; { D }
    tmp3: Integer;
    tmp4: Integer;
    tmp5: ICell;
  begin
    Result := nil;
    v1 := Scalar('INTEGER');
    v2 := Scalar('INTEGER');
    v2.V.Put(Num(0));
    tmp3 := Num(1).V.N;
    tmp4 := Num(1).V.N;
    while InLoop(v2,tmp3,tmp4) do begin
      ExCheckpoint;
      tmp5 := v2.V.Clone;
      if Matches(tmp5,Num(0),nil) then begin
        v1.V.Put(Num(1));
      end else
      if Matches(tmp5,Num(1),nil) then begin
        v1.V.Put(Num(2));
      end else
      if Matches(tmp5,Num(2),nil) then begin
        v1.V.Put(Num(3));
      end else
      raise EMxFault.Create('CASE range');
      Advance(v2,tmp4);
    end;
    H.Call('InOut.WriteString',[TextValue(#80#69#82#77#73#84#83#32#73#77#80#79#83#83#73#66#76#69#32#67#65#83#69#32#76#65#66#69#76#46#46#46#57#46#53#45#55),Num(38)]);
  end;
begin
  Result := 0;
  try
    if H=nil then raise EMxFault.Create('Missing import provider');
    H.Require(['InOut.WriteString']);
    Main([]);
  except
    on E: EMxHalt do Result := E.Status;
  end;
end;
end.

unit ExProgramtt;
{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}
interface
uses ExValues;
function Run(H: TImports): Integer;
implementation
uses ExKronos;
function Run(H: TImports): Integer;
  function Main(const A: array of ICell): ICell; { tt }
  var
    v1: ICell; { i }
    tmp2: ICell;
  begin
    Result := nil;
    v1 := Scalar('INTEGER');
    tmp2 := v1.V.Clone;
    if Matches(tmp2,Num(2),nil) then begin
      v1.V.Put(Num(2));
    end else
    if Matches(tmp2,Num(4),nil) then begin
      v1.V.Put(Num(4));
    end else
    if Matches(tmp2,Num(5),nil) then begin
      v1.V.Put(Num(5));
    end else
    begin
      v1.V.Put(Unary('-',Num(1)));
    end;
  end;
begin
  Result := 0;
  try
    Main([]);
  except
    on E: EMxHalt do Result := E.Status;
  end;
end;
end.

program UsrPedGD;
{$mode objfpc}{$H+}
uses SysUtils;

function IntegerRoot(N: Integer): Integer;
begin
  Result:=0;
  while Sqr(Result+1)<=N do Inc(Result);
end;

function Decimal(N: Cardinal): ShortString;
var Tens: Cardinal;
begin
  Tens:=N div 10;
  Result[0]:=Chr(1+Ord(Tens<>0));
  if Tens<>0 then Result[1]:=Chr(Ord('0')+Tens);
  Result[Length(Result)]:=Chr(Ord('0')+N-Tens*10);
end;

{ For roots of 0..20 the original %g truncates to hundredths and
  omits trailing zeros. }
function RootText(X: Single): ShortString;

  function NextDigit: AnsiChar;
  begin
    Result:='0';
    while X>=1 do begin
      X:=X-1;
      Inc(Result);
    end;
    X:=X*10;
  end;

begin
  Result[1]:=NextDigit;
  Result[2]:='.';
  Result[3]:=NextDigit;
  Result[4]:=NextDigit;
  if Result[4]<>'0' then Result[0]:=#4
  else if Result[3]<>'0' then Result[0]:=#3
  else Result[0]:=#1;
end;

procedure Table;
var I: Integer;
begin
  for I:=0 to 20 do
    WriteLn(Decimal(I):4,' ',Decimal(IntegerRoot(I)):4,' ',RootText(Sqrt(Single(I))):10);
end;

begin
  Table;
end.

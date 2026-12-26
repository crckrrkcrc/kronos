unit ExKronos;
{$mode objfpc}
interface

type
  TExWord = Cardinal;
  TExInteger = LongInt;
  TExBits = type TExWord;
  TExAddress = type TExWord; { Word index in Kronos memory, never a host pointer. }
  TExChar = AnsiChar;

{$if (SizeOf(TExWord) <> 4) or (SizeOf(TExInteger) <> 4) or (SizeOf(TExChar) <> 1)}
  {$fatal Unsupported Kronos type widths}
{$endif}

type TExTickHook = procedure of object;

threadvar
  ExTickHook: TExTickHook;

procedure ExCheckpoint; inline;

type TDivision = (kdDiv,kdMod,kdQuot,kdRem);
function KronosDivide(A,B: LongInt; Operation: TDivision): LongInt;

implementation

function KronosDivide(A,B: LongInt; Operation: TDivision): LongInt;
var Q,R: Int64;
begin
  { DIV rounds down, QUOT truncates. Widen before dividing MININT by -1. }
  Q := Int64(A) div B;
  R := Int64(A) mod B;
  if (Operation in [kdDiv,kdMod]) and (R<>0) and ((R<0)<>(B<0)) then
  begin
    Dec(Q);
    Inc(R,B);
  end;
  if Operation in [kdDiv,kdQuot] then Result := LongInt(Q)
  else Result := LongInt(R);
end;


procedure ExCheckpoint;
begin
  if Assigned(ExTickHook) then ExTickHook();
end;

end.

unit ExRandom;
{$mode objfpc}{$modeswitch advancedrecords}
interface
uses ExKronos;

type
  { Each task owns its two independent sequences. }
  TExRandom = record
  private
    State,State16: QWord;
    class function Advance(var Value: QWord): TExWord; static;
    procedure Skip(Seed: TExWord);
  public
    procedure Reset;
    procedure Init(Seed: TExWord);
    procedure Init16(Seed: TExWord);
    procedure Random(out X: TExWord);
    procedure Rand16(var X: TExWord);
  end;

implementation

const Initial = $330E;

procedure TExRandom.Reset;
begin
  State := Initial;
  State16 := Initial;
end;

class function TExRandom.Advance(var Value: QWord): TExWord;
const Multiplier = QWord($5DEECE66D);
var I,J: Integer;
    Product,Lo,Hi: QWord;
begin
  { Random.m computes the product a byte column at a time. The reference
    VM's ADD wraps each word without setting the process T register.
    Preserve the high part of each column but never propagate carries
    between the two accumulators. Only six bytes survive the final mask. }
  Lo := 11;
  Hi := 0;
  for J := 0 to 5 do
  begin
    Product := 0;
    for I := 0 to J do
      Inc(Product,((Value shr (8*I)) and 255) *
                  ((Multiplier shr (8*(J-I))) and 255));
    Product := Product shl (8*J);
    Inc(Lo,Product and $FFFFFFFF);
    Inc(Hi,Product shr 32);
  end;
  Value := ((Hi and $FFFF) shl 32) or (Lo and $FFFFFFFF);
  Result := Value shr 16;
end;

procedure TExRandom.Random(out X: TExWord);
begin
  X := Advance(State);
end;

procedure TExRandom.Rand16(var X: TExWord);
begin
  { The original writes only the low two bytes of the caller's word. }
  X := (X and $FFFF0000) or (Advance(State16) and $FFFF);
end;

procedure TExRandom.Skip(Seed: TExWord);
var I,N: Integer;
    X: TExWord;
begin
  N := LongInt(Seed) mod 153;
  if N < 0 then Inc(N,153);
  for I := 0 to N do Random(X);
  N := (X shr 27) and 15;
  for I := 0 to N do Random(X);
end;

procedure TExRandom.Init(Seed: TExWord);
begin
  State := Initial;
  Skip(Seed);
end;

procedure TExRandom.Init16(Seed: TExWord);
begin
  State16 := Initial;
  { Both delay loops in Random.init16 call random, not rand16. }
  Skip(Seed);
end;
end.

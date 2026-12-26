unit ExMemory;
{$mode objfpc}
interface

uses ExKronos;

type
  TExMemory = class
  private
    FData: array of Byte;
    function Position(A: TExAddress; Offset, Count: Int64): SizeInt;
  public
    constructor Create(Words: Cardinal);
    function ReadWord(A: TExAddress): TExWord;
    procedure WriteWord(A: TExAddress; Value: TExWord);
    procedure MoveWords(Dest, Source: TExAddress; Words: TExInteger);
    procedure CMove(Dest: TExAddress; DestOffset: TExInteger;
                    Source: TExAddress; SourceOffset, Count: TExInteger);
    procedure FillWords(A: TExAddress; Words: TExInteger; Value: TExWord);
    procedure ZeroWords(A: TExAddress; Words: TExInteger);
  end;

implementation
uses SysUtils;

constructor TExMemory.Create(Words: Cardinal);
begin
  inherited Create;
  if Words > $40000000 then
    raise ERangeError.Create('Invalid Kronos memory size');
  SetLength(FData, Int64(Words)*4);
end;

function TExMemory.Position(A: TExAddress; Offset, Count: Int64): SizeInt;
var P: Int64;
begin
  { VM MOVE strips the two high tag bits before addressing words. }
  P := Int64(A and $3FFFFFFF)*4 + Offset;
  if (P < 0) or (Count < 0) or (P + Count > Length(FData)) then
    raise ERangeError.Create('Kronos memory range');
  Result := P;
end;

function TExMemory.ReadWord(A: TExAddress): TExWord;
var P: SizeInt;
begin
  P := Position(A, 0, 4);
  Result := FData[P] or (TExWord(FData[P+1]) shl 8) or
            (TExWord(FData[P+2]) shl 16) or (TExWord(FData[P+3]) shl 24);
end;

procedure TExMemory.WriteWord(A: TExAddress; Value: TExWord);
var P, I: SizeInt;
begin
  P := Position(A, 0, 4);
  for I := 0 to 3 do
    FData[P+I] := Byte(Value shr (8*I));
end;

procedure TExMemory.MoveWords(Dest, Source: TExAddress; Words: TExInteger);
var D, S, I, Count: SizeInt;
begin
  if Words = 0 then Exit;
  D := Position(Dest, 0, Int64(Words)*4);
  S := Position(Source, 0, Int64(Words)*4);
  Count := Int64(Words)*4;
  { Forward copy is essential for lowLevel._fill with Dest = Source + 1. }
  for I := 0 to Count-1 do FData[D+I] := FData[S+I];
end;

procedure TExMemory.CMove(Dest: TExAddress; DestOffset: TExInteger;
                          Source: TExAddress; SourceOffset, Count: TExInteger);
var D, S, I: SizeInt;
begin
  if Count <= 0 then Exit;
  D := Position(Dest, DestOffset, Count);
  S := Position(Source, SourceOffset, Count);
  for I := 0 to Count-1 do FData[D+I] := FData[S+I];
end;

procedure TExMemory.FillWords(A: TExAddress; Words: TExInteger; Value: TExWord);
begin
  if Words <= 0 then Exit;
  Position(A, 0, Int64(Words)*4);
  WriteWord(A, Value);
  if Words > 1 then MoveWords((A and $3FFFFFFF)+1, A, Words-1);
end;

procedure TExMemory.ZeroWords(A: TExAddress; Words: TExInteger);
begin
  FillWords(A, Words, 0);
end;

end.

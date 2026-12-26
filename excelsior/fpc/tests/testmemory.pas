program TestMemory;
{$mode objfpc}
uses SysUtils, ExMemory;

var
  M: TExMemory;
  I, J: Integer;
  Expected: Cardinal;

procedure Check(Condition: Boolean; const Msg: string);
begin
  if not Condition then raise Exception.Create(Msg);
end;

procedure BadRange(N: Integer);
begin
  try
    case N of
      0: M.MoveWords(0, 1, -1);
      1: M.MoveWords(0, 7, 2);
      2: M.CMove(7, 3, 0, 0, 2);
      3: M.CMove(0, 0, 0, -1, 1);
      4: M.FillWords(7, 2, 1);
      5: M.WriteWord($3FFFFFFF, 0);
      6: M.MoveWords(0, 0, High(LongInt));
    end;
  except
    on ERangeError do Exit;
  end;
  raise Exception.Create('Expected range error ' + IntToStr(N));
end;

begin
  M := TExMemory.Create(8);
  try
    M.WriteWord(0, $FEDCBA98);
    M.MoveWords(1, $C0000000, 7);
    for I := 0 to 7 do Check(M.ReadWord(I) = $FEDCBA98, 'forward word copy');
    M.ZeroWords(1, 6);
    Check((M.ReadWord(1) = 0) and (M.ReadWord(6) = 0), 'zero');
    M.MoveWords(0, 1, 7);
    Check((M.ReadWord(0) = 0) and (M.ReadWord(6) = $FEDCBA98), 'reverse overlap');
    M.WriteWord(0, $04030201);
    for I := 0 to 3 do
      for J := 0 to 3 do
      begin
        M.ZeroWords(1, 1);
        M.CMove(1, I, 0, J, 1);
        Expected := Cardinal(J+1) shl (I*8);
        Check(M.ReadWord(1) = Expected, 'byte order');
      end;
    M.CMove(0, 1, 0, 0, 7);
    Check(M.ReadWord(1) = $01010101, 'forward byte copy');
    M.MoveWords(99, 99, 0);
    M.CMove(99, 0, 99, 0, 0);
    M.FillWords(7, 1, $11111111);
    for I := 0 to 6 do BadRange(I);
    Check(M.ReadWord(7) = $11111111, 'invalid fill modified memory');
  finally
    M.Free;
  end;
  WriteLn('ExMemory: OK');
end.

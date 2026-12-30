program UsrSpeed;
{$mode objfpc}{$H+}{$B-}
uses StdIO, tskArgs;

const
  MaxReqs = 2048;
  ReqSize = 9; { words }
type
  PBlock = ^TBlock;
  TBlock = record
    Next: PBlock;
    Data: array[1..ReqSize-1] of LongInt
  end;

{$I usrfirstnumber.inc}

procedure Run;
var Pool: array[0..MaxReqs-1] of TBlock;
    Reqs: array[0..MaxReqs-1] of PBlock;
    Order: array[0..MaxReqs-1] of Integer;
    Free,Block: PBlock;
    Seed: Cardinal;
    I,J,K,Swap,Pass,Count: Integer;

  function Index: Integer;
  begin
    Seed:=Seed xor (Seed shl 13);
    Seed:=Seed xor (Seed shr 17);
    Seed:=Seed xor (Seed shl 5);
    Result:=Seed and High(Order)
  end;

begin
  Free:=nil;
  for I:=0 to High(Pool) do begin
    Pool[I].Next:=Free;
    Free:=@Pool[I];
    Order[I]:=I
  end;
  { As in both Speed.m editions, shuffle once before the allocation loop. }
  Seed:=1;
  for I:=0 to MaxReqs do begin
    J:=Index; K:=Index;
    Swap:=Order[J]; Order[J]:=Order[K]; Order[K]:=Swap
  end;
  Count:=FirstNumber(1);
  for Pass:=1 to Count do begin
    for I:=0 to High(Reqs) do begin
      if Free=nil then Fail('speed: exhausted pool');
      Reqs[I]:=Free;
      Free:=Free^.Next
    end;
    for I:=0 to High(Reqs) do begin
      J:=Order[I];
      Block:=Reqs[J];
      if Block=nil then Fail('speed: duplicate release');
      Reqs[J]:=nil;
      Block^.Next:=Free;
      Free:=Block
    end
  end;
  for I:=0 to High(Pool) do begin
    if Free=nil then Fail('speed: lost block');
    Free:=Free^.Next
  end;
  if Free<>nil then Fail('speed: corrupt pool')
end;

begin
  Run
end.

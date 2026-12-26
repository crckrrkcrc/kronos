unit ExPreemptProbe;
{$mode objfpc}{$H+}
interface

procedure AdvanceRounds(var Progress, Peer: Integer; Id: Integer);
procedure Compute(var Count: Integer);

procedure RunCleanup(var Started, Finished, Count: Integer);

implementation

procedure AdvanceRounds(var Progress, Peer: Integer; Id: Integer);
var
  I, Round: Integer;
begin
  Round := 0;
  for I := 1 to 5000000 do begin
    if Peer+1-Id>Round then begin
      Inc(Round);
      Progress := Round;
      if Round=4 then Break;
    end;
  end;
end;

procedure Compute(var Count: Integer);
begin
  while Count<5000000 do Inc(Count);
end;

procedure ComputeCleanup(var Count, Finished: Integer);
begin
  Compute(Count);
  if Count=5000000 then Inc(Finished);
end;

procedure RunCleanup(var Started, Finished, Count: Integer);
begin
  try
    Count := 0;
  finally
    Inc(Started);
    ComputeCleanup(Count,Finished);
  end;
end;

end.

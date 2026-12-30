procedure RunLegacy(var PC: Integer; const D: TDirectContext);
var Wait,Delay,Key: Integer;
    Start: Cardinal;

  function Remaining: Integer;
  var Elapsed: Int64;
  begin
    { The host clock wraps at 32 bits. A nonnegative delay fits 31 bits. }
    Elapsed := Int64(Cardinal(D.Service(devTicks,0,0)))-Start;
    if Elapsed<0 then Inc(Elapsed,Int64(1) shl 32);
    if Elapsed>=Wait then Exit(0);
    Result := Wait-Integer(Elapsed);
  end;

begin
  case PC of
    1: begin
      Wait := D.Argument();
      if Wait>=0 then Start := Cardinal(D.Service(devTicks,0,0));
      repeat
        Delay := -1;
        if Wait>=0 then begin
          Delay := Remaining;
          if Delay>16 then Delay := 16;
        end;
        Key := D.Service(devPump,Delay,0);
        if Key<0 then begin D.Finish(); Exit end;
      until (Key<>0) or ((Wait>=0) and (Remaining=0));
      D.ResultWord(Key);
    end;
    2: D.Service(devTone,D.Argument(),0);
  else D.Trap(1) end;
  D.ReturnFrame();
end;

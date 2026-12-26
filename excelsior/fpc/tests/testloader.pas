program TestLoader;
{$mode objfpc}{$H+}
uses cthreads, SysUtils, ExKernel, ExLoader, ExLoadCount;

var
  K: TExKernel;
  L: TExLoader;
  Stop, Done: TExSignal;
  Trace, Finish: array[1..2] of string;
  Expected, Line, Events: string;
  I: Integer;

procedure Check(Ok: Boolean; const Msg: string);
begin
  if not Ok then raise Exception.Create(Msg);
end;

procedure Count(T: TExTask; Tag: Char);
begin
  Trace[T.Arg] := Trace[T.Arg] + Tag + ' ' + IntToStr(ExLoadCount.Next()) + #10;
  T.Kernel.Delay(0);
end;

procedure InitA(T: TExTask);
begin
  Check(T.Slot('loadref',0)^.WordValue = 0, 'initial private slot');
  T.Slot('loadref',0)^.WordValue := T.Arg;
  Inc(T.Slot('shared',0)^.WordValue);
  Count(T,'A');
end;

procedure InitB(T: TExTask);
begin
  Check(T.Slot('shared',0)^.WordValue = 2, 'tasks did not overlap');
  Count(T,'B');
end;

procedure RunCommand(T: TExTask);
begin
  Check(T.Slot('loadref',0)^.WordValue = T.Arg, 'private slot changed');
  Count(T,'M');
end;

procedure FiniA(T: TExTask);
begin
  Finish[T.Arg] := Finish[T.Arg] + 'A';
end;

procedure FiniB(T: TExTask);
begin
  Finish[T.Arg] := Finish[T.Arg] + 'B';
end;

procedure FiniMain(T: TExTask);
begin
  Finish[T.Arg] := Finish[T.Arg] + 'M';
end;

procedure TestCopies;
begin
  L := TExLoader.Create;
  try
    ExLoadCount.RegisterNative(L);
    L.RegisterModule('LoadA',['LoadCount'],0,@InitA,@FiniA);
    L.RegisterModule('LoadB',['LoadCount'],0,@InitB,@FiniB);
    L.RegisterShared('shared',1);
    L.RegisterModule('loadref',['LoadA','LoadB','LoadCount','shared'],1,nil,@FiniMain,@RunCommand);
    L.Start(K,'loadref',1,Done);
    L.Start(K,'loadref',2,Done);
  finally
    L.Free;
  end;
  K.Run;
  Check(Done.Pending = 2, 'missing completion');
  for I := 1 to 2 do
  begin
    Check(Trace[I] = Expected, 'VM mismatch ' + Trace[I]);
    Check(Finish[I] = 'MBA', 'finalizer order');
  end;
end;

procedure BackEdge(T: TExTask);
begin
  Check(T.Slot('Shell',0)^.WordValue = 0, 'cycle binding');
  T.Slot('Shell',0)^.WordValue := 17;
  Events := Events + 'b';
end;

procedure Ready(T: TExTask);
begin
  Check(T.Slot('Shell',0)^.WordValue = 17, 'cycle data');
  Events := Events + 'a';
end;

procedure RunCycle(T: TExTask);
begin
  try
    T.Slot('Shell',1);
    Check(False,'slot overflow');
  except on E: ELoadError do ; end;
  Events := Events + 'm';
end;

procedure FailInit(T: TExTask);
begin
  raise Exception.Create('init failure');
end;

procedure FailFini(T: TExTask);
begin
  Events := Events + 'f';
  raise Exception.Create('cleanup failure');
end;

procedure ReleaseData(T: TExTask);
begin
  Events := Events + 'r';
end;

procedure Command(T: TExTask);
begin
  case T.Arg of
    1: raise Exception.Create('command failure');
    2: Stop.Wait;
  end;
end;

procedure Reject(const Name, Reason: string);
begin
  try
    L.Start(K,Name);
    Check(False,'accepted ' + Name);
  except on E: ELoadError do Check(Pos(Reason,E.Message)>0,E.Message); end;
  Check(K.LiveCount = 0,'incomplete link scheduled');
end;

procedure ExpectFailure(const Reason, Order: string);
begin
  Events := '';
  try
    K.Run;
    Check(False,'missing ' + Reason);
  except on E: EProcessFailed do Check(Pos(Reason,E.Message)>0,E.Message); end;
  Check(Events = Order,'cleanup sequence ' + Events);
end;

begin
  Expected := '';
  while not EOF do
  begin
    ReadLn(Line);
    Expected := Expected + Line + #10;
  end;
  try
    ExLoadCount.Next();
    Check(False,'context outside task');
  except on E: ELoadError do ; end;
  K := TExKernel.Create;
  try
    Done := K.NewSignal;
    Stop := K.NewSignal;
    TestCopies;
    L := TExLoader.Create;
    try
      L.RegisterModule('Shell',['shell'],1,@Ready,nil,@RunCycle);
      L.RegisterModule('shell',['Shell'],0,@BackEdge);
      L.RegisterModule('broken',['Shell','absent'],0,nil,nil,@Command);
      try
        L.RegisterShared('shell',1);
        Check(False,'accepted duplicate');
      except on E: ELoadError do ; end;
      Reject('shell','Not a command');
      Reject('SHELL','Unknown command');
      Reject('Shell.COD','.cod');
      Reject('broken','absent');
      Check(Events = '', 'initialized before link completed');
      for I := 1 to 50 do
      begin
        Events := '';
        L.Start(K,'Shell');
        K.Run;
        Check((Events = 'bam') and (K.LiveCount = 0),'cycle or leak');
      end;
      L.RegisterModule('data',[],0,nil,@ReleaseData);
      L.RegisterModule('badinit',['data'],0,@FailInit,@FailFini,@Command);
      L.RegisterModule('badexit',['data'],0,nil,@FailFini,@Command);
      L.RegisterModule('wait',['data'],0,nil,nil,@Command);
      L.Start(K,'badinit');
      ExpectFailure('init failure','r');
      L.Start(K,'badexit',1,Done);
      L.Start(K,'Shell');
      ExpectFailure('command failure','fr');
      Check(Done.Pending = 3,'missing failure signal');
      K.Run;
      Check(Events = 'frbam','unrelated task lost');
      L.Start(K,'badexit');
      ExpectFailure('cleanup failure','fr');
      Events := '';
      L.Start(K,'wait',2);
      Check(K.Step and (Events = '') and (K.LiveCount = 1),'not parked');
    finally
      L.Free;
    end;
  finally
    K.Free;
  end;
  Check(Events = 'r','shutdown cleanup');
  WriteLn('Loader OK');
end.

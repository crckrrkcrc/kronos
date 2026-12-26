program TestSystem;
{$mode objfpc}{$H+}
uses cthreads, SysUtils, ExKernel, ExKronos, ExMetrics, ExStatistics,
     ExLowLevel, ExTime, ExMyEditor, ExDebug;

procedure Check(B: Boolean);
begin
  if not B then raise Exception.Create('system check failed');
end;

procedure Compare(A,B,C: Integer);
var X,Y,Z: Integer;
begin
  ReadLn(X,Y,Z);
  if (X <> A) or (Y <> B) or (Z <> C) then
    raise Exception.CreateFmt('Expected %d %d %d, got %d %d %d',[X,Y,Z,A,B,C]);
end;

function LastLine: TExInteger;
begin
  Result := 47;
end;

procedure CheckEditor;
var A,B: TCallbacks;
begin
  ExMyEditor.Init(A);
  ExMyEditor.Init(B);
  A.f_start();
  Check(A.f_onread([]) and A.f_onwrite([],False) and A.f_onbreak());
  A.f_last := @LastLine;
  Check(A.f_last() = 47);
  try
    B.f_last();
    Halt(2);
  except
    on E: ERangeError do Check(Pos('51h',E.Message)>0);
  end;
  ExDebug.Print([],[]);
end;

procedure CheckServices;
var R: TSystemSnapshot;
    A,B: TExWord;
    Data: array[0..3] of TExWord;
    Memory: TLowLevel;
begin
  R := Default(TSystemSnapshot);
  R.Version := 1310;
  R.Timer := 12000;
  R.Tick := TickMilliseconds;
  R.Free := 700;
  R.Disk.SectorsWritten := 345;
  ExStatistics.Get(R,os_vers,A);
  ExStatistics.Get(R,0,B);
  Compare(A,B,VMCPU);
  ExStatistics.Get(R,os_runtime,A);
  Check(A=240);
  ExStatistics.Get(R,mem_free,A);
  Check(A=700);
  ExStatistics.Get(R,fs_dkwrite,A);
  Check(A=345);
  ExLowLevel.Fill(Data,17);
  A := Data[3];
  ExLowLevel.Zero(Data);
  Compare(A,Data[0],Data[3]);
  Memory := TLowLevel.Create(5);
  try
    Memory._Fill(1,4,41);
    Memory._Zero(2,1);
    Memory.Move(2,1,3);
    Check(Memory.ReadWord(4)=41);
  finally
    Memory.Free;
  end;
  try
    ExLowLevel.Quit;
    Halt(3);
  except
    on EExQuit do ;
  end;
end;

procedure WaitTwoTicks(K: TExKernel; Arg: TExWord);
begin
  ExTime.Delay(K,21,tuMilisec);
end;

procedure CheckClock;
var K: TExKernel;
    A,B: Integer;
begin
  Compare(Eval(tuTick,1,tuMilisec),Eval(tuMilisec,21,tuTick),Eval(tuMicrosec,1,tuSec));
  Compare(Eval(tuSec,61,tuMinute),Eval(tuMinute,1,tuSec),Eval(tuHour,1,tuMinute));
  A := PackTime(2000,2,29,23,59,59);
  Compare(Day(0),A,Day(A));
  ScanDate(B,'29/02/2000',True);
  Compare(B,PackTime(2001,2,29,0,0,0),PackTime(1986,1,1,0,0,0));
  K := TExKernel.Create;
  try
    SetTime(K,A);
    K.Advance(50);
    Check(ExTime.Time(K)=A+1);
    SetZone(K,1);
    Check((Zone(K)=1) and (ExTime.Time(K)=A+1-3600));
    K.Spawn(@WaitTwoTicks);
    K.Run;
    Check(SysTime(K,tuMilisec)=1040);
    try
      SetZone(K,13);
      Halt(4);
    except
      on ERangeError do Check(Zone(K)=1);
    end;
  finally
    K.Free;
  end;
end;

begin
  CheckEditor;
  CheckServices;
  CheckClock;
  WriteLn('System: six VM rows, memory, clock, statistics and editor hooks OK');
end.

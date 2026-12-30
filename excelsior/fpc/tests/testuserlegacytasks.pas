program TestUserLegacyTasks;
{$mode objfpc}{$H+}{$C+}{$B-}
uses SysUtils, ExCodeTypes, ExLibInit, ExUserDirect,
     ExAot851_LegacyScheduler, ExAot854_LegacycdsHeap, ExAot856_LegacyResource;

const
  Base = 8;
  Dest = 24;
type
  EGuestTrap = class(Exception);
  TRunner = procedure(var PC: Integer; const D: TDirectContext);
var
  D: TDirectContext;
  Mem: array[0..63] of LongInt;
  Stack: array[0..1] of Integer;
  SP,Op,First,Second: Integer;
  Returned: Boolean;
  Scheduler,Heap,Resource: TCodeModule;

procedure Trap(Code: Integer); cdecl;
begin raise EGuestTrap.CreateFmt('MX trap %d',[Code]) end;

function Pop: Integer; cdecl;
begin
  Assert(SP>0);
  Dec(SP);
  Result := Stack[SP];
end;

procedure ReturnFrame; cdecl;
begin
  Assert((SP=0) and not Returned);
  Returned := True;
end;

function Service(Code,A,B: Integer): Integer; cdecl;
begin
  Assert((SP=0) and (Op=0));
  Op := Code;
  First := A;
  Second := B;
  case Code of
    ioObtainWords,ioReleaseWords: begin
      Assert(A=Dest);
      if (B<0) or (B>D.Limit) then Trap(2);
    end;
    ioRegisterFinal: Assert(B=0);
    ioWaitSignal: begin
      Assert(B=0);
      if A<>Mem[Base+2] then Trap(2);
    end;
  else Trap(1) end;
  Result := 0;
end;

procedure Call(const Image: TCodeModule; Run: TRunner; Number: Integer;
               const Args: array of Integer; Valid: Boolean=True);
var PC,I: Integer;
begin
  SP := Length(Args);
  for I := 0 to SP-1 do Stack[I] := Args[I];
  Returned := False;
  Op := 0;
  PC := PLongInt(@Image.Data[64+4*Image.Pool])[Number];
  Assert(PC=Number);
  try
    Run(PC,D);
    Assert(Valid and Returned and (SP=0));
  except
    on EGuestTrap do Assert(not Valid and not Returned);
  end;
end;

procedure TestHeap;
var I: Integer;
begin
  Assert((Heap.Name='@cdsHeap') and (Heap.Procs=4));
  for I := 1 to 2 do begin
    Call(Heap,@Run854,I,[Dest,7]);
    Assert((Op=ioObtainWords) and (First=Dest) and (Second=7));
  end;
  Call(Heap,@Run854,3,[Dest,7]);
  Assert((Op=ioReleaseWords) and (First=Dest) and (Second=7));
  Call(Heap,@Run854,1,[Dest,0]);
  Assert((Op=ioObtainWords) and (Second=0));
  Call(Heap,@Run854,1,[Dest,-1],False);
  Assert((Op=ioObtainWords) and (Second=-1));
  Call(Heap,@Run854,3,[Dest,High(Integer)],False);
  Assert((Op=ioReleaseWords) and (Second=High(Integer)));
end;

procedure TestFinals;
const LegacyBase = 3;
var Modules: array[0..3] of TCodeModule;
    Globals: array[0..3] of Integer;
    Finals: array of Integer;

  procedure Trap(const Why: string);
  begin raise EGuestTrap.Create(Why) end;

  {$I ../runtime/exlegacyfinal.inc}

  procedure Reject(Token: Integer);
  begin
    try
      RegisterLegacyFinal(Token);
      Assert(False);
    except
      on EGuestTrap do Assert((Length(Finals)=1) and (Finals[0]=$01000001));
    end;
  end;

begin
  Modules[0].Procs := 2;
  Modules[1].Procs := 2;
  Modules[2].Procs := 3;
  Modules[3].Procs := 2;
  Globals[0] := 8;
  Globals[1] := 0;
  Globals[2] := 20;
  Globals[3] := 30;
  RegisterLegacyFinal($01000001);
  Reject(0);
  Reject($01000002);
  Reject($02000001);
  Reject($01000004);
  RegisterLegacyFinal($02000003);
  Assert((Length(Finals)=2) and (Finals[1]=$02000003) and (Finals[0]=$01000001));
end;

procedure TestResource;
const Tokens: array[0..1] of Integer = ($01000112,LongInt($F2000001));
var Token: Integer;
begin
  Assert((Resource.Name='@Resource') and (Resource.Procs=2));
  for Token in Tokens do begin
    Call(Resource,@Run856,1,[Token]);
    Assert((Op=ioRegisterFinal) and (First=Token));
  end;
end;

procedure TestScheduler;
begin
  Assert((Scheduler.Name='@Scheduler') and (Scheduler.Procs=2));
  Mem[Base+2] := Base+3;
  { tl calls Wait(VAR s) with the address of the exported variable. }
  Call(Scheduler,@Run851,1,[Base+2]);
  Assert((Op=ioWaitSignal) and (First=Base+3));
  Call(Scheduler,@Run851,1,[Base+3]);
  Assert((Op=ioWaitSignal) and (First=Base+3));
  Call(Scheduler,@Run851,1,[Base+4],False);
  Assert((Op=ioWaitSignal) and (First=Base+4));
end;

begin
  D.MX := @Mem[0];
  D.Limit := Length(Mem);
  D.GlobalBase := Base;
  D.GlobalLimit := 11;
  D.Argument := @Pop;
  D.Trap := @Trap;
  D.ReturnFrame := @ReturnFrame;
  D.Service := @Service;
  Init851(Scheduler);
  Init854(Heap);
  Init856(Resource);
  TestHeap;
  TestFinals;
  TestResource;
  TestScheduler;
  WriteLn('Legacy word allocation, finalizer tokens and both timer signal forms OK');
end.

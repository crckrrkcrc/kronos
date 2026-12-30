program TestUserLegacyReactions;
{$mode objfpc}{$H+}{$C+}{$B-}
uses SysUtils, ExCodeTypes, ExLibInit, ExUserDirect,
     ExAot850_LegacyModelPbl, ExAot865_LegacyintExcp;

const Floor = 8;
      GuestNil = $7FFFFF80;
type EGuestTrap = class(Exception);
     TRunner = procedure(var PC: Integer; const D: TDirectContext);
var D: TDirectContext;
    Model,Interrupts: TCodeModule;
    Mem: array[0..127] of Integer;
    Stack: array[0..7] of Integer;
    Current,L,S,PC,Mask,SP: Integer;
    Reactions: array of record
      Address,ModuleID,Frame,Top,Resume,SavedMask,SavedDepth: Integer;
      Values: array of LongInt;
    end;
    Returned: Boolean;
    CallbackDepth,CallbackSteps,I: Integer;

procedure Trap(const Why: string);
begin raise EGuestTrap.Create(Why) end;

procedure GuestTrap(Code: Integer); cdecl;
begin raise EGuestTrap.CreateFmt('slot trap %d',[Code]) end;

function Addr(R: Int64): Integer;
begin
  if (R<=0) or (R>=Length(Mem)) then Trap('bounds');
  Result:=R
end;

procedure SwitchTo(K: Integer);
begin Current:=K end;

procedure Push(Value: Integer);
begin
  Assert(SP<Length(Stack));
  Stack[SP]:=Value;
  Inc(SP)
end;

function Pop: Integer; cdecl;
begin
  Assert(SP>0);
  Dec(SP);
  Result:=Stack[SP]
end;

{$I ../runtime/exreaction.inc}

function Service(Op,A,B: Integer): Integer; cdecl;
begin
  Assert(not Returned and (B=0));
  Returned:=True;
  case Op of
    ioInstallReaction: InstallReaction(A);
    ioRemoveReaction: RemoveReaction(A);
    ioRaiseReaction: RaiseReaction(A);
  else Assert(False) end;
  Result:=0
end;

procedure Call(const Image: TCodeModule; Run: TRunner; Slot,Value: Integer; Valid: Boolean=True);
var Entry: Integer;
begin
  Entry:=PLongInt(@Image.Data[64+4*Image.Pool])[Slot];
  Assert(Entry=Slot);
  Returned:=False;
  Push(Value);
  try
    Run(Entry,D);
    Assert(Valid and Returned)
  except
    on EGuestTrap do Assert(not Valid)
  end
end;

begin
  D.Argument:=@Pop;
  D.Trap:=@GuestTrap;
  D.Service:=@Service;
  Init850(Model);
  Init865(Interrupts);
  Assert((Model.Name='@ModelPbl') and (Model.Globals=25) and (Model.Procs=5));
  Assert((Interrupts.Name='@intExcp') and (Interrupts.Globals=12) and (Interrupts.Procs=5));
  Current:=12; L:=9; S:=20; PC:=153; Mask:=5;
  Push(111);
  Call(Model,@Run850,1,55);
  Assert((Mem[55]=GuestNil) and (Pop=0));
  CallbackDepth:=1;
  Push(222);
  Current:=15; L:=20; S:=30; PC:=78; Mask:=9;
  Call(Interrupts,@Run865,1,75);
  Assert((Mem[75]=55) and (Pop=0));
  Call(Model,@Run850,2,55,False);
  Assert(Length(Reactions)=2);
  Current:=18; L:=30; S:=34; PC:=7; Mask:=3;
  CallbackDepth:=2; CallbackSteps:=73;
  SP:=0;
  Call(Interrupts,@Run865,3,101);
  Assert((CallbackDepth=1) and (CallbackSteps=73));
  Assert((Current=15) and (L=20) and (S=30) and (PC=78) and (Mask=9));
  Assert((SP=3) and (Pop=101) and (Pop=222));
  Call(Model,@Run850,4,102);
  Assert((CallbackDepth=0) and (CallbackSteps=73));
  Assert((Current=12) and (L=9) and (S=20) and (PC=153) and (Mask=5));
  Assert((SP=2) and (Pop=102) and (Pop=111));
  Call(Interrupts,@Run865,4,2,False);
  Call(Model,@Run850,1,118,False);
  Call(Interrupts,@Run865,1,117);
  Assert(Pop=0);
  Dec(S);
  Call(Model,@Run850,3,1,False);
  Call(Interrupts,@Run865,2,117);
  Assert((SP=0) and (Length(Reactions)=0));
  { Each transfer bypasses the callback epilogue. }
  for I:=1 to 33 do begin
    Call(Model,@Run850,1,55);
    Assert(Pop=0);
    Inc(CallbackDepth);
    Inc(CallbackSteps);
    Call(Interrupts,@Run865,3,I);
    Assert((Pop=I) and (CallbackDepth=0) and (CallbackSteps=73+I))
  end;
  WriteLn('Legacy nested reactions, saved expression stack and bounds OK')
end.

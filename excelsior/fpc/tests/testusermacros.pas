program TestUserMacros;
{$mode objfpc}{$H+}{$C+}
uses SysUtils, ExCodeTypes, ExLibInit, ExUserDirect, ExAot44_myEditor, ExAot61_exMacro;

const
  Frame = 2000;
  GuestNil = $7FFFFF80;
  Dest = 8;
  SizeAt = 9;
  HeapBase = 3000;
  BlockWords = 160;
type
  EGuestTrap = class(Exception);
var
  Editor,Macros: TCodeModule;
  D: TDirectContext;
  Mem: array[0..8191] of LongInt;
  Stack: array[0..7] of Integer;
  Blocks: array[0..31] of Integer;
  Top,SP,Pending,TrapCode: Integer;
  Returned,FailNext: Boolean;

procedure Trap(Code: Integer); cdecl;
begin
  TrapCode := Code;
  raise EGuestTrap.CreateFmt('editor trap %d',[Code]);
end;

procedure TrapValue(Kind,Value: Integer); cdecl;
begin
  Assert(Kind=0);
  Trap(Value);
end;

function Check(Address: Int64): Integer; cdecl;
begin
  if (Address<=0) or (Address>=D.Limit) then Trap(2);
  Result := Address;
end;

function Token(Module,N: Integer): Integer; cdecl;
begin
  Assert((Module=0) and (N in [1..5]));
  Result := (N shl 24) or 45;
end;

function Reserve(Words: Integer): Integer; cdecl;
begin
  Assert((Words>=0) and (Words<=HeapBase-Top));
  Result := Top;
  Inc(Top,Words);
end;

procedure Push(V: Integer); cdecl;
begin
  Stack[SP] := V;
  Inc(SP);
end;

function Pop: Integer; cdecl;
begin
  Dec(SP);
  Result := Stack[SP];
end;

procedure ReturnFrame; cdecl;
begin Returned := True end;

procedure Invoke(Module,N: Integer); cdecl;
begin
  Assert((Module=2) and (N in [2,4]) and (Pending=0));
  Pending := N;
end;

procedure HeapCall;
var Words,Addr,I: Integer;
begin
  Assert(SP=2);
  Words := Pop;
  Addr := Pop;
  Assert((Addr=Frame+4) and (Words>0) and (Words<=BlockWords));
  if Pending=4 then begin
    Assert(Mem[Addr]=GuestNil);
    if FailNext then begin
      FailNext := False;
      Exit;
    end;
    I := 0;
    while (I<=High(Blocks)) and (Blocks[I]<>0) do Inc(I);
    Assert(I<=High(Blocks));
    Blocks[I] := Words;
    Mem[Addr] := HeapBase+I*BlockWords;
    FillDWord(Mem[Mem[Addr]],Words,$FFFFFFFF);
  end else begin
    I := (Mem[Addr]-HeapBase) div BlockWords;
    Assert((Mem[Addr]=HeapBase+I*BlockWords) and (Blocks[I]=Words));
    Blocks[I] := 0;
    Mem[Addr] := GuestNil;
  end;
end;

function Call(Slot,N: Integer; const Args: array of Integer; Error: Integer=-1): Integer;
var I,PC: Integer;
begin
  if Slot=44 then PC := PLongInt(@Editor.Data[64+4*Editor.Pool])[N]
  else PC := PLongInt(@Macros.Data[64+4*Macros.Pool])[N];
  SP := 0;
  Top := D.Frame+4;
  for I := 0 to High(Args) do Push(Args[I]);
  Result := 0;
  try
    repeat
      Returned := False;
      Pending := 0;
      if Slot=44 then Run44(PC,D) else Run61(PC,D);
      Assert(Returned xor (Pending<>0));
      if Returned then Break;
      HeapCall;
    until False;
    Assert(Error=-1);
    if ((Slot=44) and (N in [0,2,3,4])) or ((Slot=61) and (N in [0,3,4,7,8])) then
      Result := Pop;
    Assert(SP=0);
  except
    on E: EGuestTrap do Assert((TrapCode=Error) and not Returned,E.Message);
  end;
end;

procedure TestEditor;
var I: Integer;
begin
  D.GlobalLimit := Editor.Globals-1;
  Assert(Call(44,0,[])=0);
  for I := 2 to 17 do Assert(Mem[D.Global(I)]=Token(0,5));
  Assert(Mem[D.Global(18)]=Token(0,3));
  Assert(Mem[D.Global(19)]=Token(0,2));
  Assert(Mem[D.Global(20)]=Token(0,4));
  Assert(Mem[D.Global(21)]=Token(0,1));
  Mem[D.Global(6)] := 123;
  Call(44,1,[]);
  Assert(Call(44,2,[Dest,3,1])=1);
  Assert(Call(44,3,[GuestNil,-1])=1);
  Assert(Call(44,4,[])=1);
  Call(44,5,[],81);
  Assert(Mem[D.Global(6)]=123);
end;

procedure TestRecording;
var I: Integer;
begin
  Assert(Call(61,3,[])=0);
  Call(61,2,[1]);
  Call(61,1,[]);
  Assert(Call(61,3,[])=1);
  Call(61,1,[],2);
  for I := 1 to 256 do Call(61,2,[I and 255]);
  Call(61,5,[255,0]);
  Assert(Call(61,3,[])=0);
  Call(61,14,[255,Dest,SizeAt]);
  Assert((Mem[SizeAt]=255) and (PByte(@Mem[Mem[Dest]])[254]=255));
  Call(61,1,[]);
  Call(61,2,[65]);
  Call(61,2,[66]);
  Call(61,6,[0,1]);
  Call(61,15,[0,Dest,SizeAt]);
  Assert((Mem[SizeAt]=1) and (Mem[Mem[Dest]]=65));
  Call(61,1,[]);
  Call(61,2,[90]);
  Call(61,5,[255,3]);
  Call(61,14,[255,Dest,SizeAt]);
  Assert((Mem[Dest]=GuestNil) and (Mem[SizeAt]=0));
end;

procedure TestPlayback;
var I,Saved: Integer;
begin
  Call(61,7,[],72);
  Call(61,8,[],72);
  Call(61,11,[65,Dest,300]);
  Saved := Mem[Dest];
  Assert(Mem[Saved+74]=0);
  Mem[Saved] := $6261;
  Call(61,14,[65,Dest,SizeAt]);
  Assert((Mem[Dest]=Saved) and (Mem[SizeAt]=300));
  Call(61,10,[65]);
  Mem[Saved] := $6463;
  Assert(Call(61,8,[])=97);
  Call(61,10,[65]);
  Assert(Call(61,7,[])=99);
  for I := 2 to 300 do Call(61,7,[]);
  Assert(Call(61,7,[])=99);  { The outer frame shares the refreshed definition. }
  Call(61,9,[0]);
  Assert((Call(61,7,[])=65) and (Call(61,8,[])=0));
  Call(61,11,[65,Dest,1]);
  Mem[Mem[Dest]] := 67;
  Assert(Call(61,7,[])=100);
  for I := 3 to 300 do Assert(Call(61,7,[])=0);
  Assert((Call(61,4,[])=1) and (Call(61,7,[])=0) and (Call(61,4,[])=0));
  for I := 1 to 33 do Call(61,10,[65]);
  Assert(Call(61,7,[])=67);
  Call(61,10,[65]);  { At the limit the same key restarts the top frame. }
  Assert(Call(61,8,[])=67);
  Call(61,9,[0]);
  Assert(Call(61,7,[])=65);
  for I := 1 to 32 do Assert(Call(61,7,[])=67);
  Assert((Call(61,7,[])=0) and (Call(61,4,[])=0));
  Call(61,1,[]);
  Call(61,10,[65]);
  Call(61,2,[80]);
  Assert((Call(61,7,[])=67) and (Call(61,7,[])=0));
  Call(61,5,[66,0]);
  Call(61,14,[66,Dest,SizeAt]);
  Assert((Mem[Dest]=GuestNil) and (Mem[SizeAt]=0));
end;

procedure TestReplacement;
var I,Old: Integer;
begin
  Call(61,13,[42,Dest,3]);
  Old := Mem[Dest];
  Mem[Old] := 99;
  FailNext := True;
  Call(61,13,[42,Dest,5],128);
  Call(61,16,[42,Dest,SizeAt]);
  Assert((Mem[Dest]=Old) and (Mem[SizeAt]=3) and (Mem[Old]=99));
  Call(61,11,[1,Dest,High(Integer)],2);
  Call(61,11,[1,GuestNil,1],2);
  Call(61,9,[256],2);
  Call(61,10,[-1],2);
  Call(61,11,[65,Dest,0]);
  Call(61,9,[0]);
  Call(61,12,[0,Dest,0]);
  Assert((Call(61,7,[])=65) and (Call(61,7,[])=0));
  Call(61,12,[0,Dest,-1]);
  Assert(Mem[Dest]=GuestNil);
  Call(61,13,[42,Dest,0]);
  for I := 0 to High(Blocks) do Assert(Blocks[I]=0);
end;

begin
  Init44(Editor);
  Init61(Macros);
  Assert((Macros.Globals=20) and (Macros.Extra=1712) and
         (Macros.Imports[0].Target=37) and (Macros.Imports[1].Target=15));
  D.MX := @Mem[0];
  D.Limit := Length(Mem);
  D.GlobalBase := 32;
  D.SlowCheck := @Check;
  D.Token := @Token;
  D.Argument := @Pop;
  D.ResultWord := @Push;
  D.ReturnFrame := @ReturnFrame;
  D.Reserve := @Reserve;
  D.Invoke := @Invoke;
  D.Trap := @Trap;
  D.TrapValue := @TrapValue;
  TestEditor;
  D.GlobalLimit := Macros.Globals-Length(Macros.Imports)-1;
  Assert(Call(61,0,[])=0);
  D.Frame := Frame;
  TestRecording;
  TestPlayback;
  TestReplacement;
  Call(61,17,[],1);
  Call(61,Macros.Procs-1,[],1);
  WriteLn('myEditor hooks and exMacro recording, playback and ownership OK');
end.

program TestUserLegacyEnv;
{$mode objfpc}{$H+}{$C+}{$B-}
uses SysUtils, ExCodeTypes, ExLibInit, ExUserDirect,
     ExAot842_LegacyEnv286, ExAot844_LegacyFsPublic, ExAot845_LegacyArgs;

const
  Base = 8;
  Cursor = Base+12;
  Frame = 24;
  Key = 32;
  Dest = 40;
  Data = 50;
  GuestNil = $7FFFFF80;
  Missing = $8F;
  NoMemory = $80;
type
  EGuestTrap = class(Exception);
  TRunner = procedure(var PC: Integer; const D: TDirectContext);
var
  D: TDirectContext;
  Mem: array[0..63] of LongInt;
  Stack: array[0..2] of Integer;
  SP,Top,ResultCount,Value,Calls,Count,EnvStatus: Integer;
  Returned: Boolean;
  Env,Files,Args: TCodeModule;

{$I ../runtime/exlegacybuffer.inc}

procedure Trap(Code: Integer); cdecl;
begin raise EGuestTrap.CreateFmt('MX trap %d',[Code]) end;

function Pop: Integer; cdecl;
begin
  Assert(SP>0);
  Dec(SP);
  Result := Stack[SP];
end;

procedure Push(N: Integer); cdecl;
begin
  Inc(ResultCount);
  Value := N;
end;

function Reserve(N: Integer): Integer; cdecl;
begin
  Assert((N=2) and (Top=Frame+4));
  Result := Top;
  Inc(Top,N);
end;

procedure ReturnFrame; cdecl;
begin
  Assert((SP=0) and not Returned);
  Top := Frame;
  Returned := True;
end;

procedure Put(At,Last: Integer; const Text: RawByteString);
var N: Integer;
begin
  if Last<0 then Exit;
  N := Length(Text);
  if N>Last then N := Last;
  if N>0 then System.Move(Text[1],Mem[At],N);
  PByte(@Mem[At])[N] := 0;
end;

function Service(Op,A,B: Integer): Integer; cdecl;
const Words: array[0..2] of ShortString = ('42','invalid','third');
var Last,At: Integer;
begin
  Inc(Calls);
  case Op of
    ArgCount: begin
      Assert((A=0) and (B=0));
      Exit(Count);
    end;
    ArgTakeWord: begin
      Assert((A>=0) and (B=Frame+4));
      At := Mem[B];
      Last := Mem[B+1];
      if not LegacyBufferFits(At,Last,D.Limit) then Trap(2);
      if A>=Count then begin Put(At,Last,''); Exit(A) end;
      Put(At,Last,Words[A]);
      Exit(A+1);
    end;
    ArgFlag: begin
      Assert(A=Ord('-'));
      Exit(Ord(B=Ord('q')));
    end;
    ArgNumber: begin
      Assert(B=Dest);
      if A<>Ord('X') then Exit(1);
      Mem[B] := $A5;
      Exit(0);
    end;
    ArgTakeNumber: begin
      Assert((A>=0) and (B=Dest));
      if (A<>0) or (Count=0) then Exit(1);
      Mem[B] := 42;
      Exit(0);
    end;
    ioEnvData: begin
      Assert((A=Frame+4) and (Mem[A]=Key) and (Mem[A+1]=4));
      Assert((B=Key) or (B=Dest) or (B=Base+2));
      Assert(PAnsiChar(@Mem[Key])='ARGS');
      if EnvStatus=0 then begin
        Mem[B] := Data;
        Mem[B+1] := 0;
        Mem[Data] := 0;
      end else begin
        Mem[B] := GuestNil;
        Mem[B+1] := -1;
      end;
      Exit(EnvStatus);
    end;
    ioFileDiagnostic: begin
      Assert((A=Dest) and (B=3));
      Put(A,B,'missing');
      Exit(0);
    end;
  else Trap(1); Result := -1 end;
end;

procedure Call(const Image: TCodeModule; Run: TRunner; Number: Integer;
               const Values: array of Integer; Valid: Boolean=True);
var PC,I: Integer;
begin
  SP := Length(Values);
  for I := 0 to SP-1 do Stack[I] := Values[I];
  Top := Frame+4;
  Returned := False;
  ResultCount := 0;
  PC := PLongInt(@Image.Data[64+4*Image.Pool])[Number];
  Assert(PC=Number);
  try
    Run(PC,D);
    Assert(Valid and Returned and (SP=0) and (Top=Frame));
    Assert(ResultCount=Ord((Image.Name='@Args') and (Number in [4..7])));
  except
    on EGuestTrap do Assert(not Valid and not Returned);
  end;
end;

procedure TestBuffer;
begin
  Assert(LegacyBufferFits(D.Limit-1,3,D.Limit));
  Assert(not LegacyBufferFits(D.Limit-1,4,D.Limit));
  Assert(not LegacyBufferFits(0,0,D.Limit));
  Assert(not LegacyBufferFits(Low(Integer),0,D.Limit));
  Assert(not LegacyBufferFits($1F0000,0,D.Limit));
  Assert(not LegacyBufferFits(High(Integer),0,D.Limit));
  Assert(LegacyBufferFits(GuestNil,-1,D.Limit));
  Assert(not LegacyBufferFits(Dest,-2,D.Limit));
  Assert(not LegacyBufferFits(Dest,1048577,300000));
end;

procedure TestArgs;
var Before: Integer;
begin
  Assert((Args.Name='@Args') and (Args.Procs=8) and (Args.Globals=12) and (Args.Extra=1));
  Count := 3;
  Call(Args,@Run845,6,[]);
  Assert(Value=3);
  Call(Args,@Run845,4,[Ord('q')]);
  Assert(Value=1);
  Call(Args,@Run845,4,[Ord('w')]);
  Assert(Value=0);
  Mem[Dest] := 123;
  Call(Args,@Run845,5,[Ord('Z'),Dest]);
  Assert((Value=1) and (Mem[Dest]=123));
  Call(Args,@Run845,5,[Ord('X'),Dest]);
  Assert((Value=0) and (Mem[Dest]=$A5) and (Mem[Cursor]=0));
  Call(Args,@Run845,7,[Dest]);
  Assert((Value=0) and (Mem[Dest]=42) and (Mem[Cursor]=1));
  Call(Args,@Run845,7,[Dest]);
  Assert((Value=1) and (Mem[Dest]=42) and (Mem[Cursor]=1));
  Before := Calls;
  Call(Args,@Run845,2,[]);
  Assert((Calls=Before) and (Mem[Cursor]=1));
  Mem[Dest+1] := 99;
  Call(Args,@Run845,1,[Dest,3]);
  Assert((PAnsiChar(@Mem[Dest])='inv') and (Mem[Dest+1]=99) and (Mem[Cursor]=2));
  Call(Args,@Run845,1,[GuestNil,-1]);
  Assert(Mem[Cursor]=3);
  Call(Args,@Run845,1,[Dest,0]);
  Assert((Mem[Cursor]=3) and (Mem[Dest] and 255=0));
  Count := 1;
  Call(Args,@Run845,6,[]);
  Assert(Value=-2);
  Call(Args,@Run845,3,[]);
  Assert(Mem[Cursor]=0);
  Call(Args,@Run845,1,[D.Limit-1,4],False);
  Assert(Mem[Cursor]=0);
  Call(Args,@Run845,1,[$1F0000,0],False);
  Assert(Mem[Cursor]=0);
  Call(Args,@Run845,1,[D.Limit-1,3]);
  Assert((Mem[Cursor]=1) and (PAnsiChar(@Mem[D.Limit-1])='42'));
  Call(Args,@Run845,3,[]);
  Call(Args,@Run845,1,[Dest,-2],False);
  Assert(Mem[Cursor]=0);
  Before := Calls;
  Mem[Cursor] := -1;
  Call(Args,@Run845,7,[Dest],False);
  D.GlobalBase := D.Limit-12;
  Call(Args,@Run845,3,[],False);
  D.GlobalBase := Base;
  Assert(Calls=Before);
end;

procedure TestEnv;
begin
  Assert((Env.Name='@Env286') and (Env.Procs=2) and (Env.Globals=12));
  Put(Key,4,'ARGS');
  EnvStatus := 0;
  Mem[Data] := 123;
  Call(Env,@Run842,1,[Key,4,Dest]);
  Assert((Mem[Dest]=Data) and (Mem[Dest+1]=0) and (Mem[Data]=0));
  Assert((Mem[Base+2]=1) and (Mem[Base+3]=0));
  EnvStatus := Missing;
  Call(Env,@Run842,1,[Key,4,Dest]);
  Assert((Mem[Dest]=GuestNil) and (Mem[Dest+1]=-1));
  Assert((Mem[Base+2]=0) and (Mem[Base+3]=Missing));
  EnvStatus := NoMemory;
  Call(Env,@Run842,1,[Key,4,Base+2]);
  Assert((Mem[Base+2]=0) and (Mem[Base+3]=NoMemory));
  EnvStatus := 0;
  Call(Env,@Run842,1,[Key,4,Key]);
  Assert((Mem[Key]=Data) and (Mem[Key+1]=0));
  Assert((Mem[Base+2]=1) and (Mem[Base+3]=0));
end;

procedure TestFiles;
var Before: Integer;
begin
  Assert((Files.Name='@FsPublic') and (Files.Procs=2));
  Before := Calls;
  Mem[Dest] := -1;
  Call(Files,@Run844,1,[0,Dest,3]);
  Assert((Mem[Dest]=-256) and (Calls=Before));
  Call(Files,@Run844,1,[0,GuestNil,-1]);
  Call(Files,@Run844,1,[0,D.Limit-1,4],False);
  Call(Files,@Run844,1,[1,Dest,-2],False);
  Call(Files,@Run844,1,[1,0,0],False);
  Assert(Calls=Before);
  Call(Files,@Run844,1,[-7,Dest,3]);
  Assert((PAnsiChar(@Mem[Dest])='mis') and (Calls=Before+1));
end;

begin
  D.MX := @Mem[0];
  D.Limit := Length(Mem);
  D.GlobalBase := Base;
  D.GlobalLimit := 11;
  D.Argument := @Pop;
  D.Trap := @Trap;
  D.Reserve := @Reserve;
  D.ResultWord := @Push;
  D.ReturnFrame := @ReturnFrame;
  D.Frame := Frame;
  D.Service := @Service;
  Init842(Env);
  Init844(Files);
  Init845(Args);
  TestBuffer;
  TestArgs;
  TestEnv;
  TestFiles;
  WriteLn('Legacy argument cursor, environment descriptors and file messages OK');
end.

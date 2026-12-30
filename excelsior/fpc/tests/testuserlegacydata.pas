program TestUserLegacyData;
{$mode objfpc}{$H+}{$C+}{$B-}
uses SysUtils, ExCodeTypes, ExLibInit, ExUserDirect,
     ExAot846_LegacyImage, ExAot855_LegacyCdsHash, ExAot864_LegacyRandom;

const
  GuestNil = $7FFFFF80;
  Base = 1024;
  Table = Base+12;
  Slots = 991;
  ObjectA = 2200;
  ObjectB = 2220;
  Dest = 100;
  Src = 160;
  Aux = 220;
  Frame = 28;
type
  EGuestTrap = class(Exception);
  TRunner = procedure(var PC: Integer; const D: TDirectContext);
var
  D: TDirectContext;
  Mem: array[0..16000] of LongInt;
  Stack: array[0..3] of Integer;
  SP,Top,ResultCount,Value: Integer;
  Returned,ProcessCell: Boolean;
  Image,Hash,RNG: TCodeModule;
  Calls,Offset: Integer;

procedure Trap(Code: Integer); cdecl;
begin raise EGuestTrap.CreateFmt('MX trap %d',[Code]) end;

function Check(Index: Int64): Integer; cdecl;
begin
  if ProcessCell and (Index=0) then Exit(0);
  if (Index<=0) or (Index>=D.Limit) then Trap(2);
  Result := Index;
end;

function Reserve(Words: Integer): Integer; cdecl;
begin
  Assert((Words>=0) and (Words<=Dest-Top));
  Result := Top;
  Inc(Top,Words);
end;

function Pop: Integer; cdecl;
begin
  Assert(SP>0);
  Dec(SP);
  Result := Stack[SP];
end;

procedure Push(WordValue: Integer); cdecl;
begin
  Inc(ResultCount);
  Value := WordValue;
end;

procedure ReturnFrame; cdecl;
begin
  Assert((SP=0) and not Returned);
  Returned := True;
  Top := Frame;
end;

procedure Put(Address: Integer; const Text: RawByteString);
begin
  if Text<>'' then System.Move(Text[1],Mem[Address],Length(Text));
  PByte(@Mem[Address])[Length(Text)] := 0;
end;

function AtText(Address: Integer): RawByteString;
begin Result := PAnsiChar(@Mem[Address]) end;

function Service(Op,A,B: Integer): Integer; cdecl;
begin
  Inc(Calls);
  case Op of
    ioRandom: begin
      Assert((A=0) and (B=0));
      Exit(Random(High(Integer)));
    end;
    ioImage: begin
      Assert((A=Frame+4) and (B=Frame-2));
      Assert((Mem[A]=Src) and (Mem[A+1]=2) and (Mem[A+2]=Aux) and (Mem[A+3]=0));
      if Mem[B]=-1 then Exit(0);
      Assert((Mem[B]=20) and (Mem[B+1]=Dest));
      Assert((AtText(Src)='%d') and (Mem[Aux]=42));
      Assert(Mem[A+4]=Offset);
      Put(Dest,Copy(AtText(Dest),1,Offset)+'42');
      Exit(0);
    end;
  else Trap(1); Result := -1 end;
end;

procedure Call(const ModImage: TCodeModule; Run: TRunner; Number: Integer;
               const Args: array of Integer; Valid: Boolean=True);
var PC,I: Integer;
begin
  SP := Length(Args);
  for I := 0 to SP-1 do Stack[I] := Args[I];
  Top := Frame+4;
  ResultCount := 0;
  Returned := False;
  PC := PLongInt(@ModImage.Data[64+4*ModImage.Pool])[Number];
  Assert(PC=Number);
  try
    Run(PC,D);
    Assert(Valid and Returned and (Top=Frame) and (SP=0));
    Assert(ResultCount=Ord(((ModImage.Name='@Image') and (Number>=3)) or
                           (ModImage.Name='@Random') or
                           ((ModImage.Name='@CdsHash') and (Number=3))));
  except
    on EGuestTrap do Assert(not Valid and not Returned);
  end;
end;

procedure TestImage;
begin
  Assert((Image.Name='@Image') and (Image.Procs=5));
  Mem[Frame-1] := Dest;
  Mem[Frame-2] := 20;
  Put(Src,'%d');
  Mem[Aux] := 42;
  Offset := 0;
  Put(Dest,'old');
  Call(Image,@Run846,1,[Src,2,Aux,0]);
  Assert(AtText(Dest)='42');
  Offset := 2;
  Call(Image,@Run846,2,[Src,2,Aux,0]);
  Assert((AtText(Dest)='4242') and (Calls=2));
  Mem[Frame-2] := (D.Limit-Dest)*4;
  Call(Image,@Run846,1,[Src,2,Aux,0],False);
  Assert(Calls=2);

  Put(Src,'n= -1FH tail');
  Mem[Aux] := 123;
  Call(Image,@Run846,3,[Src,40,2,Aux]);
  Assert((Value=7) and (Mem[Aux]=-31) and (AtText(Src)='n= -1FH tail'));
  Call(Image,@Run846,3,[Src,40,12,Aux]);
  Assert((Value=-1) and (Mem[Aux]=-31));
  Call(Image,@Run846,3,[Src,40,-1,Aux]);
  Assert((Value=-1) and (Mem[Aux]=-31));
  Put(Src,'2147483649?');
  Call(Image,@Run846,4,[Src,40,Aux]);
  Assert((Value=-1) and (Mem[Aux]=-31) and (AtText(Src)='2147483649?'));
  Put(Src,'17B,rest');
  Call(Image,@Run846,4,[Src,40,Aux]);
  Assert((Value=3) and (Mem[Aux]=15) and (AtText(Src)=',rest'));
  Put(Src,'33!tail');
  Call(Image,@Run846,4,[Src,7,Src+1]);
  Assert((Value=2) and (AtText(Src)='!tail') and (Mem[Src+1]=Ord('l')));
  Put(Src,'-12abc!'); { A decimal scan with invalid digits leaves the text unchanged. }
  Call(Image,@Run846,4,[Src,7,Src]);
  Assert((Value=-1) and (AtText(Src)='-12abc!'));
  Put(Src,'-12!');
  Call(Image,@Run846,4,[Src,7,Src]);
  Assert((Value=3) and (Mem[Src]=-$FFDF)); { $FFFF0000 or Ord('!') }
  { No terminator in the input span. The tail and its NUL cover the
    first three bytes of the signed result at the same address. }
  Put(Src,'-2147483648!q');
  Call(Image,@Run846,4,[Src,12,Src]);
  Assert((Value=11) and (AtText(Src)='!q') and (Mem[Src]=Low(Integer)+$7121));
  Mem[Src] := $34333231;
  Call(Image,@Run846,4,[Src,3,Aux]);
  Assert((Value=4) and (Mem[Aux]=1234) and (AtText(Src)=''));
  ProcessCell := True; { Address zero is a valid process word, never a text buffer. }
  Call(Image,@Run846,4,[0,-1,Aux],False);
  Call(Image,@Run846,4,[D.Limit,-1,Aux],False);
  Call(Image,@Run846,3,[0,-1,0,Aux],False);
  Call(Image,@Run846,3,[D.Limit,-1,0,Aux],False);
  Call(Image,@Run846,3,[Src,-1,0,Aux]);
  Assert((Value=-1) and (Mem[Aux]=1234));
  Call(Image,@Run846,4,[Src,-1,Aux]);
  Assert((Value=-1) and (Mem[Aux]=1234));
  Call(Image,@Run846,4,[D.Limit-1,4,Aux],False);
  Call(Image,@Run846,3,[Src,7,0,D.Limit],False);
  Mem[Frame-2] := -1;
  Mem[Frame-1] := 0;
  Call(Image,@Run846,2,[Src,2,Aux,0],False);
  Mem[Frame-1] := D.Limit;
  Call(Image,@Run846,2,[Src,2,Aux,0],False);
  Mem[Frame-1] := Dest;
  Call(Image,@Run846,2,[Src,2,Aux,0]);
  Assert(AtText(Dest)='4242');
  Mem[Frame-1] := 0;
  Call(Image,@Run846,1,[Src,2,Aux,0]);
  ProcessCell := False;
  Assert(Calls=4);
end;

procedure TestHash;
var I,J: Integer;
begin
  Assert((Hash.Name='@CdsHash') and (Hash.Procs=4) and (Hash.Globals=12) and (Hash.Extra=992));
  D.GlobalBase := Base;
  D.GlobalLimit := 11;
  Mem[Table-1] := 111;
  Mem[Table+Slots+1] := 222;
  Mem[ObjectA] := $123401;
  Mem[ObjectB] := $123401;
  Put(ObjectA+11,'ac');
  Put(ObjectB+11,'ca');
  Call(Hash,@Run855,3,[ObjectA+11,15,1]);
  Assert(Value=GuestNil);
  Call(Hash,@Run855,1,[1000]);
  Call(Hash,@Run855,2,[ObjectA]);
  Call(Hash,@Run855,2,[ObjectB]);
  { 'ac' and 'ca' have even and odd-position contributions 196+1.
    Both begin their search in slot ((197*8) xor (197 div 32)) mod 991. }
  Assert((Mem[Table]=2) and (Mem[Table+1+591]=ObjectA) and (Mem[Table+1+592]=ObjectB));
  Call(Hash,@Run855,3,[ObjectA+11,15,1]);
  Assert(Value=ObjectA);
  Call(Hash,@Run855,3,[ObjectB+11,15,2]);
  Assert(Value=GuestNil);
  Put(ObjectB+11,'ac');
  Call(Hash,@Run855,2,[ObjectB]);
  Assert(Mem[Table]=2);
  Call(Hash,@Run855,3,[ObjectA+11,15,1]);
  Assert(Value=ObjectB);
  Call(Hash,@Run855,1,[0]);
  Assert((Mem[Table]=0) and (Mem[Table-1]=111) and (Mem[Table+Slots+1]=222));
  { Both names hash to slot 990. The second probe wraps to slot zero. }
  Put(ObjectA+11,'ddddddddddddddne');
  Put(ObjectB+11,'nedddddddddddddd');
  Call(Hash,@Run855,2,[ObjectA]);
  Call(Hash,@Run855,2,[ObjectB]);
  Assert((Mem[Table+Slots]=ObjectA) and (Mem[Table+1]=ObjectB));
  Call(Hash,@Run855,3,[ObjectB+11,15,1]);
  Assert(Value=ObjectB);
  Call(Hash,@Run855,1,[0]);
  Put(Src,'12345678901234567');
  Move(Mem[Src],Mem[ObjectA+11],16);
  Call(Hash,@Run855,2,[ObjectA]);
  Call(Hash,@Run855,3,[Src,15,1]);
  Assert(Value=ObjectA);
  Call(Hash,@Run855,3,[Src,16,1]);
  Assert(Value=GuestNil);
  Call(Hash,@Run855,2,[D.Limit-14],False);
  Call(Hash,@Run855,2,[GuestNil],False);
  { Even a replacement at capacity is rejected by the hosted implementation. }
  Mem[Table] := 742;
  Call(Hash,@Run855,2,[ObjectA],False);
  for J := 1 to Slots do Mem[Table+J] := ObjectA;
  Call(Hash,@Run855,3,[Src,15,9],False);
  for I := 1 to Slots do Mem[Table+I] := D.Limit;
  Call(Hash,@Run855,3,[Src,15,1],False);
  D.Limit := Table+Slots;
  Call(Hash,@Run855,1,[0],False);
  Assert(Mem[Table]=742);
  D.Limit := Length(Mem);
  Call(Hash,@Run855,1,[1000]);
  for J := Table to Table+Slots do Assert(Mem[J]=0);
  Assert((Mem[Table-1]=111) and (Mem[Table+Slots+1]=222));
end;

procedure TestRandom;
var I: Integer;
    Numbers: array[0..7] of Integer;
begin
  Assert((RNG.Name='@Random') and (RNG.Procs=2));
  RandSeed := 29001;
  for I := 0 to High(Numbers) do Numbers[I] := Random(High(Integer));
  RandSeed := 29001;
  Calls := 0;
  for I := 0 to High(Numbers) do begin
    Call(RNG,@Run864,1,[]);
    Assert((Value=Numbers[I]) and (Value>=0) and (Value<High(Integer)));
  end;
  Assert(Calls=Length(Numbers));
end;

begin
  D.MX := @Mem[0];
  D.Limit := Length(Mem);
  D.Argument := @Pop;
  D.Trap := @Trap;
  D.SlowCheck := @Check;
  D.Reserve := @Reserve;
  D.ResultWord := @Push;
  D.ReturnFrame := @ReturnFrame;
  D.Frame := Frame;
  D.Service := @Service;
  Init846(Image);
  Init855(Hash);
  Init864(RNG);
  TestImage;
  TestHash;
  TestRandom;
  WriteLn('Legacy image, per-task names and shared random stream OK');
end.

program TestUserStrings;
{$mode objfpc}{$H+}{$C+}
uses SysUtils, ExCodeTypes, ExLibInit, ExUserDirect, ExAot34_Strings,
     ExAot33_Formats, ExStrings;

const
  Frame = 40;
  Posn = 16;
  Value = 17;
  Done = 18;
  Dest = 1024;
  Src = 1152;
  Fmt = 1280;
  Args = 1288;
  Writer = (18 shl 24) or 35;
  CrossModule = Low(LongInt);
type
  EStringTrap = class(Exception);
  TBuffer = array[0..15] of AnsiChar;
var
  Image,FormatsImage: TCodeModule;
  D: TDirectContext;
  Mem: array[0..2047] of LongInt;
  Stack: array[0..7] of Integer;
  SP,Top: Integer;
  Returned,Pending,Writing: Boolean;

function EntryPC(N: Integer): Integer;
begin Result := PLongInt(@Image.Data[64+4*Image.Pool])[N] end;

function Reserve(N: Integer): Integer; cdecl;
begin
  Assert((N>=0) and (N<=Dest-Top));
  Result := Top;
  Inc(Top,N);
end;

procedure Store(V: Integer); cdecl;
begin Mem[Reserve(1)] := V end;

function Take: Integer; cdecl;
begin
  Assert(Top>D.Frame+4);
  Dec(Top);
  Result := Mem[Top];
end;

procedure IndirectCall; cdecl;
begin Writing := True end;

function Pop: Integer; cdecl;
begin
  Dec(SP);
  Result := Stack[SP];
end;

procedure Push(V: Integer); cdecl;
begin
  Stack[SP] := V;
  Inc(SP);
end;

procedure Trap(Code: Integer); cdecl;
begin
  Assert(Code in [0,1,2]);
  raise EStringTrap.CreateFmt('Strings trap %d',[Code]);
end;

function Check(Address: Int64): Integer; cdecl;
begin
  if (Address<=0) or (Address>=D.Limit) then Trap(2);
  Result := Address;
end;

function Token(Module,ProcNo: Integer): Integer; cdecl;
begin
  Assert((Module=0) and (ProcNo=18));
  Result := Writer;
end;

procedure ReturnFrame; cdecl;
begin Returned := True end;

procedure Invoke(Module,ProcNo: Integer); cdecl;
begin
  Assert((Module=1) and (ProcNo=1));
  Pending := True;
end;

procedure Put(Address: Integer; const Text: RawByteString);
begin
  if Text<>'' then System.Move(Text[1],Mem[Address],Length(Text));
  PByte(@Mem[Address])[Length(Text)] := 0;
end;

procedure Buffer(Addr,Size: Integer; const Text: RawByteString);
begin
  Assert(Length(Text)<=Size);
  FillChar(Mem[Addr],Size,$AA);
  if Text<>'' then System.Move(Text[1],Mem[Addr],Length(Text));
end;

procedure WriteBlock(Param,Chunk,Count: Integer; Valid: Boolean);
var PC: Integer;
begin
  Push(Param); Push(Chunk); Push(Count); Push(0); Push(Count);
  PC := EntryPC(18);
  Returned := False;
  try
    Run34(PC,D);
    Assert(Valid and Returned and (SP=0) and (Top=D.Frame+4));
  except
    on EStringTrap do Assert(not Valid and (SP=0));
  end;
end;

{ Resume the actual Formats block after each Strings writer callback. }
procedure Formats(PC: Integer);
var Caller,Param,Chunk,Count,Resume: Integer;
begin
  Caller := Reserve(4);
  Mem[Caller+1] := Frame;
  Mem[Caller+2] := PC or CrossModule;
  Resume := PLongInt(@FormatsImage.Data[64+4*FormatsImage.Pool])[1];
  repeat
    D.Frame := Caller;
    Writing := False;
    Returned := False;
    Run33(Resume,D);
    Assert(Returned xor Writing);
    if Returned then Break;
    Assert((Take=Writer) and (SP=5));
    Count := Pop;
    Assert((Pop=0) and (Pop=Count));
    Chunk := Pop;
    Param := Pop;
    Assert((SP=0) and (Count>0) and (Count<=128) and (D.ReadByte(Chunk,Count)=0));
    D.Frame := Reserve(4);
    Mem[D.Frame+1] := Caller;
    Mem[D.Frame+2] := Resume;
    WriteBlock(Param,Chunk,Count,False);
    Mem[D.Frame+2] := Resume or CrossModule;
    Mem[D.Frame+1] := Low(LongInt);
    WriteBlock(Param,Chunk,Count,False);
    Mem[D.Frame+1] := High(LongInt);
    WriteBlock(Param,Chunk,Count,False);
    Mem[D.Frame+1] := Caller;
    Mem[Caller+2] := PC;
    WriteBlock(Param,Chunk,Count,False);
    Mem[Caller+2] := PC or CrossModule;
    WriteBlock(Param+1,Chunk,Count,False);
    WriteBlock(Param,Chunk,129,False);
    WriteBlock(Param,Chunk,Count,True);
    Top := D.Frame;
  until False;
  D.Frame := Frame;
  Top := Caller;
  Returned := False;
end;

procedure Run(Entry: Integer; const Arguments: array of Integer;
              Address: Integer=Dest; Last: Integer=15);
var V,PC: Integer;
begin
  D.Frame := Frame;
  Top := Frame+4;
  Mem[Frame-1] := Address;
  Mem[Frame-2] := Last;
  SP := 0;
  for V in Arguments do Push(V);
  PC := EntryPC(Entry);
  Pending := False;
  Returned := False;
  Run34(PC,D);
  if Pending then begin
    Assert((Entry in [4..6]) and not Returned);
    Formats(PC);
    Run34(PC,D);
  end;
  Assert(Returned and (SP=Ord(Entry in [0,1])));
end;

procedure Reject(Entry: Integer; const Arguments: array of Integer);
begin
  try
    Run(Entry,Arguments);
    raise Exception.CreateFmt('invalid Strings entry %d accepted',[Entry]);
  except
    on EStringTrap do ;
  end;
end;

procedure CheckBuffers;
var A,B: TBuffer;
    N,I: Integer;
begin
  Buffer(Src,SizeOf(B),'ab'#0'cd');
  System.Move(Mem[Src],B,SizeOf(B));
  for N in [2,3,7..11] do begin
    Buffer(Dest,SizeOf(A),'01234'#0);
    System.Move(Mem[Dest],A,SizeOf(A));
    case N of
      2: ExStrings.App(A,B);
      3: ExStrings.Copy(A,B);
      7: ExStrings.Delete(A,1,2);
      8: ExStrings.Insert(A,1,2);
      9: ExStrings.Sub_Str(A,B,1,4);
      10: ExStrings.Sub_Arr(A,B,1,4);
      11: ExStrings.Replace(A,B,1,4);
    end;
    case N of
      2,3: Run(N,[Dest,High(A),Src,High(B)]);
      7,8: Run(N,[Dest,High(A),1,2]);
      9..11: Run(N,[Src,High(B),1,4]);
    end;
    Assert(CompareMem(@Mem[Dest],@A,SizeOf(A)));
  end;
  for I:=-1 to 0 do begin
    ExStrings.Replace(A,B,0,I);
    Run(11,[Src,High(B),0,I]);
    Assert(CompareMem(@Mem[Dest],@A,SizeOf(A)));
  end;
  Reject(9,[Src,High(B),0,-1]);
  Reject(10,[Src,High(B),0,-1]);
  Run(1,[Src,High(B)]);
  Assert(Pop=2);
  Run(1,[0,-1]);
  Assert(Pop=0);
  Run(3,[Dest,0,Src,1]);
  Assert(Mem[Dest] and $FF=0);
  Run(3,[Dest,1,Src,High(B)]);
  Assert(Mem[Dest] and $FFFF=97);
  Run(9,[Src,High(B),3,2],Dest,2);
  Assert(Mem[Dest] and $FF=0);
  Run(2,[0,-1,0,-1]);
  Buffer(Dest,12,'abcdefghijk'#0);
  Run(3,[Dest+1,7,Dest,10]);
  Assert(CompareMem(@Mem[Dest],PAnsiChar('abcdabcdefg'#0),12));
  Buffer(Dest,12,'abcdefghijk'#0);
  Run(11,[Dest,10,4,7],Dest,11);
  Assert(CompareMem(@Mem[Dest],PAnsiChar('abcdabcdefg'#0),12));
  Buffer(Dest,12,'abcdefghijk'#0);
  Run(17,[1,Dest,11,0,50],Dest,5);
  for I:=0 to 5 do Assert(D.ReadByte(Dest,I)=97);
  Assert(D.ReadByte(Dest,6)=103);
end;

procedure CheckSearch;
begin
  Put(Src,'  abc');
  Mem[Posn] := 0;
  Run(12,[Src,5,Posn,32]);
  Assert(Mem[Posn]=2);
  Run(13,[Src,5,Posn,Ord('c')]);
  Assert(Mem[Posn]=4);
  Run(13,[Src,5,Posn,Ord('x')]);
  Assert(Mem[Posn]=5);
  Mem[Posn] := 2;
  Put(Dest,'abz');
  Run(14,[Posn,Dest,3,Done],Src,5);
  Assert((Mem[Posn]=4) and (Mem[Done]=0));
  Put(Dest,'c');
  Run(14,[Posn,Dest,1,Done],Src,5);
  Assert((Mem[Posn]=5) and (Mem[Done]=1));
  Run(14,[Posn,0,-1,Done],Src,5);
  Assert((Mem[Posn]=5) and (Mem[Done]=1));
end;

procedure CheckNumber(Entry: Integer; const Text: RawByteString);
var Expected: Integer;
    Number: Cardinal;
    X: Single;
    OK: Boolean;
begin
  Put(Src,Text);
  Mem[Posn] := 0;
  Mem[Done] := -1;
  Mem[Value] := 17;
  Expected := 0;
  Run(Entry,[Value,Src,Length(Text),Posn,Done]);
  if Entry=15 then begin
    Number := 17;
    ExStrings.IScan(Number,PAnsiChar(Text)[0..Length(Text)],Expected,OK);
    Assert(Cardinal(Mem[Value])=Number);
  end else begin
    X := RealValue(17);
    ExStrings.RScan(X,PAnsiChar(Text)[0..Length(Text)],Expected,OK);
    Assert(Mem[Value]=RealBits(X));
  end;
  Assert((Mem[Posn]=Expected) and (Mem[Done]=Ord(OK)));
end;

procedure CheckFormat(Entry,Start,Bound,Count: Integer);
var Text,Expected: RawByteString;
    Offset: Integer;
begin
  Put(Fmt,'%s');
  Text := StringOfChar('x',Count);
  Put(Src,Text);
  Mem[Args] := Src;
  Put(Dest,'abc');
  Mem[Posn] := Start;
  if Entry=6 then Run(Entry,[Posn,Fmt,1,Args,0],Dest,Bound)
  else Run(Entry,[Fmt,1,Args,0],Dest,Bound);
  Offset := Start;
  if Offset>Bound then Expected := 'abc'
  else begin
    if Count>Bound-Offset then Count := Bound-Offset;
    Expected := System.Copy('abc',1,Offset)+System.Copy(Text,1,Count);
    Inc(Offset,Count);
  end;
  Assert(StrPas(PAnsiChar(@Mem[Dest]))=Expected);
  if Entry=6 then Assert(Mem[Posn]=Offset);
end;

var N: Integer;
begin
  Init33(FormatsImage);
  Init34(Image);
  Assert(not Image.NativeBody and (Length(Image.Imports)=2));
  Assert((Image.Imports[0].Target=35) and (Image.Imports[1].Target=33));
  D.MX := @Mem[0];
  D.Limit := Length(Mem);
  D.Frame := Frame;
  D.Reserve := @Reserve;
  D.Store := @Store;
  D.Take := @Take;
  D.IndirectCall := @IndirectCall;
  D.Argument := @Pop;
  D.ResultWord := @Push;
  D.Trap := @Trap;
  D.ReturnFrame := @ReturnFrame;
  D.Token := @Token;
  D.Invoke := @Invoke;
  D.SlowCheck := @Check;
  Run(0,[]);
  Assert(Pop=0);
  CheckBuffers;
  CheckSearch;
  CheckNumber(15,' -17b');
  CheckNumber(15,'0FFh!');
  CheckNumber(15,'4294967296');
  CheckNumber(16,' -1.25E+2!');
  CheckNumber(16,'1e+');
  CheckNumber(16,'oops');
  CheckFormat(4,0,7,0);
  CheckFormat(4,0,128,128);
  CheckFormat(5,3,138,129);
  CheckFormat(6,1,204,257);
  CheckFormat(6,9,7,3);
  Reject(1,[D.Limit-1,4]);
  Reject(3,[D.Limit,1,Src,3]);
  Reject(12,[Src,3,0,32]);
  Reject(17,[-1,Src,2,0,1]);
  Reject(18,[Frame+4,Frame+13,1,0,1]);
  for N:=19 to 20 do Reject(N,[]);
  WriteLn('Strings user buffers, scans, Formats callbacks and bounds OK');
end.

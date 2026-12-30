program TestUserFormats;
{$mode objfpc}{$H+}{$C+}
uses SysUtils, StrUtils, ExCodeTypes, ExLibInit, ExUserDirect, ExAot33_Formats, ExFormats;

const
  Frame = 40;
  Writer = 123;
  Param = 456;
  Args = 270000;
  Fmt = Args+64;
  Src = Fmt+1025;
  GuestNil = $7FFFFF80;
  State = Frame+4+33;
type
  EFormatTrap = class(Exception);
var
  Image: TCodeModule;
  D: TDirectContext;
  Mem: array[0..Src+262145] of LongInt;
  Stack: array[0..7] of Integer;
  SP,Top,Ceiling: Integer;
  Returned,Writing: Boolean;

function EntryPC(N: Integer): Integer;
begin Result := PLongInt(@Image.Data[64+4*Image.Pool])[N] end;

procedure Trap(Code: Integer); cdecl;
begin
  Assert(Code in [0,1,2]);
  raise EFormatTrap.CreateFmt('Formats trap %d',[Code]);
end;

function Reserve(N: Integer): Integer; cdecl;
begin
  if (N<0) or (N>Ceiling-Top) then Trap(2);
  Result := Top;
  Inc(Top,N);
end;

procedure Store(V: Integer); cdecl;
begin Mem[Reserve(1)] := V end;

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

procedure IndirectCall; cdecl;
begin Writing := True end;

function Check(Address: Int64): Integer; cdecl;
begin
  if (Address<=0) or (Address>=D.Limit) then Trap(2);
  Result := Address;
end;

procedure Put(Address: Integer; const Text: RawByteString);
begin
  if Text<>'' then System.Move(Text[1],Mem[Address],Length(Text));
  PByte(@Mem[Address])[Length(Text)] := 0;
end;

procedure Start(const Pattern: RawByteString; const Words: array of Integer);
var I: Integer;
begin
  Put(Fmt,Pattern);
  for I:=0 to High(Words) do Mem[Args+I] := Words[I];
  Mem[D.Frame-1] := Param;
  Top := D.Frame+4;
  SP := 0;
  Push(Writer); Push(Fmt); Push(Length(Pattern)-1); Push(Args); Push(High(Words));
end;

procedure Step(var PC: Integer);
begin
  Returned := False;
  Writing := False;
  Run33(PC,D);
  Assert(Returned xor Writing);
end;

procedure Render(const Pattern: RawByteString; const Words: array of Integer;
                 const Expected: RawByteString; Nested: Boolean=False);
var PC,Offset,Count,Chunk,Outer: Integer;
begin
  Start(Pattern,Words);
  PC := EntryPC(1);
  Offset := 0;
  repeat
    Step(PC);
    if Returned then Break;
    Assert((Top>D.Frame+4) and (Mem[Top-1]=Writer) and (SP=5));
    Dec(Top);
    Count := Pop;
    Assert((Pop=0) and (Pop=Count));
    Chunk := Pop;
    Assert((Pop=Param) and (SP=0) and (Chunk=D.Frame+4));
    Assert((Count>0) and (Count<=128) and (D.ReadByte(Chunk,Count)=0));
    Assert((Count=128) or (Offset+Count=Length(Expected)));
    Assert((Offset+Count<=Length(Expected)) and
           CompareMem(@Mem[Chunk],@Expected[Offset+1],Count),Pattern);
    if Nested and (Offset=0) then begin
      { The writer may overwrite the inputs and reenter Formats. }
      Outer := D.Frame;
      D.Frame := Top+1;
      Put(Src,'changed');
      Render('nested %d',[99],'nested 99');
      Top := D.Frame-1;
      D.Frame := Outer;
    end;
    Inc(Offset,Count);
  until False;
  Assert((SP=0) and (Offset=Length(Expected)),Pattern);
end;

procedure Compare(const Pattern: RawByteString; const Words: array of Integer;
                  const Values: array of const);
begin
  Render(Pattern,Words,ExFormats.FormatBytes(Pattern,Values));
end;

procedure Reject(PC: Integer);
begin
  try
    Step(PC);
    raise Exception.CreateFmt('Formats accepted invalid PC or input at %d',[PC]);
  except
    on EFormatTrap do Assert(not Writing and not Returned);
  end;
end;

procedure Corrupt(Index,Bad: Integer);
var PC: Integer;
begin
  Start('%s',[Src]);
  PC := EntryPC(1);
  Step(PC);
  Assert(Writing and (SP=5));
  SP := 0;
  Dec(Top);
  Mem[State+Index] := Bad;
  Reject(PC);
end;

procedure CheckBounds;
var I: Integer;
begin
  for I:=2 to Image.Procs-1 do begin
    Start('',[]);
    Reject(EntryPC(I));
  end;
  Start('',[]);
  Reject(1000);
  Start(StringOfChar('x',4097),[]);
  Reject(EntryPC(1));
  Start('%d',[]);
  Stack[4] := 64;
  Reject(EntryPC(1));
  Start('%d',[]);
  Stack[4] := -2;
  Reject(EntryPC(1));
  Start('%d',[1,2]);
  Stack[3] := D.Limit-1;
  Reject(EntryPC(1));
  Start('%s',[D.Limit]);
  Reject(EntryPC(1));
  Start('%f',[$7F800000]);
  Reject(EntryPC(1));
  Start('%f',[$7FC00000]);
  Reject(EntryPC(1));
  Start('%8388609d',[1]);
  Reject(EntryPC(1));
  Start('%*d',[High(LongInt),1]);
  Reject(EntryPC(1));
  Put(Src,StringOfChar('a',1048576));
  Render('%.1s',[Src],'a');
  Put(Src,StringOfChar('a',1048577));
  Start('%s',[Src]);
  Reject(EntryPC(1));
  Put(Src,StringOfChar('a',129));
  for I:=2 to 5 do begin
    Corrupt(I,Low(LongInt));
    Corrupt(I,High(LongInt));
  end;
end;

procedure CheckFields;
var I: Integer;
    S: RawByteString;
    Words: array[0..63] of Integer;
begin
  Compare('',[],[]);
  Compare('%d|%+05d|% 4d|%.0d|%.4d',[-123,42,7,0,17],[-123,42,7,0,17]);
  Compare('%#h|%H|%x|%#X|%b|%#o|%i',[255,255,255,255,63,7,5],[255,255,255,255,63,7,5]);
  Compare('%h|%d|%i',[-1,Low(LongInt),Low(LongInt)],[-1,Low(LongInt),Low(LongInt)]);
  Compare('%{}|%{}|%{}',[0,103,Low(LongInt)+1],[0,103,Low(LongInt)+1]);
  Compare('%%:%q:%d:%s',[3],[3]);
  Compare('%*q:%d:%d',[7,3],[7,3]);
  Compare('a\nb\rc\ld\ee\gf\\z\q\%',[],[]);
  Compare('%.3c|%c|%.200c|%c',[43,65,0,255],[43,65,0,255]);
  Compare('[%f][%+.2f][%#.0f][%e][%E]',[RealBits(1.25),RealBits(-1.239),
          RealBits(3.25),RealBits(25),RealBits(0.5)],[1.25,-1.239,3.25,25.0,0.5]);
  Compare('[%g][%g][%G][%.4g]',[0,RealBits(120),RealBits(12345),RealBits(0.0123)],
          [0.0,120.0,12345.0,0.0123]);
  Compare('%f|%e|%.255f|%$.9g',[Low(LongInt),1,0,RealBits(0.125)],
          [Low(LongInt),1,0,RealBits(0.125)]);
  Compare('%*.*d|%#08h|%.500c',[-1,6,5,10,35],[-1,6,5,10,35]);
  Compare('[%S]',[GuestNil],[nil]);
  S := 'abcdefgh';
  Put(Src,S);
  Compare('[%|9s][%-6.3s][%*.*.*s]',[Src,Src,6,3,2,Src],[S,S,6,3,2,S]);
  for I:=0 to High(Words) do Words[I] := 1;
  Render(DupeString('%d',64),Words,StringOfChar('1',64));
  Render(StringOfChar('x',4096),[],StringOfChar('x',4096));
  Render('%8388608d',[1],StringOfChar(' ',8388607)+'1');
  for I in [0,127,128,129] do begin
    S := StringOfChar('a',I);
    Put(Src,S);
    Compare('%s',[Src],[S]);
  end;
  S := StringOfChar('z',257);
  Put(Src,S);
  Compare('%s|%300s|%..1s',[Src,Src,Src],[S,S,S]);
  { Three views of a 400 KiB string must fit beside a single snapshot. }
  S := StringOfChar('z',400*1024);
  Put(Src,S);
  for I:=0 to High(Words) do Words[I] := Src;
  Ceiling := Frame+4+512;
  Render(DupeString('%.1s',64),Words,StringOfChar('z',64));
  Ceiling := Frame+4+Length(S) div 4+256;
  Render('%s%s%s:%d',[Src,Src,Src,11],S+S+S+':11',True);
  Ceiling := Frame+4+512;
  Put(Src,S);
  Start('%200d%s',[7,Src]);
  Reject(EntryPC(1));
  Ceiling := Args;
end;

var PC: Integer;
begin
  Init33(Image);
  Assert(not Image.NativeBody and (Length(Image.Imports)=0) and
         (Image.Pool=148) and (Image.Procs=20));
  D.MX := @Mem[0];
  D.Limit := Length(Mem);
  D.Frame := 0;
  D.Reserve := @Reserve;
  D.Store := @Store;
  D.Argument := @Pop;
  D.ResultWord := @Push;
  D.Trap := @Trap;
  D.ReturnFrame := @ReturnFrame;
  D.IndirectCall := @IndirectCall;
  D.SlowCheck := @Check;
  Ceiling := Args;
  Top := 4;
  PC := EntryPC(0);
  Step(PC);
  Assert(Returned and (SP=1) and (Pop=0));
  D.Frame := Frame;
  CheckFields;
  CheckBounds;
  WriteLn('Formats user fields, writer calls, snapshots and bounds OK');
end.

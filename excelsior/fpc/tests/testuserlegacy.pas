program TestUserLegacy;
{$mode objfpc}{$H+}{$C+}{$B-}
uses SysUtils, ExCodeTypes, ExLibInit, ExUserDirect,
     ExAot852_LegacyStrings, ExAot858_LegacyPattern, ExAot867_LegacyMisc, ExAot868_LegacyFileNames;

const
  Dest = 100;
  Src = 160;
  Aux = 220;
  Frame = 28;
type
  EGuestTrap = class(Exception);
  TRunner = procedure(var PC: Integer; const D: TDirectContext);
var
  D: TDirectContext;
  Mem: array[0..270000] of LongInt;
  Stack: array[0..3] of Integer;
  SP,Top,ResultCount,Value: Integer;
  Returned: Boolean;
  Strings,Pattern,Misc,FileNames: TCodeModule;

procedure Trap(Code: Integer); cdecl;
begin raise EGuestTrap.CreateFmt('MX trap %d',[Code]) end;

function Check(Index: Int64): Integer; cdecl;
begin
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

procedure Call(const Image: TCodeModule; Run: TRunner; Number: Integer;
               const Args: array of Integer; Valid: Boolean=True);
var PC,I: Integer;
begin
  SP := Length(Args);
  for I := 0 to SP-1 do Stack[I] := Args[I];
  Top := Frame+4;
  ResultCount := 0;
  Returned := False;
  PC := PLongInt(@Image.Data[64+4*Image.Pool])[Number];
  Assert(PC=Number);
  try
    Run(PC,D);
    Assert(Valid and Returned and (Top=Frame));
    Assert(ResultCount=Ord((Image.Name='@Misc') or (Image.Name='@Pattern') or
                           ((Image.Name='@Strings') and (Number=1))));
  except
    on EGuestTrap do Assert(not Valid and not Returned);
  end;
end;

procedure Put(Address: Integer; const Text: RawByteString);
begin
  if Text<>'' then System.Move(Text[1],Mem[Address],Length(Text));
  PByte(@Mem[Address])[Length(Text)] := 0;
end;

function AtText(Address: Integer): RawByteString;
begin Result := PAnsiChar(@Mem[Address]) end;

procedure TextOp(N: Integer; const Args: array of Integer; Valid: Boolean=True);
begin Call(Strings,@Run852,N,Args,Valid) end;

procedure Match(const Mask,Name: RawByteString; Expected: Boolean);
begin
  Put(Src,Mask);
  Put(Aux,Name);
  Call(Pattern,@Run858,1,[Src,Length(Mask),Aux,Length(Name)]);
  Assert(Value=Ord(Expected));
end;

procedure Extension(const Path,Ext,Expected: RawByteString);
begin
  Put(Dest,Path);
  Put(Src,Ext);
  Call(FileNames,@Run868,1,[Dest,79,Src,Length(Ext)]);
  Assert(AtText(Dest)=Expected,Path+' -> '+AtText(Dest));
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
  Init852(Strings);
  Init858(Pattern);
  Init867(Misc);
  Init868(FileNames);
  Assert((Strings.Name='@Strings') and (Strings.Procs=11));
  Assert((Pattern.Name='@Pattern') and (Pattern.Procs=2));
  Assert((Misc.Name='@Misc') and (Misc.Procs=3));
  Assert((FileNames.Name='@FileNames') and (FileNames.Procs=4));

  Call(Misc,@Run867,1,[High(Integer),Low(Integer)]);
  Assert(Value=Low(Integer));
  Call(Misc,@Run867,2,[-12,-1]);
  Assert(Value=-1);
  Call(Misc,@Run867,2,[Low(Integer),High(Integer)]);
  Assert(Value=High(Integer));
  Call(Misc,@Run867,1,[-5,-5]);
  Assert(Value=-5);
  Call(Misc,@Run867,0,[],False);
  Match('a*','abc',True);
  Match('abc','a*',False);
  Match('**[a-z]?[0-9]','xxm!3',True);
  Match('a[0-9]','ax',False);
  Match('*ab?c','ababc',False);
  Match('*ab?c','xxababc!',False);
  Match('*ab?c','abxxabzc',True);
  Match('','',True);
  Match('***','',True);
  Match('[a','a',True);
  Match(#240'?',#240#254,True);
  Call(Pattern,@Run858,1,[0,-1,0,-1]);
  Assert(Value=1);
  Call(Pattern,@Run858,1,[0,0,0,-1],False);

  Extension('a.b/prog.pas','cod','a.b/prog.cod');
  Extension('p:\dir\.profile','.new','p:\dir\.profile.new');
  Extension('.abc','m','.abc.m');
  Extension('dir.ext/foo','a','dir.ext/foo.a');
  Extension('d:abc.','', 'd:abc');
  Put(Src,'a/b\c:d.pas');
  Call(FileNames,@Run868,2,[Src,15,Dest,5]);
  Assert(AtText(Dest)='d.pas');
  Call(FileNames,@Run868,3,[Dest,5]);
  Assert(AtText(Dest)='d');
  Put(Dest,'/test/xxx.new');
  Call(FileNames,@Run868,2,[Dest,16,Dest,3]);
  Assert(AtText(Dest)='xxx');
  Put(Dest,'abcdef');
  Call(FileNames,@Run868,1,[Dest,7,Dest,6]);
  Assert(AtText(Dest)='abcdef.');
  Put(Dest,'abc.bartxt');
  Call(FileNames,@Run868,1,[Dest,12,Dest+1,2]);
  Assert(AtText(Dest)='abc.bar');
  Put(Dest,'abc.xyz');
  Call(FileNames,@Run868,3,[Dest,3]);
  Assert(AtText(Dest)='abc');
  Assert(D.ReadByte(Dest,4)=Ord('x'));
  Call(FileNames,@Run868,3,[0,-2],False);

  Put(Src,'abcd');
  TextOp(1,[Src,2]);
  Assert(Value=3);
  TextOp(1,[0,-2]);
  Assert(Value=0);
  TextOp(1,[0,-1]);
  Assert(Value=0);
  TextOp(2,[0,-1]);
  TextOp(2,[0,-2],False);
  TextOp(2,[Dest,0]);
  Assert((D.ReadByte(Dest,0)=0) and (D.ReadByte(Dest,1)=Ord('b')));
  TextOp(3,[Dest,3,Src,3]);
  Assert(AtText(Dest)='abc');
  Put(Dest,'abcdefghi');
  TextOp(3,[Dest+1,9,Dest,8]);
  Assert(AtText(Dest+1)='abcdefghi');
  Put(Dest,'abcdwxyz');
  Mem[Frame-1] := Dest;
  Mem[Frame-2] := 12;
  TextOp(4,[Dest+1,3,Dest,3]);
  Assert(AtText(Dest)='wxyzabcd');
  Assert((Mem[Frame-1]=Dest) and (Mem[Frame-2]=12));
  TextOp(5,[Dest,10,Dest,9]);
  Assert(AtText(Dest)='wxyzabcdwx');
  TextOp(2,[Dest,15]);
  Assert(AtText(Dest)='');
  TextOp(6,[Dest,9,Ord('x')]);
  TextOp(6,[Dest,9,Ord('z')]);
  TextOp(8,[Dest,9,1]);
  Assert(AtText(Dest)='x z');
  TextOp(7,[Dest,9,1]);
  Assert(AtText(Dest)='xz');
  TextOp(7,[Dest,9,2]);
  Assert(AtText(Dest)='xz');
  TextOp(9,[Dest,9,1,High(Integer)]);
  Assert(AtText(Dest)='x');
  TextOp(9,[Dest,9,0,-1]);
  Assert(AtText(Dest)='x');
  TextOp(7,[Dest,9,-1],False);
  TextOp(8,[Dest,9,2],False);
  { An unterminated destination has four readable bytes and room for
    three characters. Deletion sees the fourth byte before termination. }
  Put(Dest,'abcd!');
  TextOp(8,[Dest,3,5],False);
  Assert(AtText(Dest)='abcd!');
  TextOp(7,[Dest,3,1]);
  Assert((AtText(Dest)='acd') and (D.ReadByte(Dest,4)=Ord('!')));
  Put(Dest,'abcd!');
  TextOp(8,[Dest,3,1]);
  Assert((AtText(Dest)='a b') and (D.ReadByte(Dest,4)=Ord('!')));
  Put(Dest,'a bc!');
  TextOp(10,[Dest,3,Aux,1]);
  Assert((AtText(Aux)='a') and (AtText(Dest)='bc'));
  Put(Dest,'  abc'#9' xy');
  TextOp(10,[Dest,20,Aux,2]);
  Assert((AtText(Aux)='ab') and (AtText(Dest)='xy'));
  Put(Dest,'abc xyz');
  TextOp(10,[Dest,20,Dest+1,4]);
  Assert(AtText(Dest)='xyz');
  Put(Dest,'  first   second');
  TextOp(10,[Dest,20,Dest,20]);
  Assert(AtText(Dest)='second');
  TextOp(10,[0,-1,Aux,0]);
  Assert(AtText(Aux)='');
  Mem[High(Mem)] := $41414141;
  TextOp(1,[High(Mem),60]);
  Assert(Value=4);
  TextOp(3,[High(Mem),4,0,-1],False);
  TextOp(1,[Src,1048577],False);
  TextOp(1,[High(Integer),0],False);
  TextOp(3,[Dest,1,Src,1048576]);
  Assert(AtText(Dest)='a');
  Put(Dest+1,'abcdefghi rest');
  TextOp(10,[Dest+1,19,Dest,10]);
  Assert(AtText(Dest)='abcdrest');
  Put(Dest-1,'aaaabbbbccccdddd');
  Mem[Frame-1] := Dest;
  Mem[Frame-2] := 16;
  TextOp(4,[Dest+1,7,Dest-1,7]);
  Assert(AtText(Dest)='ccccddddaaaabbbb');
  Put(Dest,'abcd'+StringOfChar('x',600000));
  Mem[Frame-1] := Dest;
  Mem[Frame-2] := 600004;
  TextOp(4,[Dest+1,599999,Dest,3]);
  Assert(AtText(Dest)=StringOfChar('x',600000)+'abcd');
  Put(Dest,'abc '+StringOfChar('x',600000));
  TextOp(10,[Dest,600004,Dest+1,3]);
  Assert(AtText(Dest)=StringOfChar('x',600000));
  Put(Dest,StringOfChar('a',400000)+StringOfChar('b',400000));
  Mem[Frame-2] := 800000;
  TextOp(4,[Dest+100000,399999,Dest,399999]);
  Assert(AtText(Dest)=StringOfChar('b',400000)+StringOfChar('a',400000));
  Put(Dest,StringOfChar('a',399999)+' '+StringOfChar('b',400000));
  TextOp(10,[Dest,800000,Dest+100000,399999]);
  Assert(AtText(Dest)=StringOfChar('b',400000));
  Assert(AtText(Dest+100000)='');
  Assert(D.ReadByte(Dest,799999)=0);
  Assert(AtText(Dest+100001)=StringOfChar('a',399995));
  FillChar(Mem[Dest],1048577,65);
  Call(FileNames,@Run868,3,[Dest,1048576],False);
  Call(FileNames,@Run868,1,[Dest,1048576,0,-1],False);
  Assert(D.ReadByte(Dest,1048576)=65);
  D.WriteByte(Dest,1048576,0);
  Call(FileNames,@Run868,1,[Dest,1048576,0,-1]);
  Assert(D.ReadByte(Dest,1048576)=0);
  Call(FileNames,@Run868,3,[Dest,1048576]);
  Assert(D.ReadByte(Dest,1048576)=0);
  WriteLn('Legacy strings, patterns, signed extrema and filenames OK');
end.

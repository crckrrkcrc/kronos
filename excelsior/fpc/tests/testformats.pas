program TestFormats;
{$mode objfpc}{$H+}{$B-}
uses SysUtils, ExKronos, ExFormats, ExStrings, ExFmtProbe;

var
  B: array[0..399] of TExChar;
  Tiny: array[0..5] of TExChar;
  Empty: array of TExChar;
  P, Rows, Chunks: LongInt;
  N: Cardinal;
  Ok: Boolean;
  R: Single;

procedure Check(Condition: Boolean; const Msg: string);
begin
  if not Condition then raise Exception.Create(Msg);
end;

function Hex(const A: array of TExChar): string;
var I: LongInt;
begin
  Result := '';
  for I := 0 to Len(A)-1 do Result += IntToHex(Ord(A[I]),2);
end;

procedure Dump(const A: array of TExChar; const Native: string = '');
var Actual, Expected: string; I: Integer;
begin
  Inc(Rows);
  Check(not Eof(Input), 'Short reference');
  ReadLn(Expected);
  Actual := Hex(A);
  if Native <> '' then
  begin
    { On Kronos3vm the original REAL(7FFFFFFFh) limit behaves as NaN. }
    Check(Expected = Hex(' 7.000/0/0'), 'Check whether the VM now parses REAL');
    Expected := '';
    for I := 1 to Length(Native) do Expected += IntToHex(Ord(Native[I]),2);
  end;
  Check(Actual = Expected, 'Row ' + IntToStr(Rows) + ' got ' + Actual + ', expected ' + Expected);
end;

procedure Sink(Context: Pointer; const Data: array of TExChar; Start, Count: TExInteger);
begin
  Check(Context = @Chunks, 'Callback context');
  Inc(Chunks);
  Check((Start = 0) and (Data[Count] = #0), 'Chunk bounds');
  if Chunks <= 2 then Check(Count = 127, 'Full chunk')
  else Check(Count = 46, 'Tail chunk');
end;

begin
  Print(B,'%d|%+05d|% 4d|%.0d|%.4d',[-123,42,7,0,17]); Dump(B);
  Print(B,'%#h|%H|%x|%#X|%b|%#o|%i',[255,255,255,255,63,7,5]); Dump(B);
  Print(B,'%h|%d|%i',[-1,Low(LongInt),Low(LongInt)]); Dump(B);
  Print(B,'%{}|%{}|%{}',[0,103,Low(LongInt)+1]); Dump(B);
  Print(B,'[%|8s][%-6.3s][%*.*.*s]',['abc','Hello',6,3,2,'abcdefgh']); Dump(B);
  Print(B,'%%:%q:%d:%s',[3]); Dump(B);
  Print(B,'%.3c|%c|%s',['+',65,#240#210#201#215#197#212]); Dump(B);
  Print(B,'a\nb\rc\ld\ee\gf\\z\q',[]); Dump(B);
  Print(B,'[%f][%+.2f][%#.0f][%e][%E]',[1.25,-1.239,3.25,25.0,0.5]); Dump(B);
  Print(B,'[%g][%g][%G][%.4g]',[0.0,120.0,12345.0,0.0123]); Dump(B);
  Print(Tiny,'abc',[]); ExStrings.Append(Tiny,'-%d',[42]); Dump(Tiny);
  P:=2; Image(Tiny,P,'XYZXYZ',[]); Dump(Tiny);
  Print(B,'pos=%d',[P]); Dump(B);
  Print(B,'%.140c',['*']); ExStrings.Append(B,'/%d',[7]); Dump(B);
  P:=0; IScan(N,' -17b',P,Ok); Print(B,'%d/%d/%d',[LongInt(N),P,Ord(Ok)]); Dump(B);
  P:=0; IScan(N,'0FFh!',P,Ok); Print(B,'%d/%d/%d',[LongInt(N),P,Ord(Ok)]); Dump(B);
  R:=7; P:=0; RScan(R,' -1.25E+2!',P,Ok); Print(B,'%f/%d/%d',[R,P,Ord(Ok)]); Dump(B,'-125.000/9/1');
  R:=7; P:=0; RScan(R,'42',P,Ok); Print(B,'%f/%d/%d',[R,P,Ord(Ok)]); Dump(B,'42.000/2/1');
  R:=7; P:=0; RScan(R,'oops',P,Ok); Print(B,'%f/%d/%d',[R,P,Ord(Ok)]); Dump(B);
  ExStrings.Copy(B,'abcdef'); ExStrings.Move(B,1,B,0,5); Dump(B);
  Render(B,42); Dump(B);
  Check(Eof(Input) and (Rows=21), 'Unexpected reference size');
  Empty := nil;
  Print(Empty,'%d',[1]);
  P := 20;
  Image(Tiny,P,'x',[]);
  Check(P=20, 'Offset beyond buffer');
  P := 0;
  IScan(N,'4294967296',P,Ok);
  Check(not Ok, 'Decimal overflow');
  P := 0;
  RScan(R,'1e+',P,Ok);
  Check(not Ok and (P=0), 'Incomplete exponent');
  Chunks := 0;
  ExFormats.Format(@Chunks,@Sink,'%s',[StringOfChar('x',300)]);
  Check(Chunks=3, 'Long string chunk count');
  Chunks := 0;
  ExFormats.Format(@Chunks,@Sink,'%*s',[300,'ab']);
  Check(Chunks=3, 'Wide field chunk count');
  Print(B,'%300s',['ab']);
  Check((Len(B)=300) and (B[297]=' ') and (B[298]='a') and (B[299]='b'),'Wide field padding');
  WriteLn('Formats: 19 VM matches, 2 intentional RScan differences, native checks OK');
end.

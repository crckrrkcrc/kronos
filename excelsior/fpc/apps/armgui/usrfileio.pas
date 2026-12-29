unit UsrFileIO;
{$mode objfpc}{$H+}{$B-}
interface
uses ExArmFile, StdIO, BIO;

type
  TFilePath = array[0..65535] of AnsiChar;

procedure WithSuffix(Stem,Suffix: PAnsiChar; out Path: TFilePath);
function FileSize(Path: PAnsiChar; Limit: LongInt=High(LongInt)): LongInt;
procedure ReadAt(Path: PAnsiChar; Offset: LongInt; Buffer: Pointer; Count: LongInt);
procedure CreateFile(Path: PAnsiChar; Buffer: Pointer; Count: LongInt);
procedure Number(Value: LongInt; Width: LongInt=0; Left: Boolean=False);
procedure NameError(Prefix,Name: PAnsiChar; Index: LongInt=-1);

implementation

procedure WithSuffix(Stem,Suffix: PAnsiChar; out Path: TFilePath);
var I,J: Integer;
begin
  I:=0;
  for J:=0 to 1 do begin
    while Stem^<>#0 do begin
      if I=High(Path) then StdIO.Fail('path too long',nil);
      Path[I]:=Stem^; Inc(I); Inc(Stem)
    end;
    Stem:=Suffix
  end;
  Path[I]:=#0
end;

function FileSize(Path: PAnsiChar; Limit: LongInt): LongInt;
var R: TArmFileRequest;
begin
  R.Path:=Path; R.Buffer:=nil; R.Count:=0;
  Result:=BIO.FileOp(afSize,Limit,@R)
end;

procedure ReadAt(Path: PAnsiChar; Offset: LongInt; Buffer: Pointer; Count: LongInt);
var R: TArmFileRequest;
begin
  if Count=0 then Exit;
  R.Path:=Path; R.Buffer:=Buffer; R.Count:=Count;
  if BIO.FileOp(afRead,Offset,@R)<>Count then
    StdIO.Fail('Short read: ',Path)
end;

procedure CreateFile(Path: PAnsiChar; Buffer: Pointer; Count: LongInt);
var R: TArmFileRequest;
begin
  R.Path:=Path; R.Buffer:=Buffer; R.Count:=Count;
  BIO.FileOp(afCreate,0,@R)
end;

{ Fixed-width decimal output for the original format strings. }
procedure Number(Value: LongInt; Width: LongInt; Left: Boolean);
var Text: array[0..11] of AnsiChar;
    V,Q: Cardinal;
    I: Integer;
begin
  if Value<0 then V:=Cardinal(0)-Cardinal(Value) else V:=Value;
  I:=Length(Text);
  repeat
    Q:=V div 10;
    Dec(I); Text[I]:=Chr(48+V-Q*10);
    V:=Q
  until V=0;
  if Value<0 then begin Dec(I); Text[I]:='-' end;
  Dec(Width,Length(Text)-I);
  if (Width>0) and not Left then StdIO.WriteString('            ',Width);
  StdIO.WriteString(@Text[I],Length(Text)-I);
  if (Width>0) and Left then StdIO.WriteString('            ',Width)
end;

procedure NameError(Prefix,Name: PAnsiChar; Index: LongInt);
var Msg: array[0..65564] of AnsiChar;
    I,J,Q: LongInt;
    Temp: array[0..9] of AnsiChar;
begin
  if Index<0 then StdIO.Fail(Prefix,Name);
  I:=0;
  while (Name[I]<>#0) and (I<65535) do begin Msg[I]:=Name[I]; Inc(I) end;
  Msg[I]:='['; Inc(I);
  J:=0;
  repeat
    Q:=Index div 10;
    Temp[J]:=Chr(48+Index-Q*10);
    Index:=Q; Inc(J)
  until Index=0;
  while J>0 do begin Dec(J); Msg[I]:=Temp[J]; Inc(I) end;
  Msg[I]:=']'; Msg[I+1]:=#0;
  StdIO.Fail(Prefix,Msg)
end;
end.

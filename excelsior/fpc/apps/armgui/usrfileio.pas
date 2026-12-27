unit UsrFileIO;
{$mode objfpc}{$H+}{$B-}
interface
uses ExArmApi, ExArmFile;

type
  TFilePath = array[0..65535] of AnsiChar;

procedure WithSuffix(const Api: TArmApi; Stem,Suffix: PAnsiChar; out Path: TFilePath);
function FileSize(const Api: TArmApi; Path: PAnsiChar; Limit: LongInt=High(LongInt)): LongInt;
procedure ReadAt(const Api: TArmApi; Path: PAnsiChar; Offset: LongInt; Buffer: Pointer; Count: LongInt);
procedure CreateFile(const Api: TArmApi; Path: PAnsiChar; Buffer: Pointer; Count: LongInt);
procedure Number(const Api: TArmApi; Value: LongInt; Width: LongInt=0; Left: Boolean=False);
procedure NameError(const Api: TArmApi; Prefix,Name: PAnsiChar; Index: LongInt=-1);

implementation

procedure WithSuffix(const Api: TArmApi; Stem,Suffix: PAnsiChar; out Path: TFilePath);
var I,J: Integer;
begin
  I:=0;
  for J:=0 to 1 do begin
    while Stem^<>#0 do begin
      if I=High(Path) then Api.Fail(Api.Context,'path too long',nil);
      Path[I]:=Stem^; Inc(I); Inc(Stem)
    end;
    Stem:=Suffix
  end;
  Path[I]:=#0
end;

function FileSize(const Api: TArmApi; Path: PAnsiChar; Limit: LongInt): LongInt;
var R: TArmFileRequest;
begin
  R.Path:=Path; R.Buffer:=nil; R.Count:=0;
  Result:=Api.FileOp(Api.Context,afSize,Limit,@R)
end;

procedure ReadAt(const Api: TArmApi; Path: PAnsiChar; Offset: LongInt; Buffer: Pointer; Count: LongInt);
var R: TArmFileRequest;
begin
  if Count=0 then Exit;
  R.Path:=Path; R.Buffer:=Buffer; R.Count:=Count;
  if Api.FileOp(Api.Context,afRead,Offset,@R)<>Count then
    Api.Fail(Api.Context,'Short read: ',Path)
end;

procedure CreateFile(const Api: TArmApi; Path: PAnsiChar; Buffer: Pointer; Count: LongInt);
var R: TArmFileRequest;
begin
  R.Path:=Path; R.Buffer:=Buffer; R.Count:=Count;
  Api.FileOp(Api.Context,afCreate,0,@R)
end;

{ Fixed-width decimal output for the original format strings. }
procedure Number(const Api: TArmApi; Value: LongInt; Width: LongInt; Left: Boolean);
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
  if (Width>0) and not Left then Api.Write(Api.Context,'            ',Width);
  Api.Write(Api.Context,@Text[I],Length(Text)-I);
  if (Width>0) and Left then Api.Write(Api.Context,'            ',Width)
end;

procedure NameError(const Api: TArmApi; Prefix,Name: PAnsiChar; Index: LongInt);
var Msg: array[0..65564] of AnsiChar;
    I,J,Q: LongInt;
    Temp: array[0..9] of AnsiChar;
begin
  if Index<0 then Api.Fail(Api.Context,Prefix,Name);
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
  Api.Fail(Api.Context,Prefix,Msg)
end;
end.

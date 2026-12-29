{ The current task owns one output stream. Anonymous files are linked only
  after conversion, so errors and cancellation leave the input intact. }
function Stream(Op: LongInt; Value: LongInt=0; Buffer: Pointer=nil): LongInt;
begin
  Result:=Api.FileOp(Api.Context,Op,Value,Buffer)
end;

procedure CheckIO(Code: LongInt; Path: PAnsiChar);
var Request: TCopyRequest;
begin
  if Code=0 then Exit;
  Request.Source:=Path;
  Api.CopyOp(Api.Context,cmCheck,Code,@Request)
end;

procedure WriteBlock(Data: Pointer; Count: LongInt; Path: PAnsiChar);
var Written: LongInt;
begin
  if Count=0 then Exit;
  Written:=Stream(lgWrite,Count,Data);
  if Written<0 then CheckIO(-Written,Path);
  if Written<>Count then CheckIO(copyNoData,Path)
end;

function HelpOnly(Usage: PAnsiChar): Boolean;
begin
  Result:=(Api.Argc=1) and (Api.Argv[0][0]='-') and (Api.Argv[0][1]='h') and (Api.Argv[0][2]=#0);
  if Result then Api.Write(Api.Context,Usage,-1)
end;

procedure Hex(Value: Cardinal; MinDigits: Integer);
var Buf: array[0..7] of AnsiChar;
    I,D: Integer;
begin
  I:=Length(Buf);
  repeat
    D:=Value and 15;
    Dec(I);
    if D<10 then Buf[I]:=Chr(48+D) else Buf[I]:=Chr(55+D);
    Value:=Value shr 4;
    Dec(MinDigits)
  until (Value=0) and (MinDigits<=0);
  Api.Write(Api.Context,@Buf[I],Length(Buf)-I)
end;

{ Capped, sequential reads also serve sources that exceed the command's
  one-megabyte data mapping. A short final block is normal in old BIO. }
function Block(Path: PAnsiChar; Offset: LongInt; Data: Pointer; Count: LongInt;
               ErrorPath: PAnsiChar): LongInt;
var R: TCopyRequest;
begin
  R.Source:=Path;
  CheckIO(Api.CopyOp(Api.Context,cmStat,0,@R),ErrorPath);
  if Offset>=R.Size then Exit(0);
  if Count>R.Size-Offset then Count:=R.Size-Offset;
  R.Data:=Data; R.Offset:=Offset; R.Count:=Count;
  Result:=Api.CopyOp(Api.Context,cmTryRead,0,@R);
  if Result<0 then CheckIO(R.Mode,ErrorPath)
end;

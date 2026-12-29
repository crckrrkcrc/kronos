program Mkfs;
{$mode objfpc}{$H+}{$B-}{$J-}
uses ExArmCopy, ExArmAdmin, StdIO, tskArgs, BIO, osKernel;

procedure Run;
const ReadOnlyCode = LongInt($80000401);
var Device: PAnsiChar;
    LabelText: array[0..7] of AnsiChar;
    Kind,Code,N: LongInt;

  {$I adminio.inc}

  procedure Usage;
  begin
    Text('  "mkfs"  make file system utility program     (c) KRONOS'#10+
         'run'#10+
         '   mkfs {block_device_name}  [label_that_may_be_omitted]'#10+
         '                                    Leopold, Jan 16 89'#10)
  end;

  procedure Failed(Action: PAnsiChar);
  begin
    BeginMessage('can''t '); Add(Action); Quoted(Device); Add(': ');
    if Code=ReadOnlyCode then begin
      Text(Message); Text('read-only, use --save-device NEW_IMAGE'#10);
      Stop(Code)
    end else Report(Code,True)
  end;

  procedure TypeError;
  var Digits: array[0..11] of AnsiChar;
      X,Q: Cardinal;
      I: Integer;
  begin
    if Kind<0 then X:=Cardinal(0)-Cardinal(Kind) else X:=Kind;
    I := High(Digits); Digits[I] := #0;
    repeat
      Q := X div 10;
      Dec(I); Digits[I] := Chr(48+X-Q*10);
      X := Q
    until X=0;
    if Kind<0 then begin Dec(I); Digits[I] := '-' end;
    BeginMessage('can''t set fstype '); Add(@Digits[I]); Add(' : ');
    Report(copyBadFS,True)
  end;

begin
  if CopyOp(cmIpr)<>0 then StdIO.Fail('mkfs requires interactive confirmation',nil);
  if tskArgs.WordCount=0 then begin Usage; Exit end;
  if not tskArgs.ArgumentNumber('fs',Kind) then Kind := 1;
  if (Kind<>1) and (Kind<>2) then TypeError;
  Device := tskArgs.WordAt(0);
  Request.Path := Device;
  Code := Service(amCheckDevice);
  if Code<>0 then Failed('open ');
  if tskArgs.WordCount>1 then begin
    { The legacy limit is seven KOI8 bytes, not seven UTF-8 bytes. }
    R.Source := tskArgs.WordAt(1);
    CopyOp(cmEncode);
    N := 0;
    while (N<High(LabelText)) and (R.Target[N]<>#0) do begin
      LabelText[N] := R.Target[N];
      Inc(N)
    end;
    LabelText[N] := #0;
    R.Source := LabelText;
    CopyOp(cmDecode);
    Request.Name := R.Target
  end else Request.Name := 'UL';
  { The kernel asks for confirmation on the task's console after capturing
    the target and label. No flag or writable flag word can supply "yes". }
  Code := Service(amFormat,Kind);
  if Code<>0 then Failed('mkfs at ')
end;

begin
  Run
end.

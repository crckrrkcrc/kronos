unit ExCopy;
{$mode objfpc}{$H+}{$B-}
interface
uses ExLoader;
procedure Run(T: TExTask);

implementation
uses SysUtils, BaseUnix, Termio, ExTerminal, ExStdIO, ExCommand, ExAccounts,
     ExBIO, ExFileTypes, ExFsWalk, ExUsers, ExKronos, ExDefErrors, ExTime;

{$I excopyroll.inc}

function Answer(T: TExTask; const Target: string): Char;
var Old,Mode: Termios;
    B: array[0..0] of Byte;
    Raw: Boolean;
begin
  Raw := ((T.IO.Input=nil) or T.IO.Input.IsTty) and TerminalHandle(StdInputHandle);
  if Raw then
  begin
    if TCGetAttr(StdInputHandle,Old)<>0 then RaiseLastOSError;
    Mode := Old;
    Mode.c_lflag := Mode.c_lflag and not (ECHO or ECHONL or ICANON or ISIG);
    Mode.c_cc[VMIN] := 1;
    Mode.c_cc[VTIME] := 0;
    if TCSetAttr(StdInputHandle,TCSANOW,Mode)<>0 then RaiseLastOSError;
  end;
  try
    T.IO.Write(Target+' ?');
    repeat
      if T.IO.Read(B)=0 then Exit('q');
      Result := Char(B[0]);
    until UpCase(Result) in ['Y','N','Q','A','I',#24];
    if Result=#24 then T.IO.WriteLn('^X') else T.IO.WriteLn(Result);
  finally
    if Raw and (TCSetAttr(StdInputHandle,TCSANOW,Old)<>0) then RaiseLastOSError;
  end;
end;

procedure MakePath(T: TExTask; const Target: UTF8String);
var I: Integer;
    Path: UTF8String;
    Node: TFileNode;
    Code: Cardinal;
begin
  for I := 2 to Length(Target) do
    if Target[I]='/' then
    begin
      Path := Copy(Target,1,I-1);
      Code := T.Files.Stat(Path,Node);
      if Code=K_no_entry then Check(T.Files.Change(ckMkdir,'',Path),Path)
      else
      begin
        Check(Code,Path);
        if Node.Kind<>nkDirectory then Check(K_not_dir,Path);
      end;
    end;
end;

procedure Run(T: TExTask);
var Tree: TWalkTree;
    Base,Options: TCopyOptions;
    Model,Name: RawByteString;
    Target,Source: UTF8String;
    Text: string;
    Src,Dst: TFileNode;
    Code: Cardinal;
    Mode: TExBits;
    I,Last,P,Owner,AfterTime,BeforeTime,CAfter,CBefore,Failures: Integer;
    User: TUserCode;
    Query,Verbose,AllHere,Copied,Remove,Exists: Boolean;

  function Flag(C: Char): Boolean;
  begin Result := T.Args.Flag('-',C) end;

  function Limit(const Key: string; Night: Boolean): Integer;
  var Value: string;
  begin
    if not T.Args.Value(Key,Value) then
    begin
      if Night then Exit(High(Integer)) else Exit(0);
    end;
    ScanDate(Result,Value,Night);
    if Result<0 then raise ECommandError.Create('illegal time specification');
  end;

  procedure SelectTarget;
  var J: Integer;
      ConstantPath: Boolean;
  begin
    if Last=0 then Model := '.'
    else
    begin
      Model := EncodePath(T.Args.Words[Last]);
      Dec(Last);
    end;
    if Model='' then Check(K_bad_name,'cp.mx');
    if Model[Length(Model)]='/' then Model += '$.';
    ConstantPath := True;
    J := 1;
    while J<=Length(Model) do
    begin
      if (Model[J]='\') and (J<Length(Model)) and (Model[J+1]='$') then Inc(J)
      else if Model[J]='$' then
      begin
        Inc(J);
        if (J>Length(Model)) or not (Model[J] in ['0'..'9','@','.']) then
          raise ECommandError.Create('illegal use of $ sign');
        ConstantPath := False;
      end;
      Inc(J);
    end;
    if ConstantPath and (Flag('d') or
       ((T.Files.Stat(DecodePath(Model),Dst)=K_ok) and (Dst.Kind=nkDirectory))) then
      Model := JoinPath(Model,'$.');
  end;

begin
  Last := High(T.Args.Words);
  if (Last<0) or Flag('h') then
  begin
    T.IO.WriteLn('cp.mx [-qvicmrdoxUbABylWC] [+H|-H] SOURCE ... [DEST]');
    T.IO.WriteLn('cp.mx -R[v] FILE /dev/fd0[,/dev/fd1]   reverse arguments to restore, -z for raw data');
    T.IO.WriteLn('[after=TIME] [before=TIME] [cafter=TIME] [cbefore=TIME] [owner=USER]');
    Exit;
  end;
  if Flag('R') or (Flag('z') and ((Pos('/dev/',T.Args.Words[0])=1) or
     (Pos('/dev/',T.Args.Words[Last])=1))) then
  begin
    MediaCopy(T,Flag('R'),Flag('v'));
    Exit;
  end;
  if (Flag('o') and Flag('x')) or (Flag('H') and T.Args.Flag('+','H')) then
    raise ECommandError.Create('invalid flag combination');
  Base := [];
  if Flag('c') or Flag('m') or Flag('z') then Include(Base,coInPlace);
  if Flag('v') then Include(Base,coVerify);
  if not Flag('C') then Include(Base,coCreated);
  if not Flag('W') then Include(Base,coModified);
  if Flag('U') then Include(Base,coRights);
  if Flag('o') then Include(Base,coOnlyExisting);
  if Flag('x') then Include(Base,coExclusive);
  Remove := Flag('r') or Flag('m');
  Owner := -1;
  if T.Args.Value('owner',Text) then
  begin
    if Flag('U') then raise ECommandError.Create('invalid combination -U owner=');
    if not Accounts.TryFind(Text,User) then raise ECommandError.Create('unknown user '+Text);
    Owner := User and $7F7F;
  end;
  AfterTime := Limit('after',False);
  BeforeTime := Limit('before',True);
  CAfter := Limit('cafter',False);
  CBefore := Limit('cbefore',True);
  if (BeforeTime<AfterTime) or (CBefore<CAfter) then raise ECommandError.Create('invalid time range');
  Verbose := not T.Background and ((T.IO.Output=nil) or T.IO.Output.IsTty) and TerminalHandle(StdOutputHandle);
  Query := Verbose and not Flag('q');
  if Flag('l') then Verbose := Query;
  Failures := 0;
  SelectTarget;
  for I := 0 to Last do
  begin
    Code := Tree.Start(EncodePath(T.Args.Words[I]),True,P);
    Check(Code,T.Args.Words[I]+' at '+IntToStr(P));
    while Tree.Advance(T.Files,Code) do
    begin
      AllHere := False;
      while Tree.Next(Name,Mode) do
      begin
        if (Mode and 4<>0) or ((Mode and 8<>0) and not Flag('y')) then Continue;
        Source := DecodePath(JoinPath(Tree.Path,Name));
        Target := DecodePath(Tree.Substitute(Model));
        if (Target='') or (Target[Length(Target)]='/') then Check(K_bad_name,Target);
        Check(T.Files.Stat(Source,Src),Source);
        if (Src.Modified<AfterTime) or (Src.Modified>BeforeTime) or
           (Src.Created<CAfter) or (Src.Created>CBefore) then Continue;
        Code := T.Files.Stat(Target,Dst);
        if (Code<>K_ok) and (Code<>K_no_entry) then Check(Code,Target);
        Exists := Code=K_ok;
        if (Flag('x') and Exists) or (Flag('o') and not Exists) then Continue;
        if Exists and ((Flag('b') and (Src.Modified=Dst.Modified)) or
           (Flag('A') and (Src.Modified<=Dst.Modified)) or
           (Flag('B') and (Src.Modified>=Dst.Modified))) then Continue;
        if Query and not AllHere then
        begin
          case Answer(T,Target) of
            'n','N': Continue;
            'i','I': Break;
            'q','Q': Exit;
            'a': AllHere := True;
            'A': Query := False;
            #24: begin Query := False; Verbose := False end;
          end;
        end
        else if Verbose then T.IO.WriteLn(Target);
        Options := Base;
        if not Flag('H') and (Src.Hidden or T.Args.Flag('+','H')) then Include(Options,coHidden);
        if Flag('d') and not Exists then MakePath(T,Target);
        Code := T.Files.CopyFile(Source,Target,Options,Owner,Copied);
        if Code<>K_ok then
        begin
          if not Flag('i') then Check(Code,Source+' -> '+Target);
          Inc(Failures);
          T.IO.Error(FileDiagnostic(Code,Source+' -> '+Target)+LineEnding);
        end
        else if Copied and Remove then Check(T.Files.Change(ckRemove,Source,''),Source);
      end;
    end;
    Check(Code,T.Args.Words[I]);
  end;
  if Failures>0 then T.IO.WriteLn('copy: i/o errors total '+IntToStr(Failures));
end;
end.

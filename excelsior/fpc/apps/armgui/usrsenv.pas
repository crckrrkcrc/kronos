unit UsrSenv;
{$mode objfpc}{$H+}{$B-}{$J-}
interface
implementation
uses ExArmApi, ExArmCopy, ExArmLegacy;

procedure ArmMain(const Api: TArmApi); cdecl; public name 'ArmMain';
const Marker='%END';
      Prefix='open("';
      Suffix='/profile.@';
      Usage='  "senv" save environment utility program (c) KRONOS'#10+
            'usage:'#10'   senv [-hc] {env_name}'#10+
            'writes (appends) values of strings in environment into file'#10+
            '   $HOME/profile.@'#10#10'    -c  for clearing this information'#10+
            '                                   Ned, Dec 13 90'#10;
var Path,Line: array[0..255] of AnsiChar;
    Diagnostic: array[0..271] of AnsiChar;
    Value,Key: PAnsiChar;
    I,N,Size,Code: Integer;
    Cmd: TCopyRequest;
  {$I usrlegacy.inc}

  procedure Error(Status: LongInt);
  begin
    Cmd.Source:=@Diagnostic; Cmd.Target:='';
    Api.CopyOp(Api.Context,cmFileError,Status,@Cmd)
  end;

  procedure Put(S: PAnsiChar; Count: LongInt);
  var Written: LongInt;
  begin
    if Count=0 then Exit;
    Written:=Stream(lgWrite,Count,S);
    if Written<0 then Api.CopyOp(Api.Context,cmStop,-Written,nil);
    if Written<>Count then Api.CopyOp(Api.Context,cmStop,copyNoData,nil)
  end;

begin
  if Api.HasFlag(Api.Context,'-','h') or
     ((Api.WordCount=0) and not Api.HasFlag(Api.Context,'-','c')) then begin
    Api.Write(Api.Context,Usage,-1);
    Exit
  end;
  if not Api.GetEnv(Api.Context,'HOME',Value,Size) then begin
    Api.Write(Api.Context,'home directory absent: no such entry'#10,-1);
    Exit
  end;
  if Size>High(Path)-Length(Suffix) then CheckIO(copyBadName,'profile.@');
  for I:=0 to Size-1 do Path[I]:=Value[I];
  for I:=1 to Length(Suffix) do Path[Size+I-1]:=Suffix[I];
  Inc(Size,Length(Suffix));
  Path[Size]:=#0;
  for I:=1 to Length(Prefix) do Diagnostic[I-1]:=Prefix[I];
  for I:=0 to Size-1 do Diagnostic[I+6]:=Path[I];
  Diagnostic[Size+6]:='"'; Diagnostic[Size+7]:=')'; Diagnostic[Size+8]:=':';
  Diagnostic[Size+9]:=' '; Diagnostic[Size+10]:=#0;
  Code:=Stream(lgUpdate,0,@Path);
  if Code<>0 then begin Error(Code); Exit end;
  repeat
    N:=Stream(lgLine,Length(Line),@Line);
    if N<0 then Api.CopyOp(Api.Context,cmStop,-N,nil);
    if N=0 then Break;
    I:=0;
    while (I<Length(Marker)) and (Line[I]=Marker[I+1]) do Inc(I)
  until (I=Length(Marker)) and (Line[I]=#0);
  { Preserve the text up to and including the marker. Without -c the
    original overwrites the next bytes, retaining any longer suffix. }
  if Api.HasFlag(Api.Context,'-','c') then begin
    Code:=Stream(lgCut,Stream(lgPosition));
    if Code<>0 then begin Error(Code); Exit end
  end else begin
    if N=0 then Put('%END'#10,5);
    for I:=0 to Api.WordCount-1 do begin
      Key:=Api.Words[I];
      if Api.GetEnv(Api.Context,Key,Value,Size) then begin
        N:=0;
        while Key[N]<>#0 do Inc(N);
        Put(Key,N);
        Put('="',2);
        Put(Value,Size);
        Put('"'#10,2)
      end
    end
  end;
  Code:=Stream(lgClose);
  if Code<>0 then Error(Code)
end;
end.

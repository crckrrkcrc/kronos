unit Mou;
{$mode objfpc}{$H+}{$B-}{$J-}
interface
implementation
uses ExArmApi, ExArmCopy, ExArmAdmin;

procedure ArmMain(const Api: TArmApi); cdecl; public name 'ArmMain';
const Busy = $82;
var Dir,Dev,FS: PAnsiChar;
    Size,Code,How: Integer;
    Args: Boolean;

  {$I adminio.inc}

  procedure Usage;
  begin
    Text('   "mou"  device mount utility program  (c) KRONOS'#10+
         'usage:'#10+
         '    mou file_name [dev_name] [-wra12]'#10+
         '      mount device "dev_name" to directory "file_name"'#10+
         '      or unmount directory "dev_name"'#10#10+
         '                                     Leg, Apr 12 90'#10)
  end;

  function Mount: Integer;
  begin
    if Args or not Same(FS,'EXC') then Exit(copyBadFS);
    Request.Name := Dev;
    Result := Service(amMount,Ord(Api.HasFlag(Api.Context,'-','w')));
    if Result<>0 then Exit;
    Text('"'); Text(Dev); Text('"');
    if (Request.Name[0]<>#0) and not Same(Request.Name,'UL') then begin
      Text(' ['); Text(Request.Name); Text(']')
    end;
    Text(' mounted at "'); Text(Dir); Text('"'#10)
  end;

  procedure DeviceError(Action: PAnsiChar; Halt: Boolean);
  begin
    BeginMessage(Action); Quoted(Dev); Add(' at '); Quoted(Dir); Add(': ');
    Report(Code,Halt)
  end;

begin
  if (Api.WordCount=0) or Api.HasFlag(Api.Context,'-','h') then begin Usage; Exit end;
  Dir := Api.Words[0];
  Request.Path := Dir;
  if Api.HasFlag(Api.Context,'-','r') then begin
    How := 0;
    if Api.HasFlag(Api.Context,'-','1') then How := 1;
    if Api.HasFlag(Api.Context,'-','2') then How := 2;
    Code := Service(amUnmount);
    if (Code=0) or ((How=1) and (Code=Busy)) then begin
      Text('"'); Text(Dir); Text('" is released');
      if Code=Busy then Text(', but it was busy');
      Text(#10)
    end else begin
      BeginMessage('can''t unmount '); Quoted(Dir); Add(': ');
      Report(Code,False)
    end;
    Exit
  end;
  if Api.WordCount<2 then begin Usage; Exit end;
  Dev := Api.Words[1];
  Args := (Api.WordCount>2) and (Api.Words[2][0]<>#0);
  if not Api.ArgumentValue(Api.Context,'fs',FS,Size) then FS := 'EXC'
  else if Size>8 then begin
    BeginMessage('File System name '); Report(copyTooLarge,True)
  end;
  Code := Mount;
  if Code=0 then Exit;
  if (Code<>Busy) or not Api.HasFlag(Api.Context,'-','a') then DeviceError('Can''t mount ',True);
  Code := Service(amUnmount);
  if Code<>0 then DeviceError('Can''t unmount ',True);
  Code := Mount;
  if Code<>0 then DeviceError('Can''t mount ',False)
end;
end.

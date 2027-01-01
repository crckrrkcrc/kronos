unit ExPrograms;
{$mode objfpc}{$H+}
interface
uses ExLoader;

procedure RegisterPrograms(Loader: TExLoader);
{$ifndef EX_RPI_BARE}
procedure Cat(T: TExTask);
procedure List(T: TExTask);

{$endif}
implementation
uses SysUtils, {$ifdef EX_HOSTED_APPS}ExOptionalApps,{$endif} {$ifdef EX_RPI_CAD}ExRpiCAD,ExRpiExtra,
  {$ifndef EX_BARE_GUI}ExRpiArchive,ExRpiSK,ExRpiLRK,{$endif}{$endif}
  {$if defined(EX_AOT) or defined(EX_BARE_GUI)}ExCode,{$endif} ExProgramImports, ExStdIO
  {$ifndef EX_RPI_BARE}, ExTimeCmd, ExFileTypes, ExMxCat, ExMxDu, ExMxMkdir, ExMxLs,
  ExFileCommands, ExMxEcho, ExCopy{$endif};

{$ifndef EX_RPI_BARE}
procedure Cat(T: TExTask);
begin
  if (Length(T.Args.Words) = 0) and (T.IO.Input = nil) and not T.Args.Flag('-','h') then
    raise ECommandError.Create('usage: cat PATH [PATH ...]');
  ExMxCat.Run(T);
end;

procedure List(T: TExTask);
var S: string;
    I: Integer;
begin
  { Preserve the previous directory-only CLI and its tabular -l/-u format.
    Patterns, dates and additional mx options select the original program. }
  for S in T.Args.Raw do
  begin
    if S = '--' then Break;
    if (Pos('*',S) > 0) or (Pos('?',S) > 0) or (Pos('[',S) > 0)
       or (Pos('//',S) > 0) or (Pos('after=',S) = 1) or (Pos('before=',S) = 1) then
    begin
      ExMxLs.Run(T);
      Exit;
    end;
    if (Length(S) > 1) and (S[1] = '-') and (S[2] <> '-') then
      for I := 2 to Length(S) do
        if S[I] in ['h','t','f','c','i','v','y','n','s'] then
        begin
          ExMxLs.Run(T);
          Exit;
        end;
  end;
  ListFiles(T,T.Args.Raw);
end;

procedure Echo(T: TExTask);
begin
  ExMxEcho.Run(T);
  T.IO.WriteLn('');
end;

procedure Environment(T: TExTask);
var S: string;
begin
  case Length(T.Args.Raw) of
    0: for S in T.Env.Entries do T.IO.WriteLn(S);
    1: begin
         if not T.Env.Get(T.Args.Raw[0],S) then
           raise ECommandError.Create('unknown variable: ' + T.Args.Raw[0]);
         T.IO.WriteLn(S);
       end;
  else raise ECommandError.Create('usage: env [NAME]');
  end;
end;

procedure Info(T: TExTask);
var Cmd: string;
    {$ifndef EX_RPI_BARE}S: string;{$endif}
begin
  T.Env.Get('NAME',Cmd);
  if Length(T.Args.Raw) <> 0 then raise ECommandError.Create(Cmd + ': unexpected argument');
  case Cmd of
{$ifndef EX_RPI_BARE}
    'pwd': T.IO.WriteLn(T.Files.Cwd);
    'whoami': begin T.Env.Get('USER',S); T.IO.WriteLn(S) end;
{$endif}
    'cd': T.IO.WriteLn('#current directory: ' + T.Files.Cwd);
    'help': begin
      T.IO.WriteLn('pwd   cd [DIR]   ls [-1arluDF] [DIR ...]   cat [PATH ...]   whoami   help   home [DIR]   bye   exit');
      {$ifdef EX_RPI_CAD}T.IO.WriteLn('bcad   drawing editor (F12 to return to the shell)');{$endif}
      {$ifdef EX_HOSTED_APPS}T.IO.WriteLn('apps.pas [substring]   filter commands and source paths, e.g. apps.pas ped');{$endif}
      T.IO.WriteLn('ls.mx [-lart1fciuvynDFs] [PATTERN ...] [after=DATE] [before=DATE]');
      T.IO.WriteLn('find PATTERN [-qvfdzy] [after=DATE] [before=DATE] [cmd="echo %s"]');
      T.IO.WriteLn('cp.mx [-qvcdr] SOURCE ... DEST   copy trees, verify and preserve dates');
      T.IO.WriteLn('ln [-q] SOURCE DEST   mv.mx [-q] SOURCE DEST   chmode TREE MODE -q   mknode PATH DEVICE');
      T.IO.WriteLn('mkfs DEVICE [LABEL]   create CXE on an unmounted --save-device copy');
      T.IO.WriteLn('rm.mx [-qTdyzl] PATTERN   remove matching XD entries');
      T.IO.WriteLn('tmspo FILE   save guest clock in the background');
      T.IO.WriteLn('dt [DATE,TIME] [-ce]   diff FILE [FILE|DIR] [ofs=N] [-lw]   patch FILE [-w]');
      T.IO.WriteLn('ascii [-tr]   mou DIR [DEVICE] [-wr]   txc IN OUT -p -F|-T   unpkr DISK DEST');
      T.IO.WriteLn('du [DIR]   mkdir DIR [DIR ...]   cp FILE DEST   mv PATH DEST   rm PATH   echo [TEXT ...]');
      T.IO.WriteLn('set [PATTERN]   NAME=VALUE   .PRIVATE=VALUE   {NAME=VALUE} COMMAND   $NAME   $$');
      T.IO.WriteLn('COMMAND ; COMMAND   COMMAND &   ps   wait [TASK ...]   stop TASK   kill TASK   delay [SEC]   time COMMAND');
      T.IO.WriteLn('version   mem   his [TASK]   ps [-usr -mem -tty -all -l] [TASK ...]   su   us');
      T.IO.WriteLn('mount DIR DEVICE [-ro|-rw]   unmount DIR   SCRIPT.@ [ARG ...]');
      T.IO.WriteLn('load MODULE ... [ALIAS=...]   MODULE.cod [ARG ...]   {+MOD -MOD2 =MOD3 FILE} COMMAND');
      T.IO.WriteLn('set NAME=VALUE   unset NAME   env [NAME]   cat < FILE   COMMAND > FILE   COMMAND >> FILE');
    end;
  end;
end;

procedure Modify(T: TExTask);
var Cmd: string;
    Kind: TChangeKind;
    Args: TStringArray;
begin
  T.Env.Get('NAME',Cmd);
  Args := T.Args.Raw;
  case Cmd of
    'rm':
      begin
        if Length(Args) <> 1 then raise ECommandError.Create('usage: ' + Cmd + ' PATH');
        Check(T.Files.Change(ckRemove,Args[0],''),Args[0]);
      end;
    'cp','mv':
      begin
        if Length(Args) <> 2 then raise ECommandError.Create('usage: ' + Cmd + ' SOURCE DEST');
        if Cmd = 'cp' then Kind := ckCopy else Kind := ckMove;
        Check(T.Files.Change(Kind,Args[0],Args[1]),Args[0] + ' -> ' + Args[1]);
      end;
  end;
end;

{$endif}

{$if defined(EX_AOT) or defined(EX_BARE_GUI)}
procedure StaticProgram(T: TExTask);
var Graph: TCodeGraph;
    Name: string;
    {$if defined(EX_STATIC_UNITS) or defined(EX_BARE_GUI)}Bit: Integer;{$endif}
begin
  Graph := TCodeGraph.Create(T.Files,T.Env,nil,nil);
  try
    T.Env.Get('NAME',Name);
    {$if defined(EX_STATIC_UNITS) or defined(EX_BARE_GUI)}
    if (Name='parity.pas') and T.Args.Number('b',Bit) and ((Bit<0) or (Bit>63)) then
      raise ECommandError.Create('parity bit must be in 0..63');
    {$endif}
    {$ifndef EX_RPI_CAD}
    if Name='mx.pas' then Graph.ExecuteStatic(T,'mx') else
    {$endif}
    {$if defined(EX_STATIC_UNITS) or defined(EX_BARE_GUI)}
    {$ifdef EX_BARE_GUI}
    if Name='xxx.pas' then Graph.ExecuteArmCLI(T,'xxx')
    else if Name='crc.pas' then Graph.ExecuteArmCLI(T,'crc')
    else if Name='parity.pas' then Graph.ExecuteArmCLI(T,'parity')
    {$else}
    if Name='xxx.pas' then Graph.ExecuteStatic(T,'xxx',704)
    else if Name='crc.pas' then Graph.ExecuteStatic(T,'crc',594)
    else if Name='parity.pas' then Graph.ExecuteStatic(T,'parity',679)
    {$endif}
    else
    {$endif}
    {$ifdef EX_RPI_CAD}
    raise ECommandError.Create('unknown static program: '+Name);
    {$else}
    Graph.ExecuteStatic(T,'StaticProbe');
    {$endif}
  finally Graph.Free end;
end;
{$endif}

procedure RegisterPrograms(Loader: TExLoader);
begin
  RegisterTranslated(Loader);
  {$ifdef EX_HOSTED_APPS}RegisterOptional(Loader);{$endif}
  {$if defined(EX_RPI_CAD)}
  Loader.RegisterModule('bcad',[],0,nil,nil,@RunCAD);
  RegisterRpiApps(Loader);
  {$ifndef EX_BARE_GUI}RegisterArchiveApps(Loader);{$endif}
  RegisterExtraApps(Loader);
  {$ifndef EX_BARE_GUI}
  Loader.RegisterModule('sk.pas',[],0,nil,nil,@ExRpiSK.Run);
  Loader.RegisterModule('lrk.pas',[],0,nil,nil,@ExRpiLRK.Run);
  {$endif}
  {$elseif defined(EX_AOT)}
  Loader.RegisterModule('mx.pas',[],0,nil,nil,@StaticProgram);
  Loader.RegisterModule('editor.probe',[],0,nil,nil,@StaticProgram);
  {$endif}
  {$if (defined(EX_AOT) and defined(EX_STATIC_UNITS)) or defined(EX_BARE_GUI)}
  Loader.RegisterModule('xxx.pas',[],0,nil,nil,@StaticProgram);
  Loader.RegisterModule('crc.pas',[],0,nil,nil,@StaticProgram);
  Loader.RegisterModule('parity.pas',[],0,nil,nil,@StaticProgram);
  {$endif}
{$ifndef EX_RPI_BARE}
  Loader.RegisterModule('time',[],0,nil,nil,@ExTimeCmd.Run);
  Loader.RegisterModule('du',[],0,nil,nil,@ExMxDu.Run);
  Loader.RegisterModule('cat',[],0,nil,nil,@Cat);
  Loader.RegisterModule('ls.mx',[],0,nil,nil,@ExMxLs.Run);
  Loader.RegisterModule('ls',[],0,nil,nil,@List);
  Loader.RegisterModule('echo',[],0,nil,nil,@Echo);
  Loader.RegisterModule('env',[],0,nil,nil,@Environment);
  Loader.RegisterModule('pwd',[],0,nil,nil,@Info);
  Loader.RegisterModule('cd',[],0,nil,nil,@Info);
  Loader.RegisterModule('whoami',[],0,nil,nil,@Info);
  Loader.RegisterModule('help',[],0,nil,nil,@Info);
  Loader.RegisterModule('mkdir',[],0,nil,nil,@ExMxMkdir.Run);
  Loader.RegisterModule('rm',[],0,nil,nil,@Modify);
  Loader.RegisterModule('cp',[],0,nil,nil,@Modify);
  Loader.RegisterModule('mv',[],0,nil,nil,@Modify);
  Loader.RegisterModule('cp.mx',[],0,nil,nil,@ExCopy.Run);
{$endif}
end;

end.

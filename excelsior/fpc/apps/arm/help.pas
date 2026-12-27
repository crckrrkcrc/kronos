unit help;
{$mode objfpc}{$H+}{$B-}
interface
implementation
uses ExArmApi;

procedure ArmMain(const Api: TArmApi); cdecl; public name 'ArmMain';
begin
  if Api.Argc<>0 then Api.Fail(Api.Context,'help: unexpected argument',nil);
  Api.Write(Api.Context,'pwd   cd [DIR]   ls [-1arluDF] [DIR ...]   cat [PATH ...]   whoami   help   home [DIR]   bye   exit'#10,-1);
  if Assigned(Api.Gui) then Api.Write(Api.Context,'bcad   drawing editor (F12 to return to the shell)'#10,-1);
  if Assigned(Api.Gui) then Api.Write(Api.Context,'apps.pas [substring]   filter commands and source paths, e.g. apps.pas ped'#10,-1);
  Api.Write(Api.Context,'ls.mx [-lart1fciuvynDFs] [PATTERN ...] [after=DATE] [before=DATE]'#10,-1);
  Api.Write(Api.Context,'find PATTERN [-qvfdzy] [after=DATE] [before=DATE] [cmd="echo %s"]'#10,-1);
  Api.Write(Api.Context,'cp.mx [-qvcdr] SOURCE ... DEST   copy trees, verify and preserve dates'#10,-1);
  Api.Write(Api.Context,'ln [-q] SOURCE DEST   mv.mx [-q] SOURCE DEST   chmode TREE MODE -q   mknode PATH DEVICE'#10,-1);
  Api.Write(Api.Context,'mkfs DEVICE [LABEL]   create CXE on an unmounted --save-device copy'#10,-1);
  Api.Write(Api.Context,'rm.mx [-qTdyzl] PATTERN   remove matching XD entries'#10,-1);
  Api.Write(Api.Context,'tmspo FILE   save guest clock in the background'#10,-1);
  Api.Write(Api.Context,'dt [DATE,TIME] [-ce]   diff FILE [FILE|DIR] [ofs=N] [-lw]   patch FILE [-w]'#10,-1);
  Api.Write(Api.Context,'ascii [-tr]   mou DIR [DEVICE] [-wr]   txc IN OUT -p -F|-T   unpkr DISK DEST'#10,-1);
  Api.Write(Api.Context,'du [DIR]   mkdir DIR [DIR ...]   cp FILE DEST   mv PATH DEST   rm PATH   echo [TEXT ...]'#10,-1);
  Api.Write(Api.Context,'set [PATTERN]   NAME=VALUE   .PRIVATE=VALUE   {NAME=VALUE} COMMAND   $NAME   $$'#10,-1);
  Api.Write(Api.Context,'COMMAND ; COMMAND   COMMAND &   ps   wait [TASK ...]   stop TASK   kill TASK   delay [SEC]   time COMMAND'#10,-1);
  Api.Write(Api.Context,'version   mem   his [TASK]   ps [-usr -mem -tty -all -l] [TASK ...]   su   us'#10,-1);
  Api.Write(Api.Context,'mount DIR DEVICE [-ro|-rw]   unmount DIR   SCRIPT.@ [ARG ...]'#10,-1);
  Api.Write(Api.Context,'load MODULE ... [ALIAS=...]   MODULE.cod [ARG ...]   {+MOD -MOD2 =MOD3 FILE} COMMAND'#10,-1);
  Api.Write(Api.Context,'set NAME=VALUE   unset NAME   env [NAME]   cat < FILE   COMMAND > FILE   COMMAND >> FILE'#10,-1);
end;
end.

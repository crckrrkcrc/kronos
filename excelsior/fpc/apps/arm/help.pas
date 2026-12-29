program help;
{$mode objfpc}{$H+}{$B-}
uses StdIO, tskArgs, Terminal;

procedure Run;
begin
  if tskArgs.Argc<>0 then StdIO.Fail('help: unexpected argument',nil);
  StdIO.WriteString('pwd   cd [DIR]   ls [-1arluDF] [DIR ...]   cat [PATH ...]   whoami   help   home [DIR]   bye   exit'#10,-1);
  if Terminal.HasGui then StdIO.WriteString('bcad   drawing editor (F12 to return to the shell)'#10,-1);
  if Terminal.HasGui then StdIO.WriteString('apps.pas [substring]   filter commands and source paths, e.g. apps.pas ped'#10,-1);
  StdIO.WriteString('ls.mx [-lart1fciuvynDFs] [PATTERN ...] [after=DATE] [before=DATE]'#10,-1);
  StdIO.WriteString('find PATTERN [-qvfdzy] [after=DATE] [before=DATE] [cmd="echo %s"]'#10,-1);
  StdIO.WriteString('cp.mx [-qvcdr] SOURCE ... DEST   copy trees, verify and preserve dates'#10,-1);
  StdIO.WriteString('ln [-q] SOURCE DEST   mv.mx [-q] SOURCE DEST   chmode TREE MODE -q   mknode PATH DEVICE'#10,-1);
  StdIO.WriteString('mkfs DEVICE [LABEL]   create CXE on an unmounted --save-device copy'#10,-1);
  StdIO.WriteString('rm.mx [-qTdyzl] PATTERN   remove matching XD entries'#10,-1);
  StdIO.WriteString('tmspo FILE   save guest clock in the background'#10,-1);
  StdIO.WriteString('dt [DATE,TIME] [-ce]   diff FILE [FILE|DIR] [ofs=N] [-lw]   patch FILE [-w]'#10,-1);
  StdIO.WriteString('ascii [-tr]   mou DIR [DEVICE] [-wr]   txc IN OUT -p -F|-T   unpkr DISK DEST'#10,-1);
  StdIO.WriteString('du [DIR]   mkdir DIR [DIR ...]   cp FILE DEST   mv PATH DEST   rm PATH   echo [TEXT ...]'#10,-1);
  StdIO.WriteString('set [PATTERN]   NAME=VALUE   .PRIVATE=VALUE   {NAME=VALUE} COMMAND   $NAME   $$'#10,-1);
  StdIO.WriteString('COMMAND ; COMMAND   COMMAND &   ps   wait [TASK ...]   stop TASK   kill TASK   delay [SEC]   time COMMAND'#10,-1);
  StdIO.WriteString('version   mem   his [TASK]   ps [-usr -mem -tty -all -l] [TASK ...]   su   us'#10,-1);
  StdIO.WriteString('mount DIR DEVICE [-ro|-rw]   unmount DIR   SCRIPT.@ [ARG ...]'#10,-1);
  StdIO.WriteString('load MODULE ... [ALIAS=...]   MODULE.cod [ARG ...]   {+MOD -MOD2 =MOD3 FILE} COMMAND'#10,-1);
  StdIO.WriteString('set NAME=VALUE   unset NAME   env [NAME]   cat < FILE   COMMAND > FILE   COMMAND >> FILE'#10,-1);
end;

begin
  Run
end.

program UsrPF;
{$mode objfpc}{$H+}{$B-}{$J-}
uses ExArmGui, ExArmCopy, ExArmLegacy, Terminal, osFiles, BIO, StdIO, tskArgs;

{ users/bCad/pf.m. The pmWnd control strip is operated by mouse or key. }
procedure Run;
{$I usrbcadpanel.inc}
{$I usrbcadfiles.inc}
{$I usrpfedit.inc}
begin
  EditFont(False)
end;

begin
  Run
end.

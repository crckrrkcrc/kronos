program UsrPFE;
{$mode objfpc}{$H+}{$B-}{$J-}
uses ExArmGui, ExArmCopy, ExArmLegacy, Terminal, osFiles, BIO, StdIO, tskArgs;

{ users/bCad/pfe.m. Letter selection and editor share one desktop. }
procedure Run;
{$I usrbcadpanel.inc}
{$I usrbcadfiles.inc}
{$I usrpfedit.inc}
begin
  EditFont(True)
end;

begin
  Run
end.

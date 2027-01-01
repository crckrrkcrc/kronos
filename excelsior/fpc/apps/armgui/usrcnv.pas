program UsrCnv;
{$mode objfpc}{$H+}{$B-}{$J-}
uses ExArmCopy, StdIO, tskArgs, BIO, UsrFileIO;

{$I usrpcbfile.inc}

procedure Run;
{$define ConvertPCB}
{$I usrpcb.inc}
{$I usrcdsconvert.inc}
var Stem:PAnsiChar;
    Path:TBoardPath;
begin
  if tskArgs.WordCount=0 then begin Text('usage: cnv model'); Exit end;
  Stem:=tskArgs.WordAt(0);
  ConvertModel(Stem);
  PathOf(Stem,'.pcb',Path);
  PCBSave(@Path)
end;

begin
  Run
end.

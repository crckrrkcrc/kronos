program UsrChn;
{$mode objfpc}{$H+}{$B-}{$J-}
uses ExArmCopy, StdIO, tskArgs, BIO, UsrFileIO;

{$I usrpcbfile.inc}

procedure Run;
{$I usrpwbmodel.inc}
{$I usrpwbwrite.inc}
{$define LeoPWB}
{$I usrpcbchain.inc}
begin
  ChainMain
end;

begin
  Run
end.
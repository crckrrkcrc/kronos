program UsrChainPCB;
{$mode objfpc}{$H+}{$B-}{$J-}
uses ExArmCopy, StdIO, tskArgs, BIO, UsrFileIO;

{$I usrpcbfile.inc}

procedure Run;
{$define LegacyBoard}
{$I usrpcb.inc}
{$I usrpcbedit.inc}
{$I usrpcbchain.inc}
begin
  ChainMain
end;

begin
  Run
end.

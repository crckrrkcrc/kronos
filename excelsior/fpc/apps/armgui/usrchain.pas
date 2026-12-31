program UsrChain;
{$mode objfpc}{$H+}{$B-}{$J-}
uses ExArmCopy, StdIO, tskArgs, BIO, UsrFileIO;

{$I usrpcbfile.inc}

procedure Run;
{$define ChainCommand}
{$I usrpcbmodel.inc}
{$I usrpcbchain.inc}
begin
  ChainMain
end;

begin
  Run
end.

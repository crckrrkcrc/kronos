unit UsrNetTest;
{$mode objfpc}{$H+}{$B-}{$J-}
interface
implementation
uses ExArmApi, ExArmCopy, ExArmLegacy;

procedure ArmMain(const Api: TArmApi); cdecl; public name 'ArmMain';
const Bytes=6*1024*1024;
      Tail: array[0..1] of Byte=(1,0);
var I: LongInt;
  {$I usrlegacy.inc}

  procedure Done(Status: LongInt);
  begin
    if Status<>0 then Api.CopyOp(Api.Context,cmStop,Status,nil)
  end;

  procedure ShowSize;
  begin
    Api.Write(Api.Context,' eof = ',-1);
    Api.WriteNumber(Api.Context,Stream(lgSize));
    Api.Write(Api.Context,#10,1)
  end;

begin
  if HelpOnly('usage: nettest.pas  Create /DATA.NET (6 MiB) on XD1.'#10) then Exit;
  Done(Stream(lgCreate,0,PAnsiChar('/DATA.NET')));
  Done(Stream(lgReserve,Bytes));
  ShowSize;
  Done(Stream(lgSetSize,Bytes));
  ShowSize;
  Done(Stream(lgSeek,Bytes-2));
  { The first BIO handle in t.m is 1, written as two little-endian bytes. }
  I:=Stream(lgWrite,SizeOf(Tail),@Tail);
  if I<0 then Done(-I);
  if I<>SizeOf(Tail) then Done(copyNoData);
  Done(Stream(lgClose))
end;
end.

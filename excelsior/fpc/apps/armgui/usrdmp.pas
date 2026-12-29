unit UsrDmp;
{$mode objfpc}{$H+}{$B-}{$J-}
interface
implementation
uses ExArmApi, ExArmCopy, ExArmLegacy;

procedure ArmMain(const Api: TArmApi); cdecl; public name 'ArmMain';
var Memory: array[0..65535] of Cardinal;
    Offset,N,I,K: LongInt;
    Address,Value: Cardinal;
    Entered: Boolean;
  {$I usrlegacy.inc}

begin
  if HelpOnly('usage: dmp.pas Inspect DUMP in memory. Enter an address followed by / or q to exit.'#10) then Exit;
  for I:=0 to High(Memory) do Memory[I]:=0;
  Offset:=0;
  repeat
    N:=Block('DUMP',Offset,@Memory[Offset shr 2],copyReadChunk,'DUMP');
    Inc(Offset,N)
  until (N<copyReadChunk) or (Offset=SizeOf(Memory));
  if Offset=0 then CheckIO(copyNoData,'DUMP');
  Address:=0;
  repeat
    Address:=Address and $FFFFFF;
    if Address>High(Memory) then Address:=High(Memory);
    Hex(Address,8); Api.Write(Api.Context,'=',1);
    Hex(Memory[Address],8); Api.Write(Api.Context,' ',1);
    Api.CopyOp(Api.Context,cmFlush,0,nil);
    Entered:=False;
    Value:=0;
    repeat
      K:=Api.CopyOp(Api.Context,cmReadKey,1,nil);
      case K of
        -1,Ord('q'): begin Api.Write(Api.Context,#10,1); Exit end;
        10,13: begin
          if Entered then Memory[Address]:=Value;
          if K=10 then Inc(Address) else if Address>0 then Dec(Address);
          Break
        end;
        Ord('/'): begin
          if Entered then Address:=Value else Address:=Memory[Address];
          Api.Write(Api.Context,'/',1);
          Break
        end;
        Ord('0')..Ord('9'),Ord('a')..Ord('f'): begin
          if K>=Ord('a') then I:=K-Ord('a')+10 else I:=K-Ord('0');
          Value:=(Value shl 4) or Cardinal(I);
          Entered:=True;
          Api.Write(Api.Context,PAnsiChar(@K),1);
          Api.CopyOp(Api.Context,cmFlush,0,nil)
        end
      end
    until False;
    Api.Write(Api.Context,#10,1)
  until False
end;
end.

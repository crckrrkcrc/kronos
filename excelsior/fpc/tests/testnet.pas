program TestNet;
{$mode objfpc}{$H+}{$modeswitch nestedprocvars}
uses SysUtils, ExCodeTypes, ExCodeFormat, ExDirectApi, ExDefErrors,
     ExAot139_ip, ExAot141_netKernel, ExAot148_udp;

{ Execute the generated procedures without starting ARCnet hardware or
  the kernel timer. The UDP test captures the request at the IP boundary. }
const GuestNil=$7FFFFF80;
      Request=100;
var D: TDirectContext;
    IP,Kernel,UDP: TCodeModule;
    Words: array[0..1023] of LongInt;
    Stack: array[0..15] of LongInt;
    Frame,SP,Calls,IPResult: Integer;
    Returned,Locked: Boolean;
    NextWord: Integer;

procedure Check(OK: Boolean; const Msg: string);
begin
  if not OK then raise Exception.Create(Msg);
end;

procedure Trap(const Reason: string);
begin raise Exception.Create(Reason) end;

function Address(V: Int64): Integer;
begin
  Check((V>0) and (V<=High(Words)),'memory bounds');
  Result:=V;
end;

function Reserve(N: Integer): Integer;
begin
  Result:=NextWord;
  NextWord:=Address(Result+N);
end;

procedure Store(V: Integer);
begin Words[Address(NextWord)]:=V; Inc(NextWord) end;

procedure Push(V: Integer);
begin Stack[SP]:=V; Inc(SP) end;

function Pop: LongInt;
begin Dec(SP); Result:=Stack[SP] end;

procedure Step(PC: Integer);
begin Check(PC>0,'invalid branch') end;

procedure ReturnFrame;
begin Returned:=True end;

function Target(N: Integer): Integer;
begin Result:=UDP.Imports[Length(UDP.Imports)-N].Target end;

function Token(Index,Number: Integer): Integer;
begin
  Check((Index=0) and (Number=4),'udpdone');
  Result:=(Number shl 24) or 149;
end;

procedure Invoke(ID,Number: Integer);
begin
  Check((ID=139) and (Number=2) and (Pop=Request+14),'ip.transmit');
  Inc(Calls);
  Push(IPResult);
end;

function Entry(const M: TCodeModule; Number: Integer): Integer;
begin
  Returned:=False; NextWord:=Frame+4;
  Result:=WordAt(M.Data,16+M.Pool+Number);
end;

procedure Unpack(A: Cardinal; Net,Host: Integer);
var PC: Integer;
begin
  PC:=Entry(IP,1);
  Push(LongInt(A)); Push(1); Push(2);
  Run139(PC,D);
  Check(Returned and (Pop=Ord(Net>=0)) and (SP=0),'ip.unpackadr result');
  if Net>=0 then Check((Words[1]=Net) and (Words[2]=Host),'ip.unpackadr split');
end;

procedure Queue(Number,Node: Integer);
var PC: Integer;
begin
  PC:=Entry(Kernel,Number);
  Push(3);
  if Number<>19 then Push(Node);
  Run141(PC,D);
  Check(Returned and (SP=0),'netKernel queue stack');
end;

function ByteIndex(Base,Offset: Integer): Integer;
begin
  Check((Offset>=0) and (Base*4+Offset<SizeOf(Words)),'UDP byte offset');
  Result:=Address(Base)*4+Offset;
end;

function Global(Index: Integer): Integer;
begin Result:=Address(40+Index) end;

procedure Signal(ID,Number: Integer);
begin
  Check((ID=0) and (Pop=77),'UDP lock');
  Check(((Number=15) and not Locked) or ((Number=12) and Locked),'wait/send order');
  Locked:=Number=15;
end;

procedure Deliver;
begin
  Dec(NextWord);
  Check(Locked and (Words[NextWord]=88),'UDP input callback');
  Check((Pop=12) and (Pop=5678) and (Pop=1) and (Pop=99) and (Pop=50),'UDP input arguments');
  Inc(Calls);
end;

procedure Receive(Bound: Boolean; Total: Integer);
const Data=50; Buffer=70; Port=90; Hash=200;
var PC,Steps: Integer;
begin
  { ip.DATA, netdrv.buffer and the binding for the destination port. }
  Words[Data+2]:=1; Words[Data+6]:=Buffer; Words[Data+8]:=Total;
  Words[Buffer+6]:=0; Words[Buffer+7]:=Total; Words[Buffer+8]:=Request+12;
  Words[Global(2)]:=Hash; Words[Global(3)]:=77;
  FillDWord(Words[Hash],256,GuestNil);
  if Bound then Words[Hash+(1234 mod 256+1234 div 256) mod 256]:=Port;
  Words[Port]:=1234; Words[Port+1]:=88; Words[Port+2]:=99; Words[Port+3]:=GuestNil;
  D.Invoke:=@Signal; Calls:=0; Steps:=0;
  PC:=Entry(UDP,5); Push(Data);
  repeat
    Inc(Steps); Check(Steps<=4,'UDP continuation loop');
    Run148(PC,D);
  until Returned;
  Check((SP=0) and not Locked,'UDP input stack or lock');
  Check(Calls=Ord(Bound and (Total=20)),'UDP delivery count');
  Check((Words[Buffer+6]=Calls*8) and (Words[Buffer+7]=Total-Calls*8) and
        (Words[Data+8]=Total-Calls*8),'UDP payload offsets');
end;

procedure Datagram(Len,Code: Integer);
var PC: Integer;
begin
  D.Invoke:=@Invoke; Calls:=0; IPResult:=Code;
  Words[Request]:=2; Words[Request+1]:=1234; Words[Request+2]:=5678;
  Words[Request+7]:=Len; Words[Request+9]:=51;
  PC:=Entry(UDP,1);
  Push(Request);
  Run148(PC,D);
  if not Returned then Run148(PC,D);
  Check(Returned and (Pop=Code) and (SP=0) and (Words[Request+8]=Code),'udp.transmit result');
  if Len>65527 then begin Check(Calls=0,'oversize UDP reached IP'); Exit end;
  Check((Calls=1) and (Words[Request+12]=(1234 shl 16)+5678) and
        (Words[Request+13]=Len+8),'UDP header');
  Check((Words[Request+34]=2) and (Words[Request+16]=17) and
        (Words[Request+39]=Len+8) and (Words[Request+41]=2),'IP metadata');
  Check((Words[Request+35]=Request+12) and (Words[Request+37]=8) and
        (Words[Request+38]=Request+3),'UDP buffer chain');
end;

begin
  Init139(IP); Init141(Kernel); Init148(UDP);
  Frame:=512;
  D.Frame:=@Frame; D.Words:=@Words[0]; D.Check:=@Address;
  D.Reserve:=@Reserve; D.ResultWord:=@Push; D.Argument:=@Pop;
  D.Store:=@Store; D.Trap:=@Trap; D.ReturnFrame:=@ReturnFrame; D.Step:=@Step;
  D.Token:=@Token; D.Target:=@Target; D.Invoke:=@Invoke;
  Unpack(0,0,0); Unpack($7FFFFFFF,127,$FFFFFF);
  Unpack($81020304,$102,$304); Unpack($C0A80102,$A801,2);
  Unpack($E0000000,-1,0); Unpack($FFFFFFFF,-1,0);
  Words[3]:=GuestNil;
  Queue(18,10); Queue(18,20); Queue(18,30);
  Check((Words[3]=10) and (Words[10]=20) and (Words[11]=30),'tie');
  Queue(20,20);
  Check((Words[10]=30) and (Words[31]=10),'untien');
  Queue(19,0);
  Check((Words[3]=30) and (Words[30]=30) and (Words[31]=30),'untie');
  Queue(20,30); Check(Words[3]=GuestNil,'queue empty');
  D.Bytes:=@Words[0]; D.ByteIndex:=@ByteIndex; D.Global:=@Global;
  D.IndirectCall:=@Deliver;
  Datagram(12,K_ok);
  Receive(True,20); Receive(False,20); Receive(True,19); Receive(True,8);
  Datagram(65527,K_no_entry); Datagram(65528,K_bad_parm);
  WriteLn('netKernel queues, IPv4 address classes and UDP transmit/receive OK');
end.

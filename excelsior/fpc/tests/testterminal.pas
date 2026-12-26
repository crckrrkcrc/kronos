program TestTerminal;
{$mode objfpc}{$H+}
uses cthreads, SysUtils, ExKernel, ExKronos, ExBIO, ExStdIO, ExDefErrors, ExTT2Keys, ExSIOqqBUS;

var Reading: Boolean;
    Port: TSerialPort;

procedure Require(Condition: Boolean; const Msg: string);
begin
  if not Condition then raise Exception.Create(Msg);
end;

procedure TestKeys;
const
  { tab0 in TT2ANSI.m, encoded as KOI8-R. }
  Letters: RawByteString = '-./0123456789:;<'#$FF'>?' +
    #$E0#$E1#$E2#$E3#$E4#$E5#$E6#$E7#$E8#$E9#$EA#$EB#$EC#$ED#$EE#$EF +
    #$F0#$F1#$F2#$F3#$F4#$F5#$F6#$F7#$F8#$F9#$FA#$FB#$FC#$FD#$FE'0' +
    #$C0#$C1#$C2#$C3#$C4#$C5#$C6#$C7#$C8#$C9#$CA#$CB#$CC#$CD#$CE#$CF +
    #$D0#$D1#$D2#$D3#$D4#$D5#$D6#$D7#$D8#$D9#$DA#$DB#$DC#$DD#$DE;
  Nav = 'IQGOSR';
  Fn = 'GIHPOQRS';
var I,Expected: Integer;
begin
  for I := 0 to 255 do begin
    Expected := I;
    if (I>=45) and (I<45+Length(Letters)) then Expected := Ord(Letters[I-44]);
    Require(ForeignKey(I)=Expected,'TT2ANSI foreign '+IntToStr(I));
  end;
  for I := 1 to Length(Nav) do
    Require(LegacyKey($9B,Nav[I])=131+I,'TT2ANSI navigation');
  for I := 1 to Length(Fn) do
    Require(LegacyKey(0,Fn[I])=145+I,'TT2ANSI function key');
  for I := 0 to 9 do
    Require(LegacyKey(27,'?'+Chr($70+I))=148+I,'TT2ANSI keypad');
  Require(LegacyKey(0,#148)=138,'TT2ANSI backtab');
  Require(LegacyKey(27,'[A')=-1,'ANSI fallback');
  Require(LegacyKey(27,'')=-1,'bare ESC');
end;

procedure TestSerial;
var I: Integer;
    B: Byte;
begin
  Require(Port.Start(-1,0)=K_bad_parm,'invalid CSR');
  Require(Port.Start(&177560,&60)=K_ok,'serial start');
  Require(Port.Encode('x'#30#0)='x'#13#10#0,'serial NL');
  Port.RawOutput := True;
  Require(Port.Encode('x'#30#0)='x'#30#0,'serial raw');
  for I := 0 to 62 do Require(Port.Receive(I),'receive');
  Require(not Port.Receive(99),'interrupt queue overflow');
  for I := 0 to 62 do Require(Port.Get(nil,B) and (B=I),'interrupt queue order');
  Require(not Port.Get(nil,B),'empty interrupt queue');
  for I := 0 to 254 do Port.Put(I);
  Port.Put(99);
  Require(Port.Ready=255,'input queue overflow');
  for I := 0 to 199 do Require(Port.Take(B) and (B=I),'input queue order');
  for I := 255 to 454 do Port.Put(Byte(I));
  for I := 200 to 454 do Require(Port.Take(B) and (B=Byte(I)),'input queue wrap');
  Require(not Port.Take(B),'empty queue');
end;

procedure Reader(K: TExKernel; Arg: TExWord);
var F: TExBIO;
    Buf: array[0..7] of Byte;
    Ch: Byte;
begin
  F := TExBIO.Create(nil);
  try
    Require(F.AttachTerminal(StdInputHandle,False) = K_ok,'attach');
    Require(F.IsTty and (F.Eof = -1),'terminal kind');
    Require(F.Seek(0,0) = K_inv_op,'seek');
    Buf[0] := 0;
    Require(F.Write(Buf,1) = K_sec_vio,'write input');
    Require((F.Read(Buf,1) = K_not_ready) and (F.IoLen = 0),'empty input');
    Reading := True;
    Require(Port.Wait(1,True)=K_time_out,'serial timeout');
    Require(Port.Wait(1000,True)=K_ok,'serial signal wake');
    Require(Port.Take(Ch) and (Ch=42),'signalled byte');
    Require(Port.Wait(1000,True)=K_ipted_op,'stop wakes pending reader');
    Require(Port.Wait(1)=K_not_ready,'stopped port');
    Require(Port.Start(&177560,&60)=K_ok,'restart');
    Require(Port.Wait(1000,True)=K_ok,'descriptor wake');
    Require(ReadBIO(K,F,Buf,Length(Buf)) = K_ok,'read');
    Require((F.IoLen = 2) and (Buf[0] = 65) and (Buf[1] = 10),'short read');
    Require(ReadBIO(K,F,Buf,1) = K_no_data,'EOF');
    Require((F.IoLen = 0) and (F.Close = K_ok) and not F.IsTty,'detach');
    Require(F.Read(Buf,1) = K_bad_desc,'closed input');
  finally
    F.Free;
  end;
end;

procedure Peer(K: TExKernel; Arg: TExWord);
begin
  K.Delay(2);
  Require(Reading,'reader did not start');
  Port.Put(42);
  K.Delay(2);
  Port.Stop;
  K.Delay(2);
  WriteLn('ready');
  Flush(Output);
end;

var Kernel: TExKernel;
begin
  TestKeys;
  Kernel := TExKernel.Create(clockHost);
  try
    Port := TSerialPort.Create(Kernel);
    TestSerial;
    Kernel.Spawn(@Reader);
    Kernel.Spawn(@Peer);
    Kernel.Run;
  finally
    Port.Free;
    Kernel.Free;
  end;
end.

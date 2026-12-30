program TestUserLegacyDevices;
{$mode objfpc}{$H+}{$C+}{$B-}
uses SysUtils, ExCodeTypes, ExLibInit, ExUserDirect,
     ExAot857_LegacyVideo, ExAot859_LegacyKeyboard, ExAot866_LegacyGameHost,
     ExAot869_LegacyMouseDrv, ExAot870_LegacySIOmBUS, ExAot871_LegacyToshiba;

type
  EGuestTrap = class(Exception);
  TRunner = procedure(var PC: Integer; const D: TDirectContext);
var
  D: TDirectContext;
  Mem: array[0..4095] of LongInt;
  Stack: array[0..3] of Integer;
  SP,Top,Answer,Calls,LastOp,LastA: Integer;
  Returned,Stopped,Pending,Ped,Published: Boolean;
  Key,Buttons,OldButtons,Polls,Tick,Delay,Error,BytesRead,FileSize: Integer;
  Drawing: array[0..2,0..5] of Integer;
  InputFile: array[0..1030] of Integer;
  PBM: RawByteString;
  Video,Keyboard,GameHost,Mouse,Serial,Printer: TCodeModule;

procedure Trap(Code: Integer); cdecl;
begin raise EGuestTrap.CreateFmt('MX trap %d',[Code]) end;

function SlowCheck(Value: Int64): Integer; cdecl;
begin Trap(2); Result := 0 end;

function Argument: Integer; cdecl;
begin
  Assert(SP>0);
  Dec(SP);
  Result := Stack[SP];
end;

procedure ResultWord(Value: Integer); cdecl;
begin Answer := Value end;

function Reserve(N: Integer): Integer; cdecl;
begin
  Assert((N>0) and (N<=Length(Mem)-Top));
  Result := Top;
  Inc(Top,N);
end;

procedure ReturnFrame; cdecl;
begin
  Assert((SP=0) and not Returned and not Stopped);
  Returned := True;
end;

procedure Finish; cdecl;
begin Stopped := True end;

function Service(Op,A,B: Integer): Integer; cdecl;
var Offset,Address: Integer;
begin
  LastOp := Op;
  LastA := A;
  Inc(Calls);
  Result := 0;
  case Op of
    devFill,devTone: ;
    devLine,devRect,devCircle: begin
      Assert(Calls<=3);
      Move(Mem[A],Drawing[Calls-1],SizeOf(Drawing[0]));
    end;
    devTextRow: begin
      Assert((Mem[A]=40) and (Mem[A+1]=7) and (Mem[A+2]=46) and (Mem[A+3]=1));
      Assert(B=3);
    end;
    devReadKey: Result := Key;
    devReadChar: Result := 67;
    devTicks: Result := Tick;
    devPump: begin
      Delay := A;
      Inc(Polls);
      Inc(Tick,16);
      Result := Key;
    end;
    devMousePending: Result := Ord(Pending);
    devMousePoll: begin
      Delay := A;
      Inc(Polls);
      Mem[B] := 17;
      Mem[B+1] := -5;
      Mem[B+2] := Key;
      Mem[B+3] := OldButtons;
      Mem[B+4] := Ord(Ped);
      OldButtons := Buttons;
      Result := Buttons;
    end;
    devMouseSave: begin Key := A; Pending := True end;
    devMouseClear: Pending := False;
    devMouseGet: begin Mem[A] := 17; Mem[A+1] := -5; Mem[A+2] := Key end;
    devSerialError: Trap(2);
    devSerialReady: if A<>2 then Trap(2);
    devSerialRead,devSerialWrite: begin
      Assert((Mem[A]=32) and (Mem[A+1]=2) and (B=4));
      Result := BytesRead;
    end;
    devLoadFile: begin
      Assert((A=32) and (B=3));
      Result := FileSize;
    end;
    devReadBlock,devWriteBlock: begin
      Offset := Mem[A];
      Address := Mem[A+1];
      Assert((Offset>=0) and (B>0) and (Address>0) and (B<=(D.Limit-Address)*4));
      if Op=devReadBlock then begin
        Assert(Offset+B<=FileSize);
        Move(PByte(@InputFile)[Offset],Mem[Address],B);
      end else begin
        Assert(Offset+B<=Length(PBM));
        Move(Mem[Address],PBM[Offset+1],B);
      end;
    end;
    devBeginFile: SetLength(PBM,A);
    devCreateFile: Published := True;
    devRasterError: begin Error := A; Trap(2) end;
  else Assert(False) end;
end;

procedure Call(const Image: TCodeModule; Run: TRunner; PC: Integer;
               const Args: array of Integer; Valid: Boolean=True);
var I: Integer;
begin
  Assert((PC>0) and (PC<Image.Procs));
  Assert(PLongInt(@Image.Data[64+4*Image.Pool])[PC]=PC);
  Returned := False;
  Stopped := False;
  Calls := 0;
  Top := D.Frame+4;
  SP := Length(Args);
  for I := 0 to SP-1 do Stack[I] := Args[I];
  try
    Run(PC,D);
    Assert(Valid and (Returned xor Stopped) and (SP=0));
  except
    on EGuestTrap do Assert(not Valid and not Returned and not Stopped);
  end;
end;

procedure TestVideo;
begin
  Assert(Video.Globals=19);
  Call(Video,@Run857,2,[2]);
  Call(Video,@Run857,2,[4]);
  Call(Video,@Run857,3,[1]);
  Call(Video,@Run857,3,[-1]);
  Assert((Mem[14]=2) and (Mem[15]=1));
  Call(Video,@Run857,5,[3]);
  Assert((LastOp=devFill) and (LastA=3));
  Call(Video,@Run857,7,[10,20]);
  Assert((LastOp=devLine) and (Drawing[0,0]=10) and (Drawing[0,1]=20) and
         (Drawing[0,2]=10) and (Drawing[0,3]=20) and (Drawing[0,4]=2) and (Drawing[0,5]=1));
  Call(Video,@Run857,6,[2,3,4,5]);
  Assert((LastOp=devLine) and (Drawing[0,2]=4) and (Drawing[0,3]=5));
  Call(Video,@Run857,8,[1,2,7]);
  Assert((LastOp=devCircle) and (Drawing[0,2]=7));
  Call(Video,@Run857,10,[1,2,8,7]);
  Assert((LastOp=devRect) and (Drawing[0,3]=7));
  Call(Video,@Run857,11,[10,11,0]);
  Assert((Calls=3) and (Drawing[0,0]=5) and (Drawing[0,2]=15) and
         (Drawing[1,3]=10) and (Drawing[2,1]=12) and (Drawing[2,3]=16) and
         (Drawing[2,4]=3) and (Drawing[2,5]=0));
  Mem[D.Frame-1] := 3;
  Call(Video,@Run857,16,[40,7,46,1]);
  Assert(LastOp=devTextRow);
end;

procedure TestInput;
begin
  Key := -2;
  Call(Keyboard,@Run859,1,[]);
  Assert((Answer=67) and (LastOp=devReadChar));
  Key := -1;
  Call(Keyboard,@Run859,1,[]);
  Assert(Stopped);
  Tick := -3;
  Key := 0;
  Call(GameHost,@Run866,1,[19]);
  Assert((Answer=0) and (Polls=2) and (Delay=3));
  Key := 90;
  Call(GameHost,@Run866,1,[-1]);
  Assert((Answer=90) and (Delay=-1));
  Call(GameHost,@Run866,2,[220]);
  Assert((LastOp=devTone) and (LastA=220));
  Polls := 0;
  Buttons := 2;
  Call(Mouse,@Run869,4,[]);
  Assert((Delay=20) and Pending and (Key=&227));
  Call(Mouse,@Run869,2,[40,41,42]);
  Assert((Polls=1) and (Mem[40]=17) and (Mem[41]=-5) and (Mem[42]=&227));
  Call(Mouse,@Run869,3,[]);
  Assert(not Pending);
  Ped := True;
  Buttons := 0;
  Call(Mouse,@Run869,2,[40,41,42]);
  Assert((Polls=2) and (Mem[42]=&267));
end;

procedure TestSerial;
begin
  Call(Serial,@Run870,1,[2]);
  Assert(LastOp=devSerialReady);
  Call(Serial,@Run870,1,[1],False);
  Mem[60] := 2;
  Mem[61] := 4;
  BytesRead := 2;
  Call(Serial,@Run870,2,[32,5,60,61]);
  Assert((LastOp=devSerialRead) and (Mem[60]=4) and (Mem[61]=2));
  Mem[60] := 2;
  Mem[61] := 4;
  Call(Serial,@Run870,3,[32,5,60,61]);
  Assert((LastOp=devSerialWrite) and (Mem[60]=6) and (Mem[61]=0));
  Call(Serial,@Run870,2,[32,5,60,61]);
  Assert(Calls=0);
  Mem[61] := 1;
  Call(Serial,@Run870,2,[32,5,60,61],False);
  Assert((Calls=1) and (LastOp=devSerialError) and (LastA=1));
  Call(Serial,@Run870,3,[32,1048577,60,61],False);
  Assert((Calls=1) and (LastOp=devSerialError) and (LastA=0));
  Call(Serial,@Run870,3,[D.Limit-1,7,60,61],False);
  Mem[60] := High(Integer);
  Call(Serial,@Run870,3,[32,7,60,61],False);
  Assert((Calls=1) and (LastOp=devSerialError) and (LastA=1));
end;

procedure TestRaster;
const Expected = 'P4'#10'9 2'#10#$50#0#$80#$80;
begin
  InputFile[2] := 8;
  InputFile[4] := 1;
  InputFile[0] := 1;
  InputFile[1024] := $1501;
  FileSize := 4100;
  Call(Printer,@Run871,1,[32,3]);
  Assert(Published and (PBM=Expected));
  Published := False;
  InputFile[0] := 2;
  InputFile[1024] := $101;
  InputFile[1025] := 10;
  FileSize := 4104;
  Call(Printer,@Run871,1,[32,3]);
  Assert(Published and (PBM=Expected));
  Published := False;
  InputFile[0] := 3;
  FileSize := 4108;
  Call(Printer,@Run871,1,[32,3],False);
  Assert((Error=2) and not Published);
  InputFile[1] := Low(Integer);
  InputFile[2] := High(Integer);
  Call(Printer,@Run871,1,[32,3],False);
  Assert((Error=1) and not Published);
  FileSize := 4095;
  Call(Printer,@Run871,1,[32,3],False);
  Assert((Error=0) and not Published);
end;

begin
  D.MX := @Mem[0];
  D.Limit := Length(Mem);
  D.Frame := 64;
  D.GlobalBase := 8;
  D.GlobalLimit := 18;
  D.Reserve := @Reserve;
  D.Argument := @Argument;
  D.ResultWord := @ResultWord;
  D.ReturnFrame := @ReturnFrame;
  D.Finish := @Finish;
  D.Trap := @Trap;
  D.SlowCheck := @SlowCheck;
  D.Service := @Service;
  Init857(Video);
  Init859(Keyboard);
  Init866(GameHost);
  Init869(Mouse);
  Init870(Serial);
  Init871(Printer);
  TestVideo;
  TestInput;
  TestSerial;
  TestRaster;
  WriteLn('Legacy graphics, input, serial transfers and both PED raster encodings OK');
end.

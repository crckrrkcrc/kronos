program TestUserWalk;
{$mode objfpc}{$H+}{$C+}{$B-}
uses SysUtils, ExCodeTypes, ExLibInit, ExUserDirect, ExAot45_tskArgs, ExAot76_fsWalk;
const
  GuestNil = $7FFFFF80;
  Tokens = 800;
  OutputText = 500;
  Location = 600;
  Tag = 601;
var
  ArgsImage,WalkImage: TCodeModule;
  D: TDirectContext;
  Mem: array[0..8191] of LongInt;
  Stack: array[0..9] of Integer;
  SP,Count,Top,CloseCount: Integer;
  Returned,Opened,Scanning: Boolean;
  Exhausted: Boolean;
  Path: RawByteString;

procedure Trap(Code: Integer); cdecl;
begin raise ERangeError.CreateFmt('Invalid MX access %d',[Code]) end;

function Check(Value: Int64): Integer; cdecl;
begin
  if (Value<=0) or (Value>=D.Limit) then Trap(2);
  Result := Value;
end;

procedure Push(Value: Integer); cdecl;
begin Stack[SP] := Value; Inc(SP) end;

function Pop: Integer; cdecl;
begin Dec(SP); Result := Stack[SP] end;

function Reserve(Words: Integer): Integer; cdecl;
begin
  if (Words<0) or (Words>D.Limit-Top) then Trap(2);
  Result := Top;
  Inc(Top,Words);
end;

procedure ReturnFrame; cdecl;
begin Returned := True end;

procedure PutText(Index: Integer; const Text: RawByteString);
var I: Integer;
begin
  for I := 1 to Length(Text) do D.WriteByte(Index,I-1,Ord(Text[I]));
  D.WriteByte(Index,Length(Text),0);
end;

function Service(Op,A,B: Integer): Integer; cdecl;
var Last,Offset: Integer;
    Text: RawByteString;
begin
  Result := 0;
  case Op of
    ArgCount: Result := Count;
    ArgSpace: begin Assert(A=Count*2); Result := Tokens end;
    ArgWord: begin
      Assert((A>=0) and (A<Count));
      Mem[B] := 150+A*7;
      Mem[B+1] := 3;
      PutText(Mem[B],'a b');
    end;
    ArgFlag: Result := Ord((A=Ord('-')) and (B=Ord('q')));
    ArgValue: begin
      Assert(Mem[A]=300);
      Result := 1;
      Mem[B] := 301;
      Mem[B+1] := 1;
    end;
    ArgRange: begin
      Assert((A>=0) and (A<=B) and (B<Count));
      if A=B then Dec(Count) else Dec(Count,B-A);
    end;
    ArgScan: begin
      Assert((Mem[A]=1) and (Mem[A+1]=300) and (Mem[A+2]=1) and (Mem[A+3]=0));
      Assert((Mem[B]=310) and (Mem[B+1]=0) and (Mem[B+2]=320) and
             (Mem[B+3]=1) and (Mem[B+4]=1));
      Count := 2;
    end;
    ArgLength: begin
      Assert(Mem[A]=300);
      if Mem[A+1]<0 then Exit(-1);
      Result := 2;
    end;
    ArgText: begin PutText(B,'68'); Result := 2 end;
    ArgReset: Count := 0;
    WalkCreate: begin
      Assert((Mem[A]=300) and (Mem[A+2]=1));
      Mem[A+2] := 3;
      Mem[B] := 0;
      Opened := True;
      Result := 1;
    end;
    WalkClose: begin
      Assert((A=1) and Opened);
      Inc(CloseCount);
    end;
    WalkSize: begin
      Assert(Opened and (A=1));
      Result := Length(Path);
    end;
    WalkPath,WalkBase,WalkFile,WalkRelative: begin
      Assert(Opened and (A=1));
      Offset := Mem[B+2];
      Last := Mem[B+1];
      case Op of
        WalkPath: Text := Path;
        WalkBase: Text := 'foo';
        WalkFile: Text := 'example.c';
        WalkRelative: case Mem[B+3] of
          Ord('0'): Text := 'example';
          Ord('@'): Text := 'dir';
          Ord('.'): Text := 'example.c';
        end;
      end;
      if Last<0 then Exit;
      Text := Copy(Text,1,Last-Offset);
      if Length(Text)>0 then Move(Text[1],PByte(@Mem[Mem[B]])[Offset],Length(Text));
      PByte(@Mem[Mem[B]])[Offset+Length(Text)] := 0;
      Result := Offset+Length(Text);
    end;
    WalkAdvance: begin
      Assert(Opened and (A=1));
      Mem[B] := 0;
      Result := 1;
    end;
    WalkReset: begin Assert((A=1) and (B=0)); Exhausted := False end;
    WalkRead: begin
      Assert(Opened and (A=1));
      if Exhausted then Exit(0);
      Exhausted := True;
      PutText(Mem[B],'example.c');
      Result := 1;
    end;
    WalkMode: begin
      Assert(Opened and (A=1));
      Result := 9;
    end;
    WalkFree: begin
      Assert(Opened and (A=1));
      Opened := False;
    end;
  else Assert(False) end;
end;

procedure Invoke(Ordinal,Entry: Integer); cdecl;
var Flag,Offset,Limit,Source,At: Integer;
begin
  Assert((Ordinal=1) and (Entry=15));
  Flag := Pop;
  Offset := Pop;
  Limit := Pop;
  Source := Pop;
  At := Pop;
  Assert((SP=0) and (Mem[Offset]=0) and (Limit=2));
  Assert((D.ReadByte(Source,0)=Ord('6')) and (D.ReadByte(Source,1)=Ord('8')));
  Mem[At] := 68;
  Mem[Flag] := 1;
  Scanning := True;
end;

procedure Call(Slot,N: Integer; const Args: array of Integer);
var PC,I: Integer;
begin
  D.Frame := 1000;
  Top := D.Frame+4;
  if Slot=45 then PC := PLongInt(@ArgsImage.Data[64+4*ArgsImage.Pool])[N]
  else PC := PLongInt(@WalkImage.Data[64+4*WalkImage.Pool])[N];
  Assert(SP=0);
  for I := 0 to High(Args) do Push(Args[I]);
  repeat
    Returned := False;
    Scanning := False;
    if Slot=45 then Run45(PC,D) else Run76(PC,D);
    Assert(Scanning xor Returned);
  until Returned;
end;

begin
  Init45(ArgsImage);
  Init76(WalkImage);
  D.MX := @Mem[0];
  D.Limit := Length(Mem);
  D.GlobalBase := 1;
  D.GlobalLimit := 7;
  D.Service := @Service;
  D.Argument := @Pop;
  D.ResultWord := @Push;
  D.Reserve := @Reserve;
  D.ReturnFrame := @ReturnFrame;
  D.Invoke := @Invoke;
  D.SlowCheck := @Check;
  D.Trap := @Trap;
  Count := 3;
  Call(45,0,[]);
  Assert((Pop=0) and (Mem[D.Global(3)]=2) and (Mem[D.Global(2)]=Tokens));
  Assert((Mem[Tokens+1]=3) and (D.ReadByte(Mem[Tokens],1)=32));
  Call(45,2,[2,1]);
  Assert(Mem[D.Global(3)]=1);
  Call(45,1,[0]);
  Assert(Mem[D.Global(3)]=0);
  Call(45,3,[Ord('-'),Ord('q')]);
  Assert(Pop=1);
  Call(45,4,[300,1,Location]);
  Assert((Pop=1) and (Mem[Location]=301));
  Mem[Location] := 12;
  Call(45,5,[300,-1,Location]);
  Assert((Pop=0) and (Mem[Location]=12));
  Call(45,5,[300,1,Location]);
  Assert((Pop=1) and (Mem[Location]=68));
  Call(45,6,[]);
  Assert(Mem[D.Global(3)]=-1);
  Mem[996] := 1;
  Mem[997] := 300;
  Mem[998] := 1;
  Mem[999] := 0;
  Call(45,7,[1,310,0,320,1]);
  Assert(Mem[D.Global(3)]=1);
  Call(76,0,[]);
  Assert((Pop=0) and (Mem[D.Global(2)]=GuestNil));
  Call(76,1,[Location,300,1,1]);
  Assert((Mem[Location]=1) and (Mem[D.Global(3)]=3));
  Assert((Mem[D.Global(4)]=1) and (Mem[D.Global(5)]=0));
  Call(76,5,[1]);
  Assert(Pop=1);
  Call(76,9,[1,OutputText,32,Tag]);
  Assert((Pop=1) and (Mem[Tag]=9));
  Call(76,9,[1,OutputText,32,Tag]);
  Assert(Pop=0);
  Call(76,11,[1]);
  Call(76,9,[1,OutputText,32,Tag]);
  Assert((Pop=1) and (StrPas(PAnsiChar(@Mem[OutputText]))='example.c'));
  Path := 'dir';
  Call(76,12,[1,OutputText,32]);
  Assert(StrPas(PAnsiChar(@Mem[OutputText]))='dir/example.c');
  Path := '.';
  Call(76,12,[1,OutputText,32]);
  Assert(StrPas(PAnsiChar(@Mem[OutputText]))='example.c');
  Path := '.hidden';
  Call(76,12,[1,OutputText,1]);
  Assert(StrPas(PAnsiChar(@Mem[OutputText]))='.');
  PutText(OutputText,'$@/$.');
  Call(76,10,[1,OutputText,4,OutputText,32]);
  Assert(StrPas(PAnsiChar(@Mem[OutputText]))='dir/example.c');
  Call(76,16,[Location]);
  Assert((Mem[Location]=GuestNil) and (CloseCount=2));
  Assert(SP=0);
  WriteLn('fsWalk and tskArgs ARM adapters OK');
end.

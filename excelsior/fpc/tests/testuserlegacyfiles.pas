program TestUserLegacyFiles;
{$mode objfpc}{$H+}{$C+}{$B-}
uses SysUtils, ExCodeTypes, ExLibInit, ExUserDirect,
     ExAot843_LegacyBIO, ExAot847_LegacyTerminal, ExAot848_LegacyEdit,
     ExAot849_LegacyStdIO, ExAot860_LegacyTerminal286, ExAot872_LegacyWMHost;

type
  TRun = procedure(var PC: Integer; const D: TDirectContext);
  EBadCall = class(Exception);
var
  D: TDirectContext;
  Mem: array[0..100127] of LongInt;
  Values: array[0..15] of Integer;
  Depth,SP,Top,NextPC,Error,InPos,Mode,Code,Count,Used,Ret,Target,Slot: Integer;
  Prompt,Response: RawByteString;
  Called: Boolean;
  Line: TBytes;

procedure Trap(N: Integer); cdecl;
begin raise EBadCall.CreateFmt('slot trap %d',[N]) end;

function Check(V: Int64): Integer; cdecl;
begin
  if (V<=0) or (V>=Length(Mem)) then Trap(2);
  Result := V;
end;

function Pop: Integer; cdecl;
begin
  Assert(SP>0);
  Dec(SP);
  Result := Values[SP];
end;

procedure Push(V: Integer); cdecl;
begin
  Values[SP] := V;
  Inc(SP);
end;

function Reserve(N: Integer): Integer; cdecl;
begin
  Result := Top;
  Inc(Top,N);
  Assert((N>=0) and (Top<=256));
end;

procedure Release(N: Integer); cdecl;
begin
  Dec(Top,N);
  Assert(Top>=D.Frame+4);
end;

procedure Store(V: Integer); cdecl;
begin Mem[Reserve(1)] := V end;

procedure ReturnFrame; cdecl;
begin
  Assert(Ret=0);
  Inc(Ret);
  Top := D.Frame;
end;

procedure IndirectCall; cdecl;
begin
  Assert((NextPC>17) and not Called);
  Dec(Top);
  Assert(Mem[Top]=$01000006);
  Assert(Pop()=255);
  Assert(Pop()=Top-64);
  Assert(Mem[Top-64]=$21444142);
  Called := True;
end;

function Service(Op,A,B: Integer): Integer; cdecl;
var Text: RawByteString;
begin
  Result := 0;
  case Op of
    ftSession: Result := Mode;
    ftEmit: begin SetString(Text,PAnsiChar(@Mem[A]),B); Prompt := Prompt+Text end;
    ftLineByte: begin
      Assert((A>=0) and (A<1048576));
      if A>=Length(Line) then SetLength(Line,A+256);
      Line[A] := Byte(B);
    end;
    ftLineCopy: begin
      Assert((B>=0) and (B<=Length(Line)));
      if B>0 then System.Move(Line[0],Mem[A],B);
      if A<>0 then PByte(@Mem[A])[B] := 0;
      Line := nil;
    end;
    ftReadChar: begin
      Inc(InPos);
      if InPos<=Length(Response) then Result := Ord(Response[InPos]);
    end;
    ftFormat: begin
      Assert((Mem[A]=7) and (Mem[A+1]=15) and (Mem[A+2]=31) and (Mem[A+3]=2));
      Prompt := Prompt+'formatted';
    end;
    ftDescriptor: if A=1 then Result := ftLive else if A=2 then Result := ftTemporary;
    ftModify: Assert(A=1);
    ftPending: Result := 2;
    ftBeginCallback: begin
      if Depth>=32 then Trap(ftBadCallback);
      Inc(Depth);
      Result := SP;
    end;
    ftEndCallback: begin
      Assert((Depth>0) and (A=SP));
      Dec(Depth);
    end;
    ftError: Result := Error;
    ftSetError: Error := A;
    ftDiagnostic: begin
      Assert((A=143) and (Mem[B]=7) and (Mem[B+1]=15));
      Assert(Mem[B+4]=255);
      Mem[Mem[B+3]] := $21444142;
    end;
    ftOpenRead: begin
      Assert((Mem[A]=7) and (Mem[A+1]=15));
      if Code=0 then Mem[B] := 1;
      Result := Code;
    end;
    ftSeek: begin Assert(A=1); Target := Mem[B]; Assert(Mem[B+1]=0) end;
    ftWrite: begin
      Assert(Mem[B]=7);
      Count := Mem[B+1];
      Target := Mem[B+2];
      Result := Code;
    end;
    ftRead: begin
      if Mem[B+1]=1 then begin
        Inc(InPos);
        if InPos>Length(Response) then Exit(ftNoData);
        Mem[Mem[B]] := Ord(Response[InPos]);
      end else begin
        Count := Mem[B+1];
        Mem[B+1] := Used;
        if Used>0 then Mem[Mem[B]] := $5A;
        Result := Code;
      end;
    end;
    ftDirName: begin
      Assert((Mem[A]=7) and (Mem[A+1]=15) and (B=4) and (Mem[A+3]=20) and (Mem[A+4]=31));
      Result := 1;
    end;
    ftFault: Trap(A);
  else raise EBadCall.CreateFmt('unexpected service %d',[Op]) end;
end;

procedure Run(Entry: TRun; Slot: Integer; const Args: array of Integer);
var I: Integer;
begin
  SP := 0;
  for I:=0 to High(Args) do Push(Args[I]);
  Top := D.Frame+4;
  Ret := 0;
  InPos := 0;
  NextPC := Slot;
  Entry(NextPC,D);
  Assert((Ret=1) and (Top=D.Frame));
end;

begin
  D.Limit := Length(Mem);
  D.MX := @Mem[0];
  D.Frame := 64;
  D.Argument := @Pop;
  D.ResultWord := @Push;
  D.Reserve := @Reserve;
  D.Release := @Release;
  D.Store := @Store;
  D.IndirectCall := @IndirectCall;
  D.ReturnFrame := @ReturnFrame;
  D.Trap := @Trap;
  D.SlowCheck := @Check;
  D.Service := @Service;
  Run(@Run872,8,[7,15,4,20,31]);
  Assert((Pop()=1) and (SP=0));
  Run(@Run872,2,[$A3]);
  Assert(Pop()=$B3);
  Run(@Run872,2,[$C1]);
  Assert(Pop()=$E1);
  Run(@Run872,4,[48]);
  Assert(Pop()=1);
  Run(@Run872,3,[55]);
  Assert(Pop()=7);
  Run(@Run860,5,[7,15,31,2]);
  Run(@Run847,1,[7,15,31,2]);
  Assert(Prompt='formattedformatted');
  Prompt := '';
  Run(@Run847,10,[5,18]);
  Assert(Prompt=#27'[6;19H');
  Prompt := '';
  Response := 'ax'#8'b'#13;
  Mode := ftEditor;
  Mem[7] := Ord('>');
  Run(@Run848,1,[7,0,7,3]);
  Assert((Prompt='>ax'#8' '#8'b') and ((Mem[7] and $FFFFFF)=$6261));
  Mem[7] := $58585858;
  Response := 'ab'#8#8#13;
  Run(@Run848,1,[0,-1,7,3]);
  Assert((Mem[7]=$58585800) and (Line=nil));
  Mode := 0;
  Response := StringOfChar('z',400000);
  Run(@Run848,1,[0,-1,96,400000]);
  Assert((Mem[96]=$7A7A7A7A) and (Mem[100095]=$7A7A7A7A) and ((Mem[100096] and 255)=0));
  Run(@Run848,1,[0,-1,0,-1]);
  Assert(Line=nil);
  Response := '';
  Run(@Run848,1,[0,-1,96,400000]);
  Assert((Mem[96] and 255)=0);
  Response := 'q';
  Run(@Run849,5,[1,96,400000]);
  Assert((Pop()=1) and ((Mem[96] and 65535)=Ord('q')));
  Response := '';
  Run(@Run849,5,[1,96,400000]);
  Assert((Pop()=0) and ((Mem[96] and 255)=0));
  for Slot:=6 to 7 do
    try
      Run(@Run849,Slot,[1,7,-1]);
      Assert(False);
    except on E: EBadCall do Assert(E.Message='slot trap 1') end;
  Response := 'Y';
  Prompt := '';
  Run(@Run849,36,[0,-1]);
  Assert((Pop()=1) and (Prompt=#10));
  Response := 'a'#13'b'#30;
  Run(@Run849,5,[1,7,7]);
  Assert((Pop()=4) and ((Mem[7] and $FFFFFF)=$6261));
  Code := ftNoData;
  Used := 1;
  Run(@Run849,6,[1,7,4]);
  Assert((Pop()=1) and (Count=4));
  Mem[7] := -1;
  Run(@Run843,11,[1,1,7,4]);
  Assert((Pop()=0) and (Target=4096) and (Mem[7]=$5A));
  Code := 0;
  Run(@Run843,12,[2,3,7,4]);
  Assert((Pop()=0) and (Target=12288) and (Count=4));
  Run(@Run843,11,[2,0,0,0]);
  Assert(Pop()=0);
  Code := 143;
  Mem[12] := -1;
  Run(@Run843,4,[0,12,7,15]);
  Assert((Pop()=1) and (Error=143) and (Mem[12]=-1));

  { An independent frame for a nested operation, with a value under the
    incoming arguments. Resume at the PC the adapter really requested. }
  Depth := 32;
  try
    Run(@Run843,5,[12,7,15,$01000006]);
    Assert(False);
  except on E: EBadCall do Assert(Depth=32) end;
  Depth := 31;
  SP := 0;
  Push(81); Push(12); Push(7); Push(15); Push($01000006);
  Top := D.Frame+4;
  NextPC := 5;
  Ret := 0;
  Run843(NextPC,D);
  Assert((Depth=32) and Called and (Ret=0) and (SP=1) and (Error=143));
  D.Frame := Top;
  Reserve(4);
  Slot := 3;
  Push(12);
  Run843(Slot,D);
  Assert((Error=0) and (Pop()=0) and (SP=1));
  D.Frame := 64;
  Ret := 0;
  Run843(NextPC,D);
  Assert((Ret=1) and (Top=D.Frame) and (Error=143) and (Pop()=1) and (Pop()=81));
  Assert(Depth=31);
  Called := False;
  Push(12); Push(7); Push(15); Push($01000006);
  Top := D.Frame+4;
  NextPC := 5;
  Ret := 0;
  Run843(NextPC,D);
  Assert(Called and (Depth=32));
  Run843(NextPC,D);
  Assert((Depth=31) and (Error=143) and (Pop()=1));
  WriteLn('legacy file and terminal adapters OK');
end.

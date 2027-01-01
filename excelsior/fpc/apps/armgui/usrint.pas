program UsrInt;
{$mode objfpc}{$H+}{$B-}{$Q-}{$R-}{$J-}
uses tskArgs, ExArmCopy, ExArmLegacy, ExArmClock, ExUserMath, StdIO, BIO, osKernel, UsrFileIO;

{ users/int/int.m, P4.1. All addresses are guest word numbers. Only the
  boot image supplied by the caller is available to the guest disk ports. }
procedure Run;
const
  CoreWords=65536;
  ExternalFrame=$80000000;
  SavedMask=$40000000;
  Budget=10000000;
var
  Ram: array[0..CoreWords-1] of Integer;
  A:array[0..7] of Integer;
  Top,G,L,PC,Mask,S,H,P,F,Executed,Timer: Integer;
  Disk:PAnsiChar;
  Size:Integer;
  Opened,Writable:Boolean;

  {$I usrlegacy.inc}

  function Address(N:Integer):Integer;
  begin
    Result:=N and $3FFFFFFF;
    if Result>=CoreWords then StdIO.Fail('Bad memory address')
  end;

  function Load(N:Integer):Integer; inline;
  begin
    Result:=Ram[Address(N)]
  end;

  procedure Put(N,Value:Integer); inline;
  begin
    Ram[Address(N)]:=Value
  end;

  function Fetch:Integer;
  begin
    if (Cardinal(PC)>65535) or (Cardinal(F)>=CoreWords) or (F+(PC shr 2)>=CoreWords) then
      StdIO.Fail('Bad instruction address');
    Result:=(Cardinal(Ram[F+(PC shr 2)]) shr ((PC and 3)*8)) and 255;
    Inc(PC)
  end;

  function Immediate(Bytes:Integer):Integer;
  var I:Integer;
  begin
    Result:=0;
    for I:=0 to Bytes-1 do Result:=Result or (Fetch shl (I*8))
  end;

  procedure Push(V:Integer);
  begin
    if Top=Length(A) then StdIO.Fail('Operand stack overflow');
    A[Top]:=V; Inc(Top)
  end;

  function Pop:Integer;
  begin
    if Top=0 then StdIO.Fail('Operand stack underflow');
    Dec(Top); Result:=A[Top]
  end;

  procedure SaveStack;
  var N:Integer;
  begin
    N:=Top;
    while Top>0 do begin Put(S,Pop); Inc(S) end;
    Put(S,N); Inc(S)
  end;

  procedure RestoreStack;
  var N:Integer;
  begin
    Dec(S); N:=Load(S);
    if Cardinal(N)>Cardinal(Length(A)-Top) then StdIO.Fail('Bad operand stack');
    while N>0 do begin Dec(S); Push(Load(S)); Dec(N) end
  end;

  procedure Save;
  begin
    Put(1,P); SaveStack;
    Put(P,G); Put(P+1,L); Put(P+2,PC); Put(P+3,Mask); Put(P+4,S)
  end;

  procedure Restore;
  begin
    Put(0,P);
    G:=Load(P); F:=Load(G); L:=Load(P+1); PC:=Load(P+2);
    Mask:=Load(P+3); S:=Load(P+4); H:=Load(P+5)-16;
    RestoreStack
  end;

  procedure Transfer(ToSlot,FromSlot:Integer);
  var NextProcess:Integer;
  begin
    NextProcess:=Load(ToSlot); Put(FromSlot,P);
    Save; P:=NextProcess; Restore
  end;

  procedure Trap(Code:Integer);
  begin
    if not (Code in [$47,1]) then begin
      WriteString('Trap '); Hex(Code,2); WriteString(#10); BIO.CopyOp(cmStop,1,nil)
    end;
    if Code=$47 then begin
      Put(P+6,Code); Code:=$3F;
      if Mask>=0 then Exit
    end else if Mask and 2=0 then Exit;
    Transfer(Code*2,Load(Code*2+1))
  end;

  procedure Reserve(N:Integer);
  begin
    if (N<0) or (S<0) or (N>CoreWords) or (S>CoreWords-N) or (H<S+N) then Trap($40)
  end;

  procedure Mark(Parent:Integer; External:Boolean);
  begin
    Reserve(4);
    Put(S,Parent); Put(S+1,L);
    if External then Put(S+2,Integer(Cardinal(PC) or ExternalFrame)) else Put(S+2,PC);
    L:=S; Inc(S,4)
  end;

  function ReadOnlyBlock(Start,At,Bytes:Integer):Integer;
  var R:TCopyRequest;
  begin
    R.Source:=Disk; R.Count:=Bytes; R.Offset:=Start; R.Data:=@Ram[At];
    if BIO.CopyOp(cmTryRead,0,@R)=Bytes then Result:=0 else Result:=1
  end;

  function TransferBlock(Writing:Boolean):Integer;
  var Block,At,Bytes,Op:Integer;
  begin
    Bytes:=Pop; At:=Address(Pop); Block:=Pop;
    if not Opened or (Cardinal(Block)>$7FFFF) or (Cardinal(Bytes)>4096) or
       (At>CoreWords-((Bytes+3) shr 2)) or (Block*4096>Size-Bytes) then Exit(1);
    if Writing and not Writable then Exit(1);
    if Bytes=0 then Exit(0);
    if not Writable then Exit(ReadOnlyBlock(Block*4096,At,Bytes));
    if Stream(lgSeek,Block*4096)<>0 then Exit(1);
    if Writing then Op:=lgWrite else Op:=lgRead;
    Result:=Ord(Stream(Op,Bytes,@Ram[At])<>Bytes)
  end;

  procedure Ports(Op:Integer);
  var Data,Port:Integer; Ch:AnsiChar;
  begin
    case Op of
      $90: case Pop and $FFF of
        $FB8: Push(128*Ord(osKernel.ClockOp(clkReady,0,nil)>0));
        $FB9: Push(osKernel.ClockOp(clkReadKey,0,nil) and 255);
        $FBA: Push(128)
        else Push(0)
      end;
      $91: begin
        Data:=Pop; Port:=Pop and $FFF;
        if Port=$FBB then begin Ch:=Chr(Data and 255); WriteString(@Ch,1) end
      end;
      $92,$93: Push(TransferBlock(Op=$93));
      $94: begin
        if Opened then begin Push(1); Exit end;
        if Writable then begin
          Data:=Stream(lgUpdate,0,Disk);
          if Data<>0 then begin Push(Data); Exit end;
          Size:=Stream(lgSize)
        end;
        Opened:=True; Push(0)
      end;
      $95: begin
        if not Opened then Push(1)
        else begin
          Opened:=False;
          if Writable then Push(Stream(lgClose)) else Push(0)
        end
      end
    end
  end;

  function Base(Op:Integer):Integer;
  begin
    case Op of
      0: Result:=L;
      1: Result:=G;
      2: Result:=Load(Load(G-Fetch-1));
      else Result:=Pop
    end;
    Inc(Result,Fetch)
  end;

  procedure Call(Op:Integer);
  var Index,Target,Frame:Integer;
  begin
    case Op of
      $CC: begin
        Target:=Load(G-Fetch-1) and $3FFFFF;
        Index:=Fetch; Mark(G,True); G:=Load(Target); F:=Load(G)
      end;
      $CD: begin Index:=Fetch; Mark(Pop,False) end;
      $CE: begin
        Dec(S); Frame:=Load(S); Index:=Cardinal(Frame) shr 24;
        Mark(G,True); G:=Load(Frame and $FFFFFF); F:=Load(G)
      end;
      $CF: begin Index:=Fetch; Mark(L,False) end;
      else begin Index:=Op and 15; Mark(L,False) end
    end;
    PC:=Index*4;
    PC:=Immediate(4)
  end;

  function GetByte(Adr,Index:Integer):Integer;
  begin
    Result:=(Cardinal(Load(Adr+(Index shr 2))) shr (8*(Index and 3))) and 255
  end;

  procedure ChangeByte(Adr,Index,Value:Integer);
  var Shift:Integer;
  begin
    Inc(Adr,Index shr 2); Shift:=8*(Index and 3);
    Put(Adr,(Load(Adr) and not (255 shl Shift)) or ((Value and 255) shl Shift))
  end;

  procedure CopyWords(Dest,Source,Count:Integer);
  var K:Integer;
  begin
    if Cardinal(Count)>CoreWords then StdIO.Fail('Bad transfer count');
    for K:=0 to Count-1 do Put(Dest+K,Load(Source+K))
  end;

  procedure Step(Op:Integer);
  var I,J,K,LowBound,HighBound,Offset:Integer;

  begin
    case Op of
      $00..$0F: Push(Op);
      $10: Push(Fetch);
      $11: Push(Immediate(2));
      $12: Push(Immediate(4));
      $13: Push($7FFFFF80);
      $14..$17: Push(Base(Op and 3));
      $18..$1F: begin
        if Odd(Op) or (Pop=0) then begin
          Offset:=Immediate(2-((Op shr 1) and 1));
          if Op and 4<>0 then Dec(PC,Offset) else Inc(PC,Offset)
        end else Inc(PC,2-((Op shr 1) and 1))
      end;
      $20..$23: Push(Load(Base(Op and 3)));
      $24..$2F: Push(Load(L+(Op and 15)));
      $30..$33: begin I:=Pop; Put(Base(Op and 3),I) end;
      $34..$3F: Put(L+(Op and 15),Pop);
      $40: begin I:=Pop; Push(GetByte(Pop,I)) end;
      $41: begin I:=Pop; Push(Load(Pop+I)) end;
      $42..$4F: Push(Load(G+(Op and 15)));
      $50: begin I:=Pop; J:=Pop; ChangeByte(Pop,J,I) end;
      $51: begin I:=Pop; J:=Pop; Put(Pop+J,I) end;
      $52..$5F: Put(G+(Op and 15),Pop);
      $60..$6F: Push(Load(Pop+(Op and 15)));
      $70..$7F: begin I:=Pop; Put(Pop+(Op and 15),I) end;
      $80,$CB: ;
      $82: Push(Mask);
      $83: begin
        if Load(L+2) and SavedMask=0 then begin
          Put(L+2,Load(L+2) or SavedMask); Put(L+3,Mask)
        end;
        Mask:=Pop
      end;
      $84: Trap(Pop);
      $85: begin I:=Pop; Transfer(I,Pop) end;
      $86: begin I:=Pop; Push(Load(I)); Put(I,0) end;
      $87: Dec(PC);
      $88: begin I:=Pop; Push(Pop+I) end;
      $89: begin I:=Pop; Push(Pop-I) end;
      $8A: begin I:=Pop; Push(Pop*I) end;
      $8B,$AF: begin
        I:=Pop; J:=Pop;
        if I=0 then Trap($41);
        if (J=Low(Integer)) and (I=-1) then begin
          if Op=$8B then Push(J) else Push(0)
        end else if Op=$8B then Push(KronosDivide(J,I,kdDiv)) else Push(KronosDivide(J,I,kdMod))
      end;
      $8C..$8F: begin
        I:=Pop and 31; J:=Pop;
        case Op of
          $8C: Push(J shl I);
          $8D: Push(Cardinal(J) shr I);
          $8E: Push((J shl I) or (Cardinal(J) shr ((32-I) and 31)));
          $8F: Push((Cardinal(J) shr I) or (J shl ((32-I) and 31)))
        end
      end;
      $90..$95: Ports(Op);
      $A0..$A5: begin
        I:=Pop; J:=Pop;
        case Op of
          $A0: Push(Ord(J<I));
          $A1: Push(Ord(J<=I));
          $A2: Push(Ord(J>I));
          $A3: Push(Ord(J>=I));
          $A4: Push(Ord(J=I));
          $A5: Push(Ord(J<>I))
        end
      end;
      $A6: Push(Abs(Pop));
      $A7: Push(-Pop);
      $A8: begin I:=Pop; Push(Pop or I) end;
      $A9: begin I:=Pop; Push(Pop and I) end;
      $AA: begin I:=Pop; Push(Pop xor I) end;
      $AB: begin I:=Pop; Push(Pop and not I) end;
      $AC: begin I:=Pop; Push(Ord(Cardinal(I)<32) and 1 and (Cardinal(Pop) shr I)) end;
      $AD: Push(1 shl (Pop and 31));
      $AE: Push(Ord(Pop=0));
      $B0: Dec(S,Pop);
      $B1: I:=Pop;
      $B2: begin I:=Pop; RestoreStack; Push(I) end;
      $B3: begin Reserve(Top+1); SaveStack end;
      $B4: begin Reserve(Top+1); I:=Pop; SaveStack; Put(S,I); Inc(S) end;
      $B5: begin I:=Pop; Push(I); Push(I) end;
      $B6,$B7: begin
        J:=Pop;
        if Op=$B6 then J:=(J+5) div 4;
        Reserve(J); Put(L+Fetch,S); I:=Pop;
        CopyWords(S,I,J); Inc(S,J)
      end;
      $B8: begin
        Reserve(2); I:=Fetch; HighBound:=Pop; LowBound:=Pop; J:=Pop;
        Offset:=Immediate(2);
        if ((I=0) and (LowBound<=HighBound)) or ((I<>0) and (LowBound>=HighBound)) then begin
          Put(J,LowBound); Put(S,J); Put(S+1,HighBound); Inc(S,2)
        end else Inc(PC,Offset)
      end;
      $B9: begin
        HighBound:=Load(S-1); J:=Load(S-2);
        K:=ShortInt(Fetch); Offset:=Immediate(2);
        I:=Load(J)+K;
        if ((K>=0) and (I>HighBound)) or ((K<=0) and (I<HighBound)) then Dec(S,2)
        else begin Put(J,I); Dec(PC,Offset) end
      end;
      $BA: begin
        Reserve(1); Offset:=Immediate(2); Inc(PC,Offset);
        J:=Pop; LowBound:=Immediate(2); HighBound:=Immediate(2);
        Put(S,PC+2*(HighBound-LowBound)+4); Inc(S);
        if (J>=LowBound) and (J<=HighBound) then Inc(PC,2*(J-LowBound+1));
        Offset:=Immediate(2); Dec(PC,Offset)
      end;
      $BB: begin Dec(S); PC:=Load(S) end;
      $BC: begin Reserve(1); Offset:=Immediate(2); Put(S,Offset+PC); Inc(S) end;
      $BE,$BF: if (Pop<>0)=(Op=$BF) then Inc(PC)
                else begin Push(Ord(Op=$BE)); Offset:=Fetch; Inc(PC,Offset) end;
      $C0: begin K:=Pop; J:=Pop; CopyWords(Pop,J,K) end;
      $C1: begin J:=Pop; K:=Fetch; while K>0 do begin Put(J,Immediate(4)); Inc(J); Dec(K) end end;
      $C2: Push(Load(G+1)+Immediate(2));
      $C3: begin
        I:=Pop; J:=Pop; K:=0;
        repeat
          HighBound:=GetByte(I,K); LowBound:=GetByte(J,K); Inc(K)
        until (HighBound=0) or (LowBound=0) or (HighBound<>LowBound);
        Push(HighBound); Push(LowBound)
      end;
      $C4: begin I:=L; J:=Fetch; while J>0 do begin I:=Load(I); Dec(J) end; Push(I) end;
      $C5: Push(Load(L));
      $C6,$C7: begin
        HighBound:=Pop;
        if Op=$C6 then LowBound:=Pop else LowBound:=0;
        I:=Pop; Push(I);
        if (I<LowBound) or (I>HighBound) then Trap($4A)
      end;
      $C8,$C9: begin
        if Op=$C8 then K:=Pop else K:=Fetch;
        Reserve(K);
        if Op=$C8 then Push(S);
        Inc(S,K)
      end;
      $CA: begin
        S:=L; L:=Load(S+1); I:=Load(S+2); PC:=I and $FFFF;
        if I<0 then begin G:=Load(S); F:=Load(G) end;
        if I and SavedMask<>0 then Mask:=Load(S+3)
      end;
      $CC..$DF: Call(Op);
      $E0,$E1: begin
        I:=Pop; J:=Pop;
        if Cardinal(I)>31 then Trap($4A);
        if Op=$E0 then Put(J,Load(J) or (1 shl I))
        else Put(J,Load(J) and not (1 shl I))
      end;
      $E2,$E3: begin
        I:=Pop; J:=Pop;
        if Op=$E2 then Push(Ord((J and I)=J)) else Push(Ord((J and I)=I))
      end;
      $E4..$E7: begin
        if Op<$E6 then I:=1 else I:=Pop;
        J:=Pop;
        if Odd(Op) then I:=-I;
        Put(J,Load(J)+I)
      end;
      $E8: begin Reserve(1); Put(S,Pop); Inc(S) end;
      $E9: begin Dec(S); Push(Load(S)) end;
      $EA: begin K:=Pop; I:=Pop; Push(Pop+I*K) end;
      $EB: begin I:=Fetch; J:=Fetch; I:=Load(G-I-1); I:=(I and $FFFFFF) or (J shl 24) end;
      $F0: begin I:=Pop; J:=Pop; Push(I); Push(J) end;
      $F1: Push(L-Fetch-1);
      $F2: Push(Load(L-Fetch-1));
      $F3: Put(L-Fetch-1,Pop);
      $F4: begin I:=Pop; Put(Pop,I); Push(I) end;
      $FA: Push(P);
      $FE: begin WriteString(#10); Hex(Pop,8) end;
      $FF: Trap($49)
      else Trap(7)
    end
  end;

var I,Op:Integer;
begin
  if HelpOnly('usage: int.841.pas [-w] [INT.DISK]  Run a Kronos P4.1 image. Default read-only.'#10) then Exit;
  Disk:='INT.DISK';
  if tskArgs.WordCount>0 then Disk:=tskArgs.WordAt(0);
  Writable:=tskArgs.HasFlag('-','w'); Opened:=False;
  Size:=UsrFileIO.FileSize(Disk);
  if Size<4096 then StdIO.Fail('Bad boot block');
  if ReadOnlyBlock(0,0,4096)<>0 then StdIO.Fail('Bad boot block');
  for I:=1024 to High(Ram) do Ram[I]:=0;
  Top:=0; Executed:=0; Timer:=0;
  P:=Load(1); Restore;
  repeat
    if Executed>=Budget then StdIO.Fail('Instruction limit');
    if Timer>500 then begin Trap(1); Timer:=0 end;
    Op:=Fetch; Inc(Executed); Inc(Timer);
    if Op<>$81 then Step(Op)
  until Op=$81;
  Save;
  if Opened and Writable then CheckIO(Stream(lgClose),Disk);
  WriteString(#10'Kronos P4.1 stopped after ');
  WriteNumber(Executed); WriteString(' instructions'#10)
end;

begin
  Run
end.
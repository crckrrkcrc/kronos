program UsrLink;
{$I usrmxobject.inc}

const
  { The MX entry code from link.m walks the relocation, external,
    multiglobal and initialisation tables appended to the string pool. }
  Bootstrap: array[0..44] of Cardinal=(
    $000000AE,$00000008,$341308C9,$00153513,$B56134B5,
    $89101035,$642536B5,$6039B588,$E409143A,$1AA2002A,
    $60292613,$2638B588,$70886028,$14E40914,$181FE50A,
    $88652526,$3A6039B5,$2AE40914,$181AA200,$88602926,
    $60282438,$37890289,$70602728,$14E40914,$1D1FE50A,
    $88662526,$3A6039B5,$2AE40914,$151AA200,$88602926,
    $E4091438,$C8602928,$E4091470,$1FE50A14,$6725261A,
    $6039B588,$E409143A,$1AA2002A,$60292614,$E83BB588,
    $A413C8CE,$E40914B1,$1FE50A14,$00D1CA19,$FFFFFFCA);
var
  Imports: array[0..MaxRefs-1] of Integer;
  Reloc,Extern,Inits: array[0..MaxRefs] of Integer;
  Multi: array[0..2*MaxRefs] of Integer;
  Top: array[0..23] of Integer;
  NExt,NInit,NMulti,NRel,NExtern,MinStack,MoreStack,Pos,I,J,Len: Integer;
  Root: PAnsiChar;

  procedure AddRelocation(At: Integer);
  begin
    if NRel=MaxRefs then StdIO.Fail('Too many relocations');
    Inc(NRel); Reloc[NRel]:=At
  end;

  procedure AddStack(var Total: Integer; Increment: Integer);
  begin
    if Increment>High(Integer)-Total then Invalid;
    Inc(Total,Increment)
  end;

  { Reserve each module's image before descending. That also breaks cycles.
    Import order on disk is the reverse of the reference vector in memory. }
  procedure Visit(Index,Stamp: Integer);
  var Slot,At,Limit,Size,K,Loc,Entry,Table,StrLen,GlobalLen,C,Heap,ImpCount: Integer;
      Start: TName;
      Module: PAnsiChar;
  begin
    if Items[Index].Base<>0 then Exit;
    Module:=@Items[Index].Name;
    Limit:=Load(Module);
    if (Limit<0) or (Code[13]<>0) or ((Index<>0) and not Confirm(Module,20)) then begin
      if Index=0 then StdIO.Fail('Cannot link ',Module);
      Inc(NExt);
      Items[Index].Base:=-NExt;
      Exit
    end;
    if not Ask or (Index=0) then begin Print(Module); Print(#10) end;
    if (Index<>0) and (Stamp<>Code[1]) then StdIO.Fail('Time conflict in module ',Module);
    if (Index=0) and (Code[1]<>Code[2]) then StdIO.Fail('I can link program modules only.');
    StrLen:=Code[3]; GlobalLen:=Code[7]; C:=Code[4]; Heap:=Code[10];
    ImpCount:=Code[8]-1;
    if (NRefs+ImpCount>MaxRefs) or (Heap>MaxRefs-NMulti) then Invalid;
    AddStack(MinStack,Code[5]); AddStack(MoreStack,Code[6]);
    Size:=1+StrLen+GlobalLen+C;
    if Size>copyMaxBytes div 4-Pos then Invalid;
    Entry:=Pos; Inc(Pos,Size);
    Items[Index].Base:=Entry;
    Items[Index].FirstRef:=NRefs;
    Items[Index].Imports:=ImpCount;
    Table:=Entry+1+StrLen;
    At:=16+StrLen+C+Heap*2;
    for K:=0 to ImpCount-1 do begin
      if At>=Limit then Invalid;
      Loc:=Code[At];
      Slot:=Locate(Import(At,Limit));
      if Items[Slot].Time=0 then Items[Slot].Time:=Loc;
      Imports[NRefs]:=Slot; Inc(NRefs)
    end;
    for K:=ImpCount-1 downto 0 do begin
      Slot:=Imports[Items[Index].FirstRef+K];
      Visit(Slot,Items[Slot].Time)
    end;
    { A recursive visit reuses the bounded input buffer. }
    if Load(Module)<>Limit then Invalid;
    if (Code[3]<>StrLen) or (Code[4]<>C) or (Code[7]<>GlobalLen) or
       (Code[10]<>Heap) or (Code[8]<>ImpCount+1) then Invalid;
    CheckIO(Stream(lgSeek,Entry*4),@Destination);
    AddRelocation(Entry);
    Loc:=Table+ImpCount+1;
    Put(@Loc,4);
    Put(@Code[16],StrLen*4);
    for K:=0 to ImpCount-1 do begin
      Loc:=Items[Imports[Items[Index].FirstRef+K]].Base;
      if Loc<0 then begin
        Inc(NExtern); Extern[NExtern]:=Table+K; Loc:=-Loc-1
      end else AddRelocation(Table+K);
      Put(@Loc,4)
    end;
    AddRelocation(Table+ImpCount);
    Put(@Entry,4);
    AddRelocation(Table+ImpCount+1);
    Loc:=Table+GlobalLen; Put(@Loc,4);
    AddRelocation(Table+ImpCount+2);
    Loc:=Entry+1; Put(@Loc,4);
    At:=16+StrLen+C;
    for K:=0 to Heap-1 do begin
      if (Code[At]<2) or (Code[At]>=GlobalLen-ImpCount-1) or (Code[At+1]<0) then Invalid;
      Multi[2*NMulti+1]:=Table+ImpCount+1+Code[At];
      Multi[2*NMulti+2]:=Code[At+1];
      AddStack(MinStack,Code[At+1]);
      Inc(At,2); Inc(NMulti)
    end;
    Clear(@Start,SizeOf(Start));
    K:=(GlobalLen-ImpCount-3)*4;
    while K>0 do begin
      Loc:=K; if Loc>SizeOf(Start) then Loc:=SizeOf(Start);
      Put(@Start,Loc); Dec(K,Loc)
    end;
    Put(@Code[16+StrLen],4*C);
    Inc(NInit); Inits[NInit]:=Entry
  end;

  procedure Table(Index: Integer; Data: Pointer; Count: Integer);
  begin
    Top[Index]:=Pos; Put(Data,Count*4); Inc(Pos,Count)
  end;

begin
  if tskArgs.WordCount<2 then begin Print('link [-aiq] <program_name> <root_module_name>'#10); Exit end;
  SearchPath(tskArgs.HasFlag('-','a'));
  Ask:=not tskArgs.HasFlag('-','q');
  WithSuffix(tskArgs.WordAt(0),'.cod',Destination);
  Len:=Span(@Destination)-4;
  if (Len<1) or (Len>15) then StdIO.Fail('Invalid program name: ',@Destination);
  Clear(@Top,SizeOf(Top)); CopyBytes(@Destination,@Top[16],Len);
  NItems:=0; NRefs:=0; NExt:=0; NInit:=0; NMulti:=0; NRel:=0; NExtern:=0;
  Pos:=Length(Top); MinStack:=0; MoreStack:=0;
  Root:=tskArgs.WordAt(1);
  CheckIO(Stream(lgCreate,0,PAnsiChar('')),@Destination);
  Visit(Locate(Root),0);
  if tskArgs.HasFlag('-','i') then begin
    Print('initialization oder:'#10);
    for I:=1 to NInit do for J:=0 to NItems-1 do
      if Items[J].Base=Inits[I] then begin Print(@Items[J].Name); Print(#10) end
  end;
  CheckIO(Stream(lgSeek,Pos*4),@Destination);
  Reloc[0]:=NRel; Extern[0]:=NExtern; Multi[0]:=NMulti; Inits[0]:=NInit;
  Table(20,@Reloc,NRel+1); Table(21,@Extern,NExtern+1);
  Table(22,@Multi,NMulti*2+1); Table(23,@Inits,NInit+1);
  Top[0]:=$102; Top[1]:=osKernel.ClockOp(clkTime,0,nil); Top[2]:=Top[1];
  Top[3]:=Pos-16; Top[4]:=Length(Bootstrap);
  Top[5]:=MinStack; Top[6]:=MoreStack; Top[7]:=NExt+3;
  Top[8]:=NExt+1; Top[9]:=2; Top[12]:=$786D;
  Put(@Bootstrap,SizeOf(Bootstrap));
  for I:=NExt downto 1 do for J:=0 to NItems-1 do if Items[J].Base=-I then begin
    Put(@Items[J].Time,4); Put(@Items[J].Name,(Span(@Items[J].Name) div 4+1)*4)
  end;
  OutputBytes:=Stream(lgSize);
  CheckIO(Stream(lgSeek,0),@Destination);
  Put(@Top,SizeOf(Top));
  CheckIO(Stream(lgPublish,0,@Destination),@Destination);
  Print('"'); Print(@Top[16]); Print('" '); Number(OutputBytes div 1000);
  Print('K,'); Number(OutputBytes-(OutputBytes div 1000)*1000,3); Print(' bytes'#10)
end;

begin
  Run
end.

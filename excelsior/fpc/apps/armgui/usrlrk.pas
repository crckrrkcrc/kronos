unit UsrLRK;
{$mode objfpc}{$H+}{$B-}{$J-}
interface
implementation
uses ExArmApi, ExArmFile, ExArmGrammar;

{ src/users/eugene/ada/lrk.m, algorithm 5.8. Symbol 0 is char_null,
  which terminates each production and denotes end of input. }
const
  SymbolLimit=320;
  RuleLimit=500;
  ItemLimit=600;
  StateLimit=65536;
  MaxSavedItems=2097152;
  BucketCount=16384;
  ChainLimit=12;

type
  TSymbols = array[0..SymbolLimit div 32-1] of Cardinal;
  TRule = record
    Left,Previous: LongInt;
    Right: array[0..ChainLimit] of LongInt;
  end;
  TItem = record
    Rule,Dot: LongInt;
    Ahead: TSymbols;
  end;
  TState = record
    Link,Count: LongInt;
    Items: array[0..ItemLimit-1] of TItem;
  end;
  TName = array[0..63] of AnsiChar;

procedure IncludeSymbol(var Members: TSymbols; Id: Integer);
begin
  Members[Id shr 5]:=Members[Id shr 5] or (Cardinal(1) shl (Id and 31))
end;

function Merge(var Dest: TSymbols; const Source: TSymbols): Boolean;
var I: Integer;
begin
  Result:=False;
  for I:=0 to High(Dest) do
    if Source[I] and not Dest[I]<>0 then begin
      Dest[I]:=Dest[I] or Source[I];
      Result:=True
    end
end;

function Same(A,B: PAnsiChar): Boolean;
begin
  while (A^<>#0) and (A^=B^) do begin Inc(A); Inc(B) end;
  Result:=A^=B^
end;

procedure ArmMain(const Api: TArmApi); cdecl; public name 'ArmMain';
var Names: array[0..SymbolLimit-1] of TName;
    Heads: array[0..SymbolLimit-1] of Integer;
    First: array[0..SymbolLimit-1] of TSymbols;
    Rules: array[0..RuleLimit-1] of TRule;
    Buckets: array[0..BucketCount-1] of Integer;
    Current,Source,Candidate: TState;
    Symbols,Terminals,RuleCount,Axiom,StateCount,SavedItems: Integer;
    Input: array[0..4095] of Byte;
    NextByte,Available,Chunk: Integer;
    Line: array[0..255] of AnsiChar;
  {$I usrgrammaroutput.inc}

  procedure Require(Valid: Boolean; Reason: PAnsiChar; Detail: PAnsiChar=nil);
  begin
    if not Valid then Api.Fail(Api.Context,Reason,Detail)
  end;

  function ReadLine: PAnsiChar;
  var N,C: Integer;
  begin
    N:=0;
    repeat
      if NextByte=Available then begin
        Available:=Api.ReadInput(Api.Context,@Input,Chunk);
        NextByte:=0
      end;
      if Available=0 then C:=-1 else begin
        C:=Input[NextByte];
        Inc(NextByte)
      end;
      case C of
        -1,10,13,30: begin
          while (N>0) and (Line[N-1]<=' ') do Dec(N);
          if N<>0 then Break;
          Require(C>=0,'unexpected end of grammar')
        end;
        8,127: if N>0 then Dec(N);
      else
        Require(N<High(Line),'grammar line too long');
        Line[N]:=Chr(C);
        Inc(N)
      end
    until False;
    Line[N]:=#0;
    Result:=@Line[0];
    while Result^<=' ' do Inc(Result)
  end;

  function NextWord(var Cursor: PAnsiChar): PAnsiChar;
  begin
    while Cursor^ in [' ',#9] do Inc(Cursor);
    Result:=Cursor;
    while not (Cursor^ in [#0,' ',#9]) do Inc(Cursor);
    if Cursor^<>#0 then begin Cursor^:=#0; Inc(Cursor) end
  end;

  function Lookup(Name: PAnsiChar): Integer;
  var I: Integer;
  begin
    for I:=1 to Symbols-1 do if Same(Names[I],Name) then Exit(I);
    Result:=0
  end;

  function Symbol(Name: PAnsiChar): Integer;
  var N: Integer;
  begin
    Result:=Lookup(Name);
    if Result<>0 then Exit;
    N:=0;
    while Name[N]<>#0 do Inc(N);
    Require((N<=High(TName)) and not Same(Name,'char_null'),'invalid symbol ',Name);
    Require(Symbols<SymbolLimit,'too many symbols');
    repeat Names[Symbols][N]:=Name[N]; Dec(N) until N<0;
    Result:=Symbols;
    Inc(Symbols)
  end;

  procedure ReadGrammar;
  var Cursor,Token: PAnsiChar;
      Words: array[0..ChainLimit] of PAnsiChar;
      I,Id,N: Integer;
  begin
    Chunk:=SizeOf(Input);
    if Api.OpenInput(Api.Context,nil)>0 then Chunk:=1;
    NextByte:=0; Available:=0;
    Symbols:=1;
    Terminals:=0;
    Token:='char_null';
    for I:=0 to 9 do Names[0][I]:=Token[I];
    repeat
      Cursor:=ReadLine;
      Token:=NextWord(Cursor);
      if Same(Token,'$') then Break;
      if Same(Token,'*') then begin
        Require(Terminals=0,'duplicate terminal separator');
        Terminals:=Symbols
      end else while Token^<>#0 do begin
        if Lookup(Token)<>0 then begin Text('double def '); Text(Token); EndLine end
        else Symbol(Token);
        Token:=NextWord(Cursor)
      end
    until False;
    if Terminals=0 then Terminals:=1;
    RuleCount:=1;
    repeat
      Cursor:=ReadLine;
      Words[0]:=NextWord(Cursor);
      if Same(Words[0],'$') then Break;
      Require(RuleCount<RuleLimit,'too many rules');
      N:=1;
      repeat
        Token:=NextWord(Cursor);
        if Token^=#0 then Break;
        Require(N<=ChainLimit,'invalid rule length');
        Words[N]:=Token;
        Inc(N)
      until False;
      Require(N>=2,'invalid rule length');
      Id:=Symbol(Words[0]);
      Require(Id>=Terminals,'rule for terminal char ',Words[0]);
      Rules[RuleCount].Left:=Id;
      Rules[RuleCount].Previous:=Heads[Id];
      Heads[Id]:=RuleCount;
      for I:=1 to N-1 do begin
        if Same(Words[I],'char_null') then begin
          Require(I=N-1,'char_null must end a production');
          Break
        end;
        Rules[RuleCount].Right[I-1]:=Symbol(Words[I])
      end;
      Inc(RuleCount)
    until False;
    if Api.WordCount=1 then Token:=Api.Words[0] else Token:=ReadLine;
    Api.CloseInput(Api.Context);
    Axiom:=Lookup(Token);
    Require(Axiom>=Terminals,'unknown start symbol ',Token);
    for I:=Terminals to Symbols-1 do
      Require(Heads[I]<>0,Names[I],' no rule for this char');
    Text('read: rules '); Decimal(RuleCount); Text(', chars '); Decimal(Symbols); EndLine
  end;

  procedure ComputeFirst;
  var I: Integer;
      Changed: Boolean;
  begin
    for I:=0 to Terminals-1 do IncludeSymbol(First[I],I);
    repeat
      Changed:=False;
      for I:=1 to RuleCount-1 do
        if Merge(First[Rules[I].Left],First[Rules[I].Right[0]]) then Changed:=True
    until not Changed
  end;

  procedure CloseItems;
  var Index: array[0..RuleLimit-1] of Integer;
      I,Next,Follow,R: Integer;
      Changed: Boolean;
      Ahead: TSymbols;
  begin
    for I:=0 to RuleCount-1 do Index[I]:=0;
    with Current do begin
      for I:=0 to Count-1 do if Items[I].Dot=0 then Index[Items[I].Rule]:=I+1;
      { Propagate new lookaheads even if their item was already visited. }
      repeat
        Changed:=False;
        I:=0;
        while I<Count do begin
          Next:=Rules[Items[I].Rule].Right[Items[I].Dot];
          if Next>=Terminals then begin
            Follow:=Rules[Items[I].Rule].Right[Items[I].Dot+1];
            if Follow=0 then Ahead:=Items[I].Ahead else Ahead:=First[Follow];
            R:=Heads[Next];
            while R<>0 do begin
              if Index[R]=0 then begin
                Require(Count<ItemLimit,'too many situations');
                Items[Count].Rule:=R; Items[Count].Dot:=0; Items[Count].Ahead:=Ahead;
                Inc(Count); Index[R]:=Count
              end else if Merge(Items[Index[R]-1].Ahead,Ahead) then Changed:=True;
              R:=Rules[R].Previous
            end
          end;
          Inc(I)
        end
      until not Changed
    end
  end;

  procedure Show(const Item: TItem);
  var I: Integer;
  begin
    Text('[ '); Text(Names[Rules[Item.Rule].Left]); Text(' ::=');
    I:=0;
    while Rules[Item.Rule].Right[I]<>0 do begin
      if I=Item.Dot then Text(' .');
      Put(' '); Text(Names[Rules[Item.Rule].Right[I]]);
      Inc(I)
    end;
    if I=Item.Dot then Text(' .');
    Put(';');
    for I:=0 to Symbols-1 do
      if Item.Ahead[I shr 5] and (Cardinal(1) shl (I and 31))<>0 then begin
        Put(' '); Text(Names[I])
      end;
    Text(' ]'); EndLine
  end;

  procedure CheckConflicts;
  var I,J,K,Left,Right: Integer;
      Look: TSymbols;
  begin
    with Current do for I:=0 to Count-1 do for J:=I+1 to Count-1 do begin
      Left:=I; Right:=J;
      if Rules[Items[Left].Rule].Right[Items[Left].Dot]<>0 then begin
        Left:=J; Right:=I
      end;
      if Rules[Items[Left].Rule].Right[Items[Left].Dot]<>0 then Continue;
      K:=Rules[Items[Right].Rule].Right[Items[Right].Dot];
      if K=0 then Look:=Items[Right].Ahead else Look:=First[K];
      for K:=0 to High(Look) do if Look[K] and Items[Left].Ahead[K]<>0 then begin
        Text('----- NOT LR(1) -----'); EndLine;
        Show(Items[Left]);
        Show(Items[Right]);
        Exit
      end
    end
  end;

  function SizeOfState(Count: Integer): Integer;
  begin
    Result:=2*SizeOf(LongInt)+Count*SizeOf(TItem)
  end;

  procedure Fetch(Id: Integer; var State: TState);
  var R: TArmFileRequest;
      N: Integer;
  begin
    R.Path:=nil; R.Buffer:=@State; R.Count:=SizeOf(State);
    N:=Api.FileOp(Api.Context,agFetch,Id,@R);
    Require((State.Count>0) and (State.Count<=ItemLimit) and
      (N=SizeOfState(State.Count)),'invalid situation set')
  end;

  function SameState: Boolean;
  var I,J,K: Integer;
  begin
    if Candidate.Count<>Current.Count then Exit(False);
    for I:=0 to Candidate.Count-1 do begin
      J:=0;
      while (J<Current.Count) and ((Current.Items[J].Rule<>Candidate.Items[I].Rule) or
            (Current.Items[J].Dot<>Candidate.Items[I].Dot)) do Inc(J);
      if J=Current.Count then Exit(False);
      for K:=0 to High(TSymbols) do
        if Current.Items[J].Ahead[K]<>Candidate.Items[I].Ahead[K] then Exit(False)
    end;
    Result:=True
  end;

  procedure Save(Parent: Integer);
  var I,J,Slot: Integer;
      Hash,Part,Bits: Cardinal;
      R: TArmFileRequest;
  begin
    if Current.Count=0 then Exit;
    CloseItems;
    { Hashes ignore item order. Resolve collisions against private snapshots. }
    Hash:=0;
    for J:=0 to Current.Count-1 do begin
      Part:=Current.Items[J].Rule*13+Current.Items[J].Dot;
      for Bits in Current.Items[J].Ahead do Part:=((Part shl 5) or (Part shr 27)) xor Bits;
      Hash:=Hash xor Part
    end;
    Slot:=(Hash xor (Hash shr 14)) and (BucketCount-1);
    I:=Buckets[Slot];
    while I<>0 do begin
      Fetch(I-1,Candidate);
      if SameState then Exit;
      I:=Candidate.Link
    end;
    Require(StateCount<StateLimit,'too many situation sets');
    Require(SavedItems<=MaxSavedItems-Current.Count,'too many saved situations');
    Inc(SavedItems,Current.Count);
    CheckConflicts;
    Current.Link:=Buckets[Slot];
    R.Path:=nil; R.Buffer:=@Current; R.Count:=SizeOfState(Current.Count);
    Require(Api.FileOp(Api.Context,agSave,0,@R)=StateCount,'invalid situation set');
    Buckets[Slot]:=StateCount+1;
    Text('situation set '); Decimal(StateCount,4); Text(' ('); Decimal(Current.Count,4); Put(')');
    if Parent>=0 then begin Text(', mark '); Decimal(Parent) end;
    EndLine;
    Inc(StateCount)
  end;

  procedure Build;
  var I,J,R,X: Integer;
  begin
    ComputeFirst;
    R:=Heads[Axiom];
    while R<>0 do begin
      Current.Items[Current.Count].Rule:=R;
      IncludeSymbol(Current.Items[Current.Count].Ahead,0);
      Inc(Current.Count); R:=Rules[R].Previous
    end;
    Save(-1);
    I:=0;
    while I<StateCount do begin
      Api.Yield(Api.Context);
      Fetch(I,Source);
      for X:=1 to Symbols-1 do begin
        Current.Count:=0;
        for J:=0 to Source.Count-1 do
          if Rules[Source.Items[J].Rule].Right[Source.Items[J].Dot]=X then begin
            Current.Items[Current.Count]:=Source.Items[J];
            Inc(Current.Items[Current.Count].Dot);
            Inc(Current.Count)
          end;
        Save(I)
      end;
      Inc(I)
    end;
    for I:=0 to StateCount-1 do begin
      Fetch(I,Source);
      Text('----- '); Decimal(I,5); Text(' ------'); EndLine;
      for J:=0 to Source.Count-1 do Show(Source.Items[J])
    end
  end;

begin
  if Api.HasFlag(Api.Context,'-','h') or (Api.WordCount>1) then begin
    Api.Write(Api.Context,'usage: lrk.pas [START] < GRAMMAR'#10+
      'terminals, *, nonterminals, $, rules (LEFT RIGHT ...), $, START'#10,-1);
    Exit
  end;
  { The new user section is zeroed before entry. }
  Used:=0;
  StateCount:=0;
  SavedItems:=0;
  Current.Count:=0;
  ReadGrammar;
  Build
end;
end.

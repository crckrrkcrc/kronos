unit ExRpiLRK;
{$mode objfpc}{$H+}{$B-}
interface
uses ExLoader;

procedure Run(T: TExTask);

{$ifdef EX_RPI_TEST_CONTEXT}
procedure CheckLRKFirst;
{$endif}
implementation
uses SysUtils, ExStdIO, ExKronos;

{ src/users/eugene/ada/lrk.m, algorithm 5.8. Symbol 0 is char_null,
  which also terminates each production and denotes end of input. }
const
  SymbolLimit=320;
  RuleLimit=500;
  ItemLimit=600;
  StateLimit=65536;
  MaxSavedItems=2097152; { 96 MiB on the ARM, including lookaheads }
  BucketCount=16384;
  ChainLimit=12;

type
  TSymbols = array[0..SymbolLimit div 32-1] of Cardinal;
  TRule = record
    Left,Previous: Integer;
    Right: array[0..ChainLimit] of Integer;
  end;
  TItem = record
    Rule,Dot: Integer;
    Ahead: TSymbols;
  end;
  TState = array of TItem;
  TGrammar = class
    Task: TExTask;
    Names: array[0..SymbolLimit-1] of string;
    Heads: array[0..SymbolLimit-1] of Integer;
    First: array[0..SymbolLimit-1] of TSymbols;
    Rules: array[0..RuleLimit-1] of TRule;
    States: array[0..StateLimit-1] of TState;
    Buckets: array[0..BucketCount-1] of Integer;
    Links: array[0..StateLimit-1] of Integer;
    Items: array[0..ItemLimit-1] of TItem;
    Symbols,Terminals,RuleCount,Axiom,Count,StateCount,SavedItems: Integer;
    function Line: string;
    function Lookup(const Name: string): Integer;
    procedure ReadGrammar;
    procedure ComputeFirst;
    procedure CloseItems;
    function Show(const Item: TItem): string;
    procedure CheckConflicts;
    procedure Save(Parent: Integer);
    procedure Build;
  end;

procedure Require(OK: Boolean; const Detail: string);
begin
  if not OK then raise ECommandError.Create(Detail)
end;

function TGrammar.Line: string;
var B: array[0..0] of Byte;
begin
  Result:='';
  repeat
    if Task.IO.Read(B)=0 then begin
      Require(Trim(Result)<>'','unexpected end of grammar');
      Exit
    end;
    case B[0] of
      10,13,30: if Trim(Result)<>'' then Exit else Result:='';
      8,127: if Result<>'' then SetLength(Result,Length(Result)-1);
      else begin
        Require(Length(Result)<255,'grammar line too long');
        Result:=Result+AnsiChar(B[0])
      end
    end
  until False
end;

function TGrammar.Lookup(const Name: string): Integer;
var I: Integer;
begin
  for I:=1 to Symbols-1 do if Names[I]=Name then Exit(I);
  Result:=0
end;

procedure TGrammar.ReadGrammar;
var Words: TStringArray;
    S,Start: string;
    I,Id: Integer;

  function Symbol(const Name: string): Integer;
  begin
    Result:=Lookup(Name);
    if Result<>0 then Exit;
    Require((Length(Name)<=63) and (Name<>'char_null'),'invalid symbol '+Name);
    Require(Symbols<SymbolLimit,'too many symbols');
    Names[Symbols]:=Name;
    Result:=Symbols;
    Inc(Symbols)
  end;

begin
  Symbols:=1;
  Names[0]:='char_null';
  repeat
    Words:=Line.Split([' ',#9],TStringSplitOptions.ExcludeEmpty);
    if Words[0]='$' then Break;
    if Words[0]='*' then begin
      Require(Terminals=0,'duplicate terminal separator');
      Terminals:=Symbols
    end else for S in Words do begin
      if Lookup(S)<>0 then Task.IO.WriteLn('double def '+S)
      else Symbol(S)
    end
  until False;
  if Terminals=0 then Terminals:=1;
  RuleCount:=1;
  repeat
    Words:=Line.Split([' ',#9],TStringSplitOptions.ExcludeEmpty);
    if Words[0]='$' then Break;
    Require(RuleCount<RuleLimit,'too many rules');
    Require((Length(Words)>=2) and (Length(Words)<=ChainLimit+1),'invalid rule length');
    Id:=Symbol(Words[0]);
    Require(Id>=Terminals,'rule for terminal char '+Words[0]);
    Rules[RuleCount].Left:=Id;
    Rules[RuleCount].Previous:=Heads[Id];
    Heads[Id]:=RuleCount;
    for I:=1 to High(Words) do begin
      if Words[I]='char_null' then begin
        Require(I=High(Words),'char_null must end a production');
        Break
      end;
      Rules[RuleCount].Right[I-1]:=Symbol(Words[I])
    end;
    Inc(RuleCount)
  until False;
  { ada.bnf ends at the second $. An explicit parameter supplies its axiom. }
  if Length(Task.Args.Words)=1 then Start:=Task.Args.Words[0] else Start:=Trim(Line);
  Axiom:=Lookup(Start);
  Require(Axiom>=Terminals,'unknown start symbol '+Start);
  for I:=Terminals to Symbols-1 do Require(Heads[I]<>0,Names[I]+' no rule for this char');
  Task.IO.WriteLn(Format('read: rules %d, chars %d',[RuleCount,Symbols]))
end;

procedure IncludeSymbol(var Members: TSymbols; Id: Integer);
begin
  Members[Id div 32]:=Members[Id div 32] or (Cardinal(1) shl (Id mod 32))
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

procedure TGrammar.ComputeFirst;
var I: Integer; Changed: Boolean;
begin
  for I:=0 to Terminals-1 do IncludeSymbol(First[I],I);
  repeat
    Changed:=False;
    for I:=1 to RuleCount-1 do
      if Merge(First[Rules[I].Left],First[Rules[I].Right[0]]) then Changed:=True
  until not Changed
end;

{$ifdef EX_RPI_TEST_CONTEXT}
procedure CheckLRKFirst;
var
  G: TGrammar;
  I,Pass: Integer;
  Expected: TSymbols;
begin
  G:=TGrammar.Create;
  try
    G.Symbols:=SymbolLimit;
    G.Terminals:=2;
    G.RuleCount:=G.Symbols-G.Terminals+1;
    Require(G.RuleCount<=RuleLimit,'LRK test rule limit');
    for I:=1 to G.RuleCount-1 do begin
      G.Rules[I].Left:=I+1;
      G.Rules[I].Right[0]:=I+2
    end;
    G.Rules[G.RuleCount-1].Right[0]:=1;
    for Pass:=1 to 2 do begin
      for I:=0 to G.Symbols-1 do G.First[I]:=Default(TSymbols);
      G.ComputeFirst;
      for I:=0 to G.Symbols-1 do begin
        Expected:=Default(TSymbols);
        Expected[0]:=1 shl Ord(I<>0);
        Require(CompareMem(@Expected,@G.First[I],SizeOf(Expected)),'LRK FIRST')
      end
    end
  finally
    G.Free
  end
end;
{$endif}
procedure TGrammar.CloseItems;
var Index: array[0..RuleLimit-1] of Integer;
    I,Next,Follow,R: Integer;
    Changed: Boolean;
    Ahead: TSymbols;
begin
  FillChar(Index,SizeOf(Index),0);
  for I:=0 to Count-1 do if Items[I].Dot=0 then Index[Items[I].Rule]:=I+1;
  { A new lookahead for an existing item must reach its descendants too. }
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
end;

function TGrammar.Show(const Item: TItem): string;
var I: Integer;
begin
  Result:='[ '+Names[Rules[Item.Rule].Left]+' ::=';
  I:=0;
  while Rules[Item.Rule].Right[I]<>0 do begin
    if I=Item.Dot then Result:=Result+' .';
    Result:=Result+' '+Names[Rules[Item.Rule].Right[I]];
    Inc(I)
  end;
  if I=Item.Dot then Result:=Result+' .';
  Result:=Result+';';
  for I:=0 to Symbols-1 do
    if Item.Ahead[I div 32] and (Cardinal(1) shl (I mod 32))<>0 then Result:=Result+' '+Names[I];
  Result:=Result+' ]'
end;

procedure TGrammar.CheckConflicts;
var I,J,K,Left,Right: Integer;
    Look: TSymbols;
begin
  for I:=0 to Count-1 do for J:=I+1 to Count-1 do begin
    Left:=I; Right:=J;
    if Rules[Items[Left].Rule].Right[Items[Left].Dot]<>0 then begin
      Left:=J; Right:=I
    end;
    if Rules[Items[Left].Rule].Right[Items[Left].Dot]<>0 then Continue;
    K:=Rules[Items[Right].Rule].Right[Items[Right].Dot];
    if K=0 then Look:=Items[Right].Ahead else Look:=First[K];
    for K:=0 to High(Look) do if Look[K] and Items[Left].Ahead[K]<>0 then begin
      Task.IO.WriteLn('----- NOT LR(1) -----');
      Task.IO.WriteLn(Show(Items[Left]));
      Task.IO.WriteLn(Show(Items[Right]));
      Exit
    end
  end
end;

procedure TGrammar.Save(Parent: Integer);
var I,J,Slot: Integer;
    Hash,Part,Bits: Cardinal;
    LineText: string;

  function Same(const State: TState): Boolean;
  var Item: TItem; K: Integer;
  begin
    if Length(State)<>Count then Exit(False);
    for Item in State do begin
      K:=0;
      while (K<Count) and ((Items[K].Rule<>Item.Rule) or (Items[K].Dot<>Item.Dot)) do Inc(K);
      if (K=Count) or not CompareMem(@Items[K].Ahead,@Item.Ahead,SizeOf(TSymbols)) then Exit(False)
    end;
    Result:=True
  end;

begin
  if Count=0 then Exit;
  CloseItems;
  { Closure order can differ between two paths to the same set. Combine
    hashes commutatively and always check exact equality in the bucket. }
  Hash:=0;
  for J:=0 to Count-1 do begin
    Part:=Items[J].Rule*13+Items[J].Dot;
    for Bits in Items[J].Ahead do Part:=((Part shl 5) or (Part shr 27)) xor Bits;
    Hash:=Hash xor Part
  end;
  Slot:=(Hash xor (Hash shr 14)) and (BucketCount-1);
  I:=Buckets[Slot];
  while I<>0 do begin
    if Same(States[I-1]) then Exit;
    I:=Links[I-1]
  end;
  Require(StateCount<StateLimit,'too many situation sets');
  Require(SavedItems<=MaxSavedItems-Count,'too many saved situations');
  Inc(SavedItems,Count);
  CheckConflicts;
  SetLength(States[StateCount],Count);
  for J:=0 to Count-1 do States[StateCount][J]:=Items[J];
  Links[StateCount]:=Buckets[Slot];
  Buckets[Slot]:=StateCount+1;
  LineText:=Format('situation set %4d (%4d)',[StateCount,Count]);
  if Parent>=0 then LineText:=LineText+', mark '+IntToStr(Parent);
  Task.IO.WriteLn(LineText);
  Inc(StateCount)
end;

procedure TGrammar.Build;
var I,J,R,X: Integer;
    Item: TItem;
begin
  ComputeFirst;
  R:=Heads[Axiom];
  while R<>0 do begin
    Items[Count].Rule:=R;
    IncludeSymbol(Items[Count].Ahead,0);
    Inc(Count); R:=Rules[R].Previous
  end;
  Save(-1);
  I:=0;
  while I<StateCount do begin
    ExCheckpoint;
    for X:=1 to Symbols-1 do begin
      Count:=0;
      for Item in States[I] do if Rules[Item.Rule].Right[Item.Dot]=X then begin
        Items[Count]:=Item;
        Inc(Items[Count].Dot);
        Inc(Count)
      end;
      Save(I)
    end;
    Inc(I)
  end;
  for J:=0 to StateCount-1 do begin
    ExCheckpoint;
    Task.IO.WriteLn(Format('----- %5d ------',[J]));
    for Item in States[J] do Task.IO.WriteLn(Show(Item))
  end
end;

procedure Run(T: TExTask);
var Grammar: TGrammar;
begin
  if T.Args.Flag('-','h') or (Length(T.Args.Words)>1) then begin
    T.IO.WriteLn('usage: lrk.pas [START] < GRAMMAR');
    T.IO.WriteLn('terminals, *, nonterminals, $, rules (LEFT RIGHT ...), $, START');
    Exit
  end;
  Grammar:=TGrammar.Create;
  try
    Grammar.Task:=T;
    Grammar.ReadGrammar;
    Grammar.Build
  finally Grammar.Free end
end;

end.

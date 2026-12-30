program TestUserEditor;
{$mode objfpc}{$H+}{$C+}{$B-}
uses SysUtils, ExCodeTypes, ExLibInit, ExUserDirect, ExAot62_exMem, ExAot63_exTex,
     ExExMem, ExExTex;
const
  GuestNil = $7FFFFF80;
  Source = 410;
  Dest = 500;
  SizeAt = 600;
  EndLine = 601;
  EndCol = 602;
  HeapBase = 16000;
type
  EGuestTrap = class(Exception);
var
  Image,TextImage: TCodeModule;
  D: TDirectContext;
  Mem: array[0..262143] of LongInt;
  Blocks: array[HeapBase..High(Mem)] of Integer;
  Stack: array[0..15] of Integer;
  Top,SP,Heap,Pending,Calls,Allocations,Replacement: Integer;
  Returned: Boolean;
  Editor: TEditorMemory;

procedure Trap(Code: Integer); cdecl;
begin raise EGuestTrap.CreateFmt('editor trap %d',[Code]) end;

procedure TrapValue(Kind,Value: Integer); cdecl;
begin Assert(Kind=0); Trap(Value) end;

function Check(A: Int64): Integer; cdecl;
begin
  if (A<=0) or (A>=D.Limit) then Trap(2);
  Result := A;
end;

function Reserve(Words: Integer): Integer; cdecl;
begin
  if (Words<0) or (Words>HeapBase-Top) then Trap(2);
  Result := Top;
  Inc(Top,Words);
end;

procedure ReserveToken(Value: Integer); cdecl;
begin Mem[Reserve(1)] := Value end;

function ExternalWord(Ordinal,Offset: Integer): Integer; cdecl;
begin
  Assert(Ordinal=1);
  Result := Mem[D.Global(Offset)];
end;

procedure Push(V: Integer); cdecl;
begin Stack[SP] := V; Inc(SP) end;

function Pop: Integer; cdecl;
begin Dec(SP); Result := Stack[SP] end;

procedure ReturnFrame; cdecl;
begin Returned := True end;

procedure Invoke(Ordinal,Entry: Integer); cdecl;
begin
  Assert(Pending=0);
  Assert(((Ordinal=4) and (Entry in [2,4])) or (Ordinal=1));
  Pending := Ordinal*100+Entry;
end;

procedure IndirectCall; cdecl;
begin
  Assert((Pending=0) and (Mem[Top-1]=2468));
  Dec(Top);
  Pending := 1;
end;

procedure Call(Slot,N: Integer; const Args: array of Integer);
var PC,I,SaveTop,SaveFrame,P,Words,Address,Entry: Integer;
begin
  SaveFrame := D.Frame;
  SaveTop := Top;
  D.Frame := Top;
  Inc(Top,4);
  if Slot=62 then PC := PLongInt(@Image.Data[64+4*Image.Pool])[N]
  else PC := PLongInt(@TextImage.Data[64+4*TextImage.Pool])[N];
  Assert(SP=0);
  for I := 0 to High(Args) do Push(Args[I]);
  repeat
    Returned := False;
    Pending := 0;
    if Slot=62 then Run62(PC,D) else Run63(PC,D);
    Assert(Returned xor (Pending<>0));
    if Returned then Break;
    Entry := Pending;
    case Entry of
      402,404: begin
        Words := Pop;
        Address := Pop;
        Assert((SP=0) and (Words>0) and (Address=D.Frame+4));
        if Entry=404 then begin
          Inc(Allocations);
          Assert(Mem[Address]=GuestNil);
          Assert(Words<=Length(Mem)-Heap);
          Blocks[Heap] := Words;
          Mem[Address] := Heap;
          FillDWord(Mem[Heap],Words,$A5A5A5A5);
          Inc(Heap,Words);
        end else begin
          P := Mem[Address];
          Assert(Blocks[P]=Words);
          Blocks[P] := 0;
          Mem[Address] := GuestNil;
        end;
      end;
      1: begin
        Inc(Calls);
        if Replacement<>0 then begin
          Assert(Mem[D.Global(3)]=3);
          Call(62,4,[1]);
          Call(62,8,[Dest,255,SizeAt]);
          Assert((Mem[SizeAt]=1) and (D.ReadByte(Dest,0)=Ord('b')));
          Call(62,4,[2]);
          Call(62,6,[Source,Replacement-1,Replacement]);
        end else begin
          Assert((Mem[D.Global(3)]=2) and (SP=0));
          Call(62,5,[]);
          Assert(Pop=4);
        end;
      end;
      104,111: begin I := Pop; Call(62,Entry-100,[I]) end;
      105: Call(62,5,[]);
      106,110: begin
        P := Pop;
        Words := Pop;
        Address := Pop;
        Call(62,Entry-100,[Address,Words,P]);
      end;
    else Assert(False) end;
  until False;
  D.Frame := SaveFrame;
  Top := SaveTop;
end;

procedure SetSource(const S: RawByteString);
begin
  if S<>'' then Move(S[1],Mem[Source],Length(S));
  PByte(@Mem[Source])[Length(S)] := 0;
end;

procedure Add(const S: RawByteString);
begin
  SetSource(S);
  Call(62,7,[Source,Length(S)-1,Length(S)]);
  Assert(Pop=Ord(Editor.App(S)));
end;

procedure Jump(N: Integer);
begin
  Call(62,4,[N]);
  Editor.Jump(N);
  Assert((Mem[D.Global(2)]=Editor.Cur) and (Mem[D.Global(3)]=Editor.Last));
end;

procedure Compare;
var I,Saved: Integer;
    Text: RawByteString;
begin
  Saved := Editor.Cur;
  Assert((Mem[D.Global(2)]=Saved) and (Mem[D.Global(3)]=Editor.Last));
  for I := 0 to Editor.Last do begin
    Jump(I);
    Call(62,8,[Dest,255,SizeAt]);
    Assert(Mem[SizeAt]=Editor.Size);
    SetString(Text,PAnsiChar(@Mem[Dest]),Mem[SizeAt]);
    Assert((Text=Editor.Get) and (PByte(@Mem[Dest])[Editor.Size]=0));
    Call(62,2,[]);
    Assert(Pop=Editor.Gat);
  end;
  Jump(Saved);
end;

procedure ResetEditor;
begin
  Editor.Free;
  Editor := TEditorMemory.Create;
  Heap := HeapBase;
  Allocations := 0;
  Call(62,0,[]);
  Assert(Pop=0);
end;

procedure CheckDeleteHook;
var N: Integer;
begin
  for N in [1,4] do begin
    ResetEditor;
    Add('a');
    Add('b');
    Add('cccc');
    Add('d');
    Jump(0);
    SetSource('xxxx');
    Replacement := N;
    Call(62,10,[2,0,2468]);
    Replacement := 0;
    Editor.Delete(2,0,nil);
    Editor.Jump(2);
    Compare;
  end;
end;

procedure CheckEmptyTail;
begin
  ResetEditor;
  Add('');
  Call(62,9,[]);
  Assert(Pop>0);
  Call(62,5,[]);
  Assert(Pop=0);
  Editor.Put('');
  Compare;
end;

procedure CheckPool;
var I,Before: Integer;
begin
  ResetEditor;
  for I := 1 to 1000 do Add('x');
  Assert(Allocations<32);
  Before := Allocations;
  Jump(0);
  Call(62,10,[1000,0,GuestNil]);
  Editor.Delete(1000,0,nil);
  for I := 1 to 1000 do Add('y');
  Assert(Allocations=Before);
  Compare;
end;

procedure CheckPoolReset(Width: Integer);
var I,Pass,Before: Integer;
    S: RawByteString;
begin
  ResetEditor;
  for Pass := 1 to 4 do begin
    S := StringOfChar('z',Width);
    for I := 1 to 3000 do Add(S);
    if Pass=1 then Before := Allocations else Assert(Allocations=Before);
    Compare;
    Jump(0);
    Call(62,10,[3000,0,GuestNil]);
    Editor.Delete(3000,0,nil);
    Width := 506-Width;
  end;
end;

procedure CheckMemory;
var A: Integer;
begin
  Call(62,3,[]);
  Assert(Pop=TEditorMemory.MaxLine);
  Jump(-5);
  Add('one');
  Call(62,1,[$FEDCBA]);
  Editor.Sat($FEDCBA);
  Add('four');
  Add('five');
  Jump(0);
  Call(62,9,[]);
  A := Pop;
  D.WriteByte(A,0,Ord('O'));
  Editor.Put('One');
  Compare;
  Call(62,12,[0,0,2,0]);
  SetSource('ou');
  Mem[EndLine] := 0;
  Mem[EndCol] := 0;
  Call(62,13,[EndLine,EndCol,0,Source,2]);
  Assert((Pop=1) and (Mem[EndLine]=1) and (Mem[EndCol]=1));
  Call(62,10,[1,0,2468]);
  Assert(Calls=1);
  Editor.Delete(1,0,nil);
  Compare;
  Call(62,11,[65]);
  Editor.Insert(65);
  Compare;
  Call(62,10,[65,0,GuestNil]);
  Editor.Delete(65,0,nil);
  Compare;
  Jump(256);
  SetSource(StringOfChar('z',300));
  Call(62,6,[Source,299,300]);
  Editor.Put(StringOfChar('z',300));
  Call(62,5,[]);
  Assert(Pop=255);
  Call(62,6,[GuestNil,-1,0]);
  Editor.Put('');
  Compare;
  Jump(16383);
  SetSource('edge');
  Call(62,6,[Source,3,4]);
  Editor.Put('edge');
  Add('overflow');
  Assert(Mem[D.Global(3)]=Editor.Last);
  Call(62,6,[GuestNil,-1,0]);
  Editor.Put('');
  Jump(0);
  Compare;
  Call(62,14,[Dest,23]);
  A := Mem[Dest];
  try
    Call(62,14,[Dest,-22]);
    Assert(False);
  except
    on E: EGuestTrap do Assert((E.Message='editor trap 72') and (Mem[Dest]=A));
  end;
  Call(62,14,[Dest,-23]);
  Assert(Mem[Dest]=GuestNil);
end;

procedure CheckLargeForm;
const Rows = 7000;
var I,L,C: Integer;
    Text: RawByteString;
begin
  ResetEditor;
  Text := StringOfChar('a',79);
  for I := 1 to Rows do Add(Text);
  L := Rows-1;
  C := 78;
  Mem[EndLine] := L;
  Mem[EndCol] := C;
  Editor.Form(0,0,0,L,C);
  Call(63,1,[0,0,0,EndLine,EndCol]);
  Assert((Mem[EndLine]=L) and (Mem[EndCol]=C));
  Compare;
end;

procedure CheckText;
var Text: RawByteString;
  procedure Wrap(Par,L0,C0,E0,E1: Integer);
  var L,C: Integer;
  begin
    L := E0;
    C := E1;
    Mem[EndLine] := L;
    Mem[EndCol] := C;
    Editor.Form(Par,L0,C0,L,C);
    Call(63,1,[Par,L0,C0,EndLine,EndCol]);
    Assert((Mem[EndLine]=L) and (Mem[EndCol]=C));
    Compare;
  end;
begin
  Jump(0);
  Call(63,2,[2,16]);
  Text := Editor.Get;
  ExExTex.Centre(Text,2,16);
  Editor.Put(Text);
  Compare;
  Add('  some  exam-');
  Add(' ple words and detail');
  Add('final');
  Wrap(2,2,1,3,10);
  Wrap(0,0,0,Editor.Last,100);
  Add('  ');
  Add('kept');
  Wrap(0,Editor.Last-1,0,Editor.Last-1,3);
  Add('abcdefghij');
  Wrap(0,Editor.Last,0,Editor.Last,3);
  Add('  a b c long');
  Add('hy-');
  Add('phen');
  Wrap(1,Editor.Last-2,0,Editor.Last,8);
  { The first long word expands, the short lines contract, then the
    final word expands again. Keep both neighbouring lines intact. }
  ResetEditor;
  Add('before');
  Add('abcdefghijklmnop');
  Add('q');
  Add('r');
  Add('s');
  Add('t');
  Add('u');
  Add('v');
  Add('w');
  Add('x');
  Add('yz0123456789');
  Call(62,1,[31]);
  Editor.Sat(31);
  Add('after');
  Wrap(0,1,0,9,4);
  Wrap(1,1,1,Editor.Last-1,2);
end;

begin
  Init62(Image);
  Init63(TextImage);
  D.MX := @Mem[0];
  D.Limit := Length(Mem);
  D.GlobalBase := 1;
  D.GlobalLimit := Image.Globals-Length(Image.Imports)-1;
  D.Argument := @Pop;
  D.ResultWord := @Push;
  D.ReturnFrame := @ReturnFrame;
  D.SlowCheck := @Check;
  D.Reserve := @Reserve;
  D.Invoke := @Invoke;
  D.ExternalWord := @ExternalWord;
  D.Trap := @Trap;
  D.TrapValue := @TrapValue;
  D.Store := @ReserveToken;
  D.IndirectCall := @IndirectCall;
  Top := 1000;
  Heap := HeapBase;
  Editor := TEditorMemory.Create;
  try
    Call(62,0,[]);
    Assert(Pop=0);
    Call(63,0,[]);
    Assert(Pop=0);
    CheckMemory;
    CheckText;
    CheckDeleteHook;
    CheckEmptyTail;
    CheckPool;
    CheckPoolReset(255);
    CheckPoolReset(251);
    CheckLargeForm;
    SetSource('');
    Call(62,13,[EndLine,EndCol,0,Source,1048576]);
    Assert(Pop=0);
    try
      Call(62,13,[EndLine,EndCol,0,Source,1048577]);
      Assert(False);
    except
      on E: EGuestTrap do begin
        Assert(E.Message='editor trap 2');
        SP := 0;
      end;
    end;
    Assert(SP=0);
  finally
    Editor.Free;
  end;
  WriteLn('exMem and exTex user editor OK');
end.

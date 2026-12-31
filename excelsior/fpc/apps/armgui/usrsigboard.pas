program UsrSigBoard;
{$mode objfpc}{$H+}{$B-}{$J-}{$codepage utf8}
uses ExArmCopy, ExArmModel, StdIO, tskArgs, tskEnv, BIO;

{ The three archived PED editors share the same command table and listing.
  sig.pas has a smaller, different editor. This one selects a block by mask. }
procedure Run;
const
  Commands: array[0..7] of PAnsiChar=('fixed','fantom','power','bye','name','kill','next','list');
  Bar='--------------------------------------------------------'#10;
  FreeName='..free..';
type
  TEntry = record Id: Integer; Name: TModelName end;
var Entries: array[0..4999] of TEntry;
    Order,Work: array[0..4999] of Integer;
    Count,Current,FreeNet,I: Integer;
    Pattern: TModelName;
    Node: TModelNode;
  {$define ModelEditor}
  {$I usrmodel.inc}
  {$I ../../src/sys/api/exmatchbytes.inc}

  function Bytes(const Name: TModelName): Integer;
  begin
    Result:=0;
    while Name[Result]<>#0 do Inc(Result)
  end;

  procedure Signed(Value: Integer);
  begin
    if Value<0 then begin Text('-'); StdIO.WriteNumber(Cardinal(0)-Cardinal(Value)) end
    else StdIO.WriteNumber(Value)
  end;

  procedure Layers(Mask: Cardinal);
  var Bit,First: Integer;
      Comma: Boolean;
  begin
    Text('{');
    Bit:=0; Comma:=False;
    while Bit<8 do begin
      if Mask and (1 shl Bit)=0 then begin Inc(Bit); Continue end;
      First:=Bit;
      repeat Inc(Bit) until (Bit=8) or (Mask and (1 shl Bit)=0);
      if Comma then Text(',');
      Signed(First);
      if Bit>First+1 then begin Text('..'); Signed(Bit-1) end;
      Comma:=True
    end;
    Text('}')
  end;

  procedure Check(const Net: TModelNode);
  var Seg: TModelSegment;
      Slot: TModelSlot;
  begin
    if BIO.FileOp(moStart,Net.Id,@Seg)=0 then Exit;
    repeat
      if Seg.Size=0 then begin
        BIO.FileOp(moInspect,0,@Slot);
        Text('Signal '); PrintName(Net.Name); Text(' cFree='); Signed(Slot.Count);
        Text(' Ident='); Signed(Slot.Index); Text(' x0='); Signed(Seg.X1);
        Text(' y0='); Signed(Seg.Y1); Text(' x1='); Signed(Seg.X2);
        Text(' y1='); Signed(Seg.Y2); Text(' layer='); Layers(Seg.Layer); Text(#10)
      end
    until BIO.FileOp(moAdvance,0,@Seg)=0
  end;

  function Compare(const A,B: TModelName): Integer;
  var K: Integer;
  begin
    K:=0;
    while (A[K]<>#0) and (A[K]=B[K]) do Inc(K);
    Result:=Ord(A[K])-Ord(B[K])
  end;

  { Sort handles, preserving board order among identical names. }
  procedure SortBlock(Lo,Hi: Integer);
  var Mid,L,R,J: Integer;
  begin
    if Hi-Lo<2 then Exit;
    Mid:=(Lo+Hi) shr 1;
    SortBlock(Lo,Mid);
    SortBlock(Mid,Hi);
    L:=Lo; R:=Mid;
    for J:=Lo to Hi-1 do
      if (R=Hi) or ((L<Mid) and (Compare(Entries[Order[L]].Name,Entries[Order[R]].Name)<=0)) then begin
        Work[J]:=Order[L]; Inc(L)
      end else begin
        Work[J]:=Order[R]; Inc(R)
      end;
    for J:=Lo to Hi-1 do Order[J]:=Work[J]
  end;

  procedure SelectBlock;
  var Item: TModelNode;
      Index,Len: Integer;
  begin
    Count:=0; Index:=0; Current:=0;
    Len:=Bytes(Pattern);
    while Next(Board,Index,Item) do
      if (Item.Tag=mtSignal) and MatchBytes(@Pattern,@Item.Name,Len,Bytes(Item.Name)) then begin
        if Count=Length(Entries) then StdIO.Fail('too many matching signals');
        Order[Count]:=Count;
        Entries[Count].Id:=Item.Id; Entries[Count].Name:=Item.Name;
        Inc(Count)
      end;
    SortBlock(0,Count)
  end;

  procedure List;
  var J,Width: Integer;
  begin
    Text(Bar);
    for J:=0 to Count-1 do begin
      PrintName(Entries[Order[J]].Name);
      Width:=15-Bytes(Entries[Order[J]].Name);
      if Width>0 then StdIO.WriteString('               ',Width);
      Text(' ');
      if J and 3=3 then Text(#10)
    end;
    Text(#10); Text(Bar)
  end;

  function Choice: Integer;
  var Line: array[0..79] of AnsiChar;
      J,K: Integer;
  begin
    ReadLine('>',@Line,SizeOf(Line));
    Result:=-1;
    for J:=0 to High(Commands) do begin
      K:=0;
      while (Line[K]<>#0) and (Line[K]=Commands[J][K]) do Inc(K);
      if Line[K]<>#0 then Continue;
      if Result>=0 then Exit(-1);
      Result:=J
    end
  end;

  procedure Kill(const Net: TModelNode);
  var Index,J: Integer;
      Pin: TModelNode;

    procedure Redirect(Owner: Integer);
    begin
      Index:=0;
      while Next(Owner,Index,Pin) do
        if (Pin.Tag=mtPin) and (Pin.Signal=Net.Id) then begin
          if FreeNet=0 then BIO.FileOp(moClearSignal,Pin.Id,nil)
          else begin
            Pin.Signal:=FreeNet;
            BIO.FileOp(moConnect,Pin.Id,@Pin);
            BIO.FileOp(moTie,FreeNet,@Pin)
          end
        end
    end;

  begin
    if Net.Id=FreeNet then begin Text('Can not kill signal "..free.."'#10); Exit end;
    Text('Kill signal '); PrintName(Net.Name); Text('? ');
    if not (Key in ['y','Y']) then begin Text('no'#10); Exit end;
    Text('yes'#10);
    BIO.FileOp(moUnlink,Board,@Net);
    Redirect(Board);
    Redirect(Net.Id);
    { ModelIO numbers objects reachable from the root at save time. }
    Dec(Count);
    for J:=Current to Count-1 do Order[J]:=Order[J+1];
    if Current=Count then Current:=0
  end;

  procedure EditBlock;
  var Net: TModelNode;
      Action: Integer;
  begin
    while Count>0 do begin
      BIO.FileOp(moFetch,Entries[Order[Current]].Id,@Net);
      Text('Сигнал '); PrintName(Net.Name); Text('. Атрибуты :');
      if Net.Bits and 4<>0 then Text(' fixed');
      if Net.Bits and 2<>0 then Text(' fantom');
      if Net.Bits and 1<>0 then Text(' power');
      Text(#10);
      Action:=Choice;
      case Action of
        0..2: begin
          Net.Bits:=Net.Bits xor (4 shr Action);
          BIO.FileOp(moAttributes,Net.Id,@Net)
        end;
        3: Exit;
        4: begin
          ReadLine('New name:',@Net.Name,16);
          BIO.FileOp(moAttributes,Net.Id,@Net);
          Entries[Order[Current]].Name:=Net.Name
        end;
        5: Kill(Net);
        6: begin Inc(Current); if Current>=Count then Current:=0 end;
        7: List;
      else Text('Непонятная команда.'#10) end
    end
  end;

begin
  if tskArgs.WordCount=0 then begin BIO.CopyOp(cmStop,1,nil); Exit end;
  BIO.FileOp(moOpen,1,tskArgs.WordAt(0));
  FreeNet:=0; I:=0;
  while Next(Board,I,Node) do if Node.Tag=mtSignal then begin
    if tskArgs.HasFlag('-','l') then begin Text('Signal : '); PrintName(Node.Name); Text(#10) end
    else if tskArgs.HasFlag('-','b') then Check(Node)
    else if Equal(@Node.Name,FreeName) then FreeNet:=Node.Id
  end;
  if tskArgs.HasFlag('-','l') or tskArgs.HasFlag('-','b') then Exit;
  if FreeNet=0 then Text('Warning: can not find signal "..free.."'#10);
  repeat
    ReadLine('Имя сигнала: ',@Pattern,16);
    if Pattern[0]=#0 then Break;
    SelectBlock;
    if Count>0 then EditBlock
    else begin Text('Нет сигнала '); PrintName(Pattern); Text(#10) end
  until False;
  BIO.FileOp(moSave,Board,nil)
end;

begin
  Run
end.

unit ExBareHeap;
{$mode objfpc}{$H+}
interface

procedure InstallBareHeap(Start,Limit: Pointer);
procedure ExtendBareHeap(Start,Limit: PtrUInt);

implementation

uses ExBareTLS;

type
  PBlock = ^TBlock;
  TBlock = record
    Previous: PBlock;
    Span: PtrUInt;
    { The list links occupy the first two words of the payload while free. }
    PrevFree,NextFree: PBlock;
  end;

const
  AlignMask = PtrUInt(7);
  HeaderSize = SizeOf(TBlock)-2*SizeOf(Pointer);
  MinSpan = SizeOf(TBlock);
  FreeFlag = PtrUInt(1);
  SmallLimit = 256;
  SmallCount = SmallLimit div 8;

var
  HeapEnd,UpperEnd: PtrUInt;
  Bins: array[0..SmallCount+31-8] of PBlock;
  SmallMap: DWord;
  Status: TFPCHeapStatus;

function RequiredSpan(Size: PtrUInt): PtrUInt;
begin
  if Size>High(PtrUInt)-HeaderSize-AlignMask then Exit(0);
  Result := (Size+HeaderSize+AlignMask) and not AlignMask;
  if Result<MinSpan then Result := MinSpan;
end;

function Following(Block: PBlock): PBlock; inline;
var Address: PtrUInt;
begin
  Address := PtrUInt(Block)+(Block^.Span and not FreeFlag);
  { The stacks, translation table and optional RAM disk separate the two
    regions. No boundary tag may be read or written across that gap. }
  if (Address=HeapEnd) or (Address=UpperEnd) then Exit(nil);
  Result := PBlock(Address);
end;

{ Exact 8-byte classes through 256 bytes. Larger ARM spans use bits 8..31. }
function BinFor(Span: PtrUInt): Integer; inline;
begin
  if Span<=SmallLimit then Result := (Span shr 3)-1
  else Result := SmallCount+BsrDWord(Span)-8;
end;

procedure LinkFree(Block: PBlock);
var Bin: Integer;
    Next: PBlock;
begin
  Next := Following(Block);
  if Next<>nil then Next^.Previous := Block;
  Bin := BinFor(Block^.Span);
  if Bin<SmallCount then SmallMap := SmallMap or (DWord(1) shl Bin);
  Block^.Span := Block^.Span or FreeFlag;
  Block^.PrevFree := nil;
  Block^.NextFree := Bins[Bin];
  if Bins[Bin]<>nil then Bins[Bin]^.PrevFree := Block;
  Bins[Bin] := Block;
end;

procedure UnlinkFree(Block: PBlock);
var Bin: Integer;
begin
  Block^.Span := Block^.Span and not FreeFlag;
  if Block^.PrevFree=nil then begin
    Bin := BinFor(Block^.Span);
    Bins[Bin] := Block^.NextFree;
    if (Bin<SmallCount) and (Block^.NextFree=nil) then
      SmallMap := SmallMap and not (DWord(1) shl Bin);
  end else Block^.PrevFree^.NextFree := Block^.NextFree;
  if Block^.NextFree<>nil then Block^.NextFree^.PrevFree := Block^.PrevFree;
end;

function FindBlock(Needed: PtrUInt): PBlock;
var Bin,First: Integer;
    Candidates: DWord;
begin
  First := BinFor(Needed);
  if First<SmallCount then begin
    Candidates := SmallMap and (High(DWord) shl First);
    if Candidates<>0 then Exit(Bins[BsfDWord(Candidates)]);
    First := SmallCount;
  end;
  for Bin := First to High(Bins) do begin
    Result := Bins[Bin];
    while Result<>nil do begin
      if (Result^.Span and not FreeFlag)>=Needed then Exit;
      Result := Result^.NextFree;
    end;
  end;
  Result := nil;
end;

procedure Account(OldSpan,NewSpan: PtrUInt);
begin
  Status.CurrHeapUsed := Status.CurrHeapUsed-OldSpan+NewSpan;
  Status.CurrHeapFree := Status.CurrHeapSize-Status.CurrHeapUsed;
  if Status.CurrHeapUsed>Status.MaxHeapUsed then Status.MaxHeapUsed := Status.CurrHeapUsed;
end;

{ Consume the free neighbour on growth, or merge it with the tail on
  shrink. A failed growth leaves the original block and free lists intact. }
function Resize(Block: PBlock; Needed: PtrUInt): Boolean;
var Next,Tail: PBlock;
    OldSpan,Available: PtrUInt;
begin
  OldSpan := Block^.Span;
  if (Needed<=OldSpan) and (OldSpan-Needed<MinSpan) then Exit(True);
  Next := Following(Block);
  Available := OldSpan;
  if (Next<>nil) and ((Next^.Span and FreeFlag)<>0) then begin
    Inc(Available,Next^.Span and not FreeFlag);
    if Available<Needed then Exit(False);
    UnlinkFree(Next);
  end else if Available<Needed then Exit(False);

  if Available-Needed>=MinSpan then begin
    Block^.Span := Needed;
    Tail := PBlock(PtrUInt(Block)+Needed);
    Tail^.Previous := Block;
    Tail^.Span := Available-Needed;
    LinkFree(Tail);
  end else begin
    Block^.Span := Available;
    Next := Following(Block);
    if Next<>nil then Next^.Previous := Block;
  end;
  Result := True;
end;

{ The single CPU can only switch tasks at CriticalDepth=0. No managed
  locals or exception frames are available during primary TLS allocation. }
function BareGetMem(Size: PtrUInt): Pointer;
var Block: PBlock;
    Needed: PtrUInt;
begin
  Result := nil;
  Needed := RequiredSpan(Size);
  if (Needed=0) or (Needed>Status.CurrHeapSize) then Exit;
  Inc(CriticalDepth);
  Block := FindBlock(Needed);
  if Block<>nil then begin
    UnlinkFree(Block);
    Resize(Block,Needed);
    Account(0,Block^.Span);
    Result := Pointer(PtrUInt(Block)+HeaderSize);
  end;
  Dec(CriticalDepth);
end;

function BareFreeMem(P: Pointer): PtrUInt;
var Block,Next,Prev: PBlock;
begin
  if P=nil then Exit(0);
  Block := PBlock(PtrUInt(P)-HeaderSize);
  Inc(CriticalDepth);
  Result := Block^.Span-HeaderSize;
  Account(Block^.Span,0);
  Next := Following(Block);
  if (Next<>nil) and ((Next^.Span and FreeFlag)<>0) then begin
    UnlinkFree(Next);
    Inc(Block^.Span,Next^.Span);
  end;
  Prev := Block^.Previous;
  if (Prev<>nil) and ((Prev^.Span and FreeFlag)<>0) then begin
    UnlinkFree(Prev);
    Inc(Prev^.Span,Block^.Span);
    Block := Prev;
  end;
  LinkFree(Block);
  Dec(CriticalDepth);
end;

function BareFreeMemSize(P: Pointer; Size: PtrUInt): PtrUInt;
begin
  Result := BareFreeMem(P);
end;

function BareAllocMem(Size: PtrUInt): Pointer;
begin
  Result := BareGetMem(Size);
  if (Result<>nil) and (Size<>0) then FillChar(Result^,Size,0);
end;

function BareMemSize(P: Pointer): PtrUInt;
begin
  if P=nil then Exit(0);
  Result := PBlock(PtrUInt(P)-HeaderSize)^.Span-HeaderSize;
end;

function BareReAllocMem(var P: Pointer; Size: PtrUInt): Pointer;
var Block: PBlock;
    Needed,OldSpan: PtrUInt;
    InPlace: Boolean;
begin
  if Size=0 then begin
    BareFreeMem(P);
    P := nil;
    Exit(nil);
  end;
  if P<>nil then begin
    Needed := RequiredSpan(Size);
    if (Needed=0) or (Needed>Status.CurrHeapSize) then Exit(nil);
    Inc(CriticalDepth);
    Block := PBlock(PtrUInt(P)-HeaderSize);
    OldSpan := Block^.Span;
    InPlace := Resize(Block,Needed);
    if InPlace then Account(OldSpan,Block^.Span);
    Dec(CriticalDepth);
    if InPlace then Exit(P);
  end;
  Result := BareGetMem(Size);
  if Result=nil then Exit;
  if P<>nil then begin
    Move(P^,Result^,OldSpan-HeaderSize);
    BareFreeMem(P);
  end;
  P := Result;
end;

function BareFPCHeapStatus: TFPCHeapStatus;
begin
  Inc(CriticalDepth);
  Result := Status;
  Dec(CriticalDepth);
end;

function BareHeapStatus: THeapStatus;
var Snapshot: TFPCHeapStatus;
begin
  Snapshot := BareFPCHeapStatus;
  Result := Default(THeapStatus);
  Result.TotalAddrSpace := Snapshot.CurrHeapSize;
  Result.TotalCommitted := Snapshot.CurrHeapUsed;
  Result.TotalAllocated := Snapshot.CurrHeapUsed;
  Result.TotalUncommitted := Snapshot.CurrHeapFree;
  Result.TotalFree := Snapshot.CurrHeapFree;
  Result.Unused := Snapshot.CurrHeapFree;
end;

procedure ExtendBareHeap(Start,Limit: PtrUInt);
var First: PBlock;
begin
  if (UpperEnd<>0) or (Start<=HeapEnd) or (Start>High(PtrUInt)-AlignMask) then Exit;
  Start := (Start+AlignMask) and not AlignMask;
  Limit := Limit and not AlignMask;
  if (Limit<=Start) or (Limit-Start<MinSpan) then Exit;
  Inc(CriticalDepth);
  UpperEnd := Limit;
  First := PBlock(Start);
  First^.Previous := nil;
  First^.Span := Limit-Start;
  Inc(Status.CurrHeapSize,First^.Span);
  Status.MaxHeapSize := Status.CurrHeapSize;
  Status.CurrHeapFree := Status.CurrHeapSize-Status.CurrHeapUsed;
  LinkFree(First);
  Dec(CriticalDepth);
end;

procedure InstallBareHeap(Start,Limit: Pointer);
var First: PBlock;
    Manager: TMemoryManager;
begin
  if PtrUInt(Start)>High(PtrUInt)-AlignMask then Halt(203);
  First := PBlock((PtrUInt(Start)+AlignMask) and not AlignMask);
  HeapEnd := PtrUInt(Limit) and not AlignMask;
  if (First=nil) or (HeapEnd<=PtrUInt(First)) or (HeapEnd-PtrUInt(First)<MinSpan) then Halt(203);
  { The startup code has already cleared the bins and counters in .bss. }
  First^.Previous := nil;
  First^.Span := HeapEnd-PtrUInt(First);
  Status.CurrHeapSize := First^.Span;
  Status.MaxHeapSize := First^.Span;
  Status.CurrHeapFree := First^.Span;
  LinkFree(First);
  Manager := Default(TMemoryManager);
  Manager.GetMem := @BareGetMem;
  Manager.FreeMem := @BareFreeMem;
  Manager.FreeMemSize := @BareFreeMemSize;
  Manager.AllocMem := @BareAllocMem;
  Manager.ReAllocMem := @BareReAllocMem;
  Manager.MemSize := @BareMemSize;
  Manager.GetHeapStatus := @BareHeapStatus;
  Manager.GetFPCHeapStatus := @BareFPCHeapStatus;
  SetMemoryManager(Manager);
end;

end.

unit ExHeap;
{$mode objfpc}{$H+}{$B-}
interface
uses SysUtils;

type
  EHeapTrap = class(Exception)
    Code: Integer;
  end;
  TCollector = function: Boolean of object;
  THeapBlock = class;
  IHeapBlock = interface
    function Block: THeapBlock;
  end;

  { A stale reference survives as a revoked handle, never a host address. }
  THeapBlock = class(TInterfacedObject,IHeapBlock)
  private
    FData: array of LongInt;
    FWords: Integer;
    function Block: THeapBlock;
    function ReadWord(Index: Integer): LongInt;
    procedure WriteWord(Index: Integer; Value: LongInt);
    procedure CheckIndex(Index: Integer);
  public
    property Words: Integer read FWords;
    property Data[Index: Integer]: LongInt read ReadWord write WriteWord; default;
    procedure Clear(Offset,Count: Integer);
    procedure Transfer(Offset: Integer; var Bytes: TBytes; Count: Integer; ToHeap: Boolean; ByteOffset: Integer=0);
  end;

  TExHeap = class
  private
    FBlocks: array of IHeapBlock;
    FCollectors: array[0..15] of TCollector;
    FCollecting: Boolean;
    FReserved,FUsed,FLimit,FCredit,FError: Integer;
    function ResizeBlock(var A: IHeapBlock; OldSize,NewSize: Integer): Boolean;
    procedure TrimReserve(const ExceptBlock: IHeapBlock);
    function Collect: Boolean;
    procedure Check;
    function GetDone: Boolean;
  public
    constructor Create;
    destructor Destroy; override;
    property Done: Boolean read GetDone;
    property Error: Integer read FError;
    property Limit: Integer read FLimit;
    property Credit: Integer read FCredit;
    procedure SetLimit(Total: Integer);
    procedure SetCredit(Size: Integer);
    procedure InstallGC(GC: TCollector);
    procedure RemoveGC(GC: TCollector);
    procedure Statistics(out FromOS,FreeWords,UserSum: Integer);
    procedure TryAllocate(out A: IHeapBlock; Size: Integer);
    procedure TryDeallocate(var A: IHeapBlock; Size: Integer);
    procedure TryReallocate(var A: IHeapBlock; var Last: Integer; Len,ElementBytes: Integer);
    procedure Allocate(out A: IHeapBlock; Size: Integer);
    procedure Deallocate(var A: IHeapBlock; Size: Integer);
    procedure Reallocate(var A: IHeapBlock; var Last: Integer; Len,ElementBytes: Integer);
  end;

implementation
{ defErrors.d, also used when compiling isolated fragments without generated units. }
const NoMemory = $80; BadParameter = $84;

function THeapBlock.Block: THeapBlock;
begin Result := Self end;

procedure THeapBlock.CheckIndex(Index: Integer);
begin
  if (Index<0) or (Index>=FWords) then raise ERangeError.Create('Heap: invalid word address');
end;

function THeapBlock.ReadWord(Index: Integer): LongInt;
begin CheckIndex(Index); Result := FData[Index] end;

procedure THeapBlock.WriteWord(Index: Integer; Value: LongInt);
begin CheckIndex(Index); FData[Index] := Value end;

procedure THeapBlock.Clear(Offset,Count: Integer);
begin
  if (Offset<0) or (Count<0) or (Int64(Offset)+Count>FWords) then
    raise ERangeError.Create('Heap: invalid clear range');
  if Count>0 then FillChar(FData[Offset],Int64(Count)*4,0);
end;

procedure THeapBlock.Transfer(Offset: Integer; var Bytes: TBytes; Count: Integer;
                              ToHeap: Boolean; ByteOffset: Integer);
var Start: Int64;
begin
  Start := Int64(Offset)*4+ByteOffset;
  if (Offset<0) or (ByteOffset<0) or (Count<0) or (Count>Length(Bytes)) or
     (Start+Count>Int64(FWords)*4) then
    raise ERangeError.Create('Heap: invalid byte range');
  if Count=0 then Exit;
  if ToHeap then Move(Bytes[0],PByte(@FData[0])[Start],Count)
  else Move(PByte(@FData[0])[Start],Bytes[0],Count);
end;

constructor TExHeap.Create;
begin
  inherited Create;
  FLimit := -1;
  FCredit := 1024;
end;

destructor TExHeap.Destroy;
var A: IHeapBlock;
begin
  for A in FBlocks do
  begin
    A.Block.FWords := 0;
    A.Block.FData := nil;
  end;
  inherited;
end;

function TExHeap.GetDone: Boolean;
begin Result := FError=0 end;

procedure TExHeap.SetLimit(Total: Integer);
begin FLimit := Total; FError := 0 end;

procedure TExHeap.SetCredit(Size: Integer);
begin
  FCredit := Size;
  if FCredit<2 then FCredit := 2;
  FError := 0;
end;

procedure TExHeap.Statistics(out FromOS,FreeWords,UserSum: Integer);
begin
  FromOS := FReserved;
  FreeWords := FReserved-FUsed;
  UserSum := FUsed;
  FError := 0;
end;

procedure TExHeap.InstallGC(GC: TCollector);
var I: Integer;
begin
  FError := 0;
  if not Assigned(GC) then begin FError := BadParameter; Exit end;
  for I := 0 to High(FCollectors) do
    if not Assigned(FCollectors[I]) then begin FCollectors[I] := GC; Exit end;
  for I := 1 to High(FCollectors) do FCollectors[I-1] := FCollectors[I];
  FCollectors[High(FCollectors)] := GC;
end;

procedure TExHeap.RemoveGC(GC: TCollector);
var I,J: Integer;
begin
  FError := 0;
  for I := 0 to High(FCollectors) do
    if FCollectors[I]=GC then
    begin
      for J := I to High(FCollectors)-1 do FCollectors[J] := FCollectors[J+1];
      FCollectors[High(FCollectors)] := nil;
      Exit;
    end;
end;

procedure TExHeap.TrimReserve(const ExceptBlock: IHeapBlock);
var Item: IHeapBlock;
    Spare: Integer;
begin
  for Item in FBlocks do
    if Item<>ExceptBlock then
    begin
      Spare := Length(Item.Block.FData)-Item.Block.Words;
      if Spare=0 then Continue;
      SetLength(Item.Block.FData,Item.Block.Words);
      Dec(FReserved,Spare);
    end;
end;

function TExHeap.Collect: Boolean;
var Snapshot: array[0..15] of TCollector;
    GC: TCollector;
begin
  Result := False;
  if FCollecting then Exit;
  Snapshot := FCollectors;
  FCollecting := True;
  try
    for GC in Snapshot do
      if Assigned(GC) and GC() then Result := True;
  finally
    FCollecting := False;
  end;
end;

function TExHeap.ResizeBlock(var A: IHeapBlock; OldSize,NewSize: Integer): Boolean;
var Index,Capacity,OldCapacity,Attempt: Integer;
    Available: Int64;
    Candidate: IHeapBlock;
begin
  Result := False;
  if (OldSize<0) or (NewSize<0) then begin FError := BadParameter; Exit end;
  for Attempt := 0 to 1 do
  begin
    FError := BadParameter;
    Index := High(FBlocks);
    OldCapacity := 0;
    if A<>nil then
    begin
      while (Index>=0) and (FBlocks[Index]<>A) do Dec(Index);
      if (Index<0) or (A.Block.Words<>OldSize) then Exit;
      OldCapacity := Length(A.Block.FData);
    end
    else if OldSize<>0 then Exit;
    if NewSize=0 then
    begin
      if A<>nil then
      begin
        A.Block.FData := nil;
        A.Block.FWords := 0;
        FBlocks[Index] := FBlocks[High(FBlocks)];
        SetLength(FBlocks,High(FBlocks));
        A := nil;
      end;
      Capacity := 0;
    end
    else
    begin
      Available := High(Integer);
      if FLimit>=0 then Available := FLimit;
      { Reclaim unused credit before rejecting a request that fits the limit. }
      if (NewSize>OldCapacity) and (Int64(FReserved)-OldCapacity+NewSize>Available)
          and (FReserved>FUsed) then TrimReserve(A);
      Available := Available-FReserved+OldCapacity;
      Capacity := NewSize;
      if (NewSize<=OldCapacity) and (OldCapacity-NewSize<FCredit) then
        Capacity := OldCapacity
      else if (NewSize<FCredit) and (Available>=FCredit) then Capacity := FCredit;
      FError := NoMemory;
      if (Capacity>OldCapacity) and (Capacity>Available) then
      begin
        if (Attempt=0) and Collect then Continue;
        FError := NoMemory;
        Exit;
      end;
      try
        Candidate := A;
        if Candidate=nil then Candidate := THeapBlock.Create;
        SetLength(Candidate.Block.FData,Capacity);
        if A=nil then
        begin
          SetLength(FBlocks,Length(FBlocks)+1);
          FBlocks[High(FBlocks)] := Candidate;
          A := Candidate;
        end;
        A.Block.FWords := NewSize;
      except
        on EOutOfMemory do
        begin
          Candidate := nil;
          if (Attempt=0) and Collect then Continue;
          FError := NoMemory;
          Exit;
        end;
      end;
    end;
    Inc(FReserved,Capacity-OldCapacity);
    Inc(FUsed,NewSize-OldSize);
    FError := 0;
    Exit(True);
  end;
end;

procedure TExHeap.TryAllocate(out A: IHeapBlock; Size: Integer);
begin
  A := nil;
  ResizeBlock(A,0,Size);
end;

procedure TExHeap.TryDeallocate(var A: IHeapBlock; Size: Integer);
begin
  if (A=nil) and (Size>=0) then FError := 0
  else ResizeBlock(A,Size,0);
end;

procedure TExHeap.TryReallocate(var A: IHeapBlock; var Last: Integer; Len,ElementBytes: Integer);
var OldSize,NewSize: Int64;
begin
  FError := BadParameter;
  if (Last< -1) or (Len<0) or (ElementBytes<=0) then Exit;
  OldSize := ((Int64(Last)+1)*ElementBytes+3) div 4;
  if A=nil then OldSize := 0;
  NewSize := (Int64(Len)*ElementBytes+3) div 4;
  if (OldSize>High(Integer)) or (NewSize>High(Integer)) then Exit;
  if ResizeBlock(A,OldSize,NewSize) then Last := Len-1;
end;

procedure TExHeap.Check;
var Fault: EHeapTrap;
begin
  if Done then Exit;
  Fault := EHeapTrap.CreateFmt('Heap: trap 4E (defErrors %d)',[FError]);
  Fault.Code := FError;
  raise Fault;
end;

procedure TExHeap.Allocate(out A: IHeapBlock; Size: Integer);
begin TryAllocate(A,Size); Check end;

procedure TExHeap.Deallocate(var A: IHeapBlock; Size: Integer);
begin TryDeallocate(A,Size); Check end;

procedure TExHeap.Reallocate(var A: IHeapBlock; var Last: Integer; Len,ElementBytes: Integer);
begin TryReallocate(A,Last,Len,ElementBytes); Check end;
end.

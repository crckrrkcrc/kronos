program TestHeap;
{$mode objfpc}{$H+}
uses SysUtils, ExHeap, ExValues;

type TReclaimer = class
  Heap: TExHeap;
  Cache: IHeapBlock;
  Calls: Integer;
  function ReleaseCache: Boolean;
end;

function TReclaimer.ReleaseCache: Boolean;
begin
  Inc(Calls);
  Result := Cache<>nil;
  if Result then Heap.Deallocate(Cache,Cache.Block.Words);
end;

procedure Check(Condition: Boolean; const Name: string);
begin
  if not Condition then raise Exception.Create('Heap: '+Name);
end;

procedure Run;
var H,Other: TExHeap;
    A,B,Stale: IHeapBlock;
    P,Q: ICell;
    Last,OS,FreeWords,Used: Integer;
    GC: TReclaimer;
begin
  H := TExHeap.Create;
  Other := TExHeap.Create;
  GC := TReclaimer.Create;
  try
    Check(H.Done and (H.Limit<0) and (H.Credit=1024),'initial values');
    H.Allocate(A,0);
    Check(A=nil,'zero allocation');
    H.Deallocate(A,40);
    H.TryAllocate(A,-1);
    Check((A=nil) and not H.Done and (H.Error=$84),'bad length');
    H.SetLimit(1024);
    H.Allocate(A,1);
    H.Allocate(B,1023);
    H.Deallocate(B,1023);
    H.Deallocate(A,1);
    H.SetCredit(0);
    Check(H.Credit=2,'minimum credit');
    H.SetLimit(6);
    H.Allocate(A,2);
    P := HeapAddress(A);
    Q := Binary('+',Num(1),P);
    StoreValue(Q.V.Deref,Num($12345678));
    Check((A.Block[1]=$12345678) and (Q.V.Deref.V.N=$12345678),'word alias');
    try
      Binary('+',P,Num(2)).V.Deref;
      Check(False,'out of range');
    except on EMxFault do ; end;
    Last := 6;
    H.Reallocate(A,Last,13,1);
    Check((Last=12) and (A.Block.Words=4) and (A.Block[1]=$12345678),'grow bytes');
    H.TryReallocate(A,Last,25,1);
    Check((not H.Done) and (Last=12) and (A.Block[1]=$12345678),'atomic failure');
    Other.TryDeallocate(A,4);
    Check(not Other.Done and (A<>nil),'foreign block');
    H.TryDeallocate(A,3);
    Check(not H.Done and (A<>nil),'wrong size');
    GC.Heap := H;
    H.Allocate(GC.Cache,2);
    H.InstallGC(@GC.ReleaseCache);
    H.Allocate(B,2);
    Check((GC.Calls=1) and (GC.Cache=nil),'retry');
    H.Statistics(OS,FreeWords,Used);
    Check((OS=6) and (FreeWords=0) and (Used=6),'statistics');
    H.Deallocate(B,2);
    H.Allocate(GC.Cache,2);
    H.TryAllocate(B,4);
    Check((GC.Calls=2) and not H.Done and (H.Error=$80),'retry only once');
    H.RemoveGC(@GC.ReleaseCache);
    try
      H.Allocate(B,3);
      Check(False,'trap');
    except on E: EHeapTrap do Check((E.Code=$80) and (GC.Calls=2),'removed collector') end;
    Stale := A;
    H.Reallocate(A,Last,0,1);
    Check((Last=-1) and (A=nil) and (Stale.Block.Words=0),'release array');
    try
      Q.V.Deref;
      Check(False,'use after free');
    except on EMxFault do ; end;
    H.SetLimit(-1);
    H.Allocate(A,1);
    H.Statistics(OS,FreeWords,Used);
    Check((Used=1) and (FreeWords=1) and (OS=2),'credit');
  finally
    H.Free;
    Other.Free;
    GC.Free;
  end;
  Check(A.Block.Words=0,'task cleanup');
end;

begin
  Run;
  WriteLn('Heap: limits, GC, traps, addresses, resize and accounting OK');
end.

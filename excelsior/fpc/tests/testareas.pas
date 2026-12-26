program TestAreas;
{$mode objfpc}{$H+}{$C+}
uses ExWordArena, osKernel;

procedure Trace(k: TKernelMemory);
var ar: AREA; a,b,c,d,e,f: ADDRESS;
  procedure Show(n,offset: Integer);
  var total,available: LongInt;
  begin
    total := -1; available := -1;
    k.info(ar,total,available);
    WriteLn(n,' ',total,' ',available,' ',offset);
  end;
begin
  Assert(k.new(ar)); Show(0,0);
  k.ALLOCATE(ar,a,10); Show(1,0);
  k.ALLOCATE(ar,b,20); Show(2,a-b);
  k.ALLOCATE(ar,c,30); Show(3,c-b);
  k.ALLOCATE(ar,d,40); Show(4,d-b);
  k.DEALLOCATE(ar,b,20); Show(5,0);
  k.DEALLOCATE(ar,d,40); Show(6,0);
  k.DEALLOCATE(ar,c,30); Show(7,0);
  k.ALLOCATE(ar,e,243); Show(8,a-e);
  k.ALLOCATE(ar,f,255); Show(9,0);
  k.DEALLOCATE(ar,e,243); Show(10,0);
  k.DEALLOCATE(ar,a,10); Show(11,0);
  k.DEALLOCATE(ar,f,255); Show(12,0);
  k.delete(ar); Assert(ar=0);
end;

procedure Boundaries(k: TKernelMemory);
var ar,other: AREA; a,b,c,tmp: ADDRESS; total,available: Integer;
begin
  Assert(k.new(ar) and k.new(other));
  k.ALLOCATE(ar,a,254);
  Assert(k.ReadWord(a-1)=-255);
  tmp := a;
  k.DEALLOCATE(other,tmp,254);
  Assert(tmp=0);
  k.info(ar,total,available);
  Assert((total=260) and (available=0));
  k.ALLOCATE(ar,b,1);
  k.WriteWord(b,1234);
  k.ALLOCATE(ar,c,300);
  k.DEALLOCATE(ar,a,254);
  Assert((a=0) and (k.ReadWord(b)=1234));
  k.ALLOCATE(ar,a,High(Integer));
  Assert(a=0);
  k.ALLOCATE(ar,a,0);
  Assert(a=0);
  k.delete(ar);
  k.delete(other);
  ar := system_area;
  k.delete(ar);
  Assert(ar=system_area);
end;

procedure Exhaustion;
var k: TKernelMemory; ar: AREA; a,b: ADDRESS;
begin
  k := TKernelMemory.Create(area_size+520);
  try
    Assert(k.new(ar));
    k.ALLOCATE(ar,a,255);
    Assert((a<>0) and (k.free_words=0));
    k.ALLOCATE(ar,b,1);
    Assert(b=0);
    k.DEALLOCATE(ar,a,255);
    k.ALLOCATE(ar,b,1);
    Assert(b<>0);
    k.delete(ar);
    Assert(k.free_words=520);
  finally k.Free end;
end;

procedure Fragmentation(k: TKernelMemory);
type
  TSlot = record
    a: ADDRESS;
    size, value: LongInt;
  end;
var slots: array[0..95] of TSlot;
    areas: array[0..2] of AREA;
    i,j,n: Integer;

  procedure CheckSlot(const slot: TSlot);
  var w: Integer;
  begin
    if slot.a=0 then Exit;
    for w:=0 to slot.size-1 do
      Assert(k.ReadWord(slot.a+w)=slot.value);
  end;

begin
  FillChar(slots,SizeOf(slots),0);
  for i:=0 to High(areas) do Assert(k.new(areas[i]));
  RandSeed := 1991;
  for n:=1 to 20000 do begin
    i := Random(Length(slots));
    with slots[i] do begin
      if a<>0 then begin
        CheckSlot(slots[i]);
        k.DEALLOCATE(areas[i mod 3],a,size);
        Assert(a=0);
      end else begin
        size := 1+Random(320);
        k.ALLOCATE(areas[i mod 3],a,size);
        if a=0 then Continue;
        value := -n;
        for j:=0 to size-1 do k.WriteWord(a+j,value);
      end;
    end;
  end;
  for i:=0 to High(slots) do CheckSlot(slots[i]);
  for i:=0 to High(areas) do k.delete(areas[i]);
end;

var k: TKernelMemory;
begin
  Assert((area_size=9) and (block_size=4) and (slice_size=2));
  k := TKernelMemory.Create(4096);
  try
    Trace(k);
    Assert(k.free_words=4096-area_size);
    Boundaries(k);
    Assert(k.free_words=4096-area_size);
    Fragmentation(k);
    Assert(k.free_words=4096-area_size);
  finally k.Free end;
  Exhaustion;
end.

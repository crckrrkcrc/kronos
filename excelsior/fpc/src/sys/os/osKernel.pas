unit osKernel;
{$mode objfpc}{$H+}{$B-}
interface
uses ExWordArena, ExContext, Classes, SysUtils;

{ Memory areas from sys/os/osKernel.m, lines 1005..1350.
  One host critical section replaces the scheduler and area locks.
  Keep the original word layout even on a 64-bit host. }
type
  AREA = ADDRESS;
  slice_ptr = ADDRESS;
  block_ptr = ADDRESS;
  slice_rec = record
    size: LongInt;
    next: slice_ptr;
  end;
  block_rec = record
    head: slice_ptr;
    size, free: LongInt;
    next: block_ptr;
  end;
  area_mutex_rec = record
    magic, prs, cou, queue, next: LongInt;
  end;
  area_rec = record
    magic: LongInt;
    lock: area_mutex_rec;
    total: LongInt;
    busy, work: block_ptr;
  end;
  PSlice = ^slice_rec;
  PBlock = ^block_rec;
  PArea = ^area_rec;

const
  slice_size = SizeOf(slice_rec) div 4;
  block_size = SizeOf(block_rec) div 4;
  area_size = SizeOf(area_rec) div 4;
  req_size = 256;

type
  TKernelMemory = class(TWordArena)
  private
    common: slice_ptr;
    FFree: LongInt;
    function Slice(a: slice_ptr): PSlice;
    function Block(a: block_ptr): PBlock;
    function AreaAt(a: AREA): PArea;
    procedure _alloc(var head: slice_ptr; min: LongInt; var a: ADDRESS; var w: LongInt);
    procedure _dealloc(var head: slice_ptr; a: ADDRESS; w: LongInt);
    procedure ini_area(var a: area_rec);
    procedure ini_memory(words: LongInt);
  public
    constructor Create(words: LongInt);
    function new(var ar: AREA): Boolean;
    procedure delete(var ar: AREA);
    procedure info(ar: AREA; var total, available: LongInt);
    procedure ALLOCATE(ar: AREA; var a: ADDRESS; words: LongInt);
    procedure DEALLOCATE(ar: AREA; var a: ADDRESS; words: LongInt);
    property free_words: LongInt read FFree;
  end;

const
  system_area = 1;
{$I oskernel_api.inc}
implementation
uses ExDefErrors, ExKronosProcess;
const
  aMAGIC = $5241;
  mMAGIC = $554D;

function TKernelMemory.Slice(a: slice_ptr): PSlice;
begin Result := At(a,slice_size) end;

function TKernelMemory.Block(a: block_ptr): PBlock;
begin Result := At(a,block_size) end;

function TKernelMemory.AreaAt(a: AREA): PArea;
begin
  if a=0 then Exit(nil);
  Result := At(a,area_size);
  if Result^.magic<>aMAGIC then Result := nil;
end;

procedure TKernelMemory._alloc(var head: slice_ptr; min: LongInt;
                              var a: ADDRESS; var w: LongInt);
var l,p,n: slice_ptr;
begin
  l := head; p := 0;
  while (l<>0) and (Slice(l)^.size<w) do begin
    p := l; l := Slice(l)^.next;
  end;
  if l=0 then begin a := 0; Exit end;
  if Slice(l)^.size-w<min then begin
    w := Slice(l)^.size;
    n := Slice(l)^.next;
  end else begin
    n := l+w;
    Slice(n)^.next := Slice(l)^.next;
    Slice(n)^.size := Slice(l)^.size-w;
    Slice(l)^.size := w;
  end;
  if p=0 then head := n else Slice(p)^.next := n;
  a := l;
end;

procedure TKernelMemory._dealloc(var head: slice_ptr; a: ADDRESS; w: LongInt);
var l,p,n: slice_ptr;
begin
  n := a;
  l := head; p := 0;
  while (l<>0) and (l<a) do begin p := l; l := Slice(l)^.next end;
  if ((p<>0) and (p+Slice(p)^.size>n)) or ((l<>0) and (n+w>l)) then
    raise EInvalidOp.Create('Overlapping free slices');
  Slice(n)^.size := w;
  Slice(n)^.next := l;
  if p=0 then head := n
  else if p+Slice(p)^.size=n then begin
    Inc(Slice(p)^.size,w); n := p;
  end else Slice(p)^.next := n;
  if (l<>0) and (n+Slice(n)^.size=l) then begin
    Slice(n)^.next := Slice(l)^.next;
    Inc(Slice(n)^.size,Slice(l)^.size);
  end;
end;

procedure TKernelMemory.ini_area(var a: area_rec);
begin
  a := Default(area_rec);
  a.magic := aMAGIC;
  a.lock.magic := mMAGIC;
end;

procedure TKernelMemory.info(ar: AREA; var total, available: LongInt);
var b: block_ptr; area: PArea;
begin
  Lock;
  try
    area := AreaAt(ar);
    if area=nil then Exit;
    total := area^.total;
    b := area^.work; available := 0;
    while b<>0 do begin
      Inc(available,Block(b)^.free);
      b := Block(b)^.next;
    end;
  finally Unlock end;
end;

procedure TKernelMemory.ALLOCATE(ar: AREA; var a: ADDRESS; words: LongInt);
var area: PArea; b: block_ptr;

  procedure common_alloc;
  var size,rem: LongInt; l: block_ptr;
  begin
    if words>req_size then size := words else size := req_size;
    Inc(size,block_size);
    _alloc(common,req_size+block_size,a,size);
    if a=0 then Exit;
    Dec(FFree,size);
    Inc(area^.total,size);
    b := a; Inc(a,block_size); Dec(size,block_size);
    Block(b)^ := Default(block_rec);
    Block(b)^.size := size;
    rem := size-words;
    if rem>=slice_size then begin
      _dealloc(Block(b)^.head,a,rem);
      Inc(a,rem); Block(b)^.free := rem;
      if area^.work=0 then area^.work := b
      else begin
        l := area^.work;
        while Block(l)^.next<>0 do l := Block(l)^.next;
        Block(l)^.next := b;
      end;
      WriteWord(a,words-1);
    end else begin
      Block(b)^.next := area^.busy; area^.busy := b;
      WriteWord(a,-(size-1));
    end;
    Inc(a);
  end;

begin
  a := 0;
  if (words<=0) or (words>High(LongInt)-block_size-1) then Exit;
  Inc(words);
  Lock;
  try
    area := AreaAt(ar);
    if area=nil then Exit;
    if words<req_size then begin
      b := area^.work;
      while b<>0 do begin
        if Block(b)^.free>=words then begin
          _alloc(Block(b)^.head,slice_size,a,words);
          if a<>0 then begin
            WriteWord(a,words-1);
            Inc(a); Dec(Block(b)^.free,words);
            Exit;
          end;
        end;
        b := Block(b)^.next;
      end;
    end;
    common_alloc;
  finally Unlock end;
end;

procedure TKernelMemory.DEALLOCATE(ar: AREA; var a: ADDRESS; words: LongInt);
var i,size: LongInt; p,l,b: block_ptr; area: PArea;
begin
  Lock;
  try
    area := AreaAt(ar);
    if (area=nil) or (a<=1) or (words<=0) then Exit;
    i := a-1; size := ReadWord(i);
    if (Abs(Int64(size))<words) or (Abs(Int64(size))-words>=slice_size) then Exit;
    b := 0; p := 0;
    if size<0 then begin
      b := i-block_size;
      l := area^.busy;
      while (l<>0) and (l<>b) do begin p := l; l := Block(l)^.next end;
      { Never return another area's block to the common list. }
      if l=0 then Exit;
      if p=0 then area^.busy := Block(l)^.next
      else Block(p)^.next := Block(l)^.next;
    end else begin
      l := area^.work;
      while (l<>0) and ((i<l+block_size) or
            (Int64(a)+size>l+block_size+Block(l)^.size)) do begin
        p := l; l := Block(l)^.next;
      end;
      if l=0 then Exit;
      if Block(l)^.free+size+1=Block(l)^.size then begin
        if p=0 then area^.work := Block(l)^.next
        else Block(p)^.next := Block(l)^.next;
        b := l;
      end else begin
        _dealloc(Block(l)^.head,i,size+1);
        Inc(Block(l)^.free,size+1);
      end;
    end;
    if b<>0 then begin
      size := Block(b)^.size+block_size;
      Dec(area^.total,size);
      Inc(FFree,size);
      _dealloc(common,b,size);
    end;
  finally
    a := 0;
    Unlock;
  end;
end;

function TKernelMemory.new(var ar: AREA): Boolean;
begin
  Lock;
  try
    ALLOCATE(system_area,ar,area_size);
    if ar=0 then Exit(False);
    ini_area(PArea(At(ar,area_size))^);
    Result := True;
  finally Unlock end;
end;

procedure TKernelMemory.delete(var ar: AREA);
var area: PArea;
  procedure _release(l: block_ptr);
  var a: ADDRESS; size: LongInt;
  begin
    while l<>0 do begin
      a := l; size := Block(l)^.size+block_size; l := Block(l)^.next;
      _dealloc(common,a,size); Inc(FFree,size);
    end;
  end;
begin
  if ar=system_area then Exit;
  Lock;
  try
    area := AreaAt(ar);
    if area=nil then begin ar := 0; Exit end;
    area^.magic := 0;
    _release(area^.busy); area^.busy := 0;
    _release(area^.work); area^.work := 0;
    DEALLOCATE(system_area,ar,area_size);
  finally Unlock end;
end;

procedure TKernelMemory.ini_memory(words: LongInt);
begin
  { Single contiguous segment supplied by the host. }
  if words<area_size+slice_size then raise ERangeError.Create('Segment too small');
  ini_area(PArea(At(system_area,area_size))^);
  common := 0;
  FFree := words-area_size;
  _dealloc(common,system_area+area_size,FFree);
end;

constructor TKernelMemory.Create(words: LongInt);
begin
  inherited Create(words);
  ini_memory(words);
end;

{$I oskernel_scheduler.inc}
{$I oskernel_tasks.inc}
end.

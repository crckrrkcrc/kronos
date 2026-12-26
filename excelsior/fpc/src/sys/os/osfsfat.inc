{ Mounted short-name FAT volumes. The image belongs to the raw device.
  Stable file numbers live only for the lifetime of this attachment. }
type
  TFatSlots = array of Integer;
  TFatItem = record
    parent,slot,first,size: Integer;
    name: RawByteString;
    attr: Byte;
    alive: Boolean;
  end;
  TFatItems = array of TFatItem;
  TFatImage = class
  private
    data: TBytes;
    items: TFatItems;
    seen: array of Boolean;
    base,tableSize,copies,root,rootCount,start,unitSize,last,eoc,hint: Integer;
    function wordAt(p: Integer): Integer;
    procedure putWord(p,x: Integer);
    function next(c: Integer): Integer;
    procedure link(c,x: Integer);
    function allocate: Integer;
    function cluster(c: Integer): Integer;
    function slots(id: Integer): TFatSlots;
    procedure scan(id,depth: Integer; writable: Boolean);
    function vacancy(id: Integer): Integer;
    procedure resize(id,n: Integer);
    procedure store(id: Integer; const bytes: TBytes; n: Integer);
    procedure entry(id: Integer);
    function edit(const change: TFileChange): Cardinal;
  public
    constructor Create(const bytes: TBytes; writable: Boolean);
    procedure read(id,pos: Integer; var buf: array of Byte; offset,count: Integer);
    function contents(id: Integer): TBytes;
    procedure inode(id: Integer; out node: TInode);
    function apply(const change: TFileChange): Cardinal;
    function usage(out available,used: Integer): Cardinal;
  end;

procedure fatCheck(valid: Boolean);
begin
  if not valid then raise EXDError.Create('Invalid FAT volume')
end;

function TFatImage.wordAt(p: Integer): Integer;
begin Result:=data[p]+data[p+1]*256 end;

procedure TFatImage.putWord(p,x: Integer);
begin data[p]:=Byte(x); data[p+1]:=Byte(x shr 8) end;

function TFatImage.next(c: Integer): Integer;
begin
  fatCheck((c>=2) and (c<=last));
  if eoc=$FFFF then Exit(wordAt(base+2*c));
  Result:=wordAt(base+c+c div 2);
  if Odd(c) then Result:=Result shr 4 else Result:=Result and $FFF
end;

procedure TFatImage.link(c,x: Integer);
var i,p: Integer;
begin
  fatCheck((c>=2) and (c<=last));
  for i:=0 to copies-1 do begin
    p:=base+i*tableSize;
    if eoc=$FFFF then putWord(p+c*2,x)
    else begin
      Inc(p,c+c div 2);
      if Odd(c) then putWord(p,(wordAt(p) and 15) or (x shl 4))
      else putWord(p,(wordAt(p) and $F000) or x)
    end
  end
end;

function TFatImage.cluster(c: Integer): Integer;
begin
  fatCheck((c>=2) and (c<=last));
  Result:=start+(c-2)*unitSize
end;

function TFatImage.allocate: Integer;
begin
  for Result:=hint to last do if next(Result)=0 then begin
    hint:=Result+1;
    link(Result,eoc);
    FillChar(data[cluster(Result)],unitSize,0);
    Exit
  end;
  raise EXDNoSpace.Create('FAT full')
end;

function TFatImage.slots(id: Integer): TFatSlots;
var c,p,i,n: Integer;
begin
  Result:=nil;
  if id=0 then begin
    SetLength(Result,rootCount);
    for i:=0 to rootCount-1 do Result[i]:=root+i*32;
    Exit
  end;
  c:=items[id].first;
  while c<eoc-7 do begin
    p:=cluster(c); n:=Length(Result);
    SetLength(Result,n+unitSize div 32);
    for i:=n to High(Result) do begin Result[i]:=p; Inc(p,32) end;
    c:=next(c)
  end
end;

constructor TFatImage.Create(const bytes: TBytes; writable: Boolean);
var sectors: Integer;
begin
  inherited Create;
  data:=bytes;
  fatCheck((Length(data)>=512) and (data[0] in [$EB,$E9]) and (wordAt(11)=512));
  unitSize:=data[13]*512;
  base:=wordAt(14)*512; copies:=data[16]; tableSize:=wordAt(22)*512;
  rootCount:=wordAt(17); root:=base+copies*tableSize;
  start:=root+((rootCount+15) div 16)*512;
  sectors:=wordAt(19);
  if sectors=0 then begin
    fatCheck(LE32(data,32)<=Cardinal(Length(data) div 512));
    sectors:=LE32(data,32)
  end;
  fatCheck((base>0) and (tableSize>0) and (copies in [1,2]) and
    (rootCount>0) and (sectors<=Length(data) div 512) and (start<sectors*512) and
    (unitSize>0) and (unitSize and (unitSize-1)=0));
  last:=(sectors*512-start) div unitSize+1;
  fatCheck((last>=2) and (last<=65525));
  if last-1<4085 then begin
    eoc:=$FFF; fatCheck(last+last div 2+2<=tableSize)
  end else begin
    eoc:=$FFFF; fatCheck(last*2+2<=tableSize)
  end;
  if last>=eoc-15 then last:=eoc-16; { reserved FAT markers }
  fatCheck((data[21]>=$F0) and (data[base]=data[21]) and (data[base+1]=$FF) and (data[base+2]=$FF));
  if copies=2 then fatCheck(CompareMem(@data[base],@data[base+tableSize],tableSize));
  SetLength(items,3); items[0].alive:=True; items[0].attr:=16;
  SetLength(seen,last+1);
  scan(0,0,writable);
  seen:=nil
end;

procedure TFatImage.scan(id,depth: Integer; writable: Boolean);
var p,c,n,i,count: Integer; a,b: RawByteString; attr: Byte; names: TStringList;
begin
  fatCheck(depth<64);
  names:=TStringList.Create;
  try
    names.Sorted:=True;
    for p in slots(id) do begin
      if data[p]=0 then Break;
      if data[p]=$E5 then Continue;
      attr:=data[p+11];
      if attr=$0F then fatCheck(not writable);
      if attr and 8<>0 then Continue;
      SetString(a,PAnsiChar(@data[p]),8); SetString(b,PAnsiChar(@data[p+8]),3);
      a:=LowerCase(TrimRight(a)); b:=LowerCase(TrimRight(b));
      if (a='.') or (a='..') then Continue;
      if b<>'' then a:=a+'.'+b;
      fatCheck((a<>'') and (names.IndexOf(a)<0));
      for i:=1 to Length(a) do fatCheck((Ord(a[i])>=33) and (a[i]<>'/'));
      names.Add(a);
      n:=Length(items); SetLength(items,n+1);
      items[n].parent:=id; items[n].slot:=p; items[n].name:=a;
      items[n].attr:=attr; items[n].alive:=True;
      c:=wordAt(p+26); items[n].first:=c; count:=0;
      if c<>0 then begin
        repeat
          fatCheck((c>=2) and (c<=last) and not seen[c]);
          seen[c]:=True; Inc(count); c:=next(c)
        until c>=eoc-7
      end;
      if attr and 16<>0 then begin
        fatCheck(count>0); scan(n,depth+1,writable)
      end else begin
        fatCheck(LE32(data,p+28)<=Cardinal(count*unitSize));
        items[n].size:=LE32(data,p+28)
      end
    end
  finally names.Free end
end;

procedure TFatImage.read(id,pos: Integer; var buf: array of Byte; offset,count: Integer);
var c,n: Integer; rows: TBytes;
begin
  if count=0 then Exit;
  if items[id].attr and 16<>0 then begin
    rows:=contents(id);
    Move(rows[pos],buf[offset],count);
    Exit
  end;
  c:=items[id].first;
  while pos>=unitSize do begin c:=next(c); Dec(pos,unitSize) end;
  while count>0 do begin
    n:=unitSize-pos; if n>count then n:=count;
    Move(data[cluster(c)+pos],buf[offset],n);
    Inc(offset,n); Dec(count,n); pos:=0; c:=next(c)
  end
end;

function TFatImage.contents(id: Integer): TBytes;
var i,n,p,k: Integer;
  procedure row(num: Integer; const name: RawByteString; flags: Cardinal);
  begin
    Move(name[1],Result[p],Length(name));
    PCardinal(@Result[p+48])^:=NtoLE(Cardinal(num));
    PCardinal(@Result[p+52])^:=NtoLE(flags);
    Inc(p,64)
  end;
begin
  Result:=nil; p:=0;
  if items[id].attr and 16<>0 then begin
    n:=1;
    for i:=3 to High(items) do if items[i].alive and (items[i].parent=id) then Inc(n);
    SetLength(Result,64*n);
    row(items[id].parent,'..',4);
    for i:=3 to High(items) do if items[i].alive and (items[i].parent=id) then begin
      k:=2; if items[i].attr and 16<>0 then k:=4;
      if items[i].attr and 2<>0 then Inc(k,8);
      if items[i].attr and 4<>0 then Inc(k,32);
      row(i,items[i].name,k)
    end
  end else begin
    SetLength(Result,items[id].size);
    read(id,0,Result,0,Length(Result))
  end
end;

procedure TFatImage.inode(id: Integer; out node: TInode);
var n,i,d,t: Integer; day,clock: TDateTime;
begin
  if (id<0) or (id>High(items)) or not items[id].alive then
    raise EXDInvalidInode.Create('Unknown FAT entry');
  FillChar(node,SizeOf(node),0);
  node.gen:=NtoLE(Cardinal(id+1)); node.links:=NtoLE(Cardinal(1));
  if id<>0 then begin
    d:=wordAt(items[id].slot+24); t:=wordAt(items[id].slot+22);
    if TryEncodeDate(1980+(d shr 9),(d shr 5) and 15,d and 31,day) and
       TryEncodeTime(t shr 11,(t shr 5) and 63,(t and 31)*2,0,clock) and
       (day>=EncodeDate(1986,1,1)) then begin
      node.wtime:=NtoLE(Cardinal(DateTimeToUnix(day+clock,False)-504921600));
      node.ctime:=node.wtime
    end
  end;
  n:=items[id].size;
  if items[id].attr and 16<>0 then begin
    node.mode:=NtoLE(Cardinal(DirMode)); n:=64;
    for i:=3 to High(items) do if items[i].alive and (items[i].parent=id) then Inc(n,64)
  end;
  if items[id].attr and 5<>0 then node.pro:=NtoLE(Cardinal($222));
  node.eof:=NtoLE(Cardinal(n))
end;

function TFatImage.usage(out available,used: Integer): Cardinal;
var c: Integer;
begin
  available:=0;
  for c:=2 to last do if next(c)=0 then Inc(available,unitSize);
  used:=(last-1)*unitSize-available; Result:=K_ok
end;

function TFatImage.vacancy(id: Integer): Integer;
var a: TFatSlots; i,c,n: Integer;
begin
  a:=slots(id);
  for i:=0 to High(a) do if data[a[i]] in [0,$E5] then begin
    if (data[a[i]]=0) and (i<High(a)) then data[a[i+1]]:=0;
    Exit(a[i])
  end;
  if id=0 then raise EXDNoSpace.Create('FAT root full');
  c:=items[id].first;
  while next(c)<eoc-7 do c:=next(c);
  n:=allocate; link(c,n); Result:=cluster(n)
end;

procedure TFatImage.resize(id,n: Integer);
var c,prev,k: Integer;
begin
  c:=items[id].first; prev:=0;
  while n>0 do begin
    if (c=0) or (c>=eoc-7) then begin
      c:=allocate;
      if prev=0 then items[id].first:=c else link(prev,c)
    end;
    prev:=c; c:=next(c); Dec(n,unitSize)
  end;
  if prev=0 then items[id].first:=0 else link(prev,eoc);
  while (c<>0) and (c<eoc-7) do begin k:=next(c); link(c,0); c:=k end
end;

procedure TFatImage.store(id: Integer; const bytes: TBytes; n: Integer);
var c,p,k: Integer;
begin
  fatCheck((n>=0) and (n<=Length(bytes)));
  resize(id,n); items[id].size:=n;
  p:=0; c:=items[id].first;
  while p<n do begin
    k:=n-p; if k>unitSize then k:=unitSize;
    Move(bytes[p],data[cluster(c)],k);
    Inc(p,k); c:=next(c)
  end
end;

procedure TFatImage.entry(id: Integer);
var p,i: Integer; s: RawByteString; year,month,day,h,m,sec,ms: Word;
begin
  p:=items[id].slot;
  s:=UpperCase(items[id].name);
  i:=Pos('.',s);
  if i>0 then s:=Copy(s,1,i-1)+StringOfChar(' ',9-i)+Copy(s,i+1,3);
  FillChar(data[p],11,32); Move(s[1],data[p],Length(s));
  data[p+11]:=items[id].attr;
  DecodeDateTime(Now,year,month,day,h,m,sec,ms);
  putWord(p+22,(h shl 11) or (m shl 5) or (sec div 2));
  putWord(p+24,((year-1980) shl 9) or (month shl 5) or day);
  putWord(p+26,items[id].first);
  PCardinal(@data[p+28])^:=NtoLE(Cardinal(items[id].size))
end;

function TFatImage.edit(const change: TFileChange): Cardinal;
var id,d,i,p,k,old: Integer; name: RawByteString; b: TBytes;
  procedure dot(at,which: Integer; parent: Boolean);
  begin
    FillChar(data[at],11,32); data[at]:=46;
    if parent then data[at+1]:=46;
    data[at+11]:=16; putWord(at+26,items[which].first)
  end;
begin
  id:=change.Source.Number; d:=change.ToDir;
  if not (change.Kind in [ckCreate,ckMkdir]) then begin
    if (id<3) or (id>High(items)) or not items[id].alive then Exit(K_no_entry);
    if (change.Kind<>ckCopy) and (items[id].attr and 5<>0) then Exit(K_write_pro);
    if (change.Kind in [ckMove,ckRename,ckRemove]) and
       (items[items[id].parent].attr and 5<>0) then Exit(K_write_pro)
  end;
  if change.Kind in [ckCreate,ckMkdir,ckCopy,ckMove,ckRename] then begin
    if (d<0) or (d>High(items)) or not items[d].alive or (items[d].attr and 16=0) then Exit(K_not_dir);
    if items[d].attr and 5<>0 then Exit(K_write_pro);
    name:=LowerCase(change.NewName);
    i:=Pos('.',name);
    if (name='') or ((i=0) and (Length(name)>8)) or
       ((i>0) and ((i=1) or (i>9) or (Length(name)-i>3) or (i=Length(name)))) then Exit(K_bad_name);
    for k:=1 to Length(name) do if (k<>i) and not (name[k] in ['a'..'z','0'..'9','_','-','$','~']) then Exit(K_bad_name);
    for k:=3 to High(items) do if items[k].alive and (items[k].parent=d) and
      (items[k].name=name) then Exit(K_duplicate);
    if change.Kind in [ckRename,ckMove] then begin
      k:=d;
      while k<>0 do begin
        if k=id then Exit(K_bad_parm);
        k:=items[k].parent
      end;
      if d<>items[id].parent then begin
        p:=vacancy(d); old:=items[id].slot;
        Move(data[old],data[p],32); data[old]:=$E5;
        items[id].slot:=p;
        if items[id].attr and 16<>0 then begin
          k:=cluster(items[id].first)+32;
          fatCheck((data[k]=46) and (data[k+1]=46) and (data[k+11] and 16<>0));
          putWord(k+26,items[d].first)
        end
      end
    end else begin
      if change.Kind=ckCopy then b:=contents(id);
      id:=Length(items); SetLength(items,id+1);
      p:=vacancy(d); FillChar(data[p],32,0);
      items[id].alive:=True; items[id].slot:=p;
      items[id].attr:=32 or (Ord(change.Hidden) shl 1);
      case change.Kind of
        ckMkdir: begin
          items[id].attr:=16; resize(id,unitSize); p:=cluster(items[id].first);
          dot(p,id,False); dot(p+32,d,True)
        end;
        ckCopy: store(id,b,Length(b));
        ckCreate: store(id,change.Data,change.DataSize)
      end
    end;
    items[id].name:=name; items[id].parent:=d
  end else if change.Kind=ckRemove then begin
    for k:=3 to High(items) do if items[k].alive and (items[k].parent=id) then Exit(K_busy);
    resize(id,0); items[id].alive:=False; data[items[id].slot]:=$E5;
    Exit(K_ok)
  end else begin
    if items[id].attr and 16<>0 then Exit(K_is_dir);
    p:=change.Position;
    if (p<0) or (p>MaxFileBytes) then Exit(K_too_large);
    case change.Kind of
      ckInstall,ckRewrite: store(id,change.Data,change.DataSize);
      ckPatch,ckSetEOF,ckCut: begin
        b:=contents(id);
        if change.Kind=ckPatch then begin
          if Length(change.Data)>MaxFileBytes-p then Exit(K_too_large);
          if Length(b)<p+Length(change.Data) then SetLength(b,p+Length(change.Data));
          if Length(change.Data)>0 then Move(change.Data[0],b[p],Length(change.Data))
        end else if (change.Kind=ckSetEOF) or (p<Length(b)) then SetLength(b,p);
        store(id,b,Length(b))
      end;
      ckExtend: if p>items[id].size then resize(id,p);
      else Exit(K_inv_op)
    end
  end;
  entry(id);
  Result:=K_ok
end;

function TFatImage.apply(const change: TFileChange): Cardinal;
var original: TBytes; backup: TFatItems;
begin
  { Do not expose half-updated mirrors or directory entries on a failed write. }
  original:=data; backup:=Copy(items);
  data:=Copy(original);
  hint:=2;
  Result:=K_io_error;
  try
    Result:=edit(change);
    if Result=K_ok then Move(data[0],original[0],Length(data))
  finally
    if Result<>K_ok then items:=backup;
    data:=original
  end
end;

constructor TExcDisk.CreateFat(const bytes: TBytes; writable: Boolean);
begin
  inherited Create;
  FOpen:=TOpenInodes.Create;
  FFat:=TFatImage.Create(bytes,writable);
  FInodes:=High(Cardinal);
  if TFatImage(FFat).eoc=$FFF then FLabel:='FAT12' else FLabel:='FAT16'
end;

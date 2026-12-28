program TestOSFiles;
{$mode objfpc}{$H+}{$C+}
uses cthreads, cwstring, SysUtils, Classes, osBlockDevice, ExDefRequest, ExFileTypes, osInodes, ExXDDriver, ExWordArena, ExDefErrors,
     osKernel, osLoader, osFileLookup, osFileSystem, osFiles;

type
  TMemoryDevice = class(TInterfacedObject,IBlockDevice)
    bytes: TBytes;
    failWrite: Boolean;
    writes,reservations: Integer;
    mounting: TFiles;
    nestedFlush: IExVolume;
    nestedResult: Cardinal;
    function GetSize: Int64;
    procedure ReadAt(offset: Int64; var buf; count: Integer);
    procedure Reserve(page: Cardinal; const original: TBytes);
    procedure WriteSectors(page: Cardinal; first,count: Integer; const buf);
    procedure Replace(const image: TBytes);
    procedure SaveNew(const path: string);
  end;

  TFailVolume = class(TExcVolume)
    failDiscard: Boolean;
    function Apply(var change: TFileChange): Cardinal; override;
  end;

  TProbe = class
    disks: TExcVolume;
    medium: TBytes;
    calls: string;
    badSpec,failRead,failWrite,failStop,writeProtected: Boolean;
    splitIO,autoBoot: Boolean;
    flushService: TFiles;
    flushHandle: TFile;
    flushWorker: process;
    flushStarted,flushDone: Boolean;
    ttyCalls,logA,logB: RawByteString;
    stale: TFile;
    stopped: signal_rec;
    rejectedReads,rejectedWrites: Integer;
    k: TKernel;
    fs: TFiles;
    root,dir,f,other,dev: TFile;
    buf: ADDRESS;
    expected,trace: string;
    function testMount(const path,device,info: string; ro: Boolean; out lab: string): Cardinal;
    function testUnmount(const path: string; flush: Integer): Cardinal;
    function testFormat(const device,labelText: string; const bads: array of Integer): Cardinal;
    function testOpen(const key: TFileKey; out h: TExHandle): Cardinal;
    procedure registrationTest;
    procedure diskIO(var r: T_REQUEST; var data: array of Byte);
    procedure driverTest;
    procedure bootTest;
    procedure concurrentFlush;
    procedure stackLimit;
    procedure test;
    procedure readTest;
    procedure dirTest;
    procedure handleTest;
    procedure closeTest;
    procedure badCloseTest;
    procedure inodeTest;
    procedure writeTest;
    procedure vmTest;
    procedure edgeTest;
    procedure blockTest;
    procedure loadTest;
    procedure heldAtClose;
    procedure waitingAtClose;
    procedure holder;
    procedure contender;
    procedure io(var r: TXDRequest; var data: array of Byte);
    procedure devices;
    procedure nestedMount;
    procedure wideMount;
    procedure run;
  end;

procedure check(code: Cardinal; const op: string);
begin
  if code<>K_ok then raise Exception.CreateFmt('%s failed %x',[op,code]);
end;

procedure TProbe.heldAtClose;
begin
  check(fs.usrlock(f,0),'lock from other process');
  check(fs.usrlock(dir,0),'nested directory lock');
  k.wait(stopped);
  fs.usrunlock(dir);
  Assert(k.active.mutex=nil);
end;

procedure TProbe.waitingAtClose;
begin
  Assert(fs.usrlock(f,500)=K_bad_desc);
  Assert(k.active.mutex=nil);
end;

procedure TProbe.holder;
begin
  check(fs.usrlock(f,0),'lock');
  k.delay(3);
  fs.usrunlock(f);
end;

procedure TProbe.contender;
begin
  Assert(fs.usrlock(other,1)=K_time_out);
  try
    fs.usrunlock(other);
    Assert(False,'foreign unlock accepted');
  except on EInvalidOp do ; end;
  check(fs.usrlock(other,5),'handoff');
  fs.usrunlock(other);
end;

procedure TProbe.stackLimit;
begin
  k.active.pp.H := k.active.pp.S+128;
  Assert(fs.flush(0)=K_bad_desc);
  Dec(k.active.pp.H);
  fs.flush(0);
end;

procedure TProbe.concurrentFlush;
begin
  k.active.pp.M := $A55A0003;
  flushStarted := True;
  check(flushService.flush(flushHandle),'flush behind active write');
  Assert(k.active.pp.M=$A55A0003);
  flushDone := True;
end;

procedure TProbe.readTest;
var size: Cardinal; sz,i: Integer; data: ADDRESS; entry: dnode; found: Boolean;
    a,b: process; fh: FHANDLE;
  procedure probe(pos,n: Integer);
  var code: Cardinal; raw: array[0..15] of Byte;
  begin
    FillChar(raw,SizeOf(raw),0);
    k.memory.WriteBytes(buf,0,raw,16);
    code := fs.read(f,pos,buf,2,n);
    k.memory.ReadBytes(buf,0,raw,16);
    Assert((raw[1]=0) and (raw[10]=0));
    trace := trace+Format('%d %d %d',[code,n,raw[2]])+#10;
  end;
begin
  Assert((SizeOf(dnode)=64) and (SizeOf(fh)=32));
  check(fs.read_dir(dir,data,sz),'read_dir');
  found := False;
  for i:=0 to sz-1 do begin
    k.memory.ReadBytes(data,i*64,entry,64);
    if (entry.kind and d_file<>0) and (entry.name='LoadCount.m') then found := True;
  end;
  Assert(found);
  k.memory.DEALLOCATE(k.self_task.area,data,sz*16);
  check(fs.open(dir,f,'LoadCount.m',nocash),'open');
  Assert(fs.state(f) and nocash<>0);
  fs.getattr(f,a_eof,size);
  probe(0,8); probe(size-2,8); probe(size,8);
  probe(size+1,8); probe(size+1,0); probe(-1,8); probe(0,-1);
  Assert(trace=expected);
  fs.getfhandle(f,fh);
  check(fs.openfh(other,fh),'openfh');
  check(k.make_process(a,@holder,512),'holder');
  check(k.make_process(b,@contender,512),'contender');
  a.halt := nil; b.halt := nil;
  k.start(a); k.start(b);
  while (a.status<>_aborted) or (b.status<>_aborted) do k.delay(1);
  Assert((a.pp.T=$47) and (b.pp.T=$47));
  check(k.rem_process(a),'remove holder');
  check(k.rem_process(b),'remove contender');
  check(k.make_process(a,@stackLimit,512),'stack boundary');
  a.halt := nil;
  k.start(a);
  while a.status<>_aborted do k.delay(1);
  Assert(a.pp.T=K_pstk_overflow);
  check(k.rem_process(a),'remove stack probe');
  WriteLn('osFiles: mutex owner and Kronos stack trap OK');
  check(fs.close(other),'close key');
  check(fs.reopen(f),'reopen');
  check(fs.close(f),'first close');
  check(fs.usrlock(f,0),'lock before final close');
  check(fs.usrlock(f,0),'recursive lock before final close');
  check(fs.close(f),'last close');
  Assert(k.active.mutex=nil);
  Assert(fs.close(f)=K_bad_desc);
  check(fs.open(dir,f,'LoadCount.m',0),'reopen lock test');
  k.ini_signal(stopped,0,0);
  check(k.make_process(a,@heldAtClose,512),'foreign owner');
  check(k.make_process(b,@waitingAtClose,512),'queued waiter');
  a.halt := nil; b.halt := nil;
  k.start(a); k.delay(1);
  Assert(a.status=_wait);
  k.start(b); k.delay(1);
  Assert(b.status=_wait);
  check(fs.close(f),'final close with owner and waiter');
  k.send(stopped);
  while (a.status<>_aborted) or (b.status<>_aborted) do k.delay(1);
  Assert((a.pp.T=K_halt) and (b.pp.T=K_halt));
  check(k.rem_process(a),'release foreign owner');
  check(k.rem_process(b),'release queued waiter');
  WriteLn('osFiles: final close retires nested mutex and cancels timed waiter OK');
  WriteLn('osFiles: 7/7 VM reads, raw directory, file handles and kernel locks OK');
end;

procedure TProbe.loadTest;
var loader: TLoader; lookup: TFileLookup; bin,systemDir: TFile; t: task_ptr; c,g: ADDRESS;
    msg: string; image: UNPACKED;
begin
  check(fs.open(root,bin,'bin',0),'bin');
  check(fs.open(root,systemDir,'sys',0),'sys');
  loader := TLoader.Create(k);
  lookup := TFileLookup.Create(k,fs,[bin,systemDir]);
  try
    check(k.create_task(t,k.self_task),'create child');
    if loader.load(t,'StdIO',@lookup.lookup,msg)<>ok then
      raise Exception.Create('XD load failed: '+msg);
    loader.lookupModule(t,'osFileSystem',c,g);
    Assert((c<>0) and (g<>0));
    loader.unpack(g,image); Assert(Length(image.cmds)>4096);
    k.send(t.inp[sig_kill]^);
    k.close(t);
  finally
    lookup.Free; loader.Free; check(fs.close(bin),'bin close'); check(fs.close(systemDir),'sys close');
  end;
  WriteLn('osLoader: linked StdIO directly from XD1 via osFiles OK');
end;

procedure TProbe.blockTest;
var h: TFile; ref: TextFile; base,available,n,used,holeLen,wantLen,i: Integer;
    holeCode,wantCode: Cardinal; bytes: array[0..3] of AnsiChar;
    before: QWord;
  procedure put(pos,count: Integer);
  begin
    bytes := 'abc';
    k.memory.WriteBytes(buf,2,bytes,3);
    n := count;
    check(fs.write(h,pos,buf,2,n),'put');
    Assert(n=count);
  end;
  procedure verify(pos: Integer);
  begin
    n := 3;
    check(fs.read(h,pos,buf,1,n),'verify');
    FillChar(bytes,SizeOf(bytes),0);
    k.memory.ReadBytes(buf,1,bytes,n);
    Assert((n=3) and (bytes='abc'));
  end;
  procedure probe(step: Integer);
  var mode,eof: Cardinal; used,i,m,n,delta: Integer;
  begin
    fs.getattr(h,a_mode,mode); fs.getattr(h,a_eof,eof);
    check(fs.du(dir,available,used),'usage');
    ReadLn(ref,i,m,n,delta);
    Assert((i=step) and (m=Ord(mode and 4<>0)) and (n=eof) and (used-base=delta));
  end;
begin
  AssignFile(ref,'tests/blocks.ref'); Reset(ref);
  try
    check(fs.create_file(dir,h,0,0),'empty file');
    check(fs.du(dir,available,base),'initial usage');
    probe(0);
    check(fs.extend(h,7*4096),'extend to 7'); probe(1);
    check(fs.extend(h,8*4096),'extend to 8'); probe(2);
    check(fs.extend(h,9*4096),'extend to 9'); probe(3);
    check(fs.cut(h,8*4096),'cut to 8'); probe(4);
    check(fs.cut(h,7*4096),'cut to 7'); probe(5);
    check(fs.cut(h,0),'cut to 0'); probe(6);
    put(7*4096+3,1); probe(7);
    holeLen := 1; holeCode := fs.read(h,0,buf,0,holeLen);
    put(8*4096-1,3); probe(8);
    put(1024*4096+1,1); probe(9);
    put(1024*4096-1,3); probe(10);
    put(0,1); probe(11);
    ReadLn(ref,wantCode,wantLen);
    Assert((holeCode=wantCode) and (holeLen=wantLen) and EOF(ref));
    verify(8*4096-1);
    verify(1024*4096-1);
    n := 3;
    Assert(fs.write(h,MaxFileBytes-1,buf,1,n)=K_too_large);
    Assert(n=1);
    n := 1;
    check(fs.read(h,MaxFileBytes-1,buf,0,n),'read final legal byte');
    k.memory.ReadBytes(buf,0,bytes,1);
    Assert((n=1) and (bytes[0]='a'));
    check(fs.cut(h,8*4096),'cut sparse second page');
    check(fs.du(dir,available,used),'after sparse cut');
    Assert(used-base=8192);
    check(fs.cut(h,0),'release sparse file');
    check(fs.du(dir,available,used),'after sparse release');
    Assert(used=base);
    check(fs.extend(h,128*4096),'reserve 512 KiB');
    check(fs.setattr(h,a_eof,128*4096),'dense EOF');
    put(32*4096+510,3);
    { Evict the target block from the 16-slot cache. }
    for i:=40 to 60 do begin
      n := 1;
      check(fs.read(h,i*4096,buf,0,n),'evict patch target');
    end;
    before := disks.DiskStats.SectorsRead;
    put(32*4096+511,1);
    Assert((disks.DiskStats.SectorsRead>before) and (disks.DiskStats.SectorsRead-before<=32));
    WriteLn('XD: one-byte patch in 512 KiB file read ',disks.DiskStats.SectorsRead-before,' sectors');
    n := 3;
    check(fs.read(h,32*4096+510,buf,0,n),'read patched sector boundary');
    k.memory.ReadBytes(buf,0,bytes,n);
    Assert((n=3) and (bytes='aac'));
    check(fs.cut(h,0),'release dense blocks');
    check(fs.du(dir,available,used),'capacity before filling disk');
    { The disposable volume holds fewer than 1024 data blocks. Reserve
      all but one for data and let the first index consume the last. }
    Assert((available div 4096>8) and (available div 4096<1024));
    i := available-4096;
    check(fs.extend(h,i),'fill disk');
    check(fs.du(dir,available,used),'full volume');
    Assert(available=0);
    bytes := 'xyz';
    k.memory.WriteBytes(buf,0,bytes,3);
    n := 3;
    Assert(fs.write(h,i-1,buf,0,n)=K_no_space);
    Assert(n=1);
    n := 3;
    check(fs.read(h,i-1,buf,0,n),'committed prefix on full disk');
    k.memory.ReadBytes(buf,0,bytes,1);
    Assert((n=1) and (bytes[0]='x'));
    check(fs.close(h),'close patched file');
    check(fs.du(dir,available,used),'release after partial write');
    Assert(used=base);
    WriteLn('osFileSystem: partial writes at file limit and full volume OK');
  finally CloseFile(ref) end;
  WriteLn('osFileSystem: 12/12 VM block layout and disk usage states OK');
end;

procedure TProbe.vmTest;
var ref: TextFile; name: array[0..31] of AnsiChar; d,h,g: TFile;
    base,used,n: Integer; v: Cardinal; raw: array[0..31] of Byte;
  procedure sample(actual: Cardinal);
  var value: Cardinal;
  begin
    ReadLn(ref,value);
    if value<>actual then raise Exception.CreateFmt('VM expected %d, got %d',[value,actual]);
  end;
begin
  AssignFile(ref,'tests/fs.ref'); Reset(ref);
  try
    sample(copy_fname(name,'..'));
    sample(copy_fname(name,'bad/name'));
    sample(fs.open(root,d,'usr1',0));
    sample(fs.create_file(d,h,0,0));
    name := '___Kronos'; n := 6;
    k.memory.WriteBytes(buf,0,name,32);
    sample(fs.write(h,4094,buf,3,n)); sample(n);
    fs.getattr(h,a_eof,v); sample(v);
    sample(fs.link(d,h,'probe',False));
    sample(fs.flush(h));
    sample(fs.extend(h,12288)); sample(fs.cut(h,4100));
    fs.getattr(h,a_eof,v); sample(v);
    sample(fs.close(h)); sample(fs.open(d,h,'probe',0));
    n := 10; sample(fs.read(h,4090,buf,1,n));
    k.memory.ReadBytes(buf,0,raw,32);
    sample(n); sample(raw[5]); sample(raw[10]);
    sample(fs.close(h)); sample(fs.unlink(d,'probe'));
    check(fs.du(d,n,base),'baseline');
    check(fs.create_file(d,h,0,0),'anonymous inode');
    sample(fs.link(d,h,'inode1',False));
    sample(fs.open(d,g,'inode1',0));
    raw[0] := 65; n := 1;
    k.memory.WriteBytes(buf,0,raw,1);
    sample(fs.write(h,0,buf,0,n));
    fs.getattr(g,a_eof,v); sample(v);
    sample(fs.unlink(d,'inode1'));
    fs.getattr(g,a_links,v); sample(v);
    sample(fs.close(h));
    check(fs.du(d,n,used),'still held'); sample(used-base);
    raw[0] := 66; n := 1;
    k.memory.WriteBytes(buf,0,raw,1);
    sample(fs.read(g,0,buf,0,n));
    k.memory.ReadBytes(buf,0,raw,1); sample(raw[0]);
    sample(fs.close(g));
    check(fs.du(d,n,used),'last close'); sample(used-base);
    sample(fs.close(d));
    Assert(EOF(ref));
  finally CloseFile(ref) end;
  WriteLn('osFiles: 33/33 VM filesystem values OK');
end;

procedure TProbe.dirTest;
var x,y,a,b,h: TFile; ref: TextFile; p: ADDRESS; count,i,j: Integer;
    value,expectedParent: Cardinal; childKey: FHANDLE; row: dnode; name: RawByteString;

  procedure slots;
  var size,first,last,kind,next: Integer;
  begin
    ReadLn(ref,size,first,last,kind,next);
    check(fs.read_dir(x,p,count),'raw directory');
    Assert((count=size) and (count>=5));
    k.memory.ReadBytes(p,3*64,row,64);
    Assert((Ord(row.name[0])=first) and (Ord(row.name[31])=last) and (row.kind=kind));
    k.memory.ReadBytes(p,4*64,row,64);
    Assert(Ord(row.name[0])=next);
    k.memory.DEALLOCATE(k.self_task.area,p,count*16);
  end;

begin
  check(fs.make_dir(x,dir),'make parent');
  check(fs.link(dir,x,'testdir',False),'link parent');
  check(fs.make_dir(y,x),'anonymous child');
  Assert(fs.link(dir,y,'wrong-parent',False)=K_bad_parm);
  check(fs.close(y),'discard anonymous child');
  check(fs.create_file(x,a,0,0),'first inode');
  check(fs.create_file(x,b,0,0),'second inode');
  AssignFile(ref,'tests/dirs.ref'); Reset(ref);
  try
    check(fs.link(x,a,'a',False),'insert a');
    check(fs.link(x,a,'b',True),'insert b'); slots;
    Assert(fs.unlink(dir,'testdir')=K_is_dir);
  Assert(fs.link(dir,b,'testdir',False)=K_is_dir);
  check(fs.unlink(x,'a'),'delete a'); slots;
    check(fs.link(x,b,'A?',False),'reuse slot'); slots;
    check(fs.link(x,b,'b',False),'replace b');
    ReadLn(ref,i,j); Assert(EOF(ref));
    fs.getattr(a,a_links,value); Assert(value=i);
    fs.getattr(b,a_links,value); Assert(value=j);
  finally CloseFile(ref) end;
  check(fs.link(x,b,'b',True),'repeat same link');
  fs.getattr(b,a_links,value); Assert(value=j);
  check(fs.close(a),'close replaced');
  check(fs.close(b),'close replacement');
  check(fs.unlink(x,'b'),'delete b');
  check(fs.unlink(x,'A?'),'delete A?');
  check(fs.make_dir(y,dir),'make child');
  check(fs.link(dir,y,'child',False),'link child');
  Assert(fs.move_dir(dir,'child',y,'loop',False)=K_bad_parm);
  fs.getfhandle(y,childKey);
  check(fs.close(y),'close child');
  check(fs.move_dir(dir,'child',x,'moved',True),'move between parents');
  check(fs.openfh(y,childKey),'open moved by key');
  check(fs.create_file(y,h,0,0),'create below moved directory');
  check(fs.link(y,h,'inside',False),'link below moved directory');
  check(fs.close(h),'close inside');
  check(fs.unlink(y,'inside'),'unlink inside');
  Assert(fs.state(y) and hidden<>0);
  check(fs.open(y,h,'..',0),'parent of moved');
  fs.getattr(x,a_inode,expectedParent); fs.getattr(h,a_inode,value); Assert(value=expectedParent);
  check(fs.read_dir(y,p,count),'raw parent');
  k.memory.ReadBytes(p,0,row,64);
  Assert((row.name='..') and (row.inod=expectedParent));
  k.memory.DEALLOCATE(k.self_task.area,p,count*16);
  check(fs.close(h),'close parent');
  check(fs.close(y),'close moved');
  check(fs.unlink(x,'moved'),'remove moved');
  check(fs.create_file(x,a,0,0),'many names');
  for i:=0 to 69 do begin
    name := 'key'+IntToStr(i);
    check(fs.link(x,a,name,False),'grow directory');
  end;
  fs.getattr(x,a_eof,value); Assert(value>4096);
  for i:=0 to 69 do begin
    name := 'key'+IntToStr(i);
    check(fs.open(x,h,name,0),'probe across holes');
    check(fs.close(h),'close name');
    check(fs.unlink(x,name),'remove name');
  end;
  fs.getattr(x,a_eof,value); Assert(value=64);
  check(fs.close(a),'close many names');
  check(fs.close(x),'close testdir');
  check(fs.unlink(dir,'testdir'),'remove testdir');
  WriteLn('osFileSystem: VM directory slots and link counts, move, cycle guard and 70 names OK');
end;

function TFailVolume.Apply(var change: TFileChange): Cardinal;
begin
  if failDiscard and (change.Kind=ckDiscard) then Exit(K_io_error);
  Result := inherited Apply(change);
end;

procedure TProbe.badCloseTest;
var service: TFiles; device,mounted,h,home: TFile; lab: string; saved: Integer;
    procedure attach(byHandle: Boolean);
    begin
      check(service.open_dev(device,'fault',0),'fault device');
      if byHandle then
        check(service.mount0(mounted,device,home,'EXC','usr1',lab,False),'fault mount0')
      else begin
        check(service.mount(home,'usr1',device,'EXC','',lab,False),'fault mount');
        check(service.open(home,mounted,'usr1',0),'fault root');
      end;
      check(service.close(device),'release fault port');
      check(service.create_file(mounted,h,0,0),'fault anonymous');
      failWrite := True;
      try Assert(service.close(h)=K_io_error)
      finally failWrite := False end;
      Assert(service.state(h) and badFile<>0);
      if not byHandle then check(service.close(mounted),'release fault root');
    end;
begin
  saved := k.parameters.Count;
  k.parameters.Add('$CASH SYNC');
  autoBoot := True; writeProtected := False;
  try
    service := TFiles.Create(k,TExcVolume.Create(ParamStr(1)));
    try
      home := service.root;
      check(service.define_disk_driver('fault','',27,@diskIO),'fault injection driver');
      attach(False);
      Assert(service.unmount(home,'usr1',0)=K_busy);
      Assert(service.state(h) and badFile<>0);
      Assert(service.unmount(home,'usr1',1)=K_busy);
      Assert(service.close(h)=K_bad_desc);
      check(service.unmount(home,'usr1',0),'retry after named cleanup');
      attach(True);
      Assert(service.unmount0(mounted,0)=K_busy);
      Assert(service.isdir(mounted));
      check(service.unmount0(mounted,1),'forced root cleanup');
      Assert(service.close(h)=K_bad_desc);
      attach(False);
      check(service.unmount(home,'usr1',2),'forced named cleanup');
      Assert(service.close(h)=K_bad_desc);
      check(service.open_dev(device,'fault',0),'open for teardown');
      check(service.mount0(mounted,device,home,'EXC','usr1',lab,False),'leave mounted');
      check(service.close(device),'release for teardown');
      calls := '';
    finally service.Free end;
    Assert((calls<>'') and (calls[Length(calls)]='U'));
  finally
    autoBoot := False;
    k.parameters.Delete(saved);
  end;
  WriteLn('osFileSystem: failed last close and EXC unmount modes OK');
end;

procedure TProbe.closeTest;
var disk: TFailVolume; service: TFiles; h,again: TFile; key: FHANDLE;
    hold: IExVolume;
begin
  disk := TFailVolume.Create(ParamStr(2),True);
  hold := disk;
  service := TFiles.Create(k,hold);
  try
    check(service.create_file(service.root,h,0,0),'anonymous for retry');
    service.getfhandle(h,key);
    disk.failDiscard := True;
    check(service.reopen(h),'hold anonymous');
    check(service.close(h),'non-final close');
    Assert(service.close(h)=K_io_error);
    check(service.openfh(again,key),'still live after failed discard');
    Assert(again=h);
    check(service.close(again),'close shared reference');
    disk.failDiscard := False;
    check(service.close(h),'retry final discard');
    Assert(service.close(h)=K_bad_desc);
    Assert(service.openfh(again,key)=K_no_entry);
    check(service.create_file(service.root,h,0,0),'anonymous for teardown');
    check(service.reopen(h),'leave two references at teardown');
    disk.failDiscard := True;
  finally service.Free end;
  WriteLn('osFileSystem: final close retry and forced teardown OK');
end;

procedure TProbe.handleTest;
var key,bad: FHANDLE; a,h: TFile; v: Cardinal; ref: TextFile; before: QWord;
  procedure sample(code: Cardinal);
  var wanted: LongInt;
  begin
    ReadLn(ref,wanted);
    Assert(LongInt(code)=wanted);
  end;
  procedure reject(const invalid: FHANDLE);
  begin
    Assert(fs.openfh(h,invalid)=K_no_entry);
    Assert(h=0);
  end;
begin
  AssignFile(ref,'tests/handles.ref'); Reset(ref);
  try
    check(fs.create_file(dir,a,0,0),'create by key');
    check(fs.link(dir,a,'bykey',False),'publish by key');
    fs.getfhandle(a,key);
    sample(fs.openfh(h,key));
    Assert(h=a);
    check(fs.reopen(a),'reopen shared key');
    check(fs.close(a),'drop shared key reference');
    check(fs.close(h),'close shared key');
    check(fs.close(a),'close original');
    bad := key; bad.key.Device := -1; reject(bad);
    bad.key.Device := High(Integer); reject(bad);
    bad := key; bad.key.Inode := High(Cardinal); reject(bad);
    bad := key; bad.key.Driver := 'BAD'; reject(bad);
    bad := key; bad.key.InodeGeneration := not key.key.InodeGeneration; reject(bad);
    before := disks.DiskStats.CachedReads;
    sample(fs.openfh(a,key));
    { Lookup and pin each read the bitmap and inode, at most 8 sectors per page. }
    Assert(disks.DiskStats.CachedReads-before<=32);
    fs.getattr(a,a_links,v); sample(v);
    check(fs.unlink(dir,'bykey'),'unlink by key');
    sample(fs.openfh(h,key));
    Assert(h=a);
    fs.getattr(h,a_links,v); sample(v);
    check(fs.close(h),'close unlinked key');
    check(fs.close(a),'release unlinked key');
    reject(key);
    bad := key; bad.fsys := 'BAD';
    sample(fs.openfh(h,bad));
    Assert(EOF(ref));
  finally CloseFile(ref) end;
  WriteLn('osFileSystem: 6/6 VM handle results, direct inode and invalid keys OK');
end;

procedure TProbe.inodeTest;
var a,b,c: TFile; oldKey,newKey: FHANDLE; value: Cardinal; stats: QWord;
begin
  Assert(SizeOf(TInode)=64);
  check(fs.create_file(dir,a,0,0),'create shared inode');
  check(fs.link(dir,a,'first',False),'first name');
  check(fs.link(dir,a,'second',True),'second name');
  check(fs.open(dir,b,'second',0),'open other name');
  Assert((a=b) and (fs.state(a) and hidden<>0));
  fs.getfhandle(a,oldKey);
  check(fs.setattr(a,a_pro,$FA0),'shared rights');
  stats := disks.DiskStats.CachedReads;
  fs.getattr(b,a_pro,value); Assert(value=$FA0);
  fs.getattr(b,a_links,value); Assert(value=2);
  Assert(disks.DiskStats.CachedReads=stats);
  check(fs.unlink(dir,'first'),'remove one name');
  fs.getattr(a,a_links,value); Assert(value=1);
  check(fs.unlink(dir,'second'),'remove last name');
  Assert(fs.open(dir,c,'second',0)=K_no_entry);
  check(fs.close(a),'close first descriptor');
  check(fs.link(dir,b,'again',False),'publish again');
  Assert(fs.state(b) and hidden<>0);
  check(fs.close(b),'close remaining descriptor');
  check(fs.open(dir,c,'again',0),'reopen relinked');
  fs.getattr(c,a_links,value); Assert(value=1);
  check(fs.close(c),'close relinked');
  check(fs.unlink(dir,'again'),'release inode');
  check(fs.create_file(dir,a,0,0),'reuse inode');
  fs.getfhandle(a,newKey);
  Assert((oldKey.key.Inode=newKey.key.Inode) and
         (oldKey.key.InodeGeneration<>newKey.key.InodeGeneration));
  Assert(fs.openfh(c,oldKey)=K_no_entry);
  check(fs.close(a),'close reused inode');
  WriteLn('osFileSystem: shared inode, hard links, relink and stale generation OK');
end;

procedure TProbe.writeTest;
var n,avail,used,freeBefore,usedBefore: Integer; value: Cardinal; s: string; d,blocker: TFile;
begin
  check(fs.du(dir,avail,used),'du'); Assert((avail>0) and (used>0));
  check(fs.create_file(dir,f,0,0),'anonymous');
  check(fs.setattr(f,a_pro,$FA0),'protection');
  check(fs.create_file(dir,blocker,4096,0),'occupy first free block');
  s := 'Kronos'; n := Length(s);
  k.memory.WriteBytes(buf,3,s[1],n);
  check(fs.write(f,4094,buf,3,n),'cross-block write');
  check(fs.link(dir,f,'probe',False),'publish');
  n := disks.DiskStats.SectorsWritten;
  check(fs.flush(f),'flush');
  Assert(disks.DiskStats.SectorsWritten>n);
  n := disks.DiskStats.SectorsWritten;
  check(fs.flush(f),'flush clean volume');
  Assert(disks.DiskStats.SectorsWritten=n);
  check(fs.close(blocker),'release first block');
  Assert(disks.DiskStats.SectorsWritten=n);
  k.delay(1);
  Assert(disks.DiskStats.SectorsWritten>n);
  n := disks.DiskStats.SectorsWritten;
  check(fs.flush(f),'after background flush');
  Assert(disks.DiskStats.SectorsWritten=n);
  WriteLn('osFileSystem: scheduler drained pending sectors without explicit flush OK');
  check(fs.du(dir,freeBefore,usedBefore),'before failed extend');
  Assert(fs.extend(f,4*1024*1024)=K_no_space);
  check(fs.du(dir,avail,used),'after failed extend');
  Assert((avail=freeBefore) and (used=usedBefore));
  check(fs.extend(f,9*4096),'extend with data');
  check(fs.cut(f,8*4096),'return to direct references');
  check(fs.cut(f,4100),'cut');
  fs.getattr(f,a_eof,value); Assert(value=4100);
  check(fs.close(f),'close published');
  check(fs.open(dir,f,'probe',0),'open published');
  n := 10; check(fs.read(f,4090,buf,1,n),'read back');
  SetLength(s,n); k.memory.ReadBytes(buf,1,s[1],n);
  Assert(s=#0#0#0#0'Kronos');
  check(fs.close(f),'close read');
  check(fs.make_dir(d,dir),'make_dir');
  check(fs.link(dir,d,'before',False),'link directory');
  check(fs.close(d),'close directory');
  check(fs.move_dir(dir,'before',dir,'deleted',False),'move_dir');
  check(fs.unlink(dir,'deleted'),'unlink');
  WriteLn('osFiles: unlinked inode, cross-block write, resize, move and unlink OK');
end;

procedure TProbe.io(var r: TXDRequest; var data: array of Byte);
begin
  if r.Drn in [8,9] then begin
    Assert((r.Op=rqWrite) and (r.Len=Length(data)) and (r.Len>0));
    if r.Drn=8 then begin
      if logA='' then k.vis_area(k.self_task.area);
      SetLength(logA,Length(logA)+r.Len);
      Move(data[0],logA[Length(logA)-r.Len+1],r.Len);
      data[0] := 0;
      r.Res := K_io_error;
    end else begin
      SetLength(logB,Length(logB)+r.Len);
      Move(data[0],logB[Length(logB)-r.Len+1],r.Len);
    end;
    Exit;
  end;
  Assert(r.Drn=7);
  if r.Op=rqReady then begin
    Assert((r.Len=0) and (r.Pos=0) and (r.Ofs=0) and (Length(data)=0));
    ttyCalls := ttyCalls+'?';
  end;
  if r.Op=rqRead then begin
    ttyCalls := ttyCalls+'R';
    Assert(r.Len=3);
    data[0] := 65; r.Len := 1;
  end;
  if r.Op=rqWrite then r.Len := 2;
end;

procedure TProbe.diskIO(var r: T_REQUEST; var data: array of Byte);
var sector: Integer;
begin
  if splitIO then sector := 512 else sector := 4096;
  Assert(r.f_drn=27);
  Assert(r.f_res=K_ok);
  case r.f_op of
    rqGetSpec: begin
      calls := calls+'G';
      r.f_dmode := xdReady;
      if writeProtected then r.f_dmode := r.f_dmode or xdWriteProtected;
      r.f_dsecs := Length(medium) div sector;
      if splitIO then r.f_ssc := 9 else r.f_ssc := 12;
      r.f_secsize := sector;
      if badSpec then r.f_ssc := 13;
    end;
    rqMount: begin
      calls := calls+'M';
      if autoBoot then Assert((r.f_len=0) and (Length(data)=0))
      else begin
        Assert((r.f_len=4) and (Length(data)=4));
        Assert((data[0]=Ord('a')) and (data[2]=Ord('c')) and (data[3]=0));
      end;
    end;
    rqUnmount: begin
      calls := calls+'U';
      if failStop then r.f_res := K_busy;
    end;
    rqRead,rqWrite: begin
      Assert((r.f_len>0) and (Length(data)=r.f_len*sector));
      Assert((r.f_ofs>=0) and (r.f_ofs+r.f_len<=Length(medium) div sector));
      if splitIO and (r.f_len>1) then begin
        if r.f_op=rqRead then Inc(rejectedReads) else Inc(rejectedWrites);
        r.f_res := LongInt(K_io_error);
        Exit;
      end;
      if r.f_op=rqRead then begin
        calls := calls+'R';
        if failRead then begin r.f_res := LongInt(K_io_error); Exit end;
        Move(medium[r.f_ofs*sector],data[0],sector);
      end else begin
        calls := calls+'W';
        if (flushWorker<>nil) and not flushStarted then begin
          k.start(flushWorker);
          k.delay(2);
          Assert(flushStarted and not flushDone and (flushWorker.status=_wait));
          Assert(flushWorker.pp.M=$A55A0000);
        end;
        Assert(not writeProtected);
        if failWrite then begin r.f_res := LongInt(K_io_error); Exit end;
        Move(data[0],medium[r.f_ofs*sector],sector);
      end;
    end;
  else Assert(False,'unexpected disk request') end;
end;

procedure TProbe.bootTest;
var service: TFiles; port,d,h: TFile; n: Integer;
  procedure start;
  begin
    calls := '';
    service := TFiles.Create(k,nil);
    check(service.define_disk_driver('boot','',27,@diskIO),'register boot drive');
    Assert(service.root=0);
  end;
  procedure parameters(const entries: array of string; expectedSlots: Integer; sync: Boolean);
  var startAt,i,words,writes,reads,hits: Integer;
  begin
    autoBoot := True;
    writeProtected := False;
    startAt := k.parameters.Count;
    try
      k.parameters.Add('$ROOT missing');
      k.parameters.Add('$  ROOT   boot extra');
      for i:=0 to High(entries) do k.parameters.Add(entries[i]);
      service := TFiles.Create(k,nil);
      try
        Assert(service.root=0);
        check(service.define_disk_driver('boot','',27,@diskIO),'lazy root driver');
        calls := '';
        d := service.root;
        Assert((d<>0) and (Copy(calls,1,4)='GMGR'));
        Assert(service.root=d);
        service.statistic(words,writes,reads,hits);
        Assert(words=expectedSlots*1024);
        check(service.open(d,h,'startup',0),'configured startup');
        if sync then begin
          check(service.define_driver('SYSLOG0','',9,tty,@io),'disk error logger');
          logB := ''; calls := '';
          k.memory.WriteBytes(buf,0,'SYNC',4);
          n := 4;
          flushService := service; flushHandle := h;
          check(k.make_process(flushWorker,@concurrentFlush,512),'cache waiter');
          flushWorker.halt := nil;
          check(service.write(h,0,buf,0,n),'synchronous write');
          while flushWorker.status<>_aborted do k.delay(1);
          Assert(flushDone and (flushWorker.pp.T=K_halt));
          check(k.rem_process(flushWorker),'remove cache waiter');
          flushService := nil;
          WriteLn('osFileSystem: concurrent flush waited for active block OK');
          Assert((Pos('W',calls)>0) and (logB=''));
          k.memory.WriteBytes(buf,0,'FAIL',4);
          failWrite := True; n := 4;
          try Assert(service.write(h,0,buf,0,n)=K_io_error)
          finally failWrite := False end;
          Assert((Pos('DISK WRITE ERROR "boot"[27] block=',logB)>0) and
                 (Pos('80000001 [sec',logB)>0) and (Pos('err80000001]',logB)>0));
          check(service.flush(h),'retry after disk write error');
        end;
        check(service.close(h),'close configured startup');
      finally service.Free end;
    finally
      while k.parameters.Count>startAt do k.parameters.Delete(k.parameters.Count-1);
      autoBoot := False;
    end;
  end;
begin
  SetLength(medium,4*1024*1024);
  FillChar(medium[0],Length(medium),$A5);
  writeProtected := False;
  start;
  try
    Assert(service.open_root('boot','abc',False)=K_bad_fsys);
    Assert((calls='GMGRU') and (service.root=0));
    check(service.open_dev(port,'boot',0),'open blank device');
    Assert(service.open_root('boot','abc',False)=K_busy);
    check(service.reopen(port),'duplicate device');
    Assert(service.make_fs(port,'EXC','RAM',[])=K_busy);
    check(service.close(port),'release duplicate device');
    calls := '';
    Assert(service.make_fs(port,'EXC','TOO LONG',[])=K_bad_name);
    Assert(calls='');
    writeProtected := True;
    Assert(service.make_fs(port,'EXC','RAM',[])=K_write_pro);
    Assert(calls='G');
    writeProtected := False;
    failWrite := True;
    Assert(service.make_fs(port,'EXC','RAM',[])=K_io_error);
    failWrite := False;
    calls := '';
    check(service.make_fs(port,'EXC','RAM',[21,39]),'format blank driver with bads');
    { 1024 blocks, 1024 inodes, one superblock and one root block. }
    Assert(calls='G'+StringOfChar('W',18));
    Assert((medium[0]=$A5) and (medium[4095]=$A5) and (medium[19*4096]=$A5));
    Assert((medium[4096]=Ord('R')) and (medium[4097]=Ord('A')) and
           (medium[4098]=Ord('M')) and (medium[4099]=0));
    check(service.close(port),'release boot device');
    check(service.open_root('boot','abc',False),'boot formatted device');
    Assert(service.open_root('boot','abc',True)=K_busy);
    d := service.root;
    Assert(service.isdir(d));
    check(service.create_file(d,h,0,0),'create on root');
    check(service.link(d,h,'startup',False),'publish on root');
    k.memory.WriteBytes(buf,0,'BOOT',4);
    n := 4;
    check(service.write(h,0,buf,0,n),'write on root');
    check(service.close(h),'close startup');
  finally service.Free end;
  Assert(calls[Length(calls)]='U');
  writeProtected := True;
  start;
  try
    check(service.open_root('boot','abc',True),'boot read only');
    Assert(Copy(calls,1,4)='GMGR');
    d := service.root;
    check(service.open(d,h,'startup',0),'open after restart');
    n := 4;
    check(service.read(h,0,buf,8,n),'read after restart');
    Assert((n=4) and (k.memory.ReadWord(buf+2)=$544F4F42));
    check(service.close(h),'close after restart');
    Assert(service.create_file(d,h,0,0)=K_write_pro);
  finally service.Free end;
  Assert((Pos('W',calls)=0) and (calls[Length(calls)]='U'));
  badCloseTest;
  parameters([],4,False);
  parameters(['$CASH MEM 2048','$CASH MEM -1','$CASH MEM 4294967295K'],6,False);
  parameters(['$CASH MEM 4K','$CASH 1000H 8K','$CASH 1400H 8K',
              '$CASH 1800H 4K','$CASH MEM 1024','$CASH SYNC'],5,True);
  WriteLn('osFileSystem: lazy ROOT, CASH sizing, overlap, SYNC and write diagnostics OK');
  medium := nil;
  WriteLn('osFileSystem: blank disk, driver make_fs, root boot and read-only restart OK');
end;

procedure TProbe.driverTest;
var h,d,a: TFile; input: TFileStream; lab: string; r: TXDRequest;
    data: TBytes; n,words,writes,reads,hits,w0,r0,h0: Integer;
  function attach(ro: Boolean): Cardinal;
  begin
    calls := '';
    Result := fs.mount(root,'usr1',h,'EXC','abc',lab,ro);
  end;
begin
  input := TFileStream.Create(ParamStr(2),fmOpenRead or fmShareDenyWrite);
  try
    SetLength(medium,input.Size);
    input.ReadBuffer(medium[0],input.Size);
  finally input.Free end;
  check(fs.define_disk_driver('ramdisk','',27,@diskIO),'register ramdisk');
  check(fs.open_dev(h,'ramdisk',0),'open ramdisk');
  badSpec := True;
  Assert(attach(False)=K_bad_parm);
  Assert(calls='G');
  badSpec := False;
  writeProtected := True;
  Assert(attach(False)=K_write_pro);
  Assert(calls='GMGU');
  writeProtected := False;
  failRead := True;
  Assert(attach(False)=K_io_error);
  Assert(calls='GMGRRU');
  failRead := False;
  check(attach(False),'mount ramdisk');
  Assert((lab='probe') and (Copy(calls,1,4)='GMGR'));
  r := Default(TXDRequest);
  r.Op := rqRead;
  data := nil;
  Assert(fs.doio(h,r,data)=K_busy);
  check(fs.close(h),'close mounted ramdisk port');
  check(fs.open(root,d,'usr1',0),'ramdisk root');
  check(fs.create_file(d,a,0,0),'create via driver');
  check(fs.link(d,a,'ramfile',False),'link via driver');
  k.memory.WriteBytes(buf,0,'Kronos',6);
  n := 6;
  check(fs.write(a,510,buf,0,n),'write via driver');
  check(fs.close(a),'close ramfile');
  check(fs.close(d),'close ramdisk root');
  failWrite := True;
  Assert(fs.remove_driver('ramdisk')=K_io_error);
  Assert(fs.unmount(root,'usr1',0)=K_io_error);
  Assert(calls[Length(calls)]='W');
  failWrite := False;
  failStop := True;
  check(fs.unmount(root,'usr1',0),'ignore UNMOUNT notification status');
  Assert((Pos('W',calls)>0) and (calls[Length(calls)]='U'));
  failStop := False;
  Assert(fs.unmount(root,'usr1',0)=K_no_entry);
  check(fs.open_dev(h,'ramdisk',0),'reopen ramdisk');
  writeProtected := True;
  fs.statistic(words,w0,r0,h0);
  Assert(words=4096);
  check(attach(True),'remount write protected');
  check(fs.close(h),'close ramdisk device');
  check(fs.open(root,d,'usr1',0),'reopen ramdisk root');
  check(fs.open(d,a,'ramfile',0),'reopen ramfile');
  check(fs.read(a,510,buf,12,n),'read via driver');
  Assert((n=6) and (k.memory.ReadWord(buf+3)=$6E6F724B));
  fs.statistic(words,writes,reads,hits);
  Assert((words=4096) and (writes=w0) and (reads>r0));
  r0 := reads; h0 := hits;
  n := 6;
  check(fs.read(a,510,buf,12,n),'repeat cached 4K read');
  fs.statistic(words,writes,reads,hits);
  Assert((reads=r0) and (hits>h0));
  check(fs.close(a),'close ramfile after remount');
  check(fs.close(d),'close remounted root');
  check(fs.unmount(root,'usr1',0),'unmount protected disk');
  fs.statistic(words,w0,r0,h0);
  Assert((words=4096) and (writes=w0) and (r0>=reads) and (h0>=hits));
  WriteLn('osFiles: service statistics survive unmount OK');
  Assert(Pos('W',calls)=0);
  { Fail two consecutive drains, then recover without a new edit. }
  splitIO := True; writeProtected := False;
  check(fs.open_dev(h,'ramdisk',0),'open sector driver');
  check(attach(False),'mount sector driver');
  check(fs.close(h),'close sector port');
  check(fs.open(root,d,'usr1',0),'sector root');
  check(fs.open(d,a,'ramfile',0),'sector file');
  k.memory.WriteBytes(buf,0,'ABCDEF',6);
  n := 6;
  check(fs.write(a,510,buf,0,n),'cross sector update');
  failWrite := True; calls := '';
  k.delay(2);
  Assert(Pos('W',calls)>0);
  calls := '';
  k.delay(201);
  Assert(Pos('W',calls)>0);
  failWrite := False; calls := '';
  k.delay(201);
  Assert((Pos('W',calls)>0) and (rejectedReads>0) and (rejectedWrites>0));
  check(fs.close(a),'close sector file');
  check(fs.close(d),'close sector root');
  check(fs.unmount(root,'usr1',0),'sector umount');
  check(fs.open_dev(h,'ramdisk',0),'reopen sector driver');
  check(attach(True),'cold mount sector driver');
  check(fs.close(h),'release sector driver');
  check(fs.open(root,d,'usr1',0),'cold root');
  check(fs.open(d,a,'ramfile',0),'cold file');
  n := 6; check(fs.read(a,510,buf,16,n),'cold read');
  Assert((n=6) and (k.memory.ReadWord(buf+4)=$44434241) and
         (k.memory.ReadWord(buf+5) and $FFFF=$4645));
  check(fs.close(a),'close cold file');
  check(fs.close(d),'close cold root');
  check(fs.remove_driver('ramdisk'),'retire mounted driver');
  Assert(fs.open_dev(h,'ramdisk',0)=K_no_entry);
  check(fs.define_disk_driver('ramdisk','',27,@diskIO),'reuse retired disk name');
  calls := '';
  check(fs.unmount(root,'usr1',0),'unmount cold disk');
  Assert(calls='');
  check(fs.remove_driver('ramdisk'),'release replacement driver');
  splitIO := False;
  WriteLn('osFileSystem: sector retries, delayed drain and cold read OK');
  medium := nil;
  check(fs.open_dev(h,'xd3',0),'open raw XD for FS');
  check(fs.mount(root,'usr1',h,'EXC','',lab,True),'mount raw XD');
  check(fs.close(h),'close raw XD');
  Assert(disks.DoIO('xd3',r,data)=K_busy);
  check(fs.open(root,d,'usr1',0),'raw XD root');
  check(fs.open(d,a,'LoadCount.m',0),'file on raw XD');
  check(fs.close(a),'close raw XD file');
  check(fs.close(d),'close raw XD root');
  check(fs.unmount(root,'usr1',0),'unmount raw XD');
  WriteLn('osFileSystem: driver doio, 4K sectors, rollback, remount and raw XD OK');
end;

function TProbe.testMount(const path,device,info: string; ro: Boolean; out lab: string): Cardinal;
begin lab := 'TEST'; Result := K_ok end;

function TProbe.testUnmount(const path: string; flush: Integer): Cardinal;
begin Result := K_ok end;

function TProbe.testFormat(const device,labelText: string; const bads: array of Integer): Cardinal;
begin Result := K_unsuitable end;

function TProbe.testOpen(const key: TFileKey; out h: TExHandle): Cardinal;
begin h := 0; Result := K_no_entry end;

procedure TProbe.registrationTest;
var desc: fsdesc0; device,second: TFile; lab: string;
begin
  k.ini_signal(stopped,0,0);
  desc := Default(fsdesc0);
  desc.mount := @testMount; desc.unmount := @testUnmount;
  desc.makefs := @testFormat; desc.openfh := @testOpen;
  desc.halt := @stopped;
  Assert(fs.remove_filesys('EXC')=K_bad_name);
  Assert(fs.remove_filesys('')=K_bad_name);
  check(fs.define_filesys('TEST',desc),'register TEST');
  check(fs.open_dev(device,'xd3',0),'open TEST device');
  check(fs.mount(root,'usr1',device,'TEST','',lab,True),'mount TEST');
  check(fs.remove_filesys('TEST'),'retire mounted TEST');
  Assert((stopped.cou=0) and (fs.define_filesys('TEST',desc)=K_duplicate));
  check(fs.open_dev(second,'xd2',0),'open second TEST device');
  check(fs.mount(root,'usr2',second,'TEST','',lab,True),'reuse pending registration');
  check(fs.unmount(root,'usr1',0),'unmount retired TEST');
  Assert(stopped.cou=0);
  check(fs.unmount(root,'usr2',0),'last TEST unmount');
  Assert(stopped.cou=1);
  Assert(fs.mount(root,'usr2',second,'TEST','',lab,True)=K_no_entry);
  check(fs.close(second),'close second TEST device');
  k.wait(stopped);
  check(fs.close(device),'release TEST device');
  check(fs.define_filesys('TEST',desc),'reuse TEST until exit');
end;

procedure TProbe.devices;
var port,node: TFile; n: Integer; attrs: array[a_pro..a_links] of Cardinal; value: Cardinal;
begin
  check(fs.define_driver('probe','',7,tty,@io),'define');
  Assert(fs.define_driver('probe','',7,tty,@io)=K_duplicate);
  check(fs.make_node(dir,node,'probe'),'make_node');
  check(fs.link(dir,node,'probe.tty',False),'link device node');
  for n:=a_pro to a_links do fs.getattr(node,n,attrs[n]);
  check(fs.close(node),'close node');
  check(fs.open(dir,port,'probe.tty',0),'open device node');
  for n:=a_pro to a_links do begin
    value := not attrs[n];
    fs.getattr(port,n,value);
    Assert(value=attrs[n]);
  end;
  value := 0; fs.getattr(port,a_inode,value); Assert(value=High(Cardinal));
  ttyCalls := '';
  n := 3; check(fs.read(port,0,buf,0,n),'tty read');
  Assert((n=1) and (k.memory.ReadWord(buf) and 255=65));
  n := 3; check(fs.write(port,0,buf,0,n),'tty short write');
  Assert(n=2);
  Assert(ttyCalls='R');
  check(fs.open_dev(node,'probe',nodelay),'nodelay');
  fs.getattr(node,a_links,value); Assert(value=999);
  n := 3; check(fs.read(node,0,buf,0,n),'ready then read');
  Assert((ttyCalls='R?R') and (n=1));
  check(fs.close(node),'close nodelay');
  Assert(fs.remove_driver('')=K_bad_name);
  check(fs.remove_driver('probe'),'retire open port');
  Assert(fs.open_dev(node,'probe',0)=K_no_entry);
  check(fs.define_driver('probe','',7,tty,@io),'reuse name');
  n := 3; Assert(fs.read(port,0,buf,0,n)=K_undef);
  Assert(ttyCalls='R?R');
  check(fs.close(port),'tty close');
  check(fs.unlink(dir,'probe.tty'),'remove node');
  check(fs.remove_driver('probe'),'remove');
  check(fs.define_driver('SYSLOG1','',8,tty,@io),'log host');
  check(fs.define_driver('SYSLOG2','SYSLOG1',9,tty,@io),'log alias');
  check(fs.define_driver('SYSLOG3','',7,spec,@io),'not a tty');
  k.vis_area(k.self_task.area);
  Assert((Pos('area ',logA)=1) and (logA=logB));
  check(fs.remove_driver('SYSLOG1'),'remove host');
  logA := ''; logB := '';
  k.vis_area(k.self_task.area);
  Assert((logA='') and (Pos('area ',logB)=1));
  check(fs.remove_driver('SYSLOG2'),'remove alias');
  check(fs.remove_driver('SYSLOG3'),'remove spec');
  WriteLn('osFiles: READY, retired descriptors and SYSLOG fanout OK');
  check(fs.open_dev(port,'xd3',0),'raw device');
  fs.getattr(port,a_eof,value); Assert(value=4*1024*1024);
  n := 6; k.memory.WriteBytes(buf,1,'Kronos',6);
  check(fs.write(port,510,buf,1,n),'sector write');
  check(fs.read(port,510,buf,9,n),'sector read');
  Assert(k.memory.ReadWord(buf+2) shr 8=$6F724B);
  check(fs.close(port),'raw close');
end;

procedure TProbe.nestedMount;
var point,device,child,parent,fileHandle: TFile;
    lab: string; parentKey,actual,covered: FHANDLE; ref: TextFile;
  procedure sample(code: Cardinal);
  var value: LongInt;
  begin
    ReadLn(ref,value);
    if LongInt(code)<>value then
      raise Exception.CreateFmt('Mount: expected %d, got %d',[value,LongInt(code)]);
  end;
begin
  AssignFile(ref,'tests/mounts.ref'); Reset(ref);
  try
    check(fs.make_dir(point,dir),'create mount point');
    check(fs.link(dir,point,'nested',False),'publish mount point');
    check(fs.open(root,parent,'dev',0),'device directory');
    sample(fs.open(parent,device,'xd5',0));
    check(fs.close(parent),'close device directory');
    sample(fs.mount(dir,'nested',device,'EXC','',lab,True));
    fs.getfhandle(point,covered);
    check(fs.close(point),'release mount point');
    Assert(fs.mount(dir,'nested',device,'EXC','',lab,False)=K_write_pro);
    sample(fs.mount(dir,'nested',device,'EXC','',lab,True));
    Assert(lab='probe');
    sample(fs.unmount(dir,'nested',0));
    check(fs.close(device),'close nested device');
    check(fs.openfh(child,covered),'covered directory by key');
    fs.getfhandle(child,actual);
    Assert((actual.key.Inode=0) and (actual.key.Device<>covered.key.Device));
    check(fs.close(child),'close alias');
    fs.getfhandle(dir,parentKey);
    check(fs.close(dir),'close outer root');
    { Only the nested attachment is keeping the parent busy. }
    Assert(fs.unmount(root,'usr1',0)=K_busy);
    check(fs.open(root,dir,'usr1',0),'reopen outer root');
    sample(fs.open(dir,child,'nested',0));
    sample(fs.open(child,parent,'..',0));
    fs.getfhandle(parent,actual);
    Assert(CompareMem(@parentKey,@actual,SizeOf(actual)));
    check(fs.close(parent),'release nested parent');
    sample(fs.create_file(child,point,0,0));
    sample(fs.unmount(dir,'nested',0));
    fs.getfhandle(child,actual);
    check(fs.close(child),'close nested before openfh');
    check(fs.openfh(child,actual),'nested root by key');
    check(fs.open(child,parent,'..',0),'parent via nested key');
    fs.getfhandle(parent,actual);
    Assert(CompareMem(@parentKey,@actual,SizeOf(actual)));
    check(fs.close(parent),'close parent via nested key');
    check(fs.open(child,fileHandle,'LoadCount.m',0),'read nested filesystem');
    check(fs.close(child),'close nested root');
    Assert(fs.unmount(dir,'nested',0)=K_busy);
    check(fs.close(fileHandle),'close nested file');
    sample(fs.unmount(dir,'nested',0));
    Assert(EOF(ref));
    check(fs.unlink(dir,'nested'),'remove uncovered directory');
  finally CloseFile(ref) end;
  WriteLn('osFileSystem: 9/9 VM mount results, nested volume, busy guards and retry OK');
end;

procedure TProbe.wideMount;
var lab: string; device,h,point: TFile; n,remaining,used,initial: Integer; c: AnsiChar;
  procedure attach(ro: Boolean);
  begin
    check(fs.open_dev(device,'xd6',0),'wide device');
    check(fs.mount(root,'usr1',device,'EXC','',lab,ro),'wide mount');
    Assert(lab='wide');
    check(fs.close(device),'release wide device');
    check(fs.open(root,point,'usr1',0),'wide root');
  end;
  procedure detach;
  begin
    check(fs.close(h),'close wide file');
    check(fs.close(point),'close wide root');
    check(fs.unmount(root,'usr1',0),'unmount wide');
  end;
begin
  check(fs.open_dev(device,'xd6',0),'wide format port');
  check(fs.make_fs(device,'EXC','wide',[]),'format wide via driver');
  check(fs.close(device),'close wide format port');
  attach(False);
  check(fs.du(point,initial,used),'wide free space');
  check(fs.create_file(point,h,0,0),'allocate high inode');
  c := 'X'; n := 1; k.memory.WriteBytes(buf,0,c,n);
  check(fs.write(h,0,buf,0,n),'write wide file');
  check(fs.link(point,h,'widefile',False),'link wide file');
  detach;
  attach(True);
  check(fs.du(point,remaining,used),'wide free space after remount');
  Assert(initial-remaining=4096);
  check(fs.open(point,h,'widefile',0),'reopen high inode');
  n := 1; c := #0;
  check(fs.read(h,0,buf,0,n),'read wide file');
  k.memory.ReadBytes(buf,0,c,1);
  Assert((n=1) and (c='X'));
  detach;
  WriteLn('osFileSystem: two-block superblock, flush and remount OK');
end;

procedure TProbe.test;
var lab,layout: string; name: array[0..31] of AnsiChar; ref: TextFile;
    oldKey,newKey: FHANDLE; freeBefore,usedBefore,available,used: Integer;
    table: TFileTable; selected,current: TFileNode; mountGeneration: Cardinal;
begin
  closeTest;
  check(copy_fname(name,'..'),'copy');
  Assert(copy_fname(name,'a/b')=K_bad_name);
  Assert(copy_fname(name,StringOfChar('x',32))=K_bad_name);
  root := fs.root;
  Assert(fs.isdir(root));
  k.memory.ALLOCATE(k.self_task.area,buf,16);
  Assert(buf<>0);
  check(fs.open_dev(dev,'xd2',0),'device');
  check(fs.mount(root,'usr1',dev,'EXC','',lab,False),'mount');
  check(fs.close(dev),'release mounted device');
  check(fs.open(root,dir,'usr1',0),'open mounted');
  Assert(fs.unmount(root,'usr1',0)=K_busy);
  Assert(fs.unmount(root,'usr1',2)=K_busy);
  loadTest; readTest; blockTest; vmTest; dirTest; handleTest; inodeTest; writeTest; devices;
  nestedMount;
  check(fs.open(dir,other,'probe',0),'get key before remount');
  fs.getfhandle(other,oldKey);
  check(fs.close(other),'release old key');
  check(fs.du(dir,freeBefore,usedBefore),'usage before remount');
  check(fs.close(dir),'close mounted');
  table := TFileTable.Create(disks);
  try
    table.SetPrivilege(True);
    check(table.StatForChange('/usr1',selected,mountGeneration,False),'select before remount');
    check(table.StatForChange('/usr1',selected,mountGeneration,True),'same mount');
  finally table.Free end;
  check(fs.unmount(root,'usr1',0),'unmount');
  Assert(fs.openfh(f,oldKey)=K_no_entry);
  check(fs.open_dev(dev,'xd2',0),'reopen device');
  check(fs.mount0(dir,dev,root,'EXC','usr1',lab,True),'remount');
  check(fs.close(dev),'release remounted device');
  table := TFileTable.Create(disks);
  try
    table.SetPrivilege(True);
    check(table.Stat('/usr1',current),'stat after remount');
    Assert((current.Device=selected.Device) and (current.Number=selected.Number) and
           (current.Generation=selected.Generation) and (current.Protection=selected.Protection));
    Assert(table.StatForChange('/usr1',selected,mountGeneration,True)=K_busy,'stale chmode confirmation');
  finally table.Free end;
  check(fs.reopen(dir),'hold mounted root');
  Assert(fs.unmount0(dir,0)=K_busy);
  check(fs.close(dir),'release extra root reference');
  check(fs.open(dir,other,'probe',0),'reopen after mount');
  fs.getfhandle(other,newKey);
  Assert((oldKey.key.Inode=newKey.key.Inode) and
         (oldKey.key.VolumeGeneration<>newKey.key.VolumeGeneration));
  Assert(fs.openfh(f,oldKey)=K_no_entry);
  check(fs.du(dir,available,used),'usage after remount');
  Assert((available=freeBefore) and (used=usedBefore));
  Assert(fs.unmount0(dir,0)=K_busy);
  Assert(fs.isdir(dir));
  check(fs.close(other),'release busy file');
  Assert(fs.create_file(dir,f,0,0)=K_write_pro);
  check(fs.unmount0(dir,0),'unmount0');
  check(fs.open_dev(dev,'xd4',0),'format device');
  check(fs.make_fs(dev,'EXC','TEST',[]),'make_fs');
  check(fs.mount(root,'usr1',dev,'EXC','',lab,True),'mount fresh XD');
  Assert(lab='TEST');
  check(fs.close(dev),'close fresh XD');
  check(fs.open(root,dir,'usr1',0),'formatted root');
  check(fs.du(dir,available,used),'formatted disk usage');
  AssignFile(ref,'tests/newfs.ref'); Reset(ref);
  try ReadLn(ref,layout) finally CloseFile(ref) end;
  Assert(layout=Format('%s %d %d',[lab,available,used]));
  check(fs.close(dir),'close formatted root');
  check(fs.unmount(root,'usr1',0),'detach fresh XD');
  check(fs.open_dev(dev,'xd7',0),'open raw format device');
  check(fs.make_fs(dev,'EXC','RAW',[]),'format raw XD');
  check(fs.mount(root,'usr1',dev,'EXC','',lab,False),'mount formatted raw XD');
  Assert(lab='RAW');
  check(fs.close(dev),'release raw format device');
  check(fs.unmount(root,'usr1',0),'unmount formatted raw XD');
  wideMount; driverTest; bootTest; registrationTest;
  check(fs.define_driver('owned','',7,tty,@io),'owned driver');
  check(fs.define_driver('child','owned',7,tty,@io),'owned alias');
  check(fs.open_dev(stale,'child',0),'hold alias past task exit');
  check(fs.close(root),'root close');
  k.memory.DEALLOCATE(k.self_task.area,buf,16);
end;

function TMemoryDevice.GetSize: Int64;
begin Result := Length(bytes) end;

procedure TMemoryDevice.ReadAt(offset: Int64; var buf; count: Integer);
var port: TFile;
begin
  if mounting<>nil then
    Assert(mounting.open_dev(port,'xd1',0)=K_busy,'superblock read before XD1 registration');
  Assert((offset>=0) and (offset+count<=GetSize));
  Assert(offset mod PageBytes+count<=PageBytes);
  Move(bytes[offset],buf,count);
end;

procedure TMemoryDevice.Reserve(page: Cardinal; const original: TBytes);
begin
  Assert((page<GetSize div PageBytes) and (Length(original)=PageBytes));
  Inc(reservations);
end;

procedure TMemoryDevice.WriteSectors(page: Cardinal; first,count: Integer; const buf);
var pending: IExVolume;
begin
  if nestedFlush<>nil then begin
    pending := nestedFlush;
    nestedFlush := nil;
    nestedResult := pending.FlushVolume;
  end;
  Assert((first>=0) and (count>0) and (first+count<=8));
  Assert(page<GetSize div PageBytes);
  if failWrite then raise EBlockDevice.Create('Injected sector fault');
  Move(buf,bytes[page*PageBytes+first*512],count*512);
  Inc(writes,count);
end;

procedure TMemoryDevice.Replace(const image: TBytes);
begin
  Assert(Length(image)=GetSize);
  bytes := Copy(image);
end;

procedure TMemoryDevice.SaveNew(const path: string);
begin
  Assert(False,'unexpected host export');
end;

procedure blockRootTest(mem: TMemoryDevice; const dev: IBlockDevice);
var kernel: TKernel; service: TFiles; volume,second: IExVolume;
    port: TFile; data: TBytes; files: TFileTable; previous: Integer;
    detail: string; signature: Byte;
begin
  kernel := TKernel.Create;
  try
    service := TFiles.Create(kernel,nil);
    try
      mem.mounting := service;
      signature := mem.bytes[PageBytes+24];
      mem.bytes[PageBytes+24] := 0;
      Assert(service.open_block_root('xd1',dev,False,volume,detail)=K_bad_fsys);
      Assert(detail<>'','lost bad volume diagnostic');
      Assert((volume=nil) and (service.open_dev(port,'xd1',0)=K_no_entry),'failed root left port');
      mem.bytes[PageBytes+24] := signature;
      check(service.open_block_root('xd1',dev,False,volume,detail),'retry XD1 root');
      Assert(detail='');
      Assert(service.open_dev(port,'xd1',0)=K_busy);
      Assert(service.open_block_root('xd1',dev,True,second,detail)=K_busy);
      Assert(not volume.Writable);
      Assert(volume.DiskStats.CacheWords=4*1024);
      mem.mounting := nil;
    finally service.Free end;
    volume := nil;
    service := TFiles.Create(kernel,nil);
    try
      check(service.open_block_root('xd1',dev,True,volume,detail),'SD root');
      files := TFileTable.Create(volume);
      try
        files.SetPrivilege(True);
        SetLength(data,64);
        previous := mem.writes;
        mem.reservations := 0;
        check(files.CreateData('/sdtest',data,Length(data)),'published XD1 write');
        Assert((mem.writes>previous) and (mem.reservations>0),'SD cache skipped reserve or delayed write');
        check(files.Change(ckRemove,'/sdtest',''),'remove XD1 probe');
      finally files.Free end;
    finally service.Free end;
  finally kernel.Free end;
end;

procedure memoryDeviceTest;
var mem: TMemoryDevice; dev: IBlockDevice; source: TFileStream;
    volume: IExVolume; files: TFileTable; h,h2: TExHandle; disk: TExcDisk;
    data,got,payload: TBytes; n: Integer; node,node2: TFileNode;
    root: TExHandle; blocks,avail,inodes,free,prevBlocks,prevInodes: Cardinal;
    cold: TFileTable; revision: QWord; kernel: TKernel; service: TFiles;
begin
  mem := TMemoryDevice.Create;
  dev := mem;
  source := TFileStream.Create(ParamStr(2),fmOpenRead);
  try
    SetLength(mem.bytes,source.Size);
    source.ReadBuffer(mem.bytes[0],source.Size);
  finally source.Free end;
  disk := TExcDisk.Create(dev);
  try disk.MakeFS('RAM',42) finally disk.Free end;
  blockRootTest(mem,dev);
  mem.writes := 0;
  volume := TExcVolume.Create(dev,True);
  files := TFileTable.Create(volume);
  try
    files.SetPrivilege(True);
    SetLength(data,4101);
    data[4095] := 33;
    data[4096] := 79;
    check(files.CreateData('/ramfile',data,Length(data)),'memory create');
    check(files.Open('/ramfile',h),'memory open');
    mem.failWrite := True;
    Assert(volume.FlushVolume=K_io_error);
    Assert(mem.writes=0);
    mem.failWrite := False;
    mem.nestedFlush := volume;
    check(volume.FlushVolume,'memory retry');
    Assert((mem.nestedFlush=nil) and (mem.nestedResult=K_busy));
    n := mem.writes;
    Assert(n>0);
    check(volume.FlushVolume,'memory clean flush');
    Assert(n=mem.writes);
    check(files.Close(h),'memory close');
  finally files.Free end;
  volume := nil;
  disk := TExcDisk.Create(dev);
  try
    Assert(disk.VolumeLabel='RAM');
    node := disk.Find('/ramfile');
    got := disk.ReadFile(node.Number);
    Assert((Length(got)=Length(data)) and CompareMem(@got[0],@data[0],Length(data)));
  finally disk.Free end;
  WriteLn('osFileSystem: memory device format, sector retry and cold remount OK');

  { Remount the backing sectors while the original cache and handles are live. }
  volume := TExcVolume.Create(dev,True,16,True);
  files := TFileTable.Create(volume);
  try
    files.SetPrivilege(True);
    check(files.OpenDir('/',root),'durable root');
    check(files.VolumeUsage('/',blocks,prevBlocks,inodes,prevInodes),'initial free space');
    mem.failWrite := True;
    Assert(files.CreateAnonymous(root,nkFile,8192,0,'',h)=K_io_error);
    Assert(h=0);
    mem.failWrite := False;
    check(volume.FlushVolume,'retry anonymous cleanup');
    cold := TFileTable.Create(TExcVolume.Create(dev));
    try
      cold.SetPrivilege(True);
      check(cold.VolumeUsage('/',blocks,avail,inodes,free),'anonymous cleanup on disk');
      Assert((avail=prevBlocks) and (free=prevInodes),'failed create leaked blocks or inode');
    finally cold.Free end;
    check(files.CreateAnonymous(root,nkFile,0,0,'',h),'new unlinked file');
    mem.failWrite := True;
    Assert(files.LinkOpen(h,'/linked',False)=K_io_error);
    mem.failWrite := False;
    check(volume.FlushVolume,'retry link');
    check(files.Close(h),'close published inode');
    check(files.Close(root),'close durable root');
    disk := TExcDisk.Create(dev);
    try Assert(disk.Find('/linked').Links=1) finally disk.Free end;
    check(files.Change(ckRemove,'/linked',''),'remove linked inode');

    { Force eviction during publication with more pages than the cache. }
    SetLength(got,40*4096);
    FillChar(got[0],Length(got),73);
    mem.failWrite := True;
    Assert(files.CreateData('/large',got,Length(got))=K_io_error);
    mem.failWrite := False;
    check(volume.FlushVolume,'retry oversized edit');
    Assert(volume.DiskStats.CacheWords=16*1024,'temporary cache retained');
    disk := TExcDisk.Create(dev);
    try
      node := disk.Find('/large');
      payload := disk.ReadFile(node.Number);
      Assert((Length(payload)=Length(got)) and CompareMem(@payload[0],@got[0],Length(got)));
    finally disk.Free end;
    check(files.Change(ckRemove,'/large',''),'remove large test file');
    check(files.VolumeUsage('/',blocks,avail,inodes,free),'space after large edit');
    Assert((avail=prevBlocks) and (free=prevInodes),'large edit leaked blocks or inode');

    check(files.CreateData('/before',data,Length(data)),'durable create');
    disk := TExcDisk.Create(dev);
    try
      node := disk.Find('/before');
      got := disk.ReadFile(node.Number);
      Assert((Length(got)=Length(data)) and CompareMem(@got[0],@data[0],Length(data)));
    finally disk.Free end;
    check(files.Change(ckRename,'/before','/after'),'durable rename');
    disk := TExcDisk.Create(dev);
    try Assert(disk.Find('/after').Number=node.Number) finally disk.Free end;
    check(files.Open('/after',h),'durable pin');
    check(files.Unlink('/after'),'durable unlink');
    disk := TExcDisk.Create(dev);
    try
      try
        disk.Find('/after');
        Assert(False,'deleted file survived remount');
      except on EXDNotFound do ; end;
    finally disk.Free end;
    mem.failWrite := True;
    Assert(files.Close(h)=K_io_error,'discard flush failure not reported');
    Assert(files.State(h) and badFile<>0,'pending discard not marked bad');
    mem.failWrite := False;
    check(files.CreateData('/reused',data,Length(data)),'reuse discarded inode');
    check(files.Open('/reused',h2),'open reused inode');
    check(files.Describe(h2,node2),'describe reused inode');
    Assert((node2.Number=node.Number) and (node2.Generation<>node.Generation));
    Assert(files.Describe(h,node2)=K_bad_desc,'discarded handle reached replacement');
    check(files.Close(h),'retry final sector flush');
    check(files.Close(h2),'close reused inode');
    check(files.OpenWriter('/reused',h),'open writer after reuse');
    revision := files.Revision(h);
    mem.failWrite := True;
    Assert(files.Rewrite(h,data,Length(data)-1)=K_io_error);
    Assert((files.Revision(h)=revision+1) and (files.PinnedInode(h).Reserved=Length(data)));
    mem.failWrite := False;
    check(volume.FlushVolume,'retry rewrite');
    check(files.Close(h),'close writer');
    check(files.Open('/reused',h),'open for patch');
    revision := files.Revision(h);
    mem.failWrite := True;
    Assert(files.WriteAt(h,0,data)=K_io_error);
    Assert((files.Revision(h)=revision+1) and (files.PinnedInode(h).Reserved=Length(data)));
    mem.failWrite := False;
    check(volume.FlushVolume,'retry patch');
    mem.failWrite := True;
    Assert(files.ResizeFile(h,4096,rsCut)=K_io_error);
    Assert((files.Revision(h)=revision+2) and (files.PinnedInode(h).Reserved=4096));
    mem.failWrite := False;
    check(volume.FlushVolume,'retry cut');
    check(files.WriteAt(h,0,data),'restore test bytes');
    check(files.Close(h),'close patched inode');
    disk := TExcDisk.Create(dev);
    try
      node := disk.Find('/reused');
      got := disk.ReadFile(node.Number);
      Assert((Length(got)=Length(data)) and CompareMem(@got[0],@data[0],Length(data)));
    finally disk.Free end;
  finally files.Free end;
  { Mounting the root selects the kernel cache size instead of 16 slots. }
  kernel := TKernel.Create;
  try
    service := TFiles.Create(kernel,volume);
    try
      n := volume.DiskStats.CacheWords;
      Assert(n=4*1024);
      files := TFileTable.Create(volume);
      try
        files.SetPrivilege(True);
        check(files.CreateData('/mounted',payload,Length(payload)),'mounted write');
      finally files.Free end;
      Assert(volume.DiskStats.CacheWords=n,'mount cache size lost after flush');
    finally service.Free end;
  finally kernel.Free end;
  WriteLn('osFileSystem: write-through changes, failed discard flush and inode reuse OK');
end;

procedure cacheTest;
var v: TExcDisk; change: TFileChange; data: TBytes;
    i: Integer; saved: string; reads: QWord;
begin
  saved := ParamStr(3)+'.cache';
  v := TExcDisk.Create(ParamStr(2));
  try
    change := Default(TFileChange);
    change.Source := v.Find('/blockref.m');
    change.Kind := ckProtect;
    for i:=1 to 2 do begin
      change.Protection := change.Source.Protection xor i;
      reads := v.SectorsRead;
      v.Apply(change);
      Assert(v.SectorsRead-reads<=8);  { At most one inode page. }
      change.Source := v.Attributes(change.Source.Number);
      Assert(change.Source.Protection=change.Protection);
      Assert(v.SectorsWritten=0);
    end;
    v.Flush;
    Assert(v.SectorsWritten=1);
    v.Flush;
    Assert(v.SectorsWritten=1);

    { More distinct blocks than slots. Early sectors must survive eviction. }
    change.Kind := ckRewrite;
    change.DataSize := 35*4096+19;
    SetLength(change.Data,change.DataSize);
    for i:=0 to High(change.Data) do change.Data[i] := (i div 512 mod 251)+1;
    v.Apply(change);
    Assert(v.SectorsWritten>1);
    data := v.ReadFile(change.Source.Number);
    Assert((Length(data)=change.DataSize) and CompareMem(@data[0],@change.Data[0],Length(data)));
    change.Data[511] := 233;
    change.Data[512] := 234;
    v.Apply(change);
    v.SaveNew(saved);
    { Force allocation to fail after many pages have been staged. }
    change.DataSize := v.BlockCount*4096;
    SetLength(change.Data,change.DataSize);
    try
      v.Apply(change);
      Assert(False,'unexpected success on full volume');
    except on EXDNoSpace do ; end;
    v.SaveNew(saved+'.rollback');
    change.DataSize := Length(data);
    SetLength(change.Data,change.DataSize);
  finally v.Free end;
  v := TExcDisk.Create(saved);
  try
    data := v.ReadFile(change.Source.Number);
    Assert((Length(data)=change.DataSize) and CompareMem(@data[0],@change.Data[0],Length(data)));
  finally v.Free end;
  WriteLn('XD cache: deferred sector writes, repeated flush, eviction and reload OK');
end;

{$I fsedge.inc}

procedure TProbe.run;
var v: TExcVolume; line: string; t: task_ptr;
begin
  while not EOF do begin ReadLn(line); expected := expected+line+#10 end;
  k := TKernel.Create;
  v := TExcVolume.Create(ParamStr(1));
  v.AddDevice('xd2',ParamStr(2),ParamStr(3));
  v.AddDevice('xd4',ParamStr(2),ParamStr(3)+'.formatted');
  v.AddDevice('xd3',ParamStr(2),ParamStr(3)+'.raw',True);
  v.AddDevice('xd5',ParamStr(2),'');
  v.AddDevice('xd6',ParamStr(4),ParamStr(3)+'.wide');
  v.AddDevice('xd7',ParamStr(2),ParamStr(3)+'.rawfs',True);
  disks := v;
  fs := TFiles.Create(k,v);
  try
    check(k.create_task(t,k.task0),'task'); t.status := loaded;
    if ParamStr(5)='--audit' then check(k.run(t,@edgeTest,2048),'audit')
    else check(k.run(t,@test,2048),'run');
    k.send(t.inp[sig_start]^);
    k.dispatch;
    if t.main.failure<>'' then raise Exception.Create(t.main.failure);
    Assert(t.status=killed);
    k.close(t); k.task_manager;
    Assert(not k.step);
    Assert((k.next_timeout>0) and (k.next_timeout<=200));
    k.advance_ticks(k.next_timeout);
    Assert(k.step);
    Assert((k.next_timeout=200) and not k.step);
    WriteLn('osFileSystem: periodic sync does not prolong idle dispatch OK');
    if ParamStr(5)<>'--audit' then begin
      Assert((stopped.cou=1) and (fs.remove_filesys('TEST')=K_no_entry));
      Assert(fs.open_dev(dev,'owned',0)=K_no_entry);
      Assert(fs.open_dev(dev,'child',0)=K_no_entry);
      check(fs.close(stale),'release dead alias');
      k.vis_area(k.task0.area);
      WriteLn('osFileSystem: driver owner task cleanup OK');
      v.SaveDevices;
    end;
  finally
    fs.Free;
    try Assert(not k.step) finally k.Free end;
  end;
end;

begin
  if ParamStr(5)<>'--audit' then begin memoryDeviceTest; cacheTest end;
  with TProbe.Create do try run finally Free end;
end.

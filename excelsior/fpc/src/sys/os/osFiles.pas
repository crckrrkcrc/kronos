unit osFiles;
{$mode objfpc}{$H+}{$B-}
interface
uses SysUtils, osFileSystem, ExWordArena, ExFileTypes;

const
  null = 0;
  sys = 16; nodelay = 8; nocash = 16; wait_wr = 32;
  disk = osFileSystem.disk; tty = osFileSystem.tty; spec = osFileSystem.spec;
  special = osFileSystem.special; fsys = osFileSystem.fsys; hidden = 1024;
  d_del=1; d_file=2; d_dir=4; d_hidden=8; d_esc=16; d_sys=32;
  d_entry = d_esc+d_file+d_dir;
  a_eof=0; a_pro=1; a_ctime=2; a_wtime=3; a_links=4; a_mode=5; a_inode=6;

type
  TFile = osFileSystem._FILE;
  FHANDLE = osFileSystem.FHANDLE;
  dnode = osFileSystem.dnode;
  TFiles = class(TFileSystem)
  private
    function anonymous(dir: TFile; out f: TFile; kind: TNodeKind; size: Integer;
                       flags: Cardinal; const ref: RawByteString): Cardinal;
    function device_io(f: TFile; pos: Integer; buf: ADDRESS; offset: Integer;
                       var len: Integer; writing: Boolean): Cardinal;
  public
    procedure getattr(f: TFile; atr: Integer; var val: Cardinal);
    function setattr(f: TFile; atr: Integer; val: Cardinal): Cardinal;
    function isdir(f: TFile): Boolean;
    function state(f: TFile): Cardinal;
    function usrlock(f: TFile; timeout: Integer): Cardinal;
    procedure usrunlock(f: TFile);
    function root: TFile;
    function mount(dir: TFile; const name: RawByteString; dev: TFile; const fsname,info: string;
                   out lab: string; ro: Boolean): Cardinal;
    function unmount(dir: TFile; const name: RawByteString; flushMode: Integer): Cardinal;
    function open(dir: TFile; out f: TFile; const name: RawByteString; flags: Cardinal): Cardinal;
    function create_file(dir: TFile; out f: TFile; size: Integer; flags: Cardinal): Cardinal;
    function open_dev(out f: TFile; const device: string; flags: Cardinal): Cardinal;
    function flush(f: TFile): Cardinal;
    function make_dir(out d: TFile; parent: TFile): Cardinal;
    function read_dir(d: TFile; out dir: ADDRESS; out sz: Integer): Cardinal;
    function read(f: TFile; fpos: Integer; buf: ADDRESS; bpos: Integer; var len: Integer): Cardinal;
    function write(f: TFile; fpos: Integer; buf: ADDRESS; bpos: Integer; var len: Integer): Cardinal;
    function link(dir,f: TFile; const name: RawByteString; hid: Boolean): Cardinal;
    function unlink(dir: TFile; const name: RawByteString): Cardinal;
    function du(dir: TFile; out available,used: Integer): Cardinal;
    function cut(f: TFile; size: Integer): Cardinal;
    function extend(f: TFile; size: Integer): Cardinal;
    function make_fs(dev: TFile; const fsname,labelText: string; const bads: array of Integer): Cardinal;
    function make_node(d: TFile; out f: TFile; const ref: RawByteString): Cardinal;
    procedure getfhandle(f: TFile; var fh: FHANDLE);
    function openfh(out f: TFile; const fh: FHANDLE): Cardinal;
    procedure statistic(out chsize,dkwrite,dkread,chread: Integer);
  end;

function copy_fname(var name: array of AnsiChar; const fname: RawByteString): Cardinal;

implementation
uses ExDefErrors, ExMetrics, ExXDDriver;

function copy_fname(var name: array of AnsiChar; const fname: RawByteString): Cardinal;
var raw: RawByteString;
begin
  if (Length(name)<32) or (hash_name(raw,fname)<0) then Exit(K_bad_name);
  Move(raw[1],name[0],Length(raw)); name[Length(raw)] := #0;
  Result := K_ok;
end;

procedure TFiles.getattr(f: TFile; atr: Integer; var val: Cardinal);
var d: TDescriptor; v: Cardinal; r: TXDRequest; data: TBytes;
begin
  d := descriptor(f);
  if (d=nil) or (d.fileDesc=nil) then Exit;
  if (d.port<>nil) and (d.port.mode=disk) and (atr=a_eof) and not d.fileDesc.portSizeKnown then begin
    r := Default(TXDRequest);
    r.Op := rqGetSpec;
    data := nil;
    Inc(d.pending);
    try
      if (doio(f,r,data)=K_ok) and (r.DSecs>0) and (r.SecSize>0) then begin
        d.fileDesc.i.eof := NtoLE(Cardinal(Int64(r.DSecs)*r.SecSize));
        d.fileDesc.portSizeKnown := True;
      end;
    finally Dec(d.pending) end;
  end;
  if d.fileDesc.getattr(atr,v)=K_ok then val := v;
end;

function TFiles.setattr(f: TFile; atr: Integer; val: Cardinal): Cardinal;
var d: TDescriptor;
begin
  d := descriptor(f);
  if d=nil then Exit(K_bad_desc);
  if (atr=a_mode) or (atr=a_links) then Exit(K_ok);
  if d.port=nil then begin
    Inc(d.pending);
    try
      Result := table.SetAttr(d.h,atr,val);
    finally Dec(d.pending) end;
    Exit;
  end;
  Result := d.fileDesc.setPortAttr(atr,val);
  if d.fileDesc.attrRevision<>0 then d.flags := d.flags or 1;
end;

function TFiles.isdir(f: TFile): Boolean;
var d: TDescriptor;
begin
  d := descriptor(f);
  Result := (d<>nil) and (d.fileDesc<>nil) and (LEtoN(d.fileDesc.i.mode) and 2<>0);
end;

function TFiles.state(f: TFile): Cardinal;
var d: TDescriptor;
begin
  d := descriptor(f);
  if d=nil then Exit(0);
  if d.port<>nil then Exit(d.flags);
  Result := table.State(d.h);
end;

function TFiles.usrlock(f: TFile; timeout: Integer): Cardinal;
var d: TDescriptor;
begin
  d := descriptor(f);
  if d=nil then Exit(K_bad_desc);
  Inc(d.lockWaits);
  try
    if k.acquire_del(timeout,d.latch.ulock) then Result := K_ok else Result := K_time_out;
  finally
    { A final close can cancel this wait and retire the descriptor. }
    d := descriptor(f);
    if d<>nil then Dec(d.lockWaits);
  end;
  if d=nil then Result := K_bad_desc;
end;

procedure TFiles.usrunlock(f: TFile);
var d: TDescriptor;
begin
  d := descriptor(f);
  if d<>nil then k.release(d.latch.ulock);
end;

function TFiles.root: TFile;
begin Result := getroot end;

function TFiles.mount(dir: TFile; const name: RawByteString; dev: TFile;
                      const fsname,info: string; out lab: string; ro: Boolean): Cardinal;
var path: UTF8String;
begin
  Result := child(dir,name,path);
  if Result=K_ok then Result := mount_path(path,dev,fsname,info,lab,ro);
end;

function TFiles.unmount(dir: TFile; const name: RawByteString; flushMode: Integer): Cardinal;
var path: UTF8String;
begin
  Result := child(dir,name,path);
  if Result=K_ok then Result := detach_path(path,flushMode);
end;

function TFiles.open(dir: TFile; out f: TFile; const name: RawByteString; flags: Cardinal): Cardinal;
begin Result := openfile(dir,f,name,flags) end;

function TFiles.open_dev(out f: TFile; const device: string; flags: Cardinal): Cardinal;
begin Result := opendev(f,device,flags) end;

function TFiles.anonymous(dir: TFile; out f: TFile; kind: TNodeKind; size: Integer;
                          flags: Cardinal; const ref: RawByteString): Cardinal;
var h: TExHandle;
begin
  if kind=nkDirectory then check_p_stack(152) else check_p_stack(128);
  f := null;
  Result := table.CreateAnonymous(regular(dir),kind,size,flags,ref,h);
  if Result=K_ok then f := publish(h,nil,flags);
end;

function TFiles.create_file(dir: TFile; out f: TFile; size: Integer; flags: Cardinal): Cardinal;
begin Result := anonymous(dir,f,nkFile,size,flags,'') end;

function TFiles.make_dir(out d: TFile; parent: TFile): Cardinal;
begin Result := anonymous(parent,d,nkDirectory,0,0,'') end;

function TFiles.make_node(d: TFile; out f: TFile; const ref: RawByteString): Cardinal;
begin Result := anonymous(d,f,nkEscape,0,0,ref) end;

function TFiles.flush(f: TFile): Cardinal;
var d: TDescriptor;
begin
  check_p_stack(128);
  d := descriptor(f);
  if d=nil then Exit(K_bad_desc);
  if d.port<>nil then Exit(K_ok);
  Inc(d.pending);
  try
    Result := table.Flush(d.h);
  finally Dec(d.pending) end;
end;

function TFiles.read_dir(d: TFile; out dir: ADDRESS; out sz: Integer): Cardinal;
var data: TBytes;
begin
  check_p_stack(200);
  dir := 0; sz := 0;
  Result := table.ReadDirBytes(regular(d),data);
  if Result<>K_ok then Exit;
  if Length(data) mod SizeOf(dnode)<>0 then Exit(K_inconsistency);
  k.memory.ALLOCATE(k.self_task.area,dir,Length(data) div 4);
  if dir=0 then Exit(K_no_memory);
  k.memory.WriteBytes(dir,0,data[0],Length(data));
  sz := Length(data) div SizeOf(dnode);
end;

function TFiles.device_io(f: TFile; pos: Integer; buf: ADDRESS; offset: Integer;
                          var len: Integer; writing: Boolean): Cardinal;
var bytes: TBytes; r: TXDRequest; at,unitSize: Integer;
begin
  if (len>MaxFileBytes) or not k.memory.ValidBytes(buf,offset,len) then Exit(K_bad_parm);
  r := Default(TXDRequest);
  if state(f) and disk<>0 then begin
    r.Op := rqGetSpec;
    bytes := nil;
    Result := doio(f,r,bytes);
    if Result<>K_ok then Exit;
    unitSize := r.SecSize;
    if (unitSize<=0) or (unitSize>65536) then Exit(K_bad_parm);
  end else begin
    unitSize := 1;
    if not writing and (state(f) and nodelay<>0) then begin
      { s_read raises the ready count to at least len and overwrites
        READY's result before READ. A positive read always proceeds. }
      r.Op := rqReady;
      bytes := nil;
      doio(f,r,bytes);
      r := Default(TXDRequest);
    end;
  end;
  at := pos mod unitSize;
  r.Ofs := pos div unitSize;
  r.Len := (at+len+unitSize-1) div unitSize;
  r.Pos := 0; r.Buf := 0;
  SetLength(bytes,r.Len*unitSize);
  if not writing or (Length(bytes)<>len) then begin
    r.Op := rqRead;
    Result := doio(f,r,bytes);
    if (unitSize=1) and not writing then begin
      if (r.Len<0) or (r.Len>len) then begin len := 0; Exit(K_io_error) end;
      len := r.Len;
    end;
    if Result<>K_ok then Exit;
  end;
  if writing then begin
    k.memory.ReadBytes(buf,offset,bytes[at],len);
    r.Op := rqWrite;
    Result := doio(f,r,bytes);
    if unitSize=1 then begin
      if (r.Len<0) or (r.Len>len) then begin len := 0; Exit(K_io_error) end;
      len := r.Len;
    end;
  end else begin
    if len=0 then Exit;
    k.memory.WriteBytes(buf,offset,bytes[at],len);
  end;
end;

function TFiles.read(f: TFile; fpos: Integer; buf: ADDRESS; bpos: Integer; var len: Integer): Cardinal;
var d: TDescriptor;
begin
  check_p_stack(128);
  d := descriptor(f);
  if d=nil then Exit(K_bad_desc);
  if (fpos<0) or (bpos<0) or (len<0) then Exit(K_bad_parm);
  if len=0 then Exit(K_ok);
  if d.port<>nil then Exit(device_io(f,fpos,buf,bpos,len,False));
  Result := read_blocks(d,fpos,buf,bpos,len);
end;

function TFiles.write(f: TFile; fpos: Integer; buf: ADDRESS; bpos: Integer; var len: Integer): Cardinal;
var d: TDescriptor;
begin
  check_p_stack(128);
  d := descriptor(f);
  if d=nil then Exit(K_bad_desc);
  if (fpos<0) or (len<=0) or (len>MaxFileBytes) or
     not k.memory.ValidBytes(buf,bpos,len) then Exit(K_bad_parm);
  if d.port<>nil then Exit(device_io(f,fpos,buf,bpos,len,True));
  Result := write_blocks(d,fpos,buf,bpos,len);
end;

function TFiles.link(dir,f: TFile; const name: RawByteString; hid: Boolean): Cardinal;
begin Result := link_entry(dir,f,name,hid) end;

function TFiles.unlink(dir: TFile; const name: RawByteString): Cardinal;
begin Result := unlink_entry(dir,name) end;

function TFiles.du(dir: TFile; out available,used: Integer): Cardinal;
var d: TDescriptor;
begin
  check_p_stack(128);
  d := descriptor(dir);
  if d=nil then Exit(K_bad_desc);
  if d.port<>nil then Exit(K_not_dir);
  Result := table.DiskUsage(d.h,available,used);
end;

function TFiles.cut(f: TFile; size: Integer): Cardinal;
var d: TDescriptor;
begin
  check_p_stack(128);
  d := descriptor(f);
  if d=nil then Exit(K_bad_desc);
  if d.port<>nil then Exit(K_unsuitable);
  Result := table.ResizeFile(d.h,size,rsCut);
end;

function TFiles.extend(f: TFile; size: Integer): Cardinal;
var d: TDescriptor;
begin
  check_p_stack(128);
  d := descriptor(f);
  if d=nil then Exit(K_bad_desc);
  if d.port<>nil then Exit(K_unsuitable);
  Result := table.ResizeFile(d.h,size,rsExtend);
end;

function TFiles.make_fs(dev: TFile; const fsname,labelText: string; const bads: array of Integer): Cardinal;
begin Result := makefs(dev,fsname,labelText,bads) end;

procedure TFiles.getfhandle(f: TFile; var fh: FHANDLE);
var key: TFileKey;
begin
  if table.GetFileKey(regular(f),key)<>K_ok then Exit;
  fh := Default(FHANDLE); fh.fsys := 'EXC'; fh.key := key;
end;

function TFiles.openfh(out f: TFile; const fh: FHANDLE): Cardinal;
begin Result := openfhandle(f,fh) end;

procedure TFiles.statistic(out chsize,dkwrite,dkread,chread: Integer);
var stats: TDiskStats;
begin
  stats := service_stats;
  chsize := stats.CacheWords; dkwrite := stats.SectorsWritten;
  dkread := stats.SectorsRead; chread := stats.CachedReads;
end;

end.

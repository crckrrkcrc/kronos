{ The terminal variant of T_REQUEST contains native pointers. Do not
  overlay the record on TXDRequest or assume identical alignment. }
procedure TPort.dispatch_disk(var r: TXDRequest; var data: array of Byte);
var req: T_REQUEST;
begin
  req := Default(T_REQUEST);
  req.f_op := r.Op;
  req.f_drn := r.Drn;
  if r.Op=rqSetSpec then begin
    req.f_dmode := Cardinal(r.DMode);
    req.f_dsecs := r.DSecs; req.f_ssc := r.SSC; req.f_secsize := r.SecSize;
    req.f_cyls := r.Cyls; req.f_heads := r.Heads;
    req.f_minsec := r.MinSec; req.f_maxsec := r.MaxSec;
    req.f_ressec := r.ResSec; req.f_precomp := r.Precomp; req.f_rate := r.Rate;
  end else if r.Op<>rqGetSpec then begin
    req.f_ofs := r.Ofs; req.f_pos := r.Pos; req.f_len := r.Len;
  end;
  requestIO(req,data);
  r.Res := Cardinal(req.f_res);
  if r.Op=rqGetSpec then begin
    r.DMode := LongInt(req.f_dmode);
    r.DSecs := req.f_dsecs; r.SSC := req.f_ssc; r.SecSize := req.f_secsize;
    r.Cyls := req.f_cyls; r.Heads := req.f_heads;
    r.MinSec := req.f_minsec; r.MaxSec := req.f_maxsec;
    r.ResSec := req.f_ressec; r.Precomp := req.f_precomp; r.Rate := req.f_rate;
  end else if r.Op<>rqSetSpec then r.Len := req.f_len;
end;

{ osFileSystem.m _get_spec, _mount, _unmount. Native buffers travel
  alongside the request since a Kronos ADDRESS is only one word. }
function TPortDisk.spec: Cardinal;
var r: TXDRequest; data: TBytes;
begin
  r := Default(TXDRequest);
  r.Op := rqGetSpec;
  data := nil;
  Result := owner.port_io(port,r,data,Self);
  if Result<>K_ok then Exit;
  if (r.SSC<7) or (r.SSC>12) or (r.DSecs<=0) then Exit(K_bad_parm);
  sector := 1 shl r.SSC;
  if (r.SecSize<>0) and (r.SecSize<>sector) then Exit(K_bad_parm);
  capacity := Int64(r.DSecs)*sector;
  protectedMedia := r.DMode and xdWriteProtected<>0;
end;

function TPortDisk.start(const image: IBlockDevice; writable,ro: Boolean): Cardinal;
var r: TXDRequest; data: TBytes; n: Integer;
begin
  backing := image;
  protectedMedia := not writable;
  Result := spec;
  if Result<>K_ok then Exit;
  n := Length(info);
  if n>sector then n := sector;
  SetLength(data,((n+3) div 4)*4);
  if n>0 then Move(info[1],data[0],n);
  r := Default(TXDRequest);
  r.Op := rqMount; r.Len := Length(data);
  Result := owner.port_io(port,r,data,Self);
  if Result<>K_ok then Exit;
  active := True;
  Result := spec;
  if Result<>K_ok then Exit;
  if protectedMedia and not ro then Exit(K_write_pro);
  protectedMedia := protectedMedia or ro;
end;

function TPortDisk.stop: Cardinal;
var r: TXDRequest; data: TBytes;
begin
  if not active then Exit(K_ok);
  r := Default(TXDRequest);
  r.Op := rqUnmount;
  data := nil;
  { EXC _unmount is a notification. The cache drain has already
    succeeded or the caller is rolling back a failed mount. }
  owner.port_io(port,r,data,Self);
  active := False;
  Result := K_ok;
end;

{ The image driver retains the sparse overlay reserved by TExcEdit. }
procedure TPortDisk.imageIO(var r: TXDRequest; var data: array of Byte);
begin
  case r.Op of
    rqGetSpec: begin
      r.SSC := 9; r.SecSize := xdSectorSize;
      r.DSecs := backing.Size div xdSectorSize;
      r.DMode := xdReady or xdWinchester;
      if protectedMedia then r.DMode := r.DMode or xdWriteProtected;
    end;
    rqMount,rqUnmount: ;
    rqRead: backing.ReadAt(Int64(r.Ofs)*xdSectorSize,data[0],Length(data));
    rqWrite:
      if protectedMedia then r.Res := K_write_pro
      else backing.WriteSectors(r.Ofs div 8,r.Ofs mod 8,r.Len,data[0]);
  else r.Res := K_inv_op end;
end;

function TPortDisk.GetSize: Int64;
begin Result := capacity end;

procedure TPortDisk.transfer(op: Integer; offset: Int64; var data: TBytes);
var code: Cardinal; first,count,i: Integer; single: TBytes;
  function request(start: Integer; var bytes: TBytes): Cardinal;
  var r: TXDRequest;
  begin
    r := Default(TXDRequest);
    r.Op := op; r.Ofs := start; r.Len := Length(bytes) div sector;
    try
      Result := owner.port_io(port,r,bytes,Self);
    except
      on EStreamError do Result := K_io_error;
      on EInOutError do Result := K_io_error;
    end;
    if (Result=K_ok) and (r.Len<>Length(bytes) div sector) then Result := K_io_error;
  end;
begin
  if not active or (offset<0) or (offset>capacity-Length(data)) or
     (offset mod sector<>0) or (Length(data) mod sector<>0) then
    raise EBlockDevice.Create('Invalid mounted disk transfer');
  first := offset div sector;
  count := Length(data) div sector;
  code := request(first,data);
  { Count physical sectors in the original request once, before retries. }
  if op=rqRead then Inc(owner.sectorsRead,count)
  else Inc(owner.sectorsWritten,count);
  { cash_read and update_dirty_block retry an I/O error one physical
    sector at a time. Never retry a protection or parameter error. }
  if code=K_io_error then begin
    SetLength(single,sector);
    for i:=0 to count-1 do begin
      if op=rqWrite then Move(data[i*sector],single[0],sector);
      code := request(first+i,single);
      if code<>K_ok then begin Inc(first,i); Break end;
      if op=rqRead then Move(single[0],data[i*sector],sector);
    end;
  end;
  if (code<>K_ok) and (op=rqWrite) then
    owner.syslog_write(Format(#10'DISK WRITE ERROR "%s"[%d] block=%.5d %.8x [sec%.5d err%.8x]'#10,
      [port.name,port.drn,Int64(first)*sector div PageBytes,Int64(code),first,Int64(code)]));
  if code<>K_ok then
    raise EBlockDevice.CreateFmt('Disk %s op %d sector %d failed (%x)',[port.name,op,first,Int64(code)]);
end;

procedure TPortDisk.ReadAt(offset: Int64; var buf; count: Integer);
var data: TBytes; skip: Integer;
begin
  skip := offset mod sector;
  SetLength(data,((skip+count+sector-1) div sector)*sector);
  transfer(rqRead,offset-skip,data);
  Move(data[skip],buf,count);
end;

procedure TPortDisk.Reserve(page: Cardinal; const original: TBytes);
begin
  if port.dead then raise EBlockDevice.Create('Driver removed');
  if protectedMedia then raise EBlockDevice.Create('Read-only disk');
  if backing<>nil then backing.Reserve(page,original);
end;

procedure TPortDisk.WriteSectors(page: Cardinal; first,count: Integer; const buf);
var data: TBytes; offset: Int64; skip,n: Integer;
begin
  if protectedMedia then raise EBlockDevice.Create('Read-only disk');
  offset := Int64(page)*PageBytes+first*512;
  skip := offset mod sector;
  n := count*512;
  SetLength(data,((skip+n+sector-1) div sector)*sector);
  if Length(data)<>n then transfer(rqRead,offset-skip,data);
  Move(buf,data[skip],n);
  transfer(rqWrite,offset-skip,data);
end;

procedure TPortDisk.Replace(const image: TBytes);
begin raise EBlockDevice.Create('Cannot format a mounted disk') end;

procedure TPortDisk.SaveNew(const path: string);
begin
  if backing=nil then raise EBlockDevice.Create('Driver has no image');
  backing.SaveNew(path);
end;

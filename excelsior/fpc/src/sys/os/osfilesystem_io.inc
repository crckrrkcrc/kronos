{ osFileSystem.read/write. The arena uses word addresses and byte offsets.
  Keep the transfer buffer bounded independently of EOF and request size. }
function TFileSystem.read_blocks(d: TDescriptor; fpos: Integer; buf: ADDRESS;
                                 bpos: Integer; var len: Integer): Cardinal;
const window = 4*4096;
var node: TFileNode; vol: IExVolume; data: TBytes; left,n,copied: Integer;
begin
  Result := table.Describe(d.h,node);
  if Result<>K_ok then Exit;
  if (node.Kind=nkDirectory) and not CanRead(table.User,node.Protection) then Exit(K_sec_vio);
  if node.Kind=nkEscape then Exit(K_unsuitable);
  if fpos>=Integer(node.Size) then begin
    len := 0;
    if fpos>Integer(node.Size) then Exit(K_no_data);
    Exit(K_ok);
  end;
  left := Integer(node.Size)-fpos;
  if left>len then left := len;
  if not k.memory.ValidBytes(buf,bpos,left) then Exit(K_bad_parm);
  vol := volumes.Device(node.Device);
  len := 0;
  if left<window then SetLength(data,left) else SetLength(data,window);
  while left>0 do begin
    n := Length(data);
    if n>left then n := left;
    copied := 0;
    Result := vol.ReadAt(node,fpos+len,data,0,n,copied);
    if copied>0 then k.memory.WriteBytes(buf,bpos+len,data[0],copied);
    Inc(len,copied);
    if Result<>K_ok then Exit;
    if copied<>n then Exit(K_io_error);
    Dec(left,copied);
  end;
end;

function TFileSystem.write_blocks(d: TDescriptor; fpos: Integer; buf: ADDRESS;
                                  bpos: Integer; var len: Integer): Cardinal;
var data: TBytes; left,n: Integer;
begin
  if d.fileDesc=nil then Exit(K_bad_desc);
  if LEtoN(d.fileDesc.i.mode) and 2<>0 then Exit(K_is_dir);
  left := len;
  len := 0;
  while left>0 do begin
    if fpos>=MaxFileBytes then Exit(K_too_large);
    n := 4096-fpos mod 4096;
    if n>left then n := left;
    SetLength(data,n);
    k.memory.ReadBytes(buf,bpos+len,data[0],n);
    Result := table.WriteAt(d.h,fpos,data);
    if Result<>K_ok then Exit;
    Inc(len,n); Inc(fpos,n); Dec(left,n);
  end;
  Result := K_ok;
end;

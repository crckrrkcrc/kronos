function TKernel.read_data(e: env_ptr): RawByteString;
var i,v: LongInt;
begin
  SetLength(Result,e^.words*4);
  for i:=0 to e^.words-1 do begin
    v := memory.ReadWord(e^.data+i);
    Move(v,Result[1+i*4],4);
  end;
end;

function TKernel.new_env(t: task_ptr; const name,data: RawByteString; priv: Boolean; textLen: Integer): Integer;
var e: env_ptr; a,n,i,v,storage: LongInt;
begin
  if not valid(t) then Exit(bad_desc);
  if not (t.status in normal) then Exit(ill_desc);
  acquire(t.lock);
  try
    e := t.env;
    while (e<>nil) and (e^.name<>name) do e := e^.next;
    n := Length(data) div 4;
    if (e=nil) or (e^.words<>n) then begin
      a := 0;
      if n>0 then begin
        memory.ALLOCATE(t.area,a,n);
        if a=0 then Exit(no_memory);
      end;
      if e=nil then begin
        memory.ALLOCATE(t.area,storage,6);
        if storage=0 then begin
          memory.DEALLOCATE(t.area,a,n);
          Exit(no_memory);
        end;
        New(e); e^.name := name; e^.storage := storage;
        e^.next := t.env; t.env := e;
      end else memory.DEALLOCATE(t.area,e^.data,e^.words);
      e^.data := a; e^.words := n;
    end;
    e^.priv := priv; e^.textLen := textLen;
    for i:=0 to n-1 do begin
      Move(data[1+i*4],v,4);
      memory.WriteWord(e^.data+i,v);
    end;
    Result := ok;
  finally release(t.lock) end;
end;

function TKernel.put_env(t: task_ptr; const name: RawByteString;
                         const data: array of LongInt; priv: Boolean): Integer;
var bytes: RawByteString;
begin
  SetLength(bytes,Length(data)*4);
  if Length(bytes)>0 then Move(data[0],bytes[1],Length(bytes));
  Result := new_env(t,name,bytes,priv,-1);
end;

function TKernel.put_str(t: task_ptr; const name,data: RawByteString; priv: Boolean): Integer;
begin
  Result := new_env(t,name,data+StringOfChar(#0,4-Length(data) mod 4),priv,Length(data));
end;

function TKernel.get_env(t: task_ptr; timeout: Integer; const name: RawByteString;
                         var data: RawByteString; var priv: Boolean): Integer;
var e: env_ptr;
begin
  if not valid(t) then Exit(bad_desc);
  if not acquire_del(timeout,t.lock) then Exit(busy);
  try
    data := ''; e := t.env;
    while (e<>nil) and (e^.name<>name) do e := e^.next;
    if e=nil then Exit(no_entry);
    data := read_data(e); priv := e^.priv;
    Result := ok;
  finally release(t.lock) end;
end;

function TKernel.del_env(t: task_ptr; const name: RawByteString): Integer;
var e,x: env_ptr;
begin
  if not valid(t) then Exit(bad_desc);
  if not (t.status in normal) then Exit(ill_desc);
  acquire(t.lock);
  try
    e := t.env; x := nil;
    while (e<>nil) and (e^.name<>name) do begin x := e; e := e^.next end;
    if e=nil then Exit(no_entry);
    if x=nil then t.env := e^.next else x^.next := e^.next;
    memory.DEALLOCATE(t.area,e^.data,e^.words);
    memory.DEALLOCATE(t.area,e^.storage,6);
    Dispose(e); Result := ok;
  finally release(t.lock) end;
end;

function TKernel.copy_env(f,t: task_ptr): Integer;
var e: env_ptr;
begin
  if not valid(f) then Exit(bad_desc);
  if not (f.status in normal) then Exit(ill_desc);
  if f=t then Exit(duplicate);
  acquire(f.lock);
  try
    Result := ok; e := f.env;
    while e<>nil do begin
      if not e^.priv then begin
        Result := new_env(t,e^.name,read_data(e),False,e^.textLen);
        if Result<>ok then Exit;
      end;
      e := e^.next;
    end;
  finally release(f.lock) end;
end;

function TKernel.show_env(t: task_ptr; entry,timeout: Integer;
                          var name,data: RawByteString; var priv: Boolean; textLen: PInteger): Integer;
var e: env_ptr;
begin
  if not valid(t) then Exit(bad_desc);
  if not (t.status in normal) then Exit(ill_desc);
  name := ''; data := '';
  { show_env ignores delay in osKernel.m. Only the host dispatcher
    has no execution stack on which to wait. }
  if not acquire_del(-1,t.lock) then Exit(busy);
  try
    e := t.env;
    while (e<>nil) and (entry>0) do begin e := e^.next; Dec(entry) end;
    if e=nil then Exit(no_entry);
    if textLen<>nil then textLen^ := e^.textLen;
    name := e^.name; data := read_data(e); priv := e^.priv;
    Result := ok;
  finally release(t.lock) end;
end;

procedure TKernel.set_debug(p: print_proc);
begin printer := p end;

procedure TKernel.debug_off;
begin printer := nil end;

procedure TKernel.print(const text: RawByteString);
begin if Assigned(printer) then printer(text) end;

procedure TKernel.vis(l: slice_ptr);
begin
  while l<>0 do begin
    print(Format('slice %d size %d',[l,memory.Slice(l)^.size]));
    l := memory.Slice(l)^.next;
  end;
end;

procedure TKernel.vis_common;
begin vis(memory.common) end;

procedure TKernel.vis_area(ar: AREA);
var a: PArea;
  procedure vis_block(b: block_ptr; const kind: string);
  begin
    while b<>0 do begin
      print(Format('%s %d size %d free %d',[kind,b,memory.Block(b)^.size,memory.Block(b)^.free]));
      vis(memory.Block(b)^.head);
      b := memory.Block(b)^.next;
    end;
  end;
begin
  a := memory.AreaAt(ar);
  if a=nil then Exit;
  print(Format('area %d total %d',[ar,a^.total]));
  vis_block(a^.busy,'busy'); vis_block(a^.work,'work');
end;

procedure TKernel.extract(var his: RawByteString; p: process);
begin
  if (p=nil) or (processes.IndexOf(p)<0) then begin his := '#ILLEGAL process'; Exit end;
  his := Format('#process: %p cause: [%2.2x] task %d status %d ticks %d',
                [Pointer(p),p.pp.T,p.task.id,p.status,p.ticks]);
  his := his+Format(' priority %d guard %d',[p.prio,p.guard])+LineEnding+
    Format('G=%8.8x L=%8.8x PC=%8.8x M=%8.8x S=%8.8x H=%8.8x XX=%8.8x',
           [p.pp.G,p.pp.L,p.pp.PC,Int64(p.pp.M),p.pp.S,p.pp.H,p.pp.XX]);
  if p.failure<>'' then his := his+LineEnding+p.failure;
end;

function TKernel.get_sys_parm(var n: Integer; var s: RawByteString): Boolean;
var i,j: Integer;
begin
  j := n;
  for i:=0 to params.Count-1 do
    if Copy(params[i],1,1)='$' then begin
      if j<=0 then begin s := params[i]; Inc(n); Exit(True) end;
      Dec(j);
    end;
  Result := False;
end;

procedure TKernel.set_mask(cpu: Integer; ws: Boolean);
begin
  mask := $800000FA;
  if cpu<>5 then mask := mask or 1;
  if ws and (cpu=6) then mask := mask or $1001;
end;

procedure TKernel.ini_scheduler;
var i: Integer; root: process;
begin
  task0 := task_ptr.Create; tasks.Add(task0);
  task0.magic := MAGIC; task0.opens := 999999;
  task0.status := running; task0.area := system_area;
  ini_mutex(task0.lock);
  for i:=0 to High(task0.inp) do begin
    task0.inp[i] := @task0.inputs[i]; task0.output[i] := @task0.outputs[i];
    ini_signal(task0.inp[i]^,0,0); ini_signal(task0.output[i]^,0,0);
  end;
  root := process.Create; processes.Add(root);
  root.magic := MAGIC; root.task := task0; root.status := _ready;
  root.node.prs := root; root.node.next := @root.node; root.pp.prs := root;
  root.pp.M := mask; root.r_time := -1; root.guard := 1;
  current := root; task0.prs := root;
end;

constructor TKernel.Create(words: Integer);
begin
  inherited Create;
  tasks := TList.Create; processes := TList.Create;
  params := TStringList.Create;
  set_mask(6,True);
  memory := TKernelMemory.Create(words);
  ini_scheduler;
  cur_id := 1;
  if put_str(task0,'NAME','Excelsior iV 1.31',True)<>ok then
    raise EOutOfMemory.Create('Cannot initialize task0');
end;

destructor TKernel.Destroy;
var i: Integer;
begin
  if processes<>nil then begin
    for i:=processes.Count-1 downto 0 do untie(@process(processes[i]).node);
    for i:=processes.Count-1 downto 0 do process(processes[i]).Free;
    processes.Free;
  end;
  if tasks<>nil then begin
    for i:=tasks.Count-1 downto 0 do task_ptr(tasks[i]).Free;
    tasks.Free;
  end;
  memory.Free; params.Free;
  inherited Destroy;
end;

{ A native service may be destroyed before the tasks using it exit.
  Unlink its finalizers without invoking them or yielding the dispatcher. }
procedure TKernel.detach_callbacks(owner: TObject);
var i: Integer; t: task_ptr; link: ^reso_ptr; r: reso_ptr;
begin
  if owner=nil then Exit;
  if TMethod(printer).Data=Pointer(owner) then debug_off;
  for i:=0 to tasks.Count-1 do begin
    t := task_ptr(tasks[i]);
    link := @t.reso;
    while link^<>nil do begin
      r := link^;
      if TMethod(r^.proc).Data<>Pointer(owner) then begin
        link := @r^.next;
        Continue;
      end;
      link^ := r^.next;
      memory.DEALLOCATE(t.area,r^.storage,2);
      Dispose(r);
    end;
  end;
end;

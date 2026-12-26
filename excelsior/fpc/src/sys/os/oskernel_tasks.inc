const
  processPrefix = 26; { Words preceding the hardware descriptor. }
  closureWords = min_size+400;
  alive = [task_new,loaded,task_ready,running];
  normal = alive+[stopped];

function valid(t: task_ptr): Boolean;
begin Result := (t<>nil) and (t.magic=MAGIC) end;

destructor task_ptr.Destroy;
var e: env_ptr; r: reso_ptr;
begin
  while env<>nil do begin e := env; env := e^.next; Dispose(e) end;
  while reso<>nil do begin r := reso; reso := r^.next; Dispose(r) end;
  inherited Destroy;
end;

procedure TKernel.new_process(proc,halt0: Cardinal; wsp: ADDRESS; size,owner: Integer;
                              ws: Boolean; var descriptor: ADDRESS);
begin
  descriptor := NewKronosProcess(memory,proc,halt0,wsp,size,owner,mask,ws);
end;

procedure TKernel.extract(var his: RawByteString; descriptor: ADDRESS);
begin his := ExtractKronos(memory,descriptor) end;

procedure TKernel.new_process(base: TEntry; wsp: ADDRESS; size: Integer; var p: process);
begin
  p := nil;
  if (wsp<=0) or (size<=30) or not Assigned(base) then Exit;
  memory.ReadWord(wsp+size-1);
  p := process.Create;
  processes.Add(p);
  p.entry := base; p.task := self_task;
  p.magic := MAGIC; p.r_time := -1;
  p.node.prs := p; p.node.next := @p.node;
  p.pp.prs := p; p.pp.M := mask;
  p.pp.L := wsp+9; p.pp.S := p.pp.L+5; p.pp.H := wsp+size-1;
  memory.WriteWord(p.pp.L+4,0);
end;

procedure tie_process(parent,p: process);
begin
  p.parent := parent;
  p.bro := parent.sons; parent.sons := p;
  p.server := parent.server;
end;

function TKernel.make_process1(var p: process; t: task_ptr; parent: process;
                              base: TEntry; size: Integer): Integer;
var wsp,n: ADDRESS;
begin
  p := nil;
  if (size<0) or (size>High(Integer)-min_size) or not Assigned(base) then Exit(bad_parm);
  Inc(size,min_size);
  memory.ALLOCATE(t.area,wsp,size);
  if wsp=0 then Exit(no_memory);
  memory.ALLOCATE(t.area,n,5);
  if n=0 then begin memory.DEALLOCATE(t.area,wsp,size); Exit(no_memory) end;
  new_process(base,wsp+processPrefix,size-processPrefix,p);
  if p=nil then begin
    memory.DEALLOCATE(t.area,n,5);
    memory.DEALLOCATE(t.area,wsp,size);
    Exit(bad_parm);
  end;
  p.wsp := wsp; p.storage := n; p.size := size;
  p.task := t; p.halt := t.inp[sig_stop];
  if parent<>nil then tie_process(parent,p);
  Result := ok;
end;

function TKernel.make_process(var p: process; base: TEntry; size: Integer): Integer;
begin Result := make_process1(p,self_task,current,base,size) end;

{ A system worker must outlive the task which registered its service. }
function TKernel.make_service(var p: process; base: TEntry; size: Integer): Integer;
begin
  Result := make_process1(p,task0,task0.prs,base,size);
  if Result=ok then p.halt := nil;
end;

function TKernel.rem_process(var p: process): Integer;
var child,l,victim: process; t: task_ptr;
begin
  if p=nil then Exit(ok);
  t := p.task;
  if (p.magic<>MAGIC) or (p.status<>_aborted) or (p=current) then Exit(bad_desc);
  while p.sons<>nil do begin
    child := p.sons;
    Result := rem_process(child);
    if Result<>ok then Exit;
  end;
  if p.parent<>nil then begin
    l := p.parent.sons;
    if l=p then p.parent.sons := p.bro
    else begin
      while (l<>nil) and (l.bro<>p) do l := l.bro;
      if l<>nil then l.bro := p.bro;
    end;
  end;
  if p.wsp<>0 then memory.DEALLOCATE(t.area,p.wsp,p.size);
  if p.storage<>0 then memory.DEALLOCATE(t.area,p.storage,5);
  processes.Remove(p);
  { The caller can pass t.main or t.prs directly as the var argument. }
  victim := p;
  p := nil;
  if t.main=victim then t.main := nil;
  if t.prs=victim then t.prs := nil;
  victim.Free;
  Result := ok;
end;

function TKernel.create_task(var t: task_ptr; father: task_ptr): Integer;
var ar: AREA; i: Integer;
begin
  t := nil;
  if not valid(father) then Exit(bad_desc);
  if not memory.new(ar) then Exit(no_memory);
  t := task_ptr.Create;
  t.area := ar; t.magic := MAGIC; t.opens := 1;
  t.id := cur_id; Inc(cur_id);
  t.user := current.task.user; t.status := task_new; t.ipr := True;
  ini_mutex(t.lock);
  for i:=0 to High(t.inp) do begin
    t.inp[i] := @t.inputs[i]; t.output[i] := @t.outputs[i];
    ini_signal(t.inp[i]^,0,0); ini_signal(t.output[i]^,0,0);
  end;
  memory.ALLOCATE(ar,t.wspX,closureWords);
  if t.wspX=0 then Result := no_memory
  else Result := make_process1(t.prs,t,nil,@header,128);
  if Result<>ok then begin
    memory.delete(ar); FreeAndNil(t); Exit;
  end;
  t.prs.halt := nil;
  t.parent := father; t.bro := father.sons; father.sons := t;
  tasks.Add(t);
  start(t.prs);
end;

function TKernel.run(t: task_ptr; proc: TEntry; size: Integer): Integer;
begin
  if not valid(t) then Exit(bad_desc);
  if t.status<>loaded then Exit(ill_desc);
  Result := make_process1(t.main,t,t.prs,proc,size);
  if Result=ok then t.status := task_ready;
end;

function TKernel.open(var t: task_ptr; father: task_ptr; id: Integer): Integer;
  function trav(root: task_ptr): task_ptr;
  var child: task_ptr;
  begin
    if root.id=id then Exit(root);
    child := root.sons;
    while child<>nil do begin
      Result := trav(child);
      if Result<>nil then Exit;
      child := child.bro;
    end;
    Result := nil;
  end;
begin
  t := nil;
  if not valid(father) then Exit(bad_desc);
  t := trav(father);
  if t=nil then Exit(no_entry);
  reopen(t); Result := ok;
end;

procedure TKernel.reopen(t: task_ptr);
begin if valid(t) then Inc(t.opens) end;

procedure TKernel.enqueue_closed(t: task_ptr);
begin
  if t.queued or (t.opens<>0) or (t.status<>killed) then Exit;
  t.queued := True;
  t.closeNext := closeq; closeq := t;
end;

procedure TKernel.close(var t: task_ptr);
begin
  if not valid(t) or (t.opens<=0) then Exit;
  Dec(t.opens);
  enqueue_closed(t);
end;

procedure TKernel.papa(t: task_ptr; var id: Integer);
begin
  id := -1;
  if not valid(t) then Exit;
  if t.status=killed then id := t.lastParent
  else if t.parent<>nil then id := t.parent.id;
end;

procedure TKernel.son(t: task_ptr; var id: Integer);
begin
  id := -1;
  if valid(t) and (t.sons<>nil) then id := t.sons.id;
end;

procedure TKernel.brother(t: task_ptr; var id: Integer);
begin
  id := -1;
  if not valid(t) then Exit;
  if t.status=killed then id := t.lastBrother
  else if t.bro<>nil then id := t.bro.id;
end;

function TKernel.final(t: task_ptr; proc: TEntry): Integer;
var r: reso_ptr; a: ADDRESS;
begin
  if not valid(t) then Exit(bad_desc);
  if not (t.status in alive) then Exit(ill_desc);
  if not acquire_del(-1,t.lock) then Exit(busy);
  try
    if not (t.status in alive) then Exit(ill_desc);
    memory.ALLOCATE(t.area,a,2);
    if a=0 then Exit(no_memory);
    New(r);
    r^.proc := proc; r^.storage := a; r^.next := t.reso; t.reso := r;
    Result := ok;
  finally release(t.lock) end;
end;

procedure TKernel.closure;
var r: reso_ptr; t: task_ptr; proc: TEntry;
begin
  t := self_task;
  while t.reso<>nil do begin
    r := t.reso; t.reso := r^.next; proc := r^.proc;
    memory.DEALLOCATE(t.area,r^.storage,2);
    Dispose(r);
    if Assigned(proc) then proc() else trap(K_mem_vio);
  end;
end;

procedure TKernel.kill(t: task_ptr);
var l: task_ptr;
begin
  if t.parent=nil then Exit;
  if t.parent.sons=t then t.parent.sons := t.bro
  else begin
    l := t.parent.sons;
    while (l<>nil) and (l.bro<>t) do l := l.bro;
    if l<>nil then l.bro := t.bro;
  end;
  t.lastParent := t.parent.id;
  if t.bro=nil then t.lastBrother := -1 else t.lastBrother := t.bro.id;
  t.bro := nil; t.parent := nil;
  t.status := killed;
  enqueue_closed(t);
  signal(t.output[sig_kill]^,High(Integer));
end;

procedure TKernel.header;
var t,l: task_ptr; no: Integer; normalExit: Boolean;
  function reaction(ignore: Boolean): Boolean;
  var p,child: process; done: signal_rec;
  begin
    while t.reso<>nil do begin
      { Like header.reaction in osKernel.m, reuse the task's reserved
        workspace even when the common arena is exhausted. Leave p.wsp
        zero so rem_process does not release the borrowed storage. }
      if (t.main<>nil) and (t.main.wsp=0) then begin
        p := t.main;
        if rem_process(p)<>ok then raise EInvalidOp.Create('Cannot retire closure');
      end;
      new_process(@closure,t.wspX+processPrefix,closureWords-processPrefix,p);
      p.size := closureWords;
      tie_process(current,p);
      t.main := p;
      ini_signal(done,0,0);
      p.halt := @done;
      start(p); wait(done);
      p.halt := nil;
      abort(p,True);
      { Keep the last closure as main. Release its descendants before
        reusing the task's one reserved workspace for a retry. }
      while p.sons<>nil do begin
        child := p.sons;
        if rem_process(child)<>ok then raise EInvalidOp.Create('Cannot release closure child');
      end;
      if not ignore and (p.pp.T<>K_halt) then Exit(False);
    end;
    Result := True;
  end;
begin
  t := self_task;
  set_prio(current,-1);
  repeat
    no := alt_wait(-1,t.inp);
    case no of
      sig_start:
        if t.status=task_ready then begin
          t.status := running; start(t.main);
          t.inp[sig_start] := nil;
        end;
      sig_ipr: begin
        if not t.ipr then begin
          l := t.sons;
          while l<>nil do begin send(l.inp[sig_ipr]^); l := l.bro end;
        end;
        t.ipr := True;
      end;
      sig_stop,sig_kill: begin
        if (no=sig_stop) and (t.status<>running) then Continue;
        normalExit := no=sig_kill;
        abort(current,True);
        if t.main<>nil then begin
          normalExit := normalExit or (t.main.pp.T=K_halt);
          if (t.status=running) and (t.main.pp.T=K_abort) and (t.res=0) then begin
            { osKernel.m stop: a positive argument count follows the result.
              Read only inside this process's allocated workspace. }
            if (t.main.pp.S>=t.main.wsp+processPrefix+9+5+2) and
               (t.main.pp.S<=t.main.wsp+t.main.size) and
               (memory.ReadWord(t.main.pp.S-1)>0) then
              t.res := memory.ReadWord(t.main.pp.S-2);
          end;
        end;
        t.status := stopped;
        if normalExit and reaction(no=sig_kill) then Break;
        if no=sig_kill then Break;
        signal(t.output[sig_stop]^,High(Integer));
      end;
    end;
  until False;
  l := t.sons;
  while l<>nil do begin send(l.inp[sig_kill]^); l := l.bro end;
  while t.sons<>nil do begin
    l := t.sons; reopen(l);
    wait(l.output[sig_kill]^); close(l);
  end;
  kill(t);
end;

procedure TKernel.dispose_task(t: task_ptr);
var i: Integer; p: process;
begin
  for i:=processes.Count-1 downto 0 do begin
    p := process(processes[i]);
    if p.task<>t then Continue;
    untie(@p.node);
    processes.Delete(i); p.Free;
  end;
  tasks.Remove(t);
  t.magic := 0;
  memory.delete(t.area);
  t.Free;
end;

procedure TKernel.task_manager;
var t: task_ptr;
begin
  while closeq<>nil do begin
    t := closeq; closeq := t.closeNext; t.closeNext := nil;
    t.queued := False;
    if t.opens=0 then dispose_task(t);
  end;
end;

{$I oskernel_commands.inc}
{$I oskernel_env.inc}

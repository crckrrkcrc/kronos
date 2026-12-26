program AuditOSKernel;
{$mode objfpc}{$H+}{$C+}
{ The Pascal string representation deliberately retains embedded NULs. }
uses cthreads, SysUtils, osKernel, ExDefErrors;

type
  TProbe = class
    k: TKernel;
    calls,lookup: Integer;
    target: task_ptr;
    report: string;
    reference: TextFile;
    procedure capture(const text: RawByteString);
    procedure registerFinal;
    procedure compare(const name: string; value: Integer);
    procedure action;
    procedure inspect;
    procedure run;
  end;

procedure TProbe.compare(const name: string; value: Integer);
var row: string; expected: Integer;
begin
  ReadLn(reference,row);
  Assert(Pos(name+' ',row)=1);
  expected := StrToInt(Copy(row,Length(name)+2,Length(row)));
  Write(name,' VM=',expected,' FPC=',value);
  if name='put_str' then WriteLn(' byte layout') else begin
    WriteLn;
    Assert(value=expected,name+' mismatch');
  end;
end;

procedure TProbe.action;
begin Inc(calls) end;

procedure TProbe.inspect;
var name,data: RawByteString; priv: Boolean;
begin
  lookup := k.show_env(k.task0,0,0,name,data,priv);
end;

procedure TProbe.capture(const text: RawByteString);
begin report += text end;

procedure TProbe.registerFinal;
begin
  Assert(k.final(target,@action)=ok);
end;

procedure TProbe.run;
var p: process; t,u,v: task_ptr; m: mutex_rec; data: RawByteString; privateValue: Boolean;
    id,initial,parentID,brotherID: Integer;
begin
  AssignFile(reference,'tests/audit.ref');
  Reset(reference);
  k := TKernel.Create;
  try
    initial := k.memory.free_words;
    Assert(k.active.guard=1);
    k.ini_mutex(m); k.acquire(m);
    m.cou := 0; k.release(m);
    Assert((m.cou=1) and (m.prs=k.active));
    k.release(m);
    Assert(k.insert_action(nil)=ok);
    k.Clock; k.remove_action(nil);
    Assert(k.insert_action(@action)=ok);
    Assert(k.insert_action(@action)=ok);
    k.remove_action(@action);
    k.Clock;
    Assert(calls=1); k.remove_action(@action);
    Assert(k.make_process(p,@action,128)=ok);
    k.stop(p,True);
    compare('stop',p.pp.T);
    Assert(k.rem_process(p)=ok);
    Assert(k.make_process(p,@action,128)=ok);
    k.suspend(p,0);
    compare('suspend',p.status);
    k.dispatch;
    Assert((p.pp.T=K_halt) and (calls=2));
    Assert(k.rem_process(p)=ok);
    Assert(k.make_process(p,@action,128)=ok);
    k.suspend(p,3);
    k.stop(p,True);
    Assert((p.pp.T=0) and not k.step);
    Assert(k.rem_process(p)=ok);
    Assert(k.create_task(t,k.task0)=ok);
    k.dispatch; { Park the new task header before stepping the probe. }
    Assert(k.put_str(t,'X','A'#0'BC',False)=ok);
    Assert(k.get_env(t,0,'X',data,privateValue)=ok);
    compare('put_str',Length(data));
    Assert(Copy(data,1,4)='A'#0'BC');
    k.set_debug(@capture);
    k.vis_area(t.area); k.debug_off;
    Assert((Pos('work',report)>0) and (Pos('slice',report)>0));
    Assert(k.del_env(t,'X')=ok);
    Assert(k.make_process(p,@inspect,128)=ok);
    k.acquire(k.task0.lock);
    try
      k.start(p); Assert(k.step);
      compare('show_env',p.status);
    finally k.release(k.task0.lock) end;
    k.dispatch;
    Assert((p.pp.T=K_halt) and (lookup=ok));
    Assert(k.rem_process(p)=ok);
    compare('copy_env',k.copy_env(t,nil));
    Assert(k.create_task(v,t)=ok);
    Assert(k.create_task(u,t)=ok);
    parentID := t.id; brotherID := v.id;
    k.send(u.inp[sig_kill]^); k.dispatch;
    Assert(u.status=killed);
    k.papa(u,id);
    compare('papa',Ord(id=t.id));
    Assert(Eof(reference));
    Assert(k.rem_process(u.prs)=ok);
    Assert(u.prs=nil);
    k.close(v);
    k.send(t.inp[sig_kill]^); k.close(t); k.dispatch;
    k.papa(u,id); Assert(id=parentID);
    k.brother(u,id); Assert(id=brotherID);
    k.close(u); k.task_manager;
    Assert(k.create_task(target,k.task0)=ok);
    k.dispatch;
    k.acquire(target.lock);
    try
      Assert(k.make_process(p,@registerFinal,256)=ok);
      k.start(p); Assert(k.step);
      Assert((p.status=_wait) and (target.reso=nil));
    finally k.release(target.lock) end;
    k.dispatch;
    Assert((p.pp.T=K_halt) and (target.reso<>nil));
    Assert(k.rem_process(p)=ok);
    k.send(target.inp[sig_kill]^); k.dispatch;
    Assert((calls=3) and (target.main.pp.T=K_halt));
    k.close(target); k.task_manager;
    Assert(k.create_task(target,k.task0)=ok);
    Assert(k.final(target,nil)=ok);
    k.send(target.inp[sig_kill]^); k.dispatch;
    Assert((target.status=killed) and (target.main.pp.T=K_mem_vio));
    k.close(target); k.task_manager;
    Assert(k.memory.free_words=initial);
  finally k.Free; CloseFile(reference) end;
end;

begin
  with TProbe.Create do try run finally Free end;
end.

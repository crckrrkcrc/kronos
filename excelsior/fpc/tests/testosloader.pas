program TestOSLoader;
{$mode objfpc}{$H+}{$C+}
uses cthreads, Classes, SysUtils, ExWordArena, osKernel, osLoader, ExTskEnv, ExDefErrors;

type
  TCommand = class;
  TRegistry = specialize TNativeRegistry<TCommand>;
  TCommand = class
    image: TRegistry.TImage;
    events: string;
    procedure run;
  end;

  TProbe = class
    k: TKernel;
    loader: TLoader;
    names: TStringList;
    events,expected,msg,broken: string;
    sharedG: ADDRESS;
    calls,stamp,impl: Integer;
    function edgeLookup(task: task_ptr; const name: string; var image: TBytes;
                        var G: ADDRESS; var tags: Cardinal): Integer;
    procedure edges;
    function lookup(task: task_ptr; const name: string; var image: TBytes;
                    var G: ADDRESS; var tags: Cardinal): Integer;
    procedure init(t: task_ptr; const name: string; G: ADDRESS);
    procedure kill(var t: task_ptr);
    procedure environment;
    procedure nativeChild;
    procedure native;
    procedure registryTest;
    procedure graph;
    procedure errors;
    procedure test;
  end;

{$I loadedge.inc}

function TProbe.lookup(task: task_ptr; const name: string; var image: TBytes;
                       var G: ADDRESS; var tags: Cardinal): Integer;
var f: TFileStream; path: string; pos: Integer;
begin
  tags := new_code;
  if (name='LoadCount') and (sharedG<>0) then begin
    G := sharedG; tags := unic; Exit(ok);
  end;
  if (broken='missing') and (name='LoadCount') then Exit(no_entry);
  path := 'build/osloader/'+name+'.cod';
  if not FileExists(path) then Exit(no_entry);
  f := TFileStream.Create(path,fmOpenRead);
  try
    SetLength(image,f.Size); f.ReadBuffer(image[0],f.Size);
  finally f.Free end;
  if name='LoadCount' then begin
    if broken='cycle' then begin
      { Add a self-import, a stack estimate and usercode to the MX image. }
      image[5*4] := 6; image[6*4] := 7;
      image[7*4] := 5; image[8*4] := 2; image[14*4] := 13;
      pos := Length(image);
      SetLength(image,pos+16);
      Move(image[4],image[pos],4);
      Move(image[64],image[pos+4],12);
    end;
    if broken='version' then image[0] := 3;
    if broken='cpu' then image[3] := 3;
    if broken='stamp' then image[4] := image[4] xor 1;
    if broken='short' then SetLength(image,65);
    if broken='name' then image[64] := Ord('X');
  end;
  Result := ok;
end;

procedure TProbe.init(t: task_ptr; const name: string; G: ADDRESS);
var c,counter: ADDRESS; n: Integer; tag: Char;
begin
  Assert(k.self_task=t);
  Assert(names.IndexOf(name)<0);
  names.Add(name);
  if name='LoadCount' then begin
    k.memory.WriteWord(G+2,40); Exit;
  end;
  if name='LoadA' then tag := 'A'
  else if name='LoadB' then tag := 'B'
  else if name='loadref' then tag := 'M'
  else Exit;
  loader.lookupModule(t,'LoadCount',c,counter);
  Assert(counter<>0);
  n := k.memory.ReadWord(counter+2)+1;
  k.memory.WriteWord(counter+2,n);
  events := events+tag+' '+IntToStr(n)+LineEnding;
end;

procedure TProbe.kill(var t: task_ptr);
begin
  if t.status<>killed then k.send(t.inp[sig_kill]^);
  k.close(t); k.dispatch; t := nil;
end;

procedure TProbe.environment;
const blob = #1#0#2#0#0#0#0#0;
var t: task_ptr; env,child: TExEnvironment; data: RawByteString;
    key,value: string; priv: Boolean; initial: Integer; entries: TStringArray;
begin
  initial := k.memory.free_words;
  Assert(k.create_task(t,k.task0)=ok);
  env := TExEnvironment.Create;
  try
    env.Put('USER','test');
    env.Put('secret','hidden',True);
    env.PutData('blob',blob,False);
    env.Attach(k,t);
    Assert(k.get_env(t,0,'USER',data,priv)=ok);
    Assert((data='test'+#0#0#0#0) and not priv);
    Assert(k.get_env(t,0,'secret',data,priv)=ok);
    Assert(priv and env.IsPrivate('secret'));
    Assert(env.Entry(0,key,value,priv) and (key='blob') and (value=blob));
    Assert(k.put_str(t,'USER','updated',False)=ok);
    Assert(env.Get('USER',value) and (value='updated'));
    env.Put('CD','/sys');
    Assert(k.get_env(t,0,'CD',data,priv)=ok);
    Assert(data='/sys'+#0#0#0#0);
    child := TExEnvironment.Create(env);
    try
      Assert(not child.Get('secret',value));
      Assert(child.GetData('blob',value) and (value=blob));
      Assert(child.Get('USER',value) and (value='updated'));
      child.Put('CD','/');
      Assert(env.Get('CD',value) and (value='/sys'));
    finally child.Free end;
    env.Remove('CD');
    Assert(k.get_env(t,0,'CD',data,priv)=no_entry);
    Assert(k.del_env(t,'USER')=ok);
    Assert(not env.Get('USER',value));
    env.Detach;
    kill(t);
    entries := env.Entries;
    Assert((Length(entries)=2) and (entries[0]='secret=hidden') and
           (entries[1]='blob='+blob) and env.IsPrivate('secret'));
    Assert(k.memory.free_words=initial);
  finally env.Free end;
end;

procedure TProbe.nativeChild;
var t: task_ptr; data: RawByteString; priv: Boolean;
begin
  t := k.self_task;
  Assert((t.parent=k.task0) and (t.status=running) and (t.loader<>0));
  Assert(k.get_env(t,0,'NAME',data,priv)=ok);
  Assert((Copy(data,1,5)='child') and not priv);
  names.Add('child');
end;

procedure TProbe.native;
var t: task_ptr; initial: Integer;
begin
  initial := k.memory.free_words;
  Assert(k.create_task(t,k.task0)=ok);
  Assert(loader.load_native(t,'',@nativeChild)=bad_parm);
  Assert(loader.load_native(t,'child',nil)=bad_parm);
  Assert(loader.load_native(t,'child',@nativeChild)=ok);
  Assert(loader.load_native(t,'again',@nativeChild)=ill_desc);
  Assert(loader.run(t,512)=ok);
  Assert(names.Count=0);
  k.send(t.inp[sig_start]^); k.dispatch;
  Assert((t.status=killed) and (names.Count=1) and (names[0]='child'));
  kill(t);
  Assert(k.memory.free_words=initial);
  names.Clear;
end;

procedure TCommand.run;
begin
  image.Run(Self);
end;

procedure initDependency(cmd: TCommand);
begin
  Assert(cmd.image.Slot('command',0)^.WordValue=0);
  cmd.image.Slot('command',0)^.WordValue := 17;
  Inc(cmd.image.Slot('shared',0)^.WordValue);
  cmd.events += 'I';
end;

procedure executeCommand(cmd: TCommand);
begin
  Assert(cmd.image.Slot('command',0)^.WordValue=17);
  cmd.events += 'M';
end;

procedure finishDependency(cmd: TCommand);
begin
  cmd.events += 'F';
end;

procedure TProbe.registryTest;
var registry: TRegistry; commands: array[0..1] of TCommand;
    tasks: array[0..1] of task_ptr; i,initial: Integer;
begin
  initial := k.memory.free_words;
  registry := TRegistry.Create;
  try
    registry.RegisterShared('shared',1);
    registry.RegisterModule('dep',['shared','command'],0,@initDependency,@finishDependency);
    registry.RegisterModule('command',['dep','shared','dep'],1,nil,nil,@executeCommand);
    registry.RegisterModule('unused',[],0);
    for i := 0 to 1 do begin
      commands[i] := TCommand.Create;
      commands[i].image := registry.Link('command');
      Assert(commands[i].image.HasModule('dep') and not commands[i].image.HasModule('unused'));
      Assert(k.create_task(tasks[i],k.task0)=ok);
      Assert(loader.load_native(tasks[i],'command',@commands[i].run)=ok);
      Assert(loader.run(tasks[i],512)=ok);
    end;
  finally registry.Free end;
  for i := 0 to 1 do k.send(tasks[i].inp[sig_start]^);
  k.dispatch;
  for i := 0 to 1 do begin
    Assert((tasks[i].status=killed) and (commands[i].events='IMF'));
    Assert(commands[i].image.Slot('shared',0)^.WordValue=2);
    kill(tasks[i]);
    commands[i].image.Free;
    commands[i].Free;
  end;
  Assert(k.memory.free_words=initial);
  WriteLn('osLoader: native cyclic imports, shared and private globals, registry lifetime OK');
end;

procedure TProbe.graph;
var t,u: task_ptr; c,g,other: ADDRESS; image: UNPACKED; initial: Integer;
begin
  initial := k.memory.free_words;
  Assert(k.create_task(t,k.task0)=ok);
  Assert(loader.run(t,256)=ill_desc);
  if loader.load(t,'loadref',@lookup,msg)<>ok then raise Exception.Create(msg);
  Assert(t.status=loaded);
  Assert(loader.load(t,'loadref',@lookup,msg)=ill_desc);
  loader.lookupModule(t,'loadref',c,g);
  Assert((c<>0) and (g<>0));
  loader.unpack(g,image);
  Assert((image.code=c) and (Length(image.proc)=1) and (image.proc[0]=4));
  Assert((Length(image.exts)=5) and (Length(image.cmds)=24));
  Assert(PAnsiChar(@image.pool[0])='loadref');
  loader.lookupModule(t,'LoadA',c,other);
  Assert(k.memory.ReadWord(image.exts[4])=other);
  loader.lookupModule(t,'BIO',c,g);
  Assert(k.memory.ReadWord(c+10)=1);
  Assert(k.memory.ReadWord(g+k.memory.ReadWord(c+16+k.memory.ReadWord(c+3)+k.memory.ReadWord(c+4)))<>0);
  Assert(k.create_task(u,t)=ok);
  loader.lookupModule(u,'LoadCount',c,sharedG);
  Assert(sharedG<>0);
  Assert(loader.load(u,'LoadA',@lookup,msg)=ok);
  loader.lookupModule(u,'LoadA',c,g);
  Assert(g<>other);
  loader.unpack(g,image);
  Assert(k.memory.ReadWord(image.exts[2])=sharedG);
  kill(u); sharedG := 0;
  Assert(loader.run(t,512)=ok);
  Assert(t.status=task_ready);
  k.send(t.inp[sig_start]^);
  k.dispatch;
  if t.main.failure<>'' then raise Exception.Create(t.main.failure);
  Assert(t.status=killed);
  Assert(names.Count=24);
  Assert(events=expected);
  kill(t);
  Assert(k.memory.free_words=initial);
  WriteLn('osLoader: 24 linked MX modules, 3/3 native initialization events match VM');
end;

procedure TProbe.errors;
const cases: array[0..5] of string = ('missing','stamp','version','cpu','short','name');
      codes: array[0..5] of Integer = (no_entry,K_inconsistency,K_ill_vers,K_ill_vers,K_inconsistency,K_inconsistency);
var t,u: task_ptr; i,initial: Integer; c,g,copyCode,copyG: ADDRESS;
begin
  initial := k.memory.free_words;
  for i:=0 to High(cases) do begin
    broken := cases[i];
    Assert(k.create_task(t,k.task0)=ok);
    Assert(loader.load(t,'LoadA',@lookup,msg)=codes[i]);
    Assert((t.status=loaderr) and ((msg='')=(broken='missing')));
    kill(t);
    Assert(k.memory.free_words=initial);
  end;
  Assert(k.create_task(t,k.task0)=ok);
  broken := '';
  Assert(loader.load(t,'LoadCount',@lookup,msg)=ok);
  loader.lookupModule(t,'LoadCount',c,sharedG);
  Assert(k.create_task(u,k.task0)=ok);
  Assert(loader.load(u,'LoadCount',@lookup,msg)=busy);
  kill(u); sharedG := 0;
  kill(t);
  broken := 'cycle';
  names.Clear;
  Assert(k.create_task(t,k.task0)=ok);
  Assert(loader.load(t,'LoadCount',@lookup,msg)=ok);
  Assert(t.mucode=13);
  Assert(loader.run(t,512)=ok);
  Assert(t.main.pp.H-t.main.pp.L=512+6+2*7+min_size-26-9-1);
  k.send(t.inp[sig_start]^); k.dispatch;
  Assert((t.status=killed) and (names.Count=1) and (names[0]='LoadCount'));
  kill(t);
  Assert(loader.load(nil,'LoadA',@lookup,msg)=bad_desc);
  Assert(loader.load_codes(nil,'LoadA',@lookup,msg)=bad_desc);
  Assert(loader.run(nil,0)=bad_desc);
  loader.lookupModule(nil,'LoadCount',c,g);
  Assert((c=0) and (g=0));
  broken := 'missing';
  Assert(loader.load_codes(k.task0,'LoadA',@lookup,msg)=no_entry);
  loader.lookupModule(k.task0,'LoadA',c,g);
  Assert((c=0) and (g=0) and (k.memory.free_words=initial));
  broken := '';
  Assert(loader.load_codes(k.task0,'LoadA',@lookup,msg)=ok);
  loader.lookupModule(k.task0,'LoadCount',c,g);
  Assert((c<>0) and (g=0));
  Assert(loader.load_codes(k.task0,'LoadA',@lookup,msg)=ok);
  { lookup explicitly returned new_code again. The newest copy wins. }
  loader.lookupModule(k.task0,'LoadCount',copyCode,g);
  Assert((copyCode<>0) and (copyCode<>c) and (g=0));
  c := copyCode;
  { A previously decoded image must still pass version checks on reuse. }
  i := k.memory.ReadWord(c);
  k.memory.WriteWord(c,3);
  Assert(k.create_task(t,k.task0)=ok);
  Assert(loader.load(t,'LoadCount',@lookup,msg)=K_ill_vers);
  Assert(msg='illegal version "LoadCount"');
  kill(t);
  k.memory.WriteWord(c,i);
  broken := 'missing';
  Assert(k.create_task(t,k.task0)=ok);
  Assert(k.create_task(u,k.task0)=ok);
  Assert(loader.load(t,'LoadCount',@lookup,msg)=ok);
  Assert(loader.load(u,'LoadCount',@lookup,msg)=ok);
  loader.lookupModule(t,'LoadCount',copyCode,g);
  Assert((copyCode=c) and (g<>0));
  loader.lookupModule(u,'LoadCount',copyCode,copyG);
  Assert((copyCode=c) and (copyG<>0) and (copyG<>g));
  k.memory.WriteWord(g+2,123);
  Assert(k.memory.ReadWord(copyG+2)=0);
  kill(t); kill(u);
  WriteLn('osLoader: version, CPU, dates, names, sharing, rollback and code cache OK');
end;

procedure TProbe.test;
var line: string;
begin
  while not EOF do begin ReadLn(line); expected := expected+line+LineEnding end;
  k := TKernel.Create;
  loader := TLoader.Create(k);
  names := TStringList.Create;
  try
    environment;
    native;
    registryTest;
    loader.OnInit := @init;
    edges;
    graph;
    errors;
  finally names.Free; loader.Free; k.Free end;
end;

begin
  with TProbe.Create do try test finally Free end;
end.

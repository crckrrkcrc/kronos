program TestSystemBoot;
{$mode objfpc}{$H+}{$C+}
uses cthreads, SysUtils, osKernel, osLoader, osBoot, osFileSystem;

procedure Inspect(const Volume: IExVolume; User: Word; Kernel: TKernel; Loader: TLoader);
var T: task_ptr; Raw: RawByteString; PrivateEntry: Boolean;
begin
  T := Kernel.self_task;
  Assert((T.parent=Kernel.task0) and (T.status=running));
  Assert(Kernel.get_env(T,0,'ARGS',Raw,PrivateEntry)=ok);
  Assert(PrivateEntry and (Raw=#0#0#0#0));
  Assert(Kernel.get_env(T,0,'NAME',Raw,PrivateEntry)=ok);
  Assert(PrivateEntry and (Raw='shell'#0#0#0));
end;

begin
  BootShell(ParamStr(1),'',@Inspect,False);
  WriteLn('system.run: task0 parent and private shell arguments OK');
end.

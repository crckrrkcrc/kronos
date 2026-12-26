unit ExdefTasks;
{$mode objfpc}{$H+}
interface
uses ExKronos;
const
  K_new = 1;
  K_loaded = 2;
  K_loaderr = 3;
  K_ready = 4;
  K_running = 5;
  K_stopped = 6;
  K_killed = 7;
const
  K_start = 0;
  K_stop = 1;
  K_kill = 2;
  K_ipr = 3;
  K_suspend = 4;
  K_resume = 5;
implementation
end.

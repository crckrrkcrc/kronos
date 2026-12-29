unit ExArmServices;
{$mode objfpc}{$H+}
interface

{ ABI 7 command stubs. The GUI slots stay reserved on serial builds. }
const
  SysGetEnv = 1;
  SysEnvAt = 2;
  SysWrite = 3;
  SysWriteNumber = 4;
  SysFail = 5;
  SysOpenDir = 6;
  SysReadDir = 7;
  SysYield = 8;
  SysListMx = 9;
  SysGui = 10;
  SysChange = 11;
  SysOpenInput = 12;
  SysReadInput = 13;
  SysCloseInput = 14;
  SysDiskUsage = 15;
  SysHasFlag = 16;
  SysClock = 17;
  SysExecArgs = 18;
  SysCopy = 19;
  SysFile = 20;
  SysMove = 21;
  SysAdmin = 22;
  SysClockOp = 23;
  SysPatch = 24;
  SysArgumentNumber = 31;
  SysArgumentValue = 32;

implementation
end.

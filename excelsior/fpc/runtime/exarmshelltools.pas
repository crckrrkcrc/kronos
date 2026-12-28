unit ExArmShellTools;
{$mode objfpc}{$H+}
interface

{ Each service belongs to the utility selected by the shell. Results that
  contain pointers borrow user scratch space until the next string export.
  shWrite and shNumber preserve these strings. }
const
  shDelay = 16;
  shInteger = 17;
  shHeap = 18;
  shHistory = 19;
  shWait = 20;
  shStop = 21;
  shKill = 22;
  shTaskId = 23;
  shJob = 24;
  shTasks = 25;
  shTask = 26;
  shMount = 27;
  shUnmount = 28;
  shLoadOptions = 29;
  shLoadCode = 30;
  shMaxDelay = 31;
  shLastError = 32;
  shTaskById = 33;

type
  TToolHeap = record
    Total,Free,Busy: Cardinal;
  end;
  TToolTask = record
    Id,Parent,StackBytes,CodeBytes,OpenFiles: LongInt;
    Mine,Privileged,Tty: LongBool;
    Name,State,UserName,GroupName,Elapsed,Info: PAnsiChar;
  end;
  TToolMount = record
    Dir,Device,LabelText: PAnsiChar;
  end;
  TToolLoad = record
    Count,Father: LongInt;
    Help: LongBool;
  end;

implementation
end.

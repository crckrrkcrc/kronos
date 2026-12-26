DEFINITION MODULE Scheduler;
FROM SYSTEM IMPORT ADDRESS;
TYPE ProcessId = ADDRESS;
     Signal;
     Gate;
VAR TimeSignal: Signal;
PROCEDURE Wait(VAR s: Signal);
PROCEDURE Send(VAR s: Signal);
PROCEDURE InitSignal(VAR s: Signal);
PROCEDURE EnterGate(VAR g: Gate);
PROCEDURE ExitGate(VAR g: Gate);
PROCEDURE InitGate(VAR g: Gate);
PROCEDURE MyTask(): ProcessId;
PROCEDURE Sleep(n: INTEGER);
END Scheduler.

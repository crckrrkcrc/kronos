unit ExArmPatch;
{$mode objfpc}{$H+}
interface

{ One XD file per invocation. Offsets and lengths are in bytes. }
const
  pmOpen = 0;
  pmRead = 1;
  pmWrite = 2;
  pmClose = 3;
  pmSize = 4;
  pmModify = 0;
  pmReadWrite = 1;
  pmWriteOnly = 2;
  pmNewClock = 3;
  patchChunk = 4096;

type
  TPatchRequest = record
    Data: Pointer;
    Count: LongInt;
  end;
implementation
end.

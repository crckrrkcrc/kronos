unit ExArmFile;
{$mode objfpc}{$H+}
interface

{ FileOp receives an operation, a scalar (limit, offset or directory index)
  and a pointer to a fixed-size request. Handles remain local to each SVC. }
const
  afUsage = 0;
  afSize = 1;
  afRead = 2;
  afCreate = 3;
  afMatch = 4;
  MaxTransfer = 65536;

type
  PArmFileRequest = ^TArmFileRequest;
  TArmFileRequest = record
    Path: PAnsiChar;
    Buffer: Pointer;
    Count: LongInt;
  end;
  TArmVolume = record
    Blocks,FreeBlocks,Files,FreeFiles: Cardinal;
  end;

implementation
end.

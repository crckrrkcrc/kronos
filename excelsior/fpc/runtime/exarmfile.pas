unit ExArmFile;
{$mode objfpc}{$H+}
interface

{ FileOp receives an operation, a scalar (limit, offset or directory index)
  and a pointer to a fixed-size request unless noted. Handles stay in SYS. }
const
  afUsage = 0;
  afSize = 1;
  afRead = 2;
  afCreate = 3;
  afMatch = 4;
  { No request. The index selects a batch of public /graph assets. Return
    the number examined, including existing files that were left alone. }
  afInstallBatch = 5;
  ExampleBatch = 16;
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

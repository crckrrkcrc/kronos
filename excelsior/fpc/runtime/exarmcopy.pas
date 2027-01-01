unit ExArmCopy;
{$mode objfpc}{$H+}
interface

{ cmStart accepts a UTF-8 pattern, sets Mode to the parser offset on
  failure. cmAdvance returns one, zero (end) or a defErrors code.
  cmNext returns one or zero.
  cmSubstitute takes Value=0 for the current entry and 1 for the directory.
  Returned paths share the directory-entry scratch buffer.
  cmStop takes an exit status. Zero returns normally, other values report HALT.
  cmReadKey returns a byte. At EOF it returns zero for Value=0 or -1 for Value=1. }
const
  cmStart = 0;
  cmAdvance = 1;
  cmNext = 2;
  cmSubstitute = 3;
  cmStat = 4;
  cmLimit = 5;
  cmOwner = 6;
  cmCheck = 7;
  cmStop = 8;
  cmInteractive = 9;
  cmReadKey = 10;
  cmFlush = 11;
  cmTransfer = 12;
  cmMakeDir = 13;
  cmUnlink = 14;
  cmDiagnostic = 15;
  cmPrepare = 16;
  cmWriteDevice = 17;
  { With Value=1, a missing virtual medium returns copyMissing. }
  cmReadDevice = 18;
  cmOpen = 19;
  cmCreate = 20;
  cmRead = 21;
  cmWrite = 22;
  cmClose = 23;
  cmCanCreate = 24;
  cmEncode = 25;
  cmResize = 26;
  cmDecode = 27;
  cmVerify = 28;
  cmBasename = 29;
  { Begin with Value = size, then cmWrite with Value = 0 and sequential
    offsets. Only a complete buffer can replace the destination. }
  cmBeginReplace = 30;
  cmCommitReplace = 31;
  { Returns bytes read, or -1 with the error code in Request.Mode. }
  cmTryRead = 32;
  { cmIpr needs no request. cmRunTemplate runs the cmd argument for the
    active walk entry only. cmTryCreate clears the staging buffer
    even on failure and returns the status of CheckCreate. }
  cmIpr = 33;
  cmRunTemplate = 34;
  cmTryCreate = 35;
  { Display Source followed by the file error Value, Target and a newline. }
  cmFileError = 36;
  { cmPublishDisk binds Target to a file-backed disk called Source.
    Value is the sector count. cmPublishMessages publishes the open
    buffer as Source. Both registrations belong to this invocation.
    cmReadMessages loads a published catalog into the file buffer.
    cmCommand submits a command line under the current task's identity.
    cmHistory exports a task description in Target or returns zero. }
  cmPublishDisk = 37;
  cmPublishMessages = 38;
  cmReadMessages = 39;
  cmCommand = 40;
  cmHistory = 41;
  { Compare Source and Target in the caller's file table.
    Missing entries are distinct. Other lookup errors stop the operation. }
  cmSameFile = 42;

  copyInPlace = 1;
  copyVerify = 2;
  copyCreated = 4;
  copyModified = 8;
  copyRights = 16;
  copyHidden = 32;
  copyExisting = 64;
  copyExclusive = 128;
  copyChunk = 4096;
  copyReadChunk = 64*1024;
  copyMaxBytes = 32*1024*1024;
  copyBadName = $83;
  copyBadParam = $84;
  copyDuplicate = $8D;
  copyMissing = $8F;
  copyNotDir = $A2;
  copyNoData = $A3;
  copyBadFS = $A4;
  copyTooLarge = $A5;
  copyNoSpace = $A7;

type
  TCopyRequest = record
    Source,Target,Name: PAnsiChar;
    Modified,Created,Mode,Flags,Owner: LongInt;
    Hidden,Directory,Special,Copied: LongBool;
    Data: Pointer;
    Offset,Count,Size: LongInt;
  end;

implementation
end.

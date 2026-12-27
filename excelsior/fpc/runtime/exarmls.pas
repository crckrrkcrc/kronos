unit ExArmLs;
{$mode objfpc}{$H+}
interface

{ No kernel pointers or managed fields cross the directory walk API.
  Directory names and account names use the guest's KOI8-R encoding. }
const
  lmIsTty = 0;
  lmAfter = 1;
  lmBefore = 2;
  lmClock = 3;
  lmStart = 4;
  lmDirectory = 5;
  lmEntry = 6;
  lmAttr = 7;
  lmCreated = 8;
  lmUser = 9;
  lmGroup = 10;
  lmCalendar = 11;
  lmWrite = 12;
  lmFinish = 13;
  lmStop = 14;
  lmError = 15;

type
  TListDate = record
    Year,Month,Day,Hour,Minute,Second: LongInt;
  end;
  TListAttrs = record
    Stamp,Error,Kind,Links,Inode,UserId,GroupId,Bytes: LongInt;
    Protection: Cardinal;
  end;

implementation
end.

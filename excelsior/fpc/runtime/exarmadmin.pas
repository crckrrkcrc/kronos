unit ExArmAdmin;
{$mode objfpc}{$H+}
interface

{ AdminOp accepts UTF-8 paths, returns a defErrors status. Output names
  and mount labels use the same scratch space as directory walk entries. }
const
  amStat = 0;
  amAccess = 1;
  amOwner = 2;
  amMakeNode = 3;
  amMount = 4;
  amUnmount = 5;
  amCheckDevice = 6;
  amFormat = 7;
  { Console translation uses one complete 256-byte table. }
  amKeyboardRead = 8;
  amKeyboardWrite = 9;
  { Install a complete checked batch, with superuser credentials only. }
  amAccounts = 10;
  amCanEditAccounts = 11;

type
  TArmAccount = record
    Kind: AnsiChar;
    Id,Group,Priv: Byte;
    Name: array[0..7] of AnsiChar;
    Password: array[0..7] of AnsiChar;
    Command: array[0..255] of AnsiChar;
  end;
  TAdminRequest = record
    Path,Name: PAnsiChar;
    Mode,Owner: LongInt;
  end;

implementation
end.

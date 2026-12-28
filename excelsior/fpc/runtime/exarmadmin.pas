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

type
  TAdminRequest = record
    Path,Name: PAnsiChar;
    Mode,Owner: LongInt;
  end;

implementation
end.

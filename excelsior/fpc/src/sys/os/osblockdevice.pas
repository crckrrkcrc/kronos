unit osBlockDevice;
{$mode objfpc}{$H+}
interface
uses Classes, SysUtils;

const PageBytes = 4096;

type
  EBlockDevice = class(EStreamError);

  { Reads stay within one page. Reserve must provide storage for subsequent
    sector writes without changing the visible bytes. On a failed transfer
    raise EBlockDevice before reporting success to the cache. }
  IBlockDevice = interface
    function GetSize: Int64;
    procedure ReadAt(offset: Int64; var buf; count: Integer);
    procedure Reserve(page: Cardinal; const original: TBytes);
    procedure WriteSectors(page: Cardinal; first,count: Integer; const buf);
    procedure Replace(const image: TBytes);
    procedure SaveNew(const path: string);
    property Size: Int64 read GetSize;
  end;

  { A disk published by a live session task has no host output path. }
  ILiveDisk = interface(IBlockDevice)
    function Sync: Cardinal;
    procedure Disconnect;
  end;

implementation
end.

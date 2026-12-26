unit ExCodeTypes;
{$mode objfpc}{$H+}
interface
uses SysUtils;

type
  TCodeImport = record
    Name: string;
    Stamp: Cardinal;
    Target: Integer;
  end;
  TCodeModule = record
    Name,Path: string;
    Missing: string;
    NativeBody: Boolean;
    Data: TBytes;
    Flags,Stamp,Tag: Cardinal;
    Pool,Code,Globals,Procs,Multi,Extra: Integer;
    Imports: array of TCodeImport;
  end;

implementation
end.

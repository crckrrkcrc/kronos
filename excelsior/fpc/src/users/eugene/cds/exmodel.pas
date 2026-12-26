unit ExModel;
{$mode objfpc}{$H+}{$codepage utf8}
interface
uses SysUtils;
type
  TTag = (signal,pin,externalpin,chip,chiptype,conductor,bus,picture);
  TModel = class
    Name: RawByteString;
    Tag: TTag;
    All: array of TModel;
  end;
  EModel = class(Exception);
  { The provider owns model objects, including those returned by NewChip.
    A command only borrows them for the duration of Run. }
  TModelIO = class
    function ReadModel(const Name: string): TModel; virtual; abstract;
    procedure Print(const Text: string); virtual; abstract;
  end;
  TExchange = class(TModelIO)
    function NewChip(const Name: string): TModel; virtual; abstract;
    procedure WriteModel(M: TModel); virtual; abstract;
  end;
  TOptions = record
    Name,Arg: string;
    Flags: set of AnsiChar;
  end;

function ScanFlags(const Args: array of string; Limit: Integer = 15): TOptions;

implementation

function ScanFlags(const Args: array of string; Limit: Integer): TOptions;
var S: string;
    I,N: Integer;
begin
  Result := Default(TOptions);
  N := 0;
  for S in Args do
    if Copy(S,1,1) = '-' then
    begin
      for I := 2 to Length(S) do Include(Result.Flags,S[I]);
    end
    else
    begin
      case N of
        0: Result.Name := Copy(S,1,Limit);
        1: Result.Arg := Copy(S,1,Limit);
      end;
      Inc(N);
    end;
end;
end.

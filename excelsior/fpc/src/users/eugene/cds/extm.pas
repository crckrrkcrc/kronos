unit ExTm;
{$mode objfpc}{$H+}
interface
uses ExModel;
type
  TEmulator = class(TModelIO)
    procedure CalculateState(M: TModel); virtual; abstract;
    procedure Emulate(M: TModel); virtual; abstract;
  end;
procedure Run(IO: TEmulator; const Args: array of string);

implementation

procedure Run(IO: TEmulator; const Args: array of string);
var Opt: TOptions;
    M: TModel;
begin
  Opt := ScanFlags(Args);
  if (Opt.Name = '') or ('h' in Opt.Flags) then
  begin
    IO.Print('tm <model name>'#10);
    Exit;
  end;
  try
    M := IO.ReadModel(Opt.Name);
    IO.CalculateState(M);
    IO.Emulate(M);
  except
    on E: EModel do IO.Print(E.Message+#10);
  end;
end;
end.

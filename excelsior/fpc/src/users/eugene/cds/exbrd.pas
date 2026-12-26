unit ExBrd;
{$mode objfpc}{$H+}{$codepage utf8}
interface
uses ExModel;
type
  TBrdIO = class(TExchange)
    procedure ReadBRD(M: TModel); virtual; abstract;
    procedure WriteBRD(M: TModel); virtual; abstract;
  end;
  TBrdVersion = (cds,ped);
procedure Run(IO: TBrdIO; const Args: array of string; Version: TBrdVersion);

implementation

procedure Run(IO: TBrdIO; const Args: array of string; Version: TBrdVersion);
var Opt: TOptions;
    M: TModel;
begin
  Opt := ScanFlags(Args);
  try
    if 'r' in Opt.Flags then
    begin
      M := IO.NewChip(Opt.Name);
      if Version = cds then Exit; { cds and ped.10 explicitly HALT here }
      IO.ReadBRD(M);
      IO.WriteModel(M);
    end
    else if 'w' in Opt.Flags then IO.WriteBRD(IO.ReadModel(Opt.Name))
    else IO.Print('brd <name> -r'#10'  чтение brd файла'#10+
                  'brd <name> -w'#10'  запись brd файла'#10);
  except
    on E: EModel do IO.Print(E.Message+#10);
  end;
end;
end.

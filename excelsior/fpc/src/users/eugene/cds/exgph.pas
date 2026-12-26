unit ExGph;
{$mode objfpc}{$H+}{$codepage utf8}
interface
uses ExModel;
type
  TGphIO = class(TExchange)
    procedure ReadGPH(M: TModel; const Path: string); virtual; abstract;
    procedure WriteGPH(const Path: string; M: TModel); virtual; abstract;
    procedure View(const Path: string); virtual; abstract;
    procedure Save(const Name: string); virtual; abstract;
    procedure Restore(const Name: string); virtual; abstract;
    procedure ReadString(const Prompt: string; var S: string); virtual; abstract;
  end;
procedure Run(IO: TGphIO; const Args: array of string);

implementation

procedure Run(IO: TGphIO; const Args: array of string);
var Opt: TOptions;
    M: TModel;
    Path,Tech: string;
begin
  Opt := ScanFlags(Args);
  Path := Copy(Opt.Name+'.gph',1,15);
  try
    if 'r' in Opt.Flags then
    begin
      M := IO.NewChip(Opt.Name);
      IO.ReadGPH(M,Path);
      IO.WriteModel(M);
      if 't' in Opt.Flags then IO.Save(Opt.Name);
    end
    else if 'w' in Opt.Flags then
    begin
      if 't' in Opt.Flags then
      begin
        Tech := Opt.Name;
        IO.ReadString('Имя файла с описанием технологии: ',Tech);
        IO.Print(#10);
        IO.Restore(Tech);
      end;
      IO.WriteGPH(Path,IO.ReadModel(Opt.Name));
    end
    else if 'v' in Opt.Flags then IO.View(Path)
    else IO.Print('gph <name> -rt'#10'  чтение gph файла'#10+
                  'gph <name> -wt'#10'  запись gph файла'#10);
  except
    on E: EModel do IO.Print(E.Message+#10);
  end;
end;
end.

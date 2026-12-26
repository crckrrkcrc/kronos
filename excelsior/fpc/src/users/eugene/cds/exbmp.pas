unit ExBmp;
{$mode objfpc}{$H+}{$codepage utf8}
interface
uses ExModel;
type
  TBmpIO = class(TModelIO)
    procedure PrintWindow(const Name: string); virtual; abstract;
    procedure PrintPins(M: TModel; Scale: Integer); virtual; abstract;
    procedure PrintChips(M: TModel; Scale: Integer); virtual; abstract;
    procedure Draw(M: TModel; Scale: Integer; const Mask: string); virtual; abstract;
  end;
procedure Run(IO: TBmpIO; const Args: array of string);

implementation

procedure Run(IO: TBmpIO; const Args: array of string);
var Opt: TOptions;
    M: TModel;
begin
  Opt := ScanFlags(Args,79);
  try
    if (Opt.Name = '') or ('h' in Opt.Flags) then
      IO.Print('bmp <model name> -p  печать отрисованного файла.'#10+
               'bmp <model name> -c  отрисовка оотсутствующих связей.'#10+
               'bmp <model name> -d  отрисовка сборочного чертежа.'#10+
               'bmp <model name>     отрисовка метализации.'#10+
               'bmp <model name> <signal> отрисовка метализации сигнала.'#10)
    else if 'p' in Opt.Flags then IO.PrintWindow(Opt.Name)
    else
    begin
      M := IO.ReadModel(Opt.Name);
      if 'c' in Opt.Flags then IO.PrintPins(M,4)
      else if 'd' in Opt.Flags then IO.PrintChips(M,4)
      else
      begin
        if Opt.Arg = '' then Opt.Arg := '*';
        IO.Draw(M,4,Opt.Arg);
      end;
    end;
  except
    on E: EModel do IO.Print(E.Message+#10);
  end;
end;
end.

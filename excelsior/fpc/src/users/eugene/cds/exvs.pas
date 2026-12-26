unit ExVs;
{$mode objfpc}{$H+}
interface
uses ExModel;
type
  TViewer = class(TModelIO)
    function AskStr(const Prompt: string): string; virtual; abstract;
    procedure VisObject(M: TModel); virtual; abstract;
  end;
procedure Run(IO: TViewer);

implementation

procedure Run(IO: TViewer);
var Name: string;
    M,Child: TModel;
begin
  Name := IO.AskStr('File name: ');
  IO.Print(#10);
  M := IO.ReadModel(Copy(Name,1,15));
  { VisObject uses the same output provider as the prompt. }
  IO.VisObject(M);
  for Child in M.All do IO.VisObject(Child);
end;
end.

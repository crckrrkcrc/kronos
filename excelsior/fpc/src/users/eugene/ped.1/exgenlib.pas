unit ExGenLib;
{$mode objfpc}{$H+}
interface
type
  TPin = record
    X,Y,CNo,Tool: Integer;
    CU: Pointer;
  end;
  TPackage = record
    Name: string;
    X,Y: Integer;
    Pins: array of TPin;
  end;
  TBoard = record
    Name: string;
    Packages: array of TPackage;
  end;
  TLibraryIO = class
    procedure Print(const S: string); virtual; abstract;
    procedure WriteModel(const Name: string; const Model: TBoard); virtual; abstract;
  end;

function LibraryBoard: TBoard;
procedure Run(IO: TLibraryIO);

implementation

function LibraryBoard: TBoard;
var Board: TBoard;
  procedure Dip(const Name: string; Size,N: Integer);
  var I: Integer;
  begin
    SetLength(Board.Packages,Length(Board.Packages)+1);
    Board.Packages[High(Board.Packages)].Name := Name;
    with Board.Packages[High(Board.Packages)] do
    begin
      X := (N div 2-1)*96;
      Y := 96*Size;
      SetLength(Pins,N);
      for I := 0 to N-1 do
      begin
        if I < N div 2 then Pins[I].X := I*96
        else
        begin
          Pins[I].X := (N-I-1)*96;
          Pins[I].Y := Y;
        end;
        Pins[I].Tool := 4;
      end;
    end;
  end;
begin
  Board.Name := 'lib';
  Dip('DIP8',3,8);
  Dip('DIP14',3,14);
  Dip('DIP16',3,16);
  Dip('DIP20',3,20);
  Dip('DIP24',6,24);
  Dip('DIP28',6,28);
  Dip('DIP40',6,40);
  Result := Board;
end;

procedure Run(IO: TLibraryIO);
var Board: TBoard;
    P: TPackage;
begin
  Board := LibraryBoard;
  for P in Board.Packages do IO.Print(P.Name+#10);
  IO.WriteModel('LIB',Board);
end;
end.

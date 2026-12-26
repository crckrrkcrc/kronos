program TestArchive;
{$mode objfpc}{$H+}{$B-}
uses SysUtils, ExValues, ExArchive, {$I archiveunits.inc};

type TProvider = class(TImports)
  X,Y: ICell;
  Plotted: Integer;
  Output: string;
  procedure Require(const Names: array of string); override;
  function Lookup(const Name: string): ICell; override;
  function NewValue(const Name: string): ICell; override;
  function Call(const Name: string; const Args: array of ICell): ICell; override;
end;

procedure Check(OK: Boolean; const Msg: string);
begin
  if not OK then raise Exception.Create(Msg);
end;

procedure TProvider.Require(const Names: array of string);
var S: string;
begin
  for S in Names do
    case S of
      'InOut.WriteString','IO.WriteLn','InOut.WriteLn','IO.WriteString','VectorFragment.X','VectorFragment.Y','VectorFragment.Point': ;
    else raise EMxFault.Create('Missing '+S) end;
end;

function TProvider.Lookup(const Name: string): ICell;
begin
  case Name of
    'VectorFragment.X': Result:=X;
    'VectorFragment.Y': Result:=Y;
  else raise EMxFault.Create(Name) end;
end;

function TProvider.NewValue(const Name: string): ICell;
begin
  Result:=nil;
  raise EMxFault.Create(Name);
end;

function TProvider.Call(const Name: string; const Args: array of ICell): ICell;
begin
  Result:=nil;
  case Name of
    'IO.WriteLn','InOut.WriteLn': ;
    'IO.WriteString','InOut.WriteString': Output:=Output+Args[0].V.AsText;
    'VectorFragment.Point': begin
      Check(Args[0].V.N=Plotted,'wrong x coordinate');
      Check(Args[1].V.N=7,'wrong y coordinate');
      Inc(Plotted);
    end;
  else raise EMxFault.Create(Name) end;
end;

var H:TProvider;
    V,AddrCell:ICell;
    Rejected:Boolean;
begin
  H:=TProvider.Create;
  try
    {$I archivecalls.inc}
    Check(H.Output='Identifiers distinguished...3.1-2','identifier scope');
    Check((H.Plotted=6) and (H.X.V.N=5),'line endpoint');
    V:=ArcRecord(['a','b'],[Num(9),Bool(True)]);
    Check(ArcField(H,[V],'a','').V.N=9,'WITH field');
    V:=ArcVector(Num(-1),Num(1),V);
    V.V.Item(0).V.Field('a').V.Put(Num(5));
    Check(V.V.Item(-1).V.Field('a').V.N=9,'record array aliasing');
    Check(ArcBinary('=',ArcBinary('*',ArcReal(0.5),Num(3)),ArcReal(1.5)).V.Truth,'REAL');
    Check(ArcBinary('REM',Num(-7),Num(3)).V.N=-1,'REM');
    V:=Vector(12,Character(0));
    AddrCell:=Builtin('ADR',[V]);
    ArcFieldBits(AddrCell,Num(29),Num(6),Num(42));
    Check(ArcFieldBits(AddrCell,Num(29),Num(6),nil).V.N=42,'BBP and BBU');
    Check((V.V.Item(3).V.N=64) and (V.V.Item(4).V.N=5),'packed bytes');
    ArcMove(Binary('+',AddrCell,Num(1)),AddrCell,Num(2));
    Check((V.V.Item(7).V.N=64) and (V.V.Item(8).V.N=5),'overlapping MOVE');
    Check(ArcBit(Num(31)).V.N=Low(LongInt),'BIT');
  finally H.Free end;
  WriteLn('Archive: 69 compiler cases, loop bounds, nested calls, long names, vector, records and REAL OK');
end.

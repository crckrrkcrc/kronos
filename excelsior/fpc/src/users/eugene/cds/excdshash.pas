unit ExCdsHash;
{$mode objfpc}{$H+}{$codepage utf8}
interface
uses ExModel;
type
  TModelIndex = class
  private
    Objects: array[0..990] of TModel;
    Count: Integer;
    function Slot(const Name: RawByteString; Tag: TTag): Integer;
  public
    procedure Init(Size: Integer);
    procedure Insert(O: TModel);
    function LookUp(const Name: RawByteString; Tag: TTag): TModel;
  end;

implementation

procedure TModelIndex.Init(Size: Integer);
begin
  { Both cdsHash versions ignore Size. The index never owns the models. }
  FillChar(Objects,SizeOf(Objects),0);
  Count := 0;
end;

function TModelIndex.Slot(const Name: RawByteString; Tag: TTag): Integer;
var I,Sum,C: Integer;
begin
  Sum := 0;
  for I := 1 to Length(Name) do
  begin
    C := Ord(Name[I]);
    Inc(Sum,C+Ord(Odd(C*(I-1))));
  end;
  Result := ((Sum*8) xor (Sum div 32)) mod Length(Objects);
  while (Objects[Result] <> nil) and
        ((Objects[Result].Name <> Name) or (Objects[Result].Tag <> Tag)) do
    Result := (Result+1) mod Length(Objects);
end;

procedure TModelIndex.Insert(O: TModel);
var I: Integer;
begin
  if Count >= High(Objects)*3 div 4 then
    raise EModel.Create('Переполнена таблица обектов, очень жаль ...');
  I := Slot(O.Name,O.Tag);
  if Objects[I] = nil then Inc(Count);
  Objects[I] := O;
end;

function TModelIndex.LookUp(const Name: RawByteString; Tag: TTag): TModel;
begin
  Result := Objects[Slot(Name,Tag)];
end;
end.

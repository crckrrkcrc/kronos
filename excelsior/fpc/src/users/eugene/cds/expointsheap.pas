unit ExPointsHeap;
{$mode objfpc}
interface
type
  PPoint = ^TPoint;
  PPPoint = ^PPoint;
  TPoint = record
    X,Y,L,V,D,Id: Cardinal;
    Stopped,Hard: Boolean;
    XFwd,DFwd: PPoint;
    XBack: PPPoint;
    DBack: PPoint;
  end;
  TPointPool = class
  private
    Space: array[0..499] of TPoint;
    Available: array[0..499] of PPoint;
    Count: Integer;
    Overflow: PPoint;
    Extra: array of PPoint;
  public
    constructor Create;
    destructor Destroy; override;
    procedure Allocate(out P: PPoint);
    procedure Deallocate(var P: PPoint);
  end;

implementation

constructor TPointPool.Create;
var I: Integer;
begin
  inherited;
  Count := Length(Space);
  for I := 0 to Count-1 do Available[I] := @Space[I];
end;

procedure TPointPool.Allocate(out P: PPoint);
begin
  if Count > 0 then
  begin
    Dec(Count);
    P := Available[Count];
  end
  else if Overflow <> nil then
  begin
    P := Overflow;
    Overflow := P^.XFwd;
  end
  else
  begin
    SetLength(Extra,Length(Extra)+1);
    New(P);
    Extra[High(Extra)] := P;
  end;
end;

procedure TPointPool.Deallocate(var P: PPoint);
begin
  if P = nil then Exit;
  if Count < Length(Available) then
  begin
    Available[Count] := P;
    Inc(Count);
  end
  else
  begin
    P^.XFwd := Overflow;
    Overflow := P;
  end;
  P := nil;
end;

destructor TPointPool.Destroy;
var P: PPoint;
begin
  for P in Extra do Dispose(P);
  inherited;
end;
end.

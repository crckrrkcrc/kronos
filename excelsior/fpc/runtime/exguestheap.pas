unit ExGuestHeap;
{$mode objfpc}{$H+}{$modeswitch advancedrecords}
interface

{ The shared guest memory must retain word addresses across native calls.
  Blocks grow downwards and may be interleaved with loader-owned data. }
type
  TGuestHeap = record
  private
    Spans: array of record
      Base,Size: Integer;
      Used: Boolean;
    end;
    function Find(W: Integer): Integer;
    procedure InsertSlot(I: Integer);
    procedure Merge(I: Integer);
  public
    Limit,Credit,Reserved,Used: Integer;
    procedure Init;
    function Valid(W,Count: Integer): Boolean;
    function Obtain(var Top: Integer; Stack,Count,Replaced: Integer): Integer;
    procedure Release(W: Integer);
  end;

implementation

procedure TGuestHeap.Init;
begin
  Self := Default(TGuestHeap);
  Limit := -1;
  Credit := 1024;
end;

function TGuestHeap.Find(W: Integer): Integer;
var L,H,M: Integer;
begin
  L := 0; H := High(Spans);
  while L<=H do begin
    M := (L+H) div 2;
    if Spans[M].Base=W then Exit(M);
    if Spans[M].Base>W then L := M+1 else H := M-1;
  end;
  Result := -1;
end;

function TGuestHeap.Valid(W,Count: Integer): Boolean;
var I: Integer;
begin
  I := Find(W);
  Result := (I>=0) and Spans[I].Used and (Spans[I].Size=Count);
end;

procedure TGuestHeap.InsertSlot(I: Integer);
begin
  SetLength(Spans,Length(Spans)+1);
  if I<High(Spans) then
    Move(Spans[I],Spans[I+1],(High(Spans)-I)*SizeOf(Spans[0]));
  Spans[I].Used := False;
end;

procedure TGuestHeap.Merge(I: Integer);
begin
  if (I<0) or (I>=High(Spans)) or Spans[I].Used or Spans[I+1].Used then Exit;
  if Spans[I+1].Base+Spans[I+1].Size<>Spans[I].Base then Exit;
  Spans[I].Base := Spans[I+1].Base;
  Inc(Spans[I].Size,Spans[I+1].Size);
  Delete(Spans,I+1,1);
end;

function TGuestHeap.Obtain(var Top: Integer; Stack,Count,Replaced: Integer): Integer;
var I,Amount: Integer;
begin
  Result := 0;
  if (Count<=0) or (Replaced<0) or (Replaced>Used) then Exit;
  if (Limit>=0) and (Int64(Used)-Replaced+Count>Limit) then Exit;
  I := 0;
  while (I<Length(Spans)) and (Spans[I].Used or (Spans[I].Size<Count)) do Inc(I);
  if I=Length(Spans) then begin
    if Count>Top-Stack then Exit;
    Amount := Credit;
    if Amount>Top-Stack then Amount := Top-Stack;
    if (Limit>=0) and (Amount>Limit-Reserved) then Amount := Limit-Reserved;
    if Amount<Count then Amount := Count;
    InsertSlot(I);
    Dec(Top,Amount);
    Inc(Reserved,Amount);
    Spans[I].Base := Top;
    Spans[I].Size := Amount;
  end;
  if Spans[I].Size>Count then begin
    InsertSlot(I+1);
    Spans[I+1].Base := Spans[I].Base;
    Spans[I+1].Size := Spans[I].Size-Count;
    Inc(Spans[I].Base,Spans[I+1].Size);
    Spans[I].Size := Count;
  end;
  Spans[I].Used := True;
  Inc(Used,Count);
  Result := Spans[I].Base;
end;

procedure TGuestHeap.Release(W: Integer);
var I: Integer;
begin
  I := Find(W);
  if (I<0) or not Spans[I].Used then Exit;
  Dec(Used,Spans[I].Size);
  Spans[I].Used := False;
  Merge(I);
  Merge(I-1);
end;
end.

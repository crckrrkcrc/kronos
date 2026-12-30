type
  TGuestText = record
    Data: PAnsiChar;
    Size: Integer;
  end;

{ MX arrays carry a word address and an inclusive byte bound. Input can
  end at the MX limit without a terminator. Output requires its entire span. }
function GuestText(const D: TDirectContext; Address,Last: Integer; Output: Boolean): TGuestText;
var Available: Integer;
begin
  if (Last>1048576) or (Output and (Last< -1)) then D.Trap(2);
  if Last<0 then begin
    Result.Data := nil;
    Result.Size := 0;
    Exit;
  end;
  if (Address<=0) or (Address>=D.Limit) then D.Trap(2);
  Available := (D.Limit-Address)*4;
  Result.Data := PAnsiChar(@D.MX[Address]);
  if Output then begin
    if Last>=Available then D.Trap(2);
    Result.Size := Last;
  end else begin
    if Last>=Available then Last := Available-1;
    Result.Size := 0;
    while (Result.Size<=Last) and (Result.Data[Result.Size]<>#0) do Inc(Result.Size);
    if Result.Size>1048576 then D.Trap(2);
  end;
end;

function Contents(const D: TDirectContext; const Buffer: TGuestText): TGuestText;
begin
  Result.Data := Buffer.Data;
  Result.Size := 0;
  while (Result.Data<>nil) and (Result.Size<=Buffer.Size) and (Result.Data[Result.Size]<>#0) do Inc(Result.Size);
  if Result.Size>1048576 then D.Trap(2);
end;

function ArgumentText(const D: TDirectContext; Output: Boolean=False): TGuestText;
var Last,Address: Integer;
begin
  Last := D.Argument();
  Address := D.Argument();
  Result := GuestText(D,Address,Last,Output);
end;

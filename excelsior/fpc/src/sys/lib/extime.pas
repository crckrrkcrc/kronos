unit ExTime;
{$mode objfpc}{$H+}
interface
uses ExKernel;
type TTimeUnit = (tuTick,tuMicrosec,tuMilisec,tuSec,tuMinute,tuHour);

function Eval(FromUnit: TTimeUnit; Value: Integer; ToUnit: TTimeUnit): Integer;
function SysTime(K: TExKernel; Units: TTimeUnit): Integer;
procedure Delay(K: TExKernel; Value: Integer; Units: TTimeUnit);
function Zone(K: TExKernel): Integer;
procedure SetZone(K: TExKernel; Hours: Integer);
function Time(K: TExKernel): Integer;
procedure SetTime(K: TExKernel; Value: Integer);
function Day(T: Integer): Integer;

function Clock: Integer;
function PackTime(Y,M,D,H,Mn,S: Integer): Integer;
procedure Unpack(T: Integer; out Y,M,D,H,Mn,S: Integer);
procedure ScanDateAt(out T: Integer; const Text: RawByteString; Night: Boolean; Today: Integer);
procedure ScanDate(out T: Integer; const Text: RawByteString; Night: Boolean);

implementation
uses SysUtils;

{ Time.m represents local calendar time in seconds from 1 January 1986. }
const FirstYear = 1986;
      LastYear = 2053;

function Eval(FromUnit: TTimeUnit; Value: Integer; ToUnit: TTimeUnit): Integer;
var V,Factor: Int64;
begin
  if (Value < 0) or (FromUnit = ToUnit) then Exit(Value);
  V := Value;
  Factor := 1;
  case FromUnit of
    tuMicrosec: V := (V+1000*TickMilliseconds-1) div (1000*TickMilliseconds);
    tuMilisec: V := (V+TickMilliseconds-1) div TickMilliseconds;
    tuSec,tuMinute,tuHour:
      begin
        V := V*(1000 div TickMilliseconds);
        if FromUnit = tuMinute then Factor := 60;
        if FromUnit = tuHour then Factor := 3600;
      end;
  end;
  case ToUnit of
    tuMicrosec: V := V*TickMilliseconds*1000;
    tuMilisec: V := V*TickMilliseconds;
    tuSec: V := (V*TickMilliseconds+999) div 1000;
    { Keep Time.m's left-associative DIV followed by multiplication.
      The installed VM has the same behavior, including 32-bit wrap. }
    tuMinute: V := (V*TickMilliseconds+59999) div 60*1000;
    tuHour: V := (V*TickMilliseconds+3599999) div 3600*1000;
  end;
  Result := LongInt(V*Factor);
end;

function SysTime(K: TExKernel; Units: TTimeUnit): Integer;
begin
  Result := Eval(tuTick,LongInt(K.Timer),Units);
end;

procedure Delay(K: TExKernel; Value: Integer; Units: TTimeUnit);
begin
  K.Delay(Eval(Units,Value,tuTick));
end;

function Zone(K: TExKernel): Integer;
begin
  Result := K.ZoneHours;
end;

procedure SetZone(K: TExKernel; Hours: Integer);
begin
  if (Hours < -11) or (Hours > 12) then raise ERangeError.Create('Time.set_zone');
  K.ZoneHours := Hours;
end;

function Time(K: TExKernel): Integer;
begin
  Result := LongInt(K.TimeBase + K.Timer div (1000 div TickMilliseconds) - Zone(K)*3600);
end;

procedure SetTime(K: TExKernel; Value: Integer);
begin
  K.TimeBase := Int64(Value)+Zone(K)*3600-K.Timer div (1000 div TickMilliseconds);
end;

function Day(T: Integer): Integer;
begin
  { 1 January 1986 was a Wednesday. }
  Result := (T div 86400 + 2) mod 7 + 1;
end;


function PackTime(Y,M,D,H,Mn,S: Integer): Integer;
var Date: TDateTime;
begin
  if (Y < FirstYear) or (Y > LastYear) or (M < 1) or (M > 12) or
     (D < 1) or (D > 31) or (H < 0) or (H > 23) or (Mn < 0) or (Mn > 59)
     or (S < 0) or (S > 59) or not TryEncodeDate(Y,M,D,Date) then Exit(-1);
  Result := Trunc(Date-EncodeDate(FirstYear,1,1))*86400 + H*3600 + Mn*60 + S;
end;

function Clock: Integer;
begin
  Result := Trunc((Now-EncodeDate(FirstYear,1,1))*86400);
end;

procedure Unpack(T: Integer; out Y,M,D,H,Mn,S: Integer);
var Yr,Mo,Dy: Word;
begin
  if T < 0 then T := 0;
  DecodeDate(EncodeDate(FirstYear,1,1) + T div 86400,Yr,Mo,Dy);
  Y := Yr; M := Mo; D := Dy;
  H := T div 3600 mod 24; Mn := T div 60 mod 60; S := T mod 60;
end;

procedure ScanDate(out T: Integer; const Text: RawByteString; Night: Boolean);
begin
  ScanDateAt(T,Text,Night,Clock);
end;

procedure ScanDateAt(out T: Integer; const Text: RawByteString; Night: Boolean; Today: Integer);
var Y,M,D,H,Mn,S,I,A,B,C: Integer;
    Sep: Char;

  function Number(out V: Integer): Boolean;
  begin
    while (I <= Length(Text)) and (Text[I] = ' ') do Inc(I);
    V := 0;
    Result := False;
    while (I <= Length(Text)) and (Text[I] in ['0'..'9']) do
    begin
      V := V*10 + Ord(Text[I])-48;
      if V > 9999 then Exit(False);
      Inc(I);
      Result := True;
    end;
  end;

  function Take(Ch: Char): Boolean;
  begin
    Result := (I <= Length(Text)) and (Text[I] = Ch);
    if Result then Inc(I);
  end;

begin
  T := -1;
  Unpack(Today,Y,M,D,H,Mn,S);
  I := 1;
  if not Number(A) or (I > Length(Text)) then Exit;
  Sep := Text[I];
  if Sep in ['/','#'] then
  begin
    Inc(I);
    if not Number(B) or not Take(Sep) or not Number(C) then Exit;
    if Sep = '/' then begin D := A; M := B; Y := C end
    else begin Y := A; D := B; M := C end;
    if Y < 1900 then Inc(Y,1900);
    if I > Length(Text) then
    begin
      if Night then T := PackTime(Y,M,D,23,59,59)
      else T := PackTime(Y,M,D,0,0,0);
      Exit;
    end;
    if not Take(',') or not Number(A) then Exit;
  end;
  H := A;
  if not Take(':') or not Number(Mn) then Exit;
  S := Ord(Night)*59;
  if Take('.') and not Number(S) then Exit;
  if I > Length(Text) then T := PackTime(Y,M,D,H,Mn,S);
end;
end.

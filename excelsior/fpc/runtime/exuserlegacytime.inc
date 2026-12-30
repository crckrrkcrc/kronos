procedure SplitTime(T: Integer; out Year,Month,Day,Hour,Minute,Second: Integer);
const MonthDays: array[1..12] of Integer = (31,28,31,30,31,30,31,31,30,31,30,31);
var Days,Span: Integer;
begin
  if T<0 then T := 0;
  Days := KronosDivide(T,86400,kdDiv);
  Dec(T,Days*86400);
  Hour := KronosDivide(T,3600,kdDiv);
  Dec(T,Hour*3600);
  Minute := KronosDivide(T,60,kdDiv);
  Dec(T,Minute*60);

  { Signed MX seconds from 1986 reach January 2054. The only century
    in this range is 2000, itself a leap year. }
  Year := 1986;
  repeat
    Span := 365+Ord(Year and 3=0);
    if Days<Span then Break;
    Dec(Days,Span);
    Inc(Year);
  until False;
  Month := 1;
  repeat
    Span := MonthDays[Month];
    if (Month=2) and (Year and 3=0) then Inc(Span);
    if Days<Span then Break;
    Dec(Days,Span);
    Inc(Month);
  until False;
  Day := Days+1;
  Second := T;
end;

procedure RunLegacy(var PC: Integer; const D: TDirectContext);

  procedure Unpack;
  var Dest: array[0..5] of Integer;
      I,T,Year,Month,Day,Hour,Minute,Second: Integer;
  begin
    { The caller spills T and the year pointer below the call frame.
      Read every pointer first: destinations may alias the arguments. }
    if (D.Frame<3) or (D.Frame>D.Limit-4) then D.Trap(2);
    for I := 5 downto 1 do Dest[I] := D.Check(D.Argument());
    Dest[0] := D.Check(D.ReadWord(D.Frame-1));
    T := D.ReadWord(D.Frame-2);
    SplitTime(T,Year,Month,Day,Hour,Minute,Second);
    D.WriteWord(Dest[0],Year);
    D.WriteWord(Dest[1],Month);
    D.WriteWord(Dest[2],Day);
    D.WriteWord(Dest[3],Hour);
    D.WriteWord(Dest[4],Minute);
    D.WriteWord(Dest[5],Second);
  end;

begin
  case PC of
    5: D.ResultWord(D.Service(ioSysTime,D.Argument(),0));
    1..4,6..9: Unpack;
  else D.Trap(1) end;
  D.ReturnFrame();
end;

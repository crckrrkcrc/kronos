program Dt;
{$mode objfpc}{$H+}{$B-}{$J-}
uses ExArmClock, ExArmCopy, StdIO, tskArgs, BIO, osKernel;

{$I exbuildinfo.inc}

procedure Run;
const
  SyntaxText = 'syntax of string TIME:'#10+
    '   TIME ::=   [DD/MN/[19]YY,][HH:MM[.SS]]'#10+
    '            | [[19]YY#DD#MM,][HH:MM[.SS]]'#10+
    '   if date is ommited default is TODAY'#10+
    '   if HH:MM.SS is ommited default is 00:00.00'#10#10;
  MonthNames = 'JanFebMarAprMayJunJulAugSepOctNovDec';
  DayNames = 'MonTueWedThuFriSatSun';
  Left = 131; Right = 130; Up = 128; Down = 129;
  Escape = 27; Enter = 13;
  FieldOffsets: array[0..5] of Integer = (6,10,14,17,20,24);
var
  Fields: TArmDate;
  Stamp,Length,Key: LongInt;
  Tty,Edit,Timer: Boolean;
  Spec: array[0..31] of AnsiChar;
  Argument: PAnsiChar;

  function Op(Code: LongInt; Value: LongInt=0; Data: Pointer=nil): LongInt;
  begin
    Result := osKernel.ClockOp(Code,Value,Data)
  end;

  procedure Text(S: PAnsiChar);
  begin
    StdIO.WriteString(S,-1)
  end;

  procedure Flush;
  begin
    BIO.CopyOp(cmFlush,0,nil)
  end;

  procedure Number(N: Cardinal; MinDigits: LongInt=1);
  begin
    if (N<10) and (MinDigits=2) then Text('0');
    StdIO.WriteNumber(N)
  end;

  procedure Show;
  var Minutes,Hours,Weekday: Cardinal;
      Name: PAnsiChar;
  begin
    Op(clkUnpack,Stamp,@Fields);
    Minutes := Cardinal(Op(clkUptime)) div 60;
    Hours := Minutes div 60;
    Weekday := Cardinal(Stamp) div 86400+2;
    Dec(Weekday,(Weekday div 7)*7);
    if Tty then begin
      Op(clkStyle,1+Ord(Timer));
      if Edit or Timer then Text(#13);
      Text(#27'[7m')
    end else if not Edit then Text('                    ');
    Text(' ');
    Name := DayNames;
    StdIO.WriteString(@Name[Weekday*3],3);
    Text('  ');
    Name := MonthNames;
    StdIO.WriteString(@Name[(Fields.Month-1)*3],3);
    Text(' '); Number(Fields.Day,2);
    Text('  '); Number(Fields.Hour,2);
    Text(':'); Number(Fields.Minute,2);
    Text('.'); Number(Fields.Second,2);
    Text('  '); Number(Fields.Year);
    Text('. ['); Number(Hours);
    Text(':'); Number(Minutes-Hours*60,2);
    Text(']');
    if Tty then Text(#27'[27m'#27'[0K')
    else if not Edit then Text(#10);
    Flush
  end;

  procedure SetClock;
  var Status: Integer;
  begin
    Status := Op(clkSetTime,Stamp);
    if Status<>0 then BIO.CopyOp(cmStop,Status,nil)
  end;

  function EditClock: Boolean;
  var Field: Integer;

    procedure Position;
    begin
      if Tty then begin
        Text(#13#27'['); Number(FieldOffsets[Field]); Text('C');
        Flush
      end
    end;

    function LastDay: Integer;
    begin
      case Fields.Month of
        2: begin
          Result := 28;
          { All representable dates lie between 1986 and 2054. }
          if Fields.Year and 3=0 then Inc(Result)
        end;
        4,6,9,11: Result := 30;
        else Result := 31
      end
    end;

    procedure Sync;
    begin
      if Fields.Day>LastDay then Fields.Day := LastDay;
      Stamp := Op(clkPack,0,@Fields);
      Show
    end;

    procedure EditField(var N: Integer; Min,Max: Integer);
    begin
      repeat
        Key := Op(clkReadKey);
        case Key of
          Up,43: if Max=2017 then N := Min+((N-Min+1) and 31) else if N>=Max then N := Min else Inc(N);
          Down,45: if Max=2017 then N := Min+((N-Min+31) and 31) else if N<=Min then N := Max else Dec(N);
          Left,Right,Escape,Enter,-1: Exit;
          else Continue
        end;
        Sync;
        Position
      until False
    end;

    procedure EditPair(var N: Integer; Max: Integer);
    var Digits: array[0..1] of Integer;
        Pos,Step: Integer;
        Ch: AnsiChar;
    begin
      Pos := 0;
      Digits[0] := Cardinal(N) div 10;
      Digits[1] := N-Digits[0]*10;
      if Tty then Text(#27'[7m');
      repeat
        Flush;
        Key := Op(clkReadKey);
        case Key of
          Right: begin
            if Pos=1 then Break;
            Pos := 1;
            if Tty then Text(#27'[1C')
          end;
          Left: begin
            if Pos=0 then Break;
            Pos := 0;
            if Tty then Text(#27'[1D')
          end;
          Up,43,Down,45: begin
            if (Key=Up) or (Key=43) then Step := 1 else Step := 9;
            repeat
              Inc(Digits[Pos],Step);
              if Digits[Pos]>=10 then Dec(Digits[Pos],10)
            until Digits[0]*10+Digits[1]<=Max;
            Ch := Chr(48+Digits[Pos]);
            StdIO.WriteString(@Ch,1);
            if Tty then Text(#27'[1D')
          end;
          Enter,Escape,-1: Break
        end
      until False;
      if Tty then Text(#27'[27m');
      N := Digits[0]*10+Digits[1]
    end;

  begin
    if Tty then Text(#27'[0m');
    Show;
    Field := 0;
    Position;
    repeat
      case Field of
        0: EditField(Fields.Month,1,12);
        1: EditField(Fields.Day,1,LastDay);
        2: EditPair(Fields.Hour,23);
        3: EditPair(Fields.Minute,59);
        4: EditPair(Fields.Second,59);
        5: EditField(Fields.Year,1986,2017)
      end;
      if Key=Left then begin
        if Field=0 then Field := 5 else Dec(Field)
      end else if Key=Right then begin
        if Field=5 then Field := 0 else Inc(Field)
      end else Break;
      Position
    until False;
    Sync;
    Result := Key=Enter
  end;

  procedure Parse;
  var W: Integer;
  begin
    { tskArgs.pack_words joins at most two words. On a scan failure the
      original diagnostic prints the first 32 bytes of that string. }
    Length := 0;
    for W:=0 to 1 do begin
      if W=tskArgs.WordCount then Break;
      if (W=1) and (Length<System.Length(Spec)) then begin Spec[Length] := ' '; Inc(Length) end;
      Argument := tskArgs.WordAt(W);
      while (Argument^<>#0) and (Length<System.Length(Spec)) do begin
        Spec[Length] := Argument^;
        Inc(Length); Inc(Argument)
      end
    end;
    Stamp := -1;
    if Length<System.Length(Spec) then begin
      Spec[Length] := #0;
      Stamp := Op(clkScan,0,@Spec)
    end;
    if Stamp<0 then begin
      Text('*** illegal time/date specification "');
      StdIO.WriteString(@Spec,Length);
      Text('" ***'#10#10+SyntaxText);
      BIO.CopyOp(cmStop,0,nil)
    end
  end;

begin
  if tskArgs.HasFlag('-','h') then begin
    Text('  "dt"  dATE & tIME service utility program v1.4.1. (c) KRONOS'#10+
         'usage:'#10+
         '   dt      -- show current time'#10+
         '   dt -h   -- help'#10+
         '   dt -#   -- version'#10+
         '   dt -c   -- timer (breaks by any key hit)'#10+
         '   dt -e   -- edit system time'#10+
         '   dt TIME -- set time specified by string TIME'#10#10+
         SyntaxText+
         '-e keys:'#10+
         '   (up,"+") / (down,"-") -- increment/decrement'#10+
         '   left, right -- movies'#10+
         '   cr          -- exit and set time'#10+
         '   escape      -- cancel'#10+
         '                                   Hady, Nov 23 90.'#10);
    Exit
  end;
  if tskArgs.HasFlag('-','#') then begin
    Text('  dt v1.6.0 (c) KRONOS'#10);
    Text('commit ' + BuildCommit + ' built ' + BuildTimeUTC + #10);
    Exit
  end;
  Stamp := Op(clkTime);
  Edit := tskArgs.HasFlag('-','e');
  Timer := not Edit and tskArgs.HasFlag('-','c');
  Tty := Op(clkIsTty)<>0;
  if Edit then begin
    if EditClock then SetClock
  end else if Timer then begin
    if Tty then begin Op(clkStyle,2); Text(#27'[?25l'); Flush end;
    repeat
      Op(clkDelayMs,1000);
      Stamp := Op(clkTime);
      Show
    until Op(clkReady)<>0;
    Op(clkReadKey);
    if Tty then begin Text(#27'[?25h'); Op(clkStyle,1) end
  end else begin
    if tskArgs.WordCount>0 then begin Parse; SetClock end;
    Show
  end;
  Text(#10)
end;

begin
  Run
end.

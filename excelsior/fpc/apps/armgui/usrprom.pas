program UsrProm;
{$mode objfpc}{$H+}{$B-}{$J-}
uses ExArmCopy, ExArmLegacy, UsrFileIO, StdIO, tskArgs, BIO;

{ eugene/soft and filippov/adds prom.m. Both use the virtual chip in
  tools/prom_host.inc. The two monitors have different defaults and prompts. }
const
  {$ifdef PROM_FILIP}
  Blank=0;
  AddressPrompt='adr=';
  FilePrompt='File name: ';
  {$else}
  Blank=255;
  AddressPrompt='adr=';
  FilePrompt='Output file name: ';
  {$endif}
  Menu=
    'EPROM SELECTION MENU'#10+
    {$ifdef PROM_FILIP}
    '    NMOS         NMOS        CMOS        EEPROM      W/ADAPT '#10+
    'A - 2758     G - 2508    L - 27C16   P - 5213    R - 874x-1K '#10+
    'B - 2716     H - 2516    M - 27C32   Q - X2816A  S - 874x-2K '#10+
    'C - 2732     I - 2532    N - MC6716  X - 48016   T - 874xH-1K'#10+
    'D - 2732A    J - 2564    O - F27C64  Y - I2816A  U - 874xH-2K'#10+
    'E - 2764     K - i68766  0 - I27C64  3 - I2817A  V - 8751    '#10+
    '1 - i2764A               8 - F27C256 9 - X2864A  W - 8755    '#10+
    {$else}
    '    NMOS        NMOS       CMOS        EEPROM     W/ADAPT '#10+
    'A - 2758    G - 2508   L - 27C16   P - 5213   R - 874x-1K '#10+
    'B - 2716    H - 2516   M - 27C32   Q - X2816A S - 874x-2K '#10+
    'C - 2732    I - 2532   N - MC6716  X - 48016  T - 874xH-1K'#10+
    'D - 2732A   J - 2564   O - F27C64  Y - I2816A U - 874xH-2K'#10+
    'E - 2764    K - i68766 0 - I27C64  3 - I2817A V - 8751    '#10+
    '1 - i2764A             8 - F27C256 9 - X2864A W - 8755    '#10+
    {$endif}
    'F - 27128'#10'2 - i27128A'#10'Z - i27256'#10'7 - i27512'#10'ENTER SELECTION ->';

procedure Run;
var Memory: array[0..131071] of Byte;
    Chip: array[0..65535] of Byte;
    Capacity,Skew,First,Last,ROMNo,Errors,I,Size,Cursor,Value: Integer;
    Line: array[0..255] of AnsiChar;
    Op: AnsiChar;
    FileName: PAnsiChar;
    {$I usrlegacy.inc}

  procedure Print(S: PAnsiChar);
  begin
    StdIO.WriteString(S)
  end;

  function Key: AnsiChar;
  var K: Integer;
  begin
    BIO.CopyOp(cmFlush,0,nil);
    K:=BIO.CopyOp(cmReadKey,1,nil);
    if K<0 then Exit(#0);
    Result:=Chr(K)
  end;

  function ReadLine(Prompt: PAnsiChar): Boolean;
  var N: Integer;
      C: AnsiChar;
  begin
    Print(Prompt);
    N:=0;
    repeat
      C:=Key;
      case C of
        #0,#27: Exit(False);
        #8,#127: if N>0 then begin Dec(N); Print(#8' '#8) end;
        #10,#13: Break;
        #32..#126,#128..#255:
          if N<High(Line) then begin
            Line[N]:=C;
            StdIO.WriteString(@Line[N],1);
            Inc(N)
          end
      end
    until False;
    Line[N]:=#0;
    Cursor:=0;
    Print(#10);
    Result:=True
  end;

  function Capital(C: AnsiChar): AnsiChar;
  begin
    if C in ['a'..'z'] then Result:=Chr(Ord(C)-32) else Result:=C
  end;

  function Scan(IsHex: Boolean; out N: Integer): Boolean;
  var A,B,D,Base: Integer;
  begin
    while Line[Cursor]=' ' do Inc(Cursor);
    A:=Cursor;
    while (Line[Cursor]<>' ') and (Line[Cursor]<>#0) do Inc(Cursor);
    B:=Cursor;
    if (B>A) and (Capital(Line[B-1])='H') then begin IsHex:=True; Dec(B) end;
    if IsHex then Base:=16 else Base:=10;
    N:=0;
    if A=B then Exit(False);
    while A<B do begin
      case Capital(Line[A]) of
        '0'..'9': D:=Ord(Line[A])-48;
        'A'..'F': D:=Ord(Capital(Line[A]))-55
      else Exit(False) end;
      if (D>=Base) or (N>High(Memory)) then Exit(False);
      N:=N*Base+D;
      Inc(A)
    end;
    Result:=True
  end;

  procedure SelectChip;
  var C: AnsiChar;
      N: Integer;
  begin
    repeat
      Print(Menu);
      C:=Capital(Key);
      if C in [#0,#27] then Exit;
      StdIO.WriteString(@C,1); Print(#10);
      case C of
        'A','G','P','R','T': Capacity:=1024;
        'B','H','L','N','Q','S','U','W','Y','X': Capacity:=2048;
        'C','D','I','M','V': Capacity:=4096;
        'E','J','K','O','0','1','9','3': Capacity:=8192;
        'F','2': Capacity:=16384;
        'Z','8': Capacity:=32768;
        '7': Capacity:=65536
      end
    until Capacity>0;
    for N:=0 to Capacity-1 do Chip[N]:=$FF;
    Print('Virtual EPROM, '); Number(Capacity); Print(' bytes'#10)
  end;

  procedure Error(Reason: PAnsiChar);
  begin
    Print('*******  '); Print(Reason); Print(#10);
    Inc(Errors)
  end;

  procedure Operate(Action: AnsiChar);
  var J,At,Wanted,Actual: Integer;
  begin
    if Action='E' then begin
      for J:=0 to Capacity-1 do if Chip[J]<>$FF then begin Error('EPROM is not erased'); Exit end;
      Print('Erased'#10);
      Exit
    end;
    if Last>=Capacity then begin Error('Outside EPROM'); Exit end;
    for J:=First to Last do begin
      At:=J*Skew+ROMNo;
      Wanted:=Memory[At]; Actual:=Chip[J];
      if (J and 127)=0 then begin Print(#13); Hex(J,4); Print(#13) end;
      case Action of
        'R': Memory[At]:=Actual;
        'P': begin
          { Programming can only clear bits. A rejected byte leaves the
            preceding programmed bytes intact, just as in prom_host.inc. }
          if (Actual and Wanted)<>Wanted then begin Error('Erase required'); Exit end;
          Chip[J]:=Wanted
        end;
        'C','V': if ((Action='C') and (Actual<>Wanted)) or
                    ((Action='V') and ((Actual and Wanted)<>Wanted)) then begin
          Print('address '); Hex(J,4); Print(', rom '); Hex(Actual,2);
          Print(', memory '); Hex(Wanted,2); Print(#10);
          Inc(Errors)
        end
      end
    end;
    if Action='P' then begin
      Print('Programmed '); Number(Last-First+1); Print(' bytes'#10)
    end
  end;

  function Fits: Integer;
  var N: Integer;
  begin
    Result:=0;
    { No System division helper is linked into the bare user image. }
    for N:=17 downto 0 do begin
      if Cardinal(Skew)<=Cardinal(Length(Memory)-Result*Skew) shr N then
        Inc(Result,1 shl N)
    end
  end;

  procedure Change;
  var Addr,N: Integer;
  begin
    if not ReadLine(AddressPrompt) then Exit;
    if Line[0]=#0 then Addr:=0
    else if not Scan(True,Addr) then begin Print('Illegal number'#10); Exit end;
    while Addr<Fits do begin
      Print(#13'adr='); Hex(Addr,4); Print(' '); Hex(Memory[Addr*Skew+ROMNo],2);
      if not ReadLine(' ') then Exit;
      if Line[0]='.' then Exit;
      if Line[0]<>#0 then begin
        if not Scan(True,N) or (N>255) then begin Print('Illegal number'#10); Exit end;
        Memory[Addr*Skew+ROMNo]:=N
      end;
      Inc(Addr)
    end
  end;

  procedure Save;
  var At,Remaining,N: Integer;
  begin
    At:=First*Skew;
    if At and 3<>0 then begin
      Print('Can"t write '); Hex(First,4); Print('-'); Hex(Last,4); Print(#10);
      Exit
    end;
    if not ReadLine(FilePrompt) or (Line[0]=#0) then Exit;
    Remaining:=(Last-First+1)*Skew;
    CheckIO(Stream(lgCreate,0,PAnsiChar('')),@Line);
    while Remaining>0 do begin
      N:=Remaining;
      if N>65536 then N:=65536;
      WriteBlock(@Memory[At],N,@Line);
      Dec(Remaining,N); Inc(At,N)
    end;
    CheckIO(Stream(lgPublish,0,@Line),@Line)
  end;

  procedure SetParameter;
  begin
    if not Scan(False,Value) then begin
      Print({$ifdef PROM_FILIP}'Illegal number'#10{$else}'Illegal number.'#10{$endif});
      Exit
    end;
    if Op='N' then begin
      if Value>7 then begin
        {$ifdef PROM_FILIP}ROMNo:=0;{$endif}
        Print('Must be in 0..7'#10)
      end
      else ROMNo:=Value
    end else if (Value>High(Memory)) or ((Op='D') and (Value=0)) then begin
      {$ifdef PROM_FILIP}
      case Op of 'D': Skew:=8; 'F': First:=0; 'L': Last:=0 end;
      {$endif}
      Print('Out of range'#10)
    end
    else case Op of
      'D': Skew:=Value;
      'F': First:=Value;
      'L': Last:=Value
    end
  end;


begin
  First:=0; Last:=0; ROMNo:=0; Skew:=8; Capacity:=0; Errors:=0;
  for I:=0 to High(Memory) do Memory[I]:=Blank;
  if tskArgs.WordCount>0 then begin
    FileName:=tskArgs.WordAt(0);
    Size:=FileSize(FileName);
    if Size>SizeOf(Memory) then begin
      {$ifdef PROM_FILIP}
      Print('File too large')
      {$else}
      Print('Too large file "'); Print(FileName); Print('", no memory.'#10)
      {$endif}
      ;
      Exit
    end;
    ReadAt(FileName,0,@Memory,Size shr 1);
    ReadAt(FileName,Size shr 1,@Memory[Size shr 1],Size-(Size shr 1));
    Last:=(Size shr 3)-1;
    if Last<0 then Last:=0;
    {$ifdef PROM_FILIP}
    Print('File '); Print(FileName); Print(' loaded.'#10)
    {$else}
    Print('File "'); Print(FileName); Print('" loaded.'#10)
    {$endif}
  end;
  SelectChip;
  if Capacity=0 then Exit;
  repeat
    I:=Fits;
    if Last>=I then begin
      Last:=I-1;
      if First>Last then First:=Last;
      Print('Range limited to buffer size')
    end;
    if Skew<>8 then begin Print('(skew '); Number(Skew); Print(') ') end;
    if Errors>0 then begin Number(Errors); Print(' errors.'#10); Errors:=0 end;
    Number(ROMNo); Print(' ['); Hex(First,4); Print('..'); Hex(Last,4); Print(']');
    if not ReadLine(' ?') then Exit;
    while Line[Cursor]=' ' do Inc(Cursor);
    Op:=Capital(Line[Cursor]);
    while (Line[Cursor]<>#0) and (Line[Cursor]<>' ') do Inc(Cursor);
    case Op of
      'P','R','C','V','E': Operate(Op);
      'W': Save;
      'S': Change;
      'B': Exit;
      'D','F','L','N': SetParameter;
      'A': begin
        Operate('E');
        if Errors=0 then Operate('P');
        if Errors=0 then Operate('C');
        if Errors=0 then ROMNo:=(ROMNo+1) and 7
      end;
      #0: ;
    else
      Print(' P  programm'#10' R  read from rom to memory'#10' N  set rom number'#10+
            ' E  verify rom erasure'#10' C  compare rom with memory'#10' W  write memory to file'#10+
            ' S  change data in memory'#10' V  verify rom'#10' F  set first adr'#10' L  set last adr'#10+
            ' D  set skew factor'#10' A  verify erasure, programm and compare'#10' B  bye'#10)
    end;
    if ROMNo>=Skew then ROMNo:=Skew-1;
    if Last<First then Last:=First
  until False
end;

begin
  Run
end.

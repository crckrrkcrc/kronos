program UsrRemind;
{$mode objfpc}{$H+}{$B-}{$J-}{$codepage utf8}
uses ExArmCopy, ExArmClock, StdIO, tskArgs, tskEnv, BIO, osKernel;

procedure Run;
const
  Default='REMIND.DAT';
  Months: array[1..12] of PAnsiChar=('January','February','March','April','May','June',
    'July','August','September','October','November','December');
  Days: array[0..6] of PAnsiChar=('Monday','Tuesday','Wednesday','Thursday','Friday','Saturday','Sunday');
  RUS: array[1..12] of PAnsiChar=('Янв','Фев','Мар','Апр','Май','Июн','Июл','Авг','Сен','Окт','Ноя','Дек');
{$I usrtextio.inc}
type
  TPiece=record First,Count: Integer end;
  TBinding=record Id,Value: TPiece end;
  TCall=record Id: TPiece; First,Count: Integer end;
var
  Source: array[0..196607] of AnsiChar;
  Token: TPiece;
  Bindings: array[0..255] of TBinding;
  Calls: array[0..1023] of TCall;
  Params: array[0..4095] of TPiece;
  NumBindings,NumCalls,NumParams,Cursor,Size,Now,Index: Integer;
  Date: TArmDate;
  Path: TName;
  Marked: Boolean;
  Symbol: AnsiChar;

  procedure Bad;
  begin
    Print('remind: syntax error in "'); Print(@Path); Print('" at byte ');
    StdIO.WriteNumber(Cursor); Print(#10); Service(cmStop,nil,1)
  end;

  procedure Border(Count: Integer);
  begin
    while Count>0 do begin Print('╓'); Dec(Count) end
  end;

  function Digits(Value: Integer): Integer;
  begin
    Result:=1;
    while Value>=10 do begin Inc(Result); Value:=Value div 10 end
  end;

  procedure Heading;
  var Week: Integer;
  begin
    Week:=(Cardinal(Now) div 86400)+2; Dec(Week,Integer(Cardinal(Week) div 7)*7);
    Border(58-Span('mention for ,  , ')-Span(Days[Week])-Span(Months[Date.Month])-Digits(Date.Day)-Digits(Date.Year));
    Print('mention for '); Print(Days[Week]); Print(', '); Print(Months[Date.Month]); Print(' ');
    StdIO.WriteNumber(Date.Day); Print(', '); StdIO.WriteNumber(Date.Year); Border(6);
    Marked:=True
  end;

  function Current: AnsiChar;
  begin
    if Cursor>=Size then Exit(#0);
    Result:=Source[Cursor]
  end;

  function Letter(C: AnsiChar): Boolean;
  begin
    Result:=C in ['A'..'Z','a'..'z',#128..#255]
  end;

  procedure Next;
  var Quote: AnsiChar;
  begin
    repeat
      while Current in [' ',#9,#10,#13,#30] do Inc(Cursor);
      if Current<>'%' then Break;
      while not (Current in [#0,#10,#13,#30]) do Inc(Cursor)
    until False;
    Token.First:=Cursor; Symbol:=Current;
    if Symbol=#0 then begin Token.Count:=0; Exit end;
    if Letter(Symbol) then begin
      Symbol:='I';
      while Letter(Current) or (Current in ['0'..'9']) do Inc(Cursor)
    end else if Symbol in ['0'..'9'] then begin
      Symbol:='N';
      while Current in ['0'..'9'] do Inc(Cursor)
    end else if Symbol in ['"',''''] then begin
      Quote:=Symbol; Symbol:='S'; Inc(Cursor); Token.First:=Cursor;
      while not (Current in [#0,#10,#13,#30]) and (Current<>Quote) do Inc(Cursor);
      if Current<>Quote then Bad;
      Token.Count:=Cursor-Token.First; Inc(Cursor); Exit
    end else Inc(Cursor);
    Token.Count:=Cursor-Token.First
  end;

  function IsText(Name: PAnsiChar): Boolean;
  var K: Integer;
  begin
    if (Symbol<>'I') or (Span(Name)<>Token.Count) then Exit(False);
    for K:=0 to Token.Count-1 do if Source[Token.First+K]<>Name[K] then Exit(False);
    Result:=True
  end;

  function Same(const A,B: TPiece): Boolean;
  var I: Integer;
  begin
    if A.Count<>B.Count then Exit(False);
    for I:=0 to A.Count-1 do if Source[A.First+I]<>Source[B.First+I] then Exit(False);
    Result:=True
  end;

  function Resolved: TPiece;
  var I: Integer;
  begin
    if Symbol='I' then
      for I:=NumBindings-1 downto 0 do
        if Same(Bindings[I].Id,Token) then Exit(Bindings[I].Value);
    Result:=Token
  end;

  procedure Expect(C: AnsiChar);
  begin
    if Symbol<>C then Bad;
    Next
  end;

  function DatePart: Integer;
  var I: Integer;
  begin
    if IsText('XX') then Result:=-1
    else begin
      if (Symbol<>'N') or (Token.Count>4) then Bad;
      Result:=0; for I:=0 to Token.Count-1 do Result:=10*Result+Ord(Source[Token.First+I])-48
    end;
    Next
  end;

  function Today: Boolean;
  var D,M,Y,I,K: Integer;
      English,Russian: Boolean;
  begin
    D:=DatePart; Expect('-'); M:=-1;
    if not IsText('XX') then begin
      if Symbol<>'I' then Bad;
      for I:=1 to 12 do begin
        English:=Token.Count>=3;
        Russian:=Token.Count>=6;
        for K:=0 to 2 do begin
          if English then English:=(Ord(Source[Token.First+K]) and $DF)=(Ord(Months[I][K]) and $DF);
          if Russian then Russian:=(Source[Token.First+K*2]=RUS[I][K*2]) and
            ((Ord(Source[Token.First+K*2+1]) and $DF)=(Ord(RUS[I][K*2+1]) and $DF))
        end;
        if English or Russian then begin M:=I; Break end
      end;
      if M<0 then Bad
    end;
    Next; Expect('-'); Y:=DatePart;
    if (Y>=0) and (Y<100) then Inc(Y,1900);
    Result:=((D<0) or (D=Date.Day)) and ((M<0) or (M=Date.Month)) and ((Y<0) or (Y=Date.Year))
  end;

  procedure Bind(const Id,Val: TPiece);
  begin
    if NumBindings>=Length(Bindings) then Error('remind: too many constants');
    Bindings[NumBindings].Id:=Id; Bindings[NumBindings].Value:=Val;
    Inc(NumBindings)
  end;

  procedure Choose;
  var Ok,Match: Boolean;
      C: TCall;
  begin
    Next;
    while not IsText('END') do begin
      Ok:=Today;
      while Symbol<>':' do begin
        if Symbol=',' then Next;
        Match:=Today; Ok:=Ok or Match
      end;
      Next;
      while Symbol<>';' do begin
        C.Id:=Token; C.First:=NumParams; C.Count:=0;
        Expect('I');
        if Symbol='(' then begin
          Next;
          while Symbol<>')' do begin
            if not (Symbol in ['S','I']) then Bad;
            if Ok then begin
              if NumParams=Length(Params) then Error('remind: too many arguments');
              Params[NumParams]:=Resolved; Inc(NumParams); Inc(C.Count)
            end;
            Next;
            if Symbol=',' then Next else if Symbol<>')' then Bad
          end;
          Next
        end;
        if Ok then begin
          if NumCalls=Length(Calls) then Error('remind: too many events');
          Calls[NumCalls]:=C; Inc(NumCalls)
        end;
        if Symbol=',' then Next else if Symbol<>';' then Bad
      end;
      Next
    end;
    Next
  end;

  procedure Display;
  var Name,Piece: TPiece;
      Start,EndPos,Scan,Used,I,Saved,EndToken: Integer;
  begin
    Next; Name:=Token; Expect('I');
    Start:=Token.First;
    while (Symbol<>#0) and not IsText('END') do Next;
    if Symbol=#0 then Bad;
    EndPos:=Token.First;
    Next; EndToken:=Token.First-Ord(Symbol='S');
    for I:=0 to NumCalls-1 do if Same(Calls[I].Id,Name) then begin
      Saved:=NumBindings;
      Cursor:=Start; Next; Used:=0;
      if Symbol='(' then begin
        Next;
        while Symbol<>')' do begin
          if (Symbol<>'I') or (Used=Calls[I].Count) then Bad;
          Bind(Token,Params[Calls[I].First+Used]); Inc(Used); Next;
          if Symbol=',' then Next else if Symbol<>')' then Bad
        end;
        Next
      end;
      if Used<>Calls[I].Count then Bad;
      if Symbol<>';' then Bad;
      Heading;
      Scan:=Cursor;
      repeat
        Next;
        if Symbol=#0 then Bad;
        if Token.First>Scan then StdIO.WriteString(@Source[Scan],Token.First-Scan-Ord(Symbol='S'));
        if Token.First>=EndPos then Break;
        Piece:=Resolved;
        if Piece.Count>0 then StdIO.WriteString(@Source[Piece.First],Piece.Count);
        Scan:=Cursor
      until False;
      Calls[I].Id.Count:=0; NumBindings:=Saved
    end;
    Cursor:=EndToken; Next
  end;

  procedure CheckFile(Name: PAnsiChar; Optional: Boolean);
  var I: Integer; Id: TPiece;
  begin
    if Name<>@Path[0] then Save(Path,Name);
    if not Stat(@Path) then begin
      if not Optional then begin Print('open("'); Print(@Path); Print('"): no such entry'#10) end;
      Exit
    end;
    Size:=Req.Size;
    if (Size<0) or (Size>Length(Source)) then Error('remind: file too large');
    ReadBytes(@Path,0,@Source,Size);
    NumBindings:=0; NumCalls:=0; NumParams:=0; Cursor:=0;
    Next;
    while Symbol<>'.' do begin
      if IsText('CHOOSE') then Choose
      else if IsText('TEXT') then Display
      else if IsText('CONST') then begin
        Next; Id:=Token; Expect('I'); Expect('=');
        if Symbol<>'S' then Bad;
        Bind(Id,Token); Next
      end else if Symbol=#0 then begin
        Print('Неожиданный конец текста!'#13#10); Service(cmStop); Exit
      end else Bad;
      if Symbol=';' then Next
    end;
    for I:=0 to NumCalls-1 do
      if Calls[I].Id.Count>0 then begin
        Print('undefined text: ');
        StdIO.WriteString(@Source[Calls[I].Id.First],Calls[I].Id.Count); Print(#10)
      end
  end;

  procedure ForDay;
  var S: PAnsiChar; K,I: Integer;
  begin
    osKernel.ClockOp(clkUnpack,Now,@Date);
    Marked:=False;
    if not tskEnv.GetEnv('ETC',S,K) then S:='.';
    Join(Path,S,Default);
    CheckFile(@Path,True);
    for I:=0 to tskArgs.WordCount-1 do CheckFile(WordAt(I),False);
    if Marked then begin Border(43); Print(' DON''T FORGET! '); Border(6); Print(#10) end
  end;

var Key,CursorCol,I: Integer;
    Stamp: TArmDate;
begin
  if Flag('h') then begin
    Print('  "remind" of events of date utility (c)1991 KRONOS'#10+
      'usage:'#10'   remind [-dh] { file_name }'#10'                           Hadrian, Jan 29, 91'#10);
    Exit
  end;
  Now:=osKernel.ClockOp(clkTime,0,nil);
  if not Flag('d') then begin ForDay; Exit end;
  CursorCol:=0;
  repeat
    osKernel.ClockOp(clkUnpack,Now,@Stamp);
    Print(#13'Day '); StdIO.WriteNumber(Stamp.Day); Print(' month '); StdIO.WriteNumber(Stamp.Month);
    Print(' year '); StdIO.WriteNumber(Stamp.Year); Print('   +/- changes, arrows select, Enter displays, Esc quits  ');
    Service(cmFlush); Key:=osKernel.ClockOp(clkReadKey,1,nil);
    case Key of
      -1,27: Exit;
      13,10: begin Print(#10); ForDay end;
      131,130: begin Inc(CursorCol,1+Ord(Key=131)); if CursorCol>2 then Dec(CursorCol,3) end;
      43,45,128,129: begin
        if Key in [43,128] then I:=1 else I:=-1;
        case CursorCol of
          0: Inc(Stamp.Day,I);
          1: Inc(Stamp.Month,I);
          2: Inc(Stamp.Year,I)
        end;
        I:=osKernel.ClockOp(clkPack,0,@Stamp);
        if I>=0 then Now:=I
      end
    end
  until False
end;
begin
  Run
end.

program UsrPtp;
{$mode objfpc}{$H+}{$B-}{$J-}{$codepage utf8}
uses ExArmCopy, ExArmClock, StdIO, tskArgs, BIO, osKernel;

procedure Run;
{$I usrtextio.inc}
type TLine=array[0..256] of AnsiChar;
var Index,Page,Start,First,Lines,Width,Lfs,Top,Inner,Margin,Delay,Space,Used: Integer;
    Paging,AskPage,Emitting,Controls,Single,Header,Footer: Boolean;
    Path: TName;
    Titles: array[0..3] of TLine;

  function Option(Key: PAnsiChar; Initial,Min: Integer): Integer;
  begin
    if not tskArgs.ArgumentNumber(Key,Result) then Result:=Initial;
    if Result<Min then Result:=Min;
    if Result>8192 then Error('ptp: option too large')
  end;

  procedure EOL;
  var K: Integer;
  begin
    if Emitting then for K:=1 to (Lfs+Ord(Lfs<2)) div 2 do Print(#13#10);
    Inc(Used,Lfs)
  end;

  procedure Blanks(N: Integer);
  begin
    while N>0 do begin Print(' '); Dec(N) end
  end;

  procedure WriteLine(S: PAnsiChar; Expand: Boolean);
  var I,P,K: Integer;
      C: AnsiChar;
      Date: TArmDate;

    procedure Pair(V: Integer);
    begin
      if V<10 then Print('0');
      StdIO.WriteNumber(V)
    end;

  begin
    if Emitting and (S^<>#0) then begin
      Blanks(Margin+Ord(Single or Odd(Page))*Inner);
      while S^<>#0 do begin
        C:=S^; Inc(S);
        if (C='@') and (Controls or Expand) and (S^<>#0) then begin
          K:=0;
          while S^ in ['0'..'9'] do begin
            K:=K*10+Ord(S^)-48; Inc(S);
            if K>8192 then Error('ptp: bad format')
          end;
          case S^ of
            '@': Print('@');
            '<': Print(#13);
            '.': Blanks(K);
            'P': Page:=K;
            'M': Inner:=K;
            'm': Margin:=K;
            'l': if K>0 then Lfs:=K;
            'L': if K>0 then Lines:=K;
            #0: Exit
          end;
          Inc(S)
        end else if Expand and (C='%') and (S^<>#0) then begin
          P:=0;
          if S^='-' then Inc(S);
          while S^ in ['0'..'9'] do begin
            P:=P*10+Ord(S^)-48; Inc(S);
            if P>8192 then Error('ptp: bad field')
          end;
          osKernel.ClockOp(clkUnpack,osKernel.ClockOp(clkTime,0,nil),@Date);
          case S^ of
            's': Print(@Path);
            'x': Blanks(P);
            'K': Print('(c) KRONOS');
            'D': begin Pair(Date.Day); Print('-'); Pair(Date.Month); Print('-'); StdIO.WriteNumber(Date.Year) end;
            'T': begin Pair(Date.Hour); Print(':'); Pair(Date.Minute); Print('.'); Pair(Date.Second) end;
            'd','h','i','b','o': begin
              I:=Page; while I>0 do begin Dec(P); I:=I div 10 end;
              Blanks(P); StdIO.WriteNumber(Page)
            end;
            #0: Exit
            else StdIO.WriteString(S,1)
          end;
          Inc(S)
        end else StdIO.WriteString(@C,1)
      end
    end;
    EOL
  end;

  procedure EndPage;
  var I: Integer;
  begin
    if not Paging then Exit;
    if Footer then begin
      EOL; EOL;
      if Titles[2+Ord(Single or Odd(Page))][0]=#0 then begin
        if Emitting then begin
          Blanks(Margin+Ord(Single or Odd(Page))*Inner);
          if Odd(Page) then Print('(c) KRONOS') else StdIO.WriteNumber(Page);
          Blanks(Width-11);
          if Odd(Page) then StdIO.WriteNumber(Page) else Print('(c) KRONOS')
        end;
        EOL
      end else WriteLine(@Titles[2+Ord(Single or Odd(Page))],True)
    end;
    if Emitting then begin
      if tskArgs.HasFlag('+','r') then for I:=1 to Space do EOL
      else Print(#13#10#13#10#13#10)
    end;
    Inc(Page); Paging:=False
  end;

  procedure NewPage;
  var K,I: Integer; Date: TArmDate;
  begin
    Paging:=True; Used:=0;
    Emitting:=Page>=First;
    if Emitting and AskPage then begin
      Print('May I print page '); StdIO.WriteNumber(Page);
      Emitting:=Ask(' ?')
    end;
    for I:=1 to Top do EOL;
    if Emitting and (Delay>0) then osKernel.ClockOp(clkDelayMs,Delay*1000,nil);
    if Header then begin
      K:=Ord(Single or Odd(Page));
      if Titles[K][0]=#0 then begin
        if Emitting then begin
          Blanks(Margin+K*Inner);
          if K=0 then Print(@Path);
          if K=0 then Blanks(Width-11-Span(@Path));
          with Date do begin
            osKernel.ClockOp(clkUnpack,osKernel.ClockOp(clkTime,0,nil),@Date);
            if Day<10 then Print('0'); StdIO.WriteNumber(Day); Print('-');
            if Month<10 then Print('0'); StdIO.WriteNumber(Month); Print('-'); StdIO.WriteNumber(Year)
          end;
          if K=1 then begin Blanks(Width-11-Span(@Path)); Print(@Path) end;
          EOL
        end else EOL
      end else WriteLine(@Titles[K],True);
      EOL
    end
  end;

  procedure PrintFile;
  var Line: TLine;
      Block: array[0..4095] of AnsiChar;
      Size,Pos,Count,I,N,Slot,J: Integer;
      Ch,Quote: AnsiChar;
      LastCR: Boolean;

    procedure Emit;
    var P: PAnsiChar;
    begin
      Line[N]:=#0; N:=0;
      if Equal(@Line,'.PAGE') then begin
        if Paging then while Used<2*Lines do EOL;
        EndPage; Exit
      end;
      if Equal(@Line,'.HEAD') or Equal(@Line,'.TAIL') then Exit;
      if (Span(@Line)>6) and (Line[0]='.') and (Line[5]=' ') then begin
        Line[5]:=#0;
        if Equal(@Line,'.HEAD') or Equal(@Line,'.TAIL') then begin
          Slot:=Ord(Line[1]='T')*2;
          P:=@Line[6]; while P^=' ' do Inc(P);
          if not (P^ in ['0','1']) then Error('ptp: bad header/footer');
          Inc(Slot,Ord(P^)-48); Inc(P);
          while P^=' ' do Inc(P);
          if not (P^ in ['"','''']) then Error('ptp: quote expected');
          Quote:=P^; Inc(P); J:=0;
          while (P^<>#0) and (P^<>Quote) do begin
            Titles[Slot][J]:=P^; Inc(P); Inc(J)
          end;
          if P^<>Quote then Error('ptp: unclosed decoration');
          Titles[Slot][J]:=#0; Exit
        end;
        Line[5]:=' '
      end;
      if not Paging then NewPage;
      WriteLine(@Line,Controls and (Line[0]<>'.'));
      if Used>=2*Lines then EndPage
    end;

  begin
    if Req.Mode and 13<>0 then Exit;
    Save(Path,Req.Source);
    I:=Span(@Path)-1;
    while (I>=0) and (Path[I]<>'.') do Dec(I);
    if (I>=0) and (Equal(@Path[I+1],'cod') or Equal(@Path[I+1],'ref') or Equal(@Path[I+1],'sym')) then Exit;
    Check(Service(cmStat,@Path),@Path);
    Size:=Req.Size;
    Print('Printing "'); Print(@Path); Print('"'#10);
    if not tskArgs.HasFlag('+','z') then Page:=Start;
    Paging:=False; Pos:=0; LastCR:=False; N:=0;
    while Pos<Size do begin
      Count:=Size-Pos;
      if Count>Length(Block) then Count:=Length(Block);
      ReadBytes(@Path,Pos,@Block,Count); Inc(Pos,Count);
      for I:=0 to Count-1 do begin
        Ch:=Block[I];
        if (Ch<>#10) or not LastCR then begin
          if Ch in [#0,#10,#13,#30] then Emit
          else begin
            Line[N]:=Ch; Inc(N);
            if N=High(Line) then Emit
          end
        end;
        LastCR:=Ch=#13
      end
    end;
    if N<>0 then Emit;
    if Paging then while Used<2*Lines do EOL;
    EndPage
  end;

var Code: Integer;
begin
  if tskArgs.WordCount=0 then begin
    Print('ptp v0.2.1  /06-Mar-90/ (c) KRONOS '#10+
      '   Produce Toilet Paper:'#10+
      'ptp {<путь>/<образец>} [-htq] [+iortz] [lines=n] [width=n] [int=n]'#10+
      '    [page=n] [from=n] [gap=n] [ma=n] [mo=n] [font=n] [del=n]'#10+
      'Распечатывает файлы, сопоставившиеся с образцом'#10+
      'Ключи:'#10+
      '  +z    Сквозная нумерация страниц (для множества файлов)'#10+
      '  +o    Печать на одной стороне листа'#10+
      '  +r    (Roll) Печать на рулонной бумаге'#10+
      '  -h(t) Не печатать верхнюю(нижнюю) декоративные строки'#10+
      '  -q    Не запрашивать подтверждения на печать'#10+
      '  +t    Вывод вместо принтера на терминал'#10+
      '  +i    Рассматривать @-последовательности в тексте, как команды'#10);
    Exit
  end;
  if not tskArgs.HasFlag('+','t') then begin Print('No line printer driver name in environment'#10#10); Exit end;
  Width:=Option('width',64,1); Lines:=Option('lines',59,1);
  Margin:=Option('mo',8,1); Inner:=Option('ma',5,1);
  Lfs:=Option('int',2,1); Top:=Option('upma',0,0);
  Space:=Option('gap',1,1); Page:=Option('page',1,1);
  First:=Option('from',1,1); Start:=Page;
  Delay:=Option('del',0,0);
  Controls:=tskArgs.HasFlag('+','i');
  Single:=tskArgs.HasFlag('+','o') or tskArgs.HasFlag('+','r');
  Header:=not Flag('h'); Footer:=not Flag('t');
  AskPage:=not Flag('q') and (Service(cmInteractive)<>0);
  if Footer and (Lines>3) then Dec(Lines,3);
  for Index:=0 to High(Titles) do Titles[Index][0]:=#0;
  for Index:=0 to tskArgs.WordCount-1 do begin
    Check(Service(cmStart,WordAt(Index),1),WordAt(Index));
    repeat
      Code:=Service(cmAdvance);
      if Code<>1 then Break;
      while Service(cmNext)=1 do PrintFile
    until False;
    Check(Code,WordAt(Index))
  end
end;
begin
  Run
end.

program UsrLogic;
{$mode objfpc}{$H+}{$B-}{$J-}
uses ExArmCopy, StdIO, BIO, osKernel;

{ users/math/logic.m. A truth table packs all 32 assignments of A..E in
  a single word. The adaptation in extra_sources.py limits the answer keys. }
const
  MaxLength=70;
  Duration=120000;
  Letters: array[0..4] of Cardinal=($AAAAAAAA,$CCCCCCCC,$F0F0F0F0,$FF00FF00,$FFFF0000);
type
  TExpression=record
    Value: Cardinal;
    Priority,Count: Integer;
    Chars: array[0..MaxLength-1] of AnsiChar
  end;

procedure Run;
var Seed: Cardinal;
    Best,Right,Wrong,Score,Level,Answer,I: Integer;
    Assignment,Elapsed,Start: Cardinal;
    E: TExpression;
    {$I usrgrammaroutput.inc}

  function Choice(Span: Integer): Integer;
  begin
    Seed:=(Seed*25173+13849) and $FFFF;
    Result:=Seed shr 3;
    while Result>=Span do Dec(Result,Span)
  end;

  function Construct(out F: TExpression; Depth: Integer): Boolean;
  var G: TExpression;
      L,R,Op,J: Integer;

    function Wrap(var X: TExpression): Boolean;
    var N: Integer;
    begin
      if X.Priority<=Op then Exit(True);
      if X.Count+2>MaxLength then Exit(False);
      for N:=X.Count downto 1 do X.Chars[N]:=X.Chars[N-1];
      X.Chars[0]:='('; X.Chars[1+X.Count]:=')';
      Inc(X.Count,2);
      Result:=True
    end;

  begin
    if Depth<=0 then begin
      J:=Choice(5);
      F.Value:=Letters[J]; F.Priority:=0; F.Count:=1;
      F.Chars[0]:=Chr(Ord('A')+J);
      Exit(True)
    end;
    L:=Depth-1; R:=Depth-1;
    if Choice(4)=0 then Dec(L);
    if Choice(4)=0 then Dec(R);
    Op:=Choice(3);
    if not Construct(F,L) or not Construct(G,R) or not Wrap(F) then Exit(False);
    if Op=0 then begin
      if F.Count=MaxLength then Exit(False);
      for J:=F.Count downto 1 do F.Chars[J]:=F.Chars[J-1];
      F.Chars[0]:='^'; Inc(F.Count);
      F.Value:=not F.Value
    end else begin
      if not Wrap(G) or (F.Count+1+G.Count>MaxLength) then Exit(False);
      if Op=1 then begin
        F.Chars[F.Count]:='&'; F.Value:=F.Value and G.Value
      end else begin
        F.Chars[F.Count]:='+'; F.Value:=F.Value or G.Value
      end;
      Inc(F.Count);
      for J:=0 to G.Count-1 do F.Chars[F.Count+J]:=G.Chars[J];
      Inc(F.Count,G.Count)
    end;
    F.Priority:=Op;
    Result:=True
  end;

  function ReadAnswer: Integer;
  begin
    Flush;
    BIO.CopyOp(cmFlush,0,nil);
    repeat
      Result:=BIO.CopyOp(cmReadKey,1,nil);
      if (Result<0) or (Result=27) then Exit(-1)
    until Result in [Ord('0'),Ord('1'),Ord('n'),Ord('y')]
  end;

begin
  Seed:=ClockMs and $FFFF; Best:=0; Used:=0;
  repeat
    Right:=0; Wrong:=0; Score:=0; Level:=1; Elapsed:=0;
    repeat
      Assignment:=0;
      Text(#10#10);
      for I:=0 to 4 do begin
        Put(Chr(65+I)); Put('=');
        if Choice(1000)<500 then begin Assignment:=Assignment or (1 shl I); Put('1') end
        else Put('0');
        Put(' ')
      end;
      repeat until Construct(E,Level);
      EndLine;
      StdIO.WriteString(@E.Chars,E.Count);
      Text(' = '); Flush;
      Start:=ClockMs;
      Answer:=ReadAnswer;
      if Answer<0 then Exit;
      Inc(Elapsed,ClockMs-Start);
      if (Answer<>Ord('0'))=((E.Value and (Cardinal(1) shl Assignment))<>0) then begin
        Inc(Right); Inc(Score,E.Count); Text('OK');
        if Level<6 then Inc(Level)
      end else begin
        Inc(Wrong); Dec(Score,E.Count); Text('bad...');
        if Level>1 then Dec(Level)
      end;
      Put(#10); Decimal(Right); Put(':'); Decimal(Wrong);
      Text(', result='); Decimal(Score);
      Text(', time='); Decimal(Elapsed div 1000)
    until Elapsed>=Duration;
    if Score>Best then Best:=Score;
    Text(#10' Your time is up. Once again?');
    Answer:=ReadAnswer;
    if Answer<0 then Exit
  until Answer=Ord('n');
  if Best>0 then begin Text('Your best result is '); Decimal(Best) end
  else Text('BANAN!!!');
  Flush
end;

begin
  Run
end.

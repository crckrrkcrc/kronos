program UsrExCal;
{$mode objfpc}{$H+}{$B-}{$J-}
uses ExArmArchive, ExArmCopy, StdIO, tskArgs, BIO;

{ ExExCal grammar. The current character is already consumed, except at EOF.
  Values are 32-bit words. A format directive changes how subsequent numbers
  and operators interpret them. }
procedure Run;
var
  Buf: TArmNumber;
  Input: TCopyRequest;
  P,I,N,Value: LongInt;
  Ch,Fmt: AnsiChar;
  Floating: Boolean;

  procedure Invalid;
  begin
    StdIO.Fail('invalid expression',nil)
  end;

  procedure Next;
  begin
    repeat
      Ch:=Buf.Text[P];
      if Ch=#0 then Exit;
      Inc(P);
      if Ch='%' then begin
        Fmt:=Buf.Text[P];
        case Fmt of
          'i','d','c','g','f','e','b','h','{','}': Floating:=Fmt in ['g','f','e'];
          else Invalid
        end;
        Inc(P);
        Ch:=' '
      end
    until Ch<>' '
  end;

  function Binary(Op: AnsiChar; A,B: LongInt): LongInt;
  var Service: Integer;
  begin
    if Floating then Service:=arFloat
    else case Op of
      '+': Exit(A+B);
      '-': Exit(A-B);
      '*': Exit(A*B);
      '/': Service:=arDivide;
      '\': Service:=arModulo;
      else begin Invalid; Exit(0) end
    end;
    Buf.A:=A; Buf.B:=B;
    if BIO.FileOp(Service,Ord(Op),@Buf)=0 then Invalid;
    Result:=Buf.A
  end;

  function Sum: LongInt; forward;

  function Factor: LongInt;
  var Old: Boolean;
      A,B,J: LongInt;
      Bits: Cardinal;
  begin
    case Ch of
      '0'..'9': begin
        Buf.B:=Ord(Floating);
        P:=BIO.FileOp(arScan,P-1,@Buf);
        if P=0 then Invalid;
        Result:=Buf.A
      end;
      '(': begin
        Next;
        Result:=Sum;
        if Ch<>')' then Invalid
      end;
      '{': begin
        Old:=Floating;
        Floating:=False;
        Bits:=0;
        Next;
        if Ch<>'}' then repeat
          A:=Sum;
          if A<0 then A:=0;
          B:=A;
          if (Ch='.') and (Buf.Text[P]='.') then begin
            Inc(P); Next; B:=Sum
          end;
          if B>31 then B:=31;
          for J:=A to B do Bits:=Bits or (Cardinal(1) shl J);
          if Ch<>',' then Break;
          Next
        until False;
        if Ch<>'}' then Invalid;
        Floating:=Old;
        Result:=LongInt(Bits)
      end;
      else Invalid
    end;
    Next
  end;

  function Term: LongInt;
  var Op: AnsiChar;
  begin
    Result:=Factor;
    while Ch in ['*','/','\'] do begin
      Op:=Ch; Next;
      Result:=Binary(Op,Result,Factor)
    end
  end;

  function Sum: LongInt;
  var Op: AnsiChar;
  begin
    if Ch in ['+','-'] then Result:=0 else Result:=Term;
    while Ch in ['+','-'] do begin
      Op:=Ch; Next;
      Result:=Binary(Op,Result,Term)
    end
  end;

  procedure Add(C: AnsiChar);
  begin
    if N>=255 then StdIO.Fail('expression longer than 255 bytes',nil);
    Buf.Text[N]:=C;
    Inc(N)
  end;

begin
  if (tskArgs.Argc=0) or ((tskArgs.Argc=1) and (tskArgs.Arg(0)[0]='-') and
     (tskArgs.Arg(0)[1]='h') and (tskArgs.Arg(0)[2]=#0)) then begin
    StdIO.WriteString('usage: excal.pas EXPRESSION'#10,-1);
    Exit
  end;
  N:=0;
  for I:=0 to tskArgs.Argc-1 do begin
    if N<>0 then Add(' ');
    Input.Source:=tskArgs.Arg(I);
    BIO.CopyOp(cmEncode,0,@Input);
    while Input.Target^<>#0 do begin Add(Input.Target^); Inc(Input.Target) end
  end;
  Buf.Text[N]:=#0;
  P:=0; Fmt:='d'; Floating:=False;
  while not (Buf.Text[P] in [#0,'0'..'9','(','+','-','%']) do Inc(P);
  Next;
  Value:=Sum;
  if Ch='=' then begin
    N:=P-1;
    while (N>0) and (Buf.Text[N-1]<=' ') do Dec(N)
  end else if Ch<>#0 then Invalid;
  Buf.A:=Value; Buf.B:=N;
  if BIO.FileOp(arFormat,Ord(Fmt),@Buf)=0 then Invalid
end;

begin
  Run
end.

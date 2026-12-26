unit ExExCal;
{$mode objfpc}{$H+}{$B-}
interface
uses ExExMem;

function Calculate(Editor: TEditorMemory): Boolean;

implementation
uses SysUtils, ExKronos, ExFormats, ExStrings;

type
  EExpression = class(Exception);
  TValue = record
    case Boolean of
      False: (I: LongInt);
      True: (R: Single);
  end;

function Calculate(Editor: TEditorMemory): Boolean;
var Text,Fmt: RawByteString;
    Buf: array[0..256] of AnsiChar;
    P: Integer;
    Ch: AnsiChar;
    Floating: Boolean;
    Value: TValue;

  procedure Invalid;
  begin raise EExpression.Create('error') end;

  procedure Next;
  begin
    repeat
      Ch := Buf[P];
      if Ch=#0 then Exit;
      Inc(P);
      if Ch='%' then
      begin
        Ch := Buf[P];
        case Ch of
          'i','d','c','g','f','e': Fmt := '%'+Ch;
          'b','h': Fmt := '%'+Ch+Ch;
          '{','}': Fmt := '%{}';
        else Invalid end;
        Floating := Ch in ['g','f','e'];
        Ch := ' ';
        Inc(P);
      end;
    until Ch<>' ';
  end;

  function Number: TValue;
  var A,B: Integer;
      I: Cardinal;
      R: Single;
      IntOK,RealOK: Boolean;
  begin
    A := P-1; B := A;
    IScan(I,Buf,A,IntOK);
    RScan(R,Buf,B,RealOK);
    if RealOK and (not IntOK or ((B>A) and (Buf[B-1]<>Buf[B]))) then
    begin
      if Floating then Result.R := R
      else
      begin
        if (R>High(LongInt)) or (R<Low(LongInt)) then Invalid;
        Result.I := LongInt(Trunc(R));
      end;
      P := B;
    end
    else
    begin
      if not IntOK then Invalid;
      if Floating then Result.R := LongInt(I) else Result.I := LongInt(I);
      P := A;
    end;
  end;

  function Binary(Op: AnsiChar; A,B: TValue): TValue;
  begin
    if Floating then
      case Op of
        '+': Result.R := A.R+B.R;
        '-': Result.R := A.R-B.R;
        '*': Result.R := A.R*B.R;
        '/': if B.R=0 then Invalid else Result.R := A.R/B.R;
      else Invalid end
    else
      case Op of
        '+': Result.I := LongInt(Int64(A.I)+B.I);
        '-': Result.I := LongInt(Int64(A.I)-B.I);
        '*': Result.I := LongInt(Int64(A.I)*B.I);
        '/': if B.I=0 then Invalid else Result.I := KronosDivide(A.I,B.I,kdDiv);
        '\': if B.I=0 then Invalid else Result.I := KronosDivide(A.I,B.I,kdMod);
      else Invalid end;
  end;

  function Sum: TValue; forward;

  function Factor: TValue;
  var Old: Boolean;
      A,B,J: Integer;
      Bits: Cardinal;
  begin
    case Ch of
      '0'..'9': Result := Number;
      '(': begin
        Next;
        Result := Sum;
        if Ch<>')' then Invalid;
      end;
      '{': begin
        Old := Floating;
        Floating := False;
        Bits := 0;
        Next;
        if Ch<>'}' then
          repeat
            A := Sum.I;
            if A<0 then A := 0;
            B := A;
            if (Ch='.') and (Buf[P]='.') then
            begin Inc(P); Next; B := Sum.I end;
            if B>31 then B := 31;
            for J := A to B do Bits := Bits or (Cardinal(1) shl J);
            if Ch<>',' then Break;
            Next;
          until False;
        if Ch<>'}' then Invalid;
        Floating := Old;
        Result.I := LongInt(Bits);
      end;
    else Invalid end;
    Next;
  end;

  function Term: TValue;
  var Op: AnsiChar;
  begin
    Result := Factor;
    while Ch in ['*','/','\'] do
    begin
      Op := Ch;
      Next;
      Result := Binary(Op,Result,Factor);
    end;
  end;

  function Sum: TValue;
  var Op: AnsiChar;
  begin
    if Ch in ['+','-'] then Result.I := 0 else Result := Term;
    while Ch in ['+','-'] do
    begin
      Op := Ch;
      Next;
      Result := Binary(Op,Result,Term);
    end;
  end;

begin
  Result := False;
  Text := Editor.Get;
  Fmt := '%d';
  Floating := False;
  P := 0;
  FillChar(Buf,SizeOf(Buf),0);
  if Text<>'' then System.Move(Text[1],Buf[0],Length(Text));
  while not (Buf[P] in [#0,'0'..'9','(','+','-','%']) do Inc(P);
  try
    Next;
    Value := Sum;
    if Ch='=' then Text := TrimRight(System.Copy(Text,1,P-1))
    else if Ch<>#0 then Exit;
    Editor.Put(FormatBytes('%s = '+Fmt,[Text,Value.I]));
    Result := True;
  except
    on EExpression do Exit;
    on EMathError do Exit;
    on EConvertError do Exit;
  end;
end;
end.

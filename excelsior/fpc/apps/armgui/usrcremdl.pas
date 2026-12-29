program UsrCreMdl;
{$mode objfpc}{$H+}{$B-}{$J-}{$codepage utf8}
uses ExArmCopy, UsrFootprint, StdIO, tskArgs, BIO, Terminal;

procedure Run;
var
  Spec: TPackage;
  Request: TCopyRequest;
  Name: array[0..15] of AnsiChar;
  I,Distance,Spacing: LongInt;
  Ch: AnsiChar;

  procedure Message(S: PAnsiChar);
  begin
    { Terminal.print used the guest character set. }
    Request.Source:=S;
    BIO.CopyOp(cmEncode,0,@Request);
    StdIO.WriteString(Request.Target,-1)
  end;

  function Parameter(Key: PAnsiChar): LongInt;
  begin
    if not tskArgs.ArgumentNumber(Key,Result) or (Result<0) then Result:=0
  end;

begin
  if tskArgs.HasFlag('-','h') then begin
    Message('Ключи:'#10+
      'p=n  количество выводов;'#10+
      'd=n  двурядный корпус, расстояние между рядами n*2.5mm;'#10+
      's=n  однорядный корпус, расстояние между выводами n*1.25mm;'#10+
      'x=n  длина корпуса n*1.25mm;'#10+
      'y=n  ширина корпуса n*1.25mm;'#10+
      '-q   отмена запроса подтверждения.'#10);
    Exit
  end;
  if not tskArgs.ArgumentNumber('p',Spec.Pins) then begin
    Message('Укажите количество выводов: p=...'#10);
    Exit
  end;
  if (tskArgs.WordCount=0) or (tskArgs.WordAt(0)[0]=#0) then begin
    Message('Укажите имя модели.'#10);
    Exit
  end;
  { Model.String has 16 bytes including the trailing zero, in KOI8-R. }
  Request.Source:=tskArgs.WordAt(0);
  BIO.CopyOp(cmEncode,0,@Request);
  I:=0;
  while (I<High(Name)) and (Request.Target[I]<>#0) do begin
    Name[I]:=Request.Target[I];
    Inc(I)
  end;
  Name[I]:=#0;
  if tskArgs.HasFlag('-','q') then begin
    StdIO.WriteString(@Name,I);
    StdIO.WriteString(#10,1)
  end else begin
    Message('Создать модель ');
    StdIO.WriteString(@Name,I);
    StdIO.WriteString('? ',2);
    BIO.CopyOp(cmFlush,0,@Request);
    repeat
      Ch:=AnsiChar(BIO.CopyOp(cmReadKey,0,@Request));
      case Ch of
        #0,'n','N': Exit;
        'y','Y': Break;
      else
        StdIO.WriteString(#7,1);
        BIO.CopyOp(cmFlush,0,@Request)
      end
    until False;
    StdIO.WriteString(@Ch,1);
    StdIO.WriteString(#10,1)
  end;
  if Spec.Pins<0 then Spec.Pins:=0;
  Spec.WithPad:=False;
  Spec.Width:=Parameter('x')*48;
  Spec.Height:=Parameter('y')*48;
  Distance:=Parameter('d');
  Spacing:=Parameter('s');
  if Distance>0 then begin
    Spec.Layout:=DoubleRow; Spec.Pitch:=Distance*96
  end else begin
    Spec.Layout:=SingleRow; Spec.Pitch:=Spacing*48
  end;
  SavePackage(@Name,Spec)
end;

begin
  Run
end.

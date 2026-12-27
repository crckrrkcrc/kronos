unit UsrCreMdl;
{$mode objfpc}{$H+}{$B-}{$J-}{$codepage utf8}
interface
implementation
uses ExArmApi, ExArmCopy, UsrFootprint;

procedure ArmMain(const Api: TArmApi); cdecl; public name 'ArmMain';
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
    Api.CopyOp(Api.Context,cmEncode,0,@Request);
    Api.Write(Api.Context,Request.Target,-1)
  end;

  function Parameter(Key: PAnsiChar): LongInt;
  begin
    if not Api.ArgumentNumber(Api.Context,Key,Result) or (Result<0) then Result:=0
  end;

begin
  if Api.HasFlag(Api.Context,'-','h') then begin
    Message('Ключи:'#10+
      'p=n  количество выводов;'#10+
      'd=n  двурядный корпус, расстояние между рядами n*2.5mm;'#10+
      's=n  однорядный корпус, расстояние между выводами n*1.25mm;'#10+
      'x=n  длина корпуса n*1.25mm;'#10+
      'y=n  ширина корпуса n*1.25mm;'#10+
      '-q   отмена запроса подтверждения.'#10);
    Exit
  end;
  if not Api.ArgumentNumber(Api.Context,'p',Spec.Pins) then begin
    Message('Укажите количество выводов: p=...'#10);
    Exit
  end;
  if (Api.WordCount=0) or (Api.Words[0][0]=#0) then begin
    Message('Укажите имя модели.'#10);
    Exit
  end;
  { Model.String has 16 bytes including the trailing zero, in KOI8-R. }
  Request.Source:=Api.Words[0];
  Api.CopyOp(Api.Context,cmEncode,0,@Request);
  I:=0;
  while (I<High(Name)) and (Request.Target[I]<>#0) do begin
    Name[I]:=Request.Target[I];
    Inc(I)
  end;
  Name[I]:=#0;
  if Api.HasFlag(Api.Context,'-','q') then begin
    Api.Write(Api.Context,@Name,I);
    Api.Write(Api.Context,#10,1)
  end else begin
    Message('Создать модель ');
    Api.Write(Api.Context,@Name,I);
    Api.Write(Api.Context,'? ',2);
    Api.CopyOp(Api.Context,cmFlush,0,@Request);
    repeat
      Ch:=AnsiChar(Api.CopyOp(Api.Context,cmReadKey,0,@Request));
      case Ch of
        #0,'n','N': Exit;
        'y','Y': Break;
      else
        Api.Write(Api.Context,#7,1);
        Api.CopyOp(Api.Context,cmFlush,0,@Request)
      end
    until False;
    Api.Write(Api.Context,@Ch,1);
    Api.Write(Api.Context,#10,1)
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
  SavePackage(Api,@Name,Spec)
end;
end.

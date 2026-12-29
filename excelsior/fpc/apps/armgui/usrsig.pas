program UsrSig;
{$mode objfpc}{$H+}{$B-}{$J-}{$codepage utf8}
uses ExArmCopy, ExArmModel, StdIO, tskArgs, tskEnv, BIO;

procedure Run;
var Signal: TModelNode;
    Action: Integer;
  {$define ModelEditor}
  {$I usrmodel.inc}

begin
  if not OpenBoard(' MODEL  Edit signals in MODEL.mdl. Commands: fixed fantom power name bye.'#10,True) then Exit;
  while SelectObject('Имя сигнала: ','Нет сигнала ',mtSignal,Signal) do
    repeat
      Text('Сигнал '); PrintName(Signal.Name);
      Text(#10'Атрибуты :');
      if Signal.Bits and 4<>0 then Text(' fixed');
      if Signal.Bits and 2<>0 then Text(' fantom');
      if Signal.Bits and 1<>0 then Text(' power');
      Text(#10);
      Action:=Command('fixed','fantom','power','bye','name',nil);
      case Action of
        0..2: Signal.Bits:=Signal.Bits xor (4 shr Action);
        3: Break;
        4: ReadLine('New name:',@Signal.Name,16);
      else
        Text('Непонятная команда.'#10);
        Continue
      end;
      BIO.FileOp(moAttributes,Signal.Id,@Signal)
    until False;
  BIO.FileOp(moSave,Board,nil)
end;

begin
  Run
end.

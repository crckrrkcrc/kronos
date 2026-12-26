unit ExAbcDefs;
{$mode objfpc}{$H+}{$codepage utf8}
interface

const
  INFO = 23; WRK = 0; SCR = 2; SCRH = 20; SCRW = 77; LFTM = 2;
  ExistOpened = -$100;
  NotOpened = -$101;
  NoSuchWord = -$102;
  NoMemory = -$103;
  EmptyBuf = -$104;

type TExplain = procedure(Error: Integer; var S: UTF8String);
procedure VisError(Error: Integer; var S: UTF8String; Why: TExplain);

implementation

procedure VisError(Error: Integer; var S: UTF8String; Why: TExplain);
begin
  if Error >= 0 then Exit;
  case Error of
    NoSuchWord: S := S + UTF8String('Неизвестное слово');
    NoMemory: S := S + UTF8String('Нет памяти в буффере');
    EmptyBuf: S := S + UTF8String('Буффер пуст');
    NotOpened: S := S + UTF8String('Обращение к неоткрытому словарю');
    ExistOpened: S := S + UTF8String('Словарь уже открыт');
  else
    Why(Error,S);
  end;
end;
end.

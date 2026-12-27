unit Unpkr;
{$mode objfpc}{$H+}{$B-}{$J-}
interface
implementation
uses ExArmApi, ExArmCopy;

{ A PKR disk starts with a 4 KiB sector. Its final four little-endian
  words describe the payload starting at the next sector. }
procedure ArmMain(const Api: TArmApi); cdecl; public name 'ArmMain';
const Archive = True;
var Request: TCopyRequest;
    Input,Output: PAnsiChar;
    InputSize,Size,Position,Count: Integer;
    LabelWords: array[0..3] of LongInt;
    Buffer: array[0..copyChunk div 4-1] of LongWord;

  {$I armconvert.inc}

begin
  if Api.WordCount<2 then begin
    Text('unpkr pkr_file destination_file'#10);
    Exit
  end;
  Input := Api.Words[0];
  Output := Api.Words[1];
  Prepare;
  if InputSize<4096 then IOFailure(Input,Output,copyNoData);
  ReadBlock(4096-SizeOf(LabelWords),SizeOf(LabelWords),@LabelWords);
  Size := LabelWords[0];
  if Size<0 then IOFailure(Output,Output,copyBadParam);
  Text('This is disk ');
  Api.WriteNumber(Api.Context,LabelWords[1] and $FF);
  Text(' [');
  Api.WriteNumber(Api.Context,(LabelWords[1] shr 8) and $FF);
  Text(']. It has ');
  Api.WriteNumber(Api.Context,Size);
  Text(' bytes of pkr data'#10);
  if Size>copyMaxBytes-4096 then IOFailure(Output,Output,copyTooLarge);
  if Size>InputSize-4096 then IOFailure(Input,Output,copyNoData);
  Service(cmResize,Size);
  Position := 0;
  while Position<Size do begin
    Count := Size-Position;
    if Count>SizeOf(Buffer) then Count := SizeOf(Buffer);
    ReadBlock(4096+Position,Count,@Buffer);
    WriteBlock(Position,Count,@Buffer);
    Inc(Position,Count)
  end;
  Service(cmCreate)
end;
end.

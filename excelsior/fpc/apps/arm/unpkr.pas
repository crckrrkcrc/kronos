program Unpkr;
{$mode objfpc}{$H+}{$B-}{$J-}
uses ExArmCopy, StdIO, tskArgs, BIO;

{ A PKR disk starts with a 4 KiB sector. Its final four little-endian
  words describe the payload starting at the next sector. }
procedure Run;
const Archive = True;
var Request: TCopyRequest;
    Input,Output: PAnsiChar;
    InputSize,Size,Position,Count: Integer;
    LabelWords: array[0..3] of LongInt;
    Buffer: array[0..copyChunk div 4-1] of LongWord;

  {$I armconvert.inc}

begin
  if tskArgs.WordCount<2 then begin
    Text('unpkr pkr_file destination_file'#10);
    Exit
  end;
  Input := tskArgs.WordAt(0);
  Output := tskArgs.WordAt(1);
  Prepare;
  if InputSize<4096 then IOFailure(Input,Output,copyNoData);
  ReadBlock(4096-SizeOf(LabelWords),SizeOf(LabelWords),@LabelWords);
  Size := LabelWords[0];
  if Size<0 then IOFailure(Output,Output,copyBadParam);
  Text('This is disk ');
  StdIO.WriteNumber(LabelWords[1] and $FF);
  Text(' [');
  StdIO.WriteNumber((LabelWords[1] shr 8) and $FF);
  Text(']. It has ');
  StdIO.WriteNumber(Size);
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

begin
  Run
end.

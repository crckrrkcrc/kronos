unit Txc;
{$mode objfpc}{$H+}{$B-}{$J-}
interface
implementation
uses ExArmApi, ExArmCopy;

const
  { Non-identity portions of pc and kr in sys/util/major/txc.m.
    The two tables are deliberately not inverses. }
  ToPC: array[192..255] of Byte = (
    $EE,$A0,$A1,$E6,$A4,$A5,$E4,$A3,$E5,$A8,$A9,$AA,$AB,$AC,$AD,$AE,
    $AF,$EF,$E0,$E1,$E2,$E3,$A6,$A2,$EC,$EB,$A7,$E8,$ED,$E9,$E7,$EA,
    $9E,$80,$81,$96,$84,$85,$94,$83,$95,$88,$89,$8A,$8B,$8C,$8D,$8E,
    $8F,$9F,$90,$91,$92,$93,$86,$82,$9C,$9B,$87,$98,$9D,$99,$97,$9A);
  ToKronos: array[128..255] of Byte = (
    $E1,$E2,$F7,$E7,$E4,$E5,$F6,$FA,$E9,$EA,$EB,$EC,$ED,$EE,$EF,$F0,
    $F2,$F3,$F4,$F5,$E6,$E8,$E3,$FE,$FB,$FD,$FF,$F9,$F8,$FC,$E0,$F1,
    $C1,$C2,$D7,$C7,$C4,$C5,$D6,$DA,$C9,$CA,$CB,$CC,$CD,$CE,$CF,$D0,
    $B0,$B1,$B2,$B3,$B4,$B5,$B6,$B7,$B8,$B9,$BA,$BB,$BC,$BD,$BE,$BF,
    $C0,$C1,$C2,$C3,$C4,$C5,$C6,$C7,$C8,$C9,$CA,$CB,$CC,$CD,$CE,$CF,
    $D0,$D1,$D2,$D3,$D4,$D5,$D6,$D7,$D8,$D9,$DA,$DB,$DC,$DD,$DE,$DF,
    $D2,$D3,$D4,$D5,$C6,$C8,$C3,$DE,$DB,$DD,$DF,$D9,$D8,$DC,$C0,$D1,
    $F0,$F1,$F2,$F3,$F4,$F5,$F6,$F7,$F8,$F9,$FA,$FB,$FC,$FD,$FE,$FF);
  NL = $1E;

procedure ArmMain(const Api: TArmApi); cdecl; public name 'ArmMain';
const Archive = False;
var Request: TCopyRequest;
    Input,Output: PAnsiChar;
    InputSize,Position,Count,I,Written,Used,Capacity: Integer;
    { CopyOp checks the alignment of the transfer addresses. }
    Buffer,Converted: array[0..copyChunk div 4-1] of LongWord;
    ToDisk,FromDisk,PreviousCR: Boolean;
    C: Byte;

  {$I armconvert.inc}

  procedure Flush;
  begin
    if Used=0 then Exit;
    if Used>copyMaxBytes-Written then IOFailure(Output,Output,copyTooLarge);
    if Written+Used>Capacity then begin
      Capacity := 2*Capacity;
      if Capacity>copyMaxBytes then Capacity := copyMaxBytes;
      if Capacity<Written+Used then Capacity := Written+Used;
      Service(cmResize,Capacity)
    end;
    WriteBlock(Written,Used,@Converted);
    Inc(Written,Used);
    Used := 0
  end;

  procedure Put(Value: Byte);
  begin
    PByte(@Converted)[Used] := Value;
    Inc(Used);
    if Used=SizeOf(Converted) then Flush
  end;

  procedure Convert;
  begin
    { Look ahead across reads. txc.m keeps the CR before LF in -T mode
      and expands the LF itself, while -F consumes the pair together. }
    if PreviousCR then begin
      PreviousCR := False;
      if ToDisk then begin
        Put(13);
        if C<>10 then Put(10)
      end else if C=10 then Exit
    end;
    PreviousCR := C=13;
    if ToDisk then begin
      if PreviousCR then Exit;
      if C in [0,10,NL] then begin Put(13); Put(10) end
      else if C>=Low(ToPC) then Put(ToPC[C])
      else Put(C)
    end else begin
      if C in [0,10,13] then Put(NL)
      else if C>=Low(ToKronos) then Put(ToKronos[C])
      else Put(C)
    end
  end;

begin
  ToDisk := Api.HasFlag(Api.Context,'-','T');
  FromDisk := Api.HasFlag(Api.Context,'-','F');
  if (Api.WordCount>0) and ToDisk and FromDisk then begin
    Text('Illegal flags combination: -T & -F'#10);
    Exit
  end;
  if (Api.WordCount=0) or not (ToDisk or FromDisk) or not Api.HasFlag(Api.Context,'-','p') then begin
    Text('    "txc"  text converter utility   (c) KRONOS'#10+
         ' usage:'#10+
         '     txc input_file_name [output_file_name] -F|-T -p'#10#10+
         '       -F  From any text form to KRONOS text form'#10+
         '       -T  from KRONOS text form To any text form'#10#10+
         '       -p  converting KRONOS <--> IBM PC'#10#10+
         '                                         Leg, 02-05-90'#10);
    Exit
  end;
  Input := Api.Words[0];
  if Api.WordCount>1 then Output := Api.Words[1] else Output := Input;
  Prepare;
  Capacity := InputSize;
  Service(cmResize,Capacity);
  Written := 0; Used := 0; Position := 0; PreviousCR := False;
  while Position<InputSize do begin
    Count := InputSize-Position;
    if Count>SizeOf(Buffer) then Count := SizeOf(Buffer);
    ReadBlock(Position,Count,@Buffer);
    for I:=0 to Count-1 do begin
      C := PByte(@Buffer)[I];
      Convert
    end;
    Inc(Position,Count)
  end;
  if ToDisk and PreviousCR then begin Put(13); Put(10) end;
  Flush;
  if Written<>Capacity then Service(cmResize,Written);
  Service(cmCreate)
end;
end.

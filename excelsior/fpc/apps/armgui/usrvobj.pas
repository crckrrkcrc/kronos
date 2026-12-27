unit UsrVObj;
{$mode objfpc}{$H+}{$B-}{$J-}
interface
implementation
uses ExArmApi, ExArmLs, ExArmFile, UsrFileIO;

const
  {$I rpimcode.inc}
  HexDigits: array[0..15] of AnsiChar = '0123456789ABCDEF';

{ vObj.m lists records and instructions as data. The file may be 16 MiB,
  so keep only bounded input and output buffers on the private user stack. }
procedure ArmMain(const Api: TArmApi); cdecl; public name 'ArmMain';
var Data: array[0..MaxTransfer-1] of Byte;
    Pos,Limit,Size,WindowEnd,LengthValue,Tag,Index: Integer;
    Path: TFilePath;
    Line: array[0..639] of AnsiChar;
    Output: array[0..16383] of AnsiChar;
    Used,Pending: Integer;
    Terminal: Boolean;

  procedure FlushOutput;
  begin
    if Pending>0 then Api.Write(Api.Context,@Output,Pending);
    Pending:=0
  end;

  procedure Fail(Message,Detail: PAnsiChar);
  begin
    FlushOutput;
    Api.Fail(Api.Context,Message,Detail)
  end;

  procedure CharOut(C: AnsiChar);
  begin
    if Used=Length(Line) then Fail('Oversize object record',nil);
    Line[Used]:=C; Inc(Used)
  end;

  procedure Text(S: PAnsiChar);
  begin
    while S^<>#0 do begin CharOut(S^); Inc(S) end
  end;

  procedure Hex(Value: Cardinal; Digits: Integer);
  begin
    while Digits>0 do begin
      Dec(Digits); CharOut(HexDigits[(Value shr (Digits*4)) and 15])
    end
  end;

  procedure Decimal(Value: LongInt);
  var Digits: array[0..9] of AnsiChar;
      Q,V: Cardinal;
      I: Integer;
  begin
    if Value<0 then begin CharOut('-'); V:=Cardinal(0)-Cardinal(Value) end else V:=Value;
    I:=0;
    repeat
      Q:=V div 10;
      Digits[I]:=Chr(48+V-Q*10); Inc(I);
      V:=Q
    until V=0;
    while I>0 do begin Dec(I); CharOut(Digits[I]) end
  end;

  function Take: Byte;
  var Count: Integer;
  begin
    if Pos>=Limit then begin
      Used:=0; Decimal(Pos); CharOut(#0);
      Fail('Truncated object at ',@Line)
    end;
    if Pos=WindowEnd then begin
      Count:=Size-Pos;
      if Count>Length(Data) then Count:=Length(Data);
      FlushOutput;
      ReadAt(Api,Path,Pos,@Data,Count);
      Inc(WindowEnd,Count)
    end;
    Result:=Data[Pos and High(Data)]; Inc(Pos)
  end;

  function ReadNumber(Bytes: Integer): Integer;
  var I: Integer; Value: Cardinal;
  begin
    Value:=0;
    for I:=0 to Bytes-1 do Value:=Value or (Cardinal(Take) shl (I*8));
    Result:=Integer(Value)
  end;

  function Extended: Integer;
  var N: Byte;
  begin
    N:=Take;
    case N of
      0: Result:=Take;
      1: Result:=-Integer(Take);
      2: Result:=ReadNumber(2);
      3: Result:=ReadNumber(4);
      4..7: begin Fail('Invalid object integer',nil); Result:=0 end;
      else Result:=Integer(N)-128
    end
  end;

  procedure Field(Value: Integer);
  var Stop: Integer;
  begin
    CharOut(' '); Stop:=Used+8;
    Decimal(Value);
    while Used<Stop do CharOut(' ');
    CharOut(' ')
  end;

  procedure Named;
  var B: Byte; N: Integer;
  begin
    while Used<10 do CharOut(' ');
    CharOut('''');
    N:=0;
    repeat
      B:=Take;
      if B=0 then Break;
      if N>=255 then Fail('Oversize object name',nil);
      Inc(N);
      if B=39 then CharOut('''');
      CharOut(Chr(B))
    until False;
    CharOut('''')
  end;

  procedure Show;
  var I: Integer;
  begin
    CharOut(#10);
    if Pending+Used>Length(Output) then FlushOutput;
    for I:=0 to Used-1 do Output[Pending+I]:=Line[I];
    Inc(Pending,Used);
    if Terminal then FlushOutput;
    Used:=0
  end;

  procedure CodeSection;
  var Op,Column,I: Integer;
  begin
    LengthValue:=Extended;
    if (LengthValue<0) or (LengthValue>Size-Pos) then Fail('Invalid code size',nil);
    Field(LengthValue); Show;
    Limit:=Pos+LengthValue;
    Column:=0;
    while Pos<Limit do begin
      Op:=Take;
      if Column=0 then Text('    ');
      for I:=1 to Length(Mnemonic[Op]) do CharOut(Mnemonic[Op][I]);
      for I:=Length(Mnemonic[Op])+1 to 7 do CharOut(' ');
      case Op of
        $17,$22,$32,$CC: begin Field(Take); Field(Take) end;
        $B8,$B9: begin Field(Take); Field(ReadNumber(2)) end;
        { vObj.m uses the older encodings for these six instructions. }
        $BC: Field(ReadNumber(2));
        $C1,$FB,$FC: Field(Take);
        $C4,$E3: ;
        $12: begin Hex(Cardinal(ReadNumber(4)),8); CharOut(' ') end;
        else if OperandSize[Op]<>0 then Field(ReadNumber(OperandSize[Op]))
      end;
      Inc(Column);
      if Column=4 then begin Show; Column:=0 end
    end;
    if Column<>0 then Show;
    Limit:=Size
  end;

begin
  if (Api.WordCount=0) or Api.HasFlag(Api.Context,'-','h') then begin
    Api.Write(Api.Context,'vobj NAME    List Fortran object records and instructions in NAME.o.'#10,-1);
    Exit
  end;
  Pending:=0; Terminal:=Api.ListMx(Api.Context,lmIsTty,0,nil)<>0;
  WithSuffix(Api,Api.Words[0],'',Path);
  Index:=0;
  while Path[Index]<>#0 do Inc(Index);
  while (Index>0) and not (Path[Index-1] in ['.','/']) do Dec(Index);
  if (Index>0) and (Path[Index-1]='.') then Path[Index-1]:=#0;
  WithSuffix(Api,Path,'.o',Path);
  Size:=FileSize(Api,Path);
  if Size>16*1024*1024 then Fail('Too long: ',Path);
  Pos:=0; WindowEnd:=0; Limit:=Size; Used:=0;
  repeat
    Tag:=Take;
    case Tag of
      $FF: begin Text('FILE'); Named end;
      $FE: begin
        Text('SPOOL'); LengthValue:=Extended;
        if (LengthValue<0) or (LengthValue>(Limit-Pos) shr 2) then Fail('Invalid spool size',nil);
        Field(LengthValue); Show;
        for Index:=1 to LengthValue*4 do begin
          Hex(Take,2); CharOut(' ');
          if Used=36 then Show
        end
      end;
      $FD: begin FlushOutput; Exit end;
      $F1..$F6: begin
        case Tag of
          $F1: Text('PROG'); $F2: Text('FUNC'); $F3: Text('SUBR');
          $F4: Text('SUBRA'); $F5: Text('BDATA'); $F6: Text('ENTRY')
        end;
        Named; Field(Extended);
        if Tag in [$F2,$F3,$F4,$F6] then Field(Take);
        if Tag in [$F2,$F4,$F6] then Field(Take)
      end;
      $FA: begin Text('ENDP'); Named; Field(Take); Field(Extended); Field(Take) end;
      $20: begin Text('ARRAY'); Field(Take); Field(Take); Field(Extended) end;
      $21: begin Text('COMMON'); Named; Field(Take); Field(Extended) end;
      $22: begin Text('EXTERNAL'); Named end;
      $23: begin Text('CALL'); Named; Field(Take); Field(Take) end;
      $24..$26: begin
        case Tag of $24: Text('DCODE'); $25: Text('PCODE'); $26: Text('BCODE') end;
        CodeSection
      end;
      $27: begin Text('LABEL'); Field(Extended) end;
      $28: Text('ORJUMP');
      $29: Text('ANDJUMP');
      $2A: Text('ENDLAB');
      $2B,$2C: begin
        if Tag=$2B then Text('JUMP') else Text('JUMPC');
        Field(Extended); Field(Take)
      end;
      $2D: begin Text('LDFORM'); Field(Extended) end;
      $2E: begin Text('FORMAT'); Field(Extended); Field(Extended) end;
      $2F: Text('NEWSTM');
      $30: begin Text('LPC'); Named end;
      else begin
        Hex(Tag,2); CharOut(#0);
        Fail('Invalid object tag: ',@Line)
      end
    end;
    if Used<>0 then Show
  until False
end;
end.

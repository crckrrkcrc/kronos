unit ExRpiExtra;
{$mode objfpc}{$H+}{$B-}
interface
uses ExLoader;

procedure RegisterExtraApps(Loader: TExLoader);

implementation
{$ifndef EX_BARE_GUI}
uses SysUtils, ExStdIO, ExFiles, ExFileTypes, ExFsWalk;

const
  {$I rpimcode.inc}

function ReadInput(T: TExTask; const Path: string; Limit: Integer; Prefix: Boolean=False): TBytes;
var H: TExHandle; Count,Size: Integer;
begin
  Result:=nil;
  Check(T.Files.Open(Path,H),Path);
  try
    Check(T.Files.Size(H,Size),Path);
    if Prefix and (Size>Limit) then Size:=Limit;
    if (Size<0) or (Size>Limit) then raise ECommandError.Create('Too long: '+Path);
    SetLength(Result,Size);
    Count:=Size;
    if Count>0 then Check(T.Files.Read(H,0,Result,0,Count),Path);
    if Count<>Size then raise ECommandError.Create('Short read: '+Path)
  finally T.Files.Close(H) end
end;

{ src/fw/2.2/roms.m. Two banks of 2048 rows with eight byte lanes. }
procedure Roms(T: TExTask);
const BankRows=2048; Lanes=8; Header=8192;
var Source,Data: TBytes; I,J,K: Integer; Name: string;
begin
  if (Length(T.Args.Words)=0) or T.Args.Flag('-','h') then begin
    T.IO.WriteLn('  roms <filename>');
    Exit
  end;
  Source:=ReadInput(T,T.Args.Words[0],BankRows*2*Lanes);
  K:=Length(Source);
  SetLength(Source,BankRows*2*Lanes);
  if K<Length(Source) then FillChar(Source[K],Length(Source)-K,0);
  Data:=ReadInput(T,'rt11',512,True);
  if Length(Data)<512 then raise ECommandError.Create('Short boot sector: rt11');
  SetLength(Data,Header+BankRows*2);
  FillChar(Data[512],Length(Data)-512,0);
  for I:=0 to 1 do for J:=0 to Lanes-1 do begin
    Name:=IntToStr(I)+IntToStr(J)+'.FIL';
    for K:=0 to BankRows-1 do Data[Header+2*K]:=Source[(I*BankRows+K)*Lanes+J];
    Check(T.Files.CreateData(Name,Data,Length(Data)),Name)
  end
end;

{ src/users/eugene/vmcpu/stat.m and vmcpu.2/stat.m have identical code.
  Code.d stores StrSz, CodeSz and NoPrc as counts of 32-bit words. }
procedure VMStat(T: TExTask);
var Names: TDirectory; H: TExHandle; Node: TFileNode; Pattern: string;
    Count: array[Byte] of Cardinal;
    I: Integer;
  procedure Scan(const Name: string);
  var Data: TBytes; First,Last,ProcCount,Pos,Op,Width: Integer;
    function WordAt(Index: Integer): Cardinal;
    begin
      Result:=LEtoN(PCardinal(@Data[4*Index])^);
      if Result>Cardinal(Length(Data) div 4) then raise ECommandError.Create('Bad header: '+Name)
    end;
  begin
    Data:=ReadInput(T,Name,16384);
    if Length(Data)<64 then raise ECommandError.Create('Short header: '+Name);
    First:=16+WordAt(3);
    Last:=First+WordAt(4);
    ProcCount:=WordAt(9);
    Inc(First,ProcCount);
    if (First>Last) or (Last>Length(Data) div 4) then raise ECommandError.Create('Bad code span: '+Name);
    Pos:=First*4;
    while Pos<Last*4 do begin
      Op:=Data[Pos];
      Width:=1+OperandSize[Op];
      if Width>Last*4-Pos then raise ECommandError.CreateFmt('Incomplete opcode: %s[%d]',[Name,Pos-First*4]);
      Inc(Count[Op]);
      Inc(Pos,Width)
    end
  end;
begin
  if (Length(T.Args.Words)=0) or T.Args.Flag('-','h') then begin
    T.IO.WriteLn('vmstat <file pattern>    Count Kronos instructions in matching code files.');
    Exit
  end;
  Pattern:=T.Args.Words[0];
  FillChar(Count,SizeOf(Count),0);
  Check(T.Files.OpenDir('.',H),'.');
  try Check(T.Files.ReadDir(H,Names),'.') finally T.Files.Close(H) end;
  for Node in Names do
    if (Node.Kind=nkFile) and (Node.Name<>'') and (Node.Name[1]<>'.') and
       Matches(Pattern,Node.Name) then Scan(Node.Name);
  for I:=0 to 255 do if Count[I]<>0 then
    T.IO.WriteLn(Format('%s %4d',[string(Mnemonic[I]),Count[I]]))
end;

{ src/users/misc/f77.2/vObj.m and objFile.m. No code from the file is run. }
procedure ViewObject(T: TExTask);
var Data: TBytes; Pos,Limit,LengthValue,Tag,Index: Integer; Path,Line: string;
  function Take: Byte;
  begin
    if Pos>=Limit then raise ECommandError.CreateFmt('Truncated object at %d',[Pos]);
    Result:=Data[Pos]; Inc(Pos)
  end;
  function Number(Bytes: Integer): Integer;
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
      2: Result:=Number(2);
      3: Result:=Number(4);
      4..7: raise ECommandError.Create('Invalid object integer');
      else Result:=Integer(N)-128
    end
  end;
  procedure Field(Value: Integer);
  begin
    Line:=Line+Format(' %-8d ',[Value])
  end;
  procedure Named;
  var S: RawByteString; B: Byte;
  begin
    S:='';
    repeat
      B:=Take;
      if B=0 then Break;
      if Length(S)>=255 then raise ECommandError.Create('Oversize object name');
      S:=S+Char(B)
    until False;
    Line:=Format('%-10s',[Line])+QuotedStr(S)
  end;
  procedure Show;
  begin
    T.IO.WriteLn(Line);
    Line:=''
  end;
  procedure CodeSection;
  var Op,Column: Integer;
  begin
    LengthValue:=Extended;
    if (LengthValue<0) or (LengthValue>Length(Data)-Pos) then
      raise ECommandError.Create('Invalid code size');
    Field(LengthValue); Show;
    Limit:=Pos+LengthValue;
    Column:=0;
    while Pos<Limit do begin
      Op:=Take;
      if Column=0 then Line:='    ';
      Line:=Line+Format('%-7s',[string(Mnemonic[Op])]);
      case Op of
        $17,$22,$32,$CC: begin Field(Take); Field(Take) end;
        $B8,$B9: begin Field(Take); Field(Number(2)) end;
        { vObj.m uses the older encodings for these six instructions. }
        $BC: Field(Number(2));
        $C1,$FB,$FC: Field(Take);
        $C4,$E3: ;
        $12: Line:=Line+IntToHex(Cardinal(Number(4)),8)+' ';
        else if OperandSize[Op]<>0 then Field(Number(OperandSize[Op]))
      end;
      Inc(Column);
      if Column=4 then begin Show; Column:=0 end
    end;
    if Column<>0 then Show;
    Limit:=Length(Data)
  end;
begin
  if (Length(T.Args.Words)=0) or T.Args.Flag('-','h') then begin
    T.IO.WriteLn('vobj NAME    List Fortran object records and instructions in NAME.o.');
    Exit
  end;
  Path:=ChangeFileExt(T.Args.Words[0],'.o');
  Data:=ReadInput(T,Path,16*1024*1024);
  Pos:=0; Limit:=Length(Data);
  repeat
    Tag:=Take;
    case Tag of
      $FF: begin Line:='FILE'; Named end;
      $FE: begin
        Line:='SPOOL'; LengthValue:=Extended;
        if (LengthValue<0) or (LengthValue>(Limit-Pos) div 4) then
          raise ECommandError.Create('Invalid spool size');
        Field(LengthValue); Show;
        for Index:=1 to LengthValue*4 do begin
          Line:=Line+IntToHex(Take,2)+' ';
          if Index mod 12=0 then Show
        end
      end;
      $FD: Exit;
      $F1..$F6: begin
        case Tag of
          $F1: Line:='PROG'; $F2: Line:='FUNC'; $F3: Line:='SUBR';
          $F4: Line:='SUBRA'; $F5: Line:='BDATA'; $F6: Line:='ENTRY'
        end;
        Named; Field(Extended);
        if Tag in [$F2,$F3,$F4,$F6] then Field(Take);
        if Tag in [$F2,$F4,$F6] then Field(Take)
      end;
      $FA: begin Line:='ENDP'; Named; Field(Take); Field(Extended); Field(Take) end;
      $20: begin Line:='ARRAY'; Field(Take); Field(Take); Field(Extended) end;
      $21: begin Line:='COMMON'; Named; Field(Take); Field(Extended) end;
      $22: begin Line:='EXTERNAL'; Named end;
      $23: begin Line:='CALL'; Named; Field(Take); Field(Take) end;
      $24..$26: begin
        case Tag of $24: Line:='DCODE'; $25: Line:='PCODE'; $26: Line:='BCODE' end;
        CodeSection
      end;
      $27: begin Line:='LABEL'; Field(Extended) end;
      $28: Line:='ORJUMP';
      $29: Line:='ANDJUMP';
      $2A: Line:='ENDLAB';
      $2B,$2C: begin
        if Tag=$2B then Line:='JUMP' else Line:='JUMPC';
        Field(Extended); Field(Take)
      end;
      $2D: begin Line:='LDFORM'; Field(Extended) end;
      $2E: begin Line:='FORMAT'; Field(Extended); Field(Extended) end;
      $2F: Line:='NEWSTM';
      $30: begin Line:='LPC'; Named end;
      else raise ECommandError.Create('Invalid object tag: '+IntToHex(Tag,2))
    end;
    if Line<>'' then Show
  until False
end;

{$endif}

procedure RegisterExtraApps(Loader: TExLoader);
begin
  {$ifndef EX_BARE_GUI}
  Loader.RegisterModule('roms.pas',[],0,nil,nil,@Roms);
  Loader.RegisterModule('vmstat.pas',[],0,nil,nil,@VMStat);
  Loader.RegisterModule('vmstat2.pas',[],0,nil,nil,@VMStat);
  Loader.RegisterModule('vobj.pas',[],0,nil,nil,@ViewObject)
  {$endif}
end;

end.

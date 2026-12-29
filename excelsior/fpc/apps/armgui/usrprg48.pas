unit UsrPrg48;
{$mode objfpc}{$H+}{$B-}{$J-}
interface
implementation
uses ExArmApi, ExArmCopy, ExArmLegacy;

procedure ArmMain(const Api: TArmApi); cdecl; public name 'ArmMain';
const Samples=8;
      ImageSize=2048;
      RecordBytes=32;
var Rom: array[0..ImageSize-1,0..Samples-1] of Byte;
    Bytes: array[0..4095] of Byte;
    Input: PAnsiChar;
    Output: array[0..255] of AnsiChar;
    Offset,Posn,N,Sum,I,J: LongInt;
    Reading,ShortFile: Boolean;
  {$I usrlegacy.inc}

  procedure Prompt(LabelText: PAnsiChar);
  var K,Count: Integer;
  begin
    Api.Write(Api.Context,LabelText,-1);
    Api.CopyOp(Api.Context,cmFlush,0,nil);
    Count:=0;
    repeat
      K:=Api.CopyOp(Api.Context,cmReadKey,1,nil);
      if K<0 then CheckIO(copyNoData,'Edit.ReadString');
      if K in [10,13,30] then Break;
      if K in [8,127] then begin
        if Count>0 then Dec(Count)
      end else if K>=32 then begin
        if Count=High(Output) then CheckIO(copyBadName,'Edit.ReadString');
        Output[Count]:=Chr(K); Inc(Count)
      end
    until False;
    Output[Count]:=#0;
    Api.Write(Api.Context,#10,1)
  end;

  function GetByte: LongInt;
  begin
    if Posn=N then begin
      if ShortFile then Exit(0);
      N:=Block(Input,Offset,@Bytes,Length(Bytes),Input);
      Inc(Offset,N);
      ShortFile:=N<Length(Bytes);
      Posn:=0;
      if N=0 then Exit(0)
    end;
    Result:=Bytes[Posn];
    Inc(Posn); Inc(Sum,Result)
  end;

  function GetWord: LongInt;
  begin
    Result:=GetByte;
    Inc(Result,GetByte shl 8)
  end;

  function ReadAbs: Boolean;
  var Count,Location,I: LongInt;
  begin
    for I:=0 to High(Rom) do Rom[I,0]:=255;
    Offset:=0; Posn:=0; N:=0; ShortFile:=False;
    while (Posn<N) or not ShortFile do begin
      Sum:=0;
      if GetByte<>1 then Continue;
      if GetByte<>0 then begin
        Api.Write(Api.Context,'Illegal record format.'#10,-1);
        Exit(False)
      end;
      Count:=GetWord-6;
      Location:=GetWord;
      if (Count>0) and (Location>ImageSize-Count) then
        Api.Fail(Api.Context,'ROM address out of range',nil);
      while Count>0 do begin
        Rom[Location,0]:=GetByte;
        Inc(Location); Dec(Count)
      end;
      GetByte;
      if Sum and 255<>0 then begin
        Api.Write(Api.Context,'Check summ error.'#10,-1);
        Exit(False)
      end
    end;
    Result:=True
  end;

  procedure Vote;
  var BitNo,Sample,Count,I: Integer;
      Mask,Value: Byte;
  begin
    for I:=0 to High(Rom) do begin
      Value:=0;
      for BitNo:=0 to 7 do begin
        Mask:=1 shl BitNo;
        Count:=0;
        for Sample:=0 to Samples-1 do if Rom[I,Sample] and Mask<>0 then Inc(Count);
        if Count>=7 then Value:=Value or Mask
        else if Count>=2 then begin
          Api.Write(Api.Context,'Bad ',4);
          Hex(I,3);
          Api.Write(Api.Context,': ',2);
          Api.WriteNumber(Api.Context,Count);
          Api.Write(Api.Context,#10,1)
        end
      end;
      Rom[I,0]:=Value
    end
  end;

  procedure WriteAbs;
  var Base,I,J: Integer;
    procedure Put(B: Byte);
    begin
      Bytes[N]:=B; Inc(N); Inc(Sum,B)
    end;
  begin
    N:=0;
    for J:=0 to ImageSize div RecordBytes do begin
      Sum:=0;
      Put(1); Put(0);
      if J=ImageSize div RecordBytes then begin
        Put(6); Put(0); Put(0); Put(0)
      end else begin
        Base:=J*RecordBytes;
        Put(6+RecordBytes); Put(0); Put(Byte(Base)); Put(Byte(Base shr 8));
        for I:=0 to RecordBytes-1 do Put(Rom[Base+I,0])
      end;
      Put(Byte(-Sum))
    end;
    WriteBlock(@Bytes,N,Output)
  end;

begin
  if HelpOnly('usage: prg48.pas [-r|-w] FILE  Convert ABS and ROM files. Enter the output name at the prompt.'#10) then Exit;
  Reading:=not Api.HasFlag(Api.Context,'-','w');
  if Reading and not Api.HasFlag(Api.Context,'-','r') then Exit;
  if Api.WordCount=0 then CheckIO(copyBadName,'');
  Input:=Api.Words[0];
  for I:=0 to High(Rom) do for J:=0 to Samples-1 do Rom[I,J]:=0;
  if Reading then begin
    if not ReadAbs then Exit;
    Prompt('Output file: ')
  end else begin
    if Block(Input,0,@Rom,SizeOf(Rom),Input)=0 then CheckIO(copyNoData,Input);
    Vote;
    Prompt('Output name? ')
  end;
  CheckIO(Stream(lgCreate,0,PAnsiChar('')),Output);
  if Reading then WriteBlock(@Rom,SizeOf(Rom),Output) else WriteAbs;
  CheckIO(Stream(lgPublish,0,@Output),Output)
end;
end.

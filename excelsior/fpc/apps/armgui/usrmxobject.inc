{$mode objfpc}{$H+}{$B-}{$J-}
uses ExArmCopy, ExArmLegacy, ExArmFile, ExArmGrammar, ExArmClock,
     {$ifdef BOOT_CONFIG}ExArmAdmin,{$endif}
     UsrFileIO, StdIO, tskArgs, tskEnv, BIO, osKernel;

{ MX defCode records and module names are aligned to four bytes. Keep
  offsets in words except when talking to BIO. }
const
  MaxModules=100;
  MaxRefs=1000;
  BufferWords=49152;
type
  TName=array[0..79] of AnsiChar;
  TPath=array[0..511] of AnsiChar;
  THeader=array[0..15] of LongInt;
  TItem=record
    Name: TName;
    Time,Base,FirstRef,Imports: Integer
  end;

function Span(S: PAnsiChar): Integer;
begin
  Result:=0;
  while S[Result]<>#0 do Inc(Result)
end;

function Equal(A,B: PAnsiChar): Boolean;
begin
  while (A^<>#0) and (A^=B^) do begin Inc(A); Inc(B) end;
  Result:=A^=B^
end;

procedure Print(S: PAnsiChar);
begin
  StdIO.WriteString(S)
end;

procedure Run;
var
  Items: array[0..MaxModules-1] of TItem;
  Code: array[0..BufferWords-1] of LongInt;
  Source,Destination: TFilePath;
  Search,Tail: TPath;
  NItems,NRefs,OutputBytes: Integer;
  Ask,Verbose: Boolean;
  {$I usrlegacy.inc}

  procedure Clear(Buffer: Pointer; Count: Integer);
  var I: Integer;
  begin
    for I:=0 to Count-1 do PByte(Buffer)[I]:=0
  end;

  procedure CopyBytes(Data,Buffer: Pointer; Count: Integer);
  var I: Integer;
  begin
    for I:=0 to Count-1 do PByte(Buffer)[I]:=PByte(Data)[I]
  end;

  procedure Invalid;
  begin
    StdIO.Fail('Invalid code file: ',@Source)
  end;

  procedure Put(Data: Pointer; Bytes: Integer);
  var N: Integer;
  begin
    while Bytes>0 do begin
      N:=Bytes;
      if N>MaxTransfer then N:=MaxTransfer;
      WriteBlock(Data,N,@Destination);
      Data:=PByte(Data)+N;
      Dec(Bytes,N)
    end
  end;

  function FindModule(Name: PAnsiChar): Integer;
  var I: Integer;
      Req: TCopyRequest;
      R: TArmFileRequest;

      J,K,N: Integer;
  begin
    if Span(Name)>High(Tail)-4 then StdIO.Fail('Module name too long');
    N:=Span(Name); CopyBytes(Name,@Tail,N); CopyBytes(PAnsiChar('.cod'),@Tail[N],5);
    if Search[0]=#0 then begin
      R.Path:=@Tail; R.Buffer:=PAnsiChar('BIN'); R.Count:=0;
      Result:=BIO.FileOp(agTryFind,0,@R);
      if Result<0 then Exit(-1);
      if Result>SizeOf(Code) then StdIO.Fail('Module too large: ',Name);
        I:=0;
        while I<Result do begin
          R.Buffer:=@Code[I div 4]; R.Count:=Result-I;
          if R.Count>MaxTransfer then R.Count:=MaxTransfer;
          if BIO.FileOp(agRead,0,@R)<>R.Count then Invalid;
          Inc(I,R.Count)
        end;
      BIO.FileOp(agClose,0,nil);
      Exit
    end;
    I:=0;
    while Search[I]<>#0 do begin
      while Search[I] in [' ',':',';'] do Inc(I);
      if Search[I]=#0 then Break;
      J:=0;
      while not (Search[I] in [#0,' ',':',';']) do begin
        Source[J]:=Search[I]; Inc(J); Inc(I)
      end;
      N:=Span(@Tail);
      if J+N+1>High(Source) then StdIO.Fail('Path too long');
      if Source[J-1]<>'/' then begin Source[J]:='/'; Inc(J) end;
      for K:=0 to N do Source[J+K]:=Tail[K];
      Req.Source:=@Source;
      if BIO.CopyOp(cmStat,0,@Req)=0 then begin
        if Req.Directory or Req.Special or (Cardinal(Req.Size)>SizeOf(Code)) then Invalid;
        Result:=Req.Size; N:=0;
        while N<Result do begin
          K:=Result-N;
          if K>MaxTransfer then K:=MaxTransfer;
          ReadAt(@Source,N,@Code[N div 4],K);
          Inc(N,K)
        end;
        Exit
      end
    end;
    Result:=-1
  end;

  function Load(Name: PAnsiChar): Integer;
  var N: Integer;
  begin
    WithSuffix(Name,'.cod',Source);
    N:=FindModule(Name);
    if N<0 then Exit(-1);
    Result:=N div 4;
    if (N and 3<>0) or (Result<17) or (Code[0] and $FF<>2) or
       (Cardinal(Code[3]-1)>Cardinal(Result-17)) or
       (Cardinal(Code[4])>Cardinal(Result-16-Code[3])) or
       (Cardinal(Code[10])>Cardinal((Result-16-Code[3]-Code[4]) div 2)) or
       (Cardinal(Code[8]-1)>MaxRefs) or (Code[7]<Code[8]+2) or
       (Code[7]>copyMaxBytes div 4) or (Code[5]<0) or (Code[6]<0) or
       (Code[11]<0) or (Code[11]>Result) then Invalid
  end;

  function Import(var Offset: Integer; Limit: Integer): PAnsiChar;
  var EndName: Integer;
  begin
    if Offset>=Limit-1 then Invalid;
    Inc(Offset);
    Result:=@Code[Offset];
    EndName:=0;
    while (EndName<80) and (EndName<(Limit-Offset)*4) and (Result[EndName]<>#0) do begin
      if Result[EndName] in ['/','\',':'] then Invalid;
      Inc(EndName)
    end;
    if (EndName=0) or (EndName>=80) or (EndName>=(Limit-Offset)*4) then Invalid;
    Inc(Offset,1+EndName div 4)
  end;

  function Confirm(Name: PAnsiChar; Width: Integer): Boolean;
  var K: Integer;
  begin
    if not Ask then Exit(True);
    Print(Name);
    for K:=Span(Name)+1 to Width do Print(' ');
    if Width>=20 then Print(' ? ') else Print('?');
    repeat
      K:=BIO.CopyOp(cmReadKey,1,nil);
      if K<0 then Exit(False)
    until K in [65,78,89,97,110,121];
    StdIO.WriteString(@K,1); Print(#10);
    if K in [65,97] then Ask:=False;
    Result:=not (K in [78,110])
  end;

  function Locate(Name: PAnsiChar): Integer;
  var I: Integer;
  begin
    for I:=0 to NItems-1 do if Equal(@Items[I].Name,Name) then Exit(I);
    if NItems=Length(Items) then StdIO.Fail('Too many modules');
    Result:=NItems;
    if Span(Name)>High(TName) then StdIO.Fail('Module name too long');
    Clear(@Items[Result],SizeOf(TItem));
    CopyBytes(Name,@Items[Result].Name,Span(Name)+1);
    Inc(NItems)
  end;

  procedure SearchPath(FromEnv: Boolean);
  var Data: PAnsiChar;
      N: Integer;
  begin
    Search[0]:=#0;
    if not FromEnv then begin Search[0]:='.'; Search[1]:=#0; Exit end;
    if not tskArgs.ArgumentValue('BIN',Data,N) then Exit;
    if Cardinal(N)>High(Search) then StdIO.Fail('BIN too long');
    CopyBytes(Data,@Search,N); Search[N]:=#0
  end;

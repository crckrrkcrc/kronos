{ Shared by the file-oriented CLI programs. CopyOp returns borrowed names.
  Copy them before the next operation that may reuse the walk scratch page. }
type
  TName=array[0..8191] of AnsiChar;
var
  Req: TCopyRequest;

  procedure Print(S: PAnsiChar);
  begin
    StdIO.WriteString(S)
  end;

  procedure Error(S: PAnsiChar);
  begin
    Print(S); Print(#10);
    BIO.CopyOp(cmStop,1,nil)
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

  function Flag(C: AnsiChar): Boolean;
  begin
    Result:=tskArgs.HasFlag('-',C)
  end;

  function WordAt(I: Integer): PAnsiChar;
  begin
    Result:=tskArgs.WordAt(I)
  end;

  function Service(Op: Integer; Path: PAnsiChar=nil; Value: Integer=0): Integer;
  begin
    Req.Source:=Path;
    Result:=BIO.CopyOp(Op,Value,@Req)
  end;

  procedure Check(Status: Integer; Path: PAnsiChar);
  begin
    if Status<>0 then Service(cmCheck,Path,Status)
  end;

  function SameFile(Source,Target: PAnsiChar): Boolean;
  begin
    Req.Target:=Target;
    Result:=Service(cmSameFile,Source)=1
  end;

  procedure Append(var Dest: TName; S: PAnsiChar);
  var I: Integer;
  begin
    I:=Span(@Dest);
    while S^<>#0 do begin
      if I>=High(Dest) then Error('path too long');
      Dest[I]:=S^; Inc(I); Inc(S)
    end;
    Dest[I]:=#0
  end;

  procedure Save(var Dest: TName; S: PAnsiChar);
  begin
    Dest[0]:=#0; Append(Dest,S)
  end;

  procedure Join(var Path: TName; Dir,Name: PAnsiChar);
  var N: Integer;
  begin
    Save(Path,Dir);
    N:=Span(@Path);
    if (N>0) and (Path[N-1]<>'/') then Append(Path,'/');
    Append(Path,Name)
  end;

  function Limit(Key: PAnsiChar; Night: Boolean): Integer;
  var S: PAnsiChar; N: Integer;
  begin
    if not tskArgs.ArgumentValue(Key,S,N) then begin
      if Night then Exit(High(Integer));
      Exit(0)
    end;
    Result:=Service(cmLimit,S,Ord(Night));
    if Result<0 then Error('illegal time specification')
  end;

  function Stat(Path: PAnsiChar): Boolean;
  var Code: Integer;
  begin
    Code:=Service(cmStat,Path);
    if Code=copyMissing then Exit(False);
    Check(Code,Path);
    Result:=True
  end;

  procedure ReadBytes(Path: PAnsiChar; Pos: Integer; Data: Pointer; Count: Integer);
  var N: Integer;
  begin
    while Count>0 do begin
      Req.Data:=Data; Req.Offset:=Pos;
      Req.Count:=Count;
      if Req.Count>copyReadChunk then Req.Count:=copyReadChunk;
      N:=Service(cmTryRead,Path);
      if N<0 then Check(Req.Mode,Path);
      if N<=0 then StdIO.Fail('short read: ',Path);
      Inc(Data,N); Inc(Pos,N); Dec(Count,N)
    end
  end;

  procedure WriteBytes(Data: Pointer; Count,Offset: Integer);
  var N,I: Integer;
      Chunk: array[0..copyChunk div 4-1] of Cardinal;
  begin
    while Count>0 do begin
      N:=Count; if N>copyChunk then N:=copyChunk;
      if (PtrUInt(Data) and 3)<>0 then begin
        for I:=0 to N-1 do PByte(@Chunk)[I]:=PByte(Data)[I];
        Req.Data:=@Chunk
      end else Req.Data:=Data;
      Req.Offset:=Offset; Req.Count:=N;
      Service(cmWrite);
      Inc(Offset,N); Inc(Data,N); Dec(Count,N)
    end
  end;

  procedure SaveFile(Name: PAnsiChar; Data: Pointer; Count: Integer);
  begin
    Service(cmBeginReplace,Name,Count);
    WriteBytes(Data,Count,0);
    Service(cmCommitReplace)
  end;

  function Ask(Prompt: PAnsiChar): Boolean;
  var K: Integer;
  begin
    Print(Prompt); Service(cmFlush);
    repeat
      K:=Service(cmReadKey,nil,1);
      if (K<0) or (K=27) or (K=Ord('q')) then Service(cmStop,nil,1)
    until Chr(K) in ['y','Y','n','N'];
    Result:=Chr(K) in ['y','Y'];
    if Result then Print('y'#10) else Print('n'#10)
  end;

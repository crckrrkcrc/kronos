{ One staging request per output path. Determine the size up front or
  run a count-only pass. cmCommitReplace checks the last offset. }
var OutPage: array[0..1023] of LongInt;
    OutRequest: TCopyRequest;
    ByteCount,Buffered: Integer;
    Counting: Boolean;

procedure BeginFile(Path: PAnsiChar; Count: Integer);
begin
  Counting:=Count<0;
  ByteCount:=0; Buffered:=0;
  if Counting then Exit;
  OutRequest.Source:=Path;
  BIO.CopyOp(cmBeginReplace,Count,@OutRequest);
  OutRequest.Offset:=0; OutRequest.Data:=@OutPage
end;

procedure Drain;
begin
  if Buffered=0 then Exit;
  OutRequest.Count:=Buffered;
  BIO.CopyOp(cmWrite,0,@OutRequest);
  Inc(OutRequest.Offset,Buffered);
  Buffered:=0
end;

procedure EmitByte(C: Byte); inline;
begin
  if not Counting then begin
    PByte(@OutPage)[Buffered]:=C;
    Inc(Buffered);
    if Buffered=SizeOf(OutPage) then Drain
  end;
  Inc(ByteCount)
end;

procedure EmitWord(V: Cardinal);
begin
  EmitByte(Byte(V)); EmitByte(Byte(V shr 8))
end;

procedure EmitString(S: PAnsiChar);
begin
  while S^<>#0 do begin EmitByte(Ord(S^)); Inc(S) end
end;

procedure EndFile;
begin
  Drain;
  BIO.CopyOp(cmCommitReplace,0,@OutRequest)
end;

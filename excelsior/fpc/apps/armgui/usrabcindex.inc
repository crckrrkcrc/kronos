  function Locate(Key: PAnsiChar; out Position: Integer): Boolean;
  var L,H,M: Integer;
      Candidate: TArmEntry;
  begin
    L:=0; H:=Count;
    while L<H do begin
      M:=(L+H) shr 1;
      Fetch(M,Candidate);
      if Compare(@Candidate.Key,Key)<0 then L:=M+1 else H:=M
    end;
    Position:=L;
    if L=Count then Exit(False);
    Fetch(L,Candidate);
    Result:=Compare(@Candidate.Key,Key)=0
  end;

  procedure Change(const Entry: TArmEntry; At,Stamp: Integer; Exists: Boolean);
  var J: Integer;
      Req: TArmFileRequest;
  begin
    if not Exists then begin
      if Count=Length(Map) then StdIO.Fail('dictionary too large',nil);
      for J:=Count downto At+1 do Map[J]:=Map[J-1];
      Inc(Count)
    end;
    Req.Path:=nil; Req.Buffer:=@Entry; Req.Count:=SizeOf(Entry);
    Map[At].Source:=-1-BIO.FileOp(agSave,0,@Req);
    Map[At].Stamp:=Stamp;
    Dirty:=True
  end;

  function Match(Pattern,Word: PAnsiChar): Boolean;
  var Star,Retry: PAnsiChar;
  begin
    Star:=nil; Retry:=nil;
    while Word^<>#0 do begin
      if Pattern^='*' then begin
        Inc(Pattern); Star:=Pattern; Retry:=Word
      end else if Pattern^=Word^ then begin Inc(Word); Inc(Pattern) end
      else if Star<>nil then begin Inc(Retry); Word:=Retry; Pattern:=Star end
      else Exit(False)
    end;
    while Pattern^='*' do Inc(Pattern);
    Result:=Pattern^=#0
  end;

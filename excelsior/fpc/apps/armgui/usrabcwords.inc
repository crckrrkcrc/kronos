  procedure Print(S: PAnsiChar);
  begin
    StdIO.WriteString(S)
  end;

  procedure BadData;
  begin
    StdIO.Fail('Invalid dictionary: ',Path)
  end;

  function LengthOf(S: PAnsiChar): Integer;
  begin
    Result:=0;
    while S[Result]<>#0 do Inc(Result)
  end;

  procedure CopyText(S: PAnsiChar; Dest: PAnsiChar);
  var I: Integer;
  begin
    I:=0;
    while S[I]<>#0 do begin
      if I=255 then StdIO.Fail('Dictionary entry too long',nil);
      Dest[I]:=S[I]; Inc(I)
    end;
    Dest[I]:=#0
  end;

  procedure Encode(S: PAnsiChar; Dest: PAnsiChar);
  var Req: TCopyRequest;
  begin
    Req.Source:=S;
    BIO.CopyOp(cmEncode,0,@Req);
    CopyText(Req.Target,Dest)
  end;

  procedure Decoded(S: PAnsiChar);
  var Req: TCopyRequest;
  begin
    Req.Source:=S;
    BIO.CopyOp(cmDecode,0,@Req);
    Print(Req.Target)
  end;

  function Compare(A,B: PAnsiChar): Integer;
  begin
    while (A^<>#0) and (A^=B^) do begin Inc(A); Inc(B) end;
    Result:=Ord(A^)-Ord(B^)
  end;

  function ReadKey: Integer;
  begin
    BIO.CopyOp(cmFlush,0,nil);
    Result:=BIO.CopyOp(cmReadKey,1,nil)
  end;

  function Confirm(Prompt: PAnsiChar): Boolean;
  var K: Integer;
  begin
    Print(Prompt);
    repeat
      K:=ReadKey;
      if (K<0) or (K=27) then Exit(False)
    until K in [Ord('y'),Ord('n')];
    if K=Ord('y') then Print('y'#10) else Print('n'#10);
    Result:=K=Ord('y')
  end;

  function ReadLine(Prompt: PAnsiChar; out Dest: TLine): Boolean;
  var Raw: array[0..767] of AnsiChar;
      Key,N,J: Integer;
  begin
    Print(Prompt); N:=0;
    repeat
      Key:=ReadKey;
      case Key of
        -1,3,27: Exit(False);
        10,13: Break;
        8,127: if N>0 then begin
          Dec(N);
          while (N>0) and ((Ord(Raw[N]) and $C0)=$80) do Dec(N);
          Print(#8' '#8)
        end;
        32..126,128..255: if N<High(Raw) then begin
          Raw[N]:=Chr(Key); StdIO.WriteString(@Raw[N],1); Inc(N)
        end
      end
    until False;
    while (N>0) and (Raw[N-1]=' ') do Dec(N);
    Raw[N]:=#0;
    J:=0;
    while Raw[J]=' ' do Inc(J);
    Encode(@Raw[J],@Dest);
    Print(#10);
    Result:=True
  end;

  procedure FetchEdit(Block: Integer; out E: TArmEntry);
  var Req: TArmFileRequest;
  begin
    Req.Path:=nil; Req.Buffer:=@E; Req.Count:=SizeOf(E);
    if BIO.FileOp(agFetch,Block,@Req)<>SizeOf(E) then BadData
  end;

  procedure Fetch(I: Integer; out E: TArmEntry);
  var Ref: Integer;
  begin
    if Cardinal(I)>=Cardinal(Count) then BadData;
    Ref:=Map[I].Source;
    if Ref>=0 then BIO.FileOp(arEntry,Ref,@E)
    else FetchEdit(-Ref-1,E)
  end;

procedure Run34(var PC: Integer; const D: TDirectContext);
const
  Formatted = 1000;
  Writing = 1000;    { Run33 resumes here after its writer returns. }
  FrameWords = 4;
  ChunkWords = 33;  { Run33 reserves 128 bytes and a trailing zero. }
  MinFormatWords = FrameWords+ChunkWords+5+2;  { State and at least one fragment. }
type
  PChars = ^TChars;
  TChars = array[0..High(Integer) div 4] of TExChar;
  PImage = ^TImage;
  TImage = record
    Dest,Last,Offset,Position: Integer;
  end;
const
  ImageWords = SizeOf(TImage) div SizeOf(Integer);
var
  N,Dest,Last,Source,Limit,Posn,Count,Offset,Index,Done,Value: Integer;
  Src,Dst: PChars;
  Ch: AnsiChar;
  OK: Boolean;

  { MX open arrays carry a word address and an inclusive byte bound.
    Empty arrays can have NIL as their address. }
  function Buffer(Address,Bound: Integer): PChars;
  begin
    if Bound<0 then Exit(nil);
    if (Address<=0) or (Address>=D.Limit) or (Bound>=(D.Limit-Address)*4) then D.Trap(2);
    Result := PChars(@D.MX[Address]);
  end;

  procedure ReadSource;
  begin
    Limit := D.Argument();
    Source := D.Argument();
    if Limit<0 then Limit := -1;
    Src := Buffer(Source,Limit);
  end;

  procedure Destination(Spilled: Boolean);
  begin
    if Spilled then begin
      Dest := D.ReadWord(D.Frame-1);
      Last := D.ReadWord(D.Frame-2);
    end else begin
      Last := D.Argument();
      Dest := D.Argument();
    end;
    if Last<0 then Last := -1;
    Dst := Buffer(Dest,Last);
  end;

  function LengthOf(Text: PChars; Upper: Integer): Integer;
  begin
    Result := 0;
    while (Result<=Upper) and (Text^[Result]<>#0) do Inc(Result);
  end;

  { The original procedures receive a snapshot of the source. Copy from
    the end if the destination falls inside it. MOVE explicitly copies
    forwards, including when that propagates the first bytes. }
  procedure CopyBytes(ToIndex,FromIndex,Size: Integer; ForwardOnly: Boolean);
  var I: Integer;
  begin
    if Size<=0 then Exit;
    if not ForwardOnly and (Dest*4+ToIndex>Source*4+FromIndex) and
       (Dest*4+ToIndex<Source*4+FromIndex+Size) then
      for I := Size-1 downto 0 do Dst^[ToIndex+I] := Src^[FromIndex+I]
    else
      for I := 0 to Size-1 do Dst^[ToIndex+I] := Src^[FromIndex+I];
  end;

  procedure CopyText;
  begin
    if N=2 then Offset := LengthOf(Dst,Last) else Offset := 0;
    if Offset>Last then Exit;
    if Limit>=Last-Offset then Limit := Last-Offset-1;
    Count := LengthOf(Src,Limit);
    CopyBytes(Offset,0,Count,False);
    Dst^[Offset+Count] := #0;
  end;

  procedure EditText;
  var Tail,EndPos: Integer;
  begin
    if Count<=0 then Exit;
    if Posn<0 then D.Trap(2);
    if Last<0 then Exit;
    if N=7 then begin
      if Posn>Last then Exit;
      if Count<=Last-Posn then begin
        Index := Posn+Count;
        while (Index<=Last) and (Dst^[Index]<>#0) do begin
          Dst^[Posn] := Dst^[Index];
          Inc(Posn);
          Inc(Index);
        end;
      end;
      Dst^[Posn] := #0;
    end else begin
      Tail := LengthOf(Dst,Last)-1;
      if Count<Last-Tail then begin
        EndPos := Tail+Count;
        Dst^[EndPos+1] := #0;
      end else begin
        EndPos := Last;
        Tail := Last-Count;
      end;
      while Tail>=Posn do begin
        Dst^[EndPos] := Dst^[Tail];
        Dec(EndPos);
        Dec(Tail);
      end;
      while Posn<=EndPos do begin
        Dst^[Posn] := ' ';
        Inc(Posn);
      end;
    end;
  end;

  procedure SliceText;
  var Length: Integer;
  begin
    if (N=11) and (Count<=0) then Exit;
    if (Posn<0) or (Count<0) then D.Trap(2);
    if N=11 then begin
      if Posn>Last then Exit;
      if Count>Last-Posn+1 then Count := Last-Posn+1;
      if Count>Limit+1 then Count := Limit+1;
      Count := LengthOf(Src,Count-1);
      CopyBytes(Posn,0,Count,False);
    end else if Last>=0 then begin
      if N=9 then begin
        if Count>Last then Count := Last;
        if Count<=Limit-Posn then Limit := Posn+Count-1;
        Length := LengthOf(Src,Limit);
      end
      else Length := Limit; { SUB_ARR excludes the last source byte. }
      if Count>Length-Posn then Count := Length-Posn;
      if Count>Last then Count := Last;
      if Count<0 then Count := 0;
      CopyBytes(0,Posn,Count,False);
      Dst^[Count] := #0;
    end;
  end;

  procedure FindText;
  begin
    Offset := D.ReadWord(Posn);
    if Offset<0 then D.Trap(2);
    if N=12 then begin
      while (Offset<=Limit) and (Src^[Offset]=Ch) do Inc(Offset);
    end else begin
      while (Offset<=Limit) and (Src^[Offset]<>Ch) and (Src^[Offset]<>#0) do Inc(Offset);
    end;
    D.WriteWord(Posn,Offset);
  end;

  procedure MatchText;
  begin
    Offset := D.ReadWord(Posn);
    if Offset<0 then D.Trap(2);
    Index := 0;
    while (Offset<=Last) and (Index<=Limit) and (Src^[Index]<>#0) and
          (Dst^[Offset]=Src^[Index]) do begin
      Inc(Offset);
      Inc(Index);
    end;
    OK := (Index>Limit) or (Src^[Index]=#0);
    D.WriteWord(Posn,Offset);
    D.WriteWord(Done,Ord(OK));
  end;

  procedure ScanNumber;
  var Num: Cardinal;
      X: Single;
  begin
    Offset := D.ReadWord(Posn);
    if N=15 then begin
      Num := Cardinal(D.ReadWord(Value));
      if Limit<0 then IScan(Num,[],Offset,OK)
      else IScan(Num,Slice(Src^,Limit+1),Offset,OK);
      D.WriteWord(Posn,Offset);
      D.WriteWord(Value,LongInt(Num));
    end else begin
      X := RealValue(D.ReadWord(Value));
      if Limit<0 then RScan(X,[],Offset,OK)
      else RScan(X,Slice(Src^,Limit+1),Offset,OK);
      D.WriteWord(Posn,Offset);
      D.WriteWord(Value,RealBits(X));
    end;
    D.WriteWord(Done,Ord(OK));
  end;

  { Formats may invoke our writer many times or never. The MX descriptor
    outlives each ARM entry. The final NUL belongs to the continuation. }
  procedure StartFormat;
  var Args,HighArg,Fmt,HighFmt,Param: Integer;
      Image: PImage;
  begin
    HighArg := D.Argument();
    Args := D.Argument();
    HighFmt := D.Argument();
    Fmt := D.Argument();
    if N=6 then Posn := D.Check(D.Argument()) else Posn := -1;
    Destination(True);
    if N=6 then Offset := D.ReadWord(Posn)
    else if N=5 then Offset := LengthOf(Dst,Last) else Offset := 0;
    if Offset<0 then D.Trap(2);
    Param := D.Reserve(ImageWords);
    if (Param<>D.Frame+FrameWords) or (Param>D.Limit-ImageWords) then D.Trap(2);
    Image := PImage(@D.MX[Param]);
    Image^.Dest := Dest;
    Image^.Last := Last;
    Image^.Offset := Offset;
    Image^.Position := Posn;
    D.Store(Param);
    D.ResultWord(D.Token(0,18));
    D.ResultWord(Fmt);
    D.ResultWord(HighFmt);
    D.ResultWord(Args);
    D.ResultWord(HighArg);
    PC := Formatted;
    D.Invoke(1,1);
  end;

  { Keep the checked bounds in this entry's private registers/stack. A
    guest buffer can overlap the descriptor itself. }
  procedure ReadImage(Image: PImage);
  begin
    Dest := Image^.Dest;
    Last := Image^.Last;
    Offset := Image^.Offset;
    Posn := Image^.Position;
    Dst := Buffer(Dest,Last);
    if Offset<0 then D.Trap(2);
  end;

  procedure WriteChunk;
  var Param,Caller,Chunk,Upper,Start,Size,I: Integer;
      Image: PImage;
  begin
    Size := D.Argument();
    Start := D.Argument();
    Upper := D.Argument();
    Chunk := D.Argument();
    Param := D.Argument();
    { Run33 keeps a variable number of fragments after its chunk and
      state. Check both return links before using the Strings image. }
    Caller := D.ReadWord(D.Frame+1);
    if (Caller<FrameWords+ImageWords+1) or (Caller>D.Frame-MinFormatWords) or
       (D.Reserve(0)<>D.Frame+FrameWords) or
       (Param<>Caller-ImageWords-1) or (Chunk<>Caller+FrameWords) or
       (Start<>0) or (Size<=0) or (Size>128) or (Upper<>Size) or
       (D.ReadWord(D.Frame+2)<>(Writing or Low(LongInt))) or
       (D.ReadWord(Caller-1)<>Param) or
       (D.ReadWord(Caller+1)<>Param-FrameWords) or
       (D.ReadWord(Caller+2)<>(Formatted or Low(LongInt))) then D.Trap(2);
    Image := PImage(@D.MX[Param]);
    ReadImage(Image);
    if Offset>=Last then Exit;
    if Size>Last-Offset then Size := Last-Offset;
    for I := 0 to Size-1 do Dst^[Offset+I] := AnsiChar(D.ReadByte(Chunk,I));
    Image^.Offset := Offset+Size;
  end;

  procedure FinishFormat;
  var Param: Integer;
      Image: PImage;
  begin
    Param := D.Frame+FrameWords;
    if (Param>D.Limit-ImageWords-1) or (D.Reserve(0)<>Param+ImageWords+1) or
       (D.ReadWord(Param+ImageWords)<>Param) then D.Trap(2);
    Image := PImage(@D.MX[Param]);
    ReadImage(Image);
    if Offset<=Last then begin
      Dst^[Offset] := #0;
      if Posn<>-1 then D.WriteWord(Posn,Offset);
    end;
  end;

begin
  if (D.Frame<0) or (D.Frame>D.Limit-FrameWords) then D.Trap(2);
  if PC=Formatted then FinishFormat
  else begin
    N := 0;
    while (N<=18) and (StringEntry[N]<>PC) do Inc(N);
    case N of
      0: D.ResultWord(0);
      1: begin ReadSource; D.ResultWord(LengthOf(Src,Limit)) end;
      2,3: begin
        ReadSource;
        Destination(False);
        CopyText;
      end;
      4..6: begin StartFormat; Exit end;
      7,8: begin
        Count := D.Argument();
        Posn := D.Argument();
        Destination(False);
        EditText;
      end;
      9..11: begin
        Count := D.Argument();
        Posn := D.Argument();
        ReadSource;
        Destination(True);
        SliceText;
      end;
      12,13: begin
        Ch := AnsiChar(D.Argument());
        Posn := D.Check(D.Argument());
        ReadSource;
        FindText;
      end;
      14: begin
        Done := D.Check(D.Argument());
        ReadSource;
        Posn := D.Check(D.Argument());
        Destination(True);
        MatchText;
      end;
      15,16: begin
        Done := D.Check(D.Argument());
        Posn := D.Check(D.Argument());
        ReadSource;
        Value := D.Check(D.Argument());
        ScanNumber;
      end;
      17: begin
        Count := D.Argument();
        Posn := D.Argument();
        ReadSource;
        Offset := D.Argument();
        Destination(True);
        if (Posn<0) or (Offset<0) then D.Trap(2);
        if (Count>0) and (Posn<=Limit) and (Offset<=Last) then begin
          if Count>Limit-Posn+1 then Count := Limit-Posn+1;
          if Count>Last-Offset+1 then Count := Last-Offset+1;
          CopyBytes(Offset,Posn,Count,True);
        end;
      end;
      18: WriteChunk;
    else D.Trap(0) end;
  end;
  D.ReturnFrame();
end;

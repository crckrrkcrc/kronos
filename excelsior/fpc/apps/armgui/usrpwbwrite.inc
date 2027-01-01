{ Measure before cmBeginReplace. The second pass streams the same model to
  the private staging file so a failed route or encode cannot truncate it. }
procedure WritePwb(Dest:PAnsiChar);
var
  Buffer:array[0..1023] of LongInt;
  Request:TCopyRequest;
  Used,Total,Pass,I,No,Pin,DrawCount:Integer;

  procedure FlushBuffer;
  begin
    if Used=0 then Exit;
    Request.Data:=@Buffer; Request.Count:=Used;
    BIO.CopyOp(cmWrite,0,@Request);
    Inc(Request.Offset,Used); Used:=0
  end;

  procedure Send(P:PByte; Count:Integer);
  var C:Integer;
  begin
    if Count>copyMaxBytes-Total then Limit;
    Inc(Total,Count);
    if Pass=0 then Exit;
    while Count>0 do begin
      C:=SizeOf(Buffer)-Used;
      if C>Count then C:=Count;
      while C>0 do begin
        PByte(@Buffer)[Used]:=P^;
        Inc(Used); Inc(P); Dec(Count); Dec(C)
      end;
      if Used=SizeOf(Buffer) then FlushBuffer
    end
  end;

  procedure Word32(V:Integer);
  begin
    Send(@V,4)
  end;

  procedure PutName(S:PAnsiChar);
  var Len:Integer;
  begin
    Len:=0;
    while S[Len]<>#0 do Inc(Len);
    Word32(Len);
    Send(PByte(S),Len+1)
  end;

  procedure Copper(WriteIt:Boolean);
  var C,F,Idx,At,P:Integer;
      Segment:TCopper;
  begin
    DrawCount:=0;
    if RebuildPads then begin
      for C:=0 to PartsCount-1 do if Parts[C].R>=0 then begin
        F:=Parts[C].First;
        for P:=0 to Packages[Parts[C].PackageNo].Count-1 do
          if Contacts[F+P].Wire=I then begin
            Idx:=PinTemplate(F+P);
            for At:=0 to Pads[Idx].Count-1 do begin
              if WriteIt then begin
                Segment:=PadSegment(C,TrackAt(Pads[Idx].First+12*At));
                Send(@Segment,12)
              end;
              Inc(DrawCount)
            end
          end
      end
    end;
    begin
      for C:=0 to Wires[I].Count-1 do begin
        At:=Wires[I].Raw+C*12;
        { A placed package carries the fixed pad layer. Keep routed copper
          and the board outline, which are not supplied by the pin library. }
        if RebuildPads and (I<>0) and (Unaligned(At+8) and 1<>0) then Continue;
        if WriteIt then Send(@PByte(@Raw)[At],12);
        Inc(DrawCount)
      end
    end;
    for C:=0 to TrackCount-1 do if Tracks[C].Signal=I then begin
      if WriteIt then Send(@Tracks[C].Bounds,12);
      Inc(DrawCount)
    end
  end;

begin
  Total:=0;
  for Pass:=0 to 1 do begin
    Request.Source:=Dest;
    if Pass=1 then BIO.CopyOp(cmBeginReplace,Total,@Request);
    Request.Offset:=0; Used:=0; Total:=0;
    Word32(PackagesCount-1);
    for I:=0 to PackagesCount-1 do Send(@PByte(@Raw)[Packages[I].Start],Packages[I].Bytes);
    Word32(WiresCount-1);
    for I:=0 to WiresCount-1 do begin
      Copper(False); Word32(DrawCount-1); Copper(True);
      Word32(Wires[I].Layers); Word32(Wires[I].Links-1);
      Pin:=Wires[I].Head;
      while Pin<>0 do begin
        No:=Contacts[Pin].Part;
        Word32((No shl 16)+(Pin-Parts[No].First+1));
        Pin:=Contacts[Pin].Next
      end;
      PutName(@Wires[I].Name)
    end;
    Word32(PartsCount-1);
    for I:=0 to PartsCount-1 do with Parts[I] do begin
      Word32(PackageNo); Word32(X); Word32(Y); Word32(R);
      PutName(@Code); PutName(@Mark)
    end;
    if PortBytes>0 then Send(@PByte(@Raw)[PortStart],PortBytes)
    else begin Word32(0); Word32(-1); PutName('') end;
    Word32(BoardW); Word32(BoardH); Word32(-2); PutName(@BoardName)
  end;
  FlushBuffer;
  BIO.CopyOp(cmCommitReplace,0,@Request)
end;
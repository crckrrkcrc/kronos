  { Each member uses its own variable-width LZW0 stream. The directory uses
    the very same codec. No heap is linked into an ARM application. }
  procedure PackStream(Path: PAnsiChar; LengthIn: Integer);
  var
    Children,Next: array[0..65535] of Word;
    Letter: array[0..65535] of Byte;
    Bits,Width,Free,Limit,Hash,Start,Total,A,B,I,Tag: Integer;
    Bucket: Cardinal;

    procedure Code(C: Integer);
    begin
      Bucket:=Bucket or (Cardinal(C) shl Bits);
      Inc(Bits,Width);
      while Bits>=8 do begin
        Emit(Byte(Bucket)); Bucket:=Bucket shr 8; Dec(Bits,8)
      end;
      if (Free>=(1 shl Width)) and (Width<16) then begin
        if Bits<>0 then Bad;
        Inc(Width)
      end
    end;

  begin
    Start:=Position;
    if Flag('m') or (LengthIn<=4096) then Hash:=5003
    else if LengthIn<=8192 then Hash:=9001
    else if LengthIn<=16384 then Hash:=18013
    else if LengthIn<=32768 then Hash:=35023
    else if LengthIn<=47000 then Hash:=50021
    else Hash:=69001;
    Limit:=1;
    while Limit<Hash do Limit:=Limit shl 1;
    Limit:=Limit shr 1;
    for I:=0 to Limit-1 do Children[I]:=0;
    ResetInput(Path,0,LengthIn);
    DWord($90575A4C); DWord(0); DWord(Hash);
    Bits:=0; Width:=9; Free:=257; Bucket:=0;
    if LengthIn>0 then begin
      A:=GetByte;
      while Remains>0 do begin
        B:=GetByte; Tag:=Children[A];
        while (Tag<>0) and (Letter[Tag]<>B) do Tag:=Next[Tag];
        if Tag<>0 then A:=Tag
        else begin
          Code(A);
          if Free<Limit then begin
            Next[Free]:=Children[A]; Children[A]:=Free;
            Letter[Free]:=B; Inc(Free)
          end;
          A:=B
        end
      end;
      Code(A);
      if Bits<>0 then Emit(Byte(Bucket))
    end;
    Total:=Position-Start;
    if Total>LengthIn+12 then begin
      Seek(Start);
      DWord($FF575A4C); DWord(LengthIn); DWord(0);
      ResetInput(Path,0,LengthIn);
      while Remains>0 do Emit(GetByte)
    end else begin
      Seek(Start+4); DWord(Total); Seek(Start+Total)
    end
  end;

  procedure UnpackStream(Offset,Boundary,Expected: Integer; ToDirectory: Boolean);
  var
    Prefix: array[0..65535] of Word;
    Suffix,Reverse: array[0..65535] of Byte;
    Bits,Width,Free,Limit,Hash,MaxBits,Old,Lead,N,Num,Code,EndCode,Size,Mask: Integer;
    Acc: Cardinal;
    Clear: Boolean;

    procedure Put(B: Byte);
    begin
      if Position>=Expected then Bad;
      if ToDirectory then begin Directory[Position]:=B; Inc(Position) end
      else Emit(B)
    end;

  begin
    if (Offset<4) or (Offset>Boundary-12) or (Expected<0) or (Expected>copyMaxBytes) then Bad;
    ResetInput(@Archive,Offset,Boundary-Offset);
    Num:=GetWord32; Size:=GetWord32; Hash:=GetWord32;
    if (Num and $FFFFFF)<>$575A4C then Bad;
    if Num shr 24=255 then begin
      if (Size<0) or (Size>Remains) then Bad;
      while Size>0 do begin Put(GetByte); Dec(Size) end
    end else begin
      MaxBits:=(Num shr 24) and 31;
      Clear:=(Num and $80000000)<>0;
      if (MaxBits<9) or (MaxBits>16) or (Size<12) or (Size-12>Remains) or
         (Hash<257) or (Hash>69001) then Bad;
      Limit:=1;
      while Limit<Hash do Limit:=Limit shl 1;
      Limit:=Limit shr 1;
      if Limit>1 shl MaxBits then Limit:=1 shl MaxBits;
      Bits:=0; Acc:=0; Width:=9; Free:=256+Ord(Clear); Old:=-1;
      EndCode:=0;
      while True do begin
        if (Old>=0) and (Free>=(1 shl Width)) and (Width<MaxBits) then begin
          Inc(Width); EndCode:=0
        end;
        while (Bits<Width) and (Consumed<Size) do begin
          Acc:=Acc or (Cardinal(GetByte) shl Bits); Inc(Bits,8)
        end;
        if Bits<Width then Break;
        Mask:=(1 shl Width)-1; Code:=Acc and Mask;
        Acc:=Acc shr Width; Dec(Bits,Width);
        EndCode:=(EndCode+1) and 7;
        if (Code=256) and Clear then begin
          { CLEAR terminates a padded group of eight old-width codes. }
          N:=((8-EndCode) and 7)*Width-Bits;
          while N>0 do begin if Consumed>=Size then Bad; GetByte; Dec(N,8) end;
          Old:=-1; Bits:=0; Acc:=0; Width:=9; Free:=257; EndCode:=0;
          Continue
        end;
        Num:=Code; N:=0;
        if (Code>Free) or ((Old<0) and (Code>255)) then Bad;
        if Code=Free then begin
          Reverse[0]:=Lead; Inc(N); Code:=Old
        end;
        while Code>=256 do begin
          if (Code>=Free) or (N>=High(Reverse)) then Bad;
          Reverse[N]:=Suffix[Code]; Inc(N);
          if Prefix[Code]>=Code then Bad;
          Code:=Prefix[Code]
        end;
        Lead:=Code; Put(Lead);
        while N>0 do begin Dec(N); Put(Reverse[N]) end;
        if (Old>=0) and (Free<Limit) then begin
          Prefix[Free]:=Old; Suffix[Free]:=Lead; Inc(Free)
        end;
        Old:=Num
      end
    end;
    if not ToDirectory and (Position<>Expected) then Bad
  end;

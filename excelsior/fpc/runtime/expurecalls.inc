  procedure ASCIICall(N: Integer);
  var Value: Integer;
      Ch: AnsiChar;
  begin
    Value := Pop;
    if (Value<0) or (Value>255) then Trap('range');
    Ch := Chr(Value);
    case N of
      1: Push(ExASCII.Kind(Ch));
      2: Push(Ord(ExASCII.Small(Ch)));
      3: Push(Ord(ExASCII.Capital(Ch)));
    else Trap('ASCII procedure') end;
  end;

  procedure LowLevelCall(N: Integer; StaticImage: Boolean);
  var Dest, Src, DOff, SOff, Count, Value: Integer;
  begin
    case N of
      1: begin
        Count := Pop;
        Src := Pop;
        Dest := Pop;
        if not StaticImage then begin
          if Count<=0 then Exit;
          Addr(Dest);
          Addr(Src);
        end;
        ForwardWords(Dest,Src,Count);
      end;
      2: begin
        Count := Pop;
        SOff := Pop;
        Src := Pop;
        DOff := Pop;
        Dest := Pop;
        if Count>0 then begin
          if StaticImage and (((DOff or SOff) and 3)=0) then begin
            Dest := (Dest+(DOff shr 2)) and $3fffffff;
            Src := (Src+(SOff shr 2)) and $3fffffff;
            DOff := 0;
            SOff := 0;
          end;
          Dest := ByteIndex(Dest,DOff);
          Src := ByteIndex(Src,SOff);
          if (Int64(Dest)+Count>Int64(Length(Mem))*4) or
             (Int64(Src)+Count>Int64(Length(Mem))*4) then Trap('byte bounds');
          ExLowLevel.ForwardBytes(Mem,Dest,Src,Count);
        end;
      end;
      3..6: begin
        if N in [4,6] then Value := Pop else Value := 0;
        Count := Pop;
        Dest := Pop;
        { Open arrays pass the upper bound. _zero and _fill pass a size. }
        if N in [5,6] then begin
          if Count=High(Integer) then Trap('memory bounds');
          Inc(Count);
        end;
        if Count>0 then begin
          Addr(Dest);
          Addr(Int64(Dest)+Count-1);
          FillDWord(Mem[Dest],Count,Cardinal(Value));
        end;
      end;
      7: ExLowLevel.Quit;
    else Trap('unsupported lowLevel call') end;
  end;

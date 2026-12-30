  { Both modules pass the original MX format descriptor to the same
    formatting primitive. The optional message is a counted byte string. }
  function FormatText(Fmt,Last,Args,HighArg: Integer): Integer;
  var Descriptor: Integer;
  begin
    if (Last>1048576) or (HighArg< -1) or (HighArg>63) then D.Trap(2);
    Descriptor := D.Reserve(4);
    D.WriteWord(Descriptor,Fmt);
    D.WriteWord(Descriptor+1,Last);
    D.WriteWord(Descriptor+2,Args);
    D.WriteWord(Descriptor+3,HighArg);
    Result := Descriptor;
  end;

  function FormatCode(Code,Id,Template,Last,Dest: Integer): Integer;
  const
    NoCatalog = ' NO ERRORS HANDLER, error: %04#h\n';
  var Text,Args,I,Length,Part,Size,J: Integer;
  begin
    if (Id=0) and (D.Service(ioCatalogStatus,Id,0)=0) then begin
      D.Service(ioCheckFormat,Template,0);
      Args := D.Reserve(1);
      D.WriteWord(Args,Code);
      Text := D.Reserve((System.Length(NoCatalog)+3) div 4);
      for I := 1 to System.Length(NoCatalog) do
        D.WriteByte(Text,I-1,Ord(NoCatalog[I]));
      Template := FormatText(Text,System.Length(NoCatalog)-1,Args,0);
      Args := D.Reserve(4);
      D.WriteWord(Args,0);
      D.WriteWord(Args+1,0);
      D.WriteWord(Args+2,Last);
      D.WriteWord(Args+3,Dest);
      Exit(D.Service(ioFormat,Template,Args));
    end;
    if (Id=0) and (Code<0) and ((Cardinal(Code) and $7FFFFF00)<>0) then begin
      Text := D.Reserve(0);
      Length := 0;
      for I := 8 to 30 do
        if Cardinal(Code) and (Cardinal(1) shl I)<>0 then begin
          Part := D.Service(ioReadCatalog,Id,LongInt((Cardinal(Code) and $800000FF) or
                            (Cardinal(1) shl I)));
          { Compact Scratch blocks in place. Each length word leaves four
            bytes for the separator, so forward copying stays behind the source. }
          Size := D.ReadWord(Part);
          if Length>0 then begin
            D.WriteByte(Text,Length,44);
            D.WriteByte(Text,Length+1,32);
            Inc(Length,2);
          end;
          for J := 0 to Size-1 do D.WriteByte(Text,Length+J,D.ReadByte(Part+1,J));
          Inc(Length,Size);
        end;
      D.WriteByte(Text,Length,0);
    end else begin
      Text := D.Service(ioReadCatalog,Id,Code)+1;
      Length := D.ReadWord(Text-1);
    end;
    Args := D.Reserve(4);
    D.WriteWord(Args,Text);
    D.WriteWord(Args+1,Length);
    D.WriteWord(Args+2,Last);
    D.WriteWord(Args+3,Dest);
    Result := D.Service(ioFormat,Template,Args);
  end;
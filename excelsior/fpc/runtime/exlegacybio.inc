{ The 1988 BIO interface returns error codes and uses 4 KiB block
  numbers. Keep descriptor ownership in the same table as current BIO. }
function TTaskImports.LegacyBIO(const Name: string; const A: array of ICell): ICell;
var Index,Count,Position: Integer;
    Data: TBytes;
    F: TExBIO;
    ArrayValue: ICell;
    Reading,ByteBuffer: Boolean;

  procedure Transfer(const Item: ICell);
  var I,J: Integer;
      Bits: Cardinal;
  begin
    if Position>=Count then Exit;
    case Item.V.Kind of
      'ARRAY': for I:=0 to Item.V.Count-1 do begin
        if Position>=Count then Break;
        Transfer(Item.V.Item(I))
      end;
      'CHAR','INTEGER','WORD','CARDINAL': begin
        Bits:=Cardinal(Item.V.N);
        for J:=0 to Item.V.Bytes-1 do begin
          if Position>=Count then Break;
          if Reading then
            Bits:=(Bits and not (Cardinal(255) shl (8*J))) or (Cardinal(Data[Position]) shl (8*J))
          else Data[Position]:=Byte(Bits shr (8*J));
          Inc(Position)
        end;
        if Reading then Item.V.N:=LongInt(Bits)
      end;
    else raise EMxFault.Create('unsupported BIO block element') end
  end;

begin
  Result:=nil;
  case Name of
    'BIO.CD': Exit(Num(CurrentDirectory));
    'BIO.checkHALT': begin
      Check(Cardinal(A[0].V.N),A[1].V.AsText);
      Exit
    end;
    'BIO.OpenOnDir': FileCall('BIO.fopen',[A[0],A[1],A[2],TextValue('r')]);
    'BIO.Create': FileCall('BIO.create',[A[0],TextValue(''),TextValue('rw'),Num(0)]);
    'BIO.Close': FileCall('BIO.close',A);
    'BIO.GetEof': Exit(FileCall('BIO.eof',A));
    'BIO.SetEof': begin
      FileCall('BIO.end',A);
      Check(Error,'BIO.SetEof');
      Exit
    end;
    'BIO.Link': begin
      if A[0].V.N<>CurrentDirectory then Exit(Num(K_bad_desc));
      Index:=HandleIndex(A[2].V.N);
      if Index<0 then Exit(Num(K_bad_desc));
      Error:=Handles[Index].PublishLegacy(A[1].V.AsText)
    end;
    'BIO.bRead','BIO.bWrite': begin
      Index:=HandleIndex(A[0].V.N);
      if Index<0 then Exit(Num(K_bad_desc));
      F:=Handles[Index];
      Count:=A[3].V.N;
      if (A[1].V.N<0) or (A[1].V.N>High(Integer) div 4096) or (Count<0) then Exit(Num(K_bad_parm));
      ByteBuffer:=A[2].V.AddressRange(0,Count);
      if not ByteBuffer then begin
        ArrayValue:=A[2].V.Deref;
        if (ArrayValue.V.Kind<>'ARRAY') or (Count>ArrayValue.V.Bytes) then Exit(Num(K_bad_parm))
      end;
      Error:=F.Seek(A[1].V.N*4096,0);
      if Error<>K_ok then Exit(Num(LongInt(Error)));
      Reading:=Name='BIO.bRead';
      Position:=0;
      SetLength(Data,Count);
      if Reading then begin
        Error:=F.Read(Data,Count);
        { A successful final block may be shorter than the requested buffer. }
        if (Error=K_no_data) and (F.IoLen>0) then Error:=K_ok;
        Count:=F.IoLen;
        if Error=K_ok then
          if ByteBuffer then A[2].V.TransferBytes(0,Data,Count,True) else Transfer(ArrayValue)
      end else begin
        if ByteBuffer then A[2].V.TransferBytes(0,Data,Count,False) else Transfer(ArrayValue);
        Error:=F.Write(Data,Count)
      end;
      BioCount:=F.IoLen
    end;
  end;
  Result:=Num(LongInt(Error))
end;

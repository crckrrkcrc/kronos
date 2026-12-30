{$I exuserlegacytext.inc}

type
  PChars = ^TChars;
  TChars = array[0..High(Integer) div 4] of TExChar;

function ScanNumber(const Text: TGuestText; Start: Integer; out Value: Cardinal): Integer;
var Done: Boolean;
begin
  if (Start<0) or (Start>=Text.Size) then Exit(-1);
  Value := 0;
  IScan(Value,Slice(PChars(Text.Data)^,Text.Size),Start,Done);
  if Done then Result := Start else Result := -1;
end;

procedure RunLegacy(var PC: Integer; const D: TDirectContext);

  { ByteIndex validates the address even for an empty TextAt. The process
    cell at word zero is valid only for word operations. }
  procedure CheckEmpty(Address: Integer);
  begin
    if (Address<=0) or (Address>=D.Limit) then D.Trap(2);
  end;

  procedure FormatImage;
  var Args,LastArg,Fmt,HighFmt,Descriptor,Offset: Integer;
      Dest: TGuestText;
  begin
    LastArg := D.Argument();
    Args := D.Argument();
    HighFmt := D.Argument();
    Fmt := D.Argument();
    if HighFmt<0 then HighFmt := -1;
    if (D.Frame<3) or (D.Frame>D.Limit-4) then D.Trap(2);
    if (PC=2) and (D.ReadWord(D.Frame-2)=-1) then CheckEmpty(D.ReadWord(D.Frame-1));
    Dest := GuestText(D,D.ReadWord(D.Frame-1),D.ReadWord(D.Frame-2),True);
    Offset := 0;
    if (PC=2) and (Dest.Data<>nil) then begin
      Offset := Contents(D,Dest).Size;
      if Offset>Dest.Size then Offset := Dest.Size;
    end;
    Descriptor := D.Reserve(5);
    D.WriteWord(Descriptor,Fmt);
    D.WriteWord(Descriptor+1,HighFmt);
    D.WriteWord(Descriptor+2,Args);
    D.WriteWord(Descriptor+3,LastArg);
    D.WriteWord(Descriptor+4,Offset);
    D.Service(ioImage,Descriptor,D.Frame-2);
  end;

  procedure Number;
  var Dest,Pos,Last,Source,I,Rest: Integer;
      Text: TGuestText;
      Value: Cardinal;
  begin
    Dest := D.Check(D.Argument());
    if PC=3 then Pos := D.Argument() else Pos := 0;
    Last := D.Argument();
    Source := D.Argument();
    if Last=-1 then CheckEmpty(Source);
    Text := Contents(D,GuestText(D,Source,Last,True));
    Pos := ScanNumber(Text,Pos,Value);
    if Pos<0 then begin D.ResultWord(-1); Exit end;
    if PC=3 then D.WriteWord(Dest,LongInt(Value))
    else begin
      { The original stores the number before publishing a snapshot of
        the tail. Move the tail first and keep only uncovered result bytes. }
      Rest := Text.Size-Pos;
      if Rest>Last then Rest := Last;
      if Rest>0 then System.Move(Text.Data[Pos],Text.Data^,Rest);
      Text.Data[Rest] := #0;
      if (Dest<Source) or (Dest>Source+Rest div 4) then D.WriteWord(Dest,LongInt(Value))
      else for I := 0 to 3 do
        if (Dest-Source)*4+I>Rest then D.WriteByte(Dest,I,Byte(Value shr (8*I)));
    end;
    D.ResultWord(Pos);
  end;

begin
  case PC of
    1,2: FormatImage;
    3,4: Number;
  else D.Trap(1) end;
  D.ReturnFrame();
end;

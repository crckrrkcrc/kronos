{$I exuserlegacytext.inc}

procedure RunLegacy(var PC: Integer; const D: TDirectContext);
var Dest,Source,Ext: TGuestText;
    I,Size: Integer;
begin
  if not (PC in [1..3]) then D.Trap(1);
  if PC=1 then Ext := ArgumentText(D);
  Dest := ArgumentText(D,True);
  if PC=2 then Source := ArgumentText(D);
  if Dest.Data<>nil then begin
    { Match embedded SysUtils.ExtractFileName and ChangeFileExt. }
    if PC=2 then begin
      I := Source.Size;
      while (I>0) and not (Source.Data[I-1] in ['/','\',':']) do Dec(I);
      Size := Source.Size-I;
      if Size>Dest.Size then Size := Dest.Size;
      if Size>0 then System.Move(Source.Data[I],Dest.Data^,Size);
    end else begin
      Size := Contents(D,Dest).Size;
      I := Size;
      while (I>0) and not (Dest.Data[I-1] in ['/','\',':','.']) do Dec(I);
      if (I>0) and (Dest.Data[I-1]='.') and (I>1) and
         not (Dest.Data[I-2] in ['/','\']) then Size := I-1;
      if Size>Dest.Size then Size := Dest.Size;
      if (PC=1) and (Ext.Size>0) and (Size<Dest.Size) then begin
        { Move the suffix before writing the dot: ext can alias the name. }
        I := Ord(Ext.Data[0]<>'.');
        if Ext.Size>Dest.Size-Size-I then Ext.Size := Dest.Size-Size-I;
        if Ext.Size>0 then System.Move(Ext.Data^,Dest.Data[Size+I],Ext.Size);
        if I<>0 then Dest.Data[Size] := '.';
        Inc(Size,I+Ext.Size);
      end;
    end;
    Dest.Data[Size] := #0;
  end;
  D.ReturnFrame();
end;

{$I exuserlegacytext.inc}

{ Match embedded SysUtils.ExtractFileName and ChangeFileExt. }
procedure ExtractName(const Dest,Source: TGuestText);
var I,Size: Integer;
begin
  I := Source.Size;
  while (I>0) and not (Source.Data[I-1] in ['/','\',':']) do Dec(I);
  Size := Source.Size-I;
  if Size>Dest.Size then Size := Dest.Size;
  if Size>0 then System.Move(Source.Data[I],Dest.Data^,Size);
  Dest.Data[Size] := #0;
end;

procedure ChangeExtension(const Dest: TGuestText; Size: Integer; Ext: TGuestText);
var I: Integer;
begin
  I := Size;
  while (I>0) and not (Dest.Data[I-1] in ['/','\',':','.']) do Dec(I);
  if (I>0) and (Dest.Data[I-1]='.') and (I>1) and
     not (Dest.Data[I-2] in ['/','\']) then Size := I-1;
  if Size>Dest.Size then Size := Dest.Size;
  if (Ext.Size>0) and (Size<Dest.Size) then begin
    { Move the suffix before writing the dot: ext can alias the name. }
    I := Ord(Ext.Data[0]<>'.');
    if Ext.Size>Dest.Size-Size-I then Ext.Size := Dest.Size-Size-I;
    if Ext.Size>0 then System.Move(Ext.Data^,Dest.Data[Size+I],Ext.Size);
    if I<>0 then Dest.Data[Size] := '.';
    Inc(Size,I+Ext.Size);
  end;
  Dest.Data[Size] := #0;
end;

procedure RunLegacy(var PC: Integer; const D: TDirectContext);
var Dest,Source,Ext: TGuestText;
begin
  if not (PC in [1..3]) then D.Trap(1);
  if PC=1 then Ext := ArgumentText(D) else Ext := Default(TGuestText);
  Dest := ArgumentText(D,True);
  if PC=2 then begin
    Source := ArgumentText(D);
    if Dest.Data<>nil then ExtractName(Dest,Source);
  end else if Dest.Data<>nil then ChangeExtension(Dest,Contents(D,Dest).Size,Ext);
  D.ReturnFrame();
end;

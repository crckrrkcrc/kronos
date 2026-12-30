{$I exuserlegacyfileline.inc}
{$I exuserlegacyfileops.inc}

procedure RunLegacy(var PC: Integer; const D: TDirectContext);
var A,P,F,Code,Index: Integer;
    Backup: Boolean;
begin
  case PC of
    1: D.ResultWord(D.Service(ftAllocate,131072,0));
    2: begin
      A := D.Argument();
      if A in [97..122] then Dec(A,32)
      else if A in [$C0..$DF] then Inc(A,32)
      else if A=$A3 then A := $B3;
      D.ResultWord(A);
    end;
    3: D.ResultWord(LongInt(Int64(D.Argument())-Ord('0')));
    4: D.ResultWord(Ord(D.Argument() in [48..57]));
    5: InputLine(D,False);
    6: begin
      Backup := D.Argument()<>0;
      P := D.Reserve(3);
      TakePath(D,P);
      F := D.Argument();
      if D.Service(ftDescriptor,F,0)<>ftTemporary then D.Service(ftFault,ftBadOutput,0);
      Code := D.Service(ftSaveNew,F,P);
      if Code=ftDuplicate then begin
        if Backup then Code := D.Service(ftBackup,P,0) else Code := 0;
        if Code=0 then Code := D.Service(ftRewrite,F,P);
      end;
      D.ResultWord(Ord(Code<>0));
    end;
    7: begin
      P := D.Reserve(3);
      TakePath(D,P);
      D.ResultWord(Ord(D.Service(ftUnlink,P,0)<>0));
    end;
    8: begin
      P := D.Reserve(5);
      TakeBuffer(D,P+3);
      Index := D.Argument();
      TakePath(D,P);
      D.ResultWord(D.Service(ftDirName,P,Index));
    end;
  else D.Trap(1) end;
  D.ReturnFrame();
end;

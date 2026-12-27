{ Copy only the requested guest slice. Native port handlers see the
  beginning of that slice. The screen uses Pos as a row width instead. }
function RpiRequestBuffer(const Name: string; var R: TXDRequest; out Offset,Bytes: Integer): Cardinal;
begin
  Offset:=0;
  Bytes:=0;
  if (Name='xd1') or not RpiPortPresent(Name) then Exit(K_inv_op);
  if (R.Op<>rqRead) and (R.Op<>rqWrite) then Exit(K_ok);
  if Name='mou0' then begin
    if R.Op<>rqRead then Exit(K_inv_op);
    if (R.Len<>-1) or (R.Pos<>0) or (R.Ofs<>0) then Exit(K_bad_parm);
    Bytes:=3*SizeOf(LongInt);
    Exit(K_ok);
  end;
  {$ifdef EX_BARE_GUI}
  if Name='scr0' then begin
    if R.Op<>rqWrite then Exit(K_inv_op);
    if (R.Len<=0) or (R.Len>DisplayWidth*DisplayHeight*4) then Exit(K_bad_parm);
    Bytes:=R.Len;
    Exit(K_ok);
  end;
  {$endif}
  if (Name='key0') and (R.Op=rqWrite) then Exit(K_inv_op);
  if (R.Op=rqRead) and (R.Len=-1) then R.Len:=1;
  if (Name='key0') and (R.Len>6) then R.Len:=6;
  if (R.Pos<0) or (R.Len<0) or (R.Pos>High(Integer)-R.Len) then Exit(K_bad_parm);
  Offset:=R.Pos;
  Bytes:=R.Len;
  R.Pos:=0;
  Result:=K_ok;
end;

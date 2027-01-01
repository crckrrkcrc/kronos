program UsrSetKB;
{$mode objfpc}{$H+}{$B-}{$J-}
uses ExArmCopy, ExArmAdmin, UsrFileIO, osKernel, StdIO, tskArgs, BIO;

procedure Run;
var Map: array[0..255] of Byte;
    Input: array[0..65539] of Byte;
    N,I,J,A,B,Size: Integer;
    S: PAnsiChar;

  procedure Usage;
  begin
    StdIO.WriteString('usage: setkb.282.pas -i | -f FILE | FROM TO ...  Reset, load or set keyboard translations. Example: setkb.282.pas 161 231 maps q to F10.'#10);
    BIO.CopyOp(cmStop,1,nil)
  end;

  procedure Blanks;
  begin
    while S^ in [#9,#10,#13,#30,' '] do Inc(S)
  end;

  function ParseByte: Integer;
  var Quote: AnsiChar;
  begin
    Blanks;
    if S^ in ['"',''''] then begin
      Quote:=S^; Inc(S);
      if (S^=#0) or (S[1]<>Quote) then Usage;
      Result:=Ord(S^); Inc(S,2)
    end else begin
      Result:=0;
      if not (S^ in ['0'..'7']) then Usage;
      repeat
        Result:=Result*8+Ord(S^)-48;
        if Result>255 then Usage;
        Inc(S)
      until not (S^ in ['0'..'7'])
    end
  end;

  function AtIndex(Index: Integer): Integer;
  begin
    S:=tskArgs.WordAt(Index);
    if (S[0]<>#0) and (S[1]=#0) and not (S[0] in ['0'..'7']) then Exit(Ord(S[0]));
    Result:=ParseByte;
    if S^<>#0 then Usage
  end;

begin
  N:=tskArgs.WordCount;
  if tskArgs.HasFlag('-','h') then begin
    StdIO.WriteString('usage: setkb.282.pas -i | -f FILE | FROM TO ...  Reset, load or set keyboard translations. Example: setkb.282.pas 161 231 maps q to F10.'#10);
    Exit
  end;
  if osKernel.AdminOp(amKeyboardRead,0,@Map)<>0 then StdIO.Fail('keyboard unavailable');
  if tskArgs.HasFlag('-','i') then begin
    for I:=0 to 255 do Map[I]:=I
  end else if tskArgs.HasFlag('-','f') then begin
    if N<>1 then Usage;
    Size:=UsrFileIO.FileSize(tskArgs.WordAt(0),65536);
    UsrFileIO.ReadAt(tskArgs.WordAt(0),0,@Input,Size);
    Input[Size]:=0; S:=@Input; Blanks;
    while S^<>#0 do begin
      A:=ParseByte; B:=ParseByte;
      Map[A]:=B; Blanks
    end;
    if S<>PAnsiChar(@Input[Size]) then Usage
  end else begin
    if (N=0) or Odd(N) then Usage;
    for J:=0 to N div 2-1 do begin
      A:=AtIndex(2*J); B:=AtIndex(2*J+1);
      Map[A]:=B
    end
  end;
  if osKernel.AdminOp(amKeyboardWrite,0,@Map)<>0 then StdIO.Fail('cannot set keyboard map')
end;
begin
  Run
end.

function Ask(Prompt: PAnsiChar; var Answer: TBoardPath): Boolean;
var K,L: Integer;
begin
  Text(Prompt);
  BIO.CopyOp(cmFlush,0,nil);
  L:=0;
  repeat
    K:=BIO.CopyOp(cmReadKey,1,nil);
    if K<0 then StdIO.Fail('Unexpected end of input');
    case K of
      10,13,30: Break;
      8,127: if L>0 then Dec(L);
      21: L:=0
    else
      if L>=High(Answer) then Limit;
      Answer[L]:=Chr(K); Inc(L)
    end
  until False;
  Text(#10);
  if L>0 then Answer[L]:=#0;
  Result:=L>0
end;

function PromptNumber(Prompt: PAnsiChar; Min,Max: Integer): Integer;
var I: Integer; Buf: TBoardPath; OK: Boolean;
begin
  Buf[0]:='2'; Buf[1]:=#0;
  repeat
    Ask(Prompt,Buf);
    I:=0; Result:=0; OK:=True;
    while Buf[I]<>#0 do begin
      if not (Buf[I] in ['0'..'9']) or (Result>1000) then begin OK:=False; Break end;
      Result:=Result*10+Ord(Buf[I])-48;
      Inc(I)
    end;
    if OK and (Result>=Min) and (Result<=Max) then Exit;
    Text('Не понял. ')
  until False
end;

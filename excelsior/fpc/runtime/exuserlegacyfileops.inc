{ A path is stored as three words followed by the operation's optional
  output buffer. Consume both parts before writing any aliased result. }
procedure TakePath(const D: TDirectContext; P: Integer);
var Address,Last: Integer;
begin
  Last := D.Argument();
  Address := D.Argument();
  if Last>1048576 then D.Trap(2);
  D.WriteWord(P,Address);
  D.WriteWord(P+1,Last);
  D.WriteWord(P+2,0);
end;

procedure TakeBuffer(const D: TDirectContext; P: Integer);
var Last,W: Integer;
begin
  Last := D.Argument();
  W := D.Argument();
  GuestText(D,W,Last,True);
  D.WriteWord(P,W);
  D.WriteWord(P+1,Last);
end;

procedure NoName(const D: TDirectContext; P: Integer);
begin
  D.WriteWord(P,0);
  D.WriteWord(P+1,-1);
  D.WriteWord(P+2,0);
end;

procedure SetTransfer(const D: TDirectContext; P,Address,Count,Offset: Integer);
begin
  if (Count<0) or (Count>D.Limit*4) then D.Service(ftFault,ftBadLength,0);
  if (Count>0) and ((Address<=0) or (Address>=D.Limit) or
     (Count>(D.Limit-Address)*4)) then D.Trap(2);
  D.WriteWord(P,Address);
  D.WriteWord(P+1,Count);
  D.WriteWord(P+2,Offset);
end;

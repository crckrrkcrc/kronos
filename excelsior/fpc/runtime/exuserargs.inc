procedure Run45(var PC: Integer; const D: TDirectContext);
const
  Parsed = 10000;
var
  N,I,Last,First,Key,Text,Limit,Count,Dest,Param: Integer;

  procedure PublishWords;
  var Table,K: Integer;
  begin
    Count := D.Service(ArgCount,0,0);
    if (Count<0) or (Count>D.Limit div 2) then D.Trap(2);
    Table := D.Service(ArgSpace,Count*2,0);
    for K := 0 to Count-1 do
      D.Service(ArgWord,K,Table+K*2);
    D.WriteWord(D.Global(2),Table);
    D.WriteWord(D.Global(3),Count-1);
  end;

  procedure Lookup;
  begin
    Dest := D.Argument();
    Limit := D.Argument();
    Text := D.Argument();
    if (Limit< -1) or (Limit>1048576) then D.Trap(2);
    Param := D.Reserve(2);
    D.WriteWord(Param,Text);
    D.WriteWord(Param+1,Limit);
    if N=4 then D.ResultWord(D.Service(ArgValue,Param,Dest))
    else begin
      D.Check(Dest);
      { Keep the initial value on a failed lookup, as in tskArgs.number. }
      Count := D.Service(ArgLength,Param,0);
      if Count<0 then begin
        D.ResultWord(0);
        Exit;
      end;
      if Count>D.Limit*4 then D.Trap(2);
      D.Reserve(2+Count div 4+1);
      if D.Service(ArgText,Param,Param+4)<>Count then D.Trap(2);
      D.WriteWord(Param+2,0);
      D.WriteWord(Param+3,0);
      D.ResultWord(Dest);
      D.ResultWord(Param+4);
      D.ResultWord(Count);
      D.ResultWord(Param+2);
      D.ResultWord(Param+3);
      PC := Parsed;
      D.Invoke(1,15); { Strings.iscan }
    end;
  end;

begin
  if PC=Parsed then begin
    if (D.Frame<=0) or (D.Frame>D.Limit-8) or (D.Reserve(0)<D.Frame+8) then D.Trap(2);
    D.ResultWord(D.ReadWord(D.Frame+7));
    D.ReturnFrame();
    Exit;
  end;
  N := 0;
  while (N<=7) and (ArgEntry[N]<>PC) do Inc(N);
  case N of
    0: D.ResultWord(0);
    1: begin
      First := D.Argument();
      if (First<0) or (First>=D.Service(ArgCount,0,0)) then D.Trap(2);
      D.Service(ArgRange,First,First);
    end;
    2: begin
      Last := D.Argument();
      First := D.Argument();
      if First>Last then begin I := First; First := Last; Last := I end;
      if (First>=0) and (First<Last) and (Last<D.Service(ArgCount,0,0)) then
        D.Service(ArgRange,First,Last);
    end;
    3: begin
      Key := D.Argument();
      D.ResultWord(D.Service(ArgFlag,D.Argument(),Key));
    end;
    4,5: begin
      Lookup;
      if PC=Parsed then Exit;
    end;
    6: D.Service(ArgReset,0,0);
    7: begin
      Last := D.Argument();
      Text := D.Argument();
      Limit := D.Argument();
      Key := D.Argument();
      if (D.Frame<4) or (D.Frame>D.Limit-4) then D.Trap(2);
      Count := D.ReadWord(D.Frame-4);
      if (Count< -1) or (Count>1048576) then D.Trap(2);
      Param := D.Reserve(5);
      D.WriteWord(Param,Key);
      D.WriteWord(Param+1,Limit);
      D.WriteWord(Param+2,Text);
      D.WriteWord(Param+3,Last);
      D.WriteWord(Param+4,Ord(D.Argument()<>0));
      D.Service(ArgScan,D.Frame-4,Param);
    end;
  else D.Trap(1) end;
  if N in [0,1,2,6,7] then PublishWords;
  D.ReturnFrame();
end;

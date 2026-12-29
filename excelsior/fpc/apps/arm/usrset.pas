program UsrSet;
{$mode objfpc}{$H+}{$B-}{$J-}
uses StdIO, tskArgs, Tasks;

procedure Run;
const
  Keys: array[0..21] of PAnsiChar = (
    'USER','HOME','NAME','SHELL','TASK','FATHER','BASE','SON','STK','CEMETRY','ALIAS',
    'CD','BIN','SYM','ETC','REF','TTY','KEY','PROMPT','INSERT','ECHO','BELL');
var Item: TToolVar;
    P: PAnsiChar;
    N: Integer;
  {$I shelltool.inc}
  {$I usrvariable.inc}

  procedure Show;
  var Line: array[0..80] of AnsiChar;
      I,Len: Integer;
      Kind: TVarKind;
  begin
    Kind:=Tasks.ReadVar(Item);
    if Kind=varMissing then begin
      if Same(Item.Key,'STK') then Item.Data:='4'
      else if Same(Item.Key,'CEMETRY') or Same(Item.Key,'INSERT') or Same(Item.Key,'BELL') then Item.Data:='1'
      else if Same(Item.Key,'ECHO') then Item.Data:='0'
      else Exit
    end;
    for I:=0 to 18 do Line[I]:=' ';
    if Kind=varPrivate then Line[0]:='.';
    I:=0;
    while (I<16) and (Item.Key[I]<>#0) do begin Line[1+I]:=Item.Key[I]; Inc(I) end;
    Line[19]:='"';
    Len:=0;
    while (Len<59) and (Item.Data[Len]<>#0) do begin
      if Item.Data[Len]<' ' then Line[20+Len]:='?' else Line[20+Len]:=Item.Data[Len];
      Inc(Len)
    end;
    Line[20+Len]:='"'; Line[21+Len]:=#10;
    StdIO.WriteString(@Line,22+Len)
  end;

  procedure Defaults;
  var I: Integer;
  begin
    for I:=0 to High(Keys) do begin
      Item.Key:=Keys[I];
      Show
    end
  end;

begin
  if tskArgs.Argc=0 then Defaults
  else if tskArgs.Argc<>1 then Change(True)
  else begin
    P:=tskArgs.Arg(0);
    while not (P^ in [#0,'=']) do Inc(P);
    if P^='=' then begin
      if P=tskArgs.Arg(0) then StdIO.Fail('usage: set NAME=VALUE');
      Change(True)
    end else if P=tskArgs.Arg(0) then Defaults
    else begin
      N:=0;
      while Tasks.MatchVar(N,Item.Key) do begin
        if Item.Key<>nil then Show;
        Inc(N)
      end
    end
  end
end;

begin
  Run
end.

program ps;
{$mode objfpc}{$H+}{$B-}{$J-}
uses StdIO, tskArgs, Tasks;

procedure Run;
var Users,Memory,Terminal,All: Boolean;
    Item: TToolTask;
    I,J,Count,Id: LongInt;
    Arg,Line: PAnsiChar;
  {$I shelltool.inc}

  procedure Show;
  begin
    StdIO.WriteNumber(Item.Id); StdIO.WriteString(' '); StdIO.WriteString(Item.Name); StdIO.WriteString(' '); StdIO.WriteString(Item.State);
    if Users then begin
      StdIO.WriteString(' user='); StdIO.WriteString(Item.UserName); StdIO.WriteString(' group='); StdIO.WriteString(Item.GroupName);
      if Item.Privileged then StdIO.WriteString(' +')
    end;
    if Memory then begin
      StdIO.WriteString(' stack='); StdIO.WriteNumber(Item.StackBytes);
      StdIO.WriteString(' code='); StdIO.WriteNumber(Item.CodeBytes);
      StdIO.WriteString(' files='); StdIO.WriteNumber(Item.OpenFiles)
    end;
    if Terminal then begin
      if Item.Tty then StdIO.WriteString(' tty=terminal') else StdIO.WriteString(' tty=-')
    end;
    if Users or Memory or Terminal then begin
      StdIO.WriteString(' parent='); StdIO.WriteNumber(Item.Parent);
      StdIO.WriteString(' elapsed='); StdIO.WriteString(Item.Elapsed); StdIO.WriteString('ms');
      if Item.Info^<>#0 then begin StdIO.WriteString(' info='); StdIO.WriteString(Item.Info) end
    end;
    StdIO.WriteString(#10)
  end;

begin
  if tskArgs.Argc=0 then begin
    StdIO.WriteNumber(Tasks.SelfId);
    StdIO.WriteString(' shell running'#10);
    J := 0;
    while Tasks.Job(J,Line) do begin
      StdIO.WriteString(Line); StdIO.WriteString(#10); Inc(J)
    end;
    Exit
  end;
  Users := False; Memory := False; Terminal := False; All := False;
  I := 0;
  while (I<tskArgs.Argc) and (tskArgs.Arg(I)[0]='-') do begin
    Arg := tskArgs.Arg(I);
    if Same(Arg,'-usr') then Users := True
    else if Same(Arg,'-mem') then Memory := True
    else if Same(Arg,'-tty') then Terminal := True
    else if Same(Arg,'-l') then begin Users := True; Memory := True; Terminal := True end
    else if Same(Arg,'-all') then All := True
    else StdIO.Fail('unknown ps option: ',Arg);
    Inc(I)
  end;
  Count := Tasks.ListTasks(Users);
  if I=tskArgs.Argc then begin
    for J:=0 to Count-1 do begin
      Tasks.TaskAt(J,Item);
      if All or Item.Mine then Show
    end
  end else while I<tskArgs.Argc do begin
    Id := Tasks.IntegerArg(I);
    if not Tasks.TaskById(Id,Item) then StdIO.Fail('unknown task: ',tskArgs.Arg(I));
    Show;
    Inc(I)
  end
end;

begin
  Run
end.

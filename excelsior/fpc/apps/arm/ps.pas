unit ps;
{$mode objfpc}{$H+}{$B-}{$J-}
interface
implementation
uses ExArmShell, ExArmShellTools;

procedure ArmMain(const Api: TArmShellApi); cdecl; public name 'ArmMain';
var Users,Memory,Terminal,All: Boolean;
    Item: TToolTask;
    I,J,Count,Id: LongInt;
    Arg,Line: PAnsiChar;
  {$I shelltool.inc}

  procedure Show;
  begin
    Number(Item.Id); Text(' '); Text(Item.Name); Text(' '); Text(Item.State);
    if Users then begin
      Text(' user='); Text(Item.UserName); Text(' group='); Text(Item.GroupName);
      if Item.Privileged then Text(' +')
    end;
    if Memory then begin
      Text(' stack='); Number(Item.StackBytes);
      Text(' code='); Number(Item.CodeBytes);
      Text(' files='); Number(Item.OpenFiles)
    end;
    if Terminal then begin
      if Item.Tty then Text(' tty=terminal') else Text(' tty=-')
    end;
    if Users or Memory or Terminal then begin
      Text(' parent='); Number(Item.Parent);
      Text(' elapsed='); Text(Item.Elapsed); Text('ms');
      if Item.Info^<>#0 then begin Text(' info='); Text(Item.Info) end
    end;
    Text(#10)
  end;

begin
  if Api.Argc=0 then begin
    Number(Api.Service(shTaskId,0,nil));
    Text(' shell running'#10);
    J := 0;
    while Api.Service(shJob,J,@Line)<>0 do begin
      Text(Line); Text(#10); Inc(J)
    end;
    Exit
  end;
  Users := False; Memory := False; Terminal := False; All := False;
  I := 0;
  while (I<Api.Argc) and (Api.Argv[I][0]='-') do begin
    Arg := Api.Argv[I];
    if Same(Arg,'-usr') then Users := True
    else if Same(Arg,'-mem') then Memory := True
    else if Same(Arg,'-tty') then Terminal := True
    else if Same(Arg,'-l') then begin Users := True; Memory := True; Terminal := True end
    else if Same(Arg,'-all') then All := True
    else Fail('unknown ps option: ',Arg);
    Inc(I)
  end;
  Count := Api.Service(shTasks,Ord(Users),nil);
  if I=Api.Argc then begin
    for J:=0 to Count-1 do begin
      Api.Service(shTask,J,@Item);
      if All or Item.Mine then Show
    end
  end else while I<Api.Argc do begin
    Id := Api.Service(shInteger,I,nil);
    if Api.Service(shTaskById,Id,@Item)=0 then Fail('unknown task: ',Api.Argv[I]);
    Show;
    Inc(I)
  end
end;
end.

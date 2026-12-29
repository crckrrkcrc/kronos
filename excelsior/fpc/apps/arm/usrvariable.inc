procedure Change(Assigning: Boolean);
var Item: TToolVar;
    I: Integer;
    Local: Boolean;
begin
  if tskArgs.Argc<>1 then StdIO.Fail('usage: set NAME=VALUE or unset NAME');
  Item.Key:=tskArgs.Arg(0);
  Local:=Item.Key^='.';
  if Local then Inc(Item.Key);
  if Assigning then begin
    I:=0;
    while not (Item.Key[I] in [#0,'=']) do Inc(I);
    if Item.Key[I]=#0 then StdIO.Fail('usage: set NAME=VALUE');
    { StartShellArm supplies a writable, private copy of each argument. }
    Item.Key[I]:=#0;
    Item.Data:=@Item.Key[I+1];
    Tasks.PutVar(Item,Local)
  end else Tasks.RemoveVar(Item.Key)
end;

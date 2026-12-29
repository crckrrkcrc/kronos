procedure Change(Assigning: Boolean);
var Item: TToolVar;
    I: Integer;
    Local: Boolean;
begin
  if Api.Argc<>1 then Fail('usage: set NAME=VALUE or unset NAME');
  Item.Key:=Api.Argv[0];
  Local:=Item.Key^='.';
  if Local then Inc(Item.Key);
  if Assigning then begin
    I:=0;
    while not (Item.Key[I] in [#0,'=']) do Inc(I);
    if Item.Key[I]=#0 then Fail('usage: set NAME=VALUE');
    { StartShellArm supplies a writable, private copy of each argument. }
    Item.Key[I]:=#0;
    Item.Data:=@Item.Key[I+1];
    Api.Service(shPutVar,Ord(Local),@Item)
  end else Api.Service(shRemoveVar,0,Item.Key)
end;

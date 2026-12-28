unit MkNode;
{$mode objfpc}{$H+}{$B-}{$J-}
interface
implementation
uses ExArmApi, ExArmCopy, ExArmAdmin;

procedure ArmMain(const Api: TArmApi); cdecl; public name 'ArmMain';
const InvalidMode = 1;
var Mode,Index,Size,Code: Integer;
    Spec: PAnsiChar;

  {$I adminio.inc}
  {$I protection.inc}

begin
  if (Api.WordCount<2) or Api.HasFlag(Api.Context,'-','h') then begin
    Text('  "mknode"  make device node utility program    (c) KRONOS'#10+
         'run'#10+
         '   mknode   path device_name ["pro="pro0 | {pro1}]'#10#10+
         RightsHelp+
         '                                     Leg, 23-Nov-90'#10);
    Exit
  end;
  if Api.ArgumentValue(Api.Context,'pro',Spec,Size) then Mode := AbsoluteMode(Spec)
  else begin
    IncludeBits := 0; ExcludeBits := 0;
    for Index:=2 to Api.WordCount-1 do
      if not RelativeMode(Api.Words[Index],True) then begin
        Text('chmode: illegal specification "'); Text(Api.Words[Index]); Text('"'#10);
        Stop(InvalidMode)
      end;
    Mode := ($888 or IncludeBits) and not ExcludeBits
  end;
  Request.Path := Api.Words[0];
  Request.Name := Api.Words[1];
  Code := Service(amMakeNode,Mode);
  if Code<>0 then begin
    BeginMessage('mknode('); Quoted(Request.Path); Add(','); Quoted(Request.Name); Add('): ');
    Report(Code,True)
  end
end;
end.

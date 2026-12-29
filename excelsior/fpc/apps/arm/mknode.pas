program MkNode;
{$mode objfpc}{$H+}{$B-}{$J-}
uses ExArmCopy, ExArmAdmin, StdIO, tskArgs, BIO, osKernel;

procedure Run;
const InvalidMode = 1;
var Mode,Index,Size,Code: Integer;
    Spec: PAnsiChar;

  {$I adminio.inc}
  {$I protection.inc}

begin
  if (tskArgs.WordCount<2) or tskArgs.HasFlag('-','h') then begin
    Text('  "mknode"  make device node utility program    (c) KRONOS'#10+
         'run'#10+
         '   mknode   path device_name ["pro="pro0 | {pro1}]'#10#10+
         RightsHelp+
         '                                     Leg, 23-Nov-90'#10);
    Exit
  end;
  if tskArgs.ArgumentValue('pro',Spec,Size) then Mode := AbsoluteMode(Spec)
  else begin
    IncludeBits := 0; ExcludeBits := 0;
    for Index:=2 to tskArgs.WordCount-1 do
      if not RelativeMode(tskArgs.WordAt(Index),True) then begin
        Text('chmode: illegal specification "'); Text(tskArgs.WordAt(Index)); Text('"'#10);
        Stop(InvalidMode)
      end;
    Mode := ($888 or IncludeBits) and not ExcludeBits
  end;
  Request.Path := tskArgs.WordAt(0);
  Request.Name := tskArgs.WordAt(1);
  Code := Service(amMakeNode,Mode);
  if Code<>0 then begin
    BeginMessage('mknode('); Quoted(Request.Path); Add(','); Quoted(Request.Name); Add('): ');
    Report(Code,True)
  end
end;

begin
  Run
end.

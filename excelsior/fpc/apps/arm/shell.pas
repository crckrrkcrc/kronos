unit Shell;
{$mode objfpc}{$H+}{$B-}{$J-}
interface
implementation
uses ExArmShell;

procedure ArmMain(const Api: TArmShellApi); cdecl; public name 'ArmMain';
const TooLong: PAnsiChar = 'exshell: command exceeds 4096 bytes'#10;
var Line: array[0..ShellLineLimit-1] of Byte;
    Count,Key: LongInt;
    Overflow: Boolean;

  procedure EraseLast;
  var First: Integer;
  begin
    if Count=0 then Exit;
    First := Count-1;
    while (First>0) and ((Line[First] and $C0)=$80) do Dec(First);
    if (First<Count-1) and (Line[First]<$C0) then First := Count-1;
    Count := First;
    Api.Service(shEcho,3,PAnsiChar(#8' '#8));
  end;

begin
  if Api.Service(shInteractive,0,nil)=0 then
  begin
    while Api.Service(shBatch,0,nil)<>0 do ;
    Exit;
  end;
  repeat
    Api.Service(shPrompt,0,nil);
    Count := 0;
    Overflow := False;
    repeat
      Key := Api.Service(shKey,0,nil);
      case Key of
        -1,10,13: Break;
        8,127: if not Overflow then EraseLast;
        21:
          begin
            while Count>0 do EraseLast;
            Overflow := False;
          end;
        9,32..126,128..255:
          begin
            if Count>=ShellLineLimit then
            begin
              Overflow := True;
              Continue;
            end;
            if Key=9 then Key := 32;
            Line[Count] := Key;
            Api.Service(shEcho,1,@Line[Count]);
            Inc(Count);
          end;
      end;
    until False;
    if Key>=0 then Api.Service(shEcho,1,PAnsiChar(#10));
    if Overflow then
    begin
      if Key<0 then Break;
      Api.Service(shEcho,36,TooLong);
    end
    else if (Key>=0) or (Count>0) then Api.Service(shDispatch,Count,@Line);
  until Key<0;
  Api.Service(shEcho,1,PAnsiChar(#10));
end;
end.

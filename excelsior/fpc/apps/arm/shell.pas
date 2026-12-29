program Shell;
{$mode objfpc}{$H+}{$B-}{$J-}
uses Tasks;

procedure Run;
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
    Tasks.Echo(PAnsiChar(#8' '#8),3);
  end;

begin
  if not Tasks.Interactive then
  begin
    while Tasks.Batch do ;
    Exit;
  end;
  repeat
    Tasks.Prompt;
    Count := 0;
    Overflow := False;
    repeat
      Key := Tasks.Key;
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
            Tasks.Echo(@Line[Count],1);
            Inc(Count);
          end;
      end;
    until False;
    if Key>=0 then Tasks.Echo(PAnsiChar(#10),1);
    if Overflow then
    begin
      if Key<0 then Break;
      Tasks.Echo(TooLong,36);
    end
    else if (Key>=0) or (Count>0) then Tasks.Dispatch(@Line,Count);
  until Key<0;
  Tasks.Echo(PAnsiChar(#10),1);
end;

begin
  Run
end.

unit Ascii;
{$mode objfpc}{$H+}{$B-}{$J-}
interface
implementation
uses ExArmApi, ExArmCopy;

procedure ArmMain(const Api: TArmApi); cdecl; public name 'ArmMain';
const Hex: array[0..15] of AnsiChar = '0123456789ABCDEF';
var Line: array[0..63] of AnsiChar;
    Used,Key: Integer;
    Raw: Boolean;

  procedure Put(C: AnsiChar);
  begin
    Line[Used] := C;
    Inc(Used)
  end;

  procedure Octal(N,Width: Integer);
  begin
    while Width>0 do begin
      Dec(Width);
      Put(Chr(48+((N shr (3*Width)) and 7)))
    end
  end;

  procedure PrintLine;
  begin
    Put(#10);
    Api.Write(Api.Context,@Line,Used);
    Used := 0
  end;

  procedure Table;
  var Row,Column,N: Integer;
  begin
    Api.Write(Api.Context,#10'       ',-1);
    for Column:=0 to 15 do begin Put(' '); Octal(Column,2) end;
    PrintLine;
    for Row:=0 to 15 do begin
      Octal(Row*16,3); Put('c'); Put(':'); Put(' '); Put(' ');
      for Column:=0 to 15 do begin
        N := Row*16+Column;
        Put(' ');
        if (N and 127)<32 then begin
          Put('^');
          Put(Chr(64+(N and 31)+(N and 128)))
        end else begin
          Put(' '); Put(Chr(N))
        end
      end;
      PrintLine
    end
  end;

  procedure Show(N: Integer);
  var Hundreds,Tens: Integer;
  begin
    if (N and 127)<32 then begin
      Put('"'); Put('^'); Put(Chr(64+(N and 31)))
    end else begin
      Put(' '); Put('"'); Put(Chr(N))
    end;
    Put('"'); Put(' '); Put('='); Put(' ');
    Octal(N,3); Put('c'); Put(' '); Put('[');
    Put(Hex[N shr 4]); Put(Hex[N and 15]); Put('h'); Put(',');
    Hundreds := 0;
    while N>=100 do begin Dec(N,100); Inc(Hundreds) end;
    Tens := 0;
    while N>=10 do begin Dec(N,10); Inc(Tens) end;
    Put(Chr(48+Hundreds)); Put(Chr(48+Tens)); Put(Chr(48+N));
    Put(']');
    PrintLine
  end;

begin
  Used := 0;
  if Api.HasFlag(Api.Context,'-','h') then begin
    Api.Write(Api.Context,'usage:'#10'  ascii [-tre]'#10,-1);
    Exit
  end;
  if Api.HasFlag(Api.Context,'-','t') then begin Table; Exit end;
  Raw := Api.HasFlag(Api.Context,'-','r');
  repeat
    Key := Api.CopyOp(Api.Context,cmReadKey,1,nil);
    if (Key<0) or ((Key=3) and not Raw) then Exit;
    Show(Key)
  until Key=3
end;
end.

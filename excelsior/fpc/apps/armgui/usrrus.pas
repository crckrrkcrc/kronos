unit UsrRus;
{$mode objfpc}{$H+}{$B-}{$J-}
interface
implementation
uses ExArmApi, ExArmCopy, ExArmLegacy;

procedure ArmMain(const Api: TArmApi); cdecl; public name 'ArmMain';
var Name: PAnsiChar;
    InBuf: array[0..copyReadChunk-1] of Byte;
    OutBuf: array[0..4095] of Byte;
    Used,Offset,N,I,Column: Integer;
    Windows: Boolean;
    B: Byte;
  {$I usrlegacy.inc}

  procedure Emit(C: Byte);
  begin
    OutBuf[Used]:=C;
    Inc(Used);
    if Used=Length(OutBuf) then begin
      WriteBlock(@OutBuf,Used,Name);
      Used:=0
    end
  end;

begin
  if HelpOnly('usage: rus.pas [-w] FILE  Rewrite tabs/CR or convert Kronos newlines to CRLF (-w).'#10) then Exit;
  if Api.WordCount=0 then CheckIO(copyBadName,'');
  Name:=Api.Words[0];
  Windows:=Api.HasFlag(Api.Context,'-','w');
  Offset:=0; Used:=0; Column:=0;
  repeat
    N:=Block(Name,Offset,@InBuf,Length(InBuf),Name);
    if Offset=0 then CheckIO(Stream(lgCreate,0,PAnsiChar('')),Name);
    for I:=0 to N-1 do begin
      B:=InBuf[I];
      if Windows then begin
        if B=30 then begin Emit(13); Emit(10) end else Emit(B)
      end else case B of
        9: repeat Emit(32); Inc(Column) until Column and 7=0;
        13: ;
      else
        Emit(B);
        if B=10 then Column:=0 else Inc(Column)
      end
    end;
    Inc(Offset,N)
  until N<Length(InBuf);
  WriteBlock(@OutBuf,Used,Name);
  CheckIO(Stream(lgPublish,0,Name),Name)
end;
end.

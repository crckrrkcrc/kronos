unit Patch;
{$mode objfpc}{$H+}{$B-}{$J-}
interface
implementation
uses ExArmApi, ExArmPatch, ExArmClock, ExArmCopy;

procedure ArmMain(const Api: TArmApi); cdecl; public name 'ArmMain';
const
  Digits: array[0..15] of AnsiChar = '0123456789ABCDEF';
  Up = 128;
  Down = 129;
var
  Path: PAnsiChar;
  Bytes,Words,PageStart,Address: Integer;
  Page: array[0..patchChunk div 4-1] of Cardinal;
  Request: TPatchRequest;
  Dirty,Terminal: Boolean;
  Direction: AnsiChar;

  procedure Text(S: PAnsiChar);
  begin
    Api.Write(Api.Context,S,-1)
  end;

  procedure Help;
  begin
    Text('XD files only. The original -mem mode is unavailable.'#10);
    Text(#10' patch [options] [file_name]'#10+
         '       options:'#10+
         '  -w   enable write corrected file'#10#10+
         '       in command mode:'#10+
         '  0..9,A..F change word contence'#10+
         '  /         dereference word'#10+
         '  W         write & quit'#10+
         '  Q,ESC     quit'#10+
         '  LF,DOWN   increment adr'#10+
         '  CR,UP     decrement adr'#10)
  end;

  procedure Check(Code: Integer; Operation: PAnsiChar);
  var Prefix: array[0..8191] of AnsiChar;
      Error: TCopyRequest;
      Used: Integer;

    procedure Append(S: PAnsiChar);
    begin
      while (S^<>#0) and (Used<High(Prefix)) do begin
        Prefix[Used] := S^;
        Inc(S); Inc(Used)
      end
    end;

  begin
    if Code=0 then Exit;
    Used := 0;
    Append(Operation); Append('("'); Append(Path);
    if Operation^='s' then Append('",0,0): ') else Append('"): ');
    Prefix[Used] := #0;
    Error.Source := @Prefix;
    Error.Target := '';
    Api.CopyOp(Api.Context,cmFileError,Code,@Error);
    Api.CopyOp(Api.Context,cmStop,Code,nil)
  end;

  function Key: Integer;
  begin
    Api.CopyOp(Api.Context,cmFlush,0,nil);
    Result := Api.ClockOp(Api.Context,clkReadKey,1,nil);
    if Result<0 then Exit(27);
    if Result in [97..122] then Dec(Result,32)
  end;

  function Confirm: Boolean;
  var C: Integer;
      Reply: AnsiChar;
  begin
    Text('You don''t use flag -w ; Are you realy sure?');
    repeat
      Api.CopyOp(Api.Context,cmFlush,0,nil);
      C := Api.ClockOp(Api.Context,clkReadKey,1,nil);
      if C<0 then Exit(False)
    until C in [Ord('y'),Ord('Y'),Ord('n'),Ord('N')];
    Reply := AnsiChar(C);
    Api.Write(Api.Context,@Reply,1);
    Text(#10);
    Result := C in [Ord('y'),Ord('Y')]
  end;

  { Page switches update only the private BIO buffer. W commits it once,
    Q and cancellation leave the original inode intact. }
  procedure Flush;
  begin
    if Dirty then Check(Api.PatchOp(Api.Context,pmWrite,PageStart,@Request),'write');
    Dirty := False
  end;

  procedure LoadPage;
  var Offset: Integer;
  begin
    Offset := Address*4 and not (patchChunk-1);
    if PageStart=Offset then Exit;
    Flush;
    PageStart := Offset;
    Request.Data := @Page;
    Request.Count := Bytes-Offset;
    if Request.Count>patchChunk then Request.Count := patchChunk;
    { Show a zero-padded tail, but write only the original bytes. }
    Page[High(Page)] := 0;
    Page[(Request.Count-1) shr 2] := 0;
    if Request.Count>0 then Check(Api.PatchOp(Api.Context,pmRead,Offset,@Request),'read')
  end;

  procedure Show(Prefix: AnsiChar; Old,New: Cardinal; Width: Integer);
  var Line: array[0..39] of AnsiChar;
      Used: Integer;

    procedure Hex(Value: Cardinal; N: Integer);
    begin
      while N>0 do begin
        Dec(N);
        Line[Used] := Digits[(Value shr (4*N)) and 15];
        Inc(Used)
      end
    end;

  begin
    Line[0] := Prefix;
    Line[1] := Direction;
    Used := 2;
    Hex(Address,8);
    Line[Used] := '='; Inc(Used);
    Hex(Old,8);
    Line[Used] := ' '; Inc(Used);
    Hex(New,Width);
    Api.Write(Api.Context,@Line,Used);
    if (Prefix=#13) and Terminal then Text(#27'[0K')
  end;

  function Edit: Boolean;
  var Position,Index,C,I: Integer;
      Current,Next: Cardinal;
      Display: array[0..4] of AnsiChar;
  begin
    Address := 0;
    Direction := ' ';
    repeat
      if Address>=Words then Address := Words-1;
      LoadPage;
      Index := Address and High(Page);
      Current := Page[Index];
      Next := 0;
      Position := 0;
      Show(#10,Current,0,0);
      repeat
        C := Key;
        case C of
          48..57,65..70: if Position<8 then begin
            if C>=65 then Dec(C,7);
            Next := (Next shl 4)+Cardinal(C-48);
            Inc(Position)
          end;
          34,39: begin
            Display[0] := ' ';
            for I:=1 to 4 do begin
              if Current and 127>=32 then Display[I] := AnsiChar(Byte(Current))
              else Display[I] := '?';
              Current := Current shr 8
            end;
            Api.Write(Api.Context,@Display,5);
            Inc(Address); Direction := ' '; Break
          end;
          8: if Position>0 then begin Dec(Position); Next := Next shr 4 end;
          Down,10,Up,13: begin
            if Position>0 then begin Page[Index] := Next; Dirty := True end;
            if C in [Down,10] then begin Inc(Address); Direction := ' '; Break end;
            if Address>0 then begin Dec(Address); Direction := '-'; Break end
          end;
          47: begin
            if Position=0 then Next := Current;
            Text('/');
            if (Next and $7FFFFFFF)<=Cardinal(Words) then begin
              Address := Next and $7FFFFFFF;
              Direction := ' '; Break
            end
          end;
          27,81,87: begin Text(#10); Exit(C=Ord('W')) end;
          72: Help
        end;
        Show(#13,Current,Next,Position)
      until False
    until False
  end;

begin
  if Api.HasFlag(Api.Context,'-','m') and Api.HasFlag(Api.Context,'-','e') then
    Api.Fail(Api.Context,'patch: only XD files are supported',nil);
  if Api.HasFlag(Api.Context,'-','h') or (Api.WordCount=0) or (Api.Words[0]^=#0) then begin
    Help;
    Exit
  end;
  Path := Api.Words[0];
  Check(Api.PatchOp(Api.Context,pmOpen,pmModify,Path),'lookup');
  Bytes := Api.PatchOp(Api.Context,pmSize,0,nil);
  if Bytes=0 then begin
    Text('no memory'#10);
    Api.CopyOp(Api.Context,cmStop,1,nil)
  end;
  Words := (Bytes+3) shr 2;
  PageStart := -1;
  Dirty := False;
  Terminal := Api.ClockOp(Api.Context,clkIsTty,0,nil)<>0;
  if Edit and (Api.HasFlag(Api.Context,'-','w') or Confirm) then begin
    Flush;
    Check(Api.PatchOp(Api.Context,pmClose,0,nil),'close')
  end
end;
end.

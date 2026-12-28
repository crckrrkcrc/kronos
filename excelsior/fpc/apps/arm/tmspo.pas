unit Tmspo;
{$mode objfpc}{$H+}{$B-}{$J-}
interface
implementation
uses ExArmApi, ExArmClock, ExArmPatch, ExArmCopy;

procedure ArmMain(const Api: TArmApi); cdecl; public name 'ArmMain';
const
  SaveInterval = 180; { seconds, matching tmspo.m despite its help text }
var
  Request: TPatchRequest;
  Path: PAnsiChar;
  Stamp,Last,Status: LongInt;

  function FileOp(Op,Mode: Integer; Buffer: Pointer): Integer;
  begin
    Result := Api.PatchOp(Api.Context,Op,Mode,Buffer)
  end;

  procedure Check(Code: Integer; Step: PAnsiChar);
  var R: TCopyRequest;
  begin
    if Code=0 then Exit;
    R.Source := Step; R.Target := '';
    Api.CopyOp(Api.Context,cmFileError,Code,@R);
    Api.CopyOp(Api.Context,cmStop,Code,nil)
  end;

  function Now: LongInt;
  begin
    Result := Api.ClockOp(Api.Context,clkTime,0,nil)
  end;

  procedure Save;
  begin
    Stamp := Now;
    Check(FileOp(pmWrite,0,@Request),'tmspo.write(): ')
  end;

begin
  if (Api.WordCount=0) or Api.HasFlag(Api.Context,'-','h') then begin
    Api.Write(Api.Context,'  "tmspo" time spooler utility program    (c) KRONOS'#10+
              'usage:'#10'   tmspo filename '#10+
              ' read time from specified file being started'#10+
              ' and save current time to it every 180 seconds',-1);
    Exit
  end;
  { Check before creating the spool. clkSetTime rechecks the caller. }
  Check(Api.ClockOp(Api.Context,clkCanSet,0,nil),'tmspo.set_time(): ');
  Path := Api.Words[0];
  Request.Data := @Stamp;
  Request.Count := SizeOf(Stamp);
  Status := FileOp(pmOpen,pmReadWrite,Path);
  if Status=copyMissing then begin
    Check(FileOp(pmOpen,pmNewClock,Path),'tmspo.create(): ');
    Save
  end else Check(Status,'tmspo.open(): ');
  Check(FileOp(pmRead,0,@Request),'tmspo.read(): ');
  Check(FileOp(pmClose,0,nil),'tmspo.close(): ');
  Check(Api.ClockOp(Api.Context,clkSetTime,Stamp,nil),'tmspo.set_time(): ');
  Api.ClockOp(Api.Context,clkDetach,0,nil);
  repeat
    Last := Now;
    repeat
      Api.ClockOp(Api.Context,clkDelayMs,10000,nil)
    until Int32(Cardinal(Now)-Cardinal(Last))>=SaveInterval;
    if FileOp(pmOpen,pmWriteOnly,Path)=0 then begin
      Save;
      Check(FileOp(pmClose,0,nil),'tmspo.close(): ')
    end
  until False
end;
end.

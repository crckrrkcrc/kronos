program TestValues;
{$mode objfpc}{$H+}{$modeswitch nestedprocvars}
uses SysUtils, ExValues, ExProgramValueProbe, ExProgramtt;

type
  TProbe = class(TImports)
    Checks: Integer;
    FinishProc: TBody;
    procedure Require(const Names: array of string); override;
    function Lookup(const Name: string): ICell; override;
    function NewValue(const Name: string): ICell; override;
    function Call(const Name: string; const Args: array of ICell): ICell; override;
  end;

procedure TProbe.Require(const Names: array of string);
begin
  if (Length(Names)<>5) or (Names[0]<>'Probe.check') or (Names[1]<>'Probe.finish') or
     (Names[2]<>'Probe.source') or (Names[3]<>'Probe.visit') or (Names[4]<>'tskEnv.final') then
    raise Exception.Create('Wrong dependency list');
end;

function TProbe.Lookup(const Name: string): ICell;
begin
  if Name='Probe.finish' then Exit(Callback(FinishProc));
  if Name<>'Probe.source' then raise EMxFault.Create(Name);
  Result := Num(7);
end;

function TProbe.NewValue(const Name: string): ICell;
begin
  Result := nil;
  raise EMxFault.Create(Name);
end;

function TProbe.Call(const Name: string; const Args: array of ICell): ICell;
begin
  if Name='tskEnv.final' then begin RegisterFinal(Args[0]); Exit(nil) end;
  if Name='Probe.visit' then Exit(Args[0].V.Invoke([Args[1]]));
  if Name<>'Probe.check' then raise EMxFault.Create(Name);
  Inc(Checks);
  if not Args[0].V.Truth then raise Exception.CreateFmt('Failed check %d',[Checks]);
  Result := nil;
end;

procedure RunTests;
var H: TProbe;
var Finished: Boolean;

function Finish(const Args: array of ICell): ICell;
begin
  CheckCount(Args,0);
  Finished := True;
  Result := nil;
end;

begin
  if ExProgramtt.Run(nil)<>0 then Halt(2);
  try
    ExProgramValueProbe.Run(nil);
    Halt(3);
  except
    on EMxFault do ;
  end;
  H := TProbe.Create;
  Finished := False;
  H.FinishProc := @Finish;
  try
    if (ExProgramValueProbe.Run(H)<>7) or (H.Checks<>10) or not Finished then Halt(4);
    WriteLn('Generated program, imports, callbacks, bounds, sets and HALT OK');
  finally
    H.Free;
  end;
end;

begin
  RunTests;
end.

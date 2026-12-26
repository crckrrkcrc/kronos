unit ExLowLevel;
{$mode objfpc}
interface
uses SysUtils, ExKronos, ExMemory;

{ lowLevel.m targets Kronos 2. XD1 carries the lowlevel7.m build,
  whose CPU and model come from SYS 0 and SYS 2 of the VM. }
const CPU = 2;
      CPU_Model = 2;
      CPU_Vers = 0;
      VMCPU = 7;
      VMModel = 2;
      VMVers = 2;

type
  EExQuit = class(Exception);
  TLowLevel = class(TExMemory)
    procedure Move(Dest,Source: TExAddress; Words: TExInteger);
    procedure _Fill(A: TExAddress; Words: TExInteger; Value: TExWord);
    procedure _Zero(A: TExAddress; Words: TExInteger);
  end;

procedure Fill(var Area: array of TExWord; Value: TExWord);
procedure Zero(var Area: array of TExWord);
procedure ForwardBytes(var Area: array of LongInt; Dest, Source, Count: Integer);
procedure Quit;

implementation

procedure ForwardBytes(var Area: array of LongInt; Dest, Source, Count: Integer);
var Bytes: PByte;
    I: Integer;
begin
  if Count<=0 then Exit;
  if (Dest<0) or (Source<0) or
     (Int64(Dest)+Count>Int64(Length(Area))*4) or
     (Int64(Source)+Count>Int64(Length(Area))*4) then
    raise ERangeError.Create('cmove range');
  Bytes := PByte(@Area[0]);
  { Forward propagation on overlap is part of the lowLevel contract. }
  for I := 0 to Count-1 do Bytes[Dest+I] := Bytes[Source+I];
end;

procedure TLowLevel.Move(Dest,Source: TExAddress; Words: TExInteger);
begin
  MoveWords(Dest,Source,Words);
end;

procedure TLowLevel._Fill(A: TExAddress; Words: TExInteger; Value: TExWord);
begin
  FillWords(A,Words,Value);
end;

procedure TLowLevel._Zero(A: TExAddress; Words: TExInteger);
begin
  ZeroWords(A,Words);
end;

procedure Fill(var Area: array of TExWord; Value: TExWord);
var I: Integer;
begin
  for I := 0 to High(Area) do Area[I] := Value;
end;

procedure Zero(var Area: array of TExWord);
begin
  Fill(Area,0);
end;

procedure Quit;
begin
  raise EExQuit.Create('lowLevel.QUIT');
end;
end.

program TestUserBasic;
{$mode objfpc}{$H+}{$C+}
uses SysUtils, ExCodeTypes, ExLibInit, ExUserDirect, ExASCII, ExAot32_ASCII,
     ExAot49_deBug, ExAot261_def31dg, ExAot460_def31dg;

type
  EUserTrap = class(Exception);
  TRun = procedure(var PC: Integer; const D: TDirectContext);
var
  Image: TCodeModule;
  D: TDirectContext;
  Stack: array[0..3] of Integer;
  SP,Returned,Checked: Integer;

function EntryPC(N: Integer): Integer;
begin Result := PLongInt(@Image.Data[64+4*Image.Pool])[N] end;

procedure Trap(Code: Integer); cdecl;
begin raise EUserTrap.CreateFmt('user trap %d',[Code]) end;

function Check(Address: Int64): Integer; cdecl;
begin
  Inc(Checked);
  if (Address<=0) or (Address>=D.Limit) then Trap(2);
  Result := Address;
end;

procedure Push(V: Integer); cdecl;
begin
  Stack[SP] := V;
  Inc(SP);
end;

function Pop: Integer; cdecl;
begin
  Dec(SP);
  Result := Stack[SP];
end;

procedure ReturnFrame; cdecl;
begin Inc(Returned) end;

procedure Call(Run: TRun; PC: Integer; const Args: array of Integer; Error: Integer=-1);
var I: Integer;
begin
  SP := 0;
  Checked := 0;
  Returned := 0;
  for I := 0 to High(Args) do Push(Args[I]);
  try
    Run(PC,D);
    Assert((Error=-1) and (Returned=1));
  except
    on E: EUserTrap do
      Assert((Error>=0) and (E.Message='user trap '+IntToStr(Error)) and (Returned=0),E.Message);
  end;
end;

procedure Initialize(Run: TRun);
begin
  Assert(not Image.NativeBody);
  D.Frame := 0;
  Call(Run,EntryPC(0),[]);
  Assert((SP=1) and (Pop=0));
  D.Frame := 10;
end;

procedure CheckASCII;
var I: Integer; C: AnsiChar;
begin
  Init32(Image);
  Initialize(@Run32);
  for I := 0 to 255 do begin
    C := Chr(I);
    Call(@Run32,EntryPC(1),[I]);
    Assert((SP=1) and (Pop=ExASCII.Kind(C)));
    Call(@Run32,EntryPC(2),[I]);
    Assert((SP=1) and (Pop=Ord(ExASCII.Small(C))));
    Call(@Run32,EntryPC(3),[I]);
    Assert((SP=1) and (Pop=Ord(ExASCII.Capital(C))));
  end;
  Call(@Run32,EntryPC(1),[-1],2);
  Call(@Run32,EntryPC(3),[256],2);
  Call(@Run32,-1,[],1);
end;

procedure CheckDebug;
var PC: Integer;
begin
  Init49(Image);
  Initialize(@Run49);
  PC := EntryPC(1);
  Call(@Run49,PC,[1,-1,0,-1]);
  Assert((SP=0) and (Checked=0));
  Call(@Run49,PC,[D.Limit-1,3,High(Integer),High(Integer)]);
  Assert((SP=0) and (Checked=0));
  Call(@Run49,PC,[0,3,0,-1],2);
  Call(@Run49,PC,[D.Limit-1,4,0,-1],2);
  Call(@Run49,PC,[D.Limit,0,0,-1],2);
  Call(@Run49,-1,[],1);
end;

procedure CheckDefinition(Run: TRun; Target: Integer);
begin
  Assert((Image.Procs=1) and (Length(Image.Imports)=1) and (Image.Imports[0].Target=Target));
  Initialize(Run);
  Call(Run,EntryPC(0)+1,[],1);
end;

begin
  D.Limit := 64;
  D.Argument := @Pop;
  D.ResultWord := @Push;
  D.SlowCheck := @Check;
  D.ReturnFrame := @ReturnFrame;
  D.Trap := @Trap;
  CheckASCII;
  CheckDebug;
  Init261(Image);
  CheckDefinition(@Run261,258);
  Init460(Image);
  CheckDefinition(@Run460,457);
  WriteLn('ASCII 768 results, deBug bounds and both def31dg imports OK');
end.

program TestKTV;
{$mode objfpc}{$H+}{$modeswitch nestedprocvars}
uses SysUtils, ExCodeTypes, ExCodeFormat, ExDirectApi, ExAot117_KTV480, ExAot118_KTVcm;

const Screen=128;
var D: TDirectContext;
    Image: TCodeModule;
    Mem: array[0..255] of LongInt;
    Frame,PC,Src,Dest,Count,Calls,I: Integer;
    Args: array[0..2] of Integer;
    N: Integer;
    Returned: Boolean;

procedure Check(OK: Boolean; const Msg: string);
begin if not OK then raise Exception.Create(Msg) end;

function Address(V: Int64): Integer;
begin Check((V>=0) and (V<=High(Mem)),'address'); Result:=V end;

function Global(Index: Integer): Integer;
begin Result:=Address(Index) end;

function Reserve(Size: Integer): Integer;
begin Check(Size=3,'insch locals'); Result:=Frame+4 end;

function Argument: Integer;
begin Result:=2 end;

procedure Push(V: Integer);
begin Args[N]:=V; Inc(N) end;

procedure CopyWords(A,B,C: Integer);
begin
  Check((A=Dest) and (B=Src) and (C=Count),'croll arguments');
  Move(Mem[B],Mem[A],C*SizeOf(LongInt));
  Inc(Calls);
end;

procedure Enter(Number,Base: Integer);
begin
  Check((Number=17) and (Base=Frame) and (N=3),'insch call to fill');
  Check((Args[0]=Src) and (Args[1]=32) and (Args[2]=2),'fill arguments');
  FillDWord(Mem[Args[0]],Args[2],Args[1]);
end;

procedure ReturnFrame;
begin Returned:=True end;

procedure Step(Target: Integer);
begin Check(Target>0,'branch') end;

procedure StopAfterPlane(Target: Integer);
begin
  Check(Target=3071,'unexpected KTV480 branch');
  raise EAbort.Create('plane copied');
end;

begin
  Frame:=48;
  D.Frame:=@Frame; D.Words:=@Mem[0]; D.Check:=@Address;
  D.Global:=@Global; D.Reserve:=@Reserve; D.Argument:=@Argument;
  D.ResultWord:=@Push; D.Enter:=@Enter; D.Step:=@Step;
  D.ReturnFrame:=@ReturnFrame; D.CopyWords:=@CopyWords;

  { KTVcm.insch inserts two blanks at column 3 in a ten-column row. }
  Init118(Image);
  PC:=WordAt(Image.Data,16+Image.Pool+15);
  Mem[13]:=Screen; Mem[7]:=3; Mem[11]:=10; Mem[27]:=32;
  for I:=0 to 10 do Mem[Screen+I]:=100+I;
  Src:=Screen+3; Dest:=Src+2; Count:=5;
  Run118(PC,D);
  Check((Calls=1) and (N=3),'insch copy and fill');
  Run118(PC,D);
  Check(Returned,'insch return');
  for I:=0 to 2 do Check(Mem[Screen+I]=100+I,'prefix');
  Check((Mem[Src]=32) and (Mem[Src+1]=32),'blanks');
  for I:=0 to 4 do Check(Mem[Dest+I]=103+I,'shifted characters');
  Check(Mem[Screen+10]=110,'next row');

  { Enter the KTV480.insln plane loop with two overlapping scan lines.
    Stop before the driver accesses hardware globals. }
  for I:=0 to 48 do Mem[Screen+I]:=I;
  Src:=Screen; Dest:=Screen+16; Count:=32;
  Mem[Frame+5]:=Dest; Mem[Frame+6]:=Src;
  Mem[Frame+10]:=2; Mem[Frame+11]:=0;
  PC:=3044; D.Step:=@StopAfterPlane;
  try Run117(PC,D) except on EAbort do ; end;
  Check((Calls=2) and (Mem[Frame+11]=1),'plane count');
  for I:=0 to 31 do Check(Mem[Dest+I]=I,'shifted scan lines');
  Check(Mem[Screen+48]=48,'plane boundary');
  WriteLn('KTVcm character insertion and KTV480 scan line copy OK');
end.

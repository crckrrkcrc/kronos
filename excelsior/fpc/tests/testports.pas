program TestPorts;
{$mode objfpc}{$H+}{$codepage utf8}
uses SysUtils, ExExMem, ExExMacro, ExRealMath, ExExTex, ExKrest7, ExAbcDefs, ExAbcBuf, ExInCmd, ExPointsHeap, ExModel, ExCdsHash,
     ExGenLib, ExBrd, ExGph, ExBmp, ExTm, ExVs;

procedure Check(B: Boolean; const Msg: string);
begin
  if not B then raise Exception.Create(Msg);
end;

var Trace: RawByteString;

function Show(const S: RawByteString): Boolean;
begin
  Trace := Trace+S;
  Result := S='b';
end;

procedure Explain(Error: Integer; var S: UTF8String);
begin
  S := IntToStr(Error);
end;

procedure Dictionary;
var B: TBuffer;
    S: RawByteString;
    Msg: UTF8String;
begin
  B := TBuffer.Create;
  try
    Check(B.PutString('')=0,'empty key');
    for S in ['c','a','b','a','d'] do Check(B.PutString(S)=1,'insert');
    B.ShowBuffer(@Show);
    Check(Trace='ab','sorted callback and early return');
    Trace := '';
    while B.GetString(S)=1 do Trace := Trace+S;
    Check((Trace='abcd') and (B.GetString(S)=EmptyBuf),'delete minimum');
    B.PutString('word'#0'ignored');
    Check((B.GetString(S)=1) and (S='word'),'terminator');
    B.PutString(StringOfChar('a',81));
    Check((B.GetString(S)=1) and (Length(S)=79),'word length');
    B.PutString('cleanup');
  finally
    B.Free;
  end;
  Msg := 'abc ';
  VisError(EmptyBuf,Msg,@Explain);
  Check(Msg=UTF8String('abc Буффер пуст'),'dictionary message');
  VisError(-7,Msg,@Explain);
  Check(Msg='-7','external error');
end;

procedure MachineCode;
var C: TCodeBuffer;
begin
  C := TCodeBuffer.Create;
  try
    Check((Ord(c_g)=15) and (md_reg=192) and (nop=$90),'inCmd.d');
    C.B(nop);
    Check((C.New_Code(4094)=1) and (Length(C.Code)=4096),'reserve');
    C.W($abcd);
    Check((C.Code[0]=nop) and (C.Code[4095]=$cd) and (C.Code[4096]=$ab)
          and (Length(C.Code)=8192),'little endian boundary');
    C.B(-1);
    Check((C.New_Code(9000)=4098) and (C.Code[4097]=255) and
          (C.Cnt=13098) and (Length(C.Code)=21288),'large reserve');
  finally
    C.Free;
  end;
end;

procedure Pools;
var Pool: TPointPool;
    A: array[0..501] of PPoint;
    I: Integer;
    Last: PPoint;
begin
  Pool := TPointPool.Create;
  try
    for I := 0 to High(A) do
    begin
      Pool.Allocate(A[I]);
      A[I]^.Id := I;
    end;
    Last := A[501];
    for I := 0 to High(A) do
    begin
      Check(A[I]^.Id=I,'point alias');
      Pool.Deallocate(A[I]);
      Check(A[I]=nil,'release');
    end;
    for I := 0 to 500 do Pool.Allocate(A[I]);
    Check(A[500]=Last,'overflow stack');
  finally
    Pool.Free;
  end;
end;

procedure Index;
var H: TModelIndex;
    A: array[0..742] of TModel;
    I: Integer;
begin
  H := TModelIndex.Create;
  FillChar(A,SizeOf(A),0);
  try
    H.Init(0);
    for I := 0 to High(A) do
    begin
      A[I] := TModel.Create;
      A[I].Name := IntToStr(I div 2);
      if Odd(I) then A[I].Tag := chip;
      if I < 742 then H.Insert(A[I]);
    end;
    for I := 0 to 741 do
      Check(H.LookUp(A[I].Name,A[I].Tag)=A[I],'hash collision');
    try
      H.Insert(A[742]);
      Halt(2);
    except
      on EModel do ;
    end;
    H.Init(1);
    Check(H.LookUp('0',chip)=nil,'reset');
    H.Insert(A[0]);
    A[1].Tag := A[0].Tag;
    H.Insert(A[1]);
    Check(H.LookUp('0',signal)=A[1],'replacement');
  finally
    H.Free;
    for I := 0 to High(A) do A[I].Free;
  end;
end;

procedure Packages;
var Board: TBoard;
    P: TPackage;
    I,N: Integer;
begin
  Board := LibraryBoard;
  Check((Board.Name='lib') and (Length(Board.Packages)=7),'DIP library');
  for P in Board.Packages do
  begin
    N := Length(P.Pins);
    Check((P.Name='DIP'+IntToStr(N)) and (P.X=(N div 2-1)*96),'DIP size');
    for I := 0 to N div 2-1 do
      Check((P.Pins[I].X=I*96) and (P.Pins[N-I-1].X=I*96) and
            (P.Pins[I].Y=0) and (P.Pins[N-I-1].Y=P.Y) and
            (P.Pins[I].Tool=4) and (P.Pins[I].CU=nil),'DIP pins');
  end;
end;

type
  TTestGph = class(TGphIO)
    procedure Print(const Text: string); override;
    function ReadModel(const Name: string): TModel; override;
    function NewChip(const Name: string): TModel; override;
    procedure WriteModel(M: TModel); override;
    procedure ReadGPH(M: TModel; const Path: string); override;
    procedure WriteGPH(const Path: string; M: TModel); override;
    procedure View(const Path: string); override;
    procedure Save(const Name: string); override;
    procedure Restore(const Name: string); override;
    procedure ReadString(const Prompt: string; var S: string); override;
  end;
  TTestBrd = class(TBrdIO)
    procedure Print(const Text: string); override;
    function ReadModel(const Name: string): TModel; override;
    function NewChip(const Name: string): TModel; override;
    procedure WriteModel(M: TModel); override;
    procedure ReadBRD(M: TModel); override;
    procedure WriteBRD(M: TModel); override;
  end;
  TTestBmp = class(TBmpIO)
    procedure Print(const Text: string); override;
    function ReadModel(const Name: string): TModel; override;
    procedure PrintWindow(const Name: string); override;
    procedure PrintPins(M: TModel; Scale: Integer); override;
    procedure PrintChips(M: TModel; Scale: Integer); override;
    procedure Draw(M: TModel; Scale: Integer; const Mask: string); override;
  end;
  TTestTm = class(TEmulator)
    procedure Print(const Text: string); override;
    function ReadModel(const Name: string): TModel; override;
    procedure CalculateState(M: TModel); override;
    procedure Emulate(M: TModel); override;
  end;
  TTestVs = class(TViewer)
    procedure Print(const Text: string); override;
    function ReadModel(const Name: string): TModel; override;
    function AskStr(const Prompt: string): string; override;
    procedure VisObject(M: TModel); override;
  end;

var Model,Child: TModel;

function ReadTest(const Name: string): TModel;
begin
  if Name='bad' then raise EModel.Create('invalid');
  Trace := Trace+'read '+Name+' ';
  Result := Model;
end;

procedure TTestGph.Print(const Text: string);
begin Trace := Trace+Text end;
function TTestGph.ReadModel(const Name: string): TModel;
begin Result := ReadTest(Name) end;
function TTestGph.NewChip(const Name: string): TModel;
begin Trace := Trace+'new '; Result := Model end;
procedure TTestGph.WriteModel(M: TModel);
begin Trace := Trace+'write ' end;
procedure TTestGph.ReadGPH(M: TModel; const Path: string);
begin Trace := Trace+Path+' ' end;
procedure TTestGph.WriteGPH(const Path: string; M: TModel);
begin Trace := Trace+Path end;
procedure TTestGph.View(const Path: string);
begin Trace := Trace+'view '+Path end;
procedure TTestGph.Save(const Name: string);
begin Trace := Trace+'save '+Name end;
procedure TTestGph.Restore(const Name: string);
begin Trace := Trace+'restore '+Name+' ' end;
procedure TTestGph.ReadString(const Prompt: string; var S: string);
begin S := 'tech' end;

procedure TTestBrd.Print(const Text: string);
begin Trace := Trace+Text end;
function TTestBrd.ReadModel(const Name: string): TModel;
begin Result := ReadTest(Name) end;
function TTestBrd.NewChip(const Name: string): TModel;
begin Trace := Trace+'new '; Result := Model end;
procedure TTestBrd.WriteModel(M: TModel);
begin Trace := Trace+'save' end;
procedure TTestBrd.ReadBRD(M: TModel);
begin Trace := Trace+'import ' end;
procedure TTestBrd.WriteBRD(M: TModel);
begin Trace := Trace+'export' end;

procedure TTestBmp.Print(const Text: string);
begin Trace := Trace+Text end;
function TTestBmp.ReadModel(const Name: string): TModel;
begin Result := ReadTest(Name) end;
procedure TTestBmp.PrintWindow(const Name: string);
begin Trace := Trace+'window '+Name end;
procedure TTestBmp.PrintPins(M: TModel; Scale: Integer);
begin Trace := Trace+'pins' end;
procedure TTestBmp.PrintChips(M: TModel; Scale: Integer);
begin Trace := Trace+'chips' end;
procedure TTestBmp.Draw(M: TModel; Scale: Integer; const Mask: string);
begin Trace := Trace+IntToStr(Scale)+Mask end;

procedure TTestTm.Print(const Text: string);
begin Trace := Trace+Text end;
function TTestTm.ReadModel(const Name: string): TModel;
begin Result := ReadTest(Name) end;
procedure TTestTm.CalculateState(M: TModel);
begin Trace := Trace+'calculate ' end;
procedure TTestTm.Emulate(M: TModel);
begin Trace := Trace+'emulate' end;

procedure TTestVs.Print(const Text: string);
begin Trace := Trace+Text end;
function TTestVs.ReadModel(const Name: string): TModel;
begin Result := ReadTest(Name) end;
function TTestVs.AskStr(const Prompt: string): string;
begin Trace := Trace+Prompt; Result := 'A' end;
procedure TTestVs.VisObject(M: TModel);
begin Trace := Trace+M.Name end;

procedure Commands;
var G: TTestGph;
    B: TTestBrd;
    P: TTestBmp;
    T: TTestTm;
    V: TTestVs;
  procedure Expect(const S: string);
  begin
    Check(Trace=S,'unexpected trace '+Trace);
    Trace := '';
  end;
begin
  G := TTestGph.Create;
  B := TTestBrd.Create;
  P := TTestBmp.Create;
  T := TTestTm.Create;
  V := TTestVs.Create;
  Model := TModel.Create;
  Child := TModel.Create;
  try
    Trace := '';
    Model.Name := 'A';
    Child.Name := 'B';
    SetLength(Model.All,1);
    Model.All[0] := Child;
    ExGph.Run(G,['A','-rt']); Expect('new A.gph write save A');
    ExGph.Run(G,['-wt','A']); Expect(#10'restore tech read A A.gph');
    ExGph.Run(G,['A','-v']); Expect('view A.gph');
    ExBrd.Run(B,['A','-r'],cds); Expect('new ');
    ExBrd.Run(B,['A','-r'],ped); Expect('new import save');
    ExBrd.Run(B,['A','-w'],ped); Expect('read A export');
    ExBmp.Run(P,['-h']);
    Check(Pos(UTF8String('печать'),Trace)>0,'UTF-8 help');
    Trace := '';
    ExBmp.Run(P,['A']); Expect('read A 4*');
    ExBmp.Run(P,['A','net']); Expect('read A 4net');
    ExBmp.Run(P,['A','-pd']); Expect('window A');
    ExBmp.Run(P,['A','-c']); Expect('read A pins');
    ExBmp.Run(P,['A','-d']); Expect('read A chips');
    ExTm.Run(T,['bad']); Expect('invalid'#10);
    ExTm.Run(T,['A']); Expect('read A calculate emulate');
    ExVs.Run(V); Expect('File name: '#10'read A AB');
  finally
    Child.Free;
    Model.Free;
    V.Free;
    T.Free;
    P.Free;
    B.Free;
    G.Free;
  end;
end;

procedure TestRealMath;
var A,B: Single;
  procedure Near(X,Y: Single);
  begin Check(Abs(X-Y)<1e-5,Format('realMath %g expected %g',[X,Y])) end;
begin
  Ext(A,B,[-4.0,-1.0,-8.0]);
  Check((A=-8) and (B=-1),'negative extrema');
  Ext(A,B,[]);
  Check((A>1e38) and (B< -1e38),'empty extrema');
  Near(Min(3,4),3);
  Near(Max(3,4),4);
  Check((ExRealMath.Round(-2.5)=-3) and (ExRealMath.Round(2.5)=3),'round halves');
  Near(RTod(DTor(45)),45);
  Near(ExRealMath.Sqrt(9),3);
  Near(ExRealMath.Sin(pi2),1);
  Near(ExRealMath.Cos(pi2),0);
  Near(Tg(pi4),1);
  Near(Ctg(pi4),1);
  Near(ArcTg(1),pi4);
  Near(ArcSin(-1),-pi2);
  Near(ArcCos(-1),ExRealMath.pi);
  Near(Exp2(-3),0.125);
  Near(Exp2(-127),0);
  Near(ExRealMath.Exp(1),e);
  Near(ExRealMath.Ln(e),1);
  Near(Lg(100),2);
  Near(Log(8,2),3);
  Near(Pow(3,2),9);
  Near(Pow(-2,2),0);
  Near(Pow(0,0),1);
  try
    ExRealMath.Sqrt(-1);
    Check(False,'sqrt domain');
  except on EInvalidOp do ; end;
end;

procedure TestText;
var Lines: TExLines;
    S: RawByteString;
    L,C: Integer;
begin
  S := '   a  b   ';
  Centre(S,2,9);
  Check(S='    a  b','centre');
  Centre(S,0,1);
  Check(S='    a  b','too narrow');
  Lines := TExLines.Create('before','  a b c long','hy-','phen','after');
  L := 3;
  C := 8;
  Form(Lines,1,1,0,L,C);
  Check((L=3) and (C=6) and (Length(Lines)=5) and (Lines[0]='before') and
        (Lines[1]=' a   b  c') and (Lines[2]='long') and
        (Lines[3]='hyphen') and (Lines[4]='after'),'paragraph');
  Lines := TExLines.Create('abcdefghij');
  L := 0;
  C := 3;
  Form(Lines,0,0,0,L,C);
  Check((L=2) and (C=2) and (Lines[0]='abcd') and (Lines[1]='efgh') and
        (Lines[2]='ij'),'split word');
  Lines := TExLines.Create('  ','kept');
  L := 0;
  C := 3;
  Form(Lines,0,0,0,L,C);
  Check((L=-1) and (Length(Lines)=1) and (Lines[0]='kept'),'empty paragraph');
end;

var RefreshCount: Integer;

procedure Refreshed;
begin Inc(RefreshCount) end;

procedure TestEditor;
var M: TEditorMemory;
    Mac: TEditorMacros;
    Buf: TBytes;
    Scratch: TEditorWords;
    L,C,I: Integer;
begin
  M := TEditorMemory.Create;
  Mac := TEditorMacros.Create;
  try
    Check((M.Last=-1) and not M.App('one two') and not M.App('three'),'append');
    M.Sat(1); M.Sat(2);
    M.Jump(0);
    M.Insert(2);
    M.Delete(2,1,@Refreshed);
    Check((RefreshCount=1) and (M.Get='one two'),'insert/delete');
    M.FindFrame(0,2,1,4);
    L := 0; C := 2;
    Check(not M.Find(L,C,True,'three') and M.Find(L,C,False,'three') and
      (L=1) and (C=0) and (M.Cur=0),'search frame');
    M.Jump(1);
    Check(M.Gat=3,'attributes moved');
    L := 1; C := 20;
    M.Form(0,0,0,L,C);
    Check((M.Get='one two three') and (M.Last=0),'exTex integration');
    M.Jump(256);
    M.Put(StringOfChar('a',300));
    Check((M.Size=255) and (M.Adr[254]='a'),'line limit');
    M.Put('');
    Check(M.Last=0,'trim');
    M.Alloc(Scratch,8);
    Check(Length(Scratch)=8,'scratch');
    M.Alloc(Scratch,-8);
    Check(Scratch=nil,'dispose');
    Mac.StartMacro;
    Mac.IntoMacro('a'); Mac.IntoMacro('b'); Mac.IntoMacro('!');
    Mac.Finish(Gold,'G',1);
    Buf := Mac.NewMacro(Bronze,'B',1);
    Buf[0] := Ord('z');
    Mac.Play(Gold,'G');
    Check((Mac.PeekMacro='a') and (Mac.GetMacro='a'),'peek');
    Mac.Play(Bronze,'B');
    Check((Mac.GetMacro='z') and (Mac.PeekMacro=#0) and (Mac.GetMacro='b')
       and (Mac.GetMacro=#0) and not Mac.Output,'nested macros');
    Mac.StartMacro;
    for I := 0 to 300 do Mac.IntoMacro('x');
    Mac.Finish(Silver,'S',0);
    Check(Length(Mac.GetMacroData(Silver,'S'))=255,'macro limit');
  finally Mac.Free; M.Free end;
end;

begin
  TestEditor;
  WriteLn('exMem and exMacro OK');
  TestRealMath;
  TestText;
  Tst208;
  WriteLn('realMath, exTex and krest7 TEST2.tst208 OK');
  Dictionary;
  MachineCode;
  Pools;
  Index;
  Packages;
  Commands;
  WriteLn('Dictionary, i86, point pool, index, DIP packages and CAD commands OK');
end.

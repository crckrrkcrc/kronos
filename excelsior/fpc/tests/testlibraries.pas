program TestLibraries;
{$mode objfpc}{$H+}
uses cthreads, ExExCal, ExExMem, SysUtils, ExAccounts, ExUsers, ExFormats, ExLexicon,
  ExDefErrors, ExFiles, ExFileSystem, ExTskEnv, ExKernel, ExKronos, ExMouseQQ, ExCPD, ExRegExp, ExFsWalk;

procedure Check(OK: Boolean; const Msg: string);
begin
  if not OK then raise Exception.Create(Msg);
end;

procedure Patterns(const V: IExVolume);
var Expr: TExpression;
    Tree: TWalkTree;
    Files: TExFiles;
    P: Integer;
    Code: Cardinal;
    Mode: TExBits;
    Name,First: RawByteString;
begin
  Check(Expr.Compile('abc',P) and Expr.Constant and Expr.Match('xabc',1),'constant');
  Check(Expr.Compile('*$1.{0-9}$2',P) and Expr.Match('a.b.123') and
        (Expr.Substitute('a.b.123','$2/\$/$1')='123/$/a.b'),'substitute');
  Check(Expr.Compile('(a*|b*)&^*.d',P) and Expr.Match('abc.m') and
        not Expr.Match('b.d') and not Expr.Match('x'),'boolean');
  Check(Expr.Compile('[^a-z]?',P) and Expr.Match('1a') and not Expr.Match('aa'),'set');
  Check(not Expr.Compile('[z-a]',P) and (P=3) and not Expr.Match('z'),'invalid range');
  Check(not Expr.Compile('a$x',P) and (P=2),'invalid capture');
  Expr.Dispose;
  Files := TExFiles.Create(V);
  try
    Check(Tree.Start('/sys/(os)$0/*$1.m',True,P)=K_ok,'walk');
    Check(Tree.Advance(Files,Code) and Tree.Next(First,Mode),'first file');
    Check(Tree.Substitute('$0/$1.m/$.')='os/'+First+'/'+First,'path groups');
    Tree.RestartDir;
    Check(Tree.Next(Name,Mode) and (Name=First),'restart dir');
    Tree.RestartWalk;
    Check(Tree.Advance(Files,Code) and Tree.Next(Name,Mode) and (Name=First),'restart walk');
  finally Files.Free end;
end;

procedure Calculator;
var Editor: TEditorMemory;
  procedure Example(const Input,Expected: RawByteString);
  begin
    Editor.Put(Input);
    Check(Calculate(Editor),Input+' rejected');
    Check(Editor.Get=Expected,Input+' produced '+Editor.Get);
  end;
begin
  Editor := TEditorMemory.Create;
  try
    Example('sum 2+3*4 = 0','sum 2+3*4 = 14');
    Example('(-7)/3','(-7)/3 = -3');
    Example('%h 255','%h 255 = FFh');
    Example('%d {1..3,5}','%d {1..3,5} = 46');
    Example('%f 1.5*2','%f 1.5*2 =  3.000');
    Editor.Put('1/0');
    Check(not Calculate(Editor) and (Editor.Get='1/0'),'division by zero');
  finally Editor.Free end;
end;

procedure Users(const V: IExVolume);
var A: TAccounts;
    U: TUserRecord;
    S: RawByteString;
    N: Integer;
begin
  A := TAccounts.Create(V);
  try
    N := A.Count;
    U := Default(TUserRecord);
    U.Name := 'su';
    A.FindUser(U);
    Check(U.Done,'find user');
    A.GetUser(PackUser(1,1,False),U);
    Check(U.Done and (U.Password=StringOfChar(#255,7)),'masked password');
    A.GetShell(U,S);
    Check(U.Done and (S<>''),'login command');
    U.Name := 'testing';
    U.Gid := 127;
    U.Uid := 127;
    U.Privileged := False;
    U.Password := 'example';
    A.SetUser(1,U,'shell');
    Check(not U.Done,'unprivileged update');
    A.SetUser(0,U,'shell');
    Check(U.Done and (A.Count=N+1),'set user');
    A.SetUser(0,U,'shell -i');
    Check(U.Done and (A.Count=N+2),'replace user');
    A.GetUser(0,U);
    Check(U.Done and (U.Password='example') and (U.Gid=127),'local user');
    A.GetShell(U,S);
    Check(U.Done and (S='shell -i'),'local command');
    A.SetGroup(1,U);
    Check(not U.Done,'unprivileged group update');
    A.SetGroup(0,U);
    A.GetGroup(U);
    Check(U.Done and (U.Name='testing') and (U.Password=''),'local group');
    U.Uid := -1;
    A.GetUser(0,U);
    Check(not U.Done,'bad user id');
  finally A.Free end;
end;

procedure Messages(const V: IExVolume);
var L,Other: TLexicon;
    F: TExFiles;
    S: RawByteString;
begin
  F := TExFiles.Create(V);
  L := TLexicon.Create;
  try
    Check(L.MessageFor(F,K_busy)='busy','XD dictionary');
    Check(F.OpenCount=0,'lexicon leaked handle');
    Other := TLexicon.Create;
    try
      Other.LoadText('42 message'#30'80000101h one'#30'80000201h two');
      L.ChangeSysMsg(Other);
    finally Other.Free end;
    Check(L.Sprint(42,'file %d %%.3s',[7])='file 7 mes','sprint');
    Check(L.PError($80000301,'error %%s',[])='error one, two','error mask');
    S := L.Get(1);
    Check((L.Error=K_no_entry) and (S='0001h'),'missing entry');
    L.Dispose(S);
    Check(S='','dispose');
    L.LoadText('0 ok'#30'100000000h overflow');
    Check(L.Error=K_inconsistency,'overflow');
    L.Close;
    S := L.Get(0);
    Check(L.Error=K_bad_desc,'closed lexicon');
    Check(FormatBytes('%s\n%04h',['text',42])='text'#30'002A','guest newline');
  finally L.Free; F.Free end;
end;

procedure PointerTest(K: TExKernel; Arg: TExWord);
var M: TMouseQQ;
    C: TCPD;
    E: TExEnvironment;
    X,Y,I: Integer;
    Keys: Cardinal;
    State: TPointerState;
begin
  E := TExEnvironment.Create;
  M := TMouseQQ.Create(K);
  C := TCPD.Create(E,[M]);
  try
    C.Nop;
    Check(C.Error=K_no_entry,'missing CPD');
    E.Put('CPD','mou0');
    C.Nop;
    Check(C.Done and C.State.Relative,'attach CPD');
    C.Ioctl(8,State);
    Check(C.Error=K_inv_op,'control');
    C.Wait(21);
    Check((C.Error=K_time_out) and (K.Timer=2),'timeout');
    M.Feed([1,2,$87,0,0,0,0,$86,255]);
    Check(C.Ready=0,'fragmented packet');
    M.Feed([128,2,127]);
    C.Wait(1);
    Check(C.Done and (C.Ready=1) and (C.State.Keys=0),'wait consumes no data');
    C.Read(X,Y,Keys);
    Check(C.Done and (X=1) and (Y=-1) and (Keys=4) and (C.State.Keys=4),'motion');
    for I := 1 to 256 do M.Feed([$87,1,0,0,0]);
    Check(C.Ready=255,'queue limit');
    C.Read(X,Y,Keys);
    M.Feed([$87,1,0,0,0]);
    for I := 1 to 255 do C.Read(X,Y,Keys);
    Check((X=2) and (C.Ready=0),'deferred motion');
  finally C.Free; M.Free; E.Free end;
end;

var K: TExKernel;
    V: IExVolume;
begin
  V := TXDFileSystem.Create(ParamStr(1),True);
  Patterns(V);
  Calculator;
  Users(V);
  Messages(V);
  K := TExKernel.Create;
  try
    K.Spawn(@PointerTest);
    K.Run;
  finally K.Free end;
  WriteLn('regExpr, fsWalk, Users, Lexicon, Formats, MOUSEqq, CPD and excal OK');
end.

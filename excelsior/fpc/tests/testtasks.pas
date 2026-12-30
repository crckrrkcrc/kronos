program TestTasks;
{$mode objfpc}{$H+}
uses {$ifdef unix}cthreads,{$endif} ExKronos, osKernel, osLoader, Classes, ExTerminal, ExProgramEnvironmentProbe, ExTskArgs, ExTskEnv, ExProgramImports, ExProgramServicesProbe, ExProgramFilesProbe, ExProgramTaskProbe, ExProgramThreadProbe, ExBMG, ExFonts, ExPmWnd, ExScreen, ExProgramPmInput, ExProgramPmEdge, ExProgramDrawEdge, ExProgramWindowEdge, ExProgramGraphEdge, ExProgramTextEdge, ExProgramIoEdge, ExProgramExecEdge, ExProgramFsEdge, ExProgramFileRef, ExProgramSchedRef, ExValues, SysUtils, ExKernel, ExLoader, ExFileSystem, ExStdIO, ExUsers, ExFiles, ExDefErrors;

var ParentId,LastChild,Finished: Integer;

procedure Check(OK: Boolean; const Msg: string);
begin
  if not OK then raise Exception.Create(Msg);
end;

function Value(T: TExTask; const Name: string): string;
begin
  Check(T.Env.Get(Name,Result),'missing ' + Name);
end;

procedure CheckArguments(Env: TExEnvironment);
var A: TExArguments;
    S: string;
    N: Integer;
begin
  Check((DecodeKey('[A')=128) and (DecodeKey('OF')=135) and
    (DecodeKey('[3~')=136) and (DecodeKey('[Z')=138) and
    (DecodeKey('OP')=144) and (DecodeKey('[28~')=158) and
    (DecodeKey('[999~')=-1),'ANSI keyboard');
  A := TExArguments.Create(Env,nil);
  try
    A.ScanString('  +a\ +\\ \+ab\ + abc\=de\\f ab\ c=de\ f abc=[def [\] ijk]  ',
                 True,True,True,'+-','[]');
    Check(A.Flag('+',' ') and A.Flag('+','\') and A.Flag('+','+'),'escaped flags');
    Check((Length(A.Words)=2) and (A.Words[0]='+ab +') and
          (A.Words[1]='abc=de\f'),'escaped words');
    Check(A.Value('ab c',S) and (S='de f'),'escaped name');
    Check(A.Value('abc',S) and (S='def [] ijk'),'paired delimiter');
    A.ScanString('empty= n=52b n=2 esc=\[x q=|two words| /ab a b   ',True,False,True,'/','[]|');
    Check(A.Value('empty',S) and (S=''),'empty value');
    Check(A.Number('n',N) and (N=42),'first equation and octal');
    Check(A.Value('q',S) and (S='two words'),'odd delimiter');
    Check(A.Value('esc',S) and (S='[x'),'literal delimiter');
    Check((Length(A.Words)=1) and (A.Words[0]='a b'),'joined words');
    A.ScanString('a=b c\ d'#0'discard',False,True,False,'','');
    Check((Length(A.Words)=3) and (A.Words[0]='a=b') and (A.Words[1]='c\'),'literal mode');
    Check(not A.Flag('/','b') and A.Value('NAME',S) and (S='probe'),'clear and fallback');
  finally
    A.Free;
  end;
end;

procedure SchedulerReference(T: TExTask);
var Services: TImports;
begin
  Services := TaskServices(T);
  try
    Check(ExProgramSchedRef.Run(Services)=0,'translated schedref');
  finally Services.Free end;
end;

procedure CheckWindowTransfer;
var Screen: TGraphScreen; Stack: TWindowStack; Win: ICell; Image,Background: TRaster;
    X,Y: Integer;
  procedure CompareWindow(Left,Width,Fore,Back: Integer);
  var Expected: TRaster; X,Y: Integer; B: TBox;
  begin
    Stack.Call('resize',[Win,Num(Width),Num(4)]);
    Stack.Call('move',[Win,Num(Left),Num(-1)]);
    Stack.Call('mask',[Win,Num(Fore),Num(Back)]);
    Stack.Call('open',[Win]);
    Check(Stack.Surface(Win,Image),'window image');
    Image.Mask:=15;
    Image.Clear;
    Image.Mask:=Fore;
    Expected.Init(Width,4,4);
    for Y:=0 to 3 do
      for X:=0 to Width-1 do begin
        Image.Paint(X,Y,Fore,(X+Y*3) and 15,0);
        Expected.Paint(X,Y,Fore,Image.Pixel(X,Y),0);
      end;
    for Y:=0 to 3 do
      for X:=0 to ScreenWidth-1 do Stack.Display.Paint(X,Y,15,15,0);
    B:=GetBox(Win.V.Deref);
    Stack.Refresh(B);
    for Y:=0 to 3 do
      for X:=0 to ScreenWidth-1 do
        if (Y<3) and (X>=Left) and (X<Left+Width) then
          Check(Stack.Display.Pixel(X,Y)=(Image.Pixel(X-Left,Y+1) or (15 and not (Fore or Back))),
                'refresh layers')
        else Check(Stack.Display.Pixel(X,Y)=15,'refresh edge');

    { Save an unaligned strip, including the left and right clip cases. }
    for Y:=0 to 2 do
      for X:=0 to ScreenWidth-1 do begin
        Stack.Display.Paint(X,Y,15,(X*7+Y) and 15,0);
        if (X>=Left) and (X<Left+Width) then
          Expected.Paint(X-Left,Y+1,Fore,Stack.Display.Pixel(X,Y),0);
      end;
    Stack.Call('savebox',[Win,Num(0),Num(0),Num(Width),Num(4)]);
    for Y:=0 to 3 do for X:=0 to Width-1 do
      Check(Image.Pixel(X,Y)=Expected.Pixel(X,Y),'saved window pixels');
    Stack.Display.Clear;
    Stack.Changed(Win,Image);
    for Y:=0 to 3 do for X:=0 to ScreenWidth-1 do
      Check(Stack.Display.Pixel(X,Y)=Expected.Pixel(X-Left,Y+1),'restored window pixels');
    Stack.Call('close',[Win]);
  end;
begin
  Screen:=TGraphScreen.Create;
  try
    Stack:=TWindowStack.Create(Screen);
    try
      Check(Stack.Surface(Stack.Lookup('desktop'),Background),'desktop image');
      for Y:=0 to 3 do for X:=0 to ScreenWidth-1 do Background.Paint(X,Y,15,15,0);
      Win:=Scalar('pmWnd.WINDOW');
      Stack.Call('new',[Win]);
      CompareWindow(31,1,15,0);
      CompareWindow(1,31,5,2);
      CompareWindow(70,32,10,5);
      CompareWindow(-3,33,7,0);
      CompareWindow(70,340,15,0);
      CompareWindow(463,33,9,4);
    finally Stack.Free end;
  finally Screen.Free end;
end;

procedure GraphEdges(T: TExTask);
var Services: TImports;
    Map,Top,Tool,Src,Dst,RoundTrip: ICell;
    Brush: TBrush;
    Pattern: Cardinal;
    X,Y,InkCount: Integer;
    Surface: TRaster;
    Files: TSearchRec;
    Data: TBytes;
    Count: Integer;
  procedure Load(const Path: string; Install: Boolean);
  begin
    with TFileStream.Create(Path,fmOpenRead) do
    try
      SetLength(Data,Size);
      ReadBuffer(Data[0],Size);
    finally Free end;
    Check(DecodeFont(Data)<>nil,'invalid font '+Path);
    if Install then Check(T.Files.CreateData('/usr1/'+ExtractFileName(Path),Data,Length(Data))=K_ok,'font input');
  end;
begin
  CheckWindowTransfer;
  Count := 0;
  if FindFirst('../src/sys/graph/*.fnt',faAnyFile,Files)=0 then
  try
    repeat
      Load('../src/sys/graph/'+Files.Name,Files.Name='pm.fnt');
      Inc(Count);
    until FindNext(Files)<>0;
  finally FindClose(Files) end;
  Check(Count>=15,'system fonts');
  Load('../src/users/bCad/bcpm.fnt',True);
  Load('../src/users/bCad/bcdesk1.fnt',True);
  Load('../src/users/bCad/bcdesk2.fnt',True);
  Load('../src/users/bCad/bcspec.fnt',True);
  SetLength(Data,Length(Data)-1);
  Check(DecodeFont(Data)=nil,'truncated font');
  Services := TaskServices(T);
  try
    Check(ExProgramGraphEdge.Run(Services)=0,'translated graphedge');
    Check(ExProgramWindowEdge.Run(Services)=0,'translated windowedge');
    Map := Services.NewValue('BMG.BITMAP');
    Services.Call('Screen.loophole',[Services.Lookup('Screen.bitmap'),Map]);
    Surface.Bind(Map);
    Check(Surface.Pixel(12,10)=1,'uncovered lower window');
    Check(Surface.Pixel(40,10)=2,'moved window');
    Check((Surface.Pixel(41,11)=2) and (Surface.Pixel(42,11)=4) and
          (Surface.Pixel(48,11)=4) and (Surface.Pixel(49,11)=2),'inner clipping');
    Top := Services.Lookup('pmWnd.top');
    Services.Call('pmWnd.move',[Top,Num(12),Num(10)]);
    Check(Surface.Pixel(12,10)=2,'overlapping window');
    Services.Call('pmWnd.dispose',[Top]);
    Check(not Top.V.HasTarget and (Surface.Pixel(12,10)=1),'dispose and repaint');
    Services.Call('pmWnd.new',[Top]);
    Services.Call('pmWnd.resize',[Top,Num(8),Num(8)]);
    Services.Call('pmWnd.open',[Top]);
    Tool:=NewTool(8,8,1);
    Services.Call('pmWnd.mode',[Top,Services.Lookup('pmWnd.img')]);
    Services.Call('pmWnd.dot',[Top,Tool,Num(1),Num(1)]);
    Check(Surface.Pixel(1,1)=0,'image only');
    Services.Call('pmWnd.refreshbox',[Top,Num(1),Num(1),Num(1),Num(1)]);
    Check(Surface.Pixel(1,1)=1,'refresh image');
    Services.Call('pmWnd.mode',[Top,Services.Lookup('pmWnd.scr')]);
    Services.Call('pmWnd.dot',[Top,Tool,Num(2),Num(1)]);
    Check(Surface.Pixel(2,1)=1,'screen only');
    Services.Call('pmWnd.refresh',[Top]);
    Check(Surface.Pixel(2,1)=0,'screen drawing was temporary');
    Services.Call('pmWnd.dot',[Top,Tool,Num(2),Num(1)]);
    Services.Call('pmWnd.savebox',[Top,Num(2),Num(1),Num(1),Num(1)]);
    Services.Call('pmWnd.refresh',[Top]);
    Check(Surface.Pixel(2,1)=1,'save screen to image');
    Services.Call('pmWnd.dispose',[Top]);
    Brush.Map.Init(8,8,1); Brush.Bind(Tool);
    Pattern:=$55555555;
    Brush.Dash(0,0,4,0,Pattern);
    Check((Pattern=$AAAAAAAA) and (Brush.Map.Pixel(0,0)=1) and
          (Brush.Map.Pixel(1,0)=0) and (Brush.Map.Pixel(4,0)=1),'dash phase');
    Brush.Blit(1,0,Brush,Brush.Clip);
    Check((Brush.Map.Pixel(1,0)=1) and (Brush.Map.Pixel(2,0)=0) and
          (Brush.Map.Pixel(5,0)=1),'overlapping blit');
    Src:=DefaultFont; Dst:=NewFont(6,14,65,90,0);
    Services.Call('Fonts.copy',[Dst,Character(66),Src,Character(65)]);
    Check(Services.Lookup('Fonts.done').V.Truth,'copy glyph');
    FontOf(Dst).PackGlyphs;
    RoundTrip:=DecodeFont(FontOf(Dst).Encode);
    Check(RoundTrip<>nil,'decode packed glyph');
    InkCount:=0;
    for Y:=0 to 13 do for X:=0 to 5 do begin
      if FontOf(Src).Ink(65,X,Y) then Inc(InkCount);
      Check(FontOf(Src).Ink(65,X,Y)=FontOf(RoundTrip).Ink(66,X,Y),'glyph pixels');
    end;
    Check(InkCount>0,'nonempty glyph');
    Check(ExProgramPmEdge.Run(Services)=0,'translated pmedge');
    with TaskDesktop(Services).Cursor.Mouse do begin
      Push(5,-2,0); Push(2,4,0); Push(0,0,4); Push(0,0,0);
      Push(18,56,0); Push(0,0,1);
    end;
    Check(ExProgramPmInput.Run(Services)=0,'translated mouse input');
    Check(ExProgramDrawEdge.Run(Services)=0,'translated drawedge');
  finally Services.Free end;
end;

procedure TextEdges(T: TExTask);
var Services: TImports; D,B,OK,Value,P: ICell;
begin
  Services := TaskServices(T);
  try
    Check(ExProgramTextEdge.Run(Services)=0,'translated textedge');
    B := Vector(16,Character(0));
    D := Services.NewValue('strEditor.descriptor');
    Services.Call('strEditor.new',[D,Num(0)]);
    Services.Call('strEditor.read_str',[TextValue(''),B,D]);
    Check((B.V.AsText='aZc') and (D.V.Deref.V.Field('last').V.N=13),'editor keyboard input');
    Services.Call('strEditor.dispose',[D]);
    Check(not D.V.HasTarget,'editor released');
    OK := Bool(False);
    Value := Num(0);
    P := Num(0);
    Services.Call('Strings.rscan',[Value,TextValue('1.5!'),P,OK]);
    Check(OK.V.Truth and (P.V.N=3) and (Value.V.N=$3fc00000),'native REAL scan');
  finally Services.Free end;
end;

procedure IOEdges(T: TExTask);
var Services: TImports; C,Mods: ICell;
begin
  Services := TaskServices(T);
  try
    Check(ExProgramIoEdge.Run(Services)=0,'translated ioedge');
    C := Character(0);
    Mods := Num(1);
    Services.Call('Keyboard.wait',[Num(-1)]);
    Check(Services.Lookup('Keyboard.done').V.Truth,'queued input');
    Services.Call('Keyboard.read',[C]);
    Check((C.V.N=132) and (Services.Lookup('Keyboard.state').V.Deref.V.Field('buf').V.N=132),'TT2ANSI PgUp');
    Services.Call('Keyboard.set_foreign',[Num(1)]);
    Services.Call('Keyboard.read',[C]);
    Check(C.V.N=$E1,'TT2ANSI foreign A');
    Services.Call('Keyboard.set_raw',[Num(1)]);
    Services.Call('Keyboard.read',[C]);
    Check(C.V.N=65,'TT2ANSI raw A');
    Services.Call('Keyboard.scan',[C,Mods]);
    Check((C.V.N=0) and (Mods.V.N=0) and not Services.Lookup('Keyboard.done').V.Truth,'TT2ANSI scan');
    Services.Call('Terminal.write',[TextValue('abc'),Num(-1),Num(2)]);
    Check(not Services.Lookup('Terminal.done').V.Truth,'terminal invalid slice');
    Services.Call('Terminal.nop',[]);
    Check(Services.Lookup('Terminal.done').V.Truth and (Services.Lookup('Terminal.error').V.N=K_bad_parm),'terminal last error');
  finally Services.Free end;
end;

procedure ExecEdges(T: TExTask);
var Services: TImports; Options,Jobs: ICell; ChildId: Integer; S: string;
  procedure Run(const Argument: string; Expected: Integer; Wait: Boolean=True);
  begin
    Services.Call('Execute.run_task',[TextValue('managed'),Options,TextValue(''),TextValue(Argument),Bool(Wait)]);
    Check(Services.Lookup('Execute.done').V.Truth,'run '+Argument);
    Check(Services.Lookup('Execute.cause').V.N=Expected,'cause '+Argument);
  end;
begin
  Services := TaskServices(T);
  try
    Check(ExProgramExecEdge.Run(Services)=0,'translated execedge');
    Services.Call('Execute.change_env',[Num(-1),TextValue('ETC'),TextValue('/bin .'),Bool(False)]);
    Options := Services.NewValue('BIO.FILE');
    Services.Call('BIO.lookup',[Services.Lookup('Execute.etc'),Options,TextValue('echo.cod'),TextValue('r')]);
    Check(Services.Lookup('BIO.done').V.Truth,'Execute.etc lookup');
    Services.Call('BIO.close',[Options]);
    Options := Services.NewValue('Execute.ENV');
    Services.Call('Execute.new',[Options]);
    Services.Call('Execute.append',[Options,TextValue('PRIVATE'),TextValue('secret'),Bool(True)]);
    Services.Call('Execute.fappend',[Options,TextValue('K=ab'),Num(0),Num(1),Num(2),Num(10),Bool(False)]);
    Run('options',Low(Integer));
    Check(Services.Lookup('Execute.chain').V.AsText='next','child chain');
    Check(not T.Env.Get('K',S) and not T.Env.Get('PRIVATE',S),'overrides escaped');
    Services.Call('Execute.dispose',[Options]);
    Run('halt',2);
    Check(Services.Lookup('Execute.error').V.N=23,'halt result');
    Run('range',4);
    Check(Services.Lookup('Execute.error').V.N=K_bounds_check,'trap result');
    Services.Call('Execute.break_mask',[Num(5)]);
    Services.Call('Shell.hold_break',[Bool(True)]);
    Run('masked',0);
    Run('break',2);
    Run('awake',1);
    T.WaitJob(Services.Lookup('Execute.task').V.N);
    Services.Call('Execute.break_mask',[Num(2)]);
    Run('masked',10);
    Services.Call('Execute.hold_break',[Bool(False)]);
    Run('masked',0);
    Run('wait',1,False);
    ChildId := Services.Lookup('Execute.task').V.N;
    Jobs := ArrayValue(Num(0),[Num(ChildId)]);
    Services.Call('Execute.task_controll',[Num(1),Jobs]);
    Check(Services.Lookup('Execute.done').V.Truth and not T.HasJob(ChildId),'reap background child');
  finally Services.Free end;
end;

procedure FileEdges(T: TExTask);
var Services: TImports;
begin
  Services := TaskServices(T);
  try
    Check(ExProgramFsEdge.Run(Services)=0,'translated fsedge');
  finally Services.Free end;
end;

procedure FileReference(T: TExTask);
var Services: TImports;
    Data: TBytes;
    I,N: Integer;
begin
  with TFileStream.Create('tests/guest/LoadCount.m',fmOpenRead) do
  try
    SetLength(Data,Size);
    ReadBuffer(Data[0],Size);
  finally Free end;
  { FileRef probes the final period two bytes before EOF, including
    when Git checked out this source fixture with CRLF endings. }
  N:=0;
  for I:=0 to High(Data) do begin
    if (Data[I]=13) and (I<High(Data)) and (Data[I+1]=10) then Continue;
    Data[N]:=Data[I];
    Inc(N);
  end;
  SetLength(Data,N);
  Check(T.Files.CreateData('/usr1/LoadCount.m',Data,Length(Data))=K_ok,'fileref input');
  Services := TaskServices(T);
  try
    Check(ExProgramFileRef.Run(Services)=0,'translated fileref');
  finally Services.Free end;
end;

procedure Managed(T: TExTask);
begin
  case T.Args.Words[0] of
    'options': begin
      Check((Value(T,'PRIVATE')='secret') and T.Env.IsPrivate('PRIVATE'),'direct override');
      Check((Value(T,'K')='ab') and not T.Env.IsPrivate('K'),'slice override');
      T.Env.Put('CHAIN','next');
    end;
    'break': T.BreakKey(3);
    'awake': begin T.BreakKey(24); T.Kernel.Delay(1) end;
    'masked': T.BreakKey(21);
    'halt': raise ETaskHalt.Create(23);
    'fail': raise Exception.Create('managed failure');
    'range': raise ERangeError.Create('bad index');
    'trap': T.Kernel.NativeKernel.trap(K_assert);
    'wait': T.Kernel.Delay(10000);
    'nested': T.RunChild('managed',['wait'],Default(TRedirect));
  else T.Env.Put('reply',T.Args.Words[0]) end;
end;

procedure CheckLegacyArgs(T: TExTask);
var H,Other: TImports;
    WordBuffer,Number: ICell;
begin
  H:=TaskServices(T);
  try
    H.Require(['Args.ScanFlags','Args.TakeWord','Args.ArgC','Args.Flag?','Args.NumFlag?','Args.Num?']);
    H.Call('Args.ScanFlags',[]);
    Check(H.Call('Args.Flag?',[TextValue('b')]).V.Truth,'legacy flag');
    Check(not H.Call('Args.Flag?',[TextValue('x')]).V.Truth,'plus flag');
    Number:=Num(17);
    Check(not H.Call('Args.NumFlag?',[TextValue('n'),Number]).V.Truth and
          (Number.V.N=42),'legacy numeric flag');
    Check(H.Call('Args.NumFlag?',[TextValue('z'),Number]).V.Truth and
          (Number.V.N=42),'missing numeric flag');
    Check(H.Call('Args.Num?',[Number]).V.Truth and
          (H.Call('Args.ArgC',[]).V.N=2),'failed number keeps word');
    WordBuffer:=Vector(4,Scalar('CHAR'),0);
    H.Call('Args.TakeWord',[WordBuffer]);
    Check((WordBuffer.V.AsText='alp') and (H.Call('Args.ArgC',[]).V.N=1),'bounded word');
    Other:=TaskServices(T);
    try Check(Other.Call('Args.ArgC',[]).V.N=2,'independent argument cursor')
    finally Other.Free end;
    H.Call('Args.TakeWord',[WordBuffer]);
    H.Call('Args.TakeWord',[WordBuffer]);
    Check((WordBuffer.V.AsText='') and (H.Call('Args.ArgC',[]).V.N=0),'end of words');
    H.Call('Args.ScanFlags',[]);
    Check(H.Call('Args.ArgC',[]).V.N=2,'cursor reset');
    T.Args.Words[0]:='123';
    try
      Check(not H.Call('Args.Num?',[Number]).V.Truth and (Number.V.N=123) and
            (H.Call('Args.ArgC',[]).V.N=1),'legacy number')
    finally T.Args.Words[0]:='alpha' end
  finally H.Free end
end;

procedure Probe(T: TExTask);
var N: Integer;
    S: string;
    Services: TImports;
begin
  Services := TaskServices(T);
  try
    Check(ExProgramTaskProbe.Run(Services)=0,'translated tasks');
    Check(T.Kernel.LiveCount=2,'managed task survived module exit');
    Check(ExProgramThreadProbe.Run(Services)=19,'translated threads');
    Check(T.Kernel.LiveCount=2,'thread survived module exit');
    Check(ExProgramFilesProbe.Run(Services)=0,'translated osFiles calls');
    Check(ExProgramServicesProbe.Run(Services)=K_no_data,'BIO.check_io must halt on EOF');
  finally
    Services.Free;
  end;
  Check(T.Kernel.LiveCount = 2,'no parked parent');
  Check((T.Id <> ParentId) and (T.Id <> LastChild),'task id reused');
  LastChild := T.Id;
  Check(Value(T,'FATHER') = IntToStr(ParentId),'parent ID');
  Check(Value(T,'NAME') = 'probe','task name');
  Check(T.Env.IsPrivate('NAME') and T.Env.IsPrivate('ARGS'),'private task parameters');
  Check(Value(T,'ARGS') = 'alpha -ab +x n=42 beta','arguments');
  Check(T.Files.User = PackUser(2,0,True),'user');
  Check(T.Files.Cwd = '/usr1','cwd');
  Check(T.Files.OpenCount = 0,'inherited file handle');
  Check(T.Slot('probe',0)^.WordValue = 0,'shared globals');
  T.Slot('probe',0)^.WordValue := 1;
  CheckLegacyArgs(T);
  Check(Length(T.Args.Words) = 2,'words');
  T.IO.WriteLn(Format('%d %s %s',[Length(T.Args.Words),T.Args.Words[0],T.Args.Words[1]]));
  T.IO.WriteLn(Format('%d %d %d %d',[Ord(T.Args.Flag('-','a')),Ord(T.Args.Flag('-','b')),
                                    Ord(T.Args.Flag('+','x')),Ord(T.Args.Flag('-','x'))]));
  Check(T.Args.Number('n',N),'number');
  T.IO.WriteLn(IntToStr(N));
  Check(T.Args.Value('CD',S),'environment fallback');
  T.IO.WriteLn(S);
  T.Args.PackWords(0,1);
  T.IO.WriteLn(Format('%d %s',[Length(T.Args.Words),T.Args.Words[0]]));
  T.Args.DelWord(0);
  Check(Length(T.Args.Words)=0,'del_word');
  Check(T.Files.ChDir('/')=K_ok,'local chdir');
  CheckArguments(T.Env);
  Services := TaskServices(T);
  try
    Check(ExProgramEnvironmentProbe.Run(Services)=17,'exit status');
    Check(Value(T,'FINAL')='last','finalization order');
  finally
    Services.Free;
  end;
  T.Env.Put('n','changed');
  T.Kernel.Delay(0);
end;

procedure Crash(T: TExTask);
begin
  T.IO.WriteLn('discarded');
  Check(Value(T,'STDOUT')='result','output name');
end;

procedure FailFinal(T: TExTask);
begin
  raise Exception.Create('finalizer failed');
end;

procedure Finalized(T: TExTask);
begin
  Inc(Finished);
end;

procedure Parent(T: TExTask);
var R: TRedirect;
    H: TExHandle;
    I: Integer;
begin
  ParentId := T.Id;
  T.Env.Put('n','99');
  Check(T.Files.ChDir('/usr1')=K_ok,'parent chdir');
  Check(T.Files.OpenDir('.',H)=K_ok,'parent handle');
  R := Default(TRedirect);
  R.Output := 'result';
  try
    T.RunChild('broken',nil,R);
    Check(False,'missing failure');
  except
    on E: ECommandError do Check(Pos('finalizer failed',E.Message)>0,E.Message);
  end;
  Check(T.Files.Open('result',I)=K_no_entry,'failed redirect was committed');
  R.Output := '';
  T.RunChild('probe',['alpha','-ab','+x','n=42','beta'],R);
  Check(T.Files.OpenCount=1,'parent handle changed');
  Check(T.Files.Close(H)=K_ok,'close parent');
  Check(Value(T,'n')='99','child changed parent environment');
  Check(T.Files.Cwd='/usr1','child changed parent directory');
  Check(T.Kernel.LiveCount=1,'child still running');
  Check(Finished=2,'finalizer count');
end;

type
  TAttached = class
    kernel: TKernel;
    loader: TLoader;
    host: TExKernel;
    programs: TExLoader;
    procedure start;
    procedure run;
  end;

procedure TAttached.start;
begin
  host.Attach(kernel,loader);
  programs.Start(host,'nativeprobe');
  host.Run;
end;

procedure TAttached.run;
var t: task_ptr; initial: Integer;
begin
  kernel := TKernel.Create;
  try
    host := TExKernel.Create;
    loader := TLoader.Create(kernel);
    initial := kernel.memory.free_words;
    Check(kernel.create_task(t,kernel.task0)=K_ok,'create root');
    Check(loader.load_native(t,'parent',@start)=K_ok,'load root');
    Check(loader.run(t,4096)=K_ok,'prepare root');
    kernel.send(t.inp[sig_start]^);
    while kernel.step do kernel.task_manager;
    Check(t.main.failure='',t.main.failure);
    Check(t.status=killed,'root did not finish');
    kernel.close(t);
    kernel.task_manager;
    Check(kernel.memory.free_words=initial,'native descriptors leaked');
  finally
    host.Free;
    loader.Free;
    kernel.Free;
  end;
end;

procedure CheckDescriptor(T: TExTask; const param: string; code,state,cause: Integer);
var parent,child: TExTask;
    parentRef,childRef: IExWork;
    kernel: TKernel;
    descriptor: task_ptr;
    number: Integer;
begin
  kernel := T.Kernel.NativeKernel;
  { Caller and requested parent differ. The parent is still waiting for run. }
  parentRef := T.CreateTask(T,'managed','','unused',0,parent);
  childRef := parent.CreateTask(T,'managed','',param,0,child);
  number := child.Id;
  Check(kernel.open(descriptor,kernel.self_task,number)=K_ok,'reserved task missing');
  try
    Check((descriptor.parent.id=parent.Id) and (child.Relative('Tasks.papa')=parent.Id),
          'wrong native parent');
    Check(child.StartTask=K_ok,'start reserved task');
    Check(child.Id=number,'task number changed at start');
    if param='wait' then Check(child.ControlTask(sig_stop)=K_ok,'stop before first slice');
    if state=stopped then child.TaskEvent(sig_stop).Wait
    else child.TaskEvent(sig_kill).Wait;
    T.Kernel.Delay(1);
    Check((child.TaskStatus=state) and (descriptor.status=state),'native task state');
    Check((descriptor.main.pp.T=cause) and (child.Cause=cause),'process cause lost');
    Check((child.ExitCode=code) and (descriptor.res=code),'native result');
    if state=stopped then begin
      Check(child.ControlTask(sig_kill)=K_ok,'kill stopped child');
      T.Kernel.Delay(1);
      Check(descriptor.status=killed,'kernel did not reap stopped child');
    end;
  finally
    kernel.close(descriptor);
    childRef := nil;
    parentRef := nil;
  end;
end;

procedure SharedWorker(K: TExKernel; number: TExWord);
var kernel: TKernel;
begin
  kernel := K.NativeKernel;
  Check(kernel.self_task.id=Integer(number),'worker changed task');
  Check(kernel.active.parent=kernel.self_task.main,'wrong process parent');
  Check(kernel.active<>kernel.self_task.main,'worker reused main stack');
  Check(kernel.self_task.sons=nil,'worker created child task');
  Check(CurrentCommand.Id=Integer(number),'lost command context');
  Inc(GlobalSlot('nativeprobe',0)^.WordValue);
  K.Delay(1);
  Inc(GlobalSlot('nativeprobe',0)^.WordValue);
end;

type
  TUnstartedWorker = class(TInterfacedObject,IExWork)
    procedure Execute(K: TExKernel);
  end;

procedure TUnstartedWorker.Execute(K: TExKernel);
begin
  raise Exception.Create('thread ran without a stack');
end;

procedure NativeProbe(T: TExTask);
var services: TImports; completed: TExSignal; initial: Integer; kernel: TKernel;
    child: TExTask; hold: IExWork;
begin
  kernel := T.Kernel.NativeKernel;
  initial := kernel.memory.free_words;
  try
    T.Kernel.StartThread(TUnstartedWorker.Create,nil,8*1024*1024);
    Check(False,'oversized thread stack accepted');
  except on EThreadStackError do ; end;
  Check((T.Kernel.LiveCount=1) and (kernel.active.sons=nil) and
        (kernel.memory.free_words=initial),'failed fork retained resources');
  completed := T.Kernel.NewSignal;
  T.Kernel.Spawn(@SharedWorker,T.Id,completed);
  completed.Wait;
  T.Kernel.RemoveSignal(completed);
  Check(T.Slot('nativeprobe',0)^.WordValue=2,'worker globals not shared');
  Check(kernel.memory.free_words=initial,'worker stack retained');
  Check(kernel.active.sons=nil,'worker process retained');
  services := TaskServices(T);
  try
    Check(ExProgramThreadProbe.Run(services)=19,'attached Threads interface');
    Check(kernel.memory.free_words=initial,'thread stacks retained');
    Check(kernel.active.sons=nil,'thread descendants retained');
    hold := T.CreateTask(T,'managed','','unused',0,child);
    Check(child.Id=T.Id+1,'threads consumed task identifiers');
    hold := nil;
    T.Kernel.Delay(1);
    Check(ExProgramTaskProbe.Run(services)=0,'attached Tasks interface');
  finally services.Free end;
  CheckDescriptor(T,'halt',23,killed,K_halt);
  CheckDescriptor(T,'fail',-1,stopped,K_abort);
  CheckDescriptor(T,'range',-1,stopped,K_bounds_check);
  CheckDescriptor(T,'trap',-1,stopped,K_assert);
  CheckDescriptor(T,'wait',-1,stopped,K_break);
  Check(T.Kernel.LiveCount=1,'orphaned managed process');
end;

var K: TExKernel;
    L: TExLoader;
    Disk: TXDFileSystem;
begin
  K := TExKernel.Create;
  try
    L := TExLoader.Create;
    try
      Disk := TXDFileSystem.Create(ParamStr(1),True);
      L.Volume := Disk;
      { A writable in-memory filesystem. This test never calls SaveDevices. }
      Disk.AddDevice('xd5',ParamStr(1),'test-xd5.dsk');
      Disk.AddDevice('xd6',ParamStr(1),'',True);
      L.User := PackUser(2,0,True);
      L.RegisterModule('managed',[],0,nil,nil,@Managed);
      L.RegisterModule('parent',[],0,nil,nil,@Parent);
      L.RegisterModule('resource',[],0,nil,@Finalized);
      L.RegisterModule('broken',['resource'],0,nil,@FailFinal,@Crash);
      L.RegisterModule('probe',['resource'],1,nil,nil,@Probe);
      if ParamStr(2)='native' then begin
        L.RegisterModule('nativeprobe',[],1,nil,nil,@NativeProbe);
        with TAttached.Create do try
          programs := L;
          run;
        finally Free end;
        WriteLn('Native Tasks and Threads interfaces OK');
        Exit;
      end;
      if ParamStr(2)='graphedge' then
      begin
        L.RegisterModule('graphedge',[],0,nil,nil,@GraphEdges);
        L.Start(K,'graphedge');
      end
      else if ParamStr(2)='textedge' then
      begin
        L.RegisterModule('textedge',[],0,nil,nil,@TextEdges);
        L.Start(K,'textedge');
      end
      else if ParamStr(2)='ioedge' then
      begin
        L.RegisterModule('ioedge',[],0,nil,nil,@IOEdges);
        L.Start(K,'ioedge');
      end
      else if ParamStr(2)='execedge' then
      begin
        L.RegisterModule('execedge',[],0,nil,nil,@ExecEdges);
        L.Start(K,'execedge');
      end
      else if ParamStr(2)='fsedge' then
      begin
        Disk.AddDevice('xd3',ParamStr(1),'',True);
        L.RegisterModule('fsedge',[],0,nil,nil,@FileEdges);
        L.Start(K,'fsedge');
      end
      else if ParamStr(2)='fileref' then
      begin
        L.RegisterModule('fileref',[],0,nil,nil,@FileReference);
        L.Start(K,'fileref');
      end
      else if ParamStr(2)='schedref' then
      begin
        L.RegisterModule('schedref',[],0,nil,nil,@SchedulerReference);
        L.Start(K,'schedref');
      end
      else L.Start(K,'parent');
    finally
      L.Free;
    end;
    K.Run;
    Check(K.LiveCount=0,'leaked process');
  finally
    K.Free;
  end;
end.

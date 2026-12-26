program TestBIO;
{$mode objfpc}{$H+}
uses cthreads, ExKernel, ExStdIO, ExStreams, ExMxRuntime, SysUtils, ExBIO, ExFiles, ExFileSystem, ExFileTypes, ExDefErrors, ExUsers;

procedure Check(Ok: Boolean; const What: string);
begin
  if not Ok then raise Exception.Create(What);
end;

procedure Test(First,Second: TExFiles);
var F,R,W: TExBIO;
    Buf: array[0..7] of Byte;
    I: Integer;

  procedure Report(Code: Cardinal; Transfer: Boolean);
  var Expected,Actual: string;
      N: Integer;
  begin
    if Transfer then N := F.IoLen else N := 0;
    ReadLn(Expected);
    Actual := Format('%d %d %d %d',[Int64(Code),F.Position,F.Eof,N]);
    Check(Actual = Expected,'VM expected '+Expected+', got '+Actual);
  end;

begin
  F := TExBIO.Create(First);
  R := TExBIO.Create(Second);
  W := TExBIO.Create(Second);
  try
    Check(F.Open('bio.tmp','rw',True)=K_ok,'create');
    for I := 0 to 5 do Buf[I] := Ord('a')+I;
    Report(F.Write(Buf,6),True);
    Report(F.Seek(-3,1),False);
    Report(F.Write(Buf,2),True);
    Report(F.Seek(-2,2),False);
    Report(F.Read(Buf,4),True);
    Check((Buf[0]=Ord('b')) and (Buf[1]=Ord('f')),'overwrite');
    Report(F.Seek(-1,0),False);
    Report(F.Cut(3),False);
    Report(F.Extend(8192),False);
    Report(F.SetEnd(5),False);
    Check(F.Close=K_ok,'commit');
    Check(R.Open('bio.tmp','x')=K_ok,'open command file');
    Check(R.Read(Buf,1)=K_sec_vio,'execute descriptor cannot read');
    Check(R.Write(Buf,1)=K_sec_vio,'execute descriptor cannot write');
    Check(R.ChangeMode('r')=K_ok,'switch command file to read');
    Check(R.Close=K_ok,'close command file');
    Report(F.Open('bio.tmp','a'),False);
    Report(F.Write(Buf,1),True);
    Check(EOF,'extra VM rows');
    Check(F.Read(Buf,1)=K_sec_vio,'read append-only');
    Check(R.Open('bio.tmp','r')=K_ok,'reader');
    Check(R.Write(Buf,1)=K_sec_vio,'write read-only');
    Check(W.Open('bio.tmp','rw')=K_busy,'two writers');
    Check(Second.Change(ckRemove,'bio.tmp','')=K_busy,'unlink open file');
    Check(R.Eof=5,'unflushed size visible');
    Check(F.Flush=K_ok,'flush');
    Check(R.Eof=6,'reader missed new size');
    Check(R.Read(Buf,6)=K_ok,'read committed data');
    Check((Buf[3]=0) and (Buf[4]=0) and (Buf[5]=Ord('b')),'truncated bytes reappeared');
    Check(F.Seek(10,0)=K_ok,'seek beyond end');
    Check(F.Write(Buf,1)=K_ok,'write after gap');
    Check(F.Close=K_ok,'close after gap');
    Check(F.Seek(0,0)=K_bad_desc,'seek closed');
    Check(R.Read(Buf,5)=K_ok,'gap read');
    Check((Buf[0]=0) and (Buf[3]=0) and (Buf[4]=Ord('a')),'gap');
    Check(W.Open('bio.tmp','m')=K_ok,'unlock');
    Check(W.Seek(1,3)=K_bad_parm,'invalid origin');
    Check(W.Seek(High(Integer),0)=K_ok,'large offset');
    Check(W.Seek(1,1)=K_bad_parm,'offset overflow');
    Check(W.Write(Buf,1)=K_too_large,'oversize write');
    Check(W.Cut(0)=K_ok,'truncate pending');
    W.Free;
    W := nil;
    Check(R.Eof=11,'uncommitted truncate');
    Check(R.Close=K_ok,'close reader');
    Check(F.Open('bio.tmp','w')=K_ok,'reopen');
    Check(F.Eof=11,'w implicitly truncated');
    Check(F.Cut(2)=K_ok,'truncate');
    Check(F.Extend(8192)=K_ok,'reserve');
    Check(F.Close=K_ok,'flush reservation');
    Check(F.Open('early.tmp','rw',True)=K_ok,'create deferred file');
    Check(F.Link('early.tmp',False)=K_ok,'publish deferred name once');
    Check(F.Link('early.tmp',False)=K_duplicate,'reject second publication');
    Check(F.Close=K_ok,'close explicitly linked file');
    Check(F.Open('','r')=K_bad_name,'opening an unnamed path');
    Check(F.Open('','rw',True)=K_ok,'anonymous file');
    Check(F.Extend(8192)=K_ok,'reserve anonymous space');
    Buf[0]:=93;
    Check(F.Write(Buf,1)=K_ok,'write anonymous file');
    Check(F.Seek(0,0)=K_ok,'rewind anonymous file');
    Buf[0]:=0;
    Check((F.Read(Buf,1)=K_ok) and (Buf[0]=93),'read anonymous file');
    Check(F.SetEnd(5000)=K_ok,'grow anonymous file');
    Check((F.Cut(1)=K_ok) and (F.Eof=1),'cut anonymous file');
    Check(F.Dup(W)=K_ok,'duplicate anonymous file');
    Check(F.Close=K_ok,'close first reference');
    Check(W.Eof=1,'anonymous inode outlives first descriptor');
    Check(W.Close=K_ok,'discard on last close');
    Check((First.OpenCount=0) and (Second.OpenCount=0),'descriptor leak');
  finally
    F.Free;
    R.Free;
    W.Free;
  end;
end;

procedure TestStreams(Files: TExFiles);
var Redirect: TRedirect;
    IO: TExStdIO;
    Std: TStandardStreams;
    Line: array[0..5] of AnsiChar;
    Ch: AnsiChar;
begin
  Redirect := Default(TRedirect);
  Redirect.Output := 'stdio.tmp';
  IO := TExStdIO.Create(Files,Redirect);
  Std := TStandardStreams.Create(IO,Files);
  try
    IO.Open(nil,False);
    Check(not Std.IsTTY(IO.Output),'file is not a terminal');
    Std.WriteString('abc'#0'ignored');
    Check(Std.Done and (Std.IoLen=3),'string terminator');
    Std.WriteLn;
    Std.Print(MxChars('%02d'),[7]);
    Std.Write(#10);
    Std.Write('x');
    Std.PError(K_no_entry,MxChars('%%s'),[]);
    Check(Std.Done and (Std.IoLen>0),'perror');
    IO.Commit;
  finally
    Std.Free;
    IO.Free;
  end;
  Redirect.Input := Redirect.Output;
  Redirect.Output := '';
  IO := TExStdIO.Create(Files,Redirect);
  Std := TStandardStreams.Create(IO,Files);
  try
    IO.Open(nil,False);
    Std.ReadString(Line);
    Check((PAnsiChar(@Line[0])='abc') and (Std.IoLen=4),'Kronos line');
    Std.ReadString(Line);
    Check((PAnsiChar(@Line[0])='07') and (Std.IoLen=3),'LF line');
    Std.Read(Ch);
    Check((Ch='x') and (Std.IoLen=1),'read one');
    Std.ReadString(Line);
    Check(Std.IoLen=6,'full buffer');
    repeat Std.Read(Ch) until not Std.Done;
    Check((Ch=#28) and (Std.Error=K_no_data) and (Std.IoLen=0),'read EOF');
    Std.ReadString(Line);
    Check((Line[0]=#28) and (Std.IoLen=0) and Std.Done,'readstr EOF');
    Check(Std.Error=K_no_data,'readstr retains last error');
    IO.Commit;
  finally
    Std.Free;
    IO.Free;
  end;
end;

procedure TestDup(A,B: TExFiles);
var Original,Dup,Reader: TExBIO;
    Buf: array[0..2] of Byte;
    Value,Number: Cardinal;
    I: Integer;
begin
  Original := TExBIO.Create(A);
  Reader := TExBIO.Create(B);
  Dup := nil;
  try
    Check(Reader.Open('discard','w',True)=K_ok,'pending');
    Check(Reader.SetAttr(3,999)=K_ok,'pending timestamp');
    FreeAndNil(Reader);
    Reader := TExBIO.Create(B);
    Check(Reader.Open('discard','r')=K_no_entry,'discard pending file');
    Check(Original.Open('shared','m',True)=K_ok,'create shared');
    Buf[0] := 10; Buf[1] := 11; Buf[2] := 12;
    Check(Original.Write(Buf,3)=K_ok,'shared data');
    Check(Original.Seek(1,0)=K_ok,'position');
    Check((Original.Dup(Dup)=K_ok) and Original.Equal(Dup),'dup');
    Check((Dup.Position=1) and (Dup.Write(Buf,1)=K_ok) and (Original.Position=1),'independent offsets');
    Check((Original.Read(Buf,2)=K_ok) and (Buf[0]=10) and (Buf[1]=12),'shared buffer');
    Check(Original.SetAttr(2,123)=K_ok,'pending creation time');
    Check((Dup.GetAttr(2,Value)=K_ok) and (Value=123),'pending timestamp visible');
    Check(Original.Close=K_ok,'close first');
    Check((Dup.GetAttr(2,Value)=K_ok) and (Value=123),'creation persisted');
    Check(Reader.Open('shared','m')=K_busy,'duplicate retains writer');
    Check((Dup.SetAttr(2,123)=K_ok) and (Dup.SetAttr(3,456)=K_ok),'set dates');
    Check(Dup.SetAttr(1,0)=K_bad_parm,'immutable inode');
    Check(Dup.Close=K_ok,'close last');
    Check(A.Change(ckLink,'shared','alias')=K_ok,'link');
    Check((Original.Open('alias','r')=K_ok) and (Dup.Open('shared','r')=K_ok) and
          Original.Equal(Dup),'equal by inode');
    for I := 0 to 6 do Check(Original.GetAttr(I,Value)=K_ok,'attribute '+IntToStr(I));
    Check((Original.GetAttr(0,Value)=K_ok) and (Value=2),'links');
    Check((Original.GetAttr(1,Number)=K_ok) and (Dup.GetAttr(1,Value)=K_ok) and (Value=Number),'inode');
    Check((Original.GetAttr(2,Value)=K_ok) and (Value=123),'creation');
    Check((Original.GetAttr(3,Value)=K_ok) and (Value=456),'modification');
    Check((Dup.SetAttr(3,789)=K_ok) and (Original.GetAttr(3,Value)=K_ok) and (Value=789),'visible by link');
    Check((Original.Close=K_ok) and (Original.GetAttr(1,Value)=K_bad_desc),'stale handle');
    Check(Dup.Close=K_ok,'close alias');
  finally Dup.Free; Reader.Free; Original.Free end;
end;

procedure TestOwner(const Volume: IExVolume; Root: TExFiles);
var Node: TFileNode;
    User: TExFiles;
    F: TExBIO;
    Value: Cardinal;
begin
  Check(Root.Stat('shared',Node)=K_ok,'read owner');
  Check(Root.Protect(Node,0,False)=K_ok,'allow public read');
  User := TExFiles.Create(Volume,PackUser(9,7,False));
  F := TExBIO.Create(User);
  try
    Check(F.Open('alias','r')=K_ok,'read through alias');
    Check(F.SetAttr(3,111)=K_sec_vio,'deny nonowner');
    Check((F.GetAttr(3,Value)=K_ok) and (Value=789),'unchanged date');
    Check(Root.Protect(Node,User.User,True)=K_ok,'transfer ownership');
    Check((F.GetAttr(5,Value)=K_ok) and (Value=9),'new uid');
    Check((F.GetAttr(4,Value)=K_ok) and (Value=7),'new gid');
    Check(F.SetAttr(3,111)=K_ok,'new owner sets date');
    Check((Root.Stat('shared',Node)=K_ok) and (Node.Modified=111),'date through other name');
    Check(F.Close=K_ok,'close');
  finally F.Free; User.Free end;
end;

var LockFiles: array[0..1] of TExBIO;
    HandedOff: Boolean;

procedure LockTask(K: TExKernel; Id: Cardinal);
var F: TExBIO;
begin
  F := LockFiles[Id];
  if Id=0 then
  begin
    Check(F.Lock(K,0)=K_ok,'initial lock');
    Check(F.Lock(K,0)=K_ok,'recursive lock');
    K.Delay(3);
    Check(F.Unlock(K)=K_ok,'release recursive level');
    K.Delay(2);
    { Exit with one level held. The scheduler must wake the waiter. }
  end
  else
  begin
    Check(F.Unlock(K)=K_inv_op,'non-owner unlock');
    Check(F.Lock(K,0)=K_time_out,'try lock through link');
    Check((F.Lock(K,2)=K_time_out) and (K.Timer=2),'lock deadline');
    Check((F.Lock(K,-1)=K_ok) and (K.Timer=5),'exit releases lock');
    Check(F.Unlock(K)=K_ok,'release after handoff');
    HandedOff := True;
  end;
end;

procedure TestLocks(A,B: TExFiles);
var K: TExKernel;
begin
  K := TExKernel.Create;
  LockFiles[0] := TExBIO.Create(A);
  LockFiles[1] := TExBIO.Create(B);
  try
    Check(LockFiles[0].Lock(K,0)=K_bad_desc,'closed lock');
    Check(LockFiles[0].Open('shared','r')=K_ok,'lock source');
    Check(LockFiles[1].Open('alias','r')=K_ok,'lock alias');
    K.Spawn(@LockTask,0);
    K.Spawn(@LockTask,1);
    K.Run;
    Check(HandedOff,'missing lock handoff');
  finally
    LockFiles[1].Free;
    LockFiles[0].Free;
    K.Free;
  end;
end;

procedure TestDirectories(A: TExFiles);
var F,D: TExBIO;
    P: TExPaths;
    Found: string;
    Name: UTF8String;
    Mode: Cardinal;
    More: Boolean;
    Start: Integer;

  procedure Expect(const Expected: string; Flags: Cardinal);
  begin
    Check((D.GetEntry(Name,Mode,More)=K_ok) and More and (Name=Expected)
          and (Mode=Flags),'directory entry '+Expected+' got '+Name);
  end;

begin
  Start := A.OpenCount;
  D := TExBIO.Create(A);
  F := TExBIO.Create(A);
  P := TExPaths.Create(A);
  try
    Check(A.Change(ckMkdir,'','walk')=K_ok,'make walk');
    Check(A.Change(ckMkdir,'','walk/z')=K_ok,'make z');
    Check(A.Change(ckMkdir,'','walk/w')=K_ok,'make w');
    Check(A.CreateData('walk/b',nil,0,True)=K_ok,'hidden b');
    Check(A.CreateData('walk/a',nil,0)=K_ok,'visible a');
    Check(D.OpenDirectory('walk')=K_ok,'open walk');
    Check(D.RestartWalk=K_inv_op,'restart before walk');
    Check(D.DirWalk(SortName or SortDirsFirst)=K_ok,'sort');
    Check(D.DirWalk(0)=K_busy,'already walking');
    Expect('w',1); Expect('z',1); Expect('a',0); Expect('b',2);
    Check((D.GetEntry(Name,Mode,More)=K_ok) and not More,'walk end');
    Check(A.CreateData('walk/c',nil,0)=K_ok,'add c');
    Check(D.RestartWalk=K_ok,'restart');
    Expect('w',1); Expect('z',1); Expect('a',0); Expect('b',2);
    Check((D.GetEntry(Name,Mode,More)=K_ok) and not More,'snapshot');
    Check(D.EndWalk=K_ok,'stop');
    Check(D.DirWalk(SortName or SortDirsFirst or SortReverse)=K_ok,'reverse');
    Expect('z',1); Expect('w',1); Expect('c',0); Expect('b',2); Expect('a',0);
    Check(D.EndWalk=K_ok,'stop again');
    Check(D.DirWalk(SortName)=K_ok,'names only');
    Expect('a',0); Expect('b',2); Expect('c',0); Expect('w',1); Expect('z',1);
    Check(D.Close=K_ok,'automatic end');
    Check(D.GetEntry(Name,Mode,More)=K_bad_desc,'closed walk');
    P.OpenPaths('  missing  walk  . ');
    Check(P.Lookup(F,'a','r',Found)=K_ok,'path lookup');
    Check(F.DirWalk(0)=K_not_dir,'walk file');
    Check(F.Close=K_ok,'close a');
    Check(A.ChDir('walk/z')=K_ok,'change cwd');
    Check(P.Lookup(F,'b','r',Found)=K_ok,'cached directory');
    Check(F.Close=K_ok,'close b');
    Check(A.CreateData('local',nil,0)=K_ok,'local');
    Check(P.Lookup(F,'local','r',Found)=K_ok,'dynamic dot');
    Check(F.Close=K_ok,'close local');
    P.ClosePaths;
    Check(P.Lookup(F,'local','r',Found)=K_no_entry,'empty search');
    Check(P.Lookup(F,'/walk/c','r',Found)=K_ok,'absolute');
    Check(F.Close=K_ok,'close absolute');
    Check(A.ChDir('/')=K_ok,'restore root');
  finally P.Free; F.Free; D.Free end;
  Check(A.OpenCount=Start,'path handles');
end;

procedure TestBuffers(A,B: TExFiles);
var R,W: TExBIO;
    Data: array[0..2] of Byte;
begin
  R := TExBIO.Create(A);
  W := TExBIO.Create(B);
  try
    Check(R.Open('binary','r')=K_ok,'open buffered');
    Check(R.Buffers(2,1)=K_ok,'two pages');
    Check(R.Seek(4095,0)=K_ok,'page boundary');
    Check((R.Read(Data,3)=K_ok) and (Data[0]=255) and (Data[2]=1),'across pages');
    Check(W.Open('binary','m')=K_ok,'other writer');
    Check(R.ChangeMode('m')=K_busy,'exclusive writer');
    Data[0] := 42;
    Check(W.Seek(4095,0)=K_ok,'writer seek');
    Check(W.Write(Data,1)=K_ok,'writer update');
    Check(W.Close=K_ok,'publish');
    Data[0] := 0;
    Check(R.Seek(4095,0)=K_ok,'read again');
    Check((R.Read(Data,1)=K_ok) and (Data[0]=42),'invalidate cached page');
    Check(R.ChangeMode('m')=K_ok,'upgrade');
    Check(R.ChangeMode('r')=K_ok,'downgrade');
    Check(R.Write(Data,1)=K_sec_vio,'write disabled');
    Check(R.Close=K_ok,'close buffered');
  finally W.Free; R.Free end;
end;

procedure Run;
var Volume: IExVolume;
    Disk: TXDFileSystem;
    A,B: TExFiles;
begin
  Disk := TXDFileSystem.Create(ParamStr(1),True);
  Volume := Disk;
  A := TExFiles.Create(Volume);
  B := TExFiles.Create(Volume);
  try
    Test(A,B);
    Disk.SaveNew(ParamStr(2));
    TestStreams(A);
    TestDup(A,B);
    TestLocks(A,B);
    TestDirectories(A);
    TestOwner(Volume,A);
    TestBuffers(A,B);
  finally
    B.Free;
    A.Free;
  end;
end;

begin
  Run;
  WriteLn('BIO: 11 VM rows, walk, lookup, locks, writer exclusion, dup, attributes, shared reads, gaps and rollback OK');
end.

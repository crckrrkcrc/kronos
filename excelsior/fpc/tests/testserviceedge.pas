program TestServiceEdge;
{$mode objfpc}{$H+}{$C+}
uses cthreads, SysUtils, ExUsers, ExAccounts, ExFiles, ExFileSystem, ExBIO,
     ExShellLib, ExTskEnv, ExDefErrors;

procedure Sample(const Key: string; Value: Integer);
begin WriteLn(Key,' ',Value) end;

procedure Users;
var A: TAccounts; U: TUserRecord; S: RawByteString;
begin
  A := TAccounts.Create(nil);
  try
    U := Default(TUserRecord);
    U.Uid := 127; S := 'keep'; A.GetShell(U,S);
    Sample('unknown',Ord(U.Done)); Sample('kept',Ord(S='keep'));
    U.Gid := 127; U.Name := 'probe';
    A.SetUser(0,U,'first'); Assert(U.Done);
    A.SetUser(0,U,'second'#0'tail'); Assert(U.Done);
    Sample('users',A.Count);
    A.GetShell(U,S); Sample('command',Ord(S='second'));
    A.SetGroup(0,U); A.SetGroup(0,U);
    Sample('groups',A.GroupCount);
    A.FindUser(U); Sample('uid',U.Uid); Sample('gid',U.Gid);
    A.GetUser(0,U); Sample('group',U.Gid);
  finally A.Free end;
end;

procedure Devices;
var Disk: TXDFileSystem; V: IExVolume; Files: TExFiles; F: TExBIO; N: Integer;
begin
  Disk := TXDFileSystem.Create(ParamStr(1)); V := Disk;
  Disk.AddDevice('xd3',ParamStr(1),'build/files/service-xd3.dsk',True);
  Files := TExFiles.Create(V);
  F := TExBIO.Create(Files);
  try
    Assert(F.Open('/dev/xd3','r')=K_ok);
    Sample('readcut',F.Cut(1)); Sample('readextend',F.Extend(1)); Sample('readend',F.SetEnd(1));
    Assert(F.Close=K_ok);
    Assert(F.Open('/dev/xd3','m')=K_ok);
    N := F.Eof;
    Sample('cut',F.Cut(1)); Sample('extend',F.Extend(1)); Sample('end',F.SetEnd(1));
    Sample('size',Ord(N=F.Eof));
    Assert(F.Close=K_ok);
  finally F.Free; Files.Free end;
end;

procedure Prompts;
var Env: TExEnvironment; S: RawByteString; Ins,Bell: Boolean;
begin
  Env := TExEnvironment.Create;
  try
    Env.Put('USER','probe'); Env.Put('CD','/one/two');
    Env.Put('PROMPT','%? %/ %p %% %x');
    Env.Put('INSERT','0'); Env.Put('BELL','1');
    ReadPrompt(Env,S,Ins,Bell);
    Sample('prompt',Ord(S='probe two /one/two % %x'));
    Sample('insert',Ord(Ins)); Sample('bell',Ord(Bell));
    Env.Put('CD','/012345678901234567890123456789012345'); Env.Put('PROMPT','%/');
    ReadPrompt(Env,S,Ins,Bell); Sample('long',Ord(S='5678901234567890123456789012345'));
    Env.Remove('PROMPT'); ReadPrompt(Env,S,Ins,Bell); Sample('absent',Ord(S=''));
  finally Env.Free end;
end;

begin
  Users;
  Devices;
  Prompts;
end.

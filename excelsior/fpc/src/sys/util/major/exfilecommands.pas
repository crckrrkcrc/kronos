unit ExFileCommands;
{$mode objfpc}{$H+}
interface
uses SysUtils, ExLoader;

procedure ListFiles(T: TExTask; const Args: TStringArray);

implementation
uses Classes, ExFsWalk, ExCommand, ExFiles, ExFileTypes, ExUsers, ExStdIO;

type TListOptions = record
  All, Reverse, LongForm, Names, DirsOnly, FilesOnly: Boolean;
end;

function ParseList(const Args: TStringArray; out Options: TListOptions): Integer;
var J: Integer;
    S: string;
begin
  Options := Default(TListOptions);
  Result := 0;
  while Result <= High(Args) do
  begin
    S := Args[Result];
    if (S = '') or (S[1] <> '-') then Break;
    Inc(Result);
    if S = '--' then Break;
    for J := 2 to Length(S) do
      case S[J] of
        '1': ;
        'a': Options.All := True;
        'r': Options.Reverse := True;
        'l': Options.LongForm := True;
        'u': begin Options.Names := True; Options.LongForm := True end;
        'D': Options.DirsOnly := True;
        'F': Options.FilesOnly := True;
      else raise ECommandError.Create('unknown ls option: ' + S[J]);
      end;
  end;
  if Options.DirsOnly and Options.FilesOnly then raise ECommandError.Create('ls: -D and -F cannot be combined');
end;

function Describe(const Node: TFileNode; const Options: TListOptions): UTF8String;
var Code: TUserCode;
    Owner,Group: string;
begin
  Result := Node.Name;
  if Node.Kind = nkDirectory then Result := Result + '/';
  if not Options.LongForm then Exit;
  Code := Node.Protection shr 16;
  if Options.Names then
  begin
    Owner := Accounts.UserName(UserId(Code));
    Group := Accounts.GroupName(GroupId(Code));
  end
  else
  begin
    Owner := IntToStr(UserId(Code));
    Group := IntToStr(GroupId(Code));
  end;
  Result := Rights(Node.Protection) + #9 + Owner + #9 + Group + #9 +
            IntToStr(Node.Size) + #9 + Result;
end;

procedure ListFiles(T: TExTask; const Args: TStringArray);
var Options: TListOptions;
    First: Integer;

  procedure Show(const Path: UTF8String);
  var H: TExHandle;
      Entries: TDirectory;
      Order: TList;
      I,Index: Integer;
      Prefix: UTF8String;
  begin
    Check(T.Files.OpenDir(Path,H),Path);
    try
      Check(T.Files.ReadDir(H,Entries),Path);
    finally
      T.Files.Close(H);
    end;
    Order := TList.Create;
    try
      for I := 0 to High(Entries) do
      begin
        if Entries[I].Hidden and not Options.All then Continue;
        if Options.DirsOnly and (Entries[I].Kind <> nkDirectory) then Continue;
        if Options.FilesOnly and (Entries[I].Kind = nkDirectory) then Continue;
        Order.Add(@Entries[I]);
      end;
      Order.Sort(@CompareNodes);
      Prefix := Path;
      if Prefix[Length(Prefix)] <> '/' then Prefix := Prefix + '/';
      T.IO.WriteLn(Prefix);
      for I := 0 to Order.Count-1 do
      begin
        if Options.Reverse then Index := Order.Count-1-I else Index := I;
        T.IO.WriteLn(Describe(PNode(Order[Index])^,Options));
        T.Kernel.Delay(0);
      end;
    finally
      Order.Free;
    end;
  end;

var I: Integer;
begin
  First := ParseList(Args,Options);
  if First > High(Args) then Show(T.Files.Cwd)
  else for I := First to High(Args) do Show(Args[I]);
end;
end.

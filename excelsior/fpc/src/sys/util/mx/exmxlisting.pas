unit ExMxListing;
{$mode objfpc}{$H+}
interface
uses Classes, SysUtils, ExKronos, ExMxRuntime, ExFsWalk, ExLexicon;

type
  TMxUser = record
    m_usr,m_gro: Integer;
    m_done: Boolean;
    m_name: RawByteString;
  end;
  TMxListing = class(TMxRuntime)
  private
    Objects: TFPList;
    Lex: TLexicon;
    Lookup: Integer;
    function ErrorText(Code: Integer): RawByteString;
  public
    const columns = 80;
          min_color = 0;
    var EName: RawByteString;
        ErrorPos: Integer;
    destructor Destroy; override;
    procedure Track(Obj: TObject);
    procedure Release(Obj: TObject);
    function LastError: Integer;
    function EncodeName(const Name: UTF8String): RawByteString;
    procedure Walk(out Tree: TWalkTree; const Pattern: RawByteString; FilesOnly: Boolean);
    function NextDir(var Tree: TWalkTree): Boolean;
    procedure DirPath(const Tree: TWalkTree; out Path: RawByteString);
    function Directory(const Tree: TWalkTree): TWalkNode;
    function NextEntry(var Tree: TWalkTree; out Name: RawByteString; out Mode: TExBits): Boolean;
    procedure FinishWalk(var Tree: TWalkTree);
    procedure OpenNode(const Dir: TWalkNode; out F: TWalkNode; const Name,Mode: RawByteString);
    procedure GetAttr(const F: TWalkNode; Attr: TWalkAttr; var Value: Integer); overload;
    procedure GetAttr(const F: TWalkNode; Attr: TWalkAttr; var Value: TExBits); overload;
    function NodeKind(const F: TWalkNode): TExBits;
    function NodeSize(const F: TWalkNode): Integer;
    procedure CloseNode(var F: TWalkNode);
    procedure GetUser(var U: TMxUser);
    procedure GetGroup(var U: TMxUser);
    function ListFlag(Prefix,Key: AnsiChar): Boolean;
    function ArgString(const Name: RawByteString; out Value: RawByteString): Boolean;
    procedure CopyText(out Dest: RawByteString; const S: RawByteString);
    procedure SubText(out Dest: RawByteString; const S: RawByteString; Start,Count: Integer);
    procedure AppendText(var Dest: RawByteString; const Fmt: RawByteString; const Args: array of const);
    procedure SetText(out Dest: RawByteString; const Fmt: RawByteString; const Args: array of const);
    procedure OutputText(const Fmt: RawByteString; const Args: array of const);
    procedure MessageText(out Dest: RawByteString; Code: Integer; const Fmt: RawByteString);
    procedure Report(Code: Integer; const Fmt: RawByteString; const Args: array of const);
    procedure set_cursor(Value: Integer);
    procedure set_awp(Value: Integer);
    procedure set_color(Value: Integer);
  end;

implementation
uses ExCommand, ExStdIO, ExUsers, ExDefErrors, ExFileTypes;

destructor TMxListing.Destroy;
var I: Integer;
begin
  if Objects <> nil then
    for I := 0 to Objects.Count-1 do TObject(Objects[I]).Free;
  Objects.Free;
  Lex.Free;
  inherited Destroy;
end;

procedure TMxListing.Track(Obj: TObject);
begin
  if Objects = nil then Objects := TFPList.Create;
  Objects.Add(Obj);
end;

procedure TMxListing.Release(Obj: TObject);
begin
  if Obj = nil then Exit;
  if Objects.Last = Pointer(Obj) then Objects.Delete(Objects.Count-1)
  else if Objects.Remove(Obj) < 0 then raise ECommandError.Create('invalid DISPOSE');
  Obj.Free;
end;

function TMxListing.LastError: Integer;
begin
  Result := Integer(Error);
end;

function TMxListing.EncodeName(const Name: UTF8String): RawByteString;
begin
  Result := EncodePath(Name);
end;

procedure TMxListing.Walk(out Tree: TWalkTree; const Pattern: RawByteString; FilesOnly: Boolean);
begin
  Error := Tree.Start(Pattern,FilesOnly,ErrorPos);
end;

function TMxListing.NextDir(var Tree: TWalkTree): Boolean;
begin
  Result := Tree.Advance(Task.Files,Error);
  EName := Tree.Path;
end;

procedure TMxListing.DirPath(const Tree: TWalkTree; out Path: RawByteString);
begin
  Path := Tree.Path;
end;

function TMxListing.Directory(const Tree: TWalkTree): TWalkNode;
begin
  Result := Default(TWalkNode);
  Result.Items := Tree.Entries;
  Lookup := High(Tree.Entries);
end;

function TMxListing.NextEntry(var Tree: TWalkTree; out Name: RawByteString; out Mode: TExBits): Boolean;
begin
  Result := Tree.Next(Name,Mode);
end;

procedure TMxListing.FinishWalk(var Tree: TWalkTree);
begin
  Tree := Default(TWalkTree);
end;

procedure TMxListing.OpenNode(const Dir: TWalkNode; out F: TWalkNode; const Name,Mode: RawByteString);
var I: Integer;
begin
  F := Default(TWalkNode);
  EName := Name;
  if Mode <> '' then begin Error := K_bad_parm; Exit end;
  Error := K_no_entry;
  { ls visits the directory snapshot in reverse insertion order. }
  for I := 1 to Length(Dir.Items) do
  begin
    if Lookup < 0 then Lookup := High(Dir.Items);
    F.Item := Dir.Items[Lookup];
    Dec(Lookup);
    if F.Item.SortKey <> Name then Continue;
    if CanRead(Task.Files.User,F.Item.Protection) then Error := K_ok
    else Error := K_sec_vio;
    Exit;
  end;
end;

procedure TMxListing.GetAttr(const F: TWalkNode; Attr: TWalkAttr; var Value: Integer);
begin
  Error := K_ok;
  case Attr of
    attr_links: Value := Integer(F.Item.Links);
    attr_inode: Value := Integer(F.Item.Number);
    attr_gid: Value := GroupId(F.Item.Protection shr 16);
    attr_uid: Value := UserId(F.Item.Protection shr 16);
    attr_ctime: Value := Integer(F.Item.Created);
    attr_wtime: Value := Integer(F.Item.Modified);
  else Error := K_bad_parm;
  end;
end;

procedure TMxListing.GetAttr(const F: TWalkNode; Attr: TWalkAttr; var Value: TExBits);
begin
  if Attr <> attr_pro then Error := K_bad_parm
  else begin Value := F.Item.Protection and $FFFF; Error := K_ok end;
end;

function TMxListing.NodeKind(const F: TWalkNode): TExBits;
begin
  if F.Item.Kind = nkEscape then Result := 32 else Result := 0;
end;

function TMxListing.NodeSize(const F: TWalkNode): Integer;
begin
  Result := Integer(F.Item.Size);
end;

procedure TMxListing.CloseNode(var F: TWalkNode);
begin
  F := Default(TWalkNode);
  Error := K_ok;
end;

procedure TMxListing.GetUser(var U: TMxUser);
begin
  try
    U.m_name := EncodePath(Accounts.UserName(U.m_usr));
    U.m_done := U.m_name <> IntToStr(U.m_usr);
  except on ECommandError do U.m_done := False end;
end;

procedure TMxListing.GetGroup(var U: TMxUser);
begin
  try
    U.m_name := EncodePath(Accounts.GroupName(U.m_gro));
    U.m_done := U.m_name <> IntToStr(U.m_gro);
  except on ECommandError do U.m_done := False end;
end;

function TMxListing.ListFlag(Prefix,Key: AnsiChar): Boolean;
begin
  Result := Task.Args.Flag(Prefix,Key);
  { The guest prints oldest first for -t, newest first for -tr.
    The translated times() partitions on greater-than, newest first. }
  if (Prefix = '-') and (Key = 'r') and Task.Args.Flag('-','t')
     and not Task.Args.Flag('-','s') then Result := not Result;
end;

function TMxListing.ArgString(const Name: RawByteString; out Value: RawByteString): Boolean;
var S: string;
begin
  Result := Task.Args.Value(Name,S);
  if Result then Value := S;
end;

procedure TMxListing.CopyText(out Dest: RawByteString; const S: RawByteString);
begin
  Dest := S;
end;

procedure TMxListing.SubText(out Dest: RawByteString; const S: RawByteString; Start,Count: Integer);
begin
  Dest := Copy(S,Start+1,Count);
end;

procedure TMxListing.AppendText(var Dest: RawByteString; const Fmt: RawByteString; const Args: array of const);
begin
  Dest := Dest + Render(MxChars(Fmt),Args);
end;

procedure TMxListing.SetText(out Dest: RawByteString; const Fmt: RawByteString; const Args: array of const);
begin
  Dest := Render(MxChars(Fmt),Args);
end;

procedure TMxListing.OutputText(const Fmt: RawByteString; const Args: array of const);
begin
  Task.IO.Write(DecodePath(Render(MxChars(Fmt),Args)));
end;

function TMxListing.ErrorText(Code: Integer): RawByteString;
begin
  if Lex = nil then Lex := TLexicon.Create;
  Result := Lex.MessageFor(Task.Files,Cardinal(Code));
end;

procedure TMxListing.MessageText(out Dest: RawByteString; Code: Integer; const Fmt: RawByteString);
begin
  Dest := Render(MxChars(Render(MxChars(Fmt),[])),[ErrorText(Code)]);
end;

procedure TMxListing.Report(Code: Integer; const Fmt: RawByteString; const Args: array of const);
var Msg: RawByteString;
begin
  Msg := Render(MxChars(Fmt),Args);
  Msg := StringReplace(Msg,'%s',ErrorText(Code),[]);
  raise ECommandError.Create(FileDiagnostic(Cardinal(Code),Trim(DecodePath(Msg))));
end;

{ Unix terminals manage wrapping and cursor placement. Keep plain text output. }
procedure TMxListing.set_cursor(Value: Integer);
begin end;
procedure TMxListing.set_awp(Value: Integer);
begin end;
procedure TMxListing.set_color(Value: Integer);
begin end;
end.

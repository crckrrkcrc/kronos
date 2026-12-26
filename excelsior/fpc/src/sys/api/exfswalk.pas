unit ExFsWalk;
{$mode objfpc}{$H+}{$modeswitch advancedrecords}
interface
uses ExRegExp, SysUtils, ExFiles, ExFileTypes, ExKronos;

type
  TWalkAttr = (attr_links,attr_inode,attr_gid,attr_uid,attr_pro,attr_ctime,attr_wtime);
  TWalkNode = record
    Items: TDirectory;
    Item: TFileNode;
  end;
  TGroups = array[0..9] of RawByteString;
  TPendingDir = record
    Path,Relative: RawByteString;
    Level: Integer;
    Groups: TGroups;
    Ancestors: array of QWord;
  end;
  TWalkTree = record
  private
    Parts: array of RawByteString;
    Stack: array of TPendingDir;
    Cursor: Integer;
    FileName,Original: RawByteString;
    FMode: TExBits;
    Expressions: array of TExpression;
    DirGroups: TGroups;
    Recursive,OnlyFiles: Boolean;
    procedure Push(const Path: RawByteString; Level: Integer; const Parent: TPendingDir;
                   Number: QWord);
  public
    Path,Relative: RawByteString;
    Entries: TDirectory;
    { The installed ls.cod iterates the prepended list backwards. }
    ForwardNames: Boolean;
    function Start(const Pattern: RawByteString; FilesOnly: Boolean; out ErrorPos: Integer): Cardinal;
    function Advance(Files: TExFiles; out Code: Cardinal): Boolean;
    function Substitute(const Pattern: RawByteString): RawByteString;
    procedure RestartDir;
    procedure RestartWalk;
    property EntryName: RawByteString read FileName;
    property EntryMode: TExBits read FMode;
    function Next(out Name: RawByteString; out Mode: TExBits): Boolean;
  end;

type PNode = ^TFileNode;
function JoinPath(const Base,Name: RawByteString): RawByteString;
function CompareNodes(A,B: Pointer): Integer;
function EncodePath(const Name: UTF8String): RawByteString;
function DecodePath(S: RawByteString): UTF8String;

function Matches(const Patt,Name: RawByteString): Boolean;

implementation
uses ExDefErrors, ExStdIO;

function CompareNodes(A,B: Pointer): Integer;
var Left,Right: PNode;
begin
  Left := A;
  Right := B;
  Result := Ord(Right^.Kind = nkDirectory) - Ord(Left^.Kind = nkDirectory);
  if Result = 0 then
  begin
    if Left^.SortKey > Right^.SortKey then Result := -1
    else if Left^.SortKey < Right^.SortKey then Result := 1;
  end;
end;

function EncodePath(const Name: UTF8String): RawByteString;
begin
  Result := Name;
  SetCodePage(Result,20866,True);
  if UTF8Encode(UnicodeString(Result)) <> Name then
    raise ECommandError.Create('path outside KOI8-R');
  SetCodePage(Result,DefaultSystemCodePage,False);
end;

function DecodePath(S: RawByteString): UTF8String;
begin
  SetCodePage(S,20866,False);
  Result := UTF8Encode(UnicodeString(S));
end;

function Matches(const Patt,Name: RawByteString): Boolean;
var I,J,Star,Resume: Integer;
    Hit: Boolean;
    C: AnsiChar;
begin
  I := 1; J := 1; Star := 0; Resume := 0;
  while J <= Length(Name) do
  begin
    Hit := False;
    if I <= Length(Patt) then
      case Patt[I] of
        '*': begin
          Inc(I); Star := I; Resume := J;
          Continue;
        end;
        '?': begin Hit := True; Inc(I) end;
        '[': begin
          Inc(I);
          while (I <= Length(Patt)) and (Patt[I] <> ']') do
          begin
            C := Patt[I]; Inc(I);
            if (I < Length(Patt)) and (Patt[I] = '-') and (Patt[I+1] <> ']') then
            begin
              if (Name[J] >= C) and (Name[J] <= Patt[I+1]) then Hit := True;
              Inc(I,2);
            end
            else if C = Name[J] then Hit := True;
          end;
          Inc(I);
        end;
      else
        Hit := Patt[I] = Name[J];
        Inc(I);
      end;
    if Hit then Inc(J)
    else if Star <> 0 then
    begin
      Inc(Resume);
      J := Resume;
      I := Star;
    end
    else Exit(False);
  end;
  while (I <= Length(Patt)) and (Patt[I] = '*') do Inc(I);
  Result := I > Length(Patt);
end;

procedure TWalkTree.Push(const Path: RawByteString; Level: Integer; const Parent: TPendingDir;
                         Number: QWord);
var N,I: Integer;
begin
  for I := 0 to High(Parent.Ancestors) do
    if Parent.Ancestors[I] = Number then Exit;
  N := Length(Stack);
  SetLength(Stack,N+1);
  Stack[N].Path := Path;
  if Recursive and (Level=High(Parts)) and (Level=Parent.Level) then
    Stack[N].Relative := JoinPath(Parent.Relative,ExtractFileName(Path))
  else Stack[N].Relative := '.';
  Stack[N].Level := Level;
  Stack[N].Groups := Parent.Groups;
  if Level>Parent.Level then
    for I := 0 to 9 do
      with Expressions[Parent.Level].Captures[I] do
        if (Count>0) and (Stack[N].Groups[I]='') then
          Stack[N].Groups[I] := Copy(ExtractFileName(Path),Offset+1,Count);
  Stack[N].Ancestors := Copy(Parent.Ancestors);
  I := Length(Parent.Ancestors);
  SetLength(Stack[N].Ancestors,I+1);
  Stack[N].Ancestors[I] := Number;
end;

function TWalkTree.Start(const Pattern: RawByteString; FilesOnly: Boolean;
                         out ErrorPos: Integer): Cardinal;
var I,J,N: Integer;
    BadPos: Integer;
begin
  Self := Default(TWalkTree);
  Original := Pattern;
  OnlyFiles := FilesOnly;
  ErrorPos := 0;
  if Pattern = '' then Exit(K_bad_parm);
  SetLength(Stack,1);
  Stack[0].Relative := '.';
  I := 1;
  if Pattern[1] = '/' then begin Stack[0].Path := '/'; Inc(I) end
  else Stack[0].Path := '.';
  repeat
    J := I;
    ErrorPos := J-1;
    while (I <= Length(Pattern)) and (Pattern[I] <> '/') do Inc(I);
    if (J = I) and (I <= Length(Pattern)) then
    begin
      if Recursive then Exit(K_bad_parm);
      Recursive := True;
    end
    else
    begin
      if Recursive and (I <= Length(Pattern)) then Exit(K_bad_parm);
      N := Length(Parts);
      SetLength(Parts,N+1);
      if I = J then Parts[N] := '*' else Parts[N] := Copy(Pattern,J,I-J);
      SetLength(Expressions,N+1);
      if not Expressions[N].Compile(Parts[N],BadPos) then
      begin
        ErrorPos := J-1+BadPos;
        Exit(K_bad_parm);
      end;
    end;
    Inc(I);
  until I > Length(Pattern)+1;
  Result := K_ok;
end;

function JoinPath(const Base,Name: RawByteString): RawByteString;
begin
  if Base = '.' then Exit(Name);
  if Base = '/' then Exit('/' + Name);
  Result := Base + '/' + Name;
end;

function TWalkTree.Advance(Files: TExFiles; out Code: Cardinal): Boolean;
var Pending: TPendingDir;
    H: TExHandle;
    I,Level: Integer;
    Final: Boolean;
begin
  Code := K_ok;
  while Length(Stack) > 0 do
  begin
    ExCheckpoint;
    Pending := Stack[High(Stack)];
    SetLength(Stack,High(Stack));
    Level := Pending.Level;
    Path := Pending.Path;
    Relative := Pending.Relative;
    if Relative='' then Relative := '.';
    RestartDir;
    DirGroups := Pending.Groups;
    while (Level < High(Parts)) and Expressions[Level].Constant and
          (Pos('$',Parts[Level])=0) and (Pos('\',Parts[Level])=0) and
          (Pos('(',Parts[Level])=0) do
    begin
      Path := JoinPath(Path,Parts[Level]);
      Inc(Level);
    end;
    Code := Files.OpenDir(DecodePath(Path),H);
    if Code <> K_ok then Exit(False);
    try
      Code := Files.ReadDir(H,Entries);
      if Code <> K_ok then Exit(False);
    finally
      Files.Close(H);
    end;
    { The original ls prepends entries, reversing the BIO walk order. }
    SortEntries(Entries,SortName or SortDirsFirst,True);
    Pending.Level := Level;
    Final := Level = High(Parts);
    if not Final or Recursive then
    begin
      for I := High(Entries) downto 0 do
        if (Entries[I].Kind = nkDirectory) and (Final or Expressions[Level].Match(Entries[I].SortKey)) then
          Push(JoinPath(Path,Entries[I].SortKey),Level+Ord(not Final),Pending,(QWord(Entries[I].Device) shl 32) or Entries[I].Number);
    end;
    Cursor := 0;
    if Final then Exit(True);
  end;
  Result := False;
end;

function TWalkTree.Substitute(const Pattern: RawByteString): RawByteString;
var I,N: Integer;
begin
  Result := '';
  I := 1;
  while I<=Length(Pattern) do
  begin
    if (I<Length(Pattern)) and (Pattern[I]='\') and (Pattern[I+1]='$') then
    begin Result += '$'; Inc(I,2) end
    else if (I<Length(Pattern)) and (Pattern[I]='$') then
    begin
      case Pattern[I+1] of
        '.': Result += FileName;
        '@': Result += Relative;
        '0'..'9': begin
          N := Ord(Pattern[I+1])-Ord('0');
          with Expressions[High(Parts)].Captures[N] do
            if (FileName<>'') and (Count>0) then Result += Copy(FileName,Offset+1,Count)
            else Result += DirGroups[N];
        end;
      else Result += '$'; Inc(I); Continue end;
      Inc(I,2);
    end
    else begin Result += Pattern[I]; Inc(I) end;
  end;
end;

function TWalkTree.Next(out Name: RawByteString; out Mode: TExBits): Boolean;
var Item: TFileNode;
begin
  while Cursor < Length(Entries) do
  begin
    if ForwardNames then Item := Entries[High(Entries)-Cursor] else Item := Entries[Cursor];
    Inc(Cursor);
    if OnlyFiles and (Item.Kind = nkDirectory) then Continue;
    if not Expressions[High(Parts)].Match(Item.SortKey) then Continue;
    Name := Item.SortKey;
    FileName := Name;
    Mode := ExFileTypes.EntryMode(Item);
    FMode := Mode;
    Exit(True);
  end;
  Result := False;
end;

procedure TWalkTree.RestartDir;
begin
  Cursor := 0;
  FileName := '';
  FMode := 0;
end;

procedure TWalkTree.RestartWalk;
var Saved: RawByteString;
    ForwardOrder: Boolean;
    Err: Integer;
begin
  Saved := Original;
  ForwardOrder := ForwardNames;
  Start(Saved,OnlyFiles,Err);
  ForwardNames := ForwardOrder;
end;
end.

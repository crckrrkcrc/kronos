function TTaskImports.WalkCall(const Name: string; const A: array of ICell): ICell;
var Entry: RawByteString;
    Mode: TExBits;
begin
  Result := nil;
  case Name of
    'fsWalk.substitute': A[2].V.Put(TextValue(DecodePath(Tree.Substitute(EncodePath(A[1].V.AsText)))));
    'fsWalk.walk': WalkError := Tree.Start(EncodePath(A[1].V.AsText),A[2].V.Truth,WalkPos);
    'fsWalk.next_dir': begin
      CurrentPath := '';
      Result := Bool(Tree.Advance(Task.Files,WalkError));
    end;
    'fsWalk.dir': Result := Num(-3);
    'fsWalk.dpath': A[1].V.Put(TextValue(DecodePath(Tree.Path)));
    'fsWalk.dname': A[1].V.Put(TextValue(DecodePath(ExtractFileName(Tree.Path))));
    'fsWalk.fname': A[1].V.Put(TextValue(DecodePath(Tree.EntryName)));
    'fsWalk.fmode': A[1].V.N := Tree.EntryMode;
    'fsWalk.restart_dir': begin Tree.RestartDir; CurrentPath := '' end;
    'fsWalk.restart_walk': begin Tree.RestartWalk; CurrentPath := ''; WalkError := K_ok end;
    'fsWalk.next_entry': begin
      Result := Bool(Tree.Next(Entry,Mode));
      if Result.V.Truth then
      begin
        CurrentPath := DecodePath(JoinPath(Tree.Path,Entry));
        A[1].V.Put(TextValue(DecodePath(Entry)));
        A[2].V.N := Mode;
      end;
    end;
    'fsWalk.fpath': A[1].V.Put(TextValue(CurrentPath));
    'fsWalk.dispose': begin Tree := Default(TWalkTree); CurrentPath := '' end;
  end;
end;

procedure TTaskImports.RunTemplate(const Expanded: string);
var Template: string;
    Tokens: TStringArray;
    Redir: TRedirect;
    I: Integer;
begin
  { Parse before substitution so a filename cannot introduce shell syntax. }
  if not Task.Args.Value('cmd',Template) or
     (StringReplace(Template,'%s',CurrentPath,[rfReplaceAll])<>Expanded) then
    raise ECommandError.Create('find: invalid command expansion');
  Tokens := SplitCommand(Template,Redir);
  if (Length(Tokens)=0) or (Pos('%s',Tokens[0])<>0) or
     (Redir.Input<>'') or (Redir.Output<>'') then
    raise ECommandError.Create('find: expected a fixed command without redirection');
  for I := 1 to High(Tokens) do
    Tokens[I] := StringReplace(Tokens[I],'%s',CurrentPath,[rfReplaceAll]);
  Task.RunChild(Tokens[0],System.Copy(Tokens,1,Length(Tokens)-1),Redir);
end;

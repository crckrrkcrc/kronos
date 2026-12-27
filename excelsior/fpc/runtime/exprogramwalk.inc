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

procedure RunTemplate(Task: TExTask; const CurrentPath,Expanded: string);
var Template: string;
    Tokens: TStringArray;
    Redir: TRedirect;
    I,Budget: Integer;

  { A forged USR request may supply a tiny Expanded and a template with
    thousands of substitutions. Bound the expansion before allocating it. }
  function MatchesExpansion: Boolean;
  var T,P,N: Integer;
  begin
    T := 1;
    P := 1;
    while T<=Length(Template) do begin
      if (Template[T]='%') and (T<Length(Template)) and (Template[T+1]='s') then begin
        N := Length(CurrentPath);
        if (N>Length(Expanded)-P+1) or
           ((N>0) and not CompareMem(@Expanded[P],@CurrentPath[1],N)) then Exit(False);
        Inc(P,N);
        Inc(T,2)
      end else begin
        if (P>Length(Expanded)) or (Expanded[P]<>Template[T]) then Exit(False);
        Inc(P);
        Inc(T)
      end
    end;
    Result := P=Length(Expanded)+1
  end;

  procedure ReserveArgument(const Token: string);
  var J: Integer;
  begin
    J := 1;
    while J<=Length(Token) do begin
      if (Token[J]='%') and (J<Length(Token)) and (Token[J+1]='s') then begin
        Dec(Budget,Length(CurrentPath));
        Inc(J,2)
      end else begin
        Dec(Budget);
        Inc(J)
      end;
      if Budget<0 then raise ECommandError.Create('find: command too long')
    end
  end;

begin
  { Parse before substitution so a filename cannot introduce shell syntax. }
  if not Task.Args.Value('cmd',Template) or (Pos('%s',Template)=0) or not MatchesExpansion then
    raise ECommandError.Create('find: invalid command expansion');
  Tokens := SplitCommand(Template,Redir);
  if (Length(Tokens)=0) or (Pos('%s',Tokens[0])<>0) or
     (Redir.Input<>'') or (Redir.Output<>'') then
    raise ECommandError.Create('find: expected a fixed command without redirection');
  { Quotes may join two halves of a placeholder. Check the actual tokens
    before replacement as well as the original command. }
  Budget := 128*1024-Length(Tokens[0])-Length(Tokens);
  if Budget<0 then raise ECommandError.Create('find: command too long');
  for I := 1 to High(Tokens) do ReserveArgument(Tokens[I]);
  for I := 1 to High(Tokens) do
    Tokens[I] := StringReplace(Tokens[I],'%s',CurrentPath,[rfReplaceAll]);
  Task.RunChild(Tokens[0],System.Copy(Tokens,1,Length(Tokens)-1),Redir);
end;

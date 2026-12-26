type
  TFormatSink = record
    Param,Writer: ICell;
  end;
  PFormatSink = ^TFormatSink;

procedure WriteFormatChunk(Context: Pointer; const Data: array of TExChar; Start,Count: TExInteger);
var Buffer: ICell;
    I: Integer;
begin
  Buffer := Vector(Length(Data),Character(0));
  for I := Start to Start+Count-1 do Buffer.V.Item(I).V.N := Ord(Data[I]);
  with PFormatSink(Context)^ do Writer.V.Invoke([Param,Buffer,Num(Start),Num(Count)]);
end;

function CharBuffer(const Value: ICell): TMxString;
var I: Integer;
begin
  if Value.V.Kind='CHAR' then Exit(MxChars(Value.V.AsText));
  Result := nil;
  SetLength(Result,Value.V.Count);
  for I := 0 to High(Result) do Result[I] := TExChar(Value.V.Item(I).V.N);
end;

procedure StoreBuffer(const Value: ICell; const Data: TMxString);
var I: Integer;
begin
  for I := 0 to High(Data) do Value.V.Item(I).V.N := Ord(Data[I]);
end;

function TTaskImports.RegexCall(const Name: string; const A: array of ICell): ICell;
var I,Slot,Pos: Integer;
    Expr: TExpression;
    S: RawByteString;
begin
  Result := nil;
  if Name='regExpr.compile' then begin
    RegexOK := Expr.Compile(A[0].V.AsText,Pos);
    if not RegexOK then begin
      RegexError := K_bad_parm;
      RegexPos := Pos;
      A[1].V.N := 0;
      Exit;
    end;
    I := Length(Patterns);
    SetLength(Patterns,I+1);
    Patterns[I].Expr := Expr;
    Patterns[I].Live := True;
    A[1].V.N := I+1;
    Exit;
  end;
  if (Name='regExpr.dispose') and (A[0].V.N=0) then Exit;
  I := A[0].V.N;
  if (I<=0) or (I>Length(Patterns)) or not Patterns[I-1].Live then
    raise EMxFault.Create('Invalid regExpr handle');
  Dec(I);
  if Name='regExpr.const' then Exit(Bool(Patterns[I].Expr.Constant));
  if Name='regExpr.dispose' then begin
    Patterns[I].Expr.Dispose;
    Patterns[I].Live := False;
    A[0].V.N := 0;
    Exit;
  end;
  RegexOK := True;
  case Name of
    'regExpr.match': Result := Bool(Patterns[I].Expr.Match(A[1].V.AsText,A[2].V.N));
    'regExpr.len','regExpr.pos': begin
      Slot := A[1].V.N;
      if (Slot<0) or (Slot>9) then raise EMxFault.Create('Invalid capture index');
      with Patterns[I].Expr.Captures[Slot] do
        if Name='regExpr.len' then Result := Num(Count) else Result := Num(Offset);
    end;
    'regExpr.substitute': begin
      S := Patterns[I].Expr.Substitute(A[1].V.AsText,A[2].V.AsText);
      if A[3].V.Count>0 then A[3].V.Put(TextValue(System.Copy(S,1,A[3].V.Count-1)));
    end;
  else raise EMxFault.Create('Unsupported '+Name) end;
end;

function EditorDescriptor(Lines: Integer): ICell;
var D: ICell;
begin
  D := Scalar('strEditor.desc_rec');
  D.V.AddField('ins',Bool(True));
  D.V.AddField('bel',Bool(True));
  D.V.AddField('last',Character(0));
  D.V.AddField('how',Num(5));
  D.V.AddField('prefix',Scalar('STRING'));
  D.V.AddField('read',Scalar('PROC'));
  D.V.AddField('valid',Scalar('PROC'));
  D.V.AddField('bell',Scalar('PROC'));
  { Slot zero holds the unfinished line while browsing history. }
  if Lines>1 then Dec(Lines) else if Lines<0 then Lines := 0;
  D.V.AddField('limit',Num(Lines));
  D.V.AddField('history',Vector(0,Scalar('STRING')));
  Result := Builtin('ADR',[D]);
end;

procedure TTaskImports.EditorCall(const Name: string; const A: array of ICell);
var Desc,D,C,History: ICell;
    S,Prefix,Draft: RawByteString;
    Stop: set of Byte;
    I,P,K,Limit,H: Integer;
    Ch: AnsiChar;
    FieldMode: Boolean;
    FirstTerm,Width,Column: Integer;
    Prompt: RawByteString;

  procedure Redraw;
  var Start,Back: Integer;
      Visible: RawByteString;
  begin
    if not IsTTY then Exit;
    if FieldMode then Display('Terminal.set_pos',[A[2],Num(Column)])
    else Task.IO.Write(#13);
    Start := P-Width+1;
    if Start<0 then Start := 0;
    Visible := System.Copy(S,Start+1,Width);
    Back := Length(Visible)-(P-Start);
    Task.IO.Write(Prompt+Visible);
    if FieldMode then begin
      Task.IO.Write(StringOfChar(' ',Width-Length(Visible)));
      Display('Terminal.set_pos',[A[2],Num(Column+Length(Prompt)+P-Start)]);
    end else begin
      Display('Terminal.erase_line',[Num(0)]);
      if Back>0 then Display('Terminal.left',[Num(Back)]);
    end;
  end;
begin
  if Name='strEditor.new' then begin
    A[0].V.Put(EditorDescriptor(A[1].V.N));
    Exit;
  end;
  if Name='strEditor.dispose' then begin A[0].V.Put(Num(0)); Exit end;
  FieldMode := Name='strEditor.edit_str';
  FirstTerm := 3;
  if FieldMode then FirstTerm := 6;
  if Name='strEditor.set_prefix' then Desc := A[0] else Desc := A[FirstTerm-1];
  if not Desc.V.HasTarget then begin
    if DefaultEditor=nil then DefaultEditor := EditorDescriptor(0);
    Desc := DefaultEditor;
  end;
  D := Desc.V.Deref;
  if Name='strEditor.set_prefix' then begin
    D.V.Field('prefix').V.Put(A[1]);
    A[2].V.Put(Bool(True));
    Exit;
  end;
  Prefix := D.V.Field('prefix').V.AsText;
  D.V.Field('prefix').V.Put(TextValue(''));
  D.V.Field('last').V.N := 0;
  Limit := A[1].V.Count-1;
  if Limit<0 then Exit;
  Column := 0;
  Width := Screen.V.Field('columns').V.N;
  if FieldMode then begin
    Column := A[3].V.N;
    if (Column<0) or (Column>A[4].V.N) or (A[4].V.N>=Width) then Exit;
    Width := A[4].V.N-Column+1;
  end;
  Prompt := System.Copy(A[0].V.AsText,1,Width);
  Dec(Width,Length(Prompt));
  S := '';
  if (D.V.Field('how').V.N and 1)=0 then S := System.Copy(A[1].V.AsText,1,Limit);
  P := Length(S);
  if (D.V.Field('how').V.N and 2)<>0 then P := 0;
  Stop := [13,30];
  for I := FirstTerm to High(A) do
    if A[I].V.Kind='SEQ' then begin
      for K := 0 to A[I].V.Count-1 do Include(Stop,Byte(A[I].V.Item(K).V.N));
    end else Include(Stop,Byte(A[I].V.N));
  History := D.V.Field('history');
  H := History.V.Count;
  Draft := '';
  C := Character(0);
  I := 1;
  repeat
    ExCheckpoint;
    Redraw;
    if I<=Length(Prefix) then begin C.V.N := Ord(Prefix[I]); Inc(I) end
    else if D.V.Field('read').V.Callable then D.V.Field('read').V.Invoke([C])
    else KeyboardRead(C,True);
    if D.V.Field('valid').V.Callable and not D.V.Field('valid').V.Invoke([C]).V.Truth then Continue;
    K := C.V.N;
    if K in Stop then Break;
    if Width=0 then Continue;
    Ch := AnsiChar(K);
    case K of
      7: D.V.Field('bel').V.N := Ord(not D.V.Field('bel').V.Truth);
      8: if P>0 then begin System.Delete(S,P,1); Dec(P) end;
      10: begin SetLength(S,P); Break end;
      26: D.V.Field('ins').V.N := Ord(not D.V.Field('ins').V.Truth);
      128,129: begin
        if K=128 then begin
          if H=0 then Continue;
          if H=History.V.Count then Draft := S;
          Dec(H);
        end else begin
          if H=History.V.Count then Continue;
          Inc(H);
        end;
        if H<History.V.Count then S := System.Copy(History.V.Item(H).V.AsText,1,Limit) else S := Draft;
        if (D.V.Field('how').V.N and 2)<>0 then P := 0 else P := Length(S);
      end;
      130: if P<Length(S) then Inc(P);
      131: if P>0 then Dec(P);
      134: P := 0;
      135: P := Length(S);
      136: System.Delete(S,P+1,1);
      137: if Length(S)<Limit then System.Insert(' ',S,P+1);
      147: begin S := ''; P := 0 end;
      151: SetLength(S,P);
    else
      if (K and 127)>=32 then begin
        if not D.V.Field('ins').V.Truth and (P<Length(S)) then S[P+1] := Ch
        else if Length(S)<Limit then System.Insert(Ch,S,P+1)
        else begin
          if D.V.Field('bel').V.Truth then
            if D.V.Field('bell').V.Callable then D.V.Field('bell').V.Invoke([Num(1)])
            else Call('Keyboard.bell',[Num(1)]);
          Continue;
        end;
        Inc(P);
      end;
    end;
  until False;
  D.V.Field('last').V.N := K;
  A[1].V.Put(TextValue(S));
  if (S<>'') and (D.V.Field('limit').V.N>0) then begin
    if (History.V.Count>0) and (History.V.Item(History.V.Count-1).V.AsText=S) then Exit;
    if History.V.Count<D.V.Field('limit').V.N then History.V.Resize(History.V.Count+1)
    else for I := 1 to History.V.Count-1 do History.V.Item(I-1).V.Put(History.V.Item(I));
    History.V.Item(History.V.Count-1).V.Put(TextValue(S));
  end;
end;

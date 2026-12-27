procedure InitOptional(var Api: TArmApi; Space: TUserSpace);
begin
  Pointer(Api.ArgumentNumber) := Space.Stub(31);
  Pointer(Api.ArgumentValue) := Space.Stub(32)
end;

procedure OptionalCall(var Call: TInvocation; Service: Cardinal);
var Key,Text: string;
    Count: Integer;
    Cursor: PtrUInt;
    Found: Boolean;
begin
  with Call.Space do begin
    Key := ReadText(Call.Space,R[1]);
    CheckWords(Call.Space,R[2],SizeOf(LongInt));
    if Service=31 then begin
      Found := Call.Task.Args.Number(Key,Count);
      if Found then PLongInt(R[2])^ := Count
    end else begin
      CheckWords(Call.Space,R[3],SizeOf(LongInt));
      Found := Call.Task.Args.Value(Key,Text);
      Cursor := DataBase+ArgLimit;
      PPointer(R[2])^ := PutText(Cursor,DataBase+ValueLimit,Text);
      PLongInt(R[3])^ := Length(Text)
    end;
    R[0] := Ord(Found)
  end
end;

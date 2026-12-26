  { A command launched from the shell has no editor window. Supply a
    read-only snapshot for the two editor plug-ins, with zero-based lines
    and messages sent to the task's standard output. }
  procedure HostEditorCall(Slot: Integer);
  var W,H,Dest,Arg,Last,Row,Col,I,First: Integer;
      Data: TBytes;
      Line,Fmt: RawByteString;
  begin
    if (Slot in [2,3,4,6]) and (Length(EditorLines)=0) then begin
      if Length(Task.Args.Words)=0 then begin
        IO.WriteLn('usage: '+EntryName+' <source file>');
        Finished:=True; Exit
      end;
      EditorPath:=EncodePath(Task.Args.Words[0]);
      Data:=ReadInput('.',EditorPath);
      First:=0;
      for I:=0 to Length(Data) do
        if (I=Length(Data)) or (Data[I] in [10,30]) then begin
          if (I=Length(Data)) and (First=I) and (I>0) then Break;
          if Length(EditorLines)>=262144 then Trap('too many source lines');
          H:=I-First;
          if (H>0) and (Data[I-1]=13) then Dec(H);
          Line:='';
          if H>0 then SetString(Line,PAnsiChar(@Data[First]),H);
          SetLength(EditorLines,Length(EditorLines)+1);
          EditorLines[High(EditorLines)]:=Line;
          First:=I+1
        end
    end;
    case Slot of
      2: begin H:=Pop; W:=Pop; PutText(W,H,EditorPath) end;
      3: Push(High(EditorLines));
      4: begin
        EditorRow:=Pop;
        if (EditorRow<0) or (EditorRow>High(EditorLines)) then Trap('editor line')
      end;
      6: begin
        Dest:=Addr(Pop); H:=Pop; W:=Pop;
        Line:=EditorLines[EditorRow];
        PutText(W,H,Line);
        Mem[Dest]:=Length(Line);
        if Mem[Dest]>H then Mem[Dest]:=H
      end;
      16,17: begin
        Last:=Pop; Arg:=Pop; Fmt:=PopText;
        Line:=Formatted(Fmt,Arg,Last);
        if Slot=16 then Pop { wait for acknowledgement only inside an editor }
        else begin
          Col:=Pop; Row:=Mem[Addr(S-1)];
          Line:=IntToStr(Row+1)+'.'+IntToStr(Col+1)+' '+Line
        end;
        Inc(OutputBytes,Length(Line)+1);
        if OutputBytes>8388608 then Trap('output limit');
        IO.WriteLn(DecodePath(Line))
      end
    else Trap('unsupported editor operation') end
  end;

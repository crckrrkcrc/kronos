  {$ifndef EX_RPI_BARE}
  procedure NativeMacros;
  var N,Count,Dest,SizeAddr: Integer;
      Bank: TMacroBank;
      Key: AnsiChar;
      Data: TBytes;
    procedure Publish;
    var W: Integer;
    begin
      Data := Macros.GetMacroData(Bank,Key);
      W := Allocate((Length(Data)+3) div 4);
      MacroAddresses[Bank,Key] := W;
      if Length(Data)>0 then System.Move(Data[0],Mem[W],Length(Data));
    end;
  begin
    N := NativeEntry;
    case N of
      0: begin Macros := TEditorMacros.Create; Push(0) end;
      1: Macros.StartMacro;
      2: Macros.IntoMacro(Chr(Pop));
      3: Push(Ord(Macros.Recording));
      4: Push(Ord(Macros.Output));
      5,6: begin
        Count := Pop; Key := Chr(Pop); Bank := TMacroBank(N-5);
        Macros.Finish(Bank,Key,Count);
        Publish;
      end;
      7,8: begin
        if not Macros.Output then Trap('TRAP 72');
        if N=7 then Push(Ord(Macros.GetMacro)) else Push(Ord(Macros.PeekMacro));
      end;
      9,10: begin
        Key := Chr(Pop);
        if N=9 then Bank := Bronze else Bank := Gold;
        Data := Macros.GetMacroData(Bank,Key);
        if Length(Data)>0 then System.Move(Mem[MacroAddresses[Bank,Key]],Data[0],Length(Data));
        Macros.Play(Bank,Key);
      end;
      11..13: begin
        Count := Pop; Dest := Addr(Pop); Key := Chr(Pop); Bank := TMacroBank(N-11);
        if Count>Int64(Heap-MainStack)*4 then Trap('macro size');
        Macros.NewMacro(Bank,Key,Count);
        Publish;
        Mem[Dest] := MacroAddresses[Bank,Key];
      end;
      14..16: begin
        SizeAddr := Addr(Pop); Dest := Addr(Pop); Key := Chr(Pop); Bank := TMacroBank(N-14);
        Data := Macros.GetMacroData(Bank,Key);
        if Length(Data)=0 then Mem[Dest] := GuestNil else Mem[Dest] := MacroAddresses[Bank,Key];
        Mem[SizeAddr] := Length(Data);
      end;
    else Trap('exMacro private procedure') end;
    ReturnFrame;
  end;

  procedure SyncEditor;
  begin
    Mem[EditorGlobals+2] := Editor.Cur;
    Mem[EditorGlobals+3] := Editor.Last;
  end;

  procedure FlushEditorLine;
  var Text: RawByteString;
  begin
    if not EditorBorrowed then Exit;
    EditorBorrowed := False;
    SetString(Text,PAnsiChar(@Mem[EditorBuffer]),Editor.Size);
    Editor.Put(Text);
  end;

  procedure NativeEditorMemory;
  var N,W,Bound,Count,Line,Col,EndLine,EndCol,After,Token: Integer;
      Text: RawByteString;
      Rect: Boolean;
    procedure Refresh;
    begin
      SyncEditor;
      GuestCallback(Token,0,0);
    end;
  begin
    N := NativeEntry;
    if N=0 then EditorBorrowed := False else FlushEditorLine;
    case N of
      0: begin
        Editor := TEditorMemory.Create;
        EditorGlobals := G;
        EditorBuffer := Allocate(64);
        Push(0);
      end;
      1: Editor.Sat(Cardinal(Pop));
      2: Push(Editor.Gat);
      3: Push(TEditorMemory.MaxLine);
      4: Editor.Jump(Pop);
      5: Push(Editor.Size);
      6,7: begin
        Count := Pop; Bound := Pop; W := Pop;
        if Count<0 then Trap('editor size');
        if Count>255 then Count := 255;
        if Count>Int64(Bound)+1 then Trap('editor source');
        Text := '';
        if Count>0 then begin
          ByteIndex(W,Count-1);
          SetString(Text,PAnsiChar(@Mem[W]),Count);
        end;
        if N=6 then Editor.Put(Text) else Push(Ord(Editor.App(Text)));
      end;
      8: begin
        Count := Addr(Pop); Bound := Pop; W := Pop;
        PutText(W,Bound,Editor.Get);
        Mem[Count] := Editor.Size;
      end;
      9: begin
        Text := Editor.Get;
        if Text<>'' then System.Move(Text[1],Mem[EditorBuffer],Length(Text));
        PByte(@Mem[EditorBuffer])[Length(Text)] := 0;
        EditorBorrowed := True;
        Push(EditorBuffer);
      end;
      10: begin
        Token := Pop; After := Pop; Count := Pop;
        if Token=GuestNil then Editor.Delete(Count,After,nil)
        else Editor.DeleteLocal(Count,After,@Refresh);
        if Finished then Exit;
      end;
      11: Editor.Insert(Pop);
      12: begin
        EndCol := Pop; EndLine := Pop; Col := Pop; Line := Pop;
        Editor.FindFrame(Line,Col,EndLine,EndCol);
      end;
      13: begin
        Text := PopText; Rect := Pop<>0; Col := Addr(Pop); Line := Addr(Pop);
        Push(Ord(Editor.Find(Mem[Line],Mem[Col],Rect,Text)));
      end;
      14: begin
        Count := Pop; W := Addr(Pop);
        if Count>0 then begin
          Mem[W] := EditorArea.Obtain(Heap,MainStack,Count,0);
          if Mem[W]=0 then Trap('editor allocation');
        end else begin
          if (Count=0) or (Count=Low(Integer)) or not EditorArea.Valid(Mem[W],-Count) then Trap('TRAP 72');
          EditorArea.Release(Mem[W]);
          Mem[W] := GuestNil;
        end;
      end;
    else Trap('exMem private procedure') end;
    SyncEditor;
    ReturnFrame;
  end;

  procedure NativeEditorText;
  var Par,Line,Col,EndLine,EndCol: Integer;
      Text: RawByteString;
  begin
    FlushEditorLine;
    case NativeEntry of
      0: Push(0);
      1: begin
        EndCol := Addr(Pop); EndLine := Addr(Pop); Col := Pop; Line := Pop; Par := Pop;
        Editor.Form(Par,Line,Col,Mem[EndLine],Mem[EndCol]);
      end;
      2: begin
        EndCol := Pop; Col := Pop;
        Text := Editor.Get;
        ExExTex.Centre(Text,Col,EndCol);
        Editor.Put(Text);
      end;
    else Trap('exTex private procedure') end;
    SyncEditor;
    ReturnFrame;
  end;

  {$endif}

  procedure NativeCPD;
  var N,W,X,Y,Keys,Op,Last: Integer;
      Pressed: Cardinal;
      Info: TPointerState;
      {$ifdef EX_RPI_CAD}GraphTimeout: Boolean;{$endif}
    procedure PollGraph(Timeout: Integer);
    var DX,DY,Buttons,Ch: Integer;
    begin
      {$ifdef EX_RPI_CAD}
      { Leave subsequent USB keys queued until Keyboard.read consumes this one. }
      if GraphKey<>0 then Exit;
      {$endif}
      if not Assigned(GraphPump) or (GraphBitmap=0) or (NextInit<InitCount) or (Mouse.Ready>0) then Exit;
      Buttons:=-1;
      if not GraphPump(Mem,GraphBitmap,GraphPalette,GraphCursor,Timeout,DX,DY,Buttons,Ch) then begin
        Finished:=True; Exit;
      end;
      { Bound work between interactive waits, not the entire CAD session. }
      if ((Timeout>0) or (Ch<>0) or (Buttons>=0)) and
         ((EntryName='dpm') or (EntryName='dwnd') or (EntryName='te') or (EntryName='pwb') or (EntryName='bcad') or (EntryName='fed') or
          (EntryName='pf') or (EntryName='pfe')) then begin
        Steps:=0; LocalSteps:=0
      end;
      if Ch<>0 then GraphKey:=Ch;
      if Buttons>=0 then Mouse.Inject(DX,DY,Buttons);
    end;
    procedure ExportState(Dest: Integer; const Value: TPointerState);
    begin
      Addr(Dest); Addr(Int64(Dest)+7);
      Mem[Dest] := Value.DeviceType; Mem[Dest+1] := Value.KeyCount;
      Mem[Dest+2] := Ord(Value.Relative); Mem[Dest+3] := Value.MaxX;
      Mem[Dest+4] := Value.MaxY; Mem[Dest+5] := Value.X;
      Mem[Dest+6] := Value.Y; Mem[Dest+7] := LongInt(Value.Keys);
    end;
    procedure ImportState(Source: Integer);
    begin
      Addr(Source); Addr(Int64(Source)+7);
      Info.DeviceType := Mem[Source]; Info.KeyCount := Mem[Source+1];
      Info.Relative := Mem[Source+2]<>0; Info.MaxX := Mem[Source+3];
      Info.MaxY := Mem[Source+4]; Info.X := Mem[Source+5];
      Info.Y := Mem[Source+6]; Info.Keys := Cardinal(Mem[Source+7]);
    end;
  begin
    N := NativeEntry;
    {$ifdef EX_RPI_CAD}GraphTimeout:=False;{$endif}
    case N of
      0: begin
        Mouse := TMouseQQ.Create(Task.Kernel);
        PointerDevice := TCPD.Create(Task.Env,[Mouse]);
        Mem[Global(4)] := Allocate(8);
        Push(0);
      end;
      1: begin
        Keys := Addr(Pop); Y := Addr(Pop); X := Addr(Pop);
        PointerDevice.Read(Mem[X],Mem[Y],Pressed);
        Mem[Keys] := LongInt(Pressed);
      end;
      2: begin PollGraph(0); Push(PointerDevice.Ready) end;
      3: begin
        W:=Pop; PollGraph(W);
        {$ifdef EX_RPI_CAD}
        { Poll has already waited for USB input. Ready checks the injected
          event without blocking and preserves device startup errors. }
        if Assigned(GraphPump) and (GraphBitmap<>0) and (NextInit>=InitCount) then
          GraphTimeout:=not Finished and (PointerDevice.Ready=0) and PointerDevice.Done and (GraphKey=0)
        else
        {$endif}
        if not Finished then PointerDevice.Wait(W);
      end;
      4: begin
        Last := Pop; W := Pop; Op := Pop;
        Info := Default(TPointerState);
        if Op in [0,2] then begin
          if Last<0 then Trap('CPD state');
          W := Mem[Addr(W)];
          if Op=2 then ImportState(W);
        end;
        PointerDevice.Ioctl(Op,Info);
        if PointerDevice.Done and (Op=0) then ExportState(W,Info);
      end;
      5: PointerDevice.Attach(PopText);
      6: PointerDevice.Reset;
      7: begin ImportState(Pop); PointerDevice.Restore(Info) end;
      8: PointerDevice.Nop;
    else Trap('CPD private procedure') end;
    Mem[Global(2)] := Ord((N<>0) and PointerDevice.Done);
    Mem[Global(3)] := LongInt(PointerDevice.Error);
    {$ifdef EX_RPI_CAD}
    if GraphTimeout then begin
      Mem[Global(2)]:=0;
      Mem[Global(3)]:=LongInt(K_time_out);
    end;
    {$endif}
    ExportState(Mem[Global(4)],PointerDevice.State);
    ReturnFrame;
  end;

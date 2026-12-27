  function ImportsAPI: TImports;
  begin
    if Services=nil then Services := TaskServices(Task,True,CreateOutput);
    Result := Services;
  end;

  procedure RequestWords(const Req: ICell; W: Integer; ToGuest: Boolean);
  var Q,Field,Last: Integer;
      Spec: Boolean;
  begin
    Addr(W); Addr(Int64(W)+13);
    if ToGuest then Spec := Req.V.Item(0).V.N in [8,9] else Spec := Mem[W] in [8,9];
    if Spec then Last := 13 else Last := 6;
    for Q := 0 to Last do begin
      Field := Q;
      if Spec and (Q>=3) then Inc(Field,4);
      if ToGuest then Mem[W+Q] := Req.V.Item(Field).V.N
      else Req.V.Item(Field).V.N := Mem[W+Q];
    end;
  end;

  function DriverCallback(Token: Integer; const Args: array of ICell): ICell;
  var W: Integer;
      Address: ICell;
  begin
    Result := nil;
    W := Reserve(14);
    { A registered guest driver accesses the original guest buffer. }
    if Args[0].V.TryField('guestBuffer',Address) then
      Args[0].V.Field('buf').V.Put(Address);
    RequestWords(Args[0],W,True);
    Push(W); GuestCallback(Token,1,0);
    RequestWords(Args[0],W,False);
    S := W;
  end;

  { Each worker owns a guest stack. While the kernel parks it, the
    interpreter registers belong to the main task again. }
  function RunThread(Token,Descriptor: Integer; const Args: array of ICell): ICell;
  type
    TRegisters = record
      ModuleIndex,Frame,Top,Bottom,Limit,Counter,Origin,Depth,Interrupts,Level,Active,HW: Integer;
      Values: array[0..255] of LongInt;
      Done: Boolean;
    end;
  var Saved: TRegisters;
      Size,First,Q,Count: Integer;
      Process: TExProcess;
    procedure SwapRegisters;
    var R: TRegisters;
    begin
      R.Active:=KernelProcess; R.HW:=ProcessBase;
      KernelProcess:=Saved.Active; ProcessBase:=Saved.HW;
      R.ModuleIndex := Current; R.Frame := L; R.Top := S; R.Bottom := Floor;
      R.Limit := ThreadLimit; R.Counter := PC; R.Origin := Start; R.Depth := SP;
      R.Interrupts := Mask; R.Level := CallbackDepth; R.Done := Finished;
      System.Move(Stack,R.Values,SizeOf(Stack));
      if ThreadLimit=0 then MainTop := S;
      SwitchTo(Saved.ModuleIndex);
      L := Saved.Frame; S := Saved.Top; Floor := Saved.Bottom; ThreadLimit := Saved.Limit;
      PC := Saved.Counter; Start := Saved.Origin; SP := Saved.Depth;
      Mask := Saved.Interrupts; CallbackDepth := Saved.Level; Finished := Saved.Done;
      System.Move(Saved.Values,Stack,SizeOf(Stack));
      Saved := R;
    end;
  begin
    Result := nil;
    Process := Task.Kernel.Current;
    Count := Args[0].V.Count-1;
    Size := Args[0].V.Item(0).V.N;
    if Descriptor<>0 then begin
      First:=Descriptor+38;
      Inc(Size,18)
    end else begin
      if Size<256 then Size := 256;
      First := ThreadArea.Obtain(Heap,MainStack,Size+Count,0)
    end;
    if First=0 then raise EMxFault.Create('thread stack allocation');
    Saved := Default(TRegisters);
    if Descriptor<>0 then begin
      Saved.Active:=Descriptor; Saved.HW:=Mem[Descriptor+1]
    end else begin Saved.Active:=KernelProcess; Saved.HW:=ProcessBase end;
    Saved.ModuleIndex := Current; Saved.Bottom := First; Saved.Top := First+Count;
    Saved.Limit := Saved.Top+Size; Saved.Interrupts := Mask;
    SwapRegisters;
    Process.SwitchHook := @SwapRegisters;
    try
      for Q := 0 to Count-1 do Mem[First+Q] := Args[0].V.Item(Q+1).V.N;
      if Descriptor<>0 then GuestCallback(Token,0,0)
      else begin
        Push(First); Push(Count-1);
        GuestCallback(Token,2,0)
      end;
    finally
      Process.SwitchHook := nil;
      SwapRegisters;
      if Descriptor=0 then ThreadArea.Release(First);
    end;
  end;

  function ThreadCallback(Token: Integer; const Args: array of ICell): ICell;
  begin Result:=RunThread(Token,0,Args) end;

  function KernelCallback(Index: Integer; const Args: array of ICell): ICell;
  var P: Integer;
  begin
    P:=KernelWorkers[Index].Descriptor;
    Mem[P+2]:=1;
    if HostedTrace then begin WriteLn(StdErr,'[boot] osKernel start ',P); Flush(StdErr) end;
    try Result:=RunThread(KernelWorkers[Index].Token,P,Args)
    finally
      Mem[P+2]:=5;
      if HostedTrace then WriteLn(StdErr,'[boot] osKernel finish ',P)
    end
  end;

  { MX passes a suffix of up to five words on the expression stack.
    Parameters on the frame stack have HIGH below the array address.
    i/v scalar/value by reference, h/H nullable handle, s/S text, c/C bytes,
    w/W words, g signal vector, d dynamic byte string, p/t driver/thread
    callbacks, a byte buffer, b directory block, r request, f file key. }
  procedure ServiceCall(const Name,Signature: string; Returns: Boolean=False);
  var Params: TCells;
      Dest,Bound: array of Integer;
      R: ICell;
      Temp: TExHeap;
      Block: IHeapBlock;
      Count,Offset,DeviceBuffer,DeviceWords: Integer;
      K,Q,W,Last,Width,Room,Frame,V,NullValue: Integer;
      Kind: Char;
      Text: RawByteString;
    procedure PrepareBuffer;
    var WordIndex: Integer;
    begin
      Offset := 0; Count := Params[High(Params)].V.N;
      if K+2=High(Params) then Offset := Params[K+1].V.N;
      if (Count<=0) or (Offset<0) then Count := 0
      else begin
        if Int64(Count)+Offset>Length(Mem)*4 then Trap('transfer size');
        Inc(Count,Offset);
        ByteIndex(W,Count-1);
        Temp := TExHeap.Create;
        Temp.TryAllocate(Block,(Count+3) div 4);
        if Block=nil then Trap('transfer allocation');
        for WordIndex := 0 to Block.Block.Words-1 do Block.Block[WordIndex] := Mem[W+WordIndex];
      end;
      Params[K] := HeapAddress(Block);
    end;
  begin
    Temp := nil;
    try
      NullValue := 0;
      if System.Copy(Name,1,4)='BIO.' then NullValue := -1;
      SetLength(Params,Length(Signature));
      SetLength(Dest,Length(Params));
      SetLength(Bound,Length(Params));
      Frame := L; Room := 5;
      for K := High(Params) downto 0 do begin
        Kind := Signature[K+1];
        Width := 1+Ord(Kind in ['s','S','c','C','w','W','g']);
        Last := -1;
        if Room>=Width then begin
          if Width=2 then Last := Pop;
          W := Pop;
        end else begin
          Dec(Frame); W := Mem[Addr(Frame)];
          if Width=2 then begin Dec(Frame); Last := Mem[Addr(Frame)] end;
        end;
        Dec(Room,Width);
        if (Last< -1) or (Last>=Length(Mem)*4) then Trap('service array bounds');
        Dest[K] := W; Bound[K] := Last;
        case Kind of
          't': Params[K] := BoundCallback(@ThreadCallback,W);
          'p': Params[K] := BoundCallback(@DriverCallback,W);
          'r': begin
            Params[K] := ImportsAPI.NewValue('defRequest.REQUEST');
            RequestWords(Params[K],W,False);
          end;
          'f': begin
            ByteIndex(W,31);
            Params[K] := ImportsAPI.NewValue('osFiles.FHANDLE');
            for Q := 0 to 31 do
              Params[K].V.Item(Ord(Q>=8)).V.Item(Q-8*Ord(Q>=8)).V.N := PByte(@Mem[W])[Q];
          end;
          'a': begin
            {$ifdef EX_RPI_PORTS}
            if (Name='osFiles.read') or (Name='osFiles.write') then Continue;
            {$endif}
            PrepareBuffer;
          end;
          'b': begin Addr(W); Params[K] := HeapAddress(nil) end;
          'i','v','h','H': begin
            if Kind in ['v','H'] then W := Mem[Addr(W)];
            if (Kind in ['h','H']) and (W=GuestNil) then W := NullValue;
            Params[K] := Num(W);
          end;
          'd': begin
            Addr(W); Addr(Int64(W)+1);
            Params[K] := Vector(0,Character(0));
          end;
          'c','C': begin
            if Last>=0 then ByteIndex(W,Last);
            Params[K] := Vector(Last+1,Character(0));
            for Q := 0 to Last do Params[K].V.Item(Q).V.N := PByte(@Mem[W])[Q];
          end;
          's','S': begin
            if Last>=0 then ByteIndex(W,Last);
            if Last<0 then Text := '' else Text := TextAt(W,Last+1);
            if Kind='s' then Params[K] := TextValue(DecodePath(Text))
            else begin
              Params[K] := Vector(Last+1,Character(0));
              Params[K].V.Put(TextValue(Text));
            end;
          end;
          'w','W','g': begin
            if Last>=0 then begin Addr(W); Addr(Int64(W)+Last) end;
            Params[K] := Vector(Last+1,Num(0));
            for Q := 0 to Last do begin
              V := Mem[W+Q];
              if (Kind='g') and (V=GuestNil) then V := 0;
              Params[K].V.Item(Q).V.N := V;
            end;
          end;
        else Trap('service signature') end;
      end;
      if (Name='Threads.fork') or (Name='Threads.xfork') then begin
        K := High(Params);
        R := Params[K];
        Params[K] := Params[2];
        SetLength(Params,K+1+R.V.Count);
        for Q := 0 to R.V.Count-1 do Params[K+1+Q] := R.V.Item(Q);
      end;
      if Name='Signals.alt' then begin
        R := Params[2];
        SetLength(Params,2+R.V.Count);
        for Q := 0 to R.V.Count-1 do Params[Q+2] := R.V.Item(Q);
      end;
      DeviceWords := 0;
      {$ifdef EX_RPI_PORTS}
      { A port buffer is byte-oriented and may start inside a guest word. }
      if (Name='osFiles.doio') and GuestPortRequest(ImportsAPI,Params[0].V.N,Params[1],Mem) then begin
        RequestWords(Params[1],Dest[1],True);
        Push(Params[1].V.Field('res').V.N);
        Exit;
      end;
      {$endif}
      { Serial requests carry a guest byte address. Only disk requests
        need the temporary sector buffer below. }
      if ((Name='osFiles.read') or (Name='osFiles.write')) and
         (IsConsoleDevice(ImportsAPI,Params[0].V.N)
          {$ifdef EX_RPI_PORTS}or IsGuestPort(ImportsAPI,Params[0].V.N){$endif}) then begin
        R := ImportsAPI.NewValue('defRequest.REQUEST');
        if Name='osFiles.read' then R.V.Field('op').V.N := rqRead
        else R.V.Field('op').V.N := rqWrite;
        R.V.Field('ofs').V.N := Params[1].V.N;
        R.V.Field('buf').V.N := Dest[2];
        R.V.Field('pos').V.N := Params[3].V.N;
        R.V.Field('len').V.N := Params[4].V.N;
        {$ifdef EX_RPI_PORTS}
        if GuestPortRequest(ImportsAPI,Params[0].V.N,R,Mem,True) then
          Push(R.V.Field('res').V.N)
        else
        {$endif}
          Push(ImportsAPI.Call('osFiles.doio',[Params[0],R]).V.N);
        Mem[Dest[4]] := R.V.Field('len').V.N;
        Exit;
      end;
      {$ifdef EX_RPI_PORTS}
      if (Name='osFiles.read') or (Name='osFiles.write') then begin
        K := 2;
        W := Dest[K];
        PrepareBuffer;
      end;
      {$endif}
      if ((Name='osFiles.doio') or (Name='BIO.doio')) and
         ((Name='BIO.doio') or not IsConsoleDevice(ImportsAPI,Params[0].V.N)) and
         (Params[1].V.Count>=7) and
         (Params[1].V.Item(0).V.N in [rqRead,rqWrite]) then begin
        DeviceBuffer := Params[1].V.Item(4).V.N;
        Count := Params[1].V.Item(6).V.N;
        if (Count>0) and (DeviceBuffer>0) and
           (Int64(DeviceBuffer)+Int64(Count)*128<=Length(Mem)) then begin
          DeviceWords := Count*128;
          Temp := TExHeap.Create;
          Temp.TryAllocate(Block,DeviceWords);
          if Block=nil then Trap('device buffer allocation');
          for Q := 0 to DeviceWords-1 do Block.Block[Q] := Mem[DeviceBuffer+Q];
          if Name='osFiles.doio' then Params[1].V.AddField('guestBuffer',Num(DeviceBuffer));
          Params[1].V.Item(4).V.Put(HeapAddress(Block));
        end;
      end;
      {$ifdef EX_HOSTED_APPS}
      if (Name='osFiles.define_driver') and (EntryIndex=81) and (EntryName='LD') then begin
        { LD.m globals dev and sz. Publish the file, never the guest procedure
          address, across the boundary between tasks. }
        W:=Globals[RootIndex];
        Params[4].V.AddField('diskFile',Num(Mem[W+4]));
        Params[4].V.AddField('diskSectors',Num(Mem[W+2]))
      end;
      if (Name='osFiles.define_driver') and (EntryIndex=82) and (EntryName='LEXICON') then begin
        { LEXICON.text[drn].txt is followed by a line index. Copy the
          bytes without the terminating NUL, never share a guest pointer. }
        W:=Globals[RootIndex];
        Q:=Params[2].V.N;
        if (Q<0) or (Q>Mem[W+3]) then Trap('lexicon index');
        W:=Addr(Int64(Mem[W+2])+4*Int64(Q));
        Last:=Mem[Addr(W+1)];
        if Last<0 then Params[4].V.AddField('messageError',Num(K_no_data))
        else if Last>1024*1024 then Params[4].V.AddField('messageError',Num(K_too_large));
        Text:='';
        if (Last>0) and (Last<=1024*1024) then begin
          ByteIndex(Mem[W],Last-1);
          SetString(Text,PAnsiChar(@Mem[Addr(Mem[W])]),Last)
        end;
        Params[4].V.AddField('messages',TextValue(Text))
      end;
      {$endif}
      R := ImportsAPI.Call(Name,Params);
      if (DeviceWords>0) and Params[1].V.Item(4).V.IsHeapAddress then begin
        if (Params[1].V.Item(0).V.N=rqRead) and (Params[1].V.Item(2).V.N=0) then
          for Q := 0 to DeviceWords-1 do Mem[DeviceBuffer+Q] := Block.Block[Q];
        Params[1].V.Item(4).V.Put(Num(DeviceBuffer));
      end;
      for K := 0 to High(Dest) do begin
        W := Dest[K];
        case Signature[K+1] of
          'r': RequestWords(Params[K],W,True);
          'f': for Q := 0 to 31 do
            PByte(@Mem[W])[Q] := Byte(Params[K].V.Item(Ord(Q>=8)).V.Item(Q-8*Ord(Q>=8)).V.N);
          'a': if (Block<>nil) and ((Name='BIO.read') or (Name='BIO.fread') or (Name='osFiles.read')) then begin
            if Name='osFiles.read' then Count := Params[4].V.N
            else Count := ImportsAPI.Lookup('BIO.iolen').V.N;
            if (Count>0) and (Offset>=0) and (Int64(Count)+Offset<=Block.Block.Words*4) then
              for Q := Offset to Offset+Count-1 do
                PByte(@Mem[W])[Q] := Byte(Cardinal(Block.Block[Q div 4]) shr (8*(Q mod 4)));
          end;
          'b': begin
            Mem[W] := GuestNil;
            if Params[K].V.IsHeapAddress then begin
              Block := Params[K].V.HeapStorage;
              V := UserArea.Obtain(Heap,MainStack,Block.Block.Words,0);
              if V=0 then begin
                R := Num(K_no_memory);
                Params[2].V.N := 0;
              end else begin
                for Q := 0 to Block.Block.Words-1 do Mem[V+Q] := Block.Block[Q];
                Mem[W] := V;
              end;
              ImportsAPI.Call('Heap.deallocate',[Params[K],Num(Block.Block.Words)]);
            end;
          end;
          'v': Mem[W] := Params[K].V.N;
          'H': if Params[K].V.N=NullValue then Mem[W] := GuestNil
               else Mem[W] := Params[K].V.N;
          'C': for Q := 0 to Bound[K] do PByte(@Mem[W])[Q] := Byte(Params[K].V.Item(Q).V.N);
          'S': PutText(W,Bound[K],EncodePath(Params[K].V.AsText));
          'W': for Q := 0 to Bound[K] do Mem[W+Q] := Params[K].V.Item(Q).V.N;
          'd': begin
            Last := Params[K].V.Count-1;
            V := GuestNil;
            if Last>=0 then begin
              V := TaskArea.Obtain(Heap,MainStack,Last div 4+1,0);
              if V=0 then Trap('task string allocation');
              for Q := 0 to Last do PByte(@Mem[V])[Q] := Byte(Params[K].V.Item(Q).V.N);
            end;
            Mem[W] := V; Mem[W+1] := Last;
          end;
        end;
      end;
      if Returns then begin
        if (Name='osFiles.root') and (R.V.N=0) then Push(GuestNil) else Push(R.V.N);
      end;
    finally Temp.Free end;
  end;

  procedure NativeSignals;
  begin
    case NativeEntry of
      0: begin Mem[Global(2)] := GuestNil; Push(0) end;
      1: ServiceCall('Signals.new_signal','Hiv');
      2: ServiceCall('Signals.rem_signal','H');
      3: ServiceCall('Signals.send','h');
      4: ServiceCall('Signals.wait','h');
      5: ServiceCall('Signals.clear','h');
      6: ServiceCall('Signals.broadcast','h');
      7: ServiceCall('Signals.signal','hi');
      8: ServiceCall('Signals.delay_wait','vih');
      9: ServiceCall('Signals.alt','Hig');
      10: ServiceCall('Signals.alts','vig');
      11: ServiceCall('Signals.awaited','h',True);
      12: ServiceCall('Signals.sendings','h',True);
      13: ServiceCall('Signals.new_mutex','Hv');
      14: ServiceCall('Signals.rem_mutex','H');
      15: ServiceCall('Signals.acquire','h');
      16: ServiceCall('Signals.delay_acquire','hiv');
      17: ServiceCall('Signals.release','h');
    else Trap('Signals entry') end;
    ReturnFrame;
  end;

  procedure NativeTasks;
  begin
    case NativeEntry of
      0: begin
        Mem[Global(5)] := GuestNil;
        Mem[Global(6)] := ImportsAPI.Lookup('Tasks.self').V.N;
        Mem[Global(7)] := ImportsAPI.Lookup('Tasks.task0').V.N;
        Push(0);
      end;
      1: ServiceCall('Tasks.chpaths','');
      2: ServiceCall('Tasks.create','Hhssis');
      3: ServiceCall('Tasks.run','h');
      4: ServiceCall('Tasks.load_codes','hss');
      5: ServiceCall('Tasks.open','Hhi');
      6: ServiceCall('Tasks.close','H');
      7: ServiceCall('Tasks.caller','v');
      8: ServiceCall('Tasks.signal','hi');
      9: ServiceCall('Tasks.get_signal','Hhi');
      10: ServiceCall('Tasks.free_signal','Hhi');
      11: ServiceCall('Tasks.son','hv');
      12: ServiceCall('Tasks.brother','hv');
      13: ServiceCall('Tasks.papa','hv');
      14: ServiceCall('Tasks.get_attr','hiv');
      15: ServiceCall('Tasks.set_attr','hii');
      16: ServiceCall('Tasks.history','hvS');
      17: ServiceCall('Tasks.lookup_module','hs');
      18: ServiceCall('Tasks.find','hs');
      19: ServiceCall('Tasks.put_env','hswi');
      20: ServiceCall('Tasks.put_str','hssi');
      21: ServiceCall('Tasks.get_str','hsd');
      22: ServiceCall('Tasks.get_env','hsidv');
      23: ServiceCall('Tasks.env_entry','hiiddv');
      24: ServiceCall('Tasks.del_env','hs');
      25: ServiceCall('Tasks.xole','hv');
    else Trap('Tasks entry') end;
    Mem[Global(2)] := ImportsAPI.Lookup('Tasks.done').V.N;
    Mem[Global(3)] := ImportsAPI.Lookup('Tasks.error').V.N;
    PutText(Mem[Global(4)],79,EncodePath(ImportsAPI.Lookup('Tasks.note').V.AsText));
    ReturnFrame;
  end;

  procedure NativeBIO;
  var N,Arg,Last,H: Integer; Fmt: RawByteString;
  begin
    N := NativeEntry;
    case N of
      0: begin Mem[Global(2)] := GuestNil; Push(0) end;
      1: ServiceCall('BIO.open','Hss');
      2: ServiceCall('BIO.create','Hssi');
      3: ServiceCall('BIO.close','H');
      4: ServiceCall('BIO.purge','H');
      5: ServiceCall('BIO.flush','h');
      6: ServiceCall('BIO.link','hss');
      7: ServiceCall('BIO.unlink','s');
      8: ServiceCall('BIO.mkdir','si');
      9: ServiceCall('BIO.equal','hh',True);
      10: ServiceCall('BIO.chmode','hs');
      11: ServiceCall('BIO.fname','hS');
      12: ServiceCall('BIO.mknode','ss');
      13: ServiceCall('BIO.dup','Hh');
      14: ServiceCall('BIO.mount','sssSi');
      15: ServiceCall('BIO.unmount','si');
      16: ServiceCall('BIO.seek','hii');
      17: ServiceCall('BIO.pos','h',True);
      18: ServiceCall('BIO.eof','h',True);
      19: ServiceCall('BIO.cut','hi');
      20: ServiceCall('BIO.end','hi');
      21: ServiceCall('BIO.extend','hi');
      22: ServiceCall('BIO.kind','h',True);
      23: ServiceCall('BIO.is_hidd','h',True);
      24: ServiceCall('BIO.get_attr','hiv');
      25: ServiceCall('BIO.set_attr','hii');
      26: ServiceCall('BIO.du','hvv');
      27: ServiceCall('BIO.fstype','hvv');
      28: ServiceCall('BIO.buffers','hii');
      29: ServiceCall('BIO.check_io','i');
      30: ServiceCall('BIO.read','hai');
      31: ServiceCall('BIO.write','hai');
      32: ServiceCall('BIO.fread','haii');
      33: ServiceCall('BIO.fwrite','haii');
      34: ServiceCall('BIO.get','hWi');
      35: ServiceCall('BIO.put','hwi');
      36: ServiceCall('BIO.getch','hv');
      37: ServiceCall('BIO.putch','hi');
      38: ServiceCall('BIO.getstr','hCi');
      39: ServiceCall('BIO.putstr','hci');
      40: begin
        Last := Pop; Arg := Pop; Fmt := PopText; H := Pop;
        ImportsAPI.Call('BIO.putstr',[Num(H),TextValue(Formatted(Fmt,Arg,Last,True)),Num(0)]);
      end;
      41: ServiceCall('BIO.access','h',True);
      42: ServiceCall('BIO.owner','hvv');
      43: ServiceCall('BIO.chcmask','i');
      44: ServiceCall('BIO.chaccess','hi');
      45: ServiceCall('BIO.chowner','hii');
      46: ServiceCall('BIO.fopen','hHss');
      47: ServiceCall('BIO.fcreate','hHssi');
      48: ServiceCall('BIO.flink','hhss');
      49: ServiceCall('BIO.funlink','hs');
      50: ServiceCall('BIO.fmkdir','hsi');
      51: ServiceCall('BIO.fmknode','hss');
      52: ServiceCall('BIO.fmvdir','hhssi');
      53: ServiceCall('BIO.fmount','hsssSi');
      54: ServiceCall('BIO.funmount','hsi');
      55: ServiceCall('BIO.splitpathname','SS');
      56: ServiceCall('BIO.lock','ih');
      57: ServiceCall('BIO.unlock','h');
      58: ServiceCall('BIO.chdir','s');
      59: ServiceCall('BIO.chroot','s');
      60: ServiceCall('BIO.open_paths','vs');
      61: ServiceCall('BIO.close_paths','v');
      62: ServiceCall('BIO.get_paths','vs');
      63: ServiceCall('BIO.lookup','iHss');
      64: ServiceCall('BIO.dir_walk','hi');
      65: ServiceCall('BIO.get_entry','hSv',True);
      66: ServiceCall('BIO.restart_walk','h');
      67: ServiceCall('BIO.end_walk','h');
      68: ServiceCall('BIO.mkfs','hiisw');
      69: ServiceCall('BIO.doio','hW');
    else Trap('BIO entry') end;
    Mem[Global(3)] := ImportsAPI.Lookup('BIO.cd').V.N;
    Mem[Global(4)] := ImportsAPI.Lookup('BIO.here').V.N;
    Mem[Global(5)] := ImportsAPI.Lookup('BIO.empty').V.N;
    Mem[Global(6)] := ImportsAPI.Lookup('BIO.cmask').V.N;
    Mem[Global(7)] := ImportsAPI.Lookup('BIO.iolen').V.N;
    Mem[Global(8)] := ImportsAPI.Lookup('BIO.done').V.N;
    Mem[Global(9)] := ImportsAPI.Lookup('BIO.error').V.N;
    PutText(Mem[Global(10)],31,EncodePath(ImportsAPI.Lookup('BIO.ename').V.AsText));
    ReturnFrame;
  end;

  procedure NativeosFiles;
  var N: Integer;
  begin
    N := NativeEntry;
    case N of
      0: begin Mem[Global(2)] := GuestNil; Push(0) end;
      1: ServiceCall('osFiles.getattr','hiv');
      2: ServiceCall('osFiles.setattr','hii');
      3: ServiceCall('osFiles.isdir','h',True);
      4: ServiceCall('osFiles.state','h',True);
      5: ServiceCall('osFiles.usrlock','hi',True);
      6: ServiceCall('osFiles.usrunlock','h');
      7: ServiceCall('osFiles.root','',True);
      8: ServiceCall('osFiles.mount','hshssSi',True);
      9: ServiceCall('osFiles.unmount','hsi',True);
      10: ServiceCall('osFiles.copy_fname','Ss',True);
      11: ServiceCall('osFiles.open','hHsi',True);
      12: ServiceCall('osFiles.create','hHii',True);
      13: ServiceCall('osFiles.open_dev','Hsi',True);
      14: ServiceCall('osFiles.close','h',True);
      15: ServiceCall('osFiles.reopen','h',True);
      16: ServiceCall('osFiles.flush','h',True);
      17: ServiceCall('osFiles.make_dir','Hh',True);
      18: ServiceCall('osFiles.move_dir','hshsi',True);
      19: ServiceCall('osFiles.read_dir','hbv',True);
      20: ServiceCall('osFiles.read','hiaiv',True);
      21: ServiceCall('osFiles.write','hiaiv',True);
      22: ServiceCall('osFiles.doio','hr',True);
      23: ServiceCall('osFiles.link','hhsi',True);
      24: ServiceCall('osFiles.unlink','hs',True);
      25: ServiceCall('osFiles.du','hvv',True);
      26: ServiceCall('osFiles.cut','hi',True);
      27: ServiceCall('osFiles.extend','hi',True);
      28: ServiceCall('osFiles.make_fs','hssw',True);
      29: ServiceCall('osFiles.make_node','hHs',True);
      30: ServiceCall('osFiles.getfhandle','hf');
      31: ServiceCall('osFiles.openfh','Hf',True);
      32: ServiceCall('osFiles.statistic','vvvv');
      33: ServiceCall('osFiles.define_driver','ssiip',True);
      34: ServiceCall('osFiles.remove_driver','s',True);
    else Trap('osFiles entry') end;
    ReturnFrame;
  end;

  procedure NativeThreads;
  begin
    case NativeEntry of
      0: begin Mem[Global(2)] := GuestNil; Push(0) end;
      1: ServiceCall('Threads.fork','Htivw');
      2: ServiceCall('Threads.xfork','Htihvw');
      3: ServiceCall('Threads.rem_thread','Hv');
      4: ServiceCall('Threads.abort','hi');
      5: ServiceCall('Threads.status','hv');
      6: ServiceCall('Threads.history','hS');
      7: ServiceCall('Threads.cause','hv');
      8: ServiceCall('Threads.self','',True);
      9: ServiceCall('Threads.get_prio','hv');
      10: ServiceCall('Threads.set_prio','hi');
      11: ServiceCall('Threads.delay','i');
      12: ServiceCall('Threads.suspend','hi');
      13: ServiceCall('Threads.resume','h');
    else Trap('Threads entry') end;
    ReturnFrame;
  end;

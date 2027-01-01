{$define BOOT_CONFIG}
{$I usrmxobject.inc}

const
  Process=$90;
  HeaderWords=$A0;
  Trailer=12;
  { Addresses, sizes and links in a boot file count 32-bit words. }
  FirstTask=$83;
  InitList=$84;
  FreeWord=$85;
  Utilities=$86;
  Programs=$87;
  EndPrograms=$8B;
  AssemblyTime=$8C;
  MaxTasks=128;
type
  TModule=record
    Address,Length,Global,Globals,Phase,Links: Integer
  end;
  TCommand=record
    Module,Stack: Integer;
    Args: array[0..255] of AnsiChar;
    Wait: Boolean
  end;
var
  Image: array[0..65535] of LongInt;
  Modules: array[0..MaxModules-1] of TModule;
  Refs: array[0..MaxRefs-1] of Integer;
  Tasks: array[0..MaxTasks-1] of TCommand;
  Text: array[0..8191] of AnsiChar;
  CountTasks,Stack,CPU,Reserve,Position,Size,Last,I,Len: Integer;
  Main,Conf: PAnsiChar;

  procedure Number(Value: Integer; Width: Integer=0);
  begin
    UsrFileIO.Number(Value,Width)
  end;

  procedure Bad;
  begin
    StdIO.Fail('Invalid boot file: ',@Destination)
  end;

  procedure ReserveWords(N: Integer);
  begin
    if Cardinal(N)>Cardinal(Length(Image)-Trailer-Position) then StdIO.Fail('Boot file too large');
    Inc(Position,N)
  end;

  procedure Two(Value: Integer; Padding: AnsiChar);
  begin
    if Value<10 then StdIO.WriteString(@Padding,1);
    Number(Value)
  end;

  procedure Timestamp(Value: Integer; Header: Boolean);
  var D: TArmDate;
      Year: Integer;
  begin
    osKernel.ClockOp(clkUnpack,Value,@D);
    Year:=D.Year-1900;
    if Header then Year:=Year-(Year div 100)*100;
    Two(D.Day,'0'); if Header then Print('/');
    Two(D.Month,'0'); if Header then Print('/');
    Two(Year,'0'); Print(' '); Two(D.Hour,' '); Print(':');
    Two(D.Minute,'0'); Print('.'); Two(D.Second,'0')
  end;

  procedure Center(S: PAnsiChar);
  var I,N: Integer;
  begin
    N:=Span(S);
    for I:=1 to (49-N) div 2 do Print(' ');
    Print(S);
    for I:=1 to 48-(49-N) div 2-N do Print(' ');
    Print(#10)
  end;

  function NameAt(Offset,Limit: Integer): PAnsiChar;
  var N: Integer;
  begin
    if (Offset<HeaderWords) or (Offset>=Limit) or (Limit>Size) then Bad;
    Result:=@Image[Offset];
    N:=0;
    while (N<80) and (N<(Limit-Offset)*4) and (Result[N]<>#0) do begin
      if Result[N] in ['/','\',':'] then Bad;
      Inc(N)
    end;
    if (N=0) or (N>=80) or (N>=(Limit-Offset)*4) then Bad
  end;

  procedure Show(Header,Links: Integer; Name: PAnsiChar);
  begin
    Print('d'); Timestamp(Image[Header+1],False);
    Print('  i'); Timestamp(Image[Header+2],False); Print('  ');
    if Links<100 then Print('0');
    if Links<10 then Print('0');
    Number(Links); Print(' "'); Print(Name); Print('"'#10)
  end;

  function Find(Name: PAnsiChar): Integer;
  var I: Integer;
  begin
    for I:=0 to NItems-1 do if Equal(@Items[I].Name,Name) then Exit(I);
    Result:=-1
  end;

  procedure LoadKernel(Listing: Boolean);
  var K,G,S,Next,Index: Integer;
      Name: PAnsiChar;
  begin
    Size:=FileSize(@Destination,SizeOf(Image));
    if (Size<4*(HeaderWords+Trailer)) or (Size and 3<>0) then Bad;
    I:=0;
    while I<Size do begin
      Len:=Size-I;
      if Len>MaxTransfer then Len:=MaxTransfer;
      ReadAt(@Destination,I,@Image[I div 4],Len); Inc(I,Len)
    end;
    Size:=Size div 4;
    if (Image[0]<>Process) or (Image[Process]<>Size-Trailer) then Bad;
    if Listing then begin
      Center(@Destination);
      Print('        *** KERNEL '); Timestamp(Image[AssemblyTime],True); Print(' ***        '#10)
    end;
    Position:=Image[Utilities];
    if Position=0 then Position:=Size-Trailer;
    if (Position<HeaderWords) or (Position>Size-Trailer) then Bad;
    K:=Image[InitList];
    while K<>0 do begin
      if (K<HeaderWords) or (K>Position-2) then Bad;
      G:=Image[K]; Next:=Image[K+1];
      if (G<K+2) or (G>Position-2) then Bad;
      S:=Image[G+1];
      if (S<G+18) or (S>=Position) then Bad;
      Name:=NameAt(S,Position);
      if Find(Name)>=0 then Bad;
      Index:=Locate(Name);
      Items[Index].Time:=Image[S-15]; Items[Index].Base:=K; Modules[Index].Phase:=3;
      Modules[Index].Address:=S-16;
      Modules[Index].Global:=G;
      if Listing then Show(S-16,0,Name);
      K:=Next
    end;
    if NItems=0 then Bad
  end;

  procedure ListPrograms;
  var P,Q,StackSize,Limit: Integer;
      Name,Args: PAnsiChar;

    function StringAt: PAnsiChar;
    var N: Integer;
    begin
      if (Q>=Limit) or (Cardinal(Image[Q])>=Cardinal((Limit-Q-1)*4)) then Bad;
      N:=Image[Q]; Inc(Q); Result:=@Image[Q];
      if Result[N]<>#0 then Bad;
      Inc(Q,1+N div 4)
    end;

  begin
    Print(#10); Center('*** IPRs ***');
    Limit:=Size-Trailer; P:=Image[FirstTask];
    while P<>0 do begin
      if (P<Position) or (P>Limit-7) then Bad;
      Q:=P+2; StackSize:=Image[P+1];
      if Cardinal(StackSize)>16384 then Bad;
      Name:=StringAt; Args:=StringAt;
      if Q>=Limit then Bad;
      Print(@Destination); Print(' -} "['); Number(StackSize div 256,2); Print('K+0000]');
      Print(Name); Print(' '); Print(Args);
      if Image[Q]=0 then Print('&') else Print(' ');
      Print('"'#10);
      Limit:=P; P:=Image[P]
    end;
    Center('*** CODEs ***');
    P:=Image[Programs]; Limit:=Image[EndPrograms];
    if (P<>0) and (Limit<>Size-Trailer) then Bad;
    while P<>0 do begin
      if (P<Position) or (P>Limit-19) then Bad;
      Show(P+1,Image[Limit-1],NameAt(P+17,Limit-1));
      Limit:=P; P:=Image[P]
    end;
    Print(#10)
  end;

  { Reserve globals before visiting imports to close cycles. DefCode
    stores an import's timestamp just before the word-aligned name. }
  function ImportSelf(Name: PAnsiChar; Words: Integer): PAnsiChar;
  var N: Integer;
  begin
    N:=0;
    while (N<80) and (N<Words*4) and (Name[N]<>#0) do Inc(N);
    if (N=0) or (N>=80) or (N>=Words*4) then Invalid;
    Result:=Name
  end;

  function ModuleFile(Name: PAnsiChar): Integer;
  var Info: TAdminRequest;
  begin
    Result:=Load(Name);
    if Result<0 then Exit;
    Info.Path:=@Source;
    CheckIO(osKernel.AdminOp(amStat,0,@Info),@Source);
    Code[14]:=Info.Mode
  end;

  { Reserve globals before visiting imports to close cycles. defCode
    stores an import's timestamp just before the word-aligned name. }
  procedure Collect(Index: Integer; Kernel: Boolean);
  var N,At,Slot,Stamp,K,First,Count: Integer;
      Module,Dependency: PAnsiChar;
  begin
    if Modules[Index].Phase<>0 then Exit;
    Module:=@Items[Index].Name;
    N:=ModuleFile(Module);
    if N<0 then StdIO.Fail('Cannot find module: ',Module);
    if (Items[Index].Time>=0) and (Items[Index].Time<>Code[1]) then StdIO.Fail('timecheck: ',Module);
    if (Cardinal(Code[0]) shr 24)>Cardinal(CPU) then StdIO.Fail('cpu_check: ',Module);
    if not Equal(ImportSelf(@Code[16],Code[3]),Module) then Invalid;
    Items[Index].Time:=Code[1];
    Count:=Code[8]-1; First:=NRefs;
    if Count>MaxRefs-NRefs then Invalid;
    Inc(NRefs,Count);
    Items[Index].FirstRef:=First; Items[Index].Imports:=Count;
    Modules[Index].Phase:=1;
    Modules[Index].Length:=N; Modules[Index].Globals:=Code[7]+2;
    if Kernel then begin
      Items[Index].Base:=Position;
      Modules[Index].Global:=Position+2+Code[8];
      ReserveWords(Code[7]+2)
    end;
    At:=16+Code[3]+Code[4]+Code[10]*2;
    for K:=0 to Count-1 do begin
      if At>=N then Invalid;
      Stamp:=Code[At];
      Dependency:=Import(At,N);
      Slot:=Find(Dependency);
      if Slot<0 then begin Slot:=Locate(Dependency); Items[Slot].Time:=Stamp end
      else if Items[Slot].Time<>Stamp then StdIO.Fail('timecheck: ',Dependency);
      Refs[First+K]:=Slot;
      Inc(Modules[Slot].Links)
    end;
    for K:=Count-1 downto 0 do begin
      Slot:=Refs[First+K];
      if Modules[Slot].Phase=0 then Collect(Slot,Kernel)
    end;
    Modules[Index].Phase:=2
  end;

  procedure Initialize(Index: Integer);
  var K,Slot,Base: Integer;
  begin
    if Modules[Index].Phase=3 then Exit;
    Modules[Index].Phase:=3;
    Base:=Items[Index].Base;
    Image[Base]:=Modules[Index].Global;
    for K:=0 to Items[Index].Imports-1 do begin
      Slot:=Refs[Items[Index].FirstRef+K];
      Image[Base+2+K]:=Items[Slot].Base;
      Initialize(Slot)
    end;
    Image[Base+2+Items[Index].Imports]:=Base;
    if Last=0 then Image[InitList]:=Base else Image[Last+1]:=Base;
    Last:=Base
  end;

  procedure ProcessRecord;
  begin
    Image[Process]:=Position; Image[Process+1]:=Position+6;
    Image[Process+2]:=0; Image[Process+3]:=0;
    Image[Process+4]:=Position+11; Image[Process+5]:=Position+Stack-Trailer;
    Clear(@Image[Position],Trailer*4);
    Image[Position]:=Position+1;
    { defCodes.lib, 84h, lsw0, copt through the original initialization loop. }
    Image[Position+1]:=LongInt($B5608410);
    Image[Position+2]:=$011AA400;
    Image[Position+3]:=LongInt($E8E8B581);
    Image[Position+4]:=$01E9B1CE;
    Image[Position+5]:=LongInt($FF111F88);
    Size:=Position+Trailer
  end;

  procedure BuildKernel;
  var Index,K,H,At,Slot,N,Top,Amount,G: Integer;
  begin
    if not tskArgs.ArgumentNumber('RES',Reserve) then Reserve:=0;
    if not tskArgs.ArgumentNumber('stack',Stack) then Stack:=512;
    if (Stack<24) or (Stack>copyMaxBytes div 4) or (Reserve<0) then
      StdIO.Fail('Invalid stack or RES');
    Position:=HeaderWords;
    ReserveWords(Reserve);
    Clear(@Image,Position*4);
    Image[0]:=Process; Image[1]:=Process;
    Image[AssemblyTime]:=osKernel.ClockOp(clkTime,0,nil);
    Index:=Locate(Main);
    Items[Index].Time:=-1;
    Collect(Index,True);
    Last:=0;
    Initialize(Index);
    for K:=0 to NItems-1 do begin
      H:=Position;
      N:=ModuleFile(@Items[K].Name);
      if (N<>Modules[K].Length) or (Items[K].Time<>Code[1]) or
         (Code[8]<>Items[K].Imports+1) or (Code[7]+2<>Modules[K].Globals) then Invalid;
      G:=Modules[K].Global;
      ReserveWords(N);
      Modules[K].Address:=H;
      Image[G+1]:=H+16;
      Image[G]:=H+16+Code[3];
      CopyBytes(@Code,@Image[H],N*4)
    end;
    Top:=Position+Stack;
    for K:=0 to NItems-1 do begin
      H:=Modules[K].Address; G:=Modules[K].Global;
      { The allocation table follows the module's code, after its name. }
      if Cardinal(Image[H+4])>Cardinal(H+Modules[K].Length-Image[G]) then Bad;
      At:=Image[G]+Image[H+4];
      if Cardinal(Image[H+10])>Cardinal((H+Modules[K].Length-At) div 2) then Bad;
      for N:=0 to Image[H+10]-1 do begin
        Slot:=Image[At+N*2]; Amount:=Image[At+N*2+1];
        if (Slot<2) or (Slot>=Image[H+7]-Image[H+8]) or (Amount<0) or
           (Amount>High(Integer)-Top) then Bad;
        Image[G+Slot]:=Top; Inc(Top,Amount)
      end
    end;
    Image[FreeWord]:=Top;
    ProcessRecord
  end;

  procedure ParseLine(S: PAnsiChar);
  var Depth,Index,N: Integer;
      Name: TName;
      T: ^TCommand;

    procedure Skip;
    begin
      while S^ in [' ',#9] do Inc(S)
    end;

  begin
    Skip;
    if S^=#0 then Exit;
    if CountTasks=Length(Tasks) then StdIO.Fail('Too many tasks');
    T:=@Tasks[CountTasks]; Inc(CountTasks);
    Clear(T,SizeOf(TCommand)); T^.Stack:=256;
    if S^='[' then begin
      Inc(S); Depth:=0;
      if not (S^ in ['0'..'9']) then StdIO.Fail('Expected stack size');
      while S^ in ['0'..'9'] do begin
        Depth:=Depth*10+Ord(S^)-48;
        if Depth>64 then StdIO.Fail('Stack out of range');
        Inc(S)
      end;
      if S^<>']' then StdIO.Fail('Expected ]');
      T^.Stack:=Depth*256; Inc(S); Skip
    end;
    N:=0;
    while not (S^ in [#0,' ',#9,'&']) do begin
      if (N>=High(Name)) or (S^ in ['/','\',':']) then StdIO.Fail('Invalid utility name');
      Name[N]:=S^; Inc(N); Inc(S)
    end;
    if N=0 then StdIO.Fail('Empty utility name');
    Name[N]:=#0;
    Skip; N:=Span(S);
    T^.Wait:=(N=0) or (S[N-1]<>'&');
    if not T^.Wait then Dec(N);
    while (N>0) and (S[N-1] in [' ',#9]) do Dec(N);
    if N>High(T^.Args) then StdIO.Fail('Task arguments too long');
    CopyBytes(S,@T^.Args,N);
    Index:=Find(@Name);
    if Index<0 then begin
      Index:=Locate(@Name); Items[Index].Time:=-1;
      if Name[0]<>'$' then Collect(Index,False) else Modules[Index].Phase:=3
    end;
    T^.Module:=Index;
    Inc(Modules[Index].Links)
  end;

  procedure Configure;
  var Posn,EndLine,LengthBytes,Next,H,Base,Global,Off,Delta: Integer;
      I,K,N,Previous,RootCount,Index: Integer;

    procedure AddText(S: PAnsiChar);
    var Bytes,Pos: Integer;
    begin
      Bytes:=Span(S); Pos:=Position; ReserveWords(2+Bytes div 4);
      Image[Pos]:=Bytes; Inc(Pos);
      Clear(@Image[Pos],Bytes div 4*4+4);
      CopyBytes(S,@Image[Pos],Bytes)
    end;

  begin
    RootCount:=NItems;
    if tskArgs.HasFlag('-','c') or tskArgs.HasFlag('-','e') or tskArgs.HasFlag('-','R') then begin
      if tskArgs.HasFlag('-','R') and not tskArgs.HasFlag('-','f') then
        StdIO.Fail('Use -Rf with a configuration file');
      if not tskArgs.ArgumentValue('cnf',Conf,N) then Conf:=Main;
      WithSuffix(Conf,'.cnf',Source);
      LengthBytes:=FileSize(@Source,High(Text));
      ReadAt(@Source,0,@Text,LengthBytes); Text[LengthBytes]:=#0;
      Posn:=0;
      while Posn<LengthBytes do begin
        EndLine:=Posn;
        while (EndLine<LengthBytes) and not (Text[EndLine] in [#0,#10,#13,#30]) do Inc(EndLine);
        Text[EndLine]:=#0; ParseLine(@Text[Posn]); Posn:=EndLine+1
      end;
      for I:=1 to tskArgs.WordCount-1 do begin
        Index:=Find(tskArgs.WordAt(I));
        if Index<0 then begin
          Index:=Locate(tskArgs.WordAt(I)); Items[Index].Time:=-1;
          Collect(Index,False)
        end
      end
    end;
    Image[Utilities]:=0; Image[Programs]:=0; Image[FirstTask]:=0; Image[EndPrograms]:=0;
    Previous:=Size-Trailer;
    if CountTasks>0 then Image[Utilities]:=Position;
    for I:=CountTasks-1 downto 0 do begin
      Next:=Position; ReserveWords(2);
      Image[Next]:=Image[FirstTask]; Image[FirstTask]:=Next;
      Image[Next+1]:=Tasks[I].Stack;
      AddText(@Items[Tasks[I].Module].Name);
      AddText(@Tasks[I].Args);
      ReserveWords(1); Image[Position-1]:=Ord(Tasks[I].Wait)
    end;
    for I:=RootCount to NItems-1 do begin
      if Modules[I].Length=0 then Continue;
      if Image[Utilities]=0 then Image[Utilities]:=Position;
      Next:=Position; N:=ModuleFile(@Items[I].Name);
      if (N<>Modules[I].Length) or (Code[1]<>Items[I].Time) then Invalid;
      ReserveWords(N+2);
      Image[Next]:=Image[Programs]; Image[Programs]:=Next;
      CopyBytes(@Code,@Image[Next+1],N*4);
      Image[Next+N+1]:=Modules[I].Links
    end;
    if Image[Utilities]<>0 then Image[EndPrograms]:=Position;
    Delta:=Position-Previous;
    if Delta<>0 then begin
      if (Image[FreeWord]<Previous) or ((Delta>0) and (Image[FreeWord]>High(Integer)-Delta)) then Bad;
      Inc(Image[FreeWord],Delta);
      for K:=0 to RootCount-1 do begin
        H:=Modules[K].Address; Global:=Modules[K].Global;
        if (H<Global+2) or (Image[Global]<H+16) or (Image[Global]>=Position) or
           (Image[Global]-H-16<>Image[H+3]) or (Cardinal(Image[H+4])>Cardinal(Position-Image[Global])) or
           (Cardinal(Image[H+7])>Cardinal(H-Items[K].Base-2)) then Bad;
        Base:=Image[Global]+Image[H+4];
        if Cardinal(Image[H+10])>Cardinal((Position-Base) div 2) then Bad;
        for I:=0 to Image[H+10]-1 do begin
          Off:=Image[Base+I*2];
          if (Off<2) or (Off>=Image[H+7]) or (Off>=H-Global) or (Image[Global+Off]<0) or
             ((Delta>0) and (Image[Global+Off]>High(Integer)-Delta)) then Bad;
          Inc(Image[Global+Off],Delta)
        end
      end
    end;
    ProcessRecord
  end;

  procedure Store;
  var Req: TCopyRequest;
      N,Offset: Integer;
  begin
    Req.Source:=@Destination;
    BIO.CopyOp(cmBeginReplace,Size*4,@Req);
    Offset:=0;
    while Offset<Size*4 do begin
      N:=Size*4-Offset; if N>copyChunk then N:=copyChunk;
      Req.Offset:=Offset; Req.Data:=@Image[Offset div 4]; Req.Count:=N;
      BIO.CopyOp(cmWrite,0,@Req); Inc(Offset,N)
    end;
    BIO.CopyOp(cmCommitReplace,0,@Req)
  end;

begin
  if (tskArgs.WordCount=0) or tskArgs.HasFlag('-','h') then begin
    Print('  "config"  system configuration utility program   (c) KRONOS'#10+
      'usage:'#10+
      '   config -m [-cv] system_name {codes} [cpu=N] [stack=N] [RES=N]'#10+
      '   config -c [-v]  system_name {codes} [cpu=N]'#10+
      '   config -r [-v]  system_name'#10+
      '   config -l       system_name'#10+
      {$ifndef CONFIG_292}
      '   config -R -f    system_name [cnf=cnf_name]'#10+
      {$endif}
      #10'   -c configurate system.cnf file with following syntax:'#10+
      '     { [ "["stk"]" ] util [ args ] [ "&" ] }'#10#10+
      '   cpu - version of instruction set (0,1,2)'#10#10+
      '   RES - reserves N words from address 0A0h'#10+
      '                                           Leopold, Mar 06 91'#10);
    Exit
  end;
  if tskArgs.HasFlag('-','b') or tskArgs.HasFlag('-','B') or tskArgs.HasFlag('-','I') then
    StdIO.Fail('Boot device installation unavailable');
  if not tskArgs.ArgumentNumber('cpu',CPU) then CPU:=2;
  if (CPU<0) or (CPU>2) then StdIO.Fail('Invalid cpu');
  SearchPath(True);
  if (Search[0]=#0) and tskEnv.GetEnv('BIN',Conf,Len) then begin
    if Cardinal(Len)>High(Search) then StdIO.Fail('BIN too long');
    CopyBytes(Conf,@Search,Len); Search[Len]:=#0
  end;
  Main:=tskArgs.WordAt(0);
  WithSuffix(Main,'.boot',Destination);
  NItems:=0; NRefs:=0; CountTasks:=0;
  Clear(@Modules,SizeOf(Modules));
  if tskArgs.HasFlag('-','m') then BuildKernel
  else if tskArgs.HasFlag('-','l') then begin LoadKernel(True); ListPrograms; Exit end
  else if tskArgs.HasFlag('-','r') or tskArgs.HasFlag('-','c') or tskArgs.HasFlag('-','R') or
          tskArgs.HasFlag('-','e') then begin
    LoadKernel(False);
    Stack:=Image[Process+5]-Image[Process]+Trailer;
    if (Stack<24) or (Stack>copyMaxBytes div 4) then Bad
  end else StdIO.Fail('expected -m, -l, -r, -c or -Rf');
  if tskArgs.HasFlag('-','r') or tskArgs.HasFlag('-','c') or tskArgs.HasFlag('-','R') or
     tskArgs.HasFlag('-','e') then Configure;
  Store
end;

begin
  Run
end.

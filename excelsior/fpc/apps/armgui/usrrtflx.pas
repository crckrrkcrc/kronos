program UsrRTFlx;
{$mode objfpc}{$H+}{$B-}{$J-}
{$define MEDIA_WRITE}
uses ExArmCopy, StdIO, tskArgs, BIO, UsrFileIO;

procedure Run;
{$I usrtextio.inc}
{$I usrmedia.inc}
const
  Empty=$200;
  Permanent=$400;
  EndMark=$800;
  Alphabet: PAnsiChar=' ABCDEFGHIJKLMNOPQRSTUVWXYZ$.?0123456789';
  HeaderBytes=10;
  SegmentBytes=1024;
type
  TSegment=array[0..SegmentBytes-1] of Byte;
  TFileName=array[0..10] of AnsiChar;
  TTriple=array[0..2] of Word;
  TLocation=record
    Segment,Pos,Start,Blocks,Step,EndPos: Integer
  end;
var
  Segments: array[1..31] of TSegment;
  Loaded: array[1..31] of Boolean;
  VolumeSize,SegmentCount,Need,SrcSize,Written,SourcePos,SrcPage: Integer;
  Initializing,Full,Quiet,Ascii,Listing,HaveFile,HaveSpace,WrittenCR: Boolean;
  Command,Name:TFileName;
  Local,Line:TName;
  KeyName:TTriple;
  Found,Space:TLocation;
  Source,Buffer:TChunk;

  procedure Invalid;
  begin
    Error('Invalid RT-11 directory')
  end;

  procedure Usage;
  begin
    Print('  rtflx v2.0  RT11 FLexible disks eXchange (c)1986-92 KRONOS'#10+
          'usage: rtflx.253.pas [dx=disk | image=file] [command parms] [-ds|-h]'#10+
          '  dir[/f]             - directory [/full]'#10+
          '  ini                 - initialize RT11 disk'#10+
          '  del file_name       - delete RT11 file'#10+
          '  cpf[/a/q] sou dest  - copy RT11 file to Excelsior'#10+
          '  cpt[/a/q] sou dest  - copy Excelsior file to RT11 disk'#10+
          '  dump                - dump of RT11 disk'#10+
          '  help                - commands help'#10+
          '  bye                 - exit of utility'#10+
          '  /q - no query    /a - ascii file copy'#10)
  end;

  function ReadLine(Prompt:PAnsiChar; var S:TName):Boolean;
  var N,K:Integer;
  begin
    Print(Prompt); Service(cmFlush); N:=0;
    repeat
      K:=Service(cmReadKey,nil,1);
      if (K<0) or (K=27) then Exit(False);
      if K in [10,13] then Break;
      if K in [8,127] then begin
        if N>0 then begin Dec(N); Print(#8' '#8) end
      end else if (K>=32) and (K<=126) and (N<High(S)) then begin
        S[N]:=Chr(K); StdIO.WriteString(@S[N],1); Inc(N)
      end
    until False;
    S[N]:=#0; Print(#10); Result:=True
  end;

  function Take(var P:PAnsiChar):PAnsiChar;
  begin
    while P^=' ' do Inc(P);
    Result:=P;
    while not (P^ in [#0,' ']) do Inc(P);
    if P^<>#0 then begin P^:=#0; Inc(P) end
  end;

  function Confirm(Prompt:PAnsiChar):Boolean;
  var K:Integer;
  begin
    Print(Prompt); Service(cmFlush);
    K:=Service(cmReadKey,nil,1); Print(#10);
    Result:=(K=Ord('y')) or (K=Ord('Y'))
  end;

  procedure Parse(P:PAnsiChar);
  var I:Integer;
  begin
    I:=0; Quiet:=Flag('q'); Ascii:=Flag('a'); Full:=False;
    while not (P^ in [#0,'/']) do begin
      if I>=High(Command) then Error('bad command');
      Command[I]:=P^; Inc(P); Inc(I)
    end;
    Command[I]:=#0;
    while P^<>#0 do begin
      if P^<>'/' then Error('bad command flags');
      Inc(P);
      case P^ of
        'a':Ascii:=True;
        'q':Quiet:=True;
        'f':Full:=True
      else Error('bad command flags') end;
      Inc(P)
    end
  end;

  procedure PackName(P:PAnsiChar);
  var I,J,K: Integer;
      C: AnsiChar;
      Ext: Boolean;
  begin
    I:=0; Ext:=False;
    for K:=0 to 2 do KeyName[K]:=0;
    while P^<>#0 do begin
      C:=P^; Inc(P);
      if C in ['a'..'z'] then C:=Chr(Ord(C)-32);
      if C='.' then begin
        if (I=0) or Ext then Error('invalid RT-11 name');
        I:=6; Ext:=True; Continue
      end;
      if (not Ext and (I>=6)) or (I>=9) or (C=' ') then Error('invalid RT-11 name');
      J:=1;
      while (J<40) and (Alphabet[J]<>C) do Inc(J);
      if J>=40 then Error('invalid RT-11 name');
      K:=0; if I>=3 then K:=1; if I>=6 then K:=2;
      if (I=0) or (I=3) or (I=6) then Inc(KeyName[K],J*1600)
      else if (I=1) or (I=4) or (I=7) then Inc(KeyName[K],J*40)
      else Inc(KeyName[K],J);
      Inc(I)
    end;
    if (I=0) or (Ext and (I=6)) then Error('invalid RT-11 name')
  end;

  procedure Decode(P:PByte);
  var I,J,W,Q,K:Integer;
      Triple:array[0..2] of AnsiChar;
  begin
    K:=0;
    for I:=0 to 2 do begin
      W:=GetWord(P); Inc(P,2);
      if W>=64000 then Invalid;
      for J:=2 downto 0 do begin
        Q:=Cardinal(W) div 40; Triple[J]:=Alphabet[W-Q*40]; W:=Q
      end;
      if (I=2) and (Triple[0]<>' ') then begin Name[K]:='.'; Inc(K) end;
      for J:=0 to 2 do if Triple[J]<>' ' then begin Name[K]:=Triple[J]; Inc(K) end
    end;
    Name[K]:=#0
  end;

  procedure Scan;
  var Id,Next,At,Step,Start,B,Mode,I,Used,Free,Count,PrevEnd,Top,LastEntry:Integer;
      P:^TSegment;
      Location:TLocation;
      Same:Boolean;
  begin
    for I:=1 to 31 do Loaded[I]:=False;
    HaveSpace:=False; HaveFile:=False; Used:=0; Free:=0; Count:=0;
    Id:=1; Top:=0; PrevEnd:=0;
    repeat
      if (Id<1) or (Id>31) or Loaded[Id] then Invalid;
      Loaded[Id]:=True;
      P:=@Segments[Id];
      ReadImage((4+Id*2)*512,1024,P);
      if Id=1 then begin
        SegmentCount:=GetWord(@P^[0]);
        Top:=GetWord(@P^[4]);
        if (SegmentCount<1) or (SegmentCount>31) or (Top<1) or (Top>SegmentCount) then Invalid
      end;
      Next:=GetWord(@P^[2]); Step:=GetWord(@P^[6])+14; Start:=GetWord(@P^[8]);
      if (GetWord(@P^[0])<>SegmentCount) or (Next>Top) or
         (Step>1012) or Odd(Step) or (Start<6+2*SegmentCount) or
         (Start>VolumeSize) or (Start<PrevEnd) then Invalid;
      if Listing and Full then begin Print('Directory segment '); Number(Id); Print(#10) end;
      At:=HeaderBytes; LastEntry:=-1;
      repeat
        if At>1022 then Invalid;
        Mode:=GetWord(@P^[At]);
        if Mode=EndMark then Break;
        if (At>1022-Step) or ((Mode and $700)<>Empty) and ((Mode and $700)<>Permanent) and ((Mode and $700)<>$100) then Invalid;
        B:=GetWord(@P^[At+8]);
        if B>VolumeSize-Start then Invalid;
        Location.Segment:=Id; Location.Pos:=At; Location.Start:=Start;
        Location.Blocks:=B; Location.Step:=Step; Location.EndPos:=0;
        if Mode=Empty then begin
          Inc(Free,B);
          if Listing and Full then Print('< UNUSED >');
          if (Need>0) and (B>=Need) and not HaveSpace then LastEntry:=At
        end else begin
          Inc(Count); Inc(Used,B);
          if Listing then begin Decode(@P^[At+2]); Print(@Name) end;
          Same:=True;
          for I:=0 to 2 do if GetWord(@P^[At+2+2*I])<>KeyName[I] then Same:=False;
          if Same and not Listing then begin
            if HaveFile then Invalid;
            Found:=Location; HaveFile:=True
          end
        end;
        if Listing and (Full or (Mode<>Empty)) then begin
          Number(B,6);
          if Full then begin Print('  START: '); Number(Start,6) end;
          Print(#10)
        end;
        Inc(Start,B); Inc(At,Step)
      until False;
      if LastEntry>=0 then begin
        B:=GetWord(@P^[LastEntry+8]);
        if (B=Need) or (At+Step<=1022) then begin
          Space.Segment:=Id; Space.Pos:=LastEntry; Space.Step:=Step;
          Space.Blocks:=B; Space.EndPos:=At; Space.Start:=GetWord(@P^[8]);
          I:=HeaderBytes;
          while I<LastEntry do begin Inc(Space.Start,GetWord(@P^[I+8])); Inc(I,Step) end;
          HaveSpace:=True
        end
      end;
      PrevEnd:=Start; Id:=Next
    until Id=0;
    if Listing then begin
      Number(Count); Print(' Files '); Number(Used); Print(' Blocks'#10);
      Number(Free); Print(' Free blocks'#10)
    end
  end;

  procedure EditPage(var Page:TChunk; Pos,N:Integer);
  const
    Home:array[0..22] of Word=(1,6,&107251,&046052,&041101,&051117,&052101,&051117,
         &025131,&042524,&046522,&020056,&054523,&052123,&046505,&042504,
         &051103,&030524,&040461,&025040,&025040,&025040,&025040);
    Boot:array[0..8] of Word=(&240,&12706,&1000,&4067,&44,&15,&47517,&26524,&26056);
    HaltCode:array[0..8] of Word=(&5015,&200,&105737,&177564,&100375,&112037,&177566,&100372,&777);
  var I,J,A,B,K,M:Integer;
  begin
    if Initializing and (Pos=0) then begin
      for I:=0 to 1023 do Page[I]:=0;
      for I:=0 to 8 do begin
        PutWord(@Page[2*I],Boot[I]); PutWord(@Page[36+2*I],HaltCode[I])
      end;
      for I:=0 to High(Home) do PutWord(@Page[512+466+2*I],Home[I])
    end;
    for I:=1 to SegmentCount do if Loaded[I] then begin
      A:=(4+2*I)*512;
      if (A>=Pos) and (A+1024<=Pos+N) then
        for J:=0 to 1023 do Page[A-Pos+J]:=Segments[I][J]
    end;
    if Need=0 then Exit;
    A:=Space.Start*512; B:=A+Need*512;
    if A<Pos then A:=Pos;
    if B>Pos+N then B:=Pos+N;
    K:=A-Pos;
    while K<B-Pos do begin
      if SourcePos>=SrcSize then begin
        if Ascii and (SourcePos=SrcSize) then begin
          Page[K]:=26; Inc(SourcePos)
        end else Page[K]:=0;
        Inc(K); Continue
      end;
      if (SrcPage<0) or (SourcePos>=SrcPage+copyChunk) then begin
        SrcPage:=SourcePos; M:=SrcSize-SrcPage;
        if M>copyChunk then M:=copyChunk;
        ReadBytes(@Local,SrcPage,@Source,M)
      end;
      if Ascii and (Source[SourcePos-SrcPage]=30) then begin
        if not WrittenCR then begin Page[K]:=13; WrittenCR:=True end
        else begin Page[K]:=10; WrittenCR:=False; Inc(SourcePos) end
      end else begin
        Page[K]:=Source[SourcePos-SrcPage]; Inc(SourcePos)
      end;
      Inc(K)
    end
  end;

  procedure FormatImage;
  var I,J:Integer;
      Answer:TName;
  begin
    if not Quiet and not Confirm('Initialize RT-11 image (уверены)? [y/N] ') then Exit;
    SegmentCount:=2;
    if not Quiet then begin
      if not ReadLine('Directory segments [2]? ',Answer) then Exit;
      if Answer[0]<>#0 then begin
        I:=0; SegmentCount:=0;
        while Answer[I]<>#0 do begin
          if not (Answer[I] in ['0'..'9']) or (I>=2) then Error('invalid segment count');
          SegmentCount:=SegmentCount*10+Ord(Answer[I])-48; Inc(I)
        end
      end
    end;
    if (SegmentCount<1) or (SegmentCount>31) or (VolumeSize<=6+2*SegmentCount) then Invalid;
    for I:=1 to 31 do Loaded[I]:=False;
    for I:=1 to SegmentCount do begin
      Loaded[I]:=True;
      for J:=0 to 1023 do Segments[I][J]:=0
    end;
    with Space do begin
      Start:=6+SegmentCount*2;
      PutWord(@Segments[1][0],SegmentCount); PutWord(@Segments[1][4],1);
      PutWord(@Segments[1][8],Start);
      PutWord(@Segments[1][10],Empty); PutWord(@Segments[1][18],VolumeSize-Start);
      PutWord(@Segments[1][22],&13411); PutWord(@Segments[1][24],EndMark)
    end;
    CommitImage
  end;

  procedure Delete;
  var At,Length,Next,Size,J:Integer;
      P:^TSegment;
  begin
    if not HaveFile then Error('RT-11 file missing');
    P:=@Segments[Found.Segment]; At:=Found.Pos; Length:=Found.Blocks;
    if (GetWord(@P^[At]) and ($8000 or $4000)<>0) then Error('RT-11 file protected');
    if (At>=HeaderBytes+Found.Step) and (GetWord(@P^[At-Found.Step])=Empty) then begin
      Dec(At,Found.Step); Inc(Length,GetWord(@P^[At+8]))
    end;
    Next:=Found.Pos+Found.Step;
    if GetWord(@P^[Next])=Empty then begin
      Inc(Length,GetWord(@P^[Next+8])); Inc(Next,Found.Step)
    end;
    PutWord(@P^[At],Empty); PutWord(@P^[At+8],Length);
    Size:=Next-At-Found.Step;
    if Size>0 then
      for J:=Next to 1023 do P^[J-Size]:=P^[J];
    CommitImage
  end;

  procedure PutFile;
  var I,N,J,Total,K:Integer;
      P:^TSegment;
  begin
    if not Stat(@Local) then Check(copyMissing,@Local);
    if Req.Directory or Req.Special or (Cardinal(Req.Size)>Cardinal(ImageSize)) then Error('invalid file length');
    SrcSize:=Req.Size; Total:=SrcSize;
    if Ascii then begin
      I:=0;
      while I<SrcSize do begin
        N:=SrcSize-I; if N>copyChunk then N:=copyChunk;
        ReadBytes(@Local,I,@Buffer,N);
        for J:=0 to N-1 do if Buffer[J]=30 then Inc(Total);
        Inc(I,N)
      end
    end;
    Need:=(Total+511) shr 9;
    if Ascii or (Total=0) then Need:=(Total shr 9)+1;
    Scan;
    if HaveFile then Error('RT-11 file already exists');
    if not HaveSpace then Error('RT-11 disk full');
    if not Quiet and not Confirm('Copy to RT-11? [y/N] ') then Exit;
    with Space do begin
      P:=@Segments[Segment];
      if Blocks>Need then begin
        for K:=EndPos+1 downto Pos do P^[K+Step]:=P^[K];
        PutWord(@P^[Pos+Step+8],Blocks-Need)
      end;
      for K:=0 to Step-1 do P^[Pos+K]:=0;
      PutWord(@P^[Pos],Permanent);
      for K:=0 to 2 do PutWord(@P^[Pos+2+K*2],KeyName[K]);
      PutWord(@P^[Pos+8],Need); PutWord(@P^[Pos+12],&13411)
    end;
    SourcePos:=0; SrcPage:=-1; WrittenCR:=False;
    CommitImage
  end;

  procedure GetFile;
  var Pos,I,J,N,Left,K:Integer;
      CR:Boolean;

    procedure WriteByte(B:Byte);
    begin
      Source[Written]:=B; Inc(Written);
      if Written=copyChunk then begin
        if J=1 then WriteBytes(@Source,copyChunk,Pos);
         Inc(Pos,copyChunk); Written:=0
      end
    end;

  begin
    if not HaveFile then Error('RT-11 file missing');
    if Stat(@Local) then Error('file exists');
    N:=Found.Blocks*512;
    if Ascii and (N>0) then begin
      ReadImage((Found.Start+Found.Blocks-1)*512,512,@Buffer);
      I:=0; while (I<512) and (Buffer[I]<>26) do Inc(I);
      Dec(N,512-I)
    end;
    if N>16*1024*1024 then Error('file too large');
    if not Ascii then begin
      Service(cmBeginReplace,@Local,N);
      Pos:=0;
      while Pos<N do begin
        I:=N-Pos; if I>copyChunk then I:=copyChunk;
        ReadImage(Found.Start*512+Pos,I,@Buffer); WriteBytes(@Buffer,I,Pos); Inc(Pos,I)
      end;
      Service(cmCommitReplace); Exit
    end;
    { Calculate the translated size before starting the destination. }
    for J:=0 to 1 do begin
      if J=1 then Service(cmBeginReplace,@Local,Pos+Written);
      Written:=0; Pos:=0; Left:=N; CR:=False;
      while Left>0 do begin
        I:=N-Left; if Left>copyChunk then K:=copyChunk else K:=Left;
        ReadImage(Found.Start*512+I,K,@Buffer);
        for I:=0 to K-1 do begin
          if CR and (Buffer[I]<>10) then WriteByte(13);
          CR:=Buffer[I]=13;
          if Buffer[I]=10 then WriteByte(30)
          else if not CR then WriteByte(Buffer[I])
        end;
        Dec(Left,K)
      end;
      if CR then WriteByte(13);
      if J=1 then begin
        WriteBytes(@Source,Written,Pos); Service(cmCommitReplace)
      end
    end
  end;

  procedure Dump;
  var I,J,A,N:Integer;
      P:TBlock;
      Digits:array[0..6] of AnsiChar;
      Answer:TName;
  begin
    while ReadLine('Block? ',Answer) and (Answer[0]<>#0) do begin
      I:=0; N:=0;
      while Answer[I]<>#0 do begin
        if (N>=VolumeSize) or not (Answer[I] in ['0'..'9']) then Error('bad block');
        N:=N*10+Ord(Answer[I])-48; Inc(I)
      end;
      if N>=VolumeSize then Error('bad block');
      ReadImage(N*512,512,@P); Digits[6]:=#0;
      for I:=0 to 255 do begin
        A:=GetWord(@P[I*2]);
        for J:=5 downto 0 do begin Digits[J]:=Chr(48+(A and 7)); A:=A shr 3 end;
        Print(@Digits); Print(' ');
        if (I and 7)=7 then begin
          Print('|');
          for J:=I*2-14 to I*2+1 do begin
            if (P[J]<32) or (P[J]>126) then P[J]:=46;
            StdIO.WriteString(@P[J],1)
          end;
          Print(#10)
        end
      end
    end
  end;

  procedure Execute(First,Second:PAnsiChar);
  var Adding,RemoveFile,ReadFile:Boolean;
  begin
    Initializing:=Equal(@Command,'ini');
    Listing:=Equal(@Command,'dir');
    Adding:=Equal(@Command,'cpt');
    ReadFile:=Equal(@Command,'cpf');
    RemoveFile:=Equal(@Command,'del');
    if Equal(@Command,'help') then begin Usage; Exit end;
    if (First=nil) or (First^=#0) then First:=nil;
    if (Second=nil) or (Second^=#0) then Second:=nil;
    if not (Initializing or Listing or Adding or ReadFile or RemoveFile or Equal(@Command,'dump')) or
      ((First<>nil)<>(Adding or ReadFile or RemoveFile)) or ((Second<>nil)<>(Adding or ReadFile)) then
      Error('invalid RT-11 command');
    if not OpenImage('/dev/fd0',Initializing or Adding or RemoveFile) then Error('no such RT-11 device');
    VolumeSize:=ImageSize shr 9;
    if (VolumeSize<=8) or (VolumeSize>65535) then Invalid;
    Need:=0;
    if Initializing then FormatImage
    else if Listing then Scan
    else if Equal(@Command,'dump') then Dump
    else if Adding then begin Save(Local,First); PackName(Second); PutFile end
    else begin
      PackName(First); Scan;
      if ReadFile then begin Save(Local,Second); GetFile end else Delete
    end;
    Service(cmClose)
  end;

var P,A,B:PAnsiChar;
begin
  if Flag('h') then begin Usage; Exit end;
  if tskArgs.WordCount>0 then begin
    if tskArgs.WordCount>3 then Error('too many arguments');
    Parse(WordAt(0));
    if not Equal(@Command,'bye') then Execute(WordAt(1),WordAt(2));
    Exit
  end;
  while ReadLine('flx>',Line) do begin
    P:=@Line; Parse(Take(P));
    if Equal(@Command,'bye') then Break;
    if Command[0]=#0 then Continue;
    A:=Take(P); B:=Take(P);
    Execute(A,B)
  end
end;

begin
  Run
end.

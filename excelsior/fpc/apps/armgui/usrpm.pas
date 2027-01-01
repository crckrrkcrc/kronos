program UsrPM;
{$mode objfpc}{$H+}{$B-}{$J-}
uses ExArmCopy, ExArmClock, UsrFileIO, StdIO, tskArgs, BIO, osKernel;

{$define PM}
{$I usrmxcompile.inc}

{ One dependency bitset per source. Only definitions impose a build edge;
  an implementation of X also follows X.d. }
procedure Run;
const
  MaxFiles=128;
  MaxBatch=32768;
type
  TFileName=array[0..255] of AnsiChar;
  TModule=record
    Name,Path: TFileName;
    Parent: array[0..3] of Cardinal;
    Selected,Definition: Boolean;
    Mark: Byte
  end;
var
  Items: array[0..MaxFiles-1] of TModule;
  Order: array[0..MaxFiles-1] of Integer;
  Source: array[0..98303] of AnsiChar;
  Batch: array[0..MaxBatch-1] of AnsiChar;
  Count,NOrder,NBatch,Current,Key,Width,I,CompLen,GraphLen: Integer;
  Command,GraphName:PAnsiChar;
  CompData,GraphData: TFileName;

  Tty,All: Boolean;

  procedure Print(S: PAnsiChar);
  begin
    StdIO.WriteString(S)
  end;

  function Span(P: PAnsiChar): Integer;
  begin
    Result:=0;
    while P[Result]<>#0 do Inc(Result)
  end;

  procedure CopyName(S:PAnsiChar; out Dest:TFileName; N: Integer);
  var J:Integer;
  begin
    if Cardinal(N)>High(Dest) then StdIO.Fail('Module path too long');
    for J:=0 to N-1 do Dest[J]:=S[J];
    Dest[N]:=#0
  end;

  function Same(S,T:PAnsiChar): Boolean;
  begin
    while (S^<>#0) and (S^=T^) do begin Inc(S); Inc(T) end;
    Result:=S^=T^
  end;

  procedure ScanDirectory(Pattern: PAnsiChar);
  var Req: TCopyRequest;
      N,Status,Size,J: Integer;
      IsDef: Boolean;
  begin
    Req.Source:=Pattern;
    Status:=BIO.CopyOp(cmStart,1,@Req);
    if Status<>0 then BIO.CopyOp(cmCheck,Status,@Req);
    repeat
      Status:=BIO.CopyOp(cmAdvance,0,@Req);
      if Status<>1 then Break;
      while BIO.CopyOp(cmNext,0,@Req)=1 do begin
        if Req.Mode and 13<>0 then Continue;
        Size:=Span(Req.Name);
        if (Size<3) or (Req.Name[Size-2]<>'.') or not (Req.Name[Size-1] in ['d','m']) then Continue;
        IsDef:=Req.Name[Size-1]='d';
        J:=0;
        while (J<Count) and not Same(@Items[J].Path,Req.Source) do Inc(J);
        if J<Count then Continue;
        if Count=MaxFiles then StdIO.Fail('Too many files in project');
        N:=Count; Inc(Count);
        CopyName(Req.Name,Items[N].Name,Size-2);
        CopyName(Req.Source,Items[N].Path,Span(Req.Source));
        Items[N].Definition:=IsDef;
        Items[N].Selected:=False
      end
    until False;
    if Status<>0 then begin Req.Source:=Pattern; BIO.CopyOp(cmCheck,Status,@Req) end
  end;

  procedure Dependencies(Item: Integer);
  var S,N,Last,L,Level,J,LineStart: Integer;
      Id: TFileName;
      PartOfImport: Boolean;
      Q: AnsiChar;

    procedure AddEdge(ModuleId:PAnsiChar);
    var K: Integer;
    begin
      for K:=0 to Count-1 do if (K<>Item) and Items[K].Definition and Same(@Items[K].Name,ModuleId) then begin
        Items[Item].Parent[K shr 5]:=Items[Item].Parent[K shr 5] or (Cardinal(1) shl (K and 31));
        Exit
      end
    end;

  begin
    for J:=0 to 3 do Items[Item].Parent[J]:=0;
    if not Items[Item].Definition then AddEdge(@Items[Item].Name);
    Last:=UsrFileIO.FileSize(@Items[Item].Path,SizeOf(Source)-2);
    S:=0;
    while S<Last do begin
      N:=Last-S;
      if N>65536 then N:=65536;
      ReadAt(@Items[Item].Path,S,@Source[S],N); Inc(S,N)
    end;
    Source[Last]:=#0; Source[Last+1]:=#0;
    S:=0; Level:=0; PartOfImport:=False;
    while S<Last do begin
      if (Source[S]='(') and (Source[S+1]='*') then begin Inc(S,2); Inc(Level) end
      else if (Level>0) and (Source[S]='*') and (Source[S+1]=')') then begin Inc(S,2); Dec(Level) end
      else if Level>0 then Inc(S)
      else if (Source[S]='-') and (Source[S+1]='-') then begin
        while (S<Last) and not (Source[S] in [#10,#30]) do Inc(S)
      end else if Source[S] in ['"',#39] then begin
        Q:=Source[S]; Inc(S);
        while (S<Last) and (Source[S]<>Q) do Inc(S);
        Inc(S)
      end else if Source[S] in ['A'..'Z','a'..'z','_'] then begin
        LineStart:=S;
        while Source[S] in ['A'..'Z','a'..'z','0'..'9','_'] do Inc(S);
        L:=S-LineStart;
        CopyName(@Source[LineStart],Id,L);
        if Same(@Id,'FROM') then begin PartOfImport:=True end
        else if Same(@Id,'IMPORT') then PartOfImport:=True
        else if PartOfImport then begin
          J:=S; while (J<Last) and (Source[J]<=' ') do Inc(J);
          if Source[J]<>':' then AddEdge(@Id)
        end
      end else begin
        if Source[S]=';' then PartOfImport:=False;
        Inc(S)
      end
    end
  end;

  function Depends(X,Y: Integer): Boolean;
  begin
    Result:=(Items[X].Parent[Y shr 5] and (Cardinal(1) shl (Y and 31)))<>0
  end;

  procedure Visit(N: Integer);
  var J: Integer;
  begin
    if Items[N].Mark=2 then Exit;
    if Items[N].Mark=1 then StdIO.Fail('Import cycle: ',@Items[N].Name);
    Items[N].Mark:=1;
    for J:=0 to Count-1 do if Depends(N,J) then Visit(J);
    Order[NOrder]:=N; Inc(NOrder);
    Items[N].Mark:=2
  end;

  procedure Append(S:PAnsiChar);
  begin
    while S^<>#0 do begin
      if NBatch>=Length(Batch) then StdIO.Fail('Batch file too large');
      Batch[NBatch]:=S^; Inc(NBatch); Inc(S)
    end
  end;

  procedure BatchFile(Generate: Boolean);
  var J,N,Col: Integer;
      BatchName:PAnsiChar;
  begin
    NBatch:=0; Col:=0;
    for J:=0 to NOrder-1 do begin
      N:=Order[J];
      if Generate and Items[N].Definition then Continue;
      if (Col>0) and (Col+1+Span(@Items[N].Path)>Width) then begin Append(#30); Col:=0 end;
      if Col=0 then begin Append(Command); Col:=Span(Command) end;
      Append(' '); Append(@Items[N].Path);
      Inc(Col,1+Span(@Items[N].Path))
    end;
    if NBatch>0 then Append(#30);
    if not tskArgs.ArgumentValue('batch',BatchName,N) then BatchName:='pmcomp.@';
    if NBatch>0 then begin
      UsrFileIO.CreateFile(BatchName,@Batch,NBatch);
      Print('Wrote '); Print(BatchName); Print(#10)
    end
  end;

  procedure MakeGraph;
  var N,J: Integer;
  begin
    NBatch:=0;
    for N:=0 to Count-1 do begin
      Append(@Items[N].Path); Append(':');
      for J:=0 to Count-1 do if Depends(N,J) then begin Append(' '); Append(@Items[J].Path) end;
      Append(#30)
    end;
    UsrFileIO.CreateFile(GraphName,@Batch,NBatch)
  end;

  procedure Display;
  var J,N:Integer;
  begin
    if Tty then Print(#27'[2J'#27'[H');
    Print('  Project Manager    '); Number(Count); Print(' files    ');
    Print('compiler '); Print(Command); Print(#10);
    for J:=0 to NOrder-1 do begin
      N:=Order[J];
      if Tty and (J shr 4<>Current shr 4) then Continue;
      if J=Current then Print('> ') else Print('  ');
      if Items[N].Selected then Print('[x] ') else Print('[ ] ');
      Print(@Items[N].Path); Print(#10)
    end;
    Print('Space select   A all   S sort   G graph   B batch   C compile   Q quit'#10)
  end;

  procedure Collect;
  var J: Integer;
  begin
    Count:=0; Current:=0;
    if tskArgs.WordCount=0 then ScanDirectory('*.?')
    else for J:=0 to tskArgs.WordCount-1 do ScanDirectory(tskArgs.WordAt(J));
    if Count=0 then StdIO.Fail('No modules in project, sorry ...');
    for J:=0 to Count-1 do Dependencies(J)
  end;

  procedure Sort;
  var J: Integer;
  begin
    NOrder:=0; All:=True;
    for J:=0 to Count-1 do begin
      Items[J].Mark:=0;
      if Items[J].Selected then All:=False
    end;
    for J:=0 to Count-1 do if All or Items[J].Selected then Visit(J)
  end;

begin
  if tskArgs.HasFlag('-','#') then begin Print('Project Manager v2.4.1 20-Feb-92 Andy (c) KRONOS'#10); Exit end;
  if tskArgs.HasFlag('-','h') then begin
    Print('  "pm"  project manager utility program (c) KRONOS'#10'usage:'#10+
      '   pm [+E] [-h] [comp=compiler] [batch=compfile]'#10+
      '                [W=max_@file_width] {file_tree}'#10'                                   Andy, 16-Nov-90'#10);
    Exit
  end;
  if not tskArgs.ArgumentNumber('W',Width) then Width:=250;
  if Width<4 then StdIO.Fail('Invalid line width');
  if not tskArgs.ArgumentValue('comp',Command,CompLen) then Command:='mx';
  if Span(Command)>High(CompData) then StdIO.Fail('Compiler path too long');
  CopyName(Command,CompData,Span(Command)); Command:=@CompData;
  if not tskArgs.ArgumentValue('links',GraphName,GraphLen) then GraphName:='pm.links';
  if Span(GraphName)>High(GraphData) then StdIO.Fail('Graph path too long');
  CopyName(GraphName,GraphData,Span(GraphName)); GraphName:=@GraphData;
  Tty:=osKernel.ClockOp(clkIsTty,0,nil)<>0;
  Collect; Sort;
  if tskArgs.HasFlag('+','E') then MakeGraph;
  repeat
    Display;
    if not Tty then Exit;
    Key:=osKernel.ClockOp(clkReadKey,1,nil);
    case Key of
      -1,81,113: Exit;
      128,131: if Current>0 then Dec(Current);
      129,130: if Current<NOrder-1 then Inc(Current);
      13,32: with Items[Order[Current]] do Selected:=not Selected;
      27,65,97: for I:=0 to Count-1 do Items[I].Selected:=Key<>27;
      82,114: begin Collect; Sort end;
      83,115: begin Sort; Current:=0 end;
      71,103: MakeGraph;
      66,98: begin Sort; Current:=0; BatchFile(False) end;
      67,99: begin
        Sort; Current:=0;
        for I:=0 to NOrder-1 do begin
          Compile(@Items[Order[I]].Path)
        end
      end;
      72,104,144: begin
        Print('R rescan     G write import graph     Esc unselect'#10+
              'C compile (definition files and program modules)  B generate batch file'#10);
        osKernel.ClockOp(clkReadKey,1,nil)
      end
    end
  until False
end;

begin
  Run
end.

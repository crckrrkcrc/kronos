program UsrTN;
{$mode objfpc}{$H+}{$B-}{$J-}{$codepage utf8}
uses ExArmCopy, StdIO, tskArgs, BIO, UsrFileIO;

{$I usrpcbfile.inc}

procedure Run;
{$I usrpcbmodel.inc}
{$I usrpedtopology.inc}
{$I ../../src/sys/api/exmatchbytes.inc}
var Path: TBoardPath;
    Pattern: TBoardPath;
    Request: TCopyRequest;
    Root,MaskLen,Routable,Power,Fixed,I,Id: Integer;

  {$I usrpcbavailable.inc}

  function Selected(Net: Integer): Boolean;
  var N: Integer; S: PAnsiChar;
  begin
    if (Net<0) or (ModelTag(Net)<>SignalTag) then Exit(False);
    S:=NodeName(Net); N:=0;
    while (N<16) and (S[N]<>#0) do Inc(N);
    Result:=MatchBytes(@Pattern,S,MaskLen,N)
  end;

  procedure CheckChain(Net: Integer);
  var Gaps,Digit,Flags: Integer;
  begin
    Gaps:=Areas(NetTrack(Net))-1;
    if Gaps<=0 then Exit;
    Digit:=Gaps-(Cardinal(Gaps) div 10)*10;
    Text('В сигнале '); Field(NodeName(Net));
    if (Gaps<10) or (Gaps>20) then begin
      if Digit=1 then begin Text(' найден  '); Number(Gaps); Text(' разрыв'#10) end
      else if Digit in [2..4] then begin Text(' найдено '); Number(Gaps); Text(' разрыва'#10) end
      else begin Text(' найдено '); Number(Gaps); Text(' разрывов'#10) end
    end else begin Text(' найдено '); Number(Gaps); Text(' разрывов'#10) end;
    Flags:=W[Obj[Net]+6];
    if Flags and 1<>0 then Inc(Power,Gaps)
    else if Flags and 4<>0 then Inc(Fixed,Gaps)
    else Inc(Routable,Gaps)
  end;

  function ReplacementName(Net: Integer; out S: TLabel16): Boolean;
  var Key,N: Integer;
      Input: array[0..48] of AnsiChar;
      R: TCopyRequest;
  begin
    Text('Введите новое имя для цепи '); Field(NodeName(Net)); Text(':');
    N:=0;
    repeat
      BIO.CopyOp(cmFlush,0,nil);
      Key:=BIO.CopyOp(cmReadKey,1,nil);
      case Key of
        -1,27: Exit(False);
        10,13: Break;
        8,127: if N>0 then begin Dec(N); Text(#8' '#8) end;
        32..126,128..255: if N<High(Input) then begin
          Input[N]:=Chr(Key); StdIO.WriteString(@Input[N],1); Inc(N)
        end
      end
    until False;
    Text(#10);
    if N=0 then LabelCopy(@S,NodeName(Net))
    else begin
      Input[N]:=#0; R.Source:=@Input;
      BIO.CopyOp(cmEncode,0,@R);
      LabelCopy(@S,R.Target)
    end;
    Result:=True
  end;

  procedure Connect(Net: Integer; const NewName: TLabel16);
  var K,J,Target,N,Old,Dest,Pin,Pool,Items: Integer;
  begin
    Old:=ObjectOf(Net,SignalTag);
    Target:=-1;
    for K:=0 to W[Root+1]-1 do begin
      J:=ListItem(Root+1,K);
      if (J>=0) and (ModelTag(J)=SignalTag) and Matches(NodeName(J),@NewName) then Target:=J
    end;
    if Target=Net then Exit;
    { tn never writes the model back. A rename can reuse the old object
      when the requested net does not yet exist. }
    if Target=-1 then begin LabelCopy(NodeName(Net),@NewName); Exit end;
    Dest:=Obj[Target];
    N:=W[Old+1]+W[Dest+1];
    if N>65536 then Limit;
    Pool:=ReserveWords(N+1); W[Pool]:=N;
    Items:=W[Dest+1];
    for K:=0 to Items-1 do W[Pool+1+K]:=ListItem(Dest+1,K);
    for K:=0 to W[Old+1]-1 do begin
      Pin:=ListItem(Old+1,K);
      if Pin>=0 then W[ObjectOf(Pin,PinTag)+2]:=Target;
      W[Pool+1+Items+K]:=Pin
    end;
    W[Dest+1]:=N; W[Dest+2]:=Pool;
    Old:=NetTrack(Net); Dest:=NetTrack(Target);
    if Old>=0 then begin
      if Dest=-1 then W[Obj[Target]+4]:=W[Obj[Net]+4]
      else begin
        Items:=SegmentCount(Dest); N:=Items+SegmentCount(Old);
        Pool:=ReserveWords(3+N*3);
        W[Pool]:=W[Dest]; W[Pool+1]:=N; W[Pool+2]:=N;
        for K:=0 to 3*Items-1 do W[Pool+3+K]:=W[Dest+3+K];
        for K:=0 to 3*(N-Items)-1 do W[Pool+3+Items*3+K]:=W[Old+3+K];
        Obj[W[Obj[Target]+4]]:=Pool
      end
    end;
    for K:=0 to W[Root+1]-1 do
      if ListItem(Root+1,K)=Net then W[W[Root+2]+1+K]:=-1
  end;

  procedure Shorts(Net: Integer);
  var A: TLineSeg;
      Track,N,J,L,Other: Integer;
      First,Next: TLabel16;
  begin
    Track:=NetTrack(Net);
    N:=SegmentCount(Track);
    for J:=0 to N-1 do begin
      LineAt(Track,J,A);
      for L:=0 to 7 do if A.Mask and (1 shl L)<>0 then begin
        Other:=Crossed(Net,A,1 shl L);
        if Other<0 then Continue;
        Text('Сегмент ('); Number(A.X1); Text(','); Number(A.Y1);
        Text('-'); Number(A.X2); Text(','); Number(A.Y2); Text(') ');
        Field(NodeName(Net)); Text(' замыкает на сигнал '); Field(NodeName(Other)); Text(#10);
        if tskArgs.HasFlag('-','m') then begin
          if not ReplacementName(Net,First) or not ReplacementName(Other,Next) then Exit;
          Connect(Net,First); Connect(Other,Next);
          Exit
        end
      end
    end
  end;

begin
  if (tskArgs.WordCount=0) or tskArgs.HasFlag('-','h') then begin
    Text('tn <model name> [<pattern for signal names>]'#10+
         '   Проверка технологических норм в модели печатной платы.'#10+
         '   Ключи:'#10'-h    подсказка'#10'-s    отмена поиска коротких замыканий'#10+
         '-m    переименование (слияние) замкнувших сигналов'#10+
         '-c    отмена поиска отсутствующих связей'#10+
         '-p    выдать список неподключенных выводов компонентов'#10);
    Exit
  end;
  Nodes:=0; UsedWords:=0;
  PathOf(tskArgs.WordAt(0),{$ifdef PED_CDS}''{$else}'.mdl'{$endif},Path);
  if not Available then Exit;
  LoadModel(@Path,22); Root:=Obj[0];
  if tskArgs.WordCount<2 then begin Pattern[0]:='*'; MaskLen:=1 end
  else begin
    Request.Source:=tskArgs.WordAt(1);
    BIO.CopyOp(cmEncode,0,@Request);
    MaskLen:=0;
    while (MaskLen<High(Pattern)) and (Request.Target[MaskLen]<>#0) do begin
      Pattern[MaskLen]:=Request.Target[MaskLen]; Inc(MaskLen)
    end;
    if Request.Target[MaskLen]<>#0 then StdIO.Fail('pattern too long')
  end;
  if not tskArgs.HasFlag('-','c') then begin
    Routable:=0; Power:=0; Fixed:=0;
    for I:=0 to W[Root+1]-1 do begin
      Id:=ListItem(Root+1,I);
      if Selected(Id) then CheckChain(Id)
    end;
    Number(Routable,4); Text(' разрывов пригодных к автотрассировке.'#10);
    Number(Power,4); Text(' разрывов в цепях питания.'#10);
    Number(Fixed,4); Text(' разрывов трассировщику обрабатывать запрещено.'#10)
  end;
  if not tskArgs.HasFlag('-','s') then
    for I:=0 to W[Root+1]-1 do begin
      Id:=ListItem(Root+1,I);
      if Selected(Id) then Shorts(Id)
    end;
  { CheckPins (-p) is empty in every archived version of tn.m. }
end;

begin
  Run
end.

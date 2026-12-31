program UsrTL;
{$mode objfpc}{$H+}{$B-}{$J-}{$codepage utf8}
uses ExArmCopy, StdIO, tskArgs, BIO, UsrFileIO;

{$I usrpcbfile.inc}

procedure Run;
{$I usrpcbmodel.inc}
{$I usrpedtopology.inc}
const
  ToolPath='ped.tools';
  HelpText='    tl <model name> [t=<tool>]'#10+
    '  Автоматическая трассировка связей в модели печатной платы.'#10+
    '  Ключи:'#10't=<tool>  выбор инструмента.'#10+
    '-n        удалить результаты предидущих итераций.'#10+
    '-c        удалить результаты предидущих итераций и кончить.'#10+
    '-g        осуществить сглаживание.'#10;
type
  TTool=record
    Radius,Via,Drill,DX,DY,ViaDX,ViaDY,Magic: LongInt
  end;
var ToolTable: array[0..31] of TTool;
    Path: TBoardPath;
    Tool,Radius,Via,Root,Budget,K,Net,Head,Answer: Integer;
    Updated: Boolean;

  procedure ReadTools;
  var I: Integer;
      R: TCopyRequest;
  begin
    R.Source:=ToolPath; R.Data:=@ToolTable; R.Offset:=0; R.Count:=SizeOf(ToolTable);
    if BIO.CopyOp(cmTryRead,0,@R)=SizeOf(ToolTable) then begin
      I:=0;
      while (I<Length(ToolTable)) and (ToolTable[I].Magic=$ABCD+I) do Inc(I);
      if I=Length(ToolTable) then Exit
    end;
    Text('Warning: can''t read tools from file ped.tools ...'#10);
    for I:=0 to High(ToolTable) do begin
      ToolTable[I].Radius:=0; ToolTable[I].Via:=0; ToolTable[I].Drill:=0
    end
  end;

  procedure ConfirmTool;
  begin
    Text('Трассировка будет вестись инструментом #'); Number(Tool); Text(':'#10#10);
    Text('   ширина трассы               : '); Number(Cardinal(Radius*625) div 12,5); Text('mkm'#10);
    Text('   диаметр переходных отверстий: '); Number(Cardinal(Via*625) div 12,5); Text('mkm'#10);
    Text('   номер сверла                : '); Number(ToolTable[Tool].Drill,5); Text(#10#10);
    Text('Вы согласны с выбором инструмента?');
    BIO.CopyOp(cmFlush,0,nil);
    repeat
      Answer:=BIO.CopyOp(cmReadKey,1,nil);
      if Answer<0 then Exit
    until Answer in [Ord('y'),Ord('n'),27];
    if Answer=Ord('y') then Text('y'#10)
  end;

  procedure Clear(Track: Integer);
  var I: Integer;
  begin
    for I:=0 to SegmentCount(Track)-1 do
      if W[Track+5+I*3] and 1=0 then W[Track+5+I*3]:=0
  end;

  { Drop dangling, non-fixed ends and join collinear tangents.
    Discard a via only if no second copper layer needs it. }
  procedure Smooth(Track: Integer);
  var A,B: TLineSeg;
      I,J,AX,AY,BX,BY,UsedLayers,Touch,Slot,JSlot,N: Integer;
      Again: Boolean;
  begin
    if Track<0 then Exit;
    N:=W[Track+2];
    repeat
      Again:=False;
      for I:=0 to N-1 do begin
        Slot:=Track+3+I*3;
        if W[Slot+2] and 1<>0 then Continue;
        LineAt(Track,I,A);
        Touch:=0; UsedLayers:=0;
        for J:=0 to N-1 do if J<>I then begin
          JSlot:=Track+3+J*3;
          LineAt(Track,J,B);
          if A.Mask and B.Mask=0 then Continue;
          if Near(B,A.X1,A.Y1,-Overlap+A.Radius+B.Radius) then Touch:=Touch or 1;
          if Near(B,A.X2,A.Y2,-Overlap+A.Radius+B.Radius) then Touch:=Touch or 2;
          if not Contacts(A,B,-Overlap) then Continue;
          UsedLayers:=UsedLayers or (A.Mask and B.Mask);
          if (A.Mask<>B.Mask) or (A.Radius<>B.Radius) or
             ((W[Slot+2] xor W[JSlot+2]) and $FFD<>0) or
             (Cross(A,B.X1,B.Y1)<>0) or (Cross(A,B.X2,B.Y2)<>0) or
             ((A.X1=A.X2) and (A.Y1=A.Y2)) then Continue;
          AX:=MinI(A.X1,B.X1); BX:=MaxI(A.X2,B.X2);
          AY:=MinI(MinI(A.Y1,A.Y2),MinI(B.Y1,B.Y2));
          BY:=MaxI(MaxI(A.Y1,A.Y2),MaxI(B.Y1,B.Y2));
          W[Slot]:=(AX-A.Radius+$8000) or ((AY-A.Radius+$8000) shl 16);
          W[Slot+1]:=(BX+A.Radius+$8000) or ((BY+A.Radius+$8000) shl 16);
          W[JSlot+2]:=0; Again:=True; Break
        end;
        if Again then Break;
        if (Touch<>3) or ((A.X1=A.X2) and (A.Y1=A.Y2) and
           (UsedLayers and (UsedLayers-1)=0)) then begin
          W[Slot+2]:=0; Again:=True;
          Break
        end
      end;
      if Again then begin
        I:=0;
        while I<N do begin
          if W[Track+5+I*3]<>0 then Inc(I)
          else begin
            Dec(N);
            for J:=0 to 2 do W[Track+3+I*3+J]:=W[Track+3+N*3+J]
          end
        end;
        W[Track+2]:=N
      end
    until not Again
  end;

  function PackPoint(X,Y: Integer): Integer;
  begin
    Result:=MaxI(0,MinI($FFFF,X+$8000)) or (MaxI(0,MinI($FFFF,Y+$8000)) shl 16)
  end;

  procedure Extend(const A: TLineSeg);
  var P,N: Integer;
  begin
    Head:=GrowTrack(W[Obj[Net]+4]);
    N:=W[Head+2];
    P:=Head+3+3*N;
    W[P]:=PackPoint(MinI(A.X1,A.X2)-A.Radius,MinI(A.Y1,A.Y2)-A.Radius);
    W[P+1]:=PackPoint(MaxI(A.X1,A.X2)+A.Radius,MaxI(A.Y1,A.Y2)+A.Radius);
    W[P+2]:=(A.Radius shl 20) or (A.Mask shl 12);
    if (A.X1>A.X2)=(A.Y1>A.Y2) then W[P+2]:=W[P+2] or 2;
    if A.Mask=3 then W[P+2]:=W[P+2] or (ToolTable[Tool].Drill shl 4);
    Inc(W[Head+2])
  end;

  { Each candidate is checked in full before modifying the conductor.
    Use a straight segment, then elbows, then parallel detours. A change
    of layer is a plated hole, checked on both copper planes. }
  function Route(const A,B: TLineSeg): Boolean;
  var Parts: array[0..4] of TLineSeg;
      Total,X,Y,XX,YY,Mask,U,V,Offset,J,N: Integer;

    procedure Add(X1,Y1,X2,Y2,M: Integer);
    begin
      if (M<>3) and (X1=X2) and (Y1=Y2) then Exit;
      Parts[Total].X1:=X1; Parts[Total].Y1:=Y1;
      Parts[Total].X2:=X2; Parts[Total].Y2:=Y2;
      if M=3 then Parts[Total].Radius:=Via else Parts[Total].Radius:=Radius;
      Parts[Total].Mask:=M;
      Inc(Total)
    end;

    function TryPath: Boolean;
    var I: Integer;
    begin
      if (A.Mask and Mask)=0 then Add(X,Y,X,Y,3);
      if (B.Mask and Mask)=0 then Add(XX,YY,XX,YY,3);
      if Total=0 then Exit(False);
      for I:=0 to Total-1 do begin
        Dec(Budget);
        if (Budget<0) or (Crossed(Net,Parts[I],Parts[I].Mask)<>-1) then Exit(False)
      end;
      for I:=0 to Total-1 do Extend(Parts[I]);
      Result:=True
    end;

  begin
    Result:=False;
    if (A.Mask and 3=0) or (B.Mask and 3=0) then Exit;
    for J:=0 to 3 do begin
      if J and 1=0 then begin X:=A.X1; Y:=A.Y1 end
      else begin X:=A.X2; Y:=A.Y2 end;
      if J and 2=0 then begin XX:=B.X1; YY:=B.Y1 end
      else begin XX:=B.X2; YY:=B.Y2 end;
      for N:=0 to 1 do begin
        Mask:=1 shl N;
        if ((A.Mask and Mask=0) or (B.Mask and Mask=0)) and (Via=0) then Continue;
        if (X=XX) or (Y=YY) or (Abs(X-XX)=Abs(Y-YY)) then begin
          Total:=0; Add(X,Y,XX,YY,Mask);
          if TryPath then Exit(True)
        end;
        for Offset:=0 to 16 do begin
          if Budget<=0 then Exit;
          U:=XX; V:=Y;
          if Offset>0 then begin
            U:=MaxI(X,XX)+((Radius+Clearance)*Offset);
            V:=MaxI(Y,YY)+((Radius+Clearance)*Offset);
            if Offset and 1<>0 then begin
              U:=MinI(X,XX)-((Radius+Clearance)*Offset);
              V:=MinI(Y,YY)-((Radius+Clearance)*Offset)
            end
          end;
          if (U>=0) and (U<=W[Root+5]) then begin
            Total:=0;
            Add(X,Y,U,Y,Mask); Add(U,Y,U,YY,Mask); Add(U,YY,XX,YY,Mask);
            if TryPath then Exit(True)
          end;
          if (V>=0) and (V<=W[Root+6]) then begin
            Total:=0;
            Add(X,Y,X,V,Mask); Add(X,V,XX,V,Mask); Add(XX,V,XX,YY,Mask);
            if TryPath then Exit(True)
          end
        end
      end
    end
  end;

  procedure RouteSignal(S: Integer);
  var A,B: TLineSeg;
      N,I,J,Groups,NewCount: Integer;
      Joined: Boolean;
  begin
    Net:=S; Head:=NetTrack(S);
    if (W[Obj[S]+6] and 5<>0) or (Head<0) then Exit;
    Groups:=Areas(Head);
    W[Obj[S]+7]:=Groups; W[Obj[S]+8]:=0;
    while (Groups>1) and (Budget>0) do begin
      N:=SegmentCount(Head); Joined:=False;
      for I:=0 to N-2 do begin
        LineAt(Head,I,A);
        for J:=I+1 to N-1 do if Group(I)<>Group(J) then begin
          LineAt(Head,J,B);
          if Route(A,B) then begin Joined:=True; Break end;
          if Budget<=0 then Break
        end;
        if Joined or (Budget<=0) then Break
      end;
      if not Joined then Exit;
      Updated:=True;
      NewCount:=Areas(Head); W[Obj[S]+7]:=NewCount;
      if NewCount>=Groups then Exit;
      Groups:=NewCount
    end
  end;

  procedure ClearRoutes(FixedOnly: Boolean);
  var I,S: Integer;
  begin
    for I:=0 to W[Root+1]-1 do begin
      S:=ListItem(Root+1,I);
      if (S<0) or (ModelTag(S)<>SignalTag) then Continue;
      if FixedOnly then Clear(NetTrack(S))
      else Smooth(NetTrack(S))
    end
  end;

  procedure SaveBoard;
  var Name: TLabel16;
      J: Integer;
  begin
    LabelCopy(@Name,NodeName(0));
    if (Name[0]=#0) or (Name[0]='.') then Bad;
    for J:=0 to High(Name) do if Name[J]='/' then Bad;
    PathOf(@Name,{$ifdef PED_CDS}''{$else}'.mdl'{$endif},Path);
    WriteModel(@Path,False,{$ifdef PED_CDS}False{$else}True{$endif})
  end;

begin
  if tskArgs.WordCount=0 then begin Text(HelpText); Exit end;
  if not tskArgs.ArgumentNumber('t',Tool) then Tool:=4;
  if not tskArgs.ArgumentNumber('v',Budget) then Budget:=1000000;
  if Cardinal(Tool)>High(ToolTable) then StdIO.Fail('invalid tool number');
  ReadTools;
  Radius:=ToolTable[Tool].Radius;
  Via:=ToolTable[Tool].Via;
  if (Cardinal(Radius)>4095) or (Cardinal(Via)>4095) or
     (Cardinal(ToolTable[Tool].Drill)>255) then StdIO.Fail('invalid tool');
  ConfirmTool;
  if Answer<>Ord('y') then Exit;
  Nodes:=0; UsedWords:=0;
  PathOf(tskArgs.WordAt(0),{$ifdef PED_CDS}''{$else}'.mdl'{$endif},Path);
  LoadModel(@Path,22); Root:=Obj[0];
  Updated:=False;
  if tskArgs.HasFlag('-','n') or tskArgs.HasFlag('-','c') then begin
    ClearRoutes(True);
    if tskArgs.HasFlag('-','c') then begin SaveBoard; Exit end;
    Updated:=True
  end;
  if tskArgs.HasFlag('-','g') then begin
    ClearRoutes(False); SaveBoard; Exit
  end;
  for K:=0 to W[Root+1]-1 do begin
    Net:=ListItem(Root+1,K);
    if (Net<0) or (ModelTag(Net)<>SignalTag) then Continue;
    {$ifndef PED_CDS}
    if tskArgs.HasFlag('-','o') then begin
      Clear(NetTrack(Net)); Updated:=True
    end;
    {$endif}
    RouteSignal(Net)
  end;
  if Updated then SaveBoard
end;

begin
  Run
end.

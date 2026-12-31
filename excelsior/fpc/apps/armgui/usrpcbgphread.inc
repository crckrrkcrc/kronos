{ Both the listing and the importer consume the same validated record
  stream. Binary offsets below refer to bytes, layer sets use bits 0..7. }
procedure ReadGPH(ReportOnly: Boolean);
var
  Block: array[0..1023] of LongInt;
  Size,Offset,Used,Pos,Part,Net,TypeId,Places,Signals,RecordNo: Integer;
  ChipLabel,TypeLabel: TCaption;

  function InputByte: Byte;
  begin
    if Pos=Used then begin
      if Offset>=Size then StdIO.Fail('Truncated gph file');
      Text('blk='); Number(Offset div 4096); Text(#13);
      Used:=Size-Offset;
      if Used>SizeOf(Block) then Used:=SizeOf(Block);
      ReadAt(@Path,Offset,@Block,Used);
      Inc(Offset,Used); Pos:=0
    end;
    Result:=PByte(@Block)[Pos]; Inc(Pos)
  end;

  procedure Parse;
  var I,Len,Code: Integer;
  begin
    Len:=InputByte*2;
    if Len=0 then begin Rec[0]:=0; Rec[1]:=0; Exit end;
    if Len>Length(Rec) then Bad;
    Code:=InputByte;
    if (Code in [$04,$20..$27,$30..$34]) and (RecordSize(Code)<>Len) then Bad;
    Clear; Rec[0]:=Len shr 1; Rec[1]:=Code;
    for I:=2 to Len-1 do Rec[I]:=InputByte;
    Inc(RecordNo)
  end;

  procedure ShowLayers(V: Integer);
  var I,J: Integer; Sep: Boolean;
  begin
    I:=0; Text('{'); Sep:=False;
    while I<8 do begin
      if V and (1 shl I)=0 then begin Inc(I); Continue end;
      if Sep then Text(',');
      Number(I); J:=I;
      while (I<8) and (V and (1 shl I)<>0) do Inc(I);
      if I>J+1 then begin Text('..'); Number(I-1) end;
      Sep:=True
    end;
    Text('}')
  end;

  procedure ViewPin;
  begin
    GetName(10,Current);
    Text('pin: '); Field(@Current,8); Text(' '); Number(Rec[18],2);
    Text(' ('); Number(Get16(6),4); Text(','); Number(Get16(8),4); Text(') type ');
    Number(Rec[2] and 15,2); Text('  dril '); Number(Rec[2] shr 4,2); NL;
    Text('     layers for pin '); ShowLayers(Rec[3]); Text(', for signal ');
    ShowLayers(Rec[5]); Text(', track type '); Number(Rec[4] and 15,2); NL
  end;

  procedure ViewTrace;
  begin
    case Rec[1] of
      $21,$22: begin
        if Rec[1]=$21 then Text('X-segment ') else Text('Y-segment ');
        Number(Get16(6),4); Text('..'); Number(Get16(8),4);
        Text(' '); Number(Get16(4),4)
      end;
      $27: begin
        Text('vector  ('); Number(Get16(4),4); Text(','); Number(Get16(6),4);
        Text(')..('); Number(Get16(8),4); Text(','); Number(Get16(10),4); Text(')')
      end;
      $23: begin
        Text('vias ('); Number(Get16(4),4); Text(','); Number(Get16(6),4);
        Text(') type='); Number(Rec[3] and 15,2); NL; Exit
      end
    end;
    Text(', sz='); Number(Tracks[Rec[2] and 15],2); NL
  end;

  function Signed(V: Byte): Integer;
  begin Result:=V; if V>127 then Dec(Result,256) end;

  procedure Header;
  var I: Integer;
  begin
    case Rec[1] of
      0: if ReportOnly then Text('..empty..'#10);
      $26: begin
        if ReportOnly then Text('file header'#10)
        else begin W[Board+5]:=Get16(16); W[Board+6]:=Get16(18) end
      end;
      $30: begin
        if ReportOnly then Text('technology header'#10);
        Routing:=Get16(2); GridX:=Get16(4); GridY:=Get16(6);
        DrillGrid:=Get16(8); Clearance:=Get16(10)
      end;
      $31: begin
        if ReportOnly then Text('technology tracks'#10);
        for I:=0 to 15 do begin
          Tracks[I]:=Get16(2+2*I);
          MoveX[I]:=Signed(Rec[34+2*I]); MoveY[I]:=Signed(Rec[35+2*I])
        end
      end;
      $32: begin
        if ReportOnly then Text('technology pins'#10);
        for I:=0 to 15 do begin Outer[I]:=Get16(2+2*I); Inner[I]:=Get16(34+2*I) end;
        Resist:=Get16(66)
      end;
      $33: begin
        if ReportOnly then Text('technology vias'#10);
        for I:=0 to 15 do begin
          ToolType[I]:=Rec[2+I] and 15; Drill[I]:=Rec[2+I] shr 4;
          OffX[I]:=Signed(Rec[18+2*I]); OffY[I]:=Signed(Rec[19+2*I])
        end
      end
    end
  end;

  function Lookup(Kind: Integer; Name: PAnsiChar): Integer;
  var I,Id: Integer;
  begin
    for I:=0 to W[Board+1]-1 do begin
      Id:=RootItem(I);
      if (Id<>-1) and (ModelTag(Id)=Kind) and MatchesName(Name,NodeName(Id)) then Exit(Id)
    end;
    Result:=-1
  end;

  function LookupSignal(Name: PAnsiChar): Integer;
  begin
    Result:=Lookup(SignalTag,Name);
    if Result<0 then begin Result:=NewSignal(Board,Name); Inc(Signals) end
  end;

  function LoadType: Integer;
  var FileName,Reply: TBoardPath;
  begin
    Result:=Lookup(TypeTag,@TypeLabel);
    if Result>=0 then Exit;
    Text('Chip type '); Field(@TypeLabel);
    Reply[0]:=#0;
    if Ask(' not found in model, enter file name: ',Reply) then PathOf(@Reply,'.mdl',FileName)
    else PathOf(@TypeLabel,'.mdl',FileName);
    Result:=LoadModel(@FileName,22);
    AddItem(Board+1,Result)
  end;

  procedure Component;
  var A: Integer;
  begin
    GetName(2,ChipLabel); GetName(10,TypeLabel);
    if ChipLabel[0]=#0 then Exit;
    if ReportOnly then begin
      Text('****** component section '); Field(@ChipLabel,8); Text(' (');
      Number(Get16(20),4); Text(','); Number(Get16(22),4); Text(') rot=');
      Number(Rec[18] and 3); Text(' ******'#10'chip type '); Field(@TypeLabel,8); NL;
      Exit
    end;
    if (TypeLabel[0]=#0) or (Lookup(ChipTag,@ChipLabel)<>-1) then Bad;
    TypeId:=LoadType;
    Part:=AddNode(ChipTag,@ChipLabel);
    A:=Obj[Part]; W[A+1]:=TypeId; W[A+4]:=Get16(20); W[A+5]:=Get16(22); W[A+6]:=Rec[18] and 3;
    AddItem(Board+1,Part); Inc(Places)
  end;

  procedure ImportPin;
  var X,Y,I,J,K,A,C,B,Terminal,Id,External: Integer; S: TTrace;
      LabelBuf: array[0..5] of AnsiChar;
  begin
    GetName(10,Current);
    if (Current[0]<>#0) and (Net<>-1) then Part:=Lookup(ChipTag,@Current);
    I:=Rec[18]-1;
    if (I<0) or (Part<0) then Bad;
    C:=TagPos(Part,ChipTag); B:=TagPos(W[C+1],TypeTag);
    if I<W[C+2] then Id:=ListItem(C+2,I) else Id:=-1;
    if Id=-1 then begin
      Id:=AddNode(PinTag,nil); AddItem(Board+1,Id);
      W[Obj[Id]+1]:=I; W[Obj[Id]+3]:=Part;
      SetItem(C+2,I,Id)
    end;
    if Net=-1 then begin
      Net:=LookupSignal('..free..'); W[Obj[Net]+6]:=W[Obj[Net]+6] or 4
    end;
    Terminal:=TagPos(Id,PinTag);
    if W[Terminal+2]<>-1 then DropItem(Obj[W[Terminal+2]]+1,Id);
    W[Terminal+2]:=Net; AddItem(Obj[Net]+1,Id);
    X:=Get16(6); Y:=Get16(8);
    S.X1:=X; S.X2:=X; S.Y1:=Y; S.Y2:=Y;
    S.Radius:=Outer[Rec[2] and 15] div 2; S.Drill:=Rec[2] shr 4;
    S.Locked:=1; S.Layers:=3;
    AppendSegment(Net,S);
    if I<W[B+3] then External:=ListItem(B+3,I) else External:=-1;
    if External=-1 then begin
      External:=AddNode(PadTag,nil);
      A:=Obj[External]; W[A+3]:=W[C+1]; W[A+2]:=I;
      if Rec[4] and 15<>0 then W[A+6]:=Tracks[Rec[4] and 15] div 2;
      SetItem(B+3,I,External);
      LabelCopy(NodeName(External),'ext pin ');
      A:=I+1; J:=High(LabelBuf); LabelBuf[J]:=#0;
      repeat Dec(J); LabelBuf[J]:=Chr(48+A-A div 10*10); A:=A div 10 until A=0;
      K:=0;
      while LabelBuf[J]<>#0 do begin NodeName(External)[8+K]:=LabelBuf[J]; Inc(J); Inc(K) end
    end;
    A:=TagPos(External,PadTag);
    Dec(X,W[C+4]); Dec(Y,W[C+5]);
    Rotate(X,Y,-W[C+6]);
    W[A+4]:=X; W[A+5]:=Y
  end;

  procedure ImportTrack;
  var S: TTrace; K: Integer;
  begin
    if Net<0 then Bad;
    K:=Rec[2] and 15;
    S.Locked:=Rec[3] shr 7; S.Drill:=0; S.Radius:=Tracks[K] div 2;
    S.Layers:=1 shl (Rec[3] and 7);
    case Rec[1] of
      $21: begin S.Y1:=Get16(4); S.Y2:=S.Y1; S.X1:=Get16(6); S.X2:=Get16(8) end;
      $22: begin S.X1:=Get16(4); S.X2:=S.X1; S.Y1:=Get16(6); S.Y2:=Get16(8) end;
      $27: begin S.X1:=Get16(4); S.Y1:=Get16(6); S.X2:=Get16(8); S.Y2:=Get16(10) end;
      $23: begin
        K:=Rec[3] and 15;
        S.Radius:=Outer[ToolType[K]] div 2; S.Drill:=Drill[K]; S.Layers:=3;
        S.X1:=Get16(4); S.Y1:=Get16(6); S.X2:=S.X1; S.Y2:=S.Y1
      end;
    else Bad end;
    AppendSegment(Net,S)
  end;

begin
  Pos:=0; Used:=0; Offset:=0; Signals:=0; Places:=0;
  RecordNo:=0; Part:=-1; Net:=-1;
  Size:=UsrFileIO.FileSize(@Path,16*1024*1024);
  repeat
    Parse;
    if Rec[0]=0 then Break;
    case Rec[1] of
      $04: begin Component; Net:=-1 end;
      $20: begin
        GetName(4,Title);
        if Title[0]=#0 then LabelCopy(@Title,'..free..');
        if ReportOnly then begin
          Text('****** signal section '); Field(@Title,8); Text(' ******'#10)
        end else Net:=LookupSignal(@Title)
      end;
      $24: if ReportOnly then ViewPin else ImportPin;
      $21,$22,$23,$27: if ReportOnly then ViewTrace else ImportTrack
    else Header end
  until False;
  if not ReportOnly then begin
    Text('Обработано '); Number(Signals); Text(' сигналов и '); Number(Places); Text(' чипов.'#10)
  end
end;

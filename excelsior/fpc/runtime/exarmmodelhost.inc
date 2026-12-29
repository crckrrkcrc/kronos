{ Per-invocation Model.d arena. Only references obtained from this graph
  are valid, and only its original root can be saved. USR selects the edits. }
type
  TArmBoard = class
    Model: TFootprints;
    Root: ICell;
    Refs: TCells;
    Watching,Editing,Saved: Boolean;
    Growth: Integer;
    destructor Destroy; override;
    function Remember(const Ref: ICell): Integer;
    function ObjectAt(Id: Integer; Tag: Integer=-1): ICell;
    function ListAt(Id: Integer): ICell;
    procedure Describe(Id: Integer; out Node: TModelNode);
    procedure Charge(Amount: Integer);
  end;

destructor TArmBoard.Destroy;
begin
  Model.Free;
  inherited Destroy
end;

function TArmBoard.Remember(const Ref: ICell): Integer;
begin
  if not Ref.V.HasTarget then Exit(0);
  Result:=Ref.V.Deref.V.Field('Id').V.N;
  if (Result<=0) or (Result>65536) then InvalidBuffer;
  if Result>=Length(Refs) then SetLength(Refs,(Result+256) and not 255);
  Refs[Result]:=Ref
end;

function TArmBoard.ObjectAt(Id: Integer; Tag: Integer): ICell;
begin
  if (Id<=0) or (Id>=Length(Refs)) or (Refs[Id]=nil) then InvalidBuffer;
  Result:=Refs[Id].V.Deref;
  if (Tag>=0) and (Result.V.Field('Tag').V.N<>Tag) then InvalidBuffer
end;

function TArmBoard.ListAt(Id: Integer): ICell;
var Obj: ICell;
begin
  Obj:=ObjectAt(Id);
  if Id=1 then Exit(Obj.V.Field('All'));
  case Obj.V.Field('Tag').V.N of
    mtSignal: Result:=Obj.V.Field('TiedPins');
    mtChip: Result:=Obj.V.Field('Pins');
    mtChipType: Result:=Obj.V.Field('ExternalPins');
  else InvalidBuffer end
end;

procedure TArmBoard.Describe(Id: Integer; out Node: TModelNode);
var Obj: ICell; Name: RawByteString;
begin
  FillChar(Node,SizeOf(Node),0);
  Node.Id:=Id;
  if Id=0 then Exit;
  Obj:=ObjectAt(Id);
  Node.Tag:=Obj.V.Field('Tag').V.N;
  if Node.Tag in [mtSignal,mtChip] then begin
    Name:=Obj.V.Field('Name').V.AsText;
    if Length(Name)>16 then InvalidBuffer;
    if Name<>'' then System.Move(Name[1],Node.Name[0],Length(Name))
  end;
  case Node.Tag of
    mtSignal: Node.Bits:=Obj.V.Field('sType').V.N;
    mtChip: begin
      Node.X:=Obj.V.Field('XB').V.N;
      Node.Y:=Obj.V.Field('YB').V.N;
      Node.R:=Obj.V.Field('RB').V.N;
      Node.ChipType:=Remember(Obj.V.Field('ChipType'))
    end;
    mtPin: begin
      Node.No:=Obj.V.Field('No').V.N;
      Node.Chip:=Remember(Obj.V.Field('Chip'));
      Node.Signal:=Remember(Obj.V.Field('Signal'))
    end;
    mtExternalPin: Node.No:=Obj.V.Field('EPinNo').V.N
  end
end;

{ A modified package may repeat even a legitimate append operation.
  Bound cumulative new list slots, objects and conductors separately
  from the model reader's own limits. }
procedure TArmBoard.Charge(Amount: Integer);
begin
  if (Amount<0) or (Amount>4*1024*1024-Growth) then
    raise ECommandError.Create('model graph too large');
  Inc(Growth,Amount)
end;

procedure ModelService(var Call: TInvocation);
var Board: TArmBoard;
    Op,Id,I,N,Other: Integer;
    Address: PtrUInt;
    Ref,List,X,Y: ICell;
    Node: TModelNode;
    Segment: TModelSegment;
    S: RawByteString;

  function Setting(const Key: string): ICell;
  begin Result:=Board.Model.Invoke('ModelMisc.'+Key,[]) end;

  procedure GetNode;
  begin
    CheckWords(Call.Space,Address,SizeOf(Node));
    System.Move(Pointer(Address)^,Node,SizeOf(Node))
  end;

  procedure Fetch(Number: Integer);
  begin
    Board.Describe(Number,Node);
    System.Move(Node,Pointer(Address)^,SizeOf(Node));
    Call.Space.R[0]:=Number
  end;

  procedure SendSegment;
  begin
    if Setting('Empty').V.Truth then Exit;
    Segment.X1:=Setting('X1').V.N; Segment.X2:=Setting('X2').V.N;
    Segment.Y1:=Setting('Y1').V.N; Segment.Y2:=Setting('Y2').V.N;
    Segment.Size:=Setting('Size').V.N; Segment.ViasSize:=Setting('ViasSize').V.N;
    Segment.Layer:=Setting('Layer').V.N; Segment.Fixed:=Setting('Fixed').V.N;
    System.Move(Segment,Pointer(Address)^,SizeOf(Segment));
    Call.Space.R[0]:=1
  end;

begin
  Op:=LongInt(Call.Space.R[1]);
  Id:=LongInt(Call.Space.R[2]);
  Address:=Call.Space.R[3];
  Call.Space.R[0]:=0;
  if Op=moOpen then begin
    if Call.ModelState<>nil then InvalidBuffer;
    Board:=TArmBoard.Create;
    Call.ModelState:=Board;
    Board.Editing:=Id<>0;
    Board.Model:=TFootprints.Create(Call.Task.Files)
  end else if Call.ModelState=nil then InvalidBuffer
  else Board:=TArmBoard(Call.ModelState);
  try
    if Board.Saved then InvalidBuffer;
    case Op of
      moOpen: begin
        S:=EncodePath(ReadText(Call.Space,Address));
        if Length(S)>255 then InvalidBuffer;
        Board.Root:=Board.Model.Invoke('ModelIO.ReadModel',[TextValue(S)]);
        if Board.Remember(Board.Root)<>1 then InvalidBuffer
      end;
      moSave: begin
        Board.Saved:=True;
        Board.Model.Invoke('ModelIO.WriteModel',[Board.Root])
      end;
      moFetch: begin
        CheckWords(Call.Space,Address,SizeOf(Node));
        Fetch(Id)
      end;
      moNext,moPinAt: begin
        GetNode;
        I:=Node.No;
        List:=Board.ListAt(Id);
        if Op=moPinAt then begin
          Board.ObjectAt(Id,mtChip);
          Fetch(Board.Remember(Board.Model.Invoke('Model.Lget',[List,Num(I)])))
        end else begin
          if I<0 then InvalidBuffer;
          N:=Board.Model.Invoke('Model.Lsize',[List]).V.N;
          Other:=0;
          while I<N do begin
            Other:=Board.Remember(Board.Model.Invoke('Model.Lget',[List,Num(I)]));
            Inc(I);
            if Other<>0 then Break
          end;
          Fetch(Other);
          Call.Space.R[0]:=I
        end
      end;
      moSetPin: begin
        GetNode;
        Board.ObjectAt(Id,mtChip);
        Board.ObjectAt(Node.Id,mtPin);
        if (Node.No<0) or (Node.No>=65536) then InvalidBuffer;
        List:=Board.ListAt(Id);
        N:=Board.Model.Invoke('Model.Lsize',[List]).V.N;
        if Node.No>=N then Board.Charge((Node.No+16) and not 15 - N);
        Board.Model.Invoke('Model.Lset',[List,Num(Node.No),Board.Refs[Node.Id]])
      end;
      moUnlink,moTie: begin
        GetNode;
        Board.ObjectAt(Node.Id);
        List:=Board.ListAt(Id);
        if Op=moTie then begin
          if Id<>1 then InvalidBuffer;
          Board.ObjectAt(Node.Id,mtPin);
          Board.Charge(16);
          Board.Model.Invoke('Model.Tie',[List,Board.Refs[Node.Id]])
        end else Board.Model.Invoke('Model.UnTie',[List,Board.Refs[Node.Id]])
      end;
      moNewPin: begin
        Board.Charge(128);
        Call.Space.R[0]:=Board.Remember(Board.Model.Invoke('Model.NewObject',[Num(mtPin)]))
      end;
      moConnect: begin
        GetNode;
        Ref:=Board.ObjectAt(Id,mtPin);
        if Node.No<0 then InvalidBuffer;
        if Node.Chip<>0 then Board.ObjectAt(Node.Chip,mtChip);
        if Node.Signal<>0 then Board.ObjectAt(Node.Signal,mtSignal);
        Ref.V.Field('No').V.N:=Node.No;
        if Node.Chip<>0 then Ref.V.Field('Chip').V.Put(Board.Refs[Node.Chip]);
        if Node.Signal<>0 then Ref.V.Field('Signal').V.Put(Board.Refs[Node.Signal])
      end;
      moPosition: begin
        GetNode;
        Ref:=Board.ObjectAt(Id,mtChip);
        Ref.V.Field('XB').V.N:=Node.X;
        Ref.V.Field('YB').V.N:=Node.Y;
        Ref.V.Field('RB').V.N:=Node.R
      end;
      moAttributes: begin
        GetNode;
        Ref:=Board.ObjectAt(Id,mtSignal);
        if Node.Name[16]<>#0 then InvalidBuffer;
        Ref.V.Field('sType').V.N:=Node.Bits;
        Ref.V.Field('Name').V.Put(TextValue(PAnsiChar(@Node.Name[0])))
      end;
      moLocation: begin
        CheckWords(Call.Space,Address,SizeOf(Node));
        Board.ObjectAt(Id,mtPin);
        X:=Num(0); Y:=Num(0);
        Board.Model.Invoke('ModelMisc.PinLocation',[Board.Refs[Id],X,Y]);
        FillChar(Node,SizeOf(Node),0);
        Node.X:=X.V.N; Node.Y:=Y.V.N;
        System.Move(Node,Pointer(Address)^,SizeOf(Node))
      end;
      moStart,moAdvance: begin
        CheckWords(Call.Space,Address,SizeOf(Segment));
        if Op=moStart then begin
          Board.ObjectAt(Id,mtSignal);
          Board.Model.Invoke('ModelMisc.StartConductor',[Board.Refs[Id]]);
          Board.Watching:=True
        end else begin
          if not Board.Watching then InvalidBuffer;
          Board.Model.Invoke('ModelMisc.NextConductor',[])
        end;
        SendSegment
      end;
      moRemove: begin
        if not Board.Watching or Setting('Empty').V.Truth then InvalidBuffer;
        Board.Model.Invoke('ModelMisc.DelConductor',[])
      end;
      moAppend: begin
        if not Board.Watching then InvalidBuffer;
        CheckWords(Call.Space,Address,SizeOf(Segment));
        System.Move(Pointer(Address)^,Segment,SizeOf(Segment));
        Board.Charge(16);
        Setting('X1').V.N:=Segment.X1; Setting('X2').V.N:=Segment.X2;
        Setting('Y1').V.N:=Segment.Y1; Setting('Y2').V.N:=Segment.Y2;
        Setting('Size').V.N:=Segment.Size; Setting('ViasSize').V.N:=Segment.ViasSize;
        Setting('Layer').V.N:=Segment.Layer; Setting('Fixed').V.N:=Segment.Fixed;
        Board.Model.Invoke('ModelMisc.AppConductor',[])
      end;
    else InvalidBuffer end
  except
    on E: Exception do begin
      if not Board.Editing or not ((E is EMxFault) or (E is EStreamFailure)) then raise;
      Call.Task.IO.Write(E.Message+#10);
      raise ETaskHalt.Create(1)
    end
  end
end;

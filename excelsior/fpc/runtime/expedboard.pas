unit ExPedBoard;
{$mode objfpc}{$H+}{$B-}
interface
uses SysUtils, Math, ExValues, ExFootprints, ExFiles, Types;

type
  TPedTool = record
    Radius,ViaRadius,Drill: Integer;
    Offset,ViaOffset: TPoint;
  end;
  TTrace = record
    A,B: TPoint;
    Net,Layers,Radius,Offset,Drill: Integer;
    Fixed,Deleted,Circle: Boolean;
  end;
  TPart = record
    Ref: ICell;
    Name: string;
    Origin,Extent: TPoint;
    Rotation: Integer;
    Pads: array of Integer;
  end;
  TNet = record
    Ref: ICell;
    Name: string;
  end;
  TBoardState = record
    Layer: Integer;
    Parts: array of TPart;
    Tracks: array of TTrace;
  end;
  TPedBoard = class
  private
    Model: TFootprints;
    Root: ICell;
    Saved: array of TBoardState;
    Original: array of TTrace;
    function Setting(const Key: string): ICell;
    procedure LoadNet(const Ref: ICell);
    procedure LoadPart(const PartRef: ICell);
    procedure Remember;
    function Inside(P: TPoint): Boolean;
  public
    Size: TPoint;
    DefaultTool: Integer;
    Tools: array[0..31] of TPedTool;
    State: TBoardState;
    Nets: array of TNet;
    constructor Create(Files: TExFiles; const Name: string);
    destructor Destroy; override;
    function Place(Index: Integer; Target: TPoint; Turns: Integer): Boolean;
    function Route(Line: TTrace; const Tool: TPedTool; Via: Boolean): Boolean;
    function EditTrack(Index: Integer; DeleteLine,Lock: Boolean; Radius: Integer): Boolean;
    procedure Undo;
    procedure WriteBoard;
  end;
function Distance(P,A,B: TPoint): Double;
function Rotate(P: TPoint; Turns: Integer): TPoint;

implementation
function Rotate(P: TPoint; Turns: Integer): TPoint;
begin
  case Turns and 3 of
    0: Result:=P;
    1: Result:=Point(P.Y,-P.X);
    2: Result:=Point(-P.X,-P.Y);
    3: Result:=Point(-P.Y,P.X)
  end
end;

function Distance(P,A,B: TPoint): Double;
var DX,DY,T: Double;
begin
  DX:=B.X-A.X; DY:=B.Y-A.Y;
  if (DX=0) and (DY=0) then Exit(Hypot(P.X-A.X,P.Y-A.Y));
  T:=EnsureRange(((P.X-A.X)*DX+(P.Y-A.Y)*DY)/(DX*DX+DY*DY),0.0,1.0);
  Result:=Hypot(P.X-A.X-T*DX,P.Y-A.Y-T*DY)
end;

function Touch(const L,R: TTrace): Boolean;
var Gap: Integer;
  function Side(A,B,C: TPoint): Int64;
  begin Result:=Int64(B.X-A.X)*(C.Y-A.Y)-Int64(B.Y-A.Y)*(C.X-A.X) end;
  function Opposite(A,B,C,D: TPoint): Boolean;
  begin Result:=Sign(Side(A,B,C))*Sign(Side(A,B,D))<0 end;
begin
  if L.Deleted or R.Deleted or (L.Net=R.Net) or (L.Layers and R.Layers=0) then Exit(False);
  Gap:=L.Radius+R.Radius;
  Result:=(Opposite(L.A,L.B,R.A,R.B) and Opposite(R.A,R.B,L.A,L.B)) or
    (Distance(L.A,R.A,R.B)<=Gap) or (Distance(L.B,R.A,R.B)<=Gap) or
    (Distance(R.A,L.A,L.B)<=Gap) or (Distance(R.B,L.A,L.B)<=Gap)
end;

function TPedBoard.Setting(const Key: string): ICell;
begin Result:=Model.Invoke('ModelMisc.'+Key,[]) end;

procedure TPedBoard.LoadNet(const Ref: ICell);
var Id,I: Integer;
begin
  Id:=Length(Nets);
  SetLength(Nets,Id+1);
  Nets[Id].Ref:=Ref;
  Nets[Id].Name:=Ref.V.Deref.V.Field('Name').V.AsText;
  Model.Invoke('ModelMisc.StartConductor',[Ref]);
  while not Setting('Empty').V.Truth do begin
    I:=Length(State.Tracks);
    SetLength(State.Tracks,I+1);
    with State.Tracks[I] do begin
      A:=Point(Setting('X1').V.N,Setting('Y1').V.N);
      B:=Point(Setting('X2').V.N,Setting('Y2').V.N);
      Layers:=Setting('Layer').V.N;
      Radius:=Setting('Size').V.N;
      Drill:=Setting('ViasSize').V.N;
      Circle:=Model.CircleMask;
      Fixed:=Setting('Fixed').V.Truth;
      Net:=Id; Offset:=Model.SegmentWord
    end;
    Model.Invoke('ModelMisc.NextConductor',[])
  end
end;

procedure TPedBoard.LoadPart(const PartRef: ICell);
var O,Foot,List,Pin,X,Y,S: ICell; I,J,N,K: Integer;
begin
  O:=PartRef.V.Deref; Foot:=O.V.Field('ChipType').V.Deref;
  N:=Length(State.Parts);
  SetLength(State.Parts,N+1);
  with State.Parts[N] do begin
    State.Parts[N].Ref:=PartRef;
    Name:=O.V.Field('Name').V.AsText;
    Origin:=Point(O.V.Field('XB').V.N,O.V.Field('YB').V.N);
    Rotation:=O.V.Field('RB').V.N;
    Extent:=Point(Foot.V.Field('ctX').V.N,Foot.V.Field('ctY').V.N);
    List:=O.V.Field('Pins');
    X:=Num(0); Y:=Num(0);
    for I:=0 to Model.Invoke('Model.Lsize',[List]).V.N-1 do begin
      Pin:=Model.Invoke('Model.Lget',[List,Num(I)]);
      if not Pin.V.HasTarget then Continue;
      S:=Pin.V.Deref.V.Field('Signal');
      if not S.V.HasTarget then Continue;
      Model.Invoke('ModelMisc.PinLocation',[Pin,X,Y]);
      K:=Length(Pads); SetLength(Pads,K+1); Pads[K]:=-1;
      for J:=0 to High(State.Tracks) do with State.Tracks[J] do
        if (A=B) and (A.X=X.V.N) and (A.Y=Y.V.N) and
           (Nets[Net].Ref.V.Deref=S.V.Deref) then begin Pads[K]:=J; Break end
    end
  end
end;

constructor TPedBoard.Create(Files: TExFiles; const Name: string);
var List,Ref: ICell; I,Pass: Integer;
begin
  inherited Create;
  Model:=TFootprints.Create(Files);
  Root:=Model.Invoke('ModelIO.ReadModel',[TextValue(Name)]);
  State.Layer:=1;
  List:=Model.Invoke('pedTools.Tools',[]);
  DefaultTool:=-1;
  for I:=0 to High(Tools) do with Tools[I] do begin
    Ref:=List.V.Item(I);
    Radius:=Ref.V.Field('Size').V.N;
    ViaRadius:=Ref.V.Field('VSize').V.N;
    Drill:=Ref.V.Field('DSize').V.N;
    Offset:=Point(Ref.V.Field('DefX').V.N,Ref.V.Field('DefY').V.N);
    ViaOffset:=Point(Ref.V.Field('VDefX').V.N,Ref.V.Field('VDefY').V.N);
    if (Radius<1) or (Radius>$FFF) or
       not InRange(Offset.X,-32768,32767) or not InRange(Offset.Y,-32768,32767) or
       not InRange(ViaOffset.X,-32768,32767) or not InRange(ViaOffset.Y,-32768,32767) then
      Tools[I]:=Default(TPedTool)
    else if (DefaultTool<0) or (I=4) then DefaultTool:=I
  end;
  if DefaultTool<0 then begin
    { Retain the previous SDL track width for volumes without ped.tools. }
    DefaultTool:=0;
    Tools[0].Radius:=5
  end;
  Size:=Point(Root.V.Deref.V.Field('ctX').V.N,Root.V.Deref.V.Field('ctY').V.N);
  if (Size.X<=0) or (Size.Y<=0) or (Size.X>32767) or (Size.Y>32767) then
    raise EMxFault.Create('invalid board dimensions');
  List:=Root.V.Deref.V.Field('All');
  for Pass:=0 to 1 do
    for I:=0 to Model.Invoke('Model.Lsize',[List]).V.N-1 do begin
      Ref:=Model.Invoke('Model.Lget',[List,Num(I)]);
      if not Ref.V.HasTarget then Continue;
      case Ref.V.Deref.V.Field('Tag').V.N of
        0: if Pass=0 then LoadNet(Ref);
        3: if Pass=1 then LoadPart(Ref)
      end
    end;
  Original:=Copy(State.Tracks);
  if Length(Nets)=0 then raise EMxFault.Create('expected a board with signals')
end;

destructor TPedBoard.Destroy;
begin Model.Free; inherited Destroy end;

procedure TPedBoard.Remember;
var I: Integer;
begin
  { Each state shares immutable pad indices and model references. }
  if Length(Saved)=64 then begin
    for I:=1 to High(Saved) do Saved[I-1]:=Saved[I];
    SetLength(Saved,High(Saved))
  end;
  I:=Length(Saved); SetLength(Saved,I+1);
  Saved[I].Layer:=State.Layer;
  Saved[I].Parts:=Copy(State.Parts);
  Saved[I].Tracks:=Copy(State.Tracks)
end;

procedure TPedBoard.Undo;
begin
  if Length(Saved)=0 then Exit;
  State:=Saved[High(Saved)];
  SetLength(Saved,High(Saved))
end;

function TPedBoard.Inside(P: TPoint): Boolean;
begin Result:=(P.X>=0) and (P.Y>=0) and (P.X<=Size.X) and (P.Y<=Size.Y) end;

function TPedBoard.Place(Index: Integer; Target: TPoint; Turns: Integer): Boolean;
var I,J: Integer; P: TPoint; Mask: array of Boolean;
begin
  Result:=False;
  with State.Parts[Index] do begin
    if not Inside(Target) or not Inside(Target+Rotate(Extent,Rotation+Turns)) then Exit;
    SetLength(Mask,Length(State.Tracks));
    for I in Pads do begin
      if (I<0) or Mask[I] then Exit;
      Mask[I]:=True
    end;
    Remember;
    for I in Pads do begin
      P:=Target+Rotate(State.Tracks[I].A-Origin,Turns);
      State.Tracks[I].A:=P; State.Tracks[I].B:=P;
      if not Inside(P) then begin Undo; Exit end;
      for J:=0 to High(State.Tracks) do
        if not Mask[J] and Touch(State.Tracks[I],State.Tracks[J]) then begin
          Undo; Exit
        end
    end;
    Origin:=Target; Rotation:=(Rotation+Turns) and 3
  end;
  Result:=True
end;

{ CDS MoveChain / PlaceVias. Validate the whole step before changing
  either layer, so a failed via never leaves a partial track. }
function TPedBoard.Route(Line: TTrace; const Tool: TPedTool; Via: Boolean): Boolean;
var L,Pad: TTrace; AddLine,AddPad: Boolean;
  procedure Append(const Item: TTrace);
  begin
    SetLength(State.Tracks,Length(State.Tracks)+1);
    State.Tracks[High(State.Tracks)]:=Item
  end;
begin
  Result:=False;
  if (Line.Net<0) or (Line.Net>High(Nets)) then Exit;
  Line.Layers:=State.Layer;
  Line.Radius:=Tool.Radius;
  Line.Drill:=0;
  AddLine:=Line.A<>Line.B;
  if (not AddLine and not Via) or not Inside(Line.A) or not Inside(Line.B) then Exit;
  if (Line.Radius<=0) or (Line.Radius>$FFF) then Exit;
  AddPad:=Via;
  Pad:=Line;
  if Via then begin
    Pad.Circle:=True; Pad.A:=Line.B; Pad.Layers:=3;
    Pad.Radius:=Tool.ViaRadius; Pad.Drill:=Tool.Drill;
    if (Pad.Radius<=0) or (Pad.Radius>$FFF) or
       (Pad.Drill<=0) or (Pad.Drill>255) then Exit;
    if not Inside(Pad.A-Point(Pad.Radius,Pad.Radius)) or
       not Inside(Pad.A+Point(Pad.Radius,Pad.Radius)) then Exit
  end;
  for L in State.Tracks do begin
    if L.Deleted then Continue;
    if AddLine and Touch(Line,L) then Exit;
    if Via and Touch(Pad,L) then Exit;
    if L.Net<>Line.Net then Continue;
    if Via and (L.A=L.B) and (L.A=Pad.A) and (L.Layers=3) and (L.Drill>0) then
      AddPad:=False;
    if AddLine and (Line.Layers and L.Layers<>0) and
       (Distance(Line.A,L.A,L.B)<0.001) and (Distance(Line.B,L.A,L.B)<0.001) then begin
      if not Via then Exit;
      AddLine:=False
    end
  end;
  Remember;
  if AddLine then Append(Line);
  if AddPad then Append(Pad);
  if Via then State.Layer:=3-State.Layer;
  Result:=True
end;

function TPedBoard.EditTrack(Index: Integer; DeleteLine,Lock: Boolean; Radius: Integer): Boolean;
var L,Other: TTrace;
begin
  Result:=False;
  if (Index<0) or (Index>High(State.Tracks)) then Exit;
  L:=State.Tracks[Index];
  { Keep the component pad indices stable across edits and undo. }
  if L.Deleted or (L.A=L.B) or (Nets[L.Net].Name='..board..') then Exit;
  if not DeleteLine then begin
    if (Radius<=0) or (Radius>$FFF) then Exit;
    L.Radius:=Radius;
    L.Fixed:=Lock;
    for Other in State.Tracks do if Touch(L,Other) then Exit
  end;
  Remember;
  L.Deleted:=DeleteLine;
  State.Tracks[Index]:=L;
  Result:=True
end;

procedure TPedBoard.WriteBoard;
var I: Integer; O: ICell;
  function Replaced(Index: Integer): Boolean;
  begin
    with State.Tracks[Index] do
      Result:=(Radius<>Original[Index].Radius) or (Fixed<>Original[Index].Fixed)
  end;
begin
  for I:=0 to High(State.Parts) do with State.Parts[I] do begin
    O:=Ref.V.Deref;
    O.V.Field('XB').V.N:=Origin.X;
    O.V.Field('YB').V.N:=Origin.Y;
    O.V.Field('RB').V.N:=Rotation
  end;
  { AppConductor can reuse deleted slots, so finish all offset-based edits first. }
  for I:=0 to High(Original) do with State.Tracks[I] do
    if Deleted or Replaced(I) then begin
      Model.Invoke('ModelMisc.StartConductor',[Nets[Net].Ref]);
      while not Setting('Empty').V.Truth and (Model.SegmentWord<>Offset) do
        Model.Invoke('ModelMisc.NextConductor',[]);
      if Setting('Empty').V.Truth then raise Exception.Create('missing conductor');
      Model.Invoke('ModelMisc.DelConductor',[])
    end else if A<>Original[I].A then Model.MovePad(Nets[Net].Ref,Offset,A.X,A.Y);
  for I:=0 to High(State.Tracks) do with State.Tracks[I] do
    if not Deleted and ((I>=Length(Original)) or Replaced(I)) then begin
      Model.Invoke('ModelMisc.StartConductor',[Nets[Net].Ref]);
      Setting('X1').V.N:=A.X; Setting('Y1').V.N:=A.Y;
      Setting('X2').V.N:=B.X; Setting('Y2').V.N:=B.Y;
      Setting('Layer').V.N:=Layers; Setting('Size').V.N:=Radius;
      Setting('Fixed').V.N:=Ord(Fixed); Setting('ViasSize').V.N:=Drill;
      Model.CircleMask:=Circle;
      Model.Invoke('ModelMisc.AppConductor',[])
    end;
  Model.Invoke('ModelIO.WriteModel',[Root])
end;
end.

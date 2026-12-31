unit ExFootprints;
{$mode objfpc}{$H+}{$B-}
interface
uses ExFiles, ExValues;

{ Task-local object arena. Lists contain one-based handles (zero is NIL).
  Direct object references are cleared on task exit to break board cycles. }
type
  TFootprints = class
  private
    type
      TIndices = array of Integer;
      TModelObject = record
        Obj: ICell;
        Tag,Number: Integer;
        Words: TIndices;
      end;
    var
      Files: TExFiles;
      Tools,Settings: ICell;
      Lists: array of TIndices;
      NextSlot: array of Integer;
      Objects: array of TModelObject;
      Current,Segment: Integer;
      Chain: ICell;
      Circle: Boolean;
    procedure NextSegment;
    procedure PinLocation(const P,X,Y: ICell);
    procedure Compact(Id: Integer);
    function NewList: ICell;
    function NewObject(Tag: Integer): ICell;
    function Address(Id: Integer): ICell;
    procedure SetItem(List,Index,Id: Integer);
    procedure ReadTools;
    procedure AppendSegment;
    function ReadModel(const Name: string): ICell;
    procedure WriteModel(const Root: ICell; CreateOnly: Boolean=False);
  public
    function LoadFile(const Path: string): ICell;
    procedure CopyModel(const Root: ICell);
    procedure CurrentSlot(out A,B,Flags: Cardinal; out Count: Integer);
    procedure ReplaceSlot(A,B,Flags: Cardinal);
    property CircleMask: Boolean read Circle write Circle;
    property SegmentWord: Integer read Segment;
    procedure MovePad(const Net: ICell; Offset,X,Y: Integer);
    destructor Destroy; override;
    constructor Create(FS: TExFiles);
    class function Supports(const Name: string): Boolean; static;
    function Invoke(const Name: string; const A: array of ICell): ICell;
  end;

implementation
uses SysUtils, ExBIO, ExStdIO, ExDefErrors, ExFsWalk;
const
  Signal=0; Pin=1; ExternalPin=2; Chip=3; ChipType=4; Conductor=5;
  MaxWords=4*1024*1024;
  { Model.d variant fields by word offset. * is an object reference,
    @ is a size/offset pair. Keep unexposed words intact on rewrite. }
  Fields: array[0..7,1..10] of string[16]=(
    ('@TiedPins','','*Bus','*ChainB','*ChainD','sType','sGang','sHard','',''),
    ('No','*Signal','*Chip','State','','','','','',''),
    ('*PinType','EPinNo','*Host','PinX','PinY','TrackWidth','','','',''),
    ('*ChipType','@Pins','','XB','YB','RB','cBefor','cInit','cAfter','cValue'),
    ('@All','','@ExternalPins','','ctX','ctY','DX','DY','DtxtX','DtxtY'),
    ('','','','','','','','','',''),
    ('@Signals','','@BusImage','','','','','','',''),
    ('*pUp','*pDown','*pRight','*pLeft','*pLines','pX1','pY1','pX2','pY2',''));

function Handle(const Ref: ICell): Integer;
begin
  if not Ref.V.HasTarget then Exit(0);
  Result:=Ref.V.Deref.V.Field('Id').V.N
end;

function TFootprints.Address(Id: Integer): ICell;
begin
  if Id=0 then Exit(Scalar('Model.Object'));
  Result:=Builtin('ADR',[Objects[Id-1].Obj])
end;

destructor TFootprints.Destroy;
var I,J: Integer; Key: string; Ref: ICell;
begin
  for I:=0 to High(Objects) do with Objects[I] do
    for J:=1 to 10 do begin
      Key:=Fields[Tag,J];
      if (Key<>'') and (Key[1]='*') and Obj.V.TryField(Copy(Key,2,MaxInt),Ref) then
        Ref.V.Put(Num(0))
    end;
  inherited Destroy
end;

class function TFootprints.Supports(const Name: string): Boolean;
begin
  case Name of
    'Model.KillObject','Model.fixed','Model.fantom','Model.power',
    'ModelMisc.NextConductor','ModelMisc.DelConductor','ModelMisc.Empty','ModelMisc.PinLocation',
    'Model.Tag','Model.signal','Model.chip','Model.pin','Model.Lget','Model.Lsize',
    'Model.Iterate','Model.UnTie','ModelIO.ReadModel',
    'Model.NewObject','Model.Lset','Model.Tie','Model.chiptype','Model.externalpin',
    'Model.Object','Model.String','ModelIO.WriteModel','ModelMisc.StartConductor',
    'ModelMisc.AppConductor','ModelMisc.X1','ModelMisc.X2','ModelMisc.Y1','ModelMisc.Y2',
    'ModelMisc.Size','ModelMisc.ViasSize','ModelMisc.Fixed','ModelMisc.Layer',
    'pedTools.Tools': Result:=True;
  else Result:=False end
end;

constructor TFootprints.Create(FS: TExFiles);
const Names: array[0..7] of string=('X1','Y1','X2','Y2','Size','ViasSize','Layer','Fixed');
var Key: string;
begin
  inherited Create;
  Files:=FS;
  Settings:=Scalar('ModelMisc');
  Settings.V.AddField('Empty',Bool(True));
  for Key in Names do Settings.V.AddField(Key,Num(0))
end;

function TFootprints.NewList: ICell;
begin
  Result:=Num(Length(Lists));
  SetLength(Lists,Length(Lists)+1);
  SetLength(NextSlot,Length(Lists))
end;

function TFootprints.NewObject(Tag: Integer): ICell;
var O,V: ICell; N,J: Integer; Key: string;
begin
  if (Tag<0) or (Tag>High(Fields)) then raise EMxFault.Create('invalid model tag');
  O:=Scalar('Model.ObjectRec');
  N:=Length(Objects)+1;
  SetLength(Objects,N);
  Objects[N-1].Obj:=O;
  Objects[N-1].Tag:=Tag;
  O.V.AddField('Id',Num(N));
  O.V.AddField('Tag',Num(Tag));
  case Tag of
    Pin: SetLength(Objects[N-1].Words,5);
    Conductor: SetLength(Objects[N-1].Words,3);
  else
    SetLength(Objects[N-1].Words,15);
    O.V.AddField('Name',Vector(16,Character(0)))
  end;
  for J:=1 to 10 do begin
    Key:=Fields[Tag,J];
    if Key='' then Continue;
    case Key[1] of
      '@': begin V:=NewList; Delete(Key,1,1) end;
      '*': begin V:=Scalar('Model.Object'); Delete(Key,1,1) end;
    else V:=Num(0) end;
    O.V.AddField(Key,V)
  end;
  Result:=Address(N)
end;

procedure TFootprints.SetItem(List,Index,Id: Integer);
var Last: Integer;
begin
  if Index=-1 then begin
    if Id=0 then Exit;
    Index:=NextSlot[List];
    while (Index<Length(Lists[List])) and (Lists[List][Index]<>0) do Inc(Index);
    NextSlot[List]:=Index+1
  end;
  if (Index<0) or (Index>=65536) then raise EMxFault.Create('index outside model');
  if Id=0 then begin
    if Index>=Length(Lists[List]) then Exit;
    Lists[List][Index]:=0;
    if Index<NextSlot[List] then NextSlot[List]:=Index;
    Last:=High(Lists[List]);
    while (Last>=0) and (Lists[List][Last]=0) do Dec(Last);
    SetLength(Lists[List],(Last+16) and not 15);
    Exit
  end;
  if Index>=Length(Lists[List]) then SetLength(Lists[List],(Index+16) and not 15);
  Lists[List][Index]:=Id
end;

procedure TFootprints.ReadTools;
const Keys: array[0..6] of string=('Size','VSize','DSize','DefX','DefY','VDefX','VDefY');
var J: Integer; F: TExBIO; B: TBytes; I: Integer; Valid: Boolean; Tool: ICell;
  function Field(K: Integer): Integer;
  begin Result:=LongInt(LEtoN(PCardinal(@B[32*I+4*K])^)) end;
begin
  SetLength(B,1024);
  F:=TExBIO.Create(Files);
  try
    Valid:=(F.Open('ped.tools','r')=K_ok) and (F.Read(B,Length(B))=K_ok);
    for I:=0 to 31 do Valid:=Valid and (Field(7)=$ABCD+I)
  finally F.Free end;
  if not Valid then FillChar(B[0],Length(B),0);
  Tool:=Scalar('ToolRec');
  for J:=0 to High(Keys) do Tool.V.AddField(Keys[J],Num(0));
  Tools:=Vector(32,Tool);
  for I:=0 to 31 do
    for J:=0 to High(Keys) do Tools.V.Item(I).V.Field(Keys[J]).V.N:=Field(J)
end;

procedure TFootprints.PinLocation(const P,X,Y: ICell);
var C,Pad: ICell; L,I,DX,DY: Integer;
begin
  C:=P.V.Field('Chip').V.Deref;
  L:=C.V.Field('ChipType').V.Deref.V.Field('ExternalPins').V.N;
  I:=P.V.Field('No').V.N;
  if (I<0) or (I>=Length(Lists[L])) or (Lists[L][I]=0) then
    raise EMxFault.Create('missing external pin');
  Pad:=Objects[Lists[L][I]-1].Obj;
  DX:=Pad.V.Field('PinX').V.N;
  DY:=Pad.V.Field('PinY').V.N;
  case C.V.Field('RB').V.N and 3 of
    1: begin I:=DX; DX:=DY; DY:=-I end;
    2: begin DX:=-DX; DY:=-DY end;
    3: begin I:=DX; DX:=-DY; DY:=I end
  end;
  X.V.N:=C.V.Field('XB').V.N+DX;
  Y.V.N:=C.V.Field('YB').V.N+DY
end;

{ Preserve the original pad flags and radius while changing its position. }
procedure TFootprints.MovePad(const Net: ICell; Offset,X,Y: Integer);
var Id,R: Integer;
begin
  Id:=Handle(Net.V.Deref.V.Field('ChainB'));
  if (Id=0) or (Objects[Id-1].Tag<>Conductor) then raise EMxFault.Create('missing pad chain');
  with Objects[Id-1] do begin
    if (Offset<3) or (Offset mod 3<>0) or (Offset+2>=Length(Words)) then
      raise EMxFault.Create('invalid pad offset');
    R:=Cardinal(Words[Offset+2]) shr 20;
    if (X<R-$8000) or (X>$7FFF-R) or (Y<R-$8000) or (Y>$7FFF-R) then
      raise EMxFault.Create('pad coordinate overflow');
    Words[Offset]:=LongInt(Cardinal(X-R+$8000) or (Cardinal(Y-R+$8000) shl 16));
    Words[Offset+1]:=LongInt(Cardinal(X+R+$8000) or (Cardinal(Y+R+$8000) shl 16))
  end
end;

procedure TFootprints.CurrentSlot(out A,B,Flags: Cardinal; out Count: Integer);
begin
  if (Current=0) or (Segment<3) or (Segment+2>=Length(Objects[Current-1].Words)) then
    raise EMxFault.Create('no current segment');
  with Objects[Current-1] do begin
    A:=Cardinal(Words[Segment]); B:=Cardinal(Words[Segment+1]);
    Flags:=Cardinal(Words[Segment+2]); Count:=Words[2]
  end
end;

procedure TFootprints.ReplaceSlot(A,B,Flags: Cardinal);
begin
  if (Current=0) or (Segment<3) or (Segment+2>=Length(Objects[Current-1].Words)) then
    raise EMxFault.Create('no current segment');
  with Objects[Current-1] do begin
    Words[Segment]:=LongInt(A); Words[Segment+1]:=LongInt(B);
    Words[Segment+2]:=LongInt(Flags)
  end
end;

procedure TFootprints.NextSegment;
var A,B,Flags: Cardinal; R,Y1,Y2: Integer;
begin
  Settings.V.Field('Empty').V.N:=1;
  if Current=0 then Exit;
  with Objects[Current-1] do begin
    repeat
      Inc(Segment,3);
      if Segment>=Length(Words) then Exit;
      Flags:=Cardinal(Words[Segment+2])
    until Flags<>0;
    A:=Cardinal(Words[Segment]); B:=Cardinal(Words[Segment+1])
  end;
  R:=Flags shr 20;
  Settings.V.Field('Size').V.N:=R;
  Settings.V.Field('Layer').V.N:=(Flags shr 12) and 255;
  Settings.V.Field('ViasSize').V.N:=(Flags shr 4) and 255;
  Settings.V.Field('Fixed').V.N:=Flags and 1;
  Circle:=(Flags and 4)<>0;
  Settings.V.Field('X1').V.N:=Integer(A and $FFFF)+R-$8000;
  Settings.V.Field('X2').V.N:=Integer(B and $FFFF)-R-$8000;
  Y1:=Integer(A shr 16)+R-$8000;
  Y2:=Integer(B shr 16)-R-$8000;
  if (Flags and 2)=0 then begin R:=Y1; Y1:=Y2; Y2:=R end;
  Settings.V.Field('Y1').V.N:=Y1;
  Settings.V.Field('Y2').V.N:=Y2;
  Settings.V.Field('Empty').V.N:=0
end;

{ ModelIO.WriteModel fills deleted slots from the end of the chain. }
procedure TFootprints.Compact(Id: Integer);
var I,N: Integer;
begin
  with Objects[Id-1] do begin
    N:=Length(Words); I:=3;
    while I<N do
      if Words[I+2]<>0 then Inc(I,3)
      else begin
        Dec(N,3);
        if N>I then Move(Words[N],Words[I],3*SizeOf(Integer))
      end;
    SetLength(Words,N);
    Words[1]:=N div 3-1; Words[2]:=Words[1]
  end
end;

procedure TFootprints.AppendSegment;
var X1,Y1,X2,Y2,R,N: Integer; Flags: Cardinal;
  function V(const Key:string): Integer;
  begin Result:=Settings.V.Field(Key).V.N end;
  function Coord(X: Int64): Cardinal;
  begin
    Inc(X,$8000);
    if X<0 then Exit(0);
    if X>$FFFF then Exit($FFFF);
    Result:=X
  end;
  procedure Sort(var A,B: Integer);
  var Temp: Integer;
  begin if A>B then begin Temp:=A; A:=B; B:=Temp end end;
begin
  if Chain=nil then raise EMxFault.Create('no current conductor');
  if Current=0 then begin
    Chain.V.Put(NewObject(Conductor));
    Current:=Handle(Chain)
  end;
  X1:=V('X1'); X2:=V('X2'); Y1:=V('Y1'); Y2:=V('Y2'); R:=V('Size');
  if (R<0) or (R>$FFF) or (V('ViasSize')<0) or (V('ViasSize')>255) then
    raise EMxFault.Create('invalid pad dimensions');
  Flags:=(Cardinal(R) shl 20) or (Cardinal(V('Layer') and 255) shl 12)
    or (Cardinal(V('ViasSize')) shl 4) or Ord(V('Fixed')<>0);
  if (X1>X2)=(Y1>Y2) then Flags:=Flags or 2;
  if Circle then Flags:=Flags or 4;
  Sort(X1,X2); Sort(Y1,Y2);
  with Objects[Current-1] do begin
    N:=3;
    while (N<Length(Words)) and (Words[N+2]<>0) do Inc(N,3);
    if N=Length(Words) then begin
      SetLength(Words,N+3);
      Inc(Words[1]); Words[2]:=Words[1]
    end;
    Segment:=N;
    Settings.V.Field('Empty').V.N:=0;
    Words[N]:=LongInt(Coord(Int64(X1)-R) or (Coord(Int64(Y1)-R) shl 16));
    Words[N+1]:=LongInt(Coord(Int64(X2)+R) or (Coord(Int64(Y2)+R) shl 16));
    Words[N+2]:=LongInt(Flags)
  end
end;

function ModelPath(const Name: RawByteString): string;
begin
  Result:=DecodePath(Name);
  if (Result='') or (Pos('/',Result)>0) then raise EMxFault.Create('invalid model name');
  Result:=Result+'.mdl'
end;

{ ModelIO.m format 22. Validate the contiguous list and object layout
  emitted by WrList/WriteModel before following any graph edges. }
function TFootprints.LoadFile(const Path: string): ICell;
var F: TExBIO; Key: string; Data: TBytes;
    Count,First,I,J,K,L,N,Base,Cursor,Tag,Size: Integer;
    O,V: ICell;
  procedure Invalid;
  begin raise EMxFault.Create('invalid model: '+Path) end;
  function Get(Offset: Integer): LongInt;
  begin
    if (Offset<0) or (Offset>=Length(Data) div 4) then Invalid;
    Result:=LongInt(LEtoN(PCardinal(@Data[4*Offset])^))
  end;
  function Link(Index: Integer): Integer;
  begin
    if Index=-1 then Exit(0);
    if (Index<0) or (Index>=Count) then Invalid;
    Result:=First+Index+1
  end;
begin
  F:=TExBIO.Create(Files);
  try
    Check(F.Open(Path,'r'),Path);
    if (F.Eof<12) or (F.Eof>MaxWords*4) or (F.Eof mod 4<>0) then Invalid;
    SetLength(Data,F.Eof);
    Check(F.Read(Data,Length(Data)),Path);
    if F.IoLen<>Length(Data) then Invalid
  finally F.Free end;
  if Get(0)<>22 then raise EMxFault.Create('unsupported model version: '+Path);
  Count:=Get(1);
  if (Count<1) or (Count>65536) or (Count>Length(Data) div 16) then Invalid;
  First:=Length(Objects);
  Cursor:=2+Count;
  for I:=0 to Count-1 do begin
    Base:=Get(2+I);
    Tag:=Get(Base) and 255;
    if (Base<Cursor) or (Get(Base) shr 8<>I) or ((I=0) and (Tag<>ChipType)) then Invalid;
    O:=NewObject(Tag).V.Deref;
    Size:=Length(Objects[First+I].Words);
    if Tag=Conductor then begin
      N:=Get(Base+1);
      if (N<0) or (N>MaxWords div 3) or (Get(Base+2)<0) or (Get(Base+2)>N) then Invalid;
      Size:=3+3*N
    end;
    if Base+Size>Length(Data) div 4 then Invalid;
    SetLength(Objects[First+I].Words,Size);
    for J:=0 to Size-1 do Objects[First+I].Words[J]:=Get(Base+J);
    if not (Tag in [Pin,Conductor]) then begin
      V:=O.V.Field('Name');
      for J:=0 to 15 do V.V.Item(J).V.N:=Data[4*(Base+11)+J]
    end;
    for J:=1 to 10 do begin
      Key:=Fields[Tag,J];
      if Key='' then Continue;
      case Key[1] of
        '*': Continue;
        '@': begin
          L:=O.V.Field(Copy(Key,2,MaxInt)).V.N;
          N:=Get(Base+J);
          if (N<0) or (N>65536) or (N mod 16<>0) or (Get(Base+J+1)<>Cursor)
            or (Get(Cursor)<>N) or (Cursor+1+N>Base) then Invalid;
          SetLength(Lists[L],N);
          for K:=0 to N-1 do Lists[L][K]:=Link(Get(Cursor+1+K));
          Inc(Cursor,N+1)
        end
      else O.V.Field(Key).V.N:=Get(Base+J) end
    end;
    if Cursor<>Base then Invalid;
    Cursor:=Base+Size
  end;
  for I:=First to High(Objects) do with Objects[I] do
    for J:=1 to 10 do begin
      Key:=Fields[Objects[I].Tag,J];
      if (Key<>'') and (Key[1]='*') then
        Obj.V.Field(Copy(Key,2,MaxInt)).V.Put(Address(Link(Words[J])))
    end;
  Result:=Address(First+1)
end;

function TFootprints.ReadModel(const Name: string): ICell;
var Path: string;
begin
  Path:=ModelPath(Name);
  Result:=LoadFile(Path);
  { bad writes to the embedded name. A renamed or corrupt file must
    never redirect an in-place repair to another model on the volume. }
  if ModelPath(Result.V.Deref.V.Field('Name').V.AsText)<>Path then
    raise EMxFault.Create('model name mismatch: '+Path)
end;

procedure TFootprints.CopyModel(const Root: ICell);
begin
  WriteModel(Root.V.Deref,True)
end;

procedure TFootprints.WriteModel(const Root: ICell; CreateOnly: Boolean);
var Order: TIndices; Data: TBytes; Path,Key: string; F: TExBIO;
    Used,Cursor,I,J,K,L,Base,Id: Integer;
    V: ICell;
  function NumberOf(Item: Integer): Integer;
  begin
    if Item=0 then Exit(-1);
    Result:=Objects[Item-1].Number
  end;
  procedure Mark(Item,Depth: Integer);
  var FieldName: string; Index,Child: Integer;
  begin
    if (Item=0) or (NumberOf(Item)>=0) then Exit;
    if (Depth>1024) or (Used>=65536) then raise EMxFault.Create('model graph too large');
    with Objects[Item-1] do begin
      Number:=Used; Order[Used]:=Item; Inc(Used);
      for Index:=1 to 10 do begin
        FieldName:=Fields[Tag,Index];
        if FieldName='' then Continue;
        case FieldName[1] of
          '*': Mark(Handle(Obj.V.Field(Copy(FieldName,2,MaxInt))),Depth+1);
          '@': for Child in Lists[Obj.V.Field(Copy(FieldName,2,MaxInt)).V.N] do
                 Mark(Child,Depth+1)
        end
      end
    end
  end;
  procedure Reserve(Words: Integer);
  begin
    if Words>MaxWords then raise EMxFault.Create('model file too large');
    if Words>Length(Data) div 4 then SetLength(Data,((Words+1023) div 1024)*4096)
  end;
  procedure Put(Offset,Value: Integer);
  begin PCardinal(@Data[Offset*4])^:=NtoLE(Cardinal(Value)) end;
begin
  if Root.V.Field('Tag').V.N<>ChipType then raise EMxFault.Create('expected chip type');
  Path:=ModelPath(Root.V.Field('Name').V.AsText);
  SetLength(Order,Length(Objects));
  for I:=0 to High(Objects) do Objects[I].Number:=-1;
  Used:=0;
  Mark(Root.V.Field('Id').V.N,0);
  Cursor:=2+Used;
  Reserve(Cursor);
  Put(0,22); Put(1,Used);
  for I:=0 to Used-1 do with Objects[Order[I]-1] do begin
    for J:=1 to 10 do begin
      Key:=Fields[Tag,J];
      if Key='' then Continue;
      case Key[1] of
        '*': Words[J]:=NumberOf(Handle(Obj.V.Field(Copy(Key,2,MaxInt))));
        '@': begin
          L:=Obj.V.Field(Copy(Key,2,MaxInt)).V.N;
          Words[J]:=Length(Lists[L]); Words[J+1]:=Cursor;
          Reserve(Cursor+1+Words[J]);
          Put(Cursor,Words[J]); Inc(Cursor);
          for Id in Lists[L] do begin Put(Cursor,NumberOf(Id)); Inc(Cursor) end
        end
      else Words[J]:=Obj.V.Field(Key).V.N end
    end;
    if Tag=Conductor then Compact(Order[I]);
    Base:=Cursor;
    Inc(Cursor,Length(Words)); Reserve(Cursor);
    Put(2+I,Base); Put(Base,I*256+Tag);
    for K:=1 to High(Words) do Put(Base+K,Words[K]);
    if not (Tag in [Pin,Conductor]) then begin
      V:=Obj.V.Field('Name');
      for K:=0 to 15 do Data[4*(Base+11)+K]:=V.V.Item(K).V.N
    end
  end;
  F:=TExBIO.Create(Files);
  try
    if CreateOnly then Check(F.Open(Path,'w',True),Path)
    else Check(F.OpenRedirect(Path,'w'),Path);
    Check(F.Write(Data,Length(Data)),Path);
    Check(F.Close,Path)
  finally F.Free end
end;

function TFootprints.Invoke(const Name: string; const A: array of ICell): ICell;
var L,I,Id: Integer; Ref: ICell;
begin
  Result:=nil;
  case Name of
    'Model.power': Result:=Num(0);
    'Model.fantom': Result:=Num(1);
    'Model.fixed': Result:=Num(2);
    'Model.KillObject': begin
      { UnTie removes graph edges. Arena storage lives until task exit. }
      A[0].V.Put(Num(0))
    end;
    'Model.String': Result:=Vector(16,Character(0));
    'Model.Object': Result:=Scalar(Name);
    'Model.chiptype': Result:=Num(ChipType);
    'Model.externalpin': Result:=Num(ExternalPin);
    'Model.NewObject': Result:=NewObject(A[0].V.N);
    'Model.signal': Result:=Num(Signal);
    'Model.pin': Result:=Num(Pin);
    'Model.chip': Result:=Num(Chip);
    'Model.Tag': Result:=A[0].V.Deref.V.Field('Tag').V.Clone;
    'Model.Tie': SetItem(A[0].V.N,-1,Handle(A[1]));
    'Model.Lset': begin
      if A[1].V.N<0 then raise EMxFault.Create('negative model index');
      SetItem(A[0].V.N,A[1].V.N,Handle(A[2]))
    end;
    'Model.Lsize': Result:=Num(Length(Lists[A[0].V.N]));
    'Model.Lget': begin
      L:=A[0].V.N; I:=A[1].V.N;
      if (I<0) or (I>=Length(Lists[L])) then Exit(Address(0));
      Result:=Address(Lists[L][I])
    end;
    'Model.UnTie': begin
      L:=A[0].V.N; Id:=Handle(A[1]);
      if Id=0 then raise EMxFault.Create('cannot unlink NIL');
      for I:=0 to High(Lists[L]) do if Lists[L][I]=Id then begin
        Lists[L][I]:=0;
        if I<NextSlot[L] then NextSlot[L]:=I
      end
    end;
    'Model.Iterate': begin
      L:=A[0].V.N; I:=0;
      while I<Length(Lists[L]) do begin
        Id:=Lists[L][I]; Inc(I);
        if Id<>0 then A[1].V.Invoke([Address(Id)])
      end
    end;
    'ModelIO.ReadModel': Result:=ReadModel(A[0].V.AsText);
    'ModelIO.WriteModel': WriteModel(A[0].V.Deref);
    'ModelMisc.PinLocation': PinLocation(A[0].V.Deref,A[1],A[2]);
    'ModelMisc.StartConductor': begin
      Ref:=A[0].V.Deref;
      if Length(A)=1 then Chain:=Ref.V.Field('ChainB')
      else begin
        if not A[1].V.Truth then raise EMxFault.Create('expected external pin');
        Chain:=Ref.V.Field('PinType');
        Circle:=True
      end;
      Current:=Handle(Chain);
      if (Current<>0) and (Objects[Current-1].Tag<>Conductor) then
        raise EMxFault.Create('invalid conductor');
      Segment:=0;
      NextSegment
    end;
    'ModelMisc.NextConductor': NextSegment;
    'ModelMisc.DelConductor': begin
      if not Settings.V.Field('Empty').V.Truth then
        FillChar(Objects[Current-1].Words[Segment],3*SizeOf(Integer),0)
    end;
    'ModelMisc.AppConductor': begin
      if (Length(A)>0) and not A[0].V.Truth then raise EMxFault.Create('expected pin conductor');
      AppendSegment
    end;
    'pedTools.Tools': begin
      if Tools=nil then ReadTools;
      Result:=Tools
    end;
  else Result:=Settings.V.Field(Copy(Name,11,MaxInt)) end
end;
end.

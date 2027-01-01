{ Shared codecs for the hosted and bare dictionary formats. The walk is
  iterative, rejects cycles and accounts for input files and temporary space. }
{$I exrpidictionary.inc}

type
  TArchiveStorage = class
    Current,Source,Merged: TEntries;
    Opened,Loading: Boolean;
    Used: Integer;
    Pattern: RawByteString;
    Members: array of TArmMember;
    Names: TStringList;
    destructor Destroy; override;
  end;

destructor TArchiveStorage.Destroy;
begin
  Names.Free;
  inherited Destroy
end;

procedure ArchiveService(var Call: TInvocation);
const Path = 'vvv.abc';
var
  Store: TArchiveStorage;
  Op,Index,Address: Cardinal;
  Name: UTF8String;
  Item: TEntry;
  RecordData: TArmEntry;
  Data: TBytes;
  H: TExHandle;
  Member: TArmMember;
  N: Integer;
  Num: TArmNumber;
  Output: UTF8String;

  function GetItem(const List: TEntries): TEntry;
  begin
    if Index>=Cardinal(Length(List)) then InvalidBuffer;
    Result:=List[Index]
  end;

  procedure SendItem;
  begin
    CheckWords(Call.Space,Address,SizeOf(RecordData));
    FillChar(RecordData,SizeOf(RecordData),0);
    if Item.Key<>'' then Move(Item.Key[1],RecordData.Key[0],Length(Item.Key));
    if Item.Value<>'' then Move(Item.Value[1],RecordData.Value[0],Length(Item.Value));
    Move(RecordData,Pointer(Address)^,SizeOf(RecordData))
  end;

  procedure OpenInput;
  var Budget: Integer;
  begin
    if Store.Loading then InvalidBuffer;
    Name:=ChangeFileExt(ReadText(Call.Space,Address),'');
    Budget:=DictionaryBudget-Footprint(Store.Current);
    Reserve(Budget,Length(Store.Current)*SizeOf(TEntry));
    Store.Source:=Entries(Call.Task,Name,Op=arLegacy,Budget);
    Reserve(Budget,Footprint(Store.Source)+Length(Store.Source)*SizeOf(TEntry));
    SetLength(Store.Merged,Length(Store.Current)+Length(Store.Source));
    Store.Used:=0;
    Store.Loading:=True;
    Call.Space.R[0]:=Length(Store.Source)
  end;

  procedure Save;
  begin
    if Store.Loading then InvalidBuffer;
    if Footprint(Store.Current)>DictionaryBudget div 2 then Check(K_too_large,Path);
    Data:=EncodeDictionary(Store.Current,ExTime.SysTime(Call.Task.Kernel,tuSec));
    Check(Call.Task.Files.OpenWriter(Path,H),Path);
    try Check(Call.Task.Files.Rewrite(H,Data,Length(Data)),Path)
    finally Call.Task.Files.Close(H) end
  end;

begin
  Op:=Call.Space.R[1];
  Index:=Call.Space.R[2];
  Address:=Call.Space.R[3];
  if (Op>=arScan) and (Op<=arFloat) then begin
    CheckWords(Call.Space,Address,SizeOf(Num));
    Move(Pointer(Address)^,Num,SizeOf(Num));
    Call.Space.R[0]:=NumberPrimitive(Op,Index,Num,Output);
    if Output<>'' then WriteOutput(Call,Output);
    Move(Num,Pointer(Address)^,SizeOf(Num));
    Exit
  end;
  if Call.ArchiveState=nil then Call.ArchiveState:=TArchiveStorage.Create;
  Store:=TArchiveStorage(Call.ArchiveState);
  Call.Space.R[0]:=0;
  if (Op=arAddMember) or (Op=arMember) then begin
    { Keep only the member descriptors between validation and extraction.
      The device bytes stay in the existing copy session. }
    CheckWords(Call.Space,Address,SizeOf(Member));
    if Op=arMember then begin
      if (Store.Names=nil) or (Index>=Cardinal(Store.Names.Count)) then InvalidBuffer;
      Move(Store.Members[Index],Pointer(Address)^,SizeOf(Member))
    end else begin
      Move(Pointer(Address)^,Member,SizeOf(Member));
      if Member.Name[High(Member.Name)]<>#0 then InvalidBuffer;
      if Store.Names=nil then begin
        Store.Names:=TStringList.Create;
        Store.Names.CaseSensitive:=True;
        Store.Names.Sorted:=True;
        Store.Names.Duplicates:=dupIgnore
      end;
      N:=Store.Names.Count;
      if N>=DictionaryBudget div (SizeOf(Member)+128) then Check(K_too_large,'archive');
      Store.Names.Add(PAnsiChar(@Member.Name));
      if Store.Names.Count=N then Exit;
      if Length(Store.Members)=N then SetLength(Store.Members,N*2+16);
      Store.Members[N]:=Member;
      Call.Space.R[0]:=1
    end;
    Exit
  end;
  if Op=arOpen then begin
    if Store.Opened then InvalidBuffer;
    if Index<>arEmpty then Store.Current:=Entries(Call.Task,'vvv',False,DictionaryBudget);
    Store.Opened:=True;
    Call.Space.R[0]:=Length(Store.Current);
    Exit
  end;
  if not Store.Opened then InvalidBuffer;
  case Op of
    arSource,arLegacy: OpenInput;
    arEntry,arInput: begin
      if Op=arEntry then Item:=GetItem(Store.Current)
      else Item:=GetItem(Store.Source);
      SendItem
    end;
    arPattern: Store.Pattern:=EncodePath(ReadText(Call.Space,Address));
    arMatch: begin
      Item:=GetItem(Store.Current);
      Call.Space.R[0]:=Ord(ExFsWalk.Matches(Store.Pattern,Item.Key))
    end;
    arKeep,arTake: begin
      if not Store.Loading or (Store.Used>=Length(Store.Merged)) then InvalidBuffer;
      if Op=arKeep then Item:=GetItem(Store.Current) else Item:=GetItem(Store.Source);
      if (Store.Used>0) and (Item.Key<=Store.Merged[Store.Used-1].Key) then BadData;
      Store.Merged[Store.Used]:=Item;
      Inc(Store.Used)
    end;
    arFinish: begin
      if not Store.Loading then InvalidBuffer;
      SetLength(Store.Merged,Store.Used);
      Store.Current:=Store.Merged;
      Store.Merged:=nil;
      Store.Source:=nil;
      Store.Loading:=False;
      Call.Space.R[0]:=Store.Used
    end;
    arSave: Save;
    else InvalidBuffer
  end
end;

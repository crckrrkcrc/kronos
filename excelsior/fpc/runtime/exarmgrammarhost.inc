{ Large private inputs and immutable byte blocks do not fit in the 1 MiB
  data section. Only the invoking task can retrieve its own copies. }
type
  TGrammarStorage = class
    Source: TExBIO;
    Name: UTF8String;
    Blocks: array of TBytes;
    Used,Bytes: Integer;
    destructor Destroy; override;
  end;

destructor TGrammarStorage.Destroy;
begin
  Source.Free;
  inherited Destroy
end;

procedure GrammarService(var Call: TInvocation);
const
  MaxBlocks = 65536;
  MaxBytes = 96*1024*1024+MaxBlocks*8;
var
  Store: TGrammarStorage;
  Op,Index,Address: Cardinal;
  Request: TArmFileRequest;
  Data: TBytes;
  N: Integer;

  function FindFile: Integer;
  var Paths: TExPaths;
      Status: Cardinal;
      Key,Found: string;
  begin
    if Store.Source<>nil then InvalidBuffer;
    Store.Name:=ReadText(Call.Space,PtrUInt(Request.Path));
    Key:=ReadText(Call.Space,Address);
    if (Key<>'SYM') and (Key<>'REF') and
       ((Op<>agTryFind) or (Key<>'BIN')) then InvalidBuffer;
    Paths:=TExPaths.Create(Call.Task.Files);
    try
      if Paths.GetPaths(Call.Task.Env,Key)<>K_ok then Paths.OpenPaths('.');
      Store.Source:=TExBIO.Create(Call.Task.Files);
      Status:=Paths.Lookup(Store.Source,Store.Name,'r',Found);
      if Op=agTryFind then begin
        if (Status=K_ok) and Store.Source.IsDirectory then Status:=K_is_dir;
        if Status<>K_ok then begin
          FreeAndNil(Store.Source);
          Exit(-LongInt(Status))
        end
      end else Check(Status,Store.Name);
      if Store.Source.IsDirectory then Exit(-1);
      Result:=Store.Source.Eof
    finally Paths.Free end
  end;

begin
  Op:=Call.Space.R[1];
  Index:=Call.Space.R[2];
  if Call.GrammarState=nil then Call.GrammarState:=TGrammarStorage.Create;
  Store:=TGrammarStorage(Call.GrammarState);
  Call.Space.R[0]:=0;
  if Op=agClose then begin
    if Store.Source=nil then InvalidBuffer;
    Check(Store.Source.Close,Store.Name);
    FreeAndNil(Store.Source);
    Exit
  end;
  CheckWords(Call.Space,Call.Space.R[3],SizeOf(Request));
  Request:=PArmFileRequest(Call.Space.R[3])^;
  Address:=PtrUInt(Request.Buffer);
  if Op in [agFind,agTryFind] then begin
    Call.Space.R[0]:=Cardinal(FindFile);
    Exit
  end;
  N:=Request.Count;
  if (N<=0) or (N>MaxTransfer) then InvalidBuffer;
  CheckWords(Call.Space,Address,N);
  case Op of
    agRead: begin
      if Store.Source=nil then InvalidBuffer;
      SetLength(Data,N);
      Check(Store.Source.Read(Data,N),Store.Name);
      N:=Store.Source.IoLen;
      if Cardinal(N)>Cardinal(Request.Count) then InvalidBuffer;
      if N<>0 then Move(Data[0],Pointer(Address)^,N);
      Call.Space.R[0]:=N
    end;
    agSave: begin
      if (Store.Used>=MaxBlocks) or (N>MaxBytes-Store.Bytes) then InvalidBuffer;
      if Length(Store.Blocks)=Store.Used then SetLength(Store.Blocks,Store.Used*2+1);
      SetLength(Store.Blocks[Store.Used],N);
      Move(Pointer(Address)^,Store.Blocks[Store.Used][0],N);
      Call.Space.R[0]:=Store.Used;
      Inc(Store.Used);
      Inc(Store.Bytes,N)
    end;
    agFetch: begin
      if Index>=Cardinal(Store.Used) then InvalidBuffer;
      if Length(Store.Blocks[Index])>N then InvalidBuffer;
      N:=Length(Store.Blocks[Index]);
      Move(Store.Blocks[Index][0],Pointer(Address)^,N);
      Call.Space.R[0]:=N
    end;
    else InvalidBuffer
  end
end;

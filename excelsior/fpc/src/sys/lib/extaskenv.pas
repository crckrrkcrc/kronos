unit ExTaskEnv;
{$mode objfpc}{$H+}{$B-}
interface
uses ExLoader, ExHeap, ExValues, ExTskEnv;

type
  TTaskEnvironment = class
  private
    Task: TExTask;
    Area: TExHeap;
    Error,LastError: Cardinal;
    procedure Memory(const Name: string; const A: array of ICell);
  public
    constructor Create(Owner: TExTask);
    destructor Destroy; override;
    class function Supports(const Name: string): Boolean; static;
    function Lookup(const Name: string): ICell;
    function Call(Host: TImports; const Name: string; const A: array of ICell): ICell;
  end;

function AccessEnvironment(Env: TExEnvironment; const Name: string; const A: array of ICell): Cardinal;

implementation
uses SysUtils, ExDefErrors, ExFileTypes;

function Attribute(const Name: string): string;
begin
  case Name of
    'tskEnv.screen': Result := 'SCR';
    'tskEnv.suprompt': Result := 'PROMPT1';
    'tskEnv.args','tskEnv.cd','tskEnv.cmask','tskEnv.name','tskEnv.etc','tskEnv.bin',
    'tskEnv.sym','tskEnv.ref','tskEnv.key','tskEnv.tty','tskEnv.lp','tskEnv.cpd',
    'tskEnv.plot','tskEnv.shell','tskEnv.info','tskEnv.msg','tskEnv.stk','tskEnv.user',
    'tskEnv.echo','tskEnv.insert','tskEnv.prompt','tskEnv.chain','tskEnv.wndman',
    'tskEnv.history','tskEnv.alias','tskEnv.base','tskEnv.task','tskEnv.son',
    'tskEnv.father','tskEnv.cemetry','tskEnv.home','tskEnv.stdin','tskEnv.stdout':
      Result := UpperCase(Copy(Name,8,MaxInt));
  else Result := '' end;
end;

constructor TTaskEnvironment.Create(Owner: TExTask);
begin
  inherited Create;
  Task := Owner;
  Area := TExHeap.Create;
  Area.SetLimit(MaxFileBytes div 4);
end;

destructor TTaskEnvironment.Destroy;
begin
  Area.Free;
  inherited;
end;

class function TTaskEnvironment.Supports(const Name: string): Boolean;
begin
  case Name of
    'tskEnv.id','tskEnv.done','tskEnv.error','tskEnv.get_str','tskEnv.get_env',
    'tskEnv.env_entry','tskEnv.put_str','tskEnv.put_env','tskEnv.final',
    'tskEnv.ipr','tskEnv.become_ipr','tskEnv.exit','tskEnv.allocate',
    'tskEnv.deallocate','tskEnv.reallocate': Result := True;
  else Result := Attribute(Name)<>'' end;
end;

function TTaskEnvironment.Lookup(const Name: string): ICell;
var Key: string;
begin
  case Name of
    'tskEnv.id': Result := Num(Task.Id);
    'tskEnv.done': Result := Bool(Error=K_ok);
    'tskEnv.error': Result := Num(LastError);
  else
    Key := Attribute(Name);
    if Key='' then raise EMxFault.Create('Unknown environment attribute '+Name);
    Result := TextValue(Key);
  end;
end;

procedure TTaskEnvironment.Memory(const Name: string; const A: array of ICell);
var Block: IHeapBlock;
    Last,Len,Width: Integer;
begin
  if Name='tskEnv.allocate' then
  begin
    Area.TryAllocate(Block,A[1].V.N);
    A[0].V.Put(HeapAddress(Block));
    Error := Area.Error;
    if Block=nil then if Error=K_ok then Error := K_no_memory;
    Exit;
  end;
  if A[0].V.N<>0 then begin Error := K_bad_parm; Exit end;
  if Binary('#',A[0],Scalar('ADDRESS')).V.Truth then Block := A[0].V.HeapStorage;
  Last := A[1].V.N;
  if Name='tskEnv.deallocate' then Area.TryDeallocate(Block,Last)
  else
  begin
    Len := A[2].V.N;
    if Len<0 then Len := 0;
    Width := A[3].V.N;
    if (Width<>1) and (Width mod 4<>0) then begin Error := K_bad_parm; Exit end;
    Area.TryReallocate(Block,Last,Len,Width);
    if Area.Done then A[1].V.N := Last;
  end;
  Error := Area.Error;
  if Area.Done and ((Block=nil) or Binary('=',A[0],Scalar('ADDRESS')).V.Truth) then
    A[0].V.Put(HeapAddress(Block));
end;

procedure AssignBytes(const Dest: ICell; const Data: string);
var I: Integer;
begin
  Dest.V.Resize(Length(Data));
  for I := 1 to Length(Data) do Dest.V.Item(I-1).V.N := Ord(Data[I]);
end;

function TTaskEnvironment.Call(Host: TImports; const Name: string;
                               const A: array of ICell): ICell;
begin
  Error := K_ok;
  Result := nil;
  case Name of
    'tskEnv.ipr': Result := Bool(Task.Background or Task.Independent);
    'tskEnv.become_ipr': Task.BecomeIndependent;
    'tskEnv.final': Host.RegisterFinal(A[0]);
    'tskEnv.exit': Builtin('HALT',[A[0]]);
    'tskEnv.allocate','tskEnv.deallocate','tskEnv.reallocate': Memory(Name,A);
  else Error := AccessEnvironment(Task.Env,Name,A) end;
  if Error<>K_ok then LastError := Error;
end;

function AccessEnvironment(Env: TExEnvironment; const Name: string; const A: array of ICell): Cardinal;
var Key,Data: string;
    PrivateEntry: Boolean;
    I,J: Integer;
    WordValue: Cardinal;
begin
  Result := K_ok;
  case Name of
    'tskEnv.del_env': begin
      Key := A[0].V.AsText;
      if Env.GetData(Key,Data) then Env.Remove(Key) else Result := K_no_entry;
    end;
    'tskEnv.get_str','tskEnv.get_env': begin
      Key := A[0].V.AsText;
      if Name='tskEnv.get_str' then begin
        Result := Env.ReadData(Key,-1,Data,PrivateEntry);
        AssignBytes(A[1],Data);
      end else begin
        Result := Env.ReadData(Key,A[1].V.N,Data,PrivateEntry);
        AssignBytes(A[2],Data);
        if Result=K_ok then A[3].V.Put(Bool(PrivateEntry));
      end;
    end;
    'tskEnv.env_entry': begin
      if not Env.Entry(A[0].V.N,Key,Data,PrivateEntry) then Result := K_no_entry;
      if Result=K_ok then Key := Key+#0;
      AssignBytes(A[2],Key);
      AssignBytes(A[3],Data);
      if Result=K_ok then A[4].V.Put(Bool(PrivateEntry));
    end;
    'tskEnv.put_str','tskEnv.put_env': begin
      Key := A[0].V.AsText;
      if (Key='') or (Pos('=',Key)>0) then begin Result := K_bad_name; Exit end;
      if Name='tskEnv.put_str' then Env.Put(Key,A[1].V.AsText,A[2].V.Truth)
      else
      begin
        SetLength(Data,A[1].V.Count*4);
        for I := 0 to A[1].V.Count-1 do
        begin
          WordValue := Cardinal(A[1].V.Item(I).V.N);
          for J := 0 to 3 do Data[I*4+J+1] := AnsiChar((WordValue shr (8*J)) and 255);
        end;
        Env.PutData(Key,Data,A[2].V.Truth);
      end;
    end;
  else raise EMxFault.Create('Unknown environment call '+Name) end;
end;
end.

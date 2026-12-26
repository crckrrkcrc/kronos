unit osInodes;
{$mode objfpc}{$H+}
interface
uses ExFileTypes;

type
  { osFileSystem.m INODE. Keep words in XD byte order. For escape nodes
    the first 32 bytes are a device name, not block numbers. }
  TInode = packed record
    ref: array[0..7] of Cardinal;
    mode,links,eof,ctime,wtime,pro,gen,res2: Cardinal;
  end;

  TFileDesc = class
  private
    fwd,bck: TFileDesc;
    function getSize: Cardinal;
  public
    i: TInode;
    number,opens,reserved: Cardinal;
    writer,unlinked,discarded: Boolean;
    revision: QWord;
    portSizeKnown: Boolean;
    { Attribute updates are shared by every open of this inode. }
    attrRevision,flushedRevision: QWord;
    constructor CreatePort;
    procedure inheritNode(const node: TFileNode);
    function setPortAttr(attr: Integer; value: Cardinal): Cardinal;
    property Size: Cardinal read getSize;
    function getattr(attr: Integer; out value: Cardinal): Cardinal;
  end;

  { One Flist per mounted volume. Names and access flags belong to the
    directory entry and handle, not to the shared inode. }
  TOpenInodes = class
  private
    Flist: TFileDesc;
    procedure tie_file(f: TFileDesc);
    procedure untie_file(f: TFileDesc);
  public
    destructor Destroy; override;
    function find(number: Cardinal): TFileDesc;
    function empty: Boolean;
    function open(number,generation: Cardinal; const node: TInode;
                  writer: Boolean; out f: TFileDesc): Cardinal;
    procedure close(f: TFileDesc; writer: Boolean);
    procedure update_page(first: Cardinal; const data: array of Byte);
  end;

implementation
uses ExDefErrors;

constructor TFileDesc.CreatePort;
begin
  inherited Create;
  number := High(Cardinal);
  i.links := NtoLE(Cardinal(999));
end;

procedure TFileDesc.inheritNode(const node: TFileNode);
begin
  i.pro := NtoLE(node.Protection);
  i.ctime := NtoLE(node.Created);
  i.wtime := NtoLE(node.Modified);
  i.links := NtoLE(node.Links);
end;

function TFileDesc.setPortAttr(attr: Integer; value: Cardinal): Cardinal;
begin
  case attr of
    0: begin i.eof := NtoLE(value); portSizeKnown := True end;
    1: i.pro := NtoLE(value);
    2: i.ctime := NtoLE(value);
    3: i.wtime := NtoLE(value);
    4,5: Exit(K_ok);
  else Exit(K_bad_parm) end;
  Inc(attrRevision);
  Result := K_ok;
end;

function TFileDesc.getSize: Cardinal;
begin Result := LEtoN(i.eof) end;

function TFileDesc.getattr(attr: Integer; out value: Cardinal): Cardinal;
begin
  case attr of
    0: value := Size;
    1: value := LEtoN(i.pro);
    2: value := LEtoN(i.ctime);
    3: value := LEtoN(i.wtime);
    4: value := LEtoN(i.links);
    5: value := LEtoN(i.mode);
    6: value := number;
  else Exit(K_bad_parm) end;
  Result := K_ok;
end;

procedure TOpenInodes.tie_file(f: TFileDesc);
begin
  if Flist=nil then begin
    f.fwd := f;
    f.bck := f;
  end else begin
    f.bck := Flist.bck;
    f.fwd := Flist;
    f.bck.fwd := f;
    f.fwd.bck := f;
  end;
  Flist := f;
end;

procedure TOpenInodes.untie_file(f: TFileDesc);
begin
  if f.fwd=f then Flist := nil
  else begin
    if Flist=f then Flist := f.fwd;
    f.fwd.bck := f.bck;
    f.bck.fwd := f.fwd;
  end;
  f.Free;
end;

destructor TOpenInodes.Destroy;
begin
  while Flist<>nil do untie_file(Flist);
  inherited Destroy;
end;

function TOpenInodes.empty: Boolean;
begin Result := Flist=nil end;

function TOpenInodes.find(number: Cardinal): TFileDesc;
begin
  Result := Flist;
  if Result=nil then Exit;
  repeat
    if (Result.number=number) and not Result.discarded then Exit;
    Result := Result.fwd;
  until Result=Flist;
  Result := nil;
end;

function TOpenInodes.open(number,generation: Cardinal; const node: TInode;
                          writer: Boolean; out f: TFileDesc): Cardinal;
var current: TFileDesc;
begin
  f := nil;
  current := find(number);
  if current=nil then begin
    if LEtoN(node.gen)<>generation then Exit(K_no_entry);
    current := TFileDesc.Create;
    current.number := number;
    current.i := node;
    tie_file(current);
  end else begin
    if LEtoN(current.i.gen)<>generation then Exit(K_no_entry);
    if writer and current.writer then Exit(K_busy);
    if current.opens=High(Cardinal) then Exit(K_not_enough);
  end;
  Inc(current.opens);
  if writer then current.writer := True;
  f := current;
  Result := K_ok;
end;

procedure TOpenInodes.close(f: TFileDesc; writer: Boolean);
begin
  if writer then f.writer := False;
  Dec(f.opens);
  if f.opens=0 then untie_file(f);
end;

procedure TOpenInodes.update_page(first: Cardinal; const data: array of Byte);
var f: TFileDesc; offset: SizeInt;
begin
  f := Flist;
  if f=nil then Exit;
  repeat
    if not f.discarded and (f.number>=first) and (f.number-first<Length(data) div SizeOf(TInode)) then begin
      offset := (f.number-first)*SizeOf(TInode);
      Move(data[offset],f.i,SizeOf(TInode));
    end;
    f := f.fwd;
  until f=Flist;
end;
end.

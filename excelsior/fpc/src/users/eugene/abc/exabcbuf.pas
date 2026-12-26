unit ExAbcBuf;
{$mode objfpc}{$H+}
interface
uses ExAbcDefs;

type
  TShowProc = function(const S: RawByteString): Boolean;
  TBuffer = class
  private type
    PNode = ^TNode;
    TNode = record
      Text: string[79];
      Left,Right: PNode;
    end;
  private
    Root: PNode;
  public
    destructor Destroy; override;
    function PutString(const S: RawByteString): Integer;
    function GetString(var S: RawByteString): Integer;
    procedure ShowBuffer(Show: TShowProc);
  end;

implementation
uses SysUtils, Math;

function TBuffer.PutString(const S: RawByteString): Integer;
var Link: ^PNode;
    Node: PNode;
    Key: RawByteString;
    I: Integer;
begin
  I := Pos(#0,S);
  if I = 0 then I := Length(S)+1;
  Key := Copy(S,1,Min(I-1,79));
  if Key = '' then Exit(0);
  Link := @Root;
  while Link^ <> nil do
  begin
    if Link^^.Text = Key then Exit(1);
    if Link^^.Text > Key then Link := @Link^^.Left else Link := @Link^^.Right;
  end;
  try
    New(Node);
  except
    on EOutOfMemory do Exit(NoMemory);
  end;
  if Node = nil then Exit(NoMemory);
  Node^.Left := nil;
  Node^.Right := nil;
  Node^.Text := Key;
  Link^ := Node;
  Result := 1;
end;

function TBuffer.GetString(var S: RawByteString): Integer;
var Link: ^PNode;
    Node: PNode;
begin
  if Root = nil then Exit(EmptyBuf);
  Link := @Root;
  while Link^^.Left <> nil do Link := @Link^^.Left;
  Node := Link^;
  S := Node^.Text;
  Link^ := Node^.Right;
  Dispose(Node);
  Result := 1;
end;

procedure TBuffer.ShowBuffer(Show: TShowProc);
  function Visit(Node: PNode): Boolean;
  begin
    Result := (Node <> nil) and (Visit(Node^.Left) or Show(Node^.Text) or Visit(Node^.Right));
  end;
begin
  Visit(Root);
end;

destructor TBuffer.Destroy;
var S: RawByteString;
begin
  while Root <> nil do GetString(S);
  inherited;
end;
end.

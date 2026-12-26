unit ExExMem;
{$mode objfpc}{$modeswitch nestedprocvars}{$H+}{$B-}
interface
uses ExExTex;

type
  TEditorWords = array of Cardinal;
  TRefresh = procedure;
  TLocalRefresh = procedure is nested;
  TEditorMemory = class
  private
    Lines: TExLines;
    Attr: array of Cardinal;
    FCur,FirstLine,FirstCol,EndLine,EndCol: Integer;
    function LastLine: Integer;
    procedure Resize(N: Integer);
  public
    const MaxLine = 64*256-1;
    constructor Create;
    procedure Jump(N: Integer);
    function Size: Integer;
    function Get: RawByteString;
    function Adr: PAnsiChar;
    procedure Put(const S: RawByteString);
    function App(const S: RawByteString): Boolean;
    procedure Sat(Value: Cardinal);
    function Gat: Cardinal;
    procedure Insert(N: Integer);
    procedure Delete(N,After: Integer; Refresh: TRefresh);
    procedure DeleteLocal(N,After: Integer; Refresh: TLocalRefresh);
    procedure FindFrame(L0,C0,L1,C1: Integer);
    function Find(var L,C: Integer; Rect: Boolean; const Pattern: RawByteString): Boolean;
    procedure Form(Par,L0,C0: Integer; var L1,C1: Integer);
    class procedure Alloc(var Buffer: TEditorWords; Words: Integer); static;
    property Cur: Integer read FCur;
    property Last: Integer read LastLine;
  end;

implementation
uses SysUtils, Math;

constructor TEditorMemory.Create;
begin
  inherited Create;
  FirstLine := -1;
end;

function TEditorMemory.LastLine: Integer;
begin Result := High(Lines) end;

procedure TEditorMemory.Resize(N: Integer);
begin
  if (N<0) or (N>MaxLine+1) then raise ERangeError.Create('Too many editor lines');
  SetLength(Lines,N);
  SetLength(Attr,N);
end;

procedure TEditorMemory.Jump(N: Integer);
begin FCur := EnsureRange(N,0,MaxLine) end;

function TEditorMemory.Get: RawByteString;
begin
  if Cur>Last then Exit('');
  Result := Lines[Cur];
end;

function TEditorMemory.Size: Integer;
begin Result := Length(Get) end;

function TEditorMemory.Adr: PAnsiChar;
begin
  if Size=0 then Exit(PAnsiChar(''));
  UniqueString(Lines[Cur]);
  Result := PAnsiChar(Lines[Cur]);
end;

procedure TEditorMemory.Put(const S: RawByteString);
var N: Integer;
begin
  if Cur>Last then
  begin
    if S='' then Exit;
    Resize(Cur+1);
  end;
  Lines[Cur] := Copy(S,1,255);
  if (Cur=Last) and (S='') then
  begin
    N := Last;
    while (N>=0) and (Lines[N]='') and (Attr[N]=0) do Dec(N);
    Resize(N+1);
  end;
end;

function TEditorMemory.App(const S: RawByteString): Boolean;
begin
  if Last=MaxLine then Exit(True);
  Resize(Last+2);
  FCur := Last;
  Lines[Cur] := Copy(S,1,255);
  Result := False;
end;

procedure TEditorMemory.Sat(Value: Cardinal);
begin
  if Cur<=Last then Attr[Cur] := Attr[Cur] or (Value and $FFFFFF);
end;

function TEditorMemory.Gat: Cardinal;
begin
  if Cur>Last then Exit(0);
  Result := Attr[Cur];
end;

procedure TEditorMemory.Insert(N: Integer);
var I: Integer;
begin
  if (Cur>Last) or (N<=0) then Exit;
  if N>MaxLine-Last then raise ERangeError.Create('Too many editor lines');
  Resize(Last+1+N);
  for I := Last downto Cur+N do
  begin
    Lines[I] := Lines[I-N];
    Attr[I] := Attr[I-N];
  end;
  for I := Cur to Cur+N-1 do begin Lines[I] := ''; Attr[I] := 0 end;
end;

procedure TEditorMemory.Delete(N,After: Integer; Refresh: TRefresh);
  procedure Notify;
  begin Refresh() end;
begin
  if Assigned(Refresh) then DeleteLocal(N,After,@Notify)
  else DeleteLocal(N,After,nil);
end;

procedure TEditorMemory.DeleteLocal(N,After: Integer; Refresh: TLocalRefresh);
var I,Start: Integer;
begin
  Start := Cur;
  if Start>Last then
  begin
    if (After>0) and Assigned(Refresh) then Refresh;
    Exit;
  end;
  N := EnsureRange(N,0,Last-Start+1);
  for I := Start to Last-N do
  begin
    Lines[I] := Lines[I+N];
    Attr[I] := Attr[I+N];
    if (I-Start=After) and Assigned(Refresh) then Refresh;
  end;
  Resize(Last+1-N);
  if (Last-Start<After) and Assigned(Refresh) then Refresh;
end;

procedure TEditorMemory.FindFrame(L0,C0,L1,C1: Integer);
begin
  FirstLine := L0; FirstCol := C0;
  EndLine := L1; EndCol := C1;
end;

function TEditorMemory.Find(var L,C: Integer; Rect: Boolean; const Pattern: RawByteString): Boolean;
var I,Column,P: Integer;
begin
  if (FirstLine<0) or (Pattern='') then Exit(False);
  Column := Max(0,C);
  if L<FirstLine then Column := FirstCol;
  for I := Max(FirstLine,L) to Min(EndLine,Last) do
  begin
    if Column<Length(Lines[I]) then
    begin
      P := Pos(Pattern,Lines[I],Max(0,Column)+1)-1;
      if (P>=0) and ((not Rect and (I<EndLine)) or (P<=EndCol)) then
      begin L := I; C := P; Exit(True) end;
    end;
    if Rect then Column := FirstCol else Column := 0;
  end;
  Result := False;
end;

procedure TEditorMemory.Form(Par,L0,C0: Integer; var L1,C1: Integer);
var Updated: TExLines;
    OldEnd,NewEnd,Column: Integer;
begin
  Updated := Copy(Lines);
  OldEnd := L1;
  NewEnd := L1;
  Column := C1;
  ExExTex.Form(Updated,Par,L0,C0,NewEnd,Column);
  if High(Updated)>MaxLine then raise ERangeError.Create('Too many editor lines');
  Jump(L0);
  if NewEnd>OldEnd then Insert(NewEnd-OldEnd)
  else Delete(OldEnd-NewEnd,0,nil);
  Lines := Updated;
  L1 := NewEnd;
  C1 := Column;
end;

class procedure TEditorMemory.Alloc(var Buffer: TEditorWords; Words: Integer);
begin
  if Words>0 then SetLength(Buffer,Words)
  else if (Words<0) and (Length(Buffer)=-Int64(Words)) then Buffer := nil
  else raise ERangeError.Create('Invalid editor allocation');
end;
end.

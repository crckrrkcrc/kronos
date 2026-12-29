{ Shared ModelIO bindings. The arena and disk handles stay with the task.
  Selection, graph traversal and mutations are driven by the caller. }
const
  Board = 1;

procedure Text(S: PAnsiChar);
begin
  Api.Write(Api.Context,S,-1)
end;

function Equal(A,B: PAnsiChar): Boolean;
begin
  while (A^<>#0) and (A^=B^) do begin Inc(A); Inc(B) end;
  Result:=A^=B^
end;

function OpenBoard(Usage: PAnsiChar; Interactive: Boolean): Boolean;
var Name: PAnsiChar; N: Integer;
begin
  if (Api.Argc=1) and Equal(Api.Argv[0],'-h') then begin
    Text('usage: ');
    if Api.GetEnv(Api.Context,'NAME',Name,N) then Text(Name);
    Text(Usage);
    Exit(False)
  end;
  if (Api.WordCount=0) or (Api.Words[0]^=#0) then begin
    Api.CopyOp(Api.Context,cmStop,1,nil);
    Exit(False)
  end;
  Api.FileOp(Api.Context,moOpen,Ord(Interactive),Api.Words[0]);
  Result:=True
end;

function Next(Owner: Integer; var Index: Integer; out Node: TModelNode): Boolean;
begin
  Node.No:=Index;
  Index:=Api.FileOp(Api.Context,moNext,Owner,@Node);
  Result:=Node.Id<>0
end;

{$ifdef ModelEditor}
  procedure PrintName(const Name: TModelName);
  var Request: TCopyRequest;
  begin
    Request.Source:=@Name;
    Api.CopyOp(Api.Context,cmDecode,0,@Request);
    Text(Request.Target)
  end;

  function Key: AnsiChar;
  var Code: Integer;
  begin
    Api.CopyOp(Api.Context,cmFlush,0,nil);
    Code:=Api.CopyOp(Api.Context,cmReadKey,1,nil);
    if Code<0 then Api.Fail(Api.Context,'Edit.ReadString (defErrors 163)',nil);
    Result:=AnsiChar(Code)
  end;

  procedure ReadLine(Prompt: PAnsiChar; Dest: PAnsiChar; Capacity: Integer);
  var Line: array[0..320] of AnsiChar;
      N,I: Integer;
      C: AnsiChar;
      Request: TCopyRequest;
  begin
    Text(Prompt);
    N:=0;
    repeat
      C:=Key;
      case C of
        #10,#13,#30: Break;
        #8,#127: if N>0 then begin
          Dec(N);
          while (N>0) and (Ord(Line[N]) and $C0=$80) do Dec(N)
        end;
        #21: N:=0;
      else
        if N=High(Line) then Api.Fail(Api.Context,'Edit.ReadString (defErrors 131)',nil);
        Line[N]:=C;
        Inc(N)
      end
    until False;
    Line[N]:=#0;
    Request.Source:=@Line;
    Api.CopyOp(Api.Context,cmEncode,0,@Request);
    I:=0;
    while Request.Target[I]<>#0 do begin
      if I>=Capacity-1 then Api.Fail(Api.Context,'Edit.ReadString (defErrors 131)',nil);
      Dest[I]:=Request.Target[I];
      Inc(I)
    end;
    Dest[I]:=#0;
    Text(#10)
  end;

  function SelectObject(Prompt,Missing: PAnsiChar; Tag: Integer; out Selected: TModelNode): Boolean;
  var I: Integer;
      Name: TModelName;
      Node: TModelNode;
  begin
    repeat
      ReadLine(Prompt,@Name,16);
      if Name[0]=#0 then Exit(False);
      I:=0;
      Selected.Id:=0;
      while Next(Board,I,Node) do
        if (Node.Tag=Tag) and Equal(@Name,@Node.Name) then Selected:=Node;
      if Selected.Id<>0 then Exit(True);
      Text(Missing);
      PrintName(Name);
      Text(#10)
    until False
  end;

  { An abbreviation is accepted only when its prefix is unique. }
  function Command(A,B,C,D,E,F: PAnsiChar): Integer;
  var Line: array[0..79] of AnsiChar;
      I,J: Integer;
      Cmd: PAnsiChar;
  begin
    ReadLine('>',@Line,SizeOf(Line));
    Result:=-1;
    for I:=0 to 5 do begin
      case I of
        0: Cmd:=A; 1: Cmd:=B; 2: Cmd:=C; 3: Cmd:=D; 4: Cmd:=E; 5: Cmd:=F
      end;
      if Cmd=nil then Continue;
      J:=0;
      while (Line[J]<>#0) and (Line[J]=Cmd[J]) do Inc(J);
      if Line[J]<>#0 then Continue;
      if Result>=0 then Exit(-1);
      Result:=I
    end
  end;
{$endif}

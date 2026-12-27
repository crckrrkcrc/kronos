unit UsrVmStat;
{$mode objfpc}{$H+}{$B-}{$J-}
interface
implementation
uses ExArmApi, ExArmFile, UsrFileIO;

const
  {$I rpimcode.inc}

{ Both vmcpu versions count instructions in the same Code.d layout. }
procedure ArmMain(const Api: TArmApi); cdecl; public name 'ArmMain';
var Node: TArmNode;
    Counts: array[Byte] of Cardinal;
    I,N: Integer;
    Req: TArmFileRequest;

  procedure Scan(Name: PAnsiChar);
  var Data: array[0..4095] of Cardinal;
      Size,First,Last,Pos,Op,Width: Integer;

    function Header(Index: Integer): Integer;
    begin
      if Data[Index]>Cardinal(Size shr 2) then Api.Fail(Api.Context,'Bad header: ',Name);
      Result:=Data[Index]
    end;

  begin
    Size:=FileSize(Api,Name);
    if Size>SizeOf(Data) then Api.Fail(Api.Context,'Too long: ',Name);
    if Size<64 then Api.Fail(Api.Context,'Short header: ',Name);
    ReadAt(Api,Name,0,@Data,Size);
    First:=16+Header(3);
    Last:=First+Header(4);
    Inc(First,Header(9));
    if (First>Last) or (Last>Size shr 2) then Api.Fail(Api.Context,'Bad code span: ',Name);
    Pos:=First*4;
    while Pos<Last*4 do begin
      Op:=PByte(@Data)[Pos];
      Width:=1+OperandSize[Op];
      if Width>Last*4-Pos then NameError(Api,'Incomplete opcode: ',Name,Pos-First*4);
      Inc(Counts[Op]);
      Inc(Pos,Width)
    end
  end;

begin
  if (Api.WordCount=0) or Api.HasFlag(Api.Context,'-','h') then begin
    Api.Write(Api.Context,'vmstat <file pattern>    Count Kronos instructions in matching code files.'#10,-1);
    Exit
  end;
  Req.Path:=Api.Words[0]; Req.Buffer:=nil; Req.Count:=0;
  for I:=0 to 255 do Counts[I]:=0;
  N:=Api.OpenDir(Api.Context,'.',True,False,True,False);
  for I:=0 to N-1 do begin
    Api.ReadDir(Api.Context,I,False,Node);
    if (Node.Name[0]<>#0) and (Node.Name[0]<>'.') and
       (Api.FileOp(Api.Context,afMatch,I,@Req)<>0) then Scan(Node.Name)
  end;
  for I:=0 to 255 do if Counts[I]<>0 then begin
    Api.Write(Api.Context,@Mnemonic[I][1],Length(Mnemonic[I]));
    Api.Write(Api.Context,' ',1);
    Number(Api,Counts[I],4);
    Api.Write(Api.Context,#10,1)
  end
end;
end.

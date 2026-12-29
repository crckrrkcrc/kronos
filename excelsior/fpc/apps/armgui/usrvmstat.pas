program UsrVmStat;
{$mode objfpc}{$H+}{$B-}{$J-}
uses ExArmFile, UsrFileIO, StdIO, tskArgs, BIO, osFiles;

const
  {$I rpimcode.inc}

{ Both vmcpu versions count instructions in the same Code.d layout. }
procedure Run;
var Node: osFiles.TNode;
    Counts: array[Byte] of Cardinal;
    I,N: Integer;
    Req: TArmFileRequest;

  procedure Scan(Name: PAnsiChar);
  var Data: array[0..4095] of Cardinal;
      Size,First,Last,Pos,Op,Width: Integer;

    function Header(Index: Integer): Integer;
    begin
      if Data[Index]>Cardinal(Size shr 2) then StdIO.Fail('Bad header: ',Name);
      Result:=Data[Index]
    end;

  begin
    Size:=FileSize(Name);
    if Size>SizeOf(Data) then StdIO.Fail('Too long: ',Name);
    if Size<64 then StdIO.Fail('Short header: ',Name);
    ReadAt(Name,0,@Data,Size);
    First:=16+Header(3);
    Last:=First+Header(4);
    Inc(First,Header(9));
    if (First>Last) or (Last>Size shr 2) then StdIO.Fail('Bad code span: ',Name);
    Pos:=First*4;
    while Pos<Last*4 do begin
      Op:=PByte(@Data)[Pos];
      Width:=1+OperandSize[Op];
      if Width>Last*4-Pos then NameError('Incomplete opcode: ',Name,Pos-First*4);
      Inc(Counts[Op]);
      Inc(Pos,Width)
    end
  end;

begin
  if (tskArgs.WordCount=0) or tskArgs.HasFlag('-','h') then begin
    StdIO.WriteString('vmstat <file pattern>    Count Kronos instructions in matching code files.'#10,-1);
    Exit
  end;
  Req.Path:=tskArgs.WordAt(0); Req.Buffer:=nil; Req.Count:=0;
  for I:=0 to 255 do Counts[I]:=0;
  N:=osFiles.OpenDir('.',False);
  for I:=0 to N-1 do begin
    osFiles.ReadDir(I,False,Node);
    if osFiles.Visible(Node,True,False,True) and (Node.Name[0]<>#0) and (Node.Name[0]<>'.') and
       (BIO.FileOp(afMatch,I,@Req)<>0) then Scan(Node.Name)
  end;
  for I:=0 to 255 do if Counts[I]<>0 then begin
    StdIO.WriteString(@Mnemonic[I][1],Length(Mnemonic[I]));
    StdIO.WriteString(' ',1);
    Number(Counts[I],4);
    StdIO.WriteString(#10,1)
  end
end;

begin
  Run
end.

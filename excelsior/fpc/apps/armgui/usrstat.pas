program UsrStat;
{$mode objfpc}{$H+}{$B-}
uses ExArmFile, UsrFileIO, StdIO, tskArgs, BIO;

procedure Run;
var Usage: TArmVolume;
    Req: TArmFileRequest;

  procedure Show(LabelText: PAnsiChar; Total,Available: Cardinal);
  begin
    StdIO.WriteString(LabelText,-1);
    Number(Total);
    StdIO.WriteString(', used/free ',-1);
    Number(Total-Available);
    StdIO.WriteString('/',1);
    Number(Available);
    StdIO.WriteString(#10,1)
  end;

begin
  if tskArgs.HasFlag('-','h') or (tskArgs.WordCount>1) then begin
    StdIO.WriteString('usage: stat.pas [mounted directory]'#10,-1);
    Exit
  end;
  if tskArgs.WordCount=0 then Req.Path:='.' else Req.Path:=tskArgs.WordAt(0);
  Req.Buffer:=@Usage; Req.Count:=SizeOf(Usage);
  BIO.FileOp(afUsage,0,@Req);
  Show('Max # of blocks: ',Usage.Blocks,Usage.FreeBlocks);
  Show('Max # of files:  ',Usage.Files,Usage.FreeFiles)
end;

begin
  Run
end.

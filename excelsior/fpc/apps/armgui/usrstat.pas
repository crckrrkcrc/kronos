unit UsrStat;
{$mode objfpc}{$H+}{$B-}
interface
implementation
uses ExArmApi, ExArmFile, UsrFileIO;

procedure ArmMain(const Api: TArmApi); cdecl; public name 'ArmMain';
var Usage: TArmVolume;
    Req: TArmFileRequest;

  procedure Show(LabelText: PAnsiChar; Total,Available: Cardinal);
  begin
    Api.Write(Api.Context,LabelText,-1);
    Number(Api,Total);
    Api.Write(Api.Context,', used/free ',-1);
    Number(Api,Total-Available);
    Api.Write(Api.Context,'/',1);
    Number(Api,Available);
    Api.Write(Api.Context,#10,1)
  end;

begin
  if Api.HasFlag(Api.Context,'-','h') or (Api.WordCount>1) then begin
    Api.Write(Api.Context,'usage: stat.pas [mounted directory]'#10,-1);
    Exit
  end;
  if Api.WordCount=0 then Req.Path:='.' else Req.Path:=Api.Words[0];
  Req.Buffer:=@Usage; Req.Count:=SizeOf(Usage);
  Api.FileOp(Api.Context,afUsage,0,@Req);
  Show('Max # of blocks: ',Usage.Blocks,Usage.FreeBlocks);
  Show('Max # of files:  ',Usage.Files,Usage.FreeFiles)
end;
end.

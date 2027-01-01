{$mode objfpc}{$H+}{$B-}{$J-}
uses ExArmCopy, UsrFileIO, StdIO, tskArgs, BIO;

procedure Run;
{$I usrtextio.inc}
{$I usrxdimage.inc}
var
  I: Integer;
  Page: TPage;

  procedure Show(Name: PAnsiChar; Size: Integer; Protected: Boolean);
  var J: Integer;
  begin
    Print(Name);
    for J:=Span(Name) to 15 do Print(' ');
    Print('-1 -1 -1  -1  512   0 '); Number(Size div 512,6);
    Print(' -1   -1  { hrd ');
    if Protected then Print('wpro ');
    Print('}'+{$ifdef DSU_293}'  '{$else}#10{$endif})
  end;

  procedure List;
  var Name,Path: TName;
      Code: Integer;
  begin
    Print({$ifndef DSU_293}#10+{$endif}'DISK          cyls hd min max  ss  rs   secs rt prec'{$ifndef DSU_293}+#10{$endif});
    Check(Service(cmStart,'/dev/*'),'/dev');
    repeat
      Code:=Service(cmAdvance);
      if Code<>1 then Break;
      while Service(cmNext)=1 do begin
        Save(Name,Req.Name); Save(Path,Req.Source);
        if Service(cmReadDevice,@Path,1)=copyMissing then Continue;
        Show(@Name,Req.Size,True);
        Service(cmClose)
      end
    until False;
    Check(Code,'/dev')
  end;

begin
  if Flag('h') or ((tskArgs.WordCount=0) and not Flag('l')) then begin
    Print('  "dsu"  device setup utility program (c) KRONOS'#10#10+
          'usage:'#10'   dsu [name] [-hltv]'#10+
          '  -l   device   list'#10'  -v   verify   disk'#10'  -t   fs statistics'#10);
    Exit
  end;
  if Flag('f') or Flag('F') or Flag('m') or Flag('p') or Flag('c') then
    Error('device control unavailable for images');
  if Flag('l') and (tskArgs.WordCount=0) then begin List; Exit end;
  OpenDisk(WordAt(0),False);
  if Flag('v') then begin
    Print('verifying "'); Print(@DiskPath); Print('"'#10);
    for I:=0 to (Bytes+XDPage-1) div XDPage-1 do ReadPage(I,Page);
    Print('verifying completed'#10)
  end else if Flag('t') then begin
    Geometry;
    Print('blocks: '); Number(Blocks); Print(', files: '); Number(Inodes); Print(#10)
  end else Show(WordAt(0),Bytes,Device);
  Service(cmClose)
end;

begin
  Run
end.

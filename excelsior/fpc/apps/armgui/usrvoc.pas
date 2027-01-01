program UsrVoc;
{$mode objfpc}{$H+}{$B-}{$J-}
uses ExArmFile, ExArmArchive, ExArmCopy, ExArmLegacy, ExArmClock,
     ExArmGrammar, UsrFileIO, StdIO, tskArgs, BIO, osKernel;

{ The Excelsior import of voc.m rebuilds tmp.abc from named dicFile
  snapshots. Existing output belongs to the user and must be preserved. }
const Path='tmp.abc';
type
  TLine=array[0..255] of AnsiChar;
  TNode=record
    Left,Right,KeyAt,KeyWords,TextAt,TextWords,Stamp: LongInt;
  end;
  TSlot=record
    Source,Stamp,Offset: Integer;
  end;

{$I ../../platform/exrpidictbudget.inc}

procedure Run;
var Map: array[0..27299] of TSlot;
    SourceTimes: array[0..27299] of Integer;
    Count,Found,Index,Original,AddedTotal: Integer;
    Item,Removed: TArmEntry;
    RemovedTime: Integer;
    R: TCopyRequest;
    Dirty: Boolean;
    {$I usrlegacy.inc}
    {$I usrabcwords.inc}
    {$I usrabcwrite.inc}
    {$I usrabcindex.inc}

  function Show(const Entry: TArmEntry; Stamp: Integer): Boolean;
  begin
    Decoded(@Entry.Key); Print(#10'  ');
    Decoded(@Entry.Value); Print(#10);
    Result:=False
  end;

  {$define VOC}
  {$I usrabcmerge.inc}

begin
  if (tskArgs.WordCount=0) or not tskArgs.HasFlag('-','m') then begin
    Print('usage: voc -m dictionary ...'); Exit
  end;
  R.Source:=Path;
  if BIO.CopyOp(cmStat,0,@R)<>copyMissing then StdIO.Fail('tmp.abc already exists');
  Count:=BIO.FileOp(arOpen,arEmpty,nil);
  Original:=Count;
  AddedTotal:=0; Dirty:=True;
  for Index:=0 to tskArgs.WordCount-1 do Merge(tskArgs.WordAt(Index));
  Save;
  Print('Total vocabulary volume '); Number(AddedTotal); Print(' words')
end;

begin
  Run
end.

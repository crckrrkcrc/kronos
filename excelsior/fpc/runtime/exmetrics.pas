unit ExMetrics;
{$mode objfpc}{$modeswitch advancedrecords}
interface

type
  TDiskStats = record
    CacheWords, SectorsWritten, SectorsRead, CachedReads: Integer;
  end;
  TSystemSnapshot = record
    Version, Timer, Tick, MemTop, Core, Total, Free: Integer;
    Disk: TDiskStats;
    procedure Statistic(out CacheWords, Writes, Reads, Hits: Integer);
  end;

implementation

procedure TSystemSnapshot.Statistic(out CacheWords, Writes, Reads, Hits: Integer);
begin
  CacheWords := Disk.CacheWords;
  Writes := Disk.SectorsWritten;
  Reads := Disk.SectorsRead;
  Hits := Disk.CachedReads;
end;
end.

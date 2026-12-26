program TestFiles;
{$mode objfpc}{$H+}
uses cthreads, SysUtils, ExKernel, ExLoader, ExFiles, ExFileSystem, ExDefErrors, ExXD, ExMetrics;

type
  TTrackedVolume = class(TXDFileSystem)
    destructor Destroy; override;
  end;

var
  K: TExKernel;
  L: TExLoader;
  Expected, Line: string;
  Released, Finished: Integer;
  Gate: TExSignal;

destructor TTrackedVolume.Destroy;
begin
  Inc(Released);
  inherited Destroy;
end;

procedure Check(Ok: Boolean; const Msg: string);
begin
  if not Ok then raise Exception.Create(Msg);
end;

procedure Reader(T: TExTask);
var H, Other, Old: TExHandle;
    Size, N: Integer;
    Buf: array[0..15] of Byte;
    Trace: string;
    Stats: TDiskStats;

  procedure Probe(Pos, Count: Integer);
  var Code: Cardinal;
  begin
    FillChar(Buf,SizeOf(Buf),0);
    Code := T.Files.Read(H,Pos,Buf,2,Count);
    Check((Buf[1] = 0) and (Buf[10] = 0),'buffer overrun');
    Trace := Trace + Format('%d %d %d',[Code,Count,Buf[2]]) + #10;
  end;

begin
  Check(T.Files.OpenCount = 0,'inherited descriptor');
  Check(T.Files.Open('/LoadCount.m',H) = K_ok,'open');
  Check(T.Files.Size(H,Size) = K_ok,'size');
  if T.Arg = 3 then Gate.Wait;
  T.Kernel.Delay(0);
  if T.Arg = 1 then raise Exception.Create('abort with open file');
  Check(Released = 0,'volume released while in use');
  Trace := '';
  Probe(0,8);
  Stats := T.Files.DiskStats;
  Check((Stats.CacheWords = 16384) and (Stats.SectorsRead > 0) and
        (Stats.SectorsWritten = 0),'read-only disk counters');
  N := 8;
  Check((T.Files.Read(H,0,Buf,2,N) = K_ok) and (N = 8),'repeat read');
  { Pinned inode needs no disk reads. Only the block map and data are read from cache. }
  Check((T.Files.DiskStats.CachedReads >= Stats.CachedReads+2) and
        (T.Files.DiskStats.SectorsRead = Stats.SectorsRead),'cached read counters');
  Probe(Size-2,8); Probe(Size,8);
  Probe(Size+1,8); Probe(Size+1,0); Probe(-1,8); Probe(0,-1);
  Check(Trace = Expected,'VM mismatch ' + Trace);
  N := 2;
  Check(T.Files.Read(H,0,Buf,15,N) = K_bad_parm,'short buffer');
  Check(T.Files.Read(H,0,Buf,-1,N) = K_bad_parm,'negative offset');
  Check(T.Files.Open('/broken',Other) = K_ok,'open damaged file');
  N := 8;
  Check((T.Files.Read(Other,4094,Buf,0,N) = K_bad_fsys) and (N = 2),'partial error');
  Old := H;
  Check(T.Files.Close(H) = K_ok,'close');
  Check(T.Files.Close(H) = K_bad_desc,'double close');
  Check(T.Files.Open('/large',H) = K_ok,'open long file');
  Check(T.Files.Size(Old,Size) = K_bad_desc,'reused closed handle');
  Check(T.Files.Close(Other) = K_ok,'close second');
  Check(T.Files.Read(Other,0,Buf,0,N) = K_bad_desc,'stale handle');
  N := High(Integer);
  Check((T.Files.Read(H,4194302,Buf,1,N) = K_ok) and (N = 5)
    and (Buf[1] = 254) and (Buf[2] = 255) and (Buf[3] = Ord('e'))
    and (Buf[5] = Ord('d')),'second index');
  Check(T.Files.OpenCount = 1,'descriptor count');
  Inc(Finished);
end;

procedure TestCache;
var V: TXDVolume;
    Id: Cardinal;
    Buf: array[0..7] of Byte;
    N: Integer;
    Before: QWord;
begin
  V := TXDVolume.Create(ParamStr(1));
  try
    Id := V.Find('/large').Number;
    V.ReadRange(Id,4093,Buf,0,8,N);
    Before := V.CacheHits;
    V.ReadRange(Id,4093,Buf,0,8,N);
    Check((N = 8) and (Buf[2] = 255) and (Buf[3] = 0) and
          (V.CacheHits > Before),'cached cross-block read');
  finally
    V.Free;
  end;
end;

begin
  Expected := '';
  while not EOF do
  begin
    ReadLn(Line);
    Expected := Expected + Line + #10;
  end;
  TestCache;
  K := TExKernel.Create;
  try
    Gate := K.NewSignal;
    L := TExLoader.Create;
    try
      L.RegisterModule('read',[],0,nil,nil,@Reader);
      L.Volume := TTrackedVolume.Create(ParamStr(1));
      L.Start(K,'read',1);
      L.Start(K,'read',2);
      L.Volume := TTrackedVolume.Create(ParamStr(1));
      L.Start(K,'read',3);
    finally
      L.Free;
    end;
    try
      K.Run;
      Check(False,'missing exception');
    except
      on E: EProcessFailed do Check(Pos('abort with open file',E.Message)>0,E.Message);
    end;
    Check(K.Step,'second reader');
    Check((Finished = 1) and (Released = 1) and (K.LiveCount = 1),'reader cleanup');
  finally
    K.Free;
  end;
  Check(Released = 2,'volume leaked on shutdown');
  WriteLn('Files: 7 VM probes, cache, descriptors and task cleanup OK');
end.

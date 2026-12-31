program UsrCsh;
{$mode objfpc}{$H+}{$B-}{$J-}
uses ExArmCopy, UsrFileIO, StdIO, BIO;

{ users/int/csh.m, adapted by archive_sources.py. A set contains Width
  fully associative entries. A write miss allocates a line without a read. }
procedure Run;
const
  Trace='ADR.ST';
  PageBytes=4096;
  FirstPage=600;
type
  TLine=record Address,Time: Integer end;
var Request: TCopyRequest;
    Cache: array[0..127] of TLine;
    Page: array[0..1023] of Cardinal;
    Width,Depth,Writes,Reads,Misses,Pages,Count,I: Integer;

  procedure Access(Address: Cardinal);
  var Slot,J,Oldest: Integer;
      Writing: Boolean;
  begin
    Writing:=(Address and $80000000)<>0;
    Address:=Address and $7FFFFFFF;
    if Writing then Inc(Writes) else Inc(Reads);
    Slot:=Integer(Address and Cardinal(Depth-1))*Width;
    Oldest:=Slot;
    for J:=Slot to Slot+Width-1 do begin
      if Cache[J].Address=LongInt(Address) then begin
        Cache[J].Time:=Writes+Reads;
        Exit
      end;
      if Cache[J].Time<Cache[Oldest].Time then Oldest:=J
    end;
    Cache[Oldest].Address:=Address;
    Cache[Oldest].Time:=Writes+Reads;
    if not Writing then Inc(Misses)
  end;

begin
  Request.Source:=Trace;
  if BIO.CopyOp(cmStat,0,@Request)<>0 then begin StdIO.WriteString('Missing ADR.ST'); Exit end;
  if Request.Size<FirstPage*PageBytes+4 then begin StdIO.WriteString('Short ADR.ST'); Exit end;
  Width:=4; Depth:=32;
  while Width<=32 do begin

    for I:=0 to High(Cache) do begin Cache[I].Address:=-1; Cache[I].Time:=-1 end;
    Writes:=0; Reads:=0; Misses:=0;
    Pages:=FirstPage;
    while Pages<=((Request.Size-4) div PageBytes) do begin
      Count:=Request.Size-Pages*PageBytes;
      if Count>PageBytes then Count:=PageBytes;
      UsrFileIO.ReadAt(Trace,Pages*PageBytes,@Page,Count);
      for I:=0 to Count div 4-1 do Access(Page[I]);
      Inc(Pages)
    end;
    StdIO.WriteString('width='); Number(Width,2);
    StdIO.WriteString(' depth='); Number(Depth,3);
    StdIO.WriteString(' wr='); Number(Writes,6);
    StdIO.WriteString(' rd='); Number(Reads,6);
    StdIO.WriteString(' mem='); Number(Misses,6);
    StdIO.WriteString(#10);
    Width:=Width*2; Depth:=Depth shr 1
  end
end;

begin
  Run
end.

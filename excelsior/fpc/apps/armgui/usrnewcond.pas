program UsrNewCond;
{$mode objfpc}{$H+}{$B-}{$J-}
uses ExArmCopy, StdIO, tskArgs, BIO, UsrFileIO;

{$I usrpcbfile.inc}

procedure Run;
{$I usrpcbmodel.inc}
var Path: TBoardPath;
    A,I,J,N,Last: Integer;
begin
  if tskArgs.WordCount=0 then Exit;
  PathOf(tskArgs.WordAt(0),'.mdl',Path);
  Nodes:=0; UsedWords:=0;
  LoadModel(@Path,21);
  { v21 stores the segment count once. Expand each conductor in fresh
    space before compacting empty slots, even for an empty conductor. }
  for I:=0 to Nodes-1 do
    if ModelTag(I)=TrackTag then begin
      A:=Obj[I]; N:=W[A+1];
      Last:=ReserveWords(3+3*N);
      W[Last]:=W[A]; W[Last+1]:=N; W[Last+2]:=N;
      for J:=0 to N*3-1 do W[Last+3+J]:=W[A+2+J];
      Obj[I]:=Last
    end;
  WriteModel(@Path,False)
end;

begin
  Run
end.

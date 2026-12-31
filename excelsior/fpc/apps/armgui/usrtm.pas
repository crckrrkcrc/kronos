program UsrTM;
{$mode objfpc}{$H+}{$B-}{$J-}{$codepage utf8}
uses ExArmCopy, StdIO, tskArgs, BIO, UsrFileIO;

{$I usrpcbfile.inc}

{ cdsEmul.m, with the five statically linked models from ped_jobs.inc.
  The adapted models all have one picosecond delay. The original queue
  inserts equal-time events at its head, so two alternating LIFO batches
  preserve the ordering without scanning the pending list. }
procedure Run;
{$define PED_CDS}
{$I usrpcbmodel.inc}
const
  MaxEvents=2000;
type
  TEvent=record
    Signal: Integer;
    State: Boolean
  end;
var Path: TBoardPath;
    Events: array[0..MaxEvents-1] of TEvent;
    State: array[0..MaxNodes-1] of Boolean;
    Root,N,K,Chip,Clock,Before,After,ReadAtIndex: Integer;
    POnly: Boolean;

  {$I usrpcbavailable.inc}

  procedure Missing(Prefix: PAnsiChar; Id: Integer);
  begin
    Text(Prefix); Field(NodeName(Id)); Text(#10);
    BIO.CopyOp(cmStop,1,nil)
  end;

  function PinAt(ChipId,Index: Integer): Integer;
  var Off: Integer;
  begin
    Off:=ObjectOf(ChipId,ChipTag)+2;
    if (Cardinal(Index)>=Cardinal(W[Off])) or (ListItem(Off,Index)<0) then
      Missing('Missing pin: ',ChipId);
    Result:=ListItem(Off,Index);
    ObjectOf(Result,PinTag)
  end;

  procedure CheckModel(Ch: Integer);
  var Name: PAnsiChar;
      Legs,J,TypeNo: Integer;
  begin
    TypeNo:=W[ObjectOf(Ch,ChipTag)+1];
    if TypeNo<0 then Missing('Missing type for ',Ch);
    ObjectOf(TypeNo,TypeTag);
    if POnly then Exit;
    Name:=NodeName(TypeNo);
    if Matches(Name,'BUF') or Matches(Name,'NOT') then Legs:=2
    else if Matches(Name,'AND') or Matches(Name,'OR') or Matches(Name,'XOR') then Legs:=3
    else begin
      Text('Missing emulation model '); Field(Name);
      Missing(' for ',Ch);
      Exit
    end;
    for J:=0 to Legs-1 do PinAt(Ch,J)
  end;

  procedure Gate(Ch,No: Integer; Value: Boolean);
  var Name: PAnsiChar;
      A,B,Y: Boolean;
      OutIndex,S,At: Integer;
  begin
    Name:=NodeName(W[ObjectOf(Ch,ChipTag)+1]);
    if Matches(Name,'BUF') or Matches(Name,'NOT') then OutIndex:=1 else OutIndex:=2;
    if No>=OutIndex then Exit;
    if No=0 then A:=Value else A:=State[PinAt(Ch,0)];
    if OutIndex=1 then Y:=A xor Matches(Name,'NOT')
    else begin
      if No=1 then B:=Value else B:=State[PinAt(Ch,1)];
      if Matches(Name,'AND') then Y:=A and B
      else if Matches(Name,'OR') then Y:=A or B
      else Y:=A xor B
    end;
    S:=W[Obj[PinAt(Ch,OutIndex)]+2];
    if S=-1 then Exit;
    ObjectOf(S,SignalTag);
    if Matches(NodeName(S),'..free..') then Exit;
    if Before+After>=MaxEvents then begin
      Text('Events table overflow, sorry...'#10); BIO.CopyOp(cmStop,1,nil)
    end;
    At:=After;
    if ReadAtIndex=0 then At:=High(Events)-At;
    Events[At].Signal:=S;
    Events[At].State:=Y;
    Inc(After)
  end;

  procedure VisitSignal(S,Action: Integer; V: Boolean=False);
  var J,P,O,C,No: Integer;
  begin
    O:=ObjectOf(S,SignalTag);
    for J:=0 to W[O+1]-1 do begin
      P:=ListItem(O+1,J);
      if P<0 then Continue;
      C:=ObjectOf(P,PinTag);
      No:=W[C+1]; C:=W[C+3]; ObjectOf(C,ChipTag);
      if (No<0) or (No>=MaxNodes) then Bad;
      case Action of
        0: State[P]:=not Matches(NodeName(S),'GND');
        1: if not POnly and (No=0) then Gate(C,No,State[P]);
        2: if State[P]<>V then begin Gate(C,No,V); State[P]:=V end;
        3: begin
          Field(NodeName(C),5); Text(' '); Number(No+1,2);
          Text(' - '); Number(Ord(State[P])); Text(#10)
        end
      end
    end
  end;

  procedure Signals(Action: Integer);
  var J,S: Integer;
  begin
    for J:=0 to W[Root+1]-1 do begin
      S:=ListItem(Root+1,J);
      if (S>=0) and (ModelTag(S)=SignalTag) then VisitSignal(S,Action)
    end
  end;

begin
  if (tskArgs.WordCount=0) or tskArgs.HasFlag('-','h') then begin Text('tm <model name>'#10); Exit end;
  Nodes:=0; UsedWords:=0;
  PathOf(tskArgs.WordAt(0),'',Path);
  if not Available then Exit;
  LoadModel(@Path,22); Root:=Obj[0];
  POnly:=tskArgs.HasFlag('-','p');
  for N:=0 to W[Root+1]-1 do begin
    Chip:=ListItem(Root+1,N);
    if (Chip>=0) and (ModelTag(Chip)=ChipTag) then CheckModel(Chip)
  end;
  for K:=0 to Nodes-1 do State[K]:=False;
  Signals(0);
  if tskArgs.HasFlag('-','f') then begin
    Signals(3);
    Text('Press any key for continue...'#13);
    BIO.CopyOp(cmFlush,0,nil); BIO.CopyOp(cmReadKey,1,nil); Text(#10)
  end;
  Clock:=0; Before:=0; After:=0; ReadAtIndex:=0;
  Signals(1);
  while After>0 do begin
    ReadAtIndex:=High(Events)-ReadAtIndex;
    Before:=After; After:=0;
    Inc(Clock);
    while Before>0 do begin
      Dec(Before); K:=Before;
      if ReadAtIndex<>0 then K:=High(Events)-Before;
      VisitSignal(Events[K].Signal,2,Events[K].State)
    end
  end;
  if POnly or tskArgs.HasFlag('-','v') then Signals(3);
  K:=0;
  while Clock>=1000000000 do begin Inc(K); Dec(Clock,1000000000) end;
  Text('time '); Number(K); Text(' ms '); Number(Clock); Text(' ps'#10)
end;

begin
  Run
end.

program ls;
{$mode objfpc}{$H+}{$B-}
uses ExArmLs, StdIO, tskArgs, tskEnv, osFiles, osKernel, SysUtils;

type
  TOptions = set of (optAll, optReverse, optLong, optNames, optDirs, optFiles);

function StartsWith(S,Prefix: PAnsiChar): Boolean;
begin
  while Prefix^ <> #0 do
  begin
    if Prefix^ <> S^ then Exit(False);
    Inc(Prefix);
    Inc(S);
  end;
  Result := True;
end;

function UseMx: Boolean;
var I,J: LongInt;
    S: PAnsiChar;
    N: LongInt;
begin
  if tskEnv.GetEnv('NAME',S,N) and
     (((N=5) and StartsWith(S,'ls.mx')) or ((N=9) and StartsWith(S,'oldls.pas'))) then Exit(True);
  { Wildcards, date filters and the additional mx flags use the tree walk. }
  for I := 0 to tskArgs.Argc-1 do
  begin
    S := tskArgs.Arg(I);
    if (S[0] = '-') and (S[1] = '-') and (S[2] = #0) then Break;
    J := 0;
    while S[J] <> #0 do
    begin
      if (S[J] = '*') or (S[J] = '?') or (S[J] = '[') or
         ((S[J] = '/') and (S[J+1] = '/')) then Exit(True);
      if (J > 0) and (S[0] = '-') and (S[1] <> '-') then
        case S[J] of
          'h','t','f','c','i','v','y','n','s': Exit(True);
        end;
      Inc(J);
    end;
    if StartsWith(S,'after=') or StartsWith(S,'before=') then Exit(True);
  end;
  Result := False;
end;

function Parse(out Options: TOptions): LongInt;
var S: PAnsiChar;
    J: LongInt;
    Bad: array[0..1] of AnsiChar;
begin
  Options := [];
  Result := 0;
  while Result < tskArgs.Argc do
  begin
    S := tskArgs.Arg(Result);
    if S[0] <> '-' then Break;
    Inc(Result);
    if (S[1] = '-') and (S[2] = #0) then Break;
    J := 1;
    while S[J] <> #0 do
    begin
      case S[J] of
        '1': ;
        'a': Include(Options,optAll);
        'r': Include(Options,optReverse);
        'l': Include(Options,optLong);
        'u': begin Include(Options,optNames); Include(Options,optLong) end;
        'D': Include(Options,optDirs);
        'F': Include(Options,optFiles);
      else
        Bad[0] := S[J];
        Bad[1] := #0;
        StdIO.Fail('unknown ls option: ',@Bad[0]);
      end;
      Inc(J);
    end;
  end;
  if (optDirs in Options) and (optFiles in Options) then
    StdIO.Fail('ls: -D and -F cannot be combined',nil);
end;

{$I ../../runtime/exarmlsuser.inc}

procedure Show(Path: PAnsiChar; Options: TOptions);
var Total,Count,I,Index,N: LongInt;
    Node: osFiles.TNode;
    Entries: TListArena;
    Order: PEntryOrder;
    Room: PtrUInt;
    E: PListEntry;
begin
  Total := osFiles.OpenDir(Path,optLong in Options);
  Count := 0;
  Room := PtrUInt(@Entries)+SizeOf(Entries);
  Order := PEntryOrder(@Entries);
  for I := 0 to Total-1 do
  begin
    osFiles.ReadDir(I,False,Node);
    if not osFiles.Visible(Node,optAll in Options,optDirs in Options,optFiles in Options) then Continue;
    E := AddEntry(Order,Room,Count,Node.SortKey);
    E^.Mode := Ord(Node.Directory);
    E^.Index := I;
    Inc(Count);
  end;
  if Count>1 then SortEntries(Order,0,Count-1,False,lsSimple);
  N := 0;
  while Path[N] <> #0 do Inc(N);
  StdIO.WriteString(Path,N);
  if (N = 0) or (Path[N-1] <> '/') then StdIO.WriteString('/',1);
  StdIO.WriteString(#10,1);
  for I := 0 to Count-1 do
  begin
    if optReverse in Options then Index := Count-1-I else Index := I;
    osFiles.ReadDir(Order^[Index]^.Index,optNames in Options,Node);
    if optLong in Options then
    begin
      StdIO.WriteString(Node.Rights,-1);
      StdIO.WriteString(#9,1);
      if optNames in Options then StdIO.WriteString(Node.UserName,-1)
      else StdIO.WriteNumber(Node.UserId);
      StdIO.WriteString(#9,1);
      if optNames in Options then StdIO.WriteString(Node.GroupName,-1)
      else StdIO.WriteNumber(Node.GroupId);
      StdIO.WriteString(#9,1);
      StdIO.WriteNumber(Node.Size);
      StdIO.WriteString(#9,1);
    end;
    StdIO.WriteString(Node.Name,-1);
    if Node.Directory then StdIO.WriteString('/',1);
    StdIO.WriteString(#10,1);
    osKernel.Yield;
  end;
end;

procedure Run;
var Options: TOptions;
    First,I: LongInt;
begin
  if UseMx then
  begin
    ListTree;
    Exit;
  end;
  First := Parse(Options);
  if First = tskArgs.Argc then Show(SysUtils.GetCurrentDir,Options)
  else for I := First to tskArgs.Argc-1 do Show(tskArgs.Arg(I),Options);
end;

begin
  Run
end.

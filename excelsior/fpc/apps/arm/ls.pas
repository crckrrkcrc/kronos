unit ls;
{$mode objfpc}{$H+}{$B-}
interface
implementation
uses ExArmApi, ExArmLs;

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

function UseMx(const Api: TArmApi): Boolean;
var I,J: LongInt;
    S: PAnsiChar;
    N: LongInt;
begin
  if Api.GetEnv(Api.Context,'NAME',S,N) and
     (((N=5) and StartsWith(S,'ls.mx')) or ((N=9) and StartsWith(S,'oldls.pas'))) then Exit(True);
  { Wildcards, date filters and the additional mx flags use the tree walk. }
  for I := 0 to Api.Argc-1 do
  begin
    S := Api.Argv[I];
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

function Parse(const Api: TArmApi; out Options: TOptions): LongInt;
var S: PAnsiChar;
    J: LongInt;
    Bad: array[0..1] of AnsiChar;
begin
  Options := [];
  Result := 0;
  while Result < Api.Argc do
  begin
    S := Api.Argv[Result];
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
        Api.Fail(Api.Context,'unknown ls option: ',@Bad[0]);
      end;
      Inc(J);
    end;
  end;
  if (optDirs in Options) and (optFiles in Options) then
    Api.Fail(Api.Context,'ls: -D and -F cannot be combined',nil);
end;

{$I ../../runtime/exarmlsuser.inc}

procedure Show(const Api: TArmApi; Path: PAnsiChar; Options: TOptions);
var Count,I,Index,N: LongInt;
    Node: TArmNode;
    C: Pointer;
    Entries: TListArena;
    Order: PEntryOrder;
    Room: PtrUInt;
    E: PListEntry;
begin
  C := Api.Context;
  Count := Api.OpenDir(C,Path,optAll in Options,optDirs in Options,
                       optFiles in Options,optLong in Options);
  Room := PtrUInt(@Entries)+SizeOf(Entries);
  Order := PEntryOrder(@Entries);
  for I := 0 to Count-1 do
  begin
    Api.ReadDir(C,I,False,Node);
    E := AddEntry(Api,Order,Room,I,Node.SortKey);
    E^.Mode := Ord(Node.Directory);
    E^.Index := I;
  end;
  if Count>1 then SortEntries(Order,0,Count-1,False,lsSimple);
  N := 0;
  while Path[N] <> #0 do Inc(N);
  Api.Write(C,Path,N);
  if (N = 0) or (Path[N-1] <> '/') then Api.Write(C,'/',1);
  Api.Write(C,#10,1);
  for I := 0 to Count-1 do
  begin
    if optReverse in Options then Index := Count-1-I else Index := I;
    Api.ReadDir(C,Order^[Index]^.Index,optNames in Options,Node);
    if optLong in Options then
    begin
      Api.Write(C,Node.Rights,-1);
      Api.Write(C,#9,1);
      if optNames in Options then Api.Write(C,Node.UserName,-1)
      else Api.WriteNumber(C,Node.UserId);
      Api.Write(C,#9,1);
      if optNames in Options then Api.Write(C,Node.GroupName,-1)
      else Api.WriteNumber(C,Node.GroupId);
      Api.Write(C,#9,1);
      Api.WriteNumber(C,Node.Size);
      Api.Write(C,#9,1);
    end;
    Api.Write(C,Node.Name,-1);
    if Node.Directory then Api.Write(C,'/',1);
    Api.Write(C,#10,1);
    Api.Yield(C);
  end;
end;

procedure ArmMain(const Api: TArmApi); cdecl; public name 'ArmMain';
var Options: TOptions;
    First,I: LongInt;
begin
  if UseMx(Api) then
  begin
    ListTree(Api);
    Exit;
  end;
  First := Parse(Api,Options);
  if First = Api.Argc then Show(Api,Api.Cwd,Options)
  else for I := First to Api.Argc-1 do Show(Api,Api.Argv[I],Options);
end;
end.

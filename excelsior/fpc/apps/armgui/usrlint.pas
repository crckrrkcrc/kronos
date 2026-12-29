unit UsrLint;
{$mode objfpc}{$H+}{$B-}{$J-}
interface
implementation
uses ExArmApi, ExArmArchive, ExArmCopy, UsrFileIO;

{ src/users/misc/pcc/m2/lint.m. Keep one track in each order. The first
  pass validates the complete directory and trailer before creating files. }
procedure ArmMain(const Api: TArmApi); cdecl; public name 'ArmMain';
const
  Step: array[0..3] of LongInt=(13,8,13,21);
  Header='###HDR###';
  Trailer='###EOF###';
  Sector=128;
  Track=26;
  TrackBytes=Track*Sector;
  Block=4096;
var
  Device,Path,Directory: TFilePath;
  Request: TCopyRequest;
  Member: TArmMember;
  Physical,Logical: array[0..TrackBytes div 4-1] of Cardinal;
  First,Stop,Base,Posn,N,Count: LongInt;
  Automatic: Boolean;

  procedure Print(S: PAnsiChar);
  begin
    Api.Write(Api.Context,S,-1)
  end;

  procedure Check(Code: Integer; S: PAnsiChar);
  begin
    Request.Source:=S;
    Api.CopyOp(Api.Context,cmCheck,Code,@Request)
  end;

  function StartBlock(S: PAnsiChar): Integer;
  var Radix,Digit: Integer;
      Negative: Boolean;
  begin
    Negative:=S^='-';
    if S^ in ['+','-'] then Inc(S);
    Radix:=10;
    case S^ of
      '$': Radix:=16;
      '&': Radix:=8;
      '%': Radix:=2;
      '0': if S[1] in ['x','X'] then begin Radix:=16; Inc(S) end;
    end;
    if Radix<>10 then Inc(S);
    if S^=#0 then Check(copyBadParam,'start block');
    Result:=0;
    while S^<>#0 do begin
      case S^ of
        '0'..'9': Digit:=Ord(S^)-48;
        'a'..'f': Digit:=Ord(S^)-87;
        'A'..'F': Digit:=Ord(S^)-55;
        else Digit:=Radix
      end;
      if Digit>=Radix then
        Check(copyBadParam,'start block');
      if Result<=58 then Result:=Result*Radix+Digit;
      Inc(S)
    end;
    if Negative then Result:=-Result
  end;

  procedure LoadTrack(Offset: Integer);
  var J,K,L,Phase: Cardinal;
  begin
    Base:=Cardinal(Offset) div TrackBytes*TrackBytes;
    Request.Offset:=Base;
    Request.Count:=TrackBytes;
    Request.Data:=@Physical;
    Api.CopyOp(Api.Context,cmRead,1,@Request);
    Phase:=0;
    for J:=0 to Track-1 do begin
      K:=Phase div 3;
      Inc(K,(Phase-K*3)*9);
      for L:=0 to Sector div 4-1 do
        Logical[J*(Sector div 4)+L]:=Physical[K*(Sector div 4)+L];
      Inc(Phase,Step[J and 3]);
      if Phase>=Track then Dec(Phase,Track)
    end
  end;

  function At(Offset: Integer): AnsiChar;
  begin
    if (Offset<Base) or (Offset>=Base+TrackBytes) then LoadTrack(Offset);
    Result:=PAnsiChar(@Logical)[Offset-Base]
  end;

  function Marker(S: PAnsiChar): Boolean;
  var J: Integer;
  begin
    if Posn>Stop-9 then Exit(False);
    for J:=0 to 8 do if At(Posn+J)<>S[J] then Exit(False);
    Result:=True
  end;

  procedure Listing;
  var J,K: Integer;
      Line: array[0..Block] of AnsiChar;
  begin
    J:=Posn;
    while J<Stop do begin
      Print('BLOCK # '); Number(Api,J div Block); Print(#10);
      K:=0;
      while (K<Block) and (J<Stop) do begin
        if Ord(At(J)) and 127<32 then Line[K]:='.' else Line[K]:=At(J);
        Inc(K); Inc(J)
      end;
      Line[K]:=#0;
      Request.Source:=@Line;
      Api.CopyOp(Api.Context,cmDecode,0,@Request);
      Print(Request.Target)
    end;
    Print(#10)
  end;

  procedure Prompt;
  var Key,J: Integer;
  begin
    Print('OLD NAME:'); Print(@Member.Name); Print('     NEW NAME:');
    Api.CopyOp(Api.Context,cmFlush,0,nil);
    J:=0;
    repeat
      Key:=Api.CopyOp(Api.Context,cmReadKey,1,nil);
      if (Key<0) or (Key in [10,13,30]) then Break;
      if Key in [8,127] then begin
        if J>0 then Dec(J)
      end else if J<32 then begin
        Member.Name[J]:=AnsiChar(Key);
        Inc(J)
      end
    until False;
    Member.Name[J]:=#0;
    Print(#10)
  end;

  procedure MemberPath;
  begin
    WithSuffix(Api,Directory,@Member.Name,Path)
  end;

  procedure Validate;
  var Raw: array[0..16] of AnsiChar;
      J,K: LongInt;
  begin
    if Posn>Stop-27 then Api.Fail(Api.Context,'truncated archive header',nil);
    for J:=0 to 15 do begin
      Raw[J]:=At(Posn+10+J);
      if (Raw[J]<' ') or (Raw[J]=#127) then Api.Fail(Api.Context,'bad archive name',nil)
    end;
    J:=16;
    while (J>0) and (Raw[J-1]=' ') do Dec(J);
    if J=0 then Api.Fail(Api.Context,'bad archive name',nil);
    Raw[J]:=#0;
    Request.Source:=@Raw;
    Api.CopyOp(Api.Context,cmDecode,0,@Request);
    K:=0;
    while (K<48) and (Request.Target[K]<>#0) do begin
      Member.Name[K]:=Request.Target[K];
      Inc(K)
    end;
    Member.Name[K]:=#0;
    Member.Name[High(Member.Name)]:=#0;
    if Automatic then begin
      if (K>=2) and (Member.Name[K-2]='.') and (Member.Name[K-1]='l') then begin
        Member.Name[K-1]:='c'; Member.Name[K]:='o'; Member.Name[K+1]:='d';
        Member.Name[K+2]:=#0
      end
    end else Prompt;
    Inc(Posn,27);
    Member.Offset:=Posn;
    while (Posn<Stop) and not Marker(Trailer) and not Marker(Header) do Inc(Posn);
    if Posn>=Stop then Api.Fail(Api.Context,'truncated archive data',nil);
    if Member.Name[0]=#0 then Exit;
    Member.Size:=Posn-Member.Offset;
    J:=0;
    while Member.Name[J]<>#0 do begin
      if (Member.Name[J]<' ') or (Member.Name[J] in ['/','\',':']) then
        Check(copyBadName,@Member.Name);
      Inc(J)
    end;
    if (Member.Name[0]='.') and ((J=1) or ((J=2) and (Member.Name[1]='.'))) then
      Check(copyBadName,@Member.Name);
    Request.Source:=@Member.Name;
    Api.CopyOp(Api.Context,cmEncode,0,@Request);
    J:=0;
    while Request.Target[J]<>#0 do Inc(J);
    if J>32 then Check(copyBadName,@Member.Name);
    MemberPath;
    Request.Source:=@Path;
    Api.CopyOp(Api.Context,cmCanCreate,0,@Request);
    if Api.FileOp(Api.Context,arAddMember,0,@Member)=0 then Check(copyDuplicate,Path);
    Inc(Count)
  end;

  procedure Extract;
  var Sent,Position,I: Integer;
  begin
    MemberPath;
    Request.Source:=@Path;
    Api.CopyOp(Api.Context,cmCanCreate,0,@Request);
    Api.CopyOp(Api.Context,cmResize,Member.Size,@Request);
    Sent:=0;
    while Sent<Member.Size do begin
      Position:=Member.Offset+Sent;
      if (Position<Base) or (Position>=Base+TrackBytes) then LoadTrack(Position);
      Request.Offset:=Sent;
      Request.Count:=Base+TrackBytes-Position;
      if Request.Count>Member.Size-Sent then Request.Count:=Member.Size-Sent;
      { cmWrite requires a word-aligned staging address for partial sectors. }
      Request.Data:=@Physical;
      for I:=0 to Request.Count-1 do PByte(@Physical)[I]:=PByte(@Logical)[Position-Base+I];
      Api.CopyOp(Api.Context,cmWrite,0,@Request);
      Inc(Sent,Request.Count)
    end;
    Api.CopyOp(Api.Context,cmCreate,0,@Request);
    Print(Path); Print(' '); Number(Api,Member.Size); Print(#10)
  end;

  procedure Arguments;
  var S: PAnsiChar;
      J: Integer;
  begin
    S:=Api.Words[0];
    if (S[0]='/') and (S[1]='d') and (S[2]='e') and (S[3]='v') and (S[4]='/') then
      WithSuffix(Api,S,'',Device)
    else WithSuffix(Api,'/dev/',S,Device);
    S:='.';
    if Api.WordCount>1 then S:=Api.Words[1];
    if S^=#0 then Check(copyBadName,'destination');
    J:=0;
    while S[J]<>#0 do Inc(J);
    if S[J-1]='/' then WithSuffix(Api,S,'',Directory)
    else WithSuffix(Api,S,'/',Directory);
    First:=4;
    if Api.WordCount=3 then First:=StartBlock(Api.Words[2]);
    if (First<4) or (First>58) then Check(copyBadParam,'start block (4..58)');
    Automatic:=Api.HasFlag(Api.Context,'-','a')
  end;

begin
  if Api.HasFlag(Api.Context,'-','h') or (Api.WordCount<1) or (Api.WordCount>3) then begin
    Print('usage: lint.pas [-al] fd0 [DIR [start-block=4]]'#10);
    Exit
  end;
  Arguments;
  Request.Source:=@Device;
  Api.CopyOp(Api.Context,cmReadDevice,0,@Request);
  if (Request.Size and (Sector-1)<>0) or (Request.Size>copyMaxBytes) then Check(copyBadParam,Device);
  Stop:=Cardinal(Request.Size) div TrackBytes*TrackBytes;
  Posn:=First*Block;
  if Stop<=Posn then Check(copyNoData,Device);
  Base:=-TrackBytes;
  if Api.HasFlag(Api.Context,'-','l') then Listing;
  Count:=0;
  while (Posn<Stop) and not Marker(Header) do Inc(Posn);
  if Posn>=Stop then Api.Fail(Api.Context,'no archive header',nil);
  while Marker(Header) do Validate;
  if not Marker(Trailer) then Api.Fail(Api.Context,'missing archive trailer',nil);
  for N:=0 to Count-1 do begin
    Api.FileOp(Api.Context,arMember,N,@Member);
    Extract
  end;
  Print('BYE'#10)
end;
end.

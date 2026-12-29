unit UsrABC;
{$mode objfpc}{$H+}{$B-}{$J-}
interface
implementation
uses ExArmApi, ExArmArchive, ExArmCopy, UsrFileIO;

{ Both source variants use the installed vvv.abc. -o selects the older
  three-file input format and asks before replacing an existing translation. }
procedure ArmMain(const Api: TArmApi); cdecl; public name 'ArmMain';
const Path='vvv.abc';
var
  Current,Incoming: TArmEntry;
  Old: Boolean;
  Count,I,N: Integer;
  ProgramName: PAnsiChar;

  procedure Print(Text: PAnsiChar);
  begin
    Api.Write(Api.Context,Text,-1)
  end;

  procedure Decoded(Text: PAnsiChar);
  var R: TCopyRequest;
  begin
    R.Source:=Text;
    Api.CopyOp(Api.Context,cmDecode,0,@R);
    Print(R.Target)
  end;

  function Compare(A,B: PAnsiChar): Integer;
  begin
    while (A^<>#0) and (A^=B^) do begin Inc(A); Inc(B) end;
    Result:=Ord(A^)-Ord(B^)
  end;

  function KeepFirst: Boolean;
  var Answer: Integer;
  begin
    Decoded(@Incoming.Key); Print(#10'  ');
    Decoded(@Current.Value); Print(#10'  ');
    Decoded(@Incoming.Value); Print(#10'     first?');
    Api.CopyOp(Api.Context,cmFlush,0,nil);
    repeat
      Answer:=Api.CopyOp(Api.Context,cmReadKey,1,nil);
      if Answer<0 then Api.Fail(Api.Context,'missing answer',nil)
    until Answer in [Ord('y'),Ord('n')];
    Print(#10);
    Result:=Answer=Ord('y')
  end;

  procedure Merge(Name: PAnsiChar);
  var InputCount,At,Next,Changed,Len: Integer;
      Previous: array[0..255] of AnsiChar;
      S: PAnsiChar;

    procedure Advance;
    begin
      Inc(At);
      if At<Count then Api.FileOp(Api.Context,arEntry,At,@Current)
    end;

  begin
    if Old then InputCount:=Api.FileOp(Api.Context,arLegacy,0,Name)
    else InputCount:=Api.FileOp(Api.Context,arSource,0,Name);
    Changed:=0;
    At:=-1;
    Advance;
    for Next:=0 to InputCount-1 do begin
      Api.FileOp(Api.Context,arInput,Next,@Incoming);
      if (Next>0) and (Compare(@Previous,@Incoming.Key)>=0) then
        Api.Fail(Api.Context,'invalid dictionary',nil);
      Len:=0;
      repeat
        Previous[Len]:=Incoming.Key[Len];
        Inc(Len)
      until Previous[Len-1]=#0;
      while (At<Count) and (Compare(@Current.Key,@Incoming.Key)<0) do begin
        Api.FileOp(Api.Context,arKeep,At,nil);
        Advance
      end;
      if (At<Count) and (Compare(@Current.Key,@Incoming.Key)=0) then begin
        if Old and ((Compare(@Current.Value,@Incoming.Value)=0) or KeepFirst) then begin
          Api.FileOp(Api.Context,arKeep,At,nil);
          Advance;
          Continue
        end;
        Advance
      end;
      Api.FileOp(Api.Context,arTake,Next,nil);
      Inc(Changed)
    end;
    while At<Count do begin
      Api.FileOp(Api.Context,arKeep,At,nil);
      Advance
    end;
    Count:=Api.FileOp(Api.Context,arFinish,0,nil);
    S:=Name; Len:=0;
    while S^<>#0 do begin
      if (Byte(S^) and $C0)<>$80 then Inc(Len);
      Inc(S)
    end;
    if Len<8 then Api.Write(Api.Context,'        ',8-Len);
    Print(Name); Print(' ');
    Number(Api,Changed,4);
    Print(' words'#10)
  end;

begin
  if Api.HasFlag(Api.Context,'-','h') then begin
    Print('usage: ');
    if Api.GetEnv(Api.Context,'NAME',ProgramName,N) then Print(ProgramName);
    Print(' -c | -m [-o] NAME ... | PATTERN'#10);
    Exit
  end;
  if Api.HasFlag(Api.Context,'-','c') then begin
    CreateFile(Api,Path,@Current,0);
    Exit
  end;
  Count:=Api.FileOp(Api.Context,arOpen,0,nil);
  if Api.HasFlag(Api.Context,'-','m') then begin
    Old:=Api.HasFlag(Api.Context,'-','o');
    for I:=0 to Api.WordCount-1 do Merge(Api.Words[I]);
    if Api.WordCount>0 then Api.FileOp(Api.Context,arSave,0,nil)
  end else if Api.WordCount>0 then begin
    Api.FileOp(Api.Context,arPattern,0,Api.Words[0]);
    for I:=0 to Count-1 do
      if Api.FileOp(Api.Context,arMatch,I,nil)<>0 then begin
        Api.FileOp(Api.Context,arEntry,I,@Current);
        Decoded(@Current.Key); Print(' = '); Decoded(@Current.Value); Print(#10)
      end
  end
end;
end.

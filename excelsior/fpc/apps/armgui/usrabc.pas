program UsrABC;
{$mode objfpc}{$H+}{$B-}{$J-}
uses ExArmArchive, ExArmCopy, UsrFileIO, StdIO, tskArgs, tskEnv, BIO;

{ Both source variants use the installed vvv.abc. -o selects the older
  three-file input format and asks before replacing an existing translation. }
procedure Run;
const Path='vvv.abc';
var
  Current,Incoming: TArmEntry;
  Old: Boolean;
  Count,I,N: Integer;
  ProgramName: PAnsiChar;

  procedure Print(Text: PAnsiChar);
  begin
    StdIO.WriteString(Text,-1)
  end;

  procedure Decoded(Text: PAnsiChar);
  var R: TCopyRequest;
  begin
    R.Source:=Text;
    BIO.CopyOp(cmDecode,0,@R);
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
    BIO.CopyOp(cmFlush,0,nil);
    repeat
      Answer:=BIO.CopyOp(cmReadKey,1,nil);
      if Answer<0 then StdIO.Fail('missing answer',nil)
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
      if At<Count then BIO.FileOp(arEntry,At,@Current)
    end;

  begin
    if Old then InputCount:=BIO.FileOp(arLegacy,0,Name)
    else InputCount:=BIO.FileOp(arSource,0,Name);
    Changed:=0;
    At:=-1;
    Advance;
    for Next:=0 to InputCount-1 do begin
      BIO.FileOp(arInput,Next,@Incoming);
      if (Next>0) and (Compare(@Previous,@Incoming.Key)>=0) then
        StdIO.Fail('invalid dictionary',nil);
      Len:=0;
      repeat
        Previous[Len]:=Incoming.Key[Len];
        Inc(Len)
      until Previous[Len-1]=#0;
      while (At<Count) and (Compare(@Current.Key,@Incoming.Key)<0) do begin
        BIO.FileOp(arKeep,At,nil);
        Advance
      end;
      if (At<Count) and (Compare(@Current.Key,@Incoming.Key)=0) then begin
        if Old and ((Compare(@Current.Value,@Incoming.Value)=0) or KeepFirst) then begin
          BIO.FileOp(arKeep,At,nil);
          Advance;
          Continue
        end;
        Advance
      end;
      BIO.FileOp(arTake,Next,nil);
      Inc(Changed)
    end;
    while At<Count do begin
      BIO.FileOp(arKeep,At,nil);
      Advance
    end;
    Count:=BIO.FileOp(arFinish,0,nil);
    S:=Name; Len:=0;
    while S^<>#0 do begin
      if (Byte(S^) and $C0)<>$80 then Inc(Len);
      Inc(S)
    end;
    if Len<8 then StdIO.WriteString('        ',8-Len);
    Print(Name); Print(' ');
    Number(Changed,4);
    Print(' words'#10)
  end;

begin
  if tskArgs.HasFlag('-','h') then begin
    Print('usage: ');
    if tskEnv.GetEnv('NAME',ProgramName,N) then Print(ProgramName);
    Print(' -c | -m [-o] NAME ... | PATTERN'#10);
    Exit
  end;
  if tskArgs.HasFlag('-','c') then begin
    CreateFile(Path,@Current,0);
    Exit
  end;
  Count:=BIO.FileOp(arOpen,0,nil);
  if tskArgs.HasFlag('-','m') then begin
    Old:=tskArgs.HasFlag('-','o');
    for I:=0 to tskArgs.WordCount-1 do Merge(tskArgs.WordAt(I));
    if tskArgs.WordCount>0 then BIO.FileOp(arSave,0,nil)
  end else if tskArgs.WordCount>0 then begin
    BIO.FileOp(arPattern,0,tskArgs.WordAt(0));
    for I:=0 to Count-1 do
      if BIO.FileOp(arMatch,I,nil)<>0 then begin
        BIO.FileOp(arEntry,I,@Current);
        Decoded(@Current.Key); Print(' = '); Decoded(@Current.Value); Print(#10)
      end
  end
end;

begin
  Run
end.

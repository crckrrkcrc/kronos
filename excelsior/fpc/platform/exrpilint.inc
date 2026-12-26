{ src/users/misc/pcc/m2/lint.m. A lab disk has 26 interleaved sectors
  per track. The mounted destination directory also selects the volume. }
procedure ExtractLint(T: TExTask);
const
  Step: array[0..3] of Integer = (13,8,13,21);
  Header = '###HDR###';
  Trailer = '###EOF###';
  Sector = 128;
  Track = 26;
  Block = 4096;
type
  TFilePart = record Path: string; Offset,Size: Integer end;
var
  Medium,Data,Buf: TBytes;
  Parts: array of TFilePart;
  First,Stop,Logical,Physical,Phase,Posn,N,I,Count: Integer;
  Device,Dest,Name: string;

  function Marker(const Text: string): Boolean;
  begin
    Result:=(Posn<=Stop-Length(Text)) and CompareMem(@Data[Posn],@Text[1],Length(Text))
  end;

  function Prompt: string;
  var Key: array[0..0] of Byte;
  begin
    Result:='';
    while T.IO.Read(Key)>0 do begin
      if Key[0] in [10,13,30] then Exit;
      if Key[0] in [8,127] then Delete(Result,Length(Result),1)
      else if Length(Result)<32 then Result:=Result+Char(Key[0]);
    end
  end;

  procedure AppendPart;
  var P,J: Integer;
      Raw: RawByteString;
  begin
    if Posn>Stop-27 then raise ECommandError.Create('truncated archive header');
    SetString(Raw,PAnsiChar(@Data[Posn+10]),16);
    for J:=1 to Length(Raw) do
      if (Raw[J]<' ') or (Raw[J]=#127) then raise ECommandError.Create('bad archive name');
    Raw:=TrimRight(Raw);
    if (Raw='') or (Pos(#0,Raw)>0) then raise ECommandError.Create('bad archive name');
    Name:=DecodePath(Raw);
    if T.Args.Flag('-','a') then begin
      if ExtractFileExt(Name)='.l' then Name:=ChangeFileExt(Name,'.cod')
    end else begin
      T.IO.Write('OLD NAME:'+Name+'     NEW NAME:');
      Name:=Prompt;
      T.IO.WriteLn('')
    end;
    Inc(Posn,27);
    P:=Posn;
    while (Posn<Stop) and not Marker(Trailer) and not Marker(Header) do begin
      if Posn mod Block=0 then ExCheckpoint;
      Inc(Posn)
    end;
    if Posn>=Stop then raise ECommandError.Create('truncated archive data');
    if Name='' then Exit;
    if (Name='.') or (Name='..') or (Pos('/',Name)>0) or (Pos('\',Name)>0)
       or (Pos(':',Name)>0) or (Length(EncodePath(Name))>32) then Check(K_bad_name,Name);
    for J:=1 to Length(Name) do if Name[J]<' ' then Check(K_bad_name,Name);
    if Dest[Length(Dest)]='/' then Name:=Dest+Name else Name:=Dest+'/'+Name;
    Check(T.Files.CheckCreate(Name),Name);
    for J:=0 to Count-1 do if Parts[J].Path=Name then Check(K_duplicate,Name);
    if Count=Length(Parts) then SetLength(Parts,Count*2+16);
    Parts[Count].Path:=Name;
    Parts[Count].Offset:=P;
    Parts[Count].Size:=Posn-P;
    Inc(Count)
  end;

begin
  if T.Args.Flag('-','h') or (Length(T.Args.Words)<1) or (Length(T.Args.Words)>3) then begin
    T.IO.WriteLn('usage: lint.pas [-al] fd0 [DIR [start-block=4]]');
    Exit
  end;
  Device:=T.Args.Words[0];
  if Pos('/dev/',Device)<>1 then Device:='/dev/'+Device;
  Dest:='.';
  if Length(T.Args.Words)>1 then Dest:=T.Args.Words[1];
  if Dest='' then Check(K_bad_name,'destination');
  First:=4;
  if (Length(T.Args.Words)=3) and not TryStrToInt(T.Args.Words[2],First) then Check(K_bad_parm,'start block');
  if (First<4) or (First>58) then Check(K_bad_parm,'start block (4..58)');
  Check(T.Files.Medium(Device,Medium,mediaRead),Device);
  if (Length(Medium) mod Sector<>0) or (Length(Medium)>MaxFileBytes) then Check(K_bad_parm,Device);
  { Ignore the incomplete 26-sector track at the end of a padded image. }
  Stop:=Length(Medium) div (Sector*Track)*(Sector*Track);
  if Stop<=First*Block then Check(K_no_data,Device);
  SetLength(Data,Stop);
  Phase:=0;
  for Logical:=0 to Stop div Sector-1 do begin
    if Logical mod Track=0 then begin Phase:=0; ExCheckpoint end;
    Physical:=(Logical div Track)*Track+Phase div 3+(Phase mod 3)*9;
    Move(Medium[Physical*Sector],Data[Logical*Sector],Sector);
    Phase:=(Phase+Step[(Logical mod Track) mod 4]) mod Track
  end;
  Medium:=nil;
  Posn:=First*Block;
  if T.Args.Flag('-','l') then begin
    for I:=Posn to Stop-1 do begin
      if I mod Block=0 then T.IO.WriteLn('BLOCK # '+IntToStr(I div Block));
      if Data[I] mod 128<32 then T.IO.Write('.') else T.IO.Write(DecodePath(AnsiChar(Data[I])))
    end;
    T.IO.WriteLn('')
  end;
  Count:=0; Parts:=nil;
  while (Posn<Stop) and not Marker(Header) do begin
    if Posn mod Block=0 then ExCheckpoint;
    Inc(Posn)
  end;
  if Posn>=Stop then raise ECommandError.Create('no archive header');
  while Marker(Header) do AppendPart;
  if not Marker(Trailer) then raise ECommandError.Create('missing archive trailer');
  for I:=0 to Count-1 do begin
    N:=Parts[I].Size;
    SetLength(Buf,N);
    if N>0 then Move(Data[Parts[I].Offset],Buf[0],N);
    Check(T.Files.CreateData(Parts[I].Path,Buf,N),Parts[I].Path);
    T.IO.WriteLn(Parts[I].Path+' '+IntToStr(N))
  end;
  T.IO.WriteLn('BYE')
end;

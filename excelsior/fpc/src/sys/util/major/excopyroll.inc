{ sys/util/major/cp.m, rollout and rollin. A comma-separated list of
  explicitly supplied media replaces the physical disk-change prompt. }
procedure MediaCopy(T: TExTask; Roll,Verify: Boolean);
const Magic: RawByteString = 'cpRv0.0'#0;
      Header = 2048;
      Payload = 4096;
var Data,Disk,CheckData: TBytes;
    Devices: TStringArray;
    Pending: array of TBytes;
    Op: TMediaOp;
    Path,Device: string;
    Outward: Boolean;
    FileName,PartName: RawByteString;
    I,J,Offset,Count,Total: Integer;

  function ReadNumber(Pos: Integer): Integer;
  var V: Cardinal;
  begin
    Move(Disk[Header+Pos],V,4);
    V := LEtoN(V);
    if V>MaxFileBytes then Check(K_bad_parm,Device);
    Result := V;
  end;

  procedure WriteNumber(Pos,Value: Integer);
  var V: Cardinal;
  begin
    V := NtoLE(Cardinal(Value));
    Move(V,Disk[Header+Pos],4);
  end;

  procedure WritePart;
  begin
    if Roll then
    begin
      Count := Length(Disk)-Payload;
      if Count>Total-Offset then Count := Total-Offset;
      FillChar(Disk[Header],56,0);
      Move(Magic[1],Disk[Header],8);
      Move(FileName[1],Disk[Header+8],Length(FileName));
      WriteNumber(40,I);
      WriteNumber(44,Offset);
      WriteNumber(48,Count);
      WriteNumber(52,Total);
      if Count>0 then Move(Data[Offset],Disk[Payload],Count);
    end
    else
    begin
      if Total>Length(Disk) then Check(K_no_space,Device);
      Count := Total;
      if Count>0 then Move(Data[0],Disk[0],Count);
    end;
    Pending[I] := Disk;
  end;

  procedure ReadPart;
  var L: Integer;
  begin
    if not Roll then
    begin
      Data := Copy(Disk);
      Total := Length(Data);
      Count := Total;
      Exit;
    end;
    if not CompareMem(@Disk[Header],@Magic[1],8) then Check(K_bad_fsys,Device);
    L := 0;
    while (L<32) and (Disk[Header+8+L]<>0) do Inc(L);
    SetString(PartName,PAnsiChar(@Disk[Header+8]),L);
    if I=0 then
    begin
      FileName := PartName;
      Total := ReadNumber(52);
      SetLength(Data,Total);
    end;
    Count := ReadNumber(48);
    if (PartName='') or (PartName<>FileName) or (ReadNumber(40)<>I) or
       (ReadNumber(44)<>Offset) or (ReadNumber(52)<>Total) or
       (Count>Length(Disk)-Payload) or (Count>Total-Offset) or
       ((Total>0) and (Count=0)) then Check(K_bad_parm,Device);
    if Count>0 then Move(Disk[Payload],Data[Offset],Count);
  end;

  procedure ReadFile(var Bytes: TBytes);
  var F: TExBIO;
  begin
    F := TExBIO.Create(T.Files);
    try
      Check(F.Open(Path,'r'),Path);
      if F.Eof>MaxFileBytes then Check(K_too_large,Path);
      SetLength(Bytes,F.Eof);
      if Length(Bytes)>0 then
      begin
        Check(F.Read(Bytes,Length(Bytes)),Path);
        if F.IoLen<>Length(Bytes) then Check(K_io_error,Path);
      end;
      Check(F.Close,Path);
    finally F.Free end;
  end;

begin
  if Length(T.Args.Words)<>2 then Check(K_bad_parm,'expected FILE /dev/NAME or /dev/NAME FILE');
  Outward := Pos('/dev/',T.Args.Words[1])=1;
  Path := T.Args.Words[Ord(not Outward)];
  Devices := T.Args.Words[Ord(Outward)].Split([',']);
  if (Pos('/dev/',Path)=1) or (not Roll and (Length(Devices)<>1)) then Check(K_bad_parm,Path);
  for I := 0 to High(Devices) do
  begin
    if Pos('/dev/',Devices[I])<>1 then Check(K_bad_name,Devices[I]);
    for J := 0 to I-1 do if Devices[J]=Devices[I] then Check(K_duplicate,Devices[I]);
  end;
  Offset := 0;
  Total := 0;
  if Outward then
  begin
    FileName := EncodePath(ExtractFileName(Path));
    if (FileName='') or (Length(FileName)>32) then Check(K_bad_name,Path);
    Op := mediaPrepare;
    SetLength(Pending,Length(Devices));
    ReadFile(Data);
    Total := Length(Data);
  end
  else
  begin
    Op := mediaRead;
    Check(T.Files.CheckCreate(Path),Path);
  end;
  for I := 0 to High(Devices) do
  begin
    Device := Devices[I];
    Check(T.Files.Medium(Device,Disk,Op),Device);
    if Roll and (Length(Disk)<=Payload) then Check(K_bad_parm,Device);
    if Outward then WritePart else ReadPart;
    Inc(Offset,Count);
    if Offset=Total then Break;
  end;
  if Offset<>Total then
  begin
    if Outward then Check(K_no_space,Device) else Check(K_no_data,Device);
  end;
  { A short or read-only set must leave every medium untouched, including
    in an interactive shell which can save earlier successful commands. }
  if Outward then
  begin
    for I := 0 to High(Pending) do
    begin
      if Pending[I]=nil then Break;
      Device := Devices[I];
      Check(T.Files.Medium(Device,Pending[I],mediaWrite),Device);
      if Verify then
      begin
        Check(T.Files.Medium(Device,CheckData,mediaRead),Device);
        if not CompareMem(@Pending[I][0],@CheckData[0],Length(CheckData)) then Check(K_chk_err,Device);
      end;
    end;
  end
  else
  begin
    Check(T.Files.CreateData(Path,Data,Total),Path);
    if Verify then
    begin
      ReadFile(CheckData);
      if (Length(CheckData)<>Total) or
         ((Total>0) and not CompareMem(@Data[0],@CheckData[0],Total)) then Check(K_chk_err,Path);
    end;
  end;
end;

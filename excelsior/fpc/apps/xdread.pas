program XDRead;
{$mode objfpc}{$H+}
uses SysUtils, Classes, BaseUnix, ExXD;

procedure Usage;
begin
  WriteLn(StdErr, 'Usage: xdread IMAGE info');
  WriteLn(StdErr, '       xdread IMAGE (ls|tree) [PATH]');
  WriteLn(StdErr, '       xdread IMAGE (cat|text) PATH');
  WriteLn(StdErr, '       xdread IMAGE extract PATH NEW_FILE');
  Halt(2);
end;

procedure Show(Volume: TXDVolume; const Start: TXDEntry; Recursive: Boolean);
const
  Codes: array[TXDKind] of Char = ('F', 'D', 'E');
var
  Visited: TStringList;

  procedure Walk(Id: Cardinal; const Prefix: UTF8String; Depth: Integer);
  var
    Entry: TXDEntry;
    Name, Key: string;
  begin
    Key := IntToStr(Id);
    if (Depth > 128) or (Visited.IndexOf(Key) >= 0) then
      raise EXDError.Create('Repeated or deeply nested directory: ' + Prefix);
    Visited.Add(Key);
    for Entry in Volume.List(Id) do
    begin
      Name := Prefix + Entry.Name;
      Write(Codes[Entry.Kind], #9);
      if Entry.Kind = xdFile then Write(Entry.Size) else Write('-');
      WriteLn(#9, Name);
      if Recursive and (Entry.Kind = xdDirectory) then
        Walk(Entry.Number, Name + '/', Depth+1);
    end;
  end;

begin
  Visited := TStringList.Create;
  try
    Visited.Sorted := True;
    Walk(Start.Number, '', 0);
  finally
    Visited.Free;
  end;
end;

procedure OutputBytes(const Data: TBytes; const Dest: string);
var
  Handle: cint;
  Stream: THandleStream;
begin
  if Dest = '' then Handle := StdOutputHandle
  else
  begin
    Handle := fpOpen(PChar(Dest), O_WRONLY or O_CREAT or O_EXCL, &600);
    if Handle < 0 then RaiseLastOSError;
  end;
  try
    Stream := THandleStream.Create(Handle);
    try
      if Length(Data) > 0 then Stream.WriteBuffer(Data[0], Length(Data));
    finally
      Stream.Free;
    end;
  finally
    if Dest <> '' then fpClose(Handle);
  end;
end;

procedure Run;
var
  Volume: TXDVolume;
  Entry: TXDEntry;
  Cmd, Dest: string;
  Data: TBytes;
  I: SizeInt;
begin
  Cmd := ParamStr(2);
  case Cmd of
    'info': if ParamCount <> 2 then Usage;
    'ls', 'tree': if ParamCount > 3 then Usage;
    'cat', 'text': if ParamCount <> 3 then Usage;
    'extract': if (ParamCount <> 4) or (ParamStr(4) = '') then Usage;
  else
    Usage;
  end;
  Volume := TXDVolume.Create(ParamStr(1));
  try
    if Cmd = 'info' then
    begin
      WriteLn('Label: ', Volume.VolumeLabel);
      WriteLn('Blocks: ', Volume.BlockCount);
      WriteLn('Inodes: ', Volume.InodeCount);
      Exit;
    end;
    Entry := Volume.Find(ParamStr(3));
    if (Cmd = 'ls') or (Cmd = 'tree') then
      Show(Volume, Entry, Cmd = 'tree')
    else
    begin
      Data := Volume.ReadFile(Entry.Number);
      if Cmd = 'text' then
      begin
        for I := 0 to High(Data) do
          if Data[I] = $1E then Data[I] := 10;
        Write(DecodeKOI8(Data, 0, Length(Data)));
      end
      else
      begin
        Dest := '';
        if Cmd = 'extract' then Dest := ParamStr(4);
        OutputBytes(Data, Dest);
      end;
    end;
  finally
    Volume.Free;
  end;
end;

begin
  try
    Run;
  except
    on E: Exception do
    begin
      WriteLn(StdErr, 'xdread: ', E.Message);
      Halt(1);
    end;
  end;
end.

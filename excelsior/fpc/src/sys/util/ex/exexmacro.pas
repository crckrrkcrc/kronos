unit ExExMacro;
{$mode objfpc}{$H+}
interface
uses SysUtils;

type
  TMacroBank = (Gold,Bronze,Silver);
  TPlayback = record
    Data: TBytes;
    Offset: Integer;
  end;
  TEditorMacros = class
  private
    Banks: array[TMacroBank,AnsiChar] of TBytes;
    Sequence: TBytes;
    Frames: array[0..32] of TPlayback;
    Depth: Integer;
    FRecording: Boolean;
    function Playing: Boolean;
  public
    procedure StartMacro;
    procedure IntoMacro(Key: AnsiChar);
    procedure Finish(Bank: TMacroBank; Key: AnsiChar; TrimCount: Integer);
    function NewMacro(Bank: TMacroBank; Key: AnsiChar; Size: Integer): TBytes;
    function GetMacroData(Bank: TMacroBank; Key: AnsiChar): TBytes;
    procedure Play(Bank: TMacroBank; Key: AnsiChar);
    function GetMacro: AnsiChar;
    function PeekMacro: AnsiChar;
    property Recording: Boolean read FRecording;
    property Output: Boolean read Playing;
  end;

implementation

function TEditorMacros.Playing: Boolean;
begin Result := Depth>0 end;

procedure TEditorMacros.StartMacro;
begin
  if Recording then raise EInvalidOp.Create('Already recording');
  FRecording := True;
  Sequence := nil;
end;

procedure TEditorMacros.IntoMacro(Key: AnsiChar);
begin
  if not Recording or Playing or (Length(Sequence)>=255) then Exit;
  SetLength(Sequence,Length(Sequence)+1);
  Sequence[High(Sequence)] := Ord(Key);
end;

procedure TEditorMacros.Finish(Bank: TMacroBank; Key: AnsiChar; TrimCount: Integer);
begin
  if not Recording or (TrimCount<0) then raise EInvalidOp.Create('Invalid end of macro');
  if TrimCount>Length(Sequence) then TrimCount := Length(Sequence);
  SetLength(Sequence,Length(Sequence)-TrimCount);
  Banks[Bank,Key] := Sequence;
  Sequence := nil;
  FRecording := False;
end;

function TEditorMacros.NewMacro(Bank: TMacroBank; Key: AnsiChar; Size: Integer): TBytes;
begin
  Banks[Bank,Key] := nil;
  if Size>0 then SetLength(Banks[Bank,Key],Size);
  Result := Banks[Bank,Key];
end;

function TEditorMacros.GetMacroData(Bank: TMacroBank; Key: AnsiChar): TBytes;
begin Result := Banks[Bank,Key] end;

procedure TEditorMacros.Play(Bank: TMacroBank; Key: AnsiChar);
begin
  if Depth<Length(Frames) then Inc(Depth);
  Frames[Depth-1].Data := Banks[Bank,Key];
  Frames[Depth-1].Offset := 0;
end;

function TEditorMacros.PeekMacro: AnsiChar;
begin
  Result := #0;
  if Playing then
    with Frames[Depth-1] do
      if Offset<Length(Data) then Result := AnsiChar(Data[Offset]);
end;

function TEditorMacros.GetMacro: AnsiChar;
begin
  while Playing do
    with Frames[Depth-1] do
    begin
      if Offset<Length(Data) then
      begin
        Result := AnsiChar(Data[Offset]);
        Inc(Offset);
        Exit;
      end;
      Data := nil;
      Dec(Depth);
    end;
  Result := #0;
end;
end.

unit ExTskArgs;
{$mode objfpc}{$H+}{$B-}
interface
uses SysUtils, ExTskEnv;

type
  TExArguments = class
  private
    FEnv: TExEnvironment;
    FNames,FValues: TStringArray;
    FFlags: array[Char] of set of Char;
    procedure AddEquation(const Name,Data: string);
  public
    Raw,Words: TStringArray;
    constructor Create(Env: TExEnvironment; const Tokens: TStringArray);
    procedure Dispose;
    procedure ScanString(const S: string; Equ,Wds,Esc: Boolean; const Pre,Sep: string);
    function Flag(Prefix,Key: Char): Boolean;
    function Value(const Name: string; out S: string): Boolean;
    function Number(const Name: string; out N: Integer): Boolean;
    function TakeWord(var Cursor: Integer): string;
    function TakeNumber(var Cursor: Integer; out Parsed: Integer): Boolean;
    procedure DelWord(I: Integer);
    procedure PackWords(First,Last: Integer);
  end;

implementation
uses ExStrings;

procedure TExArguments.AddEquation(const Name,Data: string);
var I: Integer;
begin
  I := Length(FNames);
  SetLength(FNames,I+1);
  SetLength(FValues,I+1);
  FNames[I] := Name;
  FValues[I] := Data;
end;

constructor TExArguments.Create(Env: TExEnvironment; const Tokens: TStringArray);
var Token: string;
    I,P,N: Integer;
    Literal: Boolean;
begin
  inherited Create;
  FEnv := Env;
  { Shell tokens have already been quoted and expanded. Preserve boundaries. }
  Raw := System.Copy(Tokens);
  SetLength(Words,Length(Raw));
  N := 0;
  Literal := False;
  for Token in Raw do
  begin
    if not Literal and (Token='--') then
    begin
      Literal := True;
      Continue;
    end;
    if not Literal and (Token<>'') and (Token[1] in ['+','-']) then
    begin
      for I := 2 to Length(Token) do Include(FFlags[Token[1]],Token[I]);
      Continue;
    end;
    P := Pos('=',Token);
    if not Literal and (P>1) then
      AddEquation(System.Copy(Token,1,P-1),System.Copy(Token,P+1,MaxInt))
    else
    begin
      Words[N] := Token;
      Inc(N);
    end;
  end;
  SetLength(Words,N);
end;

procedure TExArguments.Dispose;
begin
  Words := nil;
  FNames := nil;
  FValues := nil;
  FillChar(FFlags,SizeOf(FFlags),0);
end;

procedure TExArguments.ScanString(const S: string; Equ,Wds,Esc: Boolean; const Pre,Sep: string);
var Prefixes: set of Char;
    Ends: array[Char] of Char;
    I,J,L,Count,Used: Integer;
    Prefix,Stop: Char;
    Buffer,Name: string;

  function Escaped: Boolean;
  begin Result := Esc and (S[I]='\') and (I<L) end;

  procedure Take;
  begin
    Inc(Used);
    Buffer[Used] := S[I];
    Inc(I);
  end;

begin
  Dispose;
  Prefixes := [];
  for I := 1 to Length(Pre) do
  begin
    if Pre[I]=#0 then Break;
    if not Esc or (Pre[I]<>'\') then Include(Prefixes,Pre[I]);
  end;
  FillChar(Ends,SizeOf(Ends),0);
  I := 1;
  while (I<=Length(Sep)) and (Sep[I]<>#0) do
  begin
    J := I+1;
    if (J>Length(Sep)) or (Sep[J]=#0) then J := I;
    if (Ends[Sep[I]]=#0) and not (Esc and ((Sep[I]='\') or (Sep[J]='\'))) then
      Ends[Sep[I]] := Sep[J];
    Inc(I,2);
  end;
  L := Pos(#0,S)-1;
  if L<0 then L := Length(S);
  SetLength(Buffer,L);
  Count := 0;
  I := 1;
  while I<=L do
  begin
    if S[I]=' ' then begin Inc(I); Continue end;
    if S[I] in Prefixes then
    begin
      Prefix := S[I];
      Inc(I);
      while (I<=L) and (S[I]<>' ') do
      begin
        if Escaped and (S[I+1] in [' ','\']) then Inc(I);
        Include(FFlags[Prefix],S[I]);
        Inc(I);
      end;
      Continue;
    end;
    Used := 0;
    if Escaped and ((S[I+1] in Prefixes) or (S[I+1] in [' ','\'])) then Inc(I);
    Take;
    while (I<=L) and (S[I]<>' ') and not (Equ and (S[I]='=')) do
    begin
      if Escaped and (S[I+1] in [' ','\','=']) then Inc(I);
      Take;
    end;
    Name := System.Copy(Buffer,1,Used);
    if (I<=L) and Equ and (S[I]='=') then
    begin
      Inc(I);
      Stop := ' ';
      if (I<=L) and (S[I]<>' ') then
      begin
        if Escaped and (Ends[S[I+1]]<>#0) then Inc(I)
        else if Ends[S[I]]<>#0 then
        begin
          Stop := Ends[S[I]];
          Inc(I);
        end;
      end;
      Used := 0;
      while (I<=L) and (S[I]<>Stop) do
      begin
        if Escaped and ((S[I+1]=Stop) or (S[I+1]='\')) then Inc(I);
        Take;
      end;
      if I<=L then Inc(I);
      AddEquation(Name,System.Copy(Buffer,1,Used));
    end
    else
    begin
      if Count=Length(Words) then SetLength(Words,Count*2+8);
      Words[Count] := Name;
      Inc(Count);
    end;
  end;
  SetLength(Words,Count);
  if not Wds then Words := TStringArray.Create(string.Join(' ',Words));
end;

function TExArguments.Flag(Prefix,Key: Char): Boolean;
begin Result := Key in FFlags[Prefix] end;

function TExArguments.Value(const Name: string; out S: string): Boolean;
var I: Integer;
begin
  for I := 0 to High(FNames) do
    if FNames[I]=Name then begin S := FValues[I]; Exit(True) end;
  Result := FEnv.Get(Name,S);
end;

function TExArguments.Number(const Name: string; out N: Integer): Boolean;
var S: string;
    P: Integer;
    V: Cardinal;
    Chars: array of AnsiChar;
begin
  if not Value(Name,S) then Exit(False);
  P := 0;
  V := 0;
  SetLength(Chars,Length(S));
  if S<>'' then System.Move(S[1],Chars[0],Length(S));
  ExStrings.IScan(V,Chars,P,Result);
  if Result then N := LongInt(V);
end;

function TExArguments.TakeWord(var Cursor: Integer): string;
begin
  if Cursor>=Length(Words) then Exit('');
  Result:=Words[Cursor];
  Inc(Cursor)
end;

function TExArguments.TakeNumber(var Cursor: Integer; out Parsed: Integer): Boolean;
var N: Integer;
begin
  Result:=(Cursor<Length(Words)) and TryStrToInt(Words[Cursor],N);
  if Result then begin Parsed:=N; Inc(Cursor) end
end;

procedure TExArguments.DelWord(I: Integer);
begin
  if (I<0) or (I>High(Words)) then raise ERangeError.Create('Invalid word index');
  System.Delete(Words,I,1);
end;

procedure TExArguments.PackWords(First,Last: Integer);
var Temp: Integer;
begin
  if First>Last then begin Temp := First; First := Last; Last := Temp end;
  if (First<0) or (Last>High(Words)) or (First>=Last) then Exit;
  Words[First] := string.Join(' ',System.Copy(Words,First,Last-First+1));
  System.Delete(Words,First+1,Last-First);
end;
end.

unit ExRegExp;
{$mode objfpc}{$H+}{$B-}{$modeswitch advancedrecords}
interface
uses SysUtils;

type
  TCaptures = array[0..9] of record
    Offset,Count: Integer;
  end;
  TExprKind = (ekLiteral,ekSingle,ekRepeat,ekAnd,ekOr,ekNot,ekGroup);
  TExprNode = record
    Kind: TExprKind;
    Chars: set of AnsiChar;
    Text: RawByteString;
    Left,Right,Slot: Integer;
  end;
  TExpression = record
  private
    Nodes: array of TExprNode;
    Root: Integer;
    function Test(Id: Integer; const S: RawByteString; Start: Integer; var Caps: TCaptures): Boolean;
  public
    Captures: TCaptures;
    function Compile(const Pattern: RawByteString; out ErrorPos: Integer): Boolean;
    function Constant: Boolean;
    function Match(const S: RawByteString; Start: Integer=0): Boolean;
    function Substitute(const S,Model: RawByteString): RawByteString;
    procedure Dispose;
  end;

implementation

type EPattern = class(Exception);

procedure TExpression.Dispose;
begin Self := Default(TExpression) end;

function TExpression.Compile(const Pattern: RawByteString; out ErrorPos: Integer): Boolean;
var P,Used: Integer;

  procedure Bad;
  begin raise EPattern.Create('Invalid Excelsior expression') end;

  function Peek: AnsiChar;
  begin
    if P>Length(Pattern) then Exit(#0);
    Result := Pattern[P];
  end;

  function Add(Kind: TExprKind): Integer;
  begin
    if Used=Length(Nodes) then SetLength(Nodes,Used*2+8);
    Result := Used;
    Inc(Used);
    Nodes[Result].Kind := Kind;
    Nodes[Result].Slot := -1;
    Nodes[Result].Right := -1;
  end;

  procedure Capture(Id: Integer);
  begin
    if Peek<>'$' then Exit;
    Inc(P);
    if not (Peek in ['0'..'9']) then Bad;
    Nodes[Id].Slot := Ord(Peek)-48;
    Inc(P);
  end;

  function ReadChar: AnsiChar;
  var V,I: Integer;
  begin
    Result := Peek;
    Inc(P);
    if Result<>'\' then Exit;
    Result := Peek;
    if Result=#0 then Bad;
    Inc(P);
    case Result of
      'n': Result := #30;
      'l': Result := #10;
      'r': Result := #13;
      'e': Result := #27;
      'g': Result := #7;
      '0'..'7': begin
        V := Ord(Result)-48;
        for I := 1 to 2 do
        begin
          if not (Peek in ['0'..'7']) then Bad;
          V := V*8+Ord(Peek)-48;
          Inc(P);
        end;
        Result := AnsiChar(V and 255);
      end;
    end;
  end;

  function ReadSet: Integer;
  var Close,A,B: AnsiChar;
      Invert: Boolean;
  begin
    if Peek='[' then begin Close := ']'; Result := Add(ekSingle) end
    else begin Close := '}'; Result := Add(ekRepeat) end;
    Inc(P);
    Invert := Peek='^';
    if Invert then Inc(P);
    if Peek=Close then Bad;
    while Peek<>Close do
    begin
      if Peek=#0 then Bad;
      A := ReadChar;
      B := A;
      if (Peek='-') and (P<Length(Pattern)) and (Pattern[P+1]<>Close) then
      begin
        Inc(P);
        B := ReadChar;
        if B<A then begin Dec(P); Bad end;
      end;
      Nodes[Result].Chars := Nodes[Result].Chars+[A..B];
    end;
    Inc(P);
    if Invert then Nodes[Result].Chars := [#0..#255]-Nodes[Result].Chars;
  end;

  function Parse(Level,Depth: Integer): Integer;
  var Id,Child,Last: Integer;
      Op: AnsiChar;
  begin
    if Depth>64 then Bad;
    if Level<2 then
    begin
      Result := Parse(Level+1,Depth);
      if Level=0 then Op := '|' else Op := '&';
      if Peek=Op then
      begin
        Inc(P);
        if Level=0 then Id := Add(ekOr) else Id := Add(ekAnd);
        Nodes[Id].Left := Result;
        Child := Parse(Level,Depth+1);
        Nodes[Id].Right := Child;
        Result := Id;
      end;
      Exit;
    end;
    if Peek in ['^','('] then
    begin
      Op := Peek;
      Inc(P);
      if Op='^' then begin Result := Add(ekNot); Child := Parse(2,Depth+1) end
      else begin Result := Add(ekGroup); Child := Parse(0,Depth+1) end;
      Nodes[Result].Left := Child;
      if Op='(' then
      begin
        if Peek<>')' then Bad;
        Inc(P);
        Capture(Result);
      end
      else
      begin
        Nodes[Result].Slot := Nodes[Child].Slot;
        Nodes[Child].Slot := -1;
      end;
      Exit;
    end;
    Result := -1;
    Last := -1;
    while not (Peek in [#0,'(',')','|','&','^']) do
    begin
      case Peek of
        '*','?': begin
          if Peek='*' then Id := Add(ekRepeat) else Id := Add(ekSingle);
          Nodes[Id].Chars := [#0..#255];
          Inc(P);
        end;
        '[','{': Id := ReadSet;
        '$',']': begin Bad; Exit end;
      else
        Id := Add(ekLiteral);
        while not (Peek in [#0,'(',')','|','&','^','*','?','[',']','{','$']) do
          Nodes[Id].Text += ReadChar;
      end;
      Capture(Id);
      if Last<0 then Result := Id else Nodes[Last].Right := Id;
      Last := Id;
    end;
    if Result<0 then Bad;
  end;

begin
  Dispose;
  P := 1;
  Used := 0;
  ErrorPos := 0;
  try
    Root := Parse(0,0);
    if Peek<>#0 then Bad;
    SetLength(Nodes,Used);
    Result := True;
  except
    on EPattern do
    begin
      ErrorPos := P-1;
      Dispose;
      Result := False;
    end;
  end;
end;

function TExpression.Constant: Boolean;
var Id: Integer;
begin
  if Length(Nodes)=0 then Exit(False);
  Id := Root;
  while Nodes[Id].Kind=ekGroup do Id := Nodes[Id].Left;
  Result := (Nodes[Id].Kind=ekLiteral) and (Nodes[Id].Right<0);
end;

function TExpression.Test(Id: Integer; const S: RawByteString; Start: Integer; var Caps: TCaptures): Boolean;
var Saved: TCaptures;
    I,J,N,K,L,From,Slot: Integer;
    Possible: array of array of Boolean;
begin
  Saved := Caps;
  Slot := Nodes[Id].Slot;
  case Nodes[Id].Kind of
    ekOr,ekAnd: begin
      Result := Test(Nodes[Id].Left,S,Start,Caps);
      if Result=(Nodes[Id].Kind=ekAnd) then Result := Test(Nodes[Id].Right,S,Start,Caps);
    end;
    ekNot: begin Result := not Test(Nodes[Id].Left,S,Start,Caps); Caps := Saved end;
    ekGroup: Result := Test(Nodes[Id].Left,S,Start,Caps);
  else
    { For each suffix, store which starting positions can reach the end.
      Reconstruct the shortest matching '*' or repeated set as in regExpr.match0. }
    N := Length(S)-Start;
    K := Id;
    while Nodes[K].Right>=0 do Inc(K);
    if Int64(K-Id+2)*(N+1)>16*1024*1024 then Exit(False);
    SetLength(Possible,K-Id+2,N+1);
    Possible[K-Id+1,N] := True;
    for I := K downto Id do
    begin
      L := Length(Nodes[I].Text);
      for J := N downto 0 do
        case Nodes[I].Kind of
          ekLiteral: Possible[I-Id,J] := (J+L<=N) and Possible[I-Id+1,J+L] and
            (Copy(S,Start+J+1,L)=Nodes[I].Text);
          ekSingle: Possible[I-Id,J] := (J<N) and (S[Start+J+1] in Nodes[I].Chars) and Possible[I-Id+1,J+1];
          ekRepeat: Possible[I-Id,J] := Possible[I-Id+1,J] or
            ((J<N) and (S[Start+J+1] in Nodes[I].Chars) and Possible[I-Id,J+1]);
        end;
    end;
    if not Possible[0,0] then Exit(False);
    J := 0;
    for I := Id to K do
    begin
      From := J;
      case Nodes[I].Kind of
        ekLiteral: Inc(J,Length(Nodes[I].Text));
        ekSingle: Inc(J);
        ekRepeat: while not Possible[I-Id+1,J] do Inc(J);
      end;
      Slot := Nodes[I].Slot;
      if Slot>=0 then
      begin
        Caps[Slot].Offset := Start+From;
        Caps[Slot].Count := J-From;
      end;
    end;
    Exit(True);
  end;
  if not Result then Caps := Saved
  else if Slot>=0 then
  begin
    Caps[Slot].Offset := Start;
    Caps[Slot].Count := Length(S)-Start;
  end;
end;

function TExpression.Match(const S: RawByteString; Start: Integer): Boolean;
begin
  Captures := Default(TCaptures);
  Result := (Length(Nodes)>0) and (Start>=0) and (Start<=Length(S)) and Test(Root,S,Start,Captures);
end;

function TExpression.Substitute(const S,Model: RawByteString): RawByteString;
var I,N: Integer;
begin
  Result := '';
  I := 1;
  while I<=Length(Model) do
  begin
    if (Model[I]='\') and (I<Length(Model)) and (Model[I+1]='$') then
    begin Result += '$'; Inc(I,2) end
    else if (Model[I]='$') and (I<Length(Model)) and (Model[I+1] in ['0'..'9']) then
    begin
      N := Ord(Model[I+1])-48;
      Result += Copy(S,Captures[N].Offset+1,Captures[N].Count);
      Inc(I,2);
    end
    else begin Result += Model[I]; Inc(I) end;
  end;
end;
end.

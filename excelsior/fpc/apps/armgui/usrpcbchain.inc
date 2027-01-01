{ Connection lists accepted by both generations of Chain. The commands
  differ only in their storage and coordinate units. Expand quoted macros
  in one bounded buffer, never recursively into the input stream. }
const
  NameToken=#1;
  NumToken=#2;
type
  TIdent=array[0..16] of AnsiChar;
var
  Stem: PAnsiChar;
  Path: TBoardPath;
  ReadNew,Edit,Verbose,Trees: Boolean;
  Page: array[0..1023] of LongInt;
  Macro,Expansion: array[0..1023] of AnsiChar;
  Params: array[0..9,0..80] of AnsiChar;
  Position,InputSize,FilePos,Have,LineNo,MacroPos,Expanded,MacroLen: Integer;
  Token,Ch: AnsiChar;
  Value: Integer;
  Symbol: TIdent;
  Header: Boolean;

function Has(Letter: AnsiChar): Boolean;
begin
  Result:=tskArgs.HasFlag('-',Letter)
end;

procedure NL;
begin
  Text(#10)
end;

procedure Digits(N: Integer; Width: Integer=0);
begin
  Number(N,Width)
end;

function SameName(A,B: PAnsiChar): Boolean;
var I: Integer;
begin
  for I:=0 to 15 do begin
    if A[I]<>B[I] then Exit(False);
    if A[I]=#0 then Break
  end;
  Result:=True
end;

procedure EncodeLabel(Source,Dest: PAnsiChar);
var I: Integer; R: TCopyRequest;
begin
  R.Source:=Source;
  BIO.CopyOp(cmEncode,0,@R);
  I:=0;
  while (I<15) and (R.Target[I]<>#0) do begin Dest[I]:=R.Target[I]; Inc(I) end;
  Dest[I]:=#0
end;

procedure InputLine(Prompt: PAnsiChar; out Dest: TBoardPath);
var I,K: Integer;
begin
  Text(Prompt); I:=0;
  repeat
    BIO.CopyOp(cmFlush,0,nil);
    K:=BIO.CopyOp(cmReadKey,1,nil);
    if K<0 then StdIO.Fail('Unexpected end of input');
    case K of
      10,13,30: Break;
      8,127: if I>0 then Dec(I);
      21: I:=0;
    else
      if I=High(Dest) then Limit;
      Dest[I]:=Chr(K); Inc(I)
    end
  until False;
  Dest[I]:=#0
end;

function Confirm(Prompt: PAnsiChar): Boolean;
var Answer: TBoardPath;
begin
  {$ifdef LeoPWB}
  if Has('y') then Exit(True);
  {$endif}
  InputLine(Prompt,Answer);
  NL;
  Result:=Answer[0] in ['y','Y']
end;

procedure ChainError(Msg: PAnsiChar);
begin
  NL; Text('  ***** Line '); Digits(LineNo,3); Text('  0. ');
  Text(Msg); NL;
  BIO.CopyOp(cmStop,1,nil)
end;

procedure GetChar;
begin
  if Ch in [#10,#30] then begin
    Inc(LineNo);
    if LineNo and 15=0 then begin Digits(LineNo,4); Text(#13) end
  end;
  if MacroPos<Expanded then begin
    Ch:=Expansion[MacroPos]; Inc(MacroPos); Exit
  end;
  if Position=Have then begin
    if FilePos>=InputSize then begin
      {$ifdef LeoPWB}Ch:='$'{$else}Ch:=#0{$endif};
      Exit
    end;
    Have:=InputSize-FilePos;
    if Have>SizeOf(Page) then Have:=SizeOf(Page);
    ReadAt(@Path,FilePos,@Page,Have);
    Inc(FilePos,Have); Position:=0
  end;
  Ch:=PAnsiChar(@Page)[Position]; Inc(Position)
end;

procedure DefMacro;
begin
  if MacroPos<Expanded then ChainError('Nesting macro.');
  MacroLen:=0;
  GetChar;
  while Ch<>'"' do begin
    if (Ch=#0) or (MacroLen>=High(Macro)) then ChainError('Invalid macro.');
    Macro[MacroLen]:=Ch; Inc(MacroLen); GetChar
  end;
  GetChar
end;

procedure ExpandMacro;
var P,I,J: Integer;
  procedure Add(C: AnsiChar);
  begin
    if Expanded=Length(Expansion) then Limit;
    Expansion[Expanded]:=C; Inc(Expanded)
  end;
begin
  if MacroPos<Expanded then ChainError('Nesting macro.');
  GetChar;
  P:=0;
  while Ch<> '#' do begin
    while Ch=' ' do GetChar;
    if Ch='#' then Break;
    if P>9 then Limit;
    J:=0;
    while not (Ch in [' ','#']) do begin
      if Ch=#0 then ChainError('Missing #.');
      if J>=High(Params[P]) then Limit;
      Params[P,J]:=Ch; Inc(J); GetChar
    end;
    Params[P,J]:=#0; Inc(P)
  end;
  while P<10 do begin Params[P,0]:=#0; Inc(P) end;
  Expanded:=0; I:=0;
  while I<MacroLen do begin
    if Macro[I]<>'!' then Add(Macro[I])
    else begin
      Inc(I);
      if (I=MacroLen) or not (Macro[I] in ['0'..'9']) then ChainError('Invalid parameter.');
      P:=Ord(Macro[I])-48;
      J:=0;
      while Params[P,J]<>#0 do begin Add(Params[P,J]); Inc(J) end
    end;
    Inc(I)
  end;
  Add(#30); MacroPos:=0;
  GetChar
end;

procedure Scan;
var I: Integer;
begin
  repeat
    while Ch in [' ',#9,#10,#13,#30] do GetChar;
    Token:=Ch;
    case Ch of
      #0: Exit;
      '$',',',';','-',':','=': begin GetChar; Exit end;
      '"': DefMacro;
      '#': ExpandMacro;
      '0'..'9': begin
        Value:=0;
        repeat
          if Value>214748363 then ChainError('Illegal number.');
          Value:=10*Value+Ord(Ch)-48;
          GetChar
        until not (Ch in ['0'..'9']);
        Token:=NumToken; Exit
      end;
      'A'..'Z','a'..'z','^','_','.',#128..#254: begin
        I:=0;
        repeat
          if I<15 then begin Symbol[I]:=Ch; Inc(I) end;
          GetChar
        until not (Ch in ['A'..'Z','a'..'z','0'..'9','^','_','.','+','/','(',')',#128..#254]);
        Symbol[I]:=#0;
        Token:=NameToken; Exit
      end;
    else ChainError('Unknown char.') end
  until False
end;

function TakeNumber: Integer;
begin
  if Token<>NumToken then ChainError('Illegal number.');
  Result:=Value;
  Scan
end;

function Coord: Integer;
var N: Integer;
begin
  N:=TakeNumber;
  {$ifdef PCB_EXTENSION}
  if N>High(Integer) div 96 then ChainError('Illegal coordinates.');
  Result:=N*96 div 2500
  {$else}
  if N>High(Integer) div 960 then ChainError('Illegal coordinates.');
  Result:=N*960 div 25000
  {$endif}
end;

{$ifdef LeoPWB}
{$I usrpwbchain.inc}
{$else}
{$ifdef LegacyBoard}
{$I usrpcbconnections.inc}
{$else}
{$I usrpcbnets.inc}
{$endif}
{$endif}

procedure ReadConnection;
var Name,Part,Signal: TIdent;
    X,Y,Rotation,Cost,Pin,Id,Net: Integer;
begin
  if Token<>NameToken then ChainError('Illegal chip name.');
  Name:=Symbol; Scan;
  Part[0]:=#0; X:=-1; Y:=-1; Rotation:=-1; Cost:=-1;
  while Token in [':','-','='] do begin
    case Token of
      '-': begin
        Scan;
        if Token<>NameToken then ChainError('Illegal chip type.');
        Part:=Symbol; Scan
      end;
      ':': begin
        Scan; X:=Coord; Y:=Coord; Rotation:=TakeNumber
      end;
      '=': begin Scan; Cost:=TakeNumber end
    end
  end;
  Id:=FindChip(@Name,@Part);
  {$ifndef LeoPWB}SetLocation(Id,X,Y,Rotation,Cost);{$endif}
  while Token<>';' do begin
    if Token=',' then Scan;
    Pin:=TakeNumber;
    if (Pin<1) or (Pin>65536) then ChainError('Illegal pin no.');
    if Token<>'-' then ChainError('Must be - .');
    Scan;
    if Token<>NameToken then ChainError('Must be signal name.');
    Signal:=Symbol; Scan;
    Net:=FindNet(@Signal);
    {$ifndef LeoPWB}
    if not Header then begin
      Text('     chip       pin   signal'#10);
      Header:=True
    end;
    Field(@Name,15); Text(' '); Digits(Pin,3); Text(' '); Field(@Signal,15,True); NL;
    {$endif}
    ConnectPin(Id,Pin-1,Net)
  end;
  {$ifdef LeoPWB}SetLocation(Id,X,Y,Rotation,Cost);{$endif}
  Scan
end;

procedure ProcessFile;
var X,Y: Integer;
begin
  PathOf(Stem,'.con',Path);
  {$ifdef LeoPWB}Text('Model '); Text(@Path); NL;{$endif}
  InputSize:=UsrFileIO.FileSize(@Path);
  Position:=0; Have:=0; FilePos:=0; MacroPos:=0; Expanded:=0;
  MacroLen:=0; LineNo:=0; Ch:=#0; Header:=False;
  GetChar; Scan;
  if Token=':' then begin
    Scan; X:=Coord; Y:=Coord; SetDimensions(X,Y);
    if Token=';' then Scan
  end;
  while Token<>'$' do ReadConnection
end;

procedure ChainMain;
var Name: TIdent;
begin
  if (tskArgs.WordCount<>1) or Has('h') then begin
    {$ifdef LeoPWB}Text(#10'chn <stem> [-cvity]'#10);{$else}
    Text(#10'chain <file name> [-cvit]'#10);
    {$endif}
    Exit
  end;
  Stem:=tskArgs.WordAt(0);
  ReadNew:=Has('c'); Edit:=Has('i'); Verbose:=Has('v'); Trees:=Has('t');
  if ReadNew then begin
    if not Confirm('Create new model ?') then Exit;
    EncodeLabel(Stem,@Name);
    BlankBoard(@Name)
  end else LoadBoard;
  if ReadNew or Edit or not (Verbose or Trees) then begin
    ProcessFile;
    if Confirm('Write modified model ?') then SaveBoard
  end;
  if Verbose then ShowBoard;
  if Trees then ShowNets
end;

{ MX code and coSym v3 output. Keep the two streams separate so malformed
  input can never publish a partially compiled definition or program. }
procedure Compile(Input: PAnsiChar);
const
  { PM retains its project while invoking the compiler. }
  {$ifdef PM}
  MaxNames=512;
  MaxSource=96*1024;
  MaxOutput=64*1024;
  {$else}
  MaxNames=1024;
  MaxSource=160*1024;
  MaxOutput=96*1024;
  {$endif}
type
  TIdent=array[0..63] of AnsiChar;
  TDecl=record
    Name: TIdent;
    Value,Kind,Tag: Integer
  end;
  TExpr=record
    Value,Kind: Integer;
    Literal: Boolean
  end;
var
  Source: array[0..MaxSource-1] of AnsiChar;
  Buffer: array[0..MaxOutput-1] of Byte;
  Header: array[0..15] of Integer;
  Names: array[0..MaxNames-1] of TDecl;
  ProcPC: array[0..255] of Integer;
  Destination: TFilePath;
  Request: TCopyRequest;
  Token,ModuleName,Name: TIdent;
  Ch,Kind: AnsiChar;
  Size,Index,Line,Column,Len,OutPos,Global,Procs,Count,Stamp,Base,At,
    I,N,TypeNo,LastStore: Integer;
  Definition: Boolean;
  {$I usrgrammaroutput.inc}

  procedure CheckCode(Status: Integer);
  var R:TCopyRequest;
  begin
    if Status=0 then Exit;
    R.Source:=@Destination; BIO.CopyOp(cmCheck,Status,@R)
  end;

  procedure Report(Reason: PAnsiChar);
  begin
    Decimal(Line); Put('.'); Decimal(Column); Put(' '); Text(Reason); Text(' '#10); Flush;
    BIO.CopyOp(cmStop,1,nil)
  end;

  function Same(X,Y: PAnsiChar): Boolean;
  begin
    while (X^<>#0) and (X^=Y^) do begin Inc(X); Inc(Y) end;
    Result:=X^=Y^
  end;

  procedure CharNext;
  begin
    if Index>=Size then begin Ch:=#0; Exit end;
    Ch:=Source[Index]; Inc(Index);
    if Ch in [#10,#30] then begin Inc(Line); Column:=0 end else Inc(Column)
  end;

  function Peek: AnsiChar;
  begin
    if Index>=Size then Result:=#0 else Result:=Source[Index]
  end;

  procedure Scan;
  var Nested: Integer;
      Quote: AnsiChar;
    procedure Take;
    begin
      if Len=High(Token) then Report('Identifier too long');
      Token[Len]:=Ch; Inc(Len); CharNext
    end;
  begin
    repeat
      while (Ch<>#0) and (Ch<=' ') do CharNext;
      if (Ch='(') and (Peek='*') then begin
        CharNext; CharNext; Nested:=1;
        while Nested>0 do begin
          if Ch=#0 then Report('Unclosed comment');
          if (Ch='(') and (Peek='*') then begin Inc(Nested); CharNext end
          else if (Ch='*') and (Peek=')') then begin Dec(Nested); CharNext end;
          CharNext
        end
      end else if (Ch='-') and (Peek='-') then begin
        while not (Ch in [#0,#10,#30]) do CharNext
      end else Break
    until False;
    Len:=0; Kind:=Ch;
    if Ch in ['a'..'z','A'..'Z','_',#128..#255] then begin
      Kind:='I';
      while Ch in ['a'..'z','A'..'Z','0'..'9','_',#128..#255] do Take
    end else if Ch in ['0'..'9'] then begin
      Kind:='N';
      while Ch in ['0'..'9','A'..'F','a'..'f','h','H'] do Take
    end else if Ch in [#39,'"'] then begin
      Kind:='S'; Quote:=Ch; CharNext;
      while Ch<>Quote do begin
        if Ch in [#0,#10,#30] then Report('Unclosed string');
        Take
      end;
      CharNext
    end else if Ch<>#0 then begin
      Take;
      if (Kind in [':','<','>']) and (Ch='=') then Take
    end;
    Token[Len]:=#0
  end;

  function IsToken(Spelling: PAnsiChar): Boolean;
  begin
    Result:=Same(@Token,Spelling)
  end;

  function Accept(Spelling: PAnsiChar): Boolean;
  begin
    Result:=IsToken(Spelling);
    if Result then Scan
  end;

  procedure Expect(Spelling: PAnsiChar);
  begin
    if not Accept(Spelling) then begin
      Text('Expected '); Text(Spelling); Text(' at '); Report(@Token)
    end
  end;

  procedure GetName(out Ident: TIdent);
  var K: Integer;
  begin
    if Kind<>'I' then Report('Expected identifier');
    for K:=0 to Len do Ident[K]:=Token[K];
    Scan
  end;

  procedure WriteByte(B: Integer);
  begin
    if OutPos>=Length(Buffer) then Report('Destination is too large');
    Buffer[OutPos]:=Byte(B); Inc(OutPos)
  end;

  procedure WriteName(S: PAnsiChar);
  begin
    while S^<>#0 do begin WriteByte(Ord(S^)); Inc(S) end;
    WriteByte(0)
  end;

  procedure WriteWord(N: LongInt);
  begin
    WriteByte(N); WriteByte(N shr 8); WriteByte(N shr 16); WriteByte(N shr 24)
  end;

  procedure PackedInt(Value: Integer);
  begin
    case Value of
      -120..127: WriteByte(Value+128);
      128..255: begin WriteByte(0); WriteByte(Value) end;
      -255..-121: begin WriteByte(1); WriteByte(-Value) end;
      256..65535: begin WriteByte(2); WriteByte(Value); WriteByte(Value shr 8) end
    else WriteByte(3); WriteWord(Value) end
  end;

  procedure Align(Fill: Integer);
  begin
    while OutPos and 3<>0 do WriteByte(Fill)
  end;

  function Find(Key: PAnsiChar): Integer;
  var K: Integer;
  begin
    for K:=Count-1 downto 0 do if Same(@Names[K].Name,Key) then Exit(K);
    Result:=-1
  end;

  procedure Declare(const Ident: TIdent; Tag,TypeTag,Value: Integer);
  var K: Integer;
  begin
    if Find(@Ident)>=0 then Report('Duplicate declaration');
    if Count=Length(Names) then Report('Too many names');
    K:=0;
    repeat
      Names[Count].Name[K]:=Ident[K]; Inc(K)
    until Ident[K-1]=#0;
    Names[Count].Tag:=Tag; Names[Count].Value:=Value; Names[Count].Kind:=TypeTag;
    Inc(Count);
    if Definition then begin
      WriteByte(Tag); WriteName(@Ident); PackedInt(TypeTag);
      case Tag of
        $34: PackedInt(Value);
        $35: begin PackedInt(0); PackedInt(Value) end;
      else PackedInt(Value) end
    end
  end;

  function Scalar: Integer;
  var V: Integer;
  begin
    if IsToken('INTEGER') then Result:=3
    else if IsToken('CHAR') then Result:=4
    else if IsToken('BOOLEAN') then Result:=6
    else if IsToken('BITSET') then Result:=7
    else if IsToken('WORD') then Result:=2
    else if IsToken('ADDRESS') then Result:=1
    else if IsToken('REAL') then Result:=5
    else begin
      V:=Find(@Token);
      if (V<0) or (Names[V].Tag<>$36) then Report('Unknown type');
      Result:=Names[V].Kind
    end;
    Scan
  end;

  procedure EmitLiteral(V: Integer);
  begin
    if Cardinal(V)<=15 then WriteByte(V)
    else if Cardinal(V)<256 then begin WriteByte($10); WriteByte(V) end
    else if Cardinal(V)<65536 then begin WriteByte($11); WriteByte(V); WriteByte(V shr 8) end
    else begin WriteByte($12); WriteWord(V) end
  end;

  procedure GlobalOp(Opcode,Slot: Integer);
  begin
    { An adjacent read of a just-assigned global can borrow the top
      of stack. Branch targets and procedure boundaries clear LastStore. }
    if (Opcode=$40) and (Slot<16) and (LastStore=OutPos-1) and
       (Buffer[LastStore]=$50+Slot) then begin
      Dec(OutPos); WriteByte($B5); WriteByte($50+Slot);
      LastStore:=-1; Exit
    end;
    if (Opcode=$50) and (Slot<16) then LastStore:=OutPos;
    if Slot<16 then WriteByte(Opcode+Slot)
    else begin WriteByte(Opcode-31); WriteByte(Slot) end
  end;

  procedure Generate(const E: TExpr);
  begin
    if E.Literal then EmitLiteral(E.Value)
  end;

  function Expression(MinLevel: Integer): TExpr;
  var X,Y:TExpr;
      Depth,Digit,Num,Radix,Limit,BinaryOp,Rank: Integer;
      Sign: Boolean;
  begin
    if MinLevel>200 then Report('Expression too deep');
    X.Literal:=True; X.Kind:=3; X.Value:=0;
    if Kind='N' then begin
      Radix:=10; Limit:=Len;
      if Token[Len-1] in ['h','H'] then begin Radix:=16; Dec(Limit) end
      else if Token[Len-1] in ['c','b'] then begin
        if Token[Len-1]='c' then X.Kind:=4;
        Radix:=8; Dec(Limit)
      end;
      for Num:=0 to Limit-1 do begin
        Digit:=Ord(Token[Num])-48;
        if Token[Num]>='a' then Digit:=Ord(Token[Num])-87
        else if Token[Num]>='A' then Digit:=Ord(Token[Num])-55;
        if (Digit>=Radix) or (Digit<0) then Report('Illegal number');
        case Radix of
          10: if (Cardinal(X.Value)>429496729) or ((Cardinal(X.Value)=429496729) and (Digit>5)) then Report('Number too large');
          16: if Cardinal(X.Value)>$FFFFFFF then Report('Number too large');
          8: if Cardinal(X.Value)>$1FFFFFFF then Report('Number too large')
        end;
        X.Value:=X.Value*Radix+Digit
      end;
      if (X.Kind=4) and (Cardinal(X.Value)>255) then Report('Illegal character');
      Scan
    end else if (Kind='S') and (Len=1) then begin X.Value:=Ord(Token[0]); X.Kind:=4; Scan end
    else if IsToken('TRUE') or IsToken('FALSE') then begin X.Kind:=6; X.Value:=Ord(IsToken('TRUE')); Scan end
    else if Accept('(') then begin X:=Expression(MinLevel+8); Expect(')') end
    else if Accept('-') then begin
      X:=Expression(MinLevel+4);
      if X.Literal then X.Value:=-X.Value else WriteByte($A7)
    end else if Kind='I' then begin
      Num:=Find(@Token);
      if Num<0 then Report('Unknown identifier');
      X.Value:=Names[Num].Value; X.Kind:=Names[Num].Kind;
      if Names[Num].Tag=$34 then begin
        if Definition then Report('Expected constant');
        X.Literal:=False; GlobalOp($40,X.Value)
      end else if Names[Num].Tag<>$30 then Report('Expected expression');
      Scan
    end else Report('Illegal expression');
    Depth:=MinLevel and 7;
    while True do begin
      Rank:=0;
      if IsToken('+') then begin Rank:=2; BinaryOp:=$88 end
      else if IsToken('-') then begin Rank:=2; BinaryOp:=$89 end
      else if IsToken('*') then begin Rank:=3; BinaryOp:=$8A end
      else if IsToken('=') then begin Rank:=1; BinaryOp:=$A4 end
      else if IsToken('#') then begin Rank:=1; BinaryOp:=$A5 end
      else if IsToken('>') then begin Rank:=1; BinaryOp:=$A2 end
      else if IsToken('<') then begin Rank:=1; BinaryOp:=$A0 end
      else if IsToken('<=') then begin Rank:=1; BinaryOp:=$A1 end
      else if IsToken('>=') then begin Rank:=1; BinaryOp:=$A3 end
      else if IsToken('OR') then begin Rank:=2; BinaryOp:=$A8 end
      else if IsToken('&') then begin Rank:=3; BinaryOp:=$A9 end;
      if Rank<=Depth then Break;
      Scan; Sign:=X.Literal;
      Num:=OutPos;
      Generate(X);
      Y:=Expression((MinLevel and not 7)+8+Rank);
      if Sign and Y.Literal then begin
        OutPos:=Num;
        case BinaryOp of
          $88: Inc(X.Value,Y.Value);
          $89: Dec(X.Value,Y.Value);
          $8A: X.Value:=X.Value*Y.Value;
          $A0: X.Value:=Ord(X.Value<Y.Value);
          $A1: X.Value:=Ord(X.Value<=Y.Value);
          $A2: X.Value:=Ord(X.Value>Y.Value);
          $A3: X.Value:=Ord(X.Value>=Y.Value);
          $A4: X.Value:=Ord(X.Value=Y.Value);
          $A5: X.Value:=Ord(X.Value<>Y.Value);
          $A8: X.Value:=X.Value or Y.Value;
          $A9: X.Value:=X.Value and Y.Value
        end
      end else begin
        if X.Literal and (X.Value=0) and (BinaryOp=$88) then OutPos:=Num;
        if (BinaryOp=$8A) and Y.Literal and (Y.Value=2) then begin
          WriteByte($B5); WriteByte($88)
        end else begin
          Generate(Y);
          if not (X.Literal and (X.Value=0) and (BinaryOp=$88)) then WriteByte(BinaryOp)
        end;
        X.Literal:=False
      end;
      if Rank=1 then X.Kind:=6
    end;
    Result:=X
  end;

  procedure Jump(At,ToPosition,JumpOp: Integer);
  var D: Integer;
  begin
    LastStore:=-1;
    if (At<0) or (At>Length(Buffer)-2) then Report('Code too long');
    D:=ToPosition-(At+2);
    if D<0 then begin D:=-D; Inc(JumpOp,4) end;
    if D>255 then Report('Branch out of range');
    Buffer[At]:=JumpOp; Buffer[At+1]:=D
  end;

  procedure Statements(Depth: Integer);
  var LoopAt,Cond,Skip,Slot: Integer;
      E: TExpr;
      Decrement: Boolean;
  begin
    if Depth>32 then Report('Statements too deeply nested');
    while not (IsToken('END') or IsToken('ELSE') or IsToken('UNTIL')) do begin
      if Accept('WHILE') then begin
        LastStore:=-1; LoopAt:=OutPos; E:=Expression(0); Generate(E); Expect('DO');
        Cond:=OutPos; WriteByte(0); WriteByte(0);
        Statements(Depth+1); Expect('END');
        Jump(OutPos,LoopAt,$1B); Inc(OutPos,2);
        Jump(Cond,OutPos,$1A)
      end else if Accept('IF') then begin
        E:=Expression(0); Generate(E); Expect('THEN');
        Cond:=OutPos; WriteByte(0); WriteByte(0);
        Statements(Depth+1);
        if Accept('ELSE') then begin
          Skip:=OutPos; WriteByte(0); WriteByte(0);
          Jump(Cond,OutPos,$1A);
          Statements(Depth+1); Jump(Skip,OutPos,$1B)
        end else Jump(Cond,OutPos,$1A);
        Expect('END')
      end else if Accept('REPEAT') then begin
        LastStore:=-1; LoopAt:=OutPos; Statements(Depth+1); Expect('UNTIL');
        E:=Expression(0); Generate(E); Jump(OutPos,LoopAt,$1A); Inc(OutPos,2)
      end else if IsToken('INC') or IsToken('DEC') then begin
        Decrement:=IsToken('DEC'); Scan; Expect('(');
        Slot:=Find(@Token);
        if (Slot<0) or (Names[Slot].Tag<>$34) then Report('Expected variable');
        WriteByte($15); WriteByte(Names[Slot].Value); Scan;
        if Accept(',') then begin
          E:=Expression(0); Generate(E); WriteByte($E6+Ord(Decrement))
        end else WriteByte($E4+Ord(Decrement));
        Expect(')')
      end else if Kind='I' then begin
        Slot:=Find(@Token);
        if Slot<0 then Report('Unknown identifier');
        Scan;
        case Names[Slot].Tag of
          $34: begin
            Expect(':='); E:=Expression(0); Generate(E); GlobalOp($50,Names[Slot].Value)
          end;
          $35: begin
            if Accept('(') then Expect(')');
            if Names[Slot].Value<=15 then WriteByte($D0+Names[Slot].Value)
            else begin WriteByte($CF); WriteByte(Names[Slot].Value) end
          end
        else Report('Expected variable or procedure') end
      end else if Kind<>';' then Report('Expected statement');
      if not Accept(';') then Break
    end
  end;

  procedure Variables;
  var First,K,TypeCode: Integer;
      LabelName: TIdent;
  begin
    while (Kind='I') and not (IsToken('END') or IsToken('BEGIN') or IsToken('CONST') or
          IsToken('TYPE') or IsToken('PROCEDURE') or IsToken('VAR')) do begin
      First:=Count;
      repeat
        GetName(LabelName);
        if (Count=MaxNames) or (Global=255) then Report('Too many variables');
        if Find(@LabelName)>=0 then Report('Duplicate variable');
        Names[Count].Name:=LabelName;
        Inc(Count); Inc(Global)
      until not Accept(',');
      Expect(':'); TypeCode:=Scalar; Expect(';');
      for K:=First to Count-1 do begin
        Names[K].Tag:=$34; Names[K].Kind:=TypeCode; Names[K].Value:=K-First+Global-(Count-First)-Ord(Definition);
        if Definition then begin
          WriteByte($34); WriteName(@Names[K].Name); PackedInt(TypeCode);
          PackedInt(0); PackedInt(Names[K].Value); PackedInt(0)
        end
      end
    end
  end;

  procedure ProcessProcedure;
  var NArgs,ReturnType,Group,Ordinal,N: Integer;
      Formals: array[0..63] of Integer;
      Id: TIdent;
  begin
    GetName(Id); NArgs:=0;
    if Accept('(') then begin
      if not IsToken(')') then repeat
        Group:=NArgs;
        repeat
          if NArgs>=High(Formals) then Report('Too many parameters');
          GetName(Name); Inc(NArgs)
        until not Accept(',');
        Expect(':'); N:=Scalar;
        while Group<NArgs do begin Formals[Group]:=N; Inc(Group) end
      until not Accept(';');
      Expect(')')
    end;
    ReturnType:=0;
    if Accept(':') then ReturnType:=Scalar;
    Expect(';');
    if Procs=256 then Report('Too many procedures');
    Ordinal:=Procs; Inc(Procs);
    if Definition then begin
      WriteByte($40); WriteByte(0);
      for N:=NArgs-1 downto 0 do begin PackedInt(Formals[N]); PackedInt(3+NArgs-N); PackedInt(0) end;
      WriteByte($27); if ReturnType<>0 then begin Buffer[OutPos-1]:=$28; PackedInt(ReturnType) end;
      Declare(Id,$35,TypeNo,Ordinal); Inc(TypeNo)
    end else begin
      if (NArgs>0) or (ReturnType<>0) then Report('Parameters in program procedures are unsupported');
      Declare(Id,$35,0,Ordinal); ProcPC[Ordinal]:=OutPos-Base;
      if Accept('BEGIN') then Statements(0);
      Expect('END');
      if not Same(@Id,@Token) then Report('Wrong procedure name');
      Scan; Expect(';'); WriteByte($CA)
    end
  end;

  procedure UnitBody;
  var E:TExpr;
      I,N,Tag: Integer;
      A:TIdent;
  begin
    Definition:=Accept('DEFINITION');
    Expect('MODULE'); GetName(ModuleName); Expect(';');
    if Definition then begin
      OutPos:=20; WriteByte($50); WriteName(@ModuleName); WriteName('Modula-X');
      PackedInt(Stamp); WriteByte(0); PackedInt(0)
    end else begin
      OutPos:=64; WriteName(@ModuleName); Align(0); Base:=OutPos;
      for N:=1 to 256 do WriteWord(0)
    end;
    while not (IsToken('BEGIN') or IsToken('END')) do begin
      if IsToken('CONST') or IsToken('TYPE') then begin
        if IsToken('CONST') then Tag:=$30 else Tag:=$36;
        Scan;
        while (Kind='I') and not (IsToken('BEGIN') or IsToken('END') or
          IsToken('PROCEDURE') or IsToken('CONST') or IsToken('TYPE') or IsToken('VAR')) do begin
          GetName(A); Expect('=');
          if Tag=$30 then begin
            E:=Expression(0);
            if not E.Literal then Report('Expected constant');
            Declare(A,Tag,E.Kind,E.Value)
          end else Declare(A,Tag,Scalar,0);
          Expect(';')
        end
      end else if Accept('VAR') then Variables
      else if Accept('PROCEDURE') then ProcessProcedure
      else if IsToken('IMPORT') or IsToken('FROM') then Report('Missing or unsupported imports')
      else Report('Expected declaration')
    end;
    if Definition then begin
      WriteByte($54); PackedInt(0); WriteByte($56); PackedInt(Procs); PackedInt(Global); WriteByte($FD)
    end else begin
      ProcPC[0]:=OutPos-Base;
      if Accept('BEGIN') then Statements(0);
      WriteByte(0); WriteByte($CA); Align($FF)
    end;
    Expect('END');
    if not Same(@ModuleName,@Token) then Report('Incorrect module name');
    Scan; Expect('.');
    if Kind<>#0 then Report('Unexpected token');
    if Definition then begin
      WithSuffix(@ModuleName,'.sym',Destination);
      Header[0]:=$4D5953FF; Header[1]:=3; Header[2]:=20; Header[3]:=Stamp; Header[4]:=-1;
      for I:=0 to 4 do PInteger(@Buffer)[I]:=Header[I]
    end else begin
      WithSuffix(@ModuleName,'.cod',Destination);
      N:=(256-Procs)*4;
      for I:=Base+1024 to OutPos-1 do Buffer[I-N]:=Buffer[I];
      Dec(OutPos,N);
      for I:=0 to Procs-1 do PInteger(@Buffer[Base])[I]:=ProcPC[I]-N;
      Header[0]:=$02000102; Header[1]:=Stamp; Header[2]:=Stamp;
      Header[3]:=(Base-64) shr 2; Header[4]:=(OutPos-Base) shr 2;
      Header[7]:=Global+1; Header[8]:=1; Header[9]:=Procs; Header[12]:=$786D;
      for I:=0 to 15 do PInteger(@Buffer)[I]:=Header[I]
    end
  end;

begin
  Used:=0;
  Text('                  Modula X  v0.993 /03-Nov-91/  "'); Text(Input); Text('"'#10); Flush;
  Size:=UsrFileIO.FileSize(Input,Length(Source));
  Index:=0; Line:=1; Column:=0; Ch:=#0;
  while Index<Size do begin
    N:=Size-Index; if N>65536 then N:=65536;
    ReadAt(Input,Index,@Source[Index],N); Inc(Index,N)
  end;
  LastStore:=-1;
  Count:=0; Global:=2; Procs:=1; TypeNo:=32; OutPos:=0;
  for I:=0 to High(Header) do Header[I]:=0;
  Stamp:=osKernel.ClockOp(clkUptime,0,nil);
  Index:=0; CharNext; Scan;
  UnitBody;
  I:=64;
  while I<Line do begin
    Decimal(I,4); Text('  no errors   Modula X  v0.993 /03-Nov-91/  "');
    Text(Input); Text('"'#10); Inc(I,64)
  end;
  if Same(Input,@Destination) then Report('Destination would replace source');
  Request.Source:=@Destination;
  CheckCode(BIO.CopyOp(cmBeginReplace,OutPos,@Request));
  Request.Offset:=0;
  while Request.Offset<OutPos do begin
    Request.Count:=OutPos-Request.Offset;
    if Request.Count>copyChunk then Request.Count:=copyChunk;
    Request.Data:=@Buffer[Request.Offset];
    CheckCode(BIO.CopyOp(cmWrite,0,@Request)); Inc(Request.Offset,Request.Count)
  end;
  CheckCode(BIO.CopyOp(cmCommitReplace,0,@Request));
  if Column=0 then Dec(Line);
  Text(' lines '); Decimal(Line); Text('   time  ');
  I:=osKernel.ClockOp(clkUptime,0,nil)-Stamp;
  if I<=0 then I:=1;
  Decimal(I,2,'0');
  Text('cp + 00io   "'); Text(@Destination); Put('"');
  if not Definition then begin Put(' '); Decimal(Header[4]-Procs); Text(' words') end;
  EndLine
end;

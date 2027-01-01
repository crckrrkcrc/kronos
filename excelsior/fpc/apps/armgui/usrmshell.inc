{$mode objfpc}{$H+}{$B-}{$J-}
uses ExArmCopy, StdIO, tskArgs, tskEnv, BIO;

{ Both source editions have the same script syntax. The interpreter stays in
  the program. Only complete commands go to the caller's shell context. }
procedure Run;
const
  MaxScript=256*1024;
  MaxDepth=48;
type
  TSymbol=(syCmd,syIf,syThen,syElse,syEnd,syWhile,syDo,syRepeat,syUntil,
           syLoop,syExit,syHalt,syOpen,syClose,syEOF);
  TOperand=record
    Numeric: Boolean;
    Number: LongInt;
    Value: array[0..1023] of AnsiChar
  end;
{$I usrtextio.inc}
var
  Script: array[0..MaxScript div 4-1] of Cardinal;
  Line: TName;
  Text,ScriptName: PAnsiChar;
  Size,Pos,ArgBase,Depth,HaltCode: Integer;
  Stopped: Boolean;

  procedure Bad(Reason: PAnsiChar);
  var I,Row: Integer;
  begin
    Row:=1;
    for I:=0 to Pos-1 do if Text[I] in [#10,#30] then Inc(Row);
    Print('mshell: line '); StdIO.WriteNumber(Row); Print(': '); Error(Reason)
  end;

  procedure Skip;
  begin
    while Pos<Size do
      if Text[Pos] in [' ',#9,#10,#13,#30,';'] then Inc(Pos)
      else if Text[Pos]='%' then begin
        while (Pos<Size) and not (Text[Pos] in [#10,#13,#30]) do Inc(Pos)
      end else Exit
  end;

  function Token: TSymbol;
  const Keys: array[syIf..syHalt] of PAnsiChar=
         ('IF','THEN','ELSE','END','WHILE','DO','REPEAT','UNTIL','LOOP','EXIT','HALT');
  var I,J: Integer;
      C: AnsiChar;
      Op: TSymbol;
  begin
    Skip;
    if Pos>=Size then Exit(syEOF);
    if Text[Pos]='(' then begin Inc(Pos); Exit(syOpen) end;
    if Text[Pos]=')' then begin Inc(Pos); Exit(syClose) end;
    for Op:=syIf to syHalt do begin
      I:=Pos; J:=0;
      while (I<Size) and (Keys[Op][J]<>#0) do begin
        C:=Text[I];
        if C in ['a'..'z'] then C:=AnsiChar(Ord(C)-32);
        if C<>Keys[Op][J] then Break;
        Inc(I); Inc(J)
      end;
      if (Keys[Op][J]=#0) and ((I=Size) or (Text[I] in [' ',#9,#10,#13,#30,';','(',')'])) then begin
        Pos:=I; Exit(Op)
      end
    end;
    Result:=syCmd
  end;

  function Command(Active,Grouped: Boolean): Integer;
  var N,Idx: Integer;
      C: AnsiChar;
      S: PAnsiChar;

    procedure Add(Ch: AnsiChar);
    begin
      if N=High(Line) then Bad('command too long');
      Line[N]:=Ch; Inc(N)
    end;

  begin
    N:=0;
    while Pos<Size do begin
      C:=Text[Pos];
      if (C in [#10,#13,#30,';']) or (Grouped and (C=')')) then Break;
      Inc(Pos);
      if (C='\') and (Pos<Size) and (Text[Pos] in ['$',';','\',')']) then begin
        C:=Text[Pos]; Inc(Pos)
      end else if (C='$') and (Pos<Size) and (Text[Pos] in ['1'..'9']) then begin
        Idx:=ArgBase+Ord(Text[Pos])-49; Inc(Pos);
        if Idx<tskArgs.Argc then begin
          S:=tskArgs.Arg(Idx);
          while S^<>#0 do begin
            { Supply the bytes as a token, without introducing redirects,
              quotes or another command from a positional argument. }
            if S^ in [' ',#9,'\','"','''','<','>','&',';','$'] then Add('\');
            Add(S^); Inc(S)
          end
        end;
        Continue
      end;
      Add(C)
    end;
    while (N>0) and (Line[N-1] in [' ',#9]) do Dec(N);
    Line[N]:=#0;
    if Active and (N>0) then Result:=Service(cmCommand,@Line)
    else Result:=0
  end;

  function Block(Active,Grouped,InLoop: Boolean; out LastResult: Integer): TSymbol; forward;

  function Operand(Active: Boolean): TOperand;
  var Start,N: Integer;
      Name: array[0..255] of AnsiChar;
      S: PAnsiChar;
      Sep: AnsiChar;
      Stop: TSymbol;
  begin
    Skip;
    if Pos>=Size then Bad('condition expected');
    Result.Numeric:=False;
    N:=0;
    case Text[Pos] of
      '0'..'9': begin
        Result.Numeric:=True; Result.Number:=0;
        while (Pos<Size) and (Text[Pos] in ['0'..'9']) do begin
          if (Result.Number>214748364) or ((Result.Number=214748364) and (Text[Pos]>'7')) then
            Bad('number too large');
          Result.Number:=Result.Number*10+Ord(Text[Pos])-48; Inc(Pos)
        end
      end;
      '(': begin
        Inc(Pos);
        Result.Numeric:=True;
        Stop:=Block(Active,True,False,Result.Number);
        if Stop<>syClose then Bad('missing )')
      end;
      '"','''': begin
        Sep:=Text[Pos]; Inc(Pos);
        while (Pos<Size) and (Text[Pos]<>Sep) do begin
          if N=High(Result.Value) then Bad('string too long');
          Result.Value[N]:=Text[Pos]; Inc(Pos); Inc(N)
        end;
        if Pos=Size then Bad('unclosed quote');
        Inc(Pos)
      end;
      '$': begin
        Inc(Pos); Start:=Pos;
        while (Pos<Size) and not (Text[Pos] in [' ',#9,#13,#10,#30,';',')','=','<','>']) do Inc(Pos);
        if (Pos=Start) or (Pos-Start>High(Name)) then Bad('illegal parameter');
        for N:=0 to Pos-Start-1 do Name[N]:=Text[Start+N];
        Name[Pos-Start]:=#0;
        S:=nil;
        if (Name[0] in ['1'..'9']) and (Name[1]=#0) then begin
          N:=ArgBase+Ord(Name[0])-49;
          if N<tskArgs.Argc then S:=tskArgs.Arg(N)
        end else if not tskEnv.GetEnv(@Name,S,N) then S:=nil;
        N:=0;
        if S<>nil then while S[N]<>#0 do begin
          if N=High(Result.Value) then Bad('parameter too long');
          Result.Value[N]:=S[N]; Inc(N)
        end
      end
    else Bad('expected string, parameter, status or number') end;
    Result.Value[N]:=#0
  end;

  function Condition(Active: Boolean): Boolean;
  var Left,Right: TOperand;
      Op: AnsiChar;
      OrEqual: Boolean;
      I,Order: Integer;
  begin
    Left:=Operand(Active);
    Skip;
    if (Pos>=Size) or not (Text[Pos] in ['=','#','<','>']) then Bad('comparison expected');
    Op:=Text[Pos]; Inc(Pos);
    OrEqual:=(Op in ['<','>']) and (Pos<Size) and (Text[Pos]='=');
    if OrEqual then Inc(Pos);
    Right:=Operand(Active);
    if Left.Numeric<>Right.Numeric then Bad('incompatible operands');
    if Left.Numeric then begin
      if Left.Number<Right.Number then Order:=-1
      else if Left.Number>Right.Number then Order:=1 else Order:=0
    end else begin
      I:=0;
      while (Left.Value[I]<>#0) and (Left.Value[I]=Right.Value[I]) do Inc(I);
      Order:=Ord(Left.Value[I])-Ord(Right.Value[I])
    end;
    case Op of
      '=': Result:=Order=0;
      '#': Result:=Order<>0;
      '<': Result:=(Order<0) or (OrEqual and (Order=0));
      '>': Result:=(Order>0) or (OrEqual and (Order=0))
    end
  end;

  function Block(Active,Grouped,InLoop: Boolean; out LastResult: Integer): TSymbol;
  var Op,Closing: TSymbol;
      Mark,Status: Integer;
      Test,Leaving: Boolean;
  begin
    if Depth=MaxDepth then Bad('nesting too deep');
    Inc(Depth); LastResult:=0; Leaving:=False;
    while not Stopped do begin
      Op:=Token;
      case Op of
        syCmd: LastResult:=Command(Active,Grouped);
        syOpen: begin
          Closing:=Block(Active,True,InLoop,LastResult);
          if Closing<>syClose then Bad('missing )')
        end;
        syIf: begin
          Test:=Condition(Active);
          if Token<>syThen then Bad('THEN expected');
          Closing:=Block(Active and Test,Grouped,InLoop,Status);
          if Test then LastResult:=Status;
          if Closing=syElse then begin
            Closing:=Block(Active and not Test,Grouped,InLoop,Status);
            if not Test then LastResult:=Status
          end;
          if (Closing<>syEnd) and not Stopped then Bad('END expected')
        end;
        syWhile,syRepeat,syLoop: begin
          Mark:=Pos;
          repeat
            Pos:=Mark;
            Test:=True;
            if Op=syWhile then begin
              Test:=Condition(Active);
              if Token<>syDo then Bad('DO expected')
            end;
            Closing:=Block(Active and Test,Grouped,Op=syLoop,LastResult);
            if Stopped then Break;
            if Op=syRepeat then begin
              if Closing<>syUntil then Bad('UNTIL expected');
              Test:=not Condition(Active)
            end else if Closing<>syEnd then Bad('END expected')
          until not Active or not Test or (LastResult<0)
        end;
        syExit: begin
          if not InLoop then Bad('EXIT out of LOOP');
          if Active then begin Active:=False; Leaving:=True end
        end;
        syHalt: begin
          Skip;
          if (Pos<Size) and (Text[Pos]='(') then begin
            Inc(Pos); Skip;
            if (Pos<Size) and (Text[Pos] in ['0'..'9']) then begin
              Status:=0;
              while (Pos<Size) and (Text[Pos] in ['0'..'9']) do begin
                if Status>25 then Bad('HALT status out of range');
                Status:=Status*10+Ord(Text[Pos])-48; Inc(Pos)
              end;
              Skip;
              if (Pos>=Size) or (Text[Pos]<>')') then Bad('missing )');
              Inc(Pos)
            end else if Block(Active,True,False,Status)<>syClose then Bad('missing )')
          end else Status:=0;
          if Active then begin HaltCode:=Status; Stopped:=True end
        end;
      else Break end
    end;
    if Leaving then LastResult:=-1;
    Dec(Depth);
    Result:=Op
  end;

var
  Got,K,ReturnValue: Integer;
  ScriptPath: PAnsiChar;
begin
  ScriptPath:=nil;
  ArgBase:=0;
  if (tskArgs.Argc>0) and (tskArgs.Arg(0)[0]='<') then begin
    ScriptPath:=tskArgs.Arg(0)+1; ArgBase:=1
  end else if not tskEnv.GetEnv('STDIN',ScriptName,K) or (K=0) then begin
    Print('  "mshell" - command files interpreting utility (c) KRONOS'#10+
      'usage:'#10'   mshell <command_file_name { argument }'#10#10+
      '                           Hady, Oct 17 1990.'#10);
    Exit
  end;
  if BIO.OpenInput(ScriptPath)<>0 then Error('command file expected');
  Text:=@Script; Size:=0;
  repeat
    if Size=SizeOf(Script) then Error('command file too large');
    Got:=BIO.ReadInput(@Script[Size shr 2],4096);
    if Got<0 then Error('script read error');
    if Got>0 then begin
      if Size and 3<>0 then Error('short script read');
      Inc(Size,Got)
    end
  until Got<4096;
  BIO.CloseInput;
  Pos:=0;
  for K:=0 to Size-1 do if Text[K]=#0 then begin Pos:=K; Bad('zero byte in script') end;
  Depth:=0; HaltCode:=0; Pos:=0; Stopped:=False;
  if (Block(True,False,False,ReturnValue)<>syEOF) and not Stopped then Bad('unexpected keyword');
  if HaltCode<>0 then Service(cmStop,nil,HaltCode)
end;

begin
  Run
end.

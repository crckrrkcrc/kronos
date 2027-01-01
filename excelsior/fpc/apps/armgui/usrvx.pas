program UsrVx;
{$mode objfpc}{$H+}{$B-}{$J-}
uses ExArmCopy, ExArmFile, ExArmGrammar, ExArmClock, UsrFileIO,
     StdIO, tskArgs, BIO, osKernel;

{ defCodes.d lists the Kronos mnemonics. The procedure table points into
  the code in bytes; module sections are counted in 32-bit words. }
procedure Run;
const
  OpName: array[Byte] of PAnsiChar=(
    'LI0','LI1','LI2','LI3','LI4','LI5','LI6','LI7',
    'LI8','LI9','LI0A','LI0B','LI0C','LI0D','LI0E','LI0F',
    'LIB','LID','LIW','LIN','LLA','LGA','LSA','LEA',
    'JFLC','JFL','JFSC','JFS','JBLC','JBL','JBSC','JBS',
    'LLW','LGW','LEW','LSW','LLW4','LLW5','LLW6','LLW7',
    'LLW8','LLW9','LLW0A','LLW0B','LLW0C','LLW0D','LLW0E','LLW0F',
    'SLW','SGW','SEW','SSW','SLW4','SLW5','SLW6','SLW7',
    'SLW8','SLW9','SLW0A','SLW0B','SLW0C','SLW0D','SLW0E','SLW0F',
    'LXB','LXW','LGW2','LGW3','LGW4','LGW5','LGW6','LGW7',
    'LGW8','LGW9','LGW0A','LGW0B','LGW0C','LGW0D','LGW0E','LGW0F',
    'SXB','SXW','SGW2','SGW3','SGW4','SGW5','SGW6','SGW7',
    'SGW8','SGW9','SGW0A','SGW0B','SGW0C','SGW0D','SGW0E','SGW0F',
    'LSW0','LSW1','LSW2','LSW3','LSW4','LSW5','LSW6','LSW7',
    'LSW8','LSW9','LSW0A','LSW0B','LSW0C','LSW0D','LSW0E','LSW0F',
    'SSW0','SSW1','SSW2','SSW3','SSW4','SSW5','SSW6','SSW7',
    'SSW8','SSW9','SSW0A','SSW0B','SSW0C','SSW0D','SSW0E','SSW0F',
    'RESET','QUIT','GETM','SETM','TRAP','TRA','TR','IDLE',
    'ADD','SUB','MUL','DIV','SHL','SHR','ROL','ROR',
    'IO0','IO1','IO2','IO3','IO4','RCMP','WMV','BMV',
    'FADD','FSUB','FMUL','FDIV','FCMP','FABS','FNEG','FFCT',
    'LSS','LEQ','GTR','GEQ','EQU','NEQ','ABS','NEG',
    'OR','AND','XOR','BIC','IN','BIT','NOT','MOD',
    'DECS','DROP','LODFV','STORE','STOFV','COPT','CPCOP','PCOP',
    'FOR1','FOR2','ENTC','XIT','ADDPC','JUMP','ORJP','ANDJP',
    'MOVE','CHKNIL','LSTA','COMP','GB','GB1','CHK','CHKZ',
    'ALLOC','ENTR','RTN','NOP','CX','CI','CF','CL',
    'CL0','CL1','CL2','CL3','CL4','CL5','CL6','CL7',
    'CL8','CL9','CL0A','CL0B','CL0C','CL0D','CL0E','CL0F',
    'INCL','EXCL','INL','QUOT','INC1','DEC1','INC','DEC',
    'STOT','LODT','LXA','LPC','BBU','BBP','BBLT','PDX',
    'SWAP','LPA','LPW','SPW','SSWU','RCHK','RCHKZ','CM',
    'CHKBOX','BMG','ACTIV','USR','SYS','NII','DOT','INVLD');
  Digits: PAnsiChar='0123456789ABCDEF';
var
  Buffer: array[0..65535] of Cardinal;
  Path: TFilePath;
  Request: TArmFileRequest;
  Name: array[0..255] of AnsiChar;
  Size,Bytes,Count,Symbols,Base,At,Selected,View,I,Limit,Key,Position: Integer;
  Tty,ExitPending: Boolean;
  {$I usrgrammaroutput.inc}

  procedure Invalid;
  begin
    StdIO.Fail('Invalid .cod header: ',@Path)
  end;

  procedure Hex(Value: Cardinal; Min: Integer=1);
  var X: Integer;
  begin
    X:=7;
    while (X>=Min) and (Value shr (X*4)=0) do Dec(X);
    while X>=0 do begin Put(Digits[(Value shr (X*4)) and 15]); Dec(X) end
  end;

  procedure Load;
  var N: Integer;
  begin
    WithSuffix(@Name,'.cod',Path);
    Request.Path:=@Path; Request.Buffer:=PAnsiChar('BIN');
    Size:=BIO.FileOp(agTryFind,0,@Request);
    if Size<0 then begin
      WithSuffix(@Name,'.cod',Path);
      Size:=UsrFileIO.FileSize(Path,SizeOf(Buffer));
      if Size>MaxTransfer then StdIO.Fail('Module too large: ',@Path);
      ReadAt(Path,0,@Buffer,Size)
    end else begin
      if Cardinal(Size)>SizeOf(Buffer) then Invalid;
      N:=0;
      while N<Size do begin
        Request.Count:=Size-N;
        if Request.Count>MaxTransfer then Request.Count:=MaxTransfer;
        Request.Buffer:=@Buffer[N div 4];
        if BIO.FileOp(agRead,0,@Request)<>Request.Count then Invalid;
        Inc(N,Request.Count)
      end;
      BIO.FileOp(agClose,0,nil)
    end;
    if (Size<64) or ((Buffer[0] and 255<>2)) or (Buffer[3]>Cardinal((Size-64) shr 2)) then Invalid;
    Base:=64+4*Buffer[3];
    if Buffer[4]>Cardinal((Size-Base) shr 2) then Invalid;
    Bytes:=4*Buffer[4]; Count:=Buffer[9];
    if (Bytes=0) or (Cardinal(Count)>Buffer[4]) then Invalid;
    if PByte(@Buffer[16])[0]<>0 then begin
      N:=0;
      while (N<High(Name)) and (N<Base-64) and (PByte(@Buffer[16])[N]<>0) do begin
        Name[N]:=AnsiChar(PByte(@Buffer[16])[N]); Inc(N)
      end;
      Name[N]:=#0
    end;
    if Buffer[10]>Cardinal((Size-Base-Bytes) shr 3) then Invalid;
    Symbols:=Base+Bytes+Integer(Buffer[10])*8
  end;

  function ProcedurePC(N: Integer): Integer;
  begin
    Result:=Buffer[Base div 4+N];
    if Cardinal(Result)>=Cardinal(Bytes) then Result:=0
  end;

  procedure Display;
  var N,I,J: Integer;
  begin
    if Tty then Text(#27'[2J'#27'[H');
    Text(' vx '); Text(@Name); Text(' PROCEDUREs    pc: '); Hex(At);
    Text('    globals: '); Decimal(Buffer[7]); Text('    code: '); Decimal(Bytes); EndLine;
    if View=1 then begin
      N:=0; I:=Symbols;
      while (N<Integer(Buffer[8])-1) and (I+4<Size) do begin
        Inc(I,4);
        Put('['); Decimal(N+1,2); Text('] ');
        while (I<Size) and (PByte(@Buffer)[I]<>0) do begin Put(AnsiChar(PByte(@Buffer)[I])); Inc(I) end;
        I:=(I+4) and not 3; Inc(N); EndLine
      end
    end else if View=2 then begin
      for I:=0 to 15 do if I*16<Length(Buffer)*4 then begin
        Hex(I*16,4); Put(':');
        for J:=0 to 15 do if I*16+J<Base-64 then begin Put(' '); Hex(PByte(@Buffer[16])[I*16+J],2) end;
        EndLine
      end
    end else if View=0 then begin
      N:=Selected-8;
      if N<0 then N:=0;
      for I:=N to N+16 do if I<Count then begin
        if I=Selected then Text('> ') else Text('  ');
        Put('['); Decimal(I,2); Text('] ');
        if I=0 then Text('BEGIN ') else Text('PROCEDURE ');
        Text('   pc: '); Hex(ProcedurePC(I)); EndLine
      end
    end else if View=4 then begin
      Text('Up/Down: select procedure   CR: view code   Left/Right: scroll'#10+
           'p: procedure list   g: globals   i: imports   ESC: return'#10)
    end else begin
      Position:=At;
      for I:=0 to 16 do if Position<Limit then begin
        Hex(Position,4); Text(': ');
        N:=PByte(@Buffer)[Base+Position]; Inc(Position);
        Hex(N,2); Text('    '); Text(OpName[N]);
        case N of
          $10,$14..$16,$1A,$1B,$1E,$1F,$20..$23,$30..$33,$40,$41,$50,$51,
          $60,$70,$84,$C9,$CF,$FC: J:=1;
          $11,$17..$19,$1C,$1D,$CC: J:=2;
          $12: J:=4
        else J:=0 end;
        if (J>0) and (Position<=Limit-J) then begin
          Put(' '); while J>0 do begin
            Dec(J); Hex(PByte(@Buffer)[Base+Position+J],2)
          end;
          case N of $11,$17..$19,$1C,$1D,$CC: Inc(Position,2); $12: Inc(Position,4)
          else Inc(Position) end
        end;
        EndLine
      end
    end;
    Text('Enter  Select    H  Help    ESC  Return'#10); Flush
  end;

begin
  Used:=0;
  if tskArgs.HasFlag('-','#') then begin Text('code visualizer vx 0.11 17-May-90.  Excelsior iV'#10); Flush; Exit end;
  if tskArgs.HasFlag('-','h') then begin
    Text('usage: "vx [module_name] [-rch#]"'#10'    CR for select in menu'#10'        F1 for  HELP'#10);
    Flush; Exit
  end;
  Tty:=osKernel.ClockOp(clkIsTty,0,nil)<>0;
  Name[0]:=#0;
  if tskArgs.WordCount=0 then begin
    Text('Module name: '); Flush; I:=0;
    repeat
      Key:=osKernel.ClockOp(clkReadKey,1,nil);
      if Key<0 then Exit;
      if (Key=8) and (I>0) then Dec(I);
      if (Key>=32) and (Key<256) and (I<High(Name)) then begin Name[I]:=Chr(Key); Inc(I) end
    until Key in [10,13,27];
    if (Key=27) or (I=0) then Exit
  end else begin
    I:=0;
    while (I<High(Name)) and (tskArgs.WordAt(0)[I]<>#0) do begin
      Name[I]:=tskArgs.WordAt(0)[I]; Inc(I)
    end;
    if tskArgs.WordAt(0)[I]<>#0 then StdIO.Fail('Name too long')
  end;
  Name[I]:=#0;
  while (I>0) and (Name[I-1]<>'.') and (Name[I-1]<>'/') do Dec(I);
  if (I>0) and (Name[I-1]='.') then Name[I-1]:=#0;
  Load;
  Selected:=0; View:=0; ExitPending:=False; At:=0; Limit:=Bytes;
  if Count>0 then At:=ProcedurePC(0);
  repeat
    Display;
    if not Tty then Exit;
    Key:=osKernel.ClockOp(clkReadKey,1,nil);
    if Key<0 then Exit;
    if ExitPending and (Key=27) then begin
      Text(' Exit vx?'); Flush;
      Key:=osKernel.ClockOp(clkReadKey,1,nil);
      if (Key<0) or (Key in [89,121]) then Break;
      ExitPending:=False
    end else begin
      ExitPending:=Key=27;
      case Key of
        27,80,112: View:=0;
        72,104,144: View:=4;
        73,105: View:=1;
        71,103: View:=2;
        13,32: begin
          Limit:=Bytes;
          for I:=0 to Count-1 do if (ProcedurePC(I)>At) and (ProcedurePC(I)<Limit) then Limit:=ProcedurePC(I);
          View:=3
        end;
        128,131: if View=3 then begin if At>0 then Dec(At) end else if Selected>0 then Dec(Selected);
        129,130: if View=3 then begin if At+1<Limit then Inc(At) end else if Selected+1<Count then Inc(Selected)
      end;
      if (View=0) and (Count>0) then At:=ProcedurePC(Selected)
    end
  until False;
  Text(#10); Flush
end;

begin
  Run
end.

{$mode objfpc}{$H+}{$B-}{$J-}
uses UsrFileIO, StdIO, tskArgs;

{ The two MX86 releases store the same byte offsets within each section.
  A short instruction falls back to one data byte, never a partial operand. }
procedure Run;
const
  HexDigits: PAnsiChar='0123456789ABCDEF';
  Registers: PAnsiChar='alcldlblahchdhbhaxcxdxbxspbpsidi';
  Addresses: array[0..7] of PAnsiChar=('bx+si','bx+di','bp+si','bp+di','si','di','bp','bx');
  Ops: array[0..7] of PAnsiChar=('add','or ','adc','sbb','and','sub','xor','cmp');
  Jumps: array[0..15] of PAnsiChar=('jo ','jno','jc ','jnc','jz ','jnz','jbe','ja ',
                                      'js ','jns','jp ','jnp','jl ','jge','jle','jg ');
  Shifts: array[0..7] of PAnsiChar=('rol','ror','rcl','rcr','shl','shr','sal','sar');
  Unary: array[0..7] of PAnsiChar=('test','test','not','neg','mul','imul','div','idiv');
  Group5: array[0..7] of PAnsiChar=('inc','dec','call','call','jmp','jmp','push','???');
  Loops: array[0..3] of PAnsiChar=('loopnz','loopz','loop','jcxz');
  Segment: array[0..3] of PAnsiChar=('es','cs','ss','ds');
var
  Path: TFilePath;
  Raw: array[0..262143] of Byte;
  Size,IP,Limit,Start,Base,I,DataBytes,CodeBytes,Multi,Procs,Offset,Fixed: Integer;
  Line: array[0..191] of AnsiChar;
  Len: Integer;
  ShortRead: Boolean;
  {$I usrgrammaroutput.inc}

  procedure Invalid;
  begin
    StdIO.Fail('Invalid object file: ',@Path)
  end;

  function Field(At: Integer; N: Integer=4): Cardinal;
  var K: Integer;
  begin
    if Cardinal(At)>Cardinal(Size-N) then Invalid;
    Result:=0;
    for K:=0 to N-1 do Result:=Result or (Cardinal(Raw[At+K]) shl (K*8))
  end;

  procedure CheckSize(N,Width: Integer);
  begin
    if (Cardinal(N)>Cardinal(Size-Fixed)) or (N*Width>Size-Fixed) then Invalid;
    Inc(Fixed,N*Width)
  end;

  procedure Hex(Value: Cardinal; Digits: Integer);
  begin
    while Digits>0 do begin
      Dec(Digits); Put(HexDigits[(Value shr (Digits*4)) and 15])
    end
  end;

  function Next: Integer;
  begin
    if IP>=Limit then begin ShortRead:=True; Exit(0) end;
    Result:=Raw[IP]; Inc(IP)
  end;

  function Word16: Integer;
  begin
    Result:=Next;
    Inc(Result,Next shl 8)
  end;

  procedure Add(C: AnsiChar);
  begin
    if Len<Length(Line) then begin Line[Len]:=C; Inc(Len) end
  end;

  procedure Emit(S: PAnsiChar);
  begin
    while S^<>#0 do begin Add(S^); Inc(S) end
  end;

  procedure ConstantValue(V: Integer; Digits: Integer=4);
  begin
    Add('0');
    while Digits>0 do begin
      Dec(Digits); Add(HexDigits[(V shr (Digits*4)) and 15])
    end;
    Add('h')
  end;

  procedure Reg(R,Width: Integer);
  begin
    R:=(R and 7)*2+Width*16;
    Add(Registers[R]); Add(Registers[R+1])
  end;

  procedure Immediate(Width: Integer);
  begin
    if Width=1 then ConstantValue(Word16) else ConstantValue(Next,2)
  end;

  procedure Memory(M,Width: Integer; ExplicitSize: Boolean);
  var D: Integer;
  begin
    if M>=192 then begin Reg(M,Width); Exit end;
    if ExplicitSize then begin
      if Width=0 then Emit('byte_ptr') else Emit('word_ptr')
    end;
    Add('[');
    if M and $C7=6 then ConstantValue(Word16)
    else begin
      Emit(Addresses[M and 7]);
      if M>=64 then begin
        if M<128 then D:=ShortInt(Next) else D:=Word16;
        Add('+'); ConstantValue(D)
      end
    end;
    Add(']')
  end;

  procedure Both(Op,Width: Integer);
  var M: Integer;
  begin
    M:=Next;
    if Op and 2=0 then begin Memory(M,Width,False); Add(','); Reg(M shr 3,Width) end
    else begin Reg(M shr 3,Width); Add(','); Memory(M,Width,False) end
  end;

  procedure Rel(LengthBytes: Integer);
  var N: Integer;
  begin
    if LengthBytes=1 then N:=ShortInt(Next) else N:=Word16;
    Add(' '); ConstantValue(IP-Base+N)
  end;

  procedure Instruction;
  var C,W,A,B,M,F: Integer;
  begin
    C:=Next; W:=C and 1;
    if (C<$40) and ((C and 7)<6) then begin
      Emit(Ops[C shr 3]); Add(' ');
      if C and 4=0 then Both(C,W)
      else begin Reg(0,W); Add(','); Immediate(W) end;
      Exit
    end;
    case C of
      $06,$0E,$16,$1E: begin Emit('push '); Emit(Segment[C shr 3]) end;
      $07,$17,$1F: begin Emit('pop  '); Emit(Segment[C shr 3]) end;
      $26,$2E,$36,$3E: begin Emit(Segment[(C shr 3) and 3]); Add(':') end;
      $27: Emit('daa'); $2F: Emit('das'); $37: Emit('aaa'); $3F: Emit('aas');
      $40..$47: begin Emit('inc '); Reg(C,1) end;
      $48..$4F: begin Emit('dec '); Reg(C,1) end;
      $50..$57: begin Emit('push '); Reg(C,1) end;
      $58..$5F: begin Emit('pop  '); Reg(C,1) end;
      $60: Emit('pusha'); $61: Emit('popa');
      $68,$6A: begin Emit('push '); Immediate(Ord(C=$68)) end;
      $70..$7F: begin Emit(Jumps[C and 15]); Rel(1) end;
      $80..$83: begin
        M:=Next; Emit(Ops[(M shr 3) and 7]); Add(' '); Memory(M,W,True);
        Add(','); Immediate(Ord(C=$81))
      end;
      $84,$85: begin Emit('test '); Both(C,W) end;
      $86,$87: begin Emit('xchg '); Both(C,W) end;
      $88..$8B: begin Emit('mov '); Both(C,W) end;
      $8C,$8E: begin
        M:=Next; Emit('mov ');
        if C=$8C then begin Memory(M,1,False); Add(','); Emit(Segment[(M shr 3) and 3]) end
        else begin Emit(Segment[(M shr 3) and 3]); Add(','); Memory(M,1,False) end
      end;
      $8D: begin Emit('lea '); Both(2,1) end;
      $8F: begin Emit('pop  '); Memory(Next,1,True) end;
      $90: Emit('nop');
      $91..$97: begin Emit('xchg ax,'); Reg(C,1) end;
      $98: Emit('cbw'); $99: Emit('cwd');
      $9A,$EA: begin
        if C=$9A then Emit('call ') else Emit('jmp ');
        A:=Word16; B:=Word16; ConstantValue(B); Add('['); ConstantValue(A); Add(']')
      end;
      $9B: Emit('wait'); $9C: Emit('pushf'); $9D: Emit('popf'); $9E: Emit('sahf'); $9F: Emit('lahf');
      $A0..$A3: begin
        Emit('mov ');
        if C<=$A1 then begin Reg(0,W); Add(',') end;
        Add('['); ConstantValue(Word16); Add(']');
        if C>$A1 then begin Add(','); Reg(0,W) end
      end;
      $A4: Emit('movsb'); $A5: Emit('movsw'); $A6: Emit('cmpsb'); $A7: Emit('cmpsw');
      $A8,$A9: begin Emit('test '); Reg(0,W); Add(','); Immediate(W) end;
      $AA: Emit('stosb'); $AB: Emit('stosw'); $AC: Emit('lodsb'); $AD: Emit('lodsw');
      $AE: Emit('scasb'); $AF: Emit('scasw');
      $B0..$BF: begin W:=(C shr 3) and 1; Emit('mov '); Reg(C,W); Add(','); Immediate(W) end;
      $C2,$CA: begin if C=$CA then Emit('retf ') else Emit('ret '); ConstantValue(Word16) end;
      $C3: Emit('ret'); $CB: Emit('retf');
      $C4,$C5: begin if C=$C4 then Emit('les ') else Emit('lds '); Both(2,1) end;
      $C6,$C7: begin Emit('mov '); Memory(Next,W,True); Add(','); Immediate(W) end;
      $C8: begin Emit('enter '); ConstantValue(Word16); Add(','); ConstantValue(Next,2) end;
      $C9: Emit('leave');
      $CC: Emit('int 3'); $CD: begin Emit('int '); ConstantValue(Next,2) end;
      $CE: Emit('into 4'); $CF: Emit('iret');
      $D0..$D3: begin
        M:=Next; Emit(Shifts[(M shr 3) and 7]); Add(' '); Memory(M,W,True);
        if C and 2=0 then Emit(',1') else Emit(',cl')
      end;
      $D4,$D5: begin if C=$D4 then Emit('aam ') else Emit('aad '); ConstantValue(Next,2) end;
      $D7: Emit('xlat');
      $E0..$E3: begin Emit(Loops[C and 3]); Rel(1) end;
      $E4..$E7,$EC..$EF: begin
        if C and 2=0 then Emit('in ') else Emit('out ');
        Reg(0,W); Add(',');
        if C<$EC then ConstantValue(Next,2) else Emit('[dx]')
      end;
      $E8: begin Emit('call'); Rel(2) end;
      $E9,$EB: begin Emit('jmp'); Rel(Ord(C=$E9)+1) end;
      $F0: Emit('lock'); $F2: Emit('repnz'); $F3: Emit('rep');
      $F4: Emit('hlt'); $F5: Emit('cmc');
      $F6,$F7,$FE,$FF: begin
        M:=Next; F:=(M shr 3) and 7;
        if C<$FE then Emit(Unary[F]) else Emit(Group5[F]);
        Add(' '); Memory(M,W,True);
        if (C<$FE) and (F<2) then begin Add(','); Immediate(W) end
      end;
      $F8: Emit('clc'); $F9: Emit('stc'); $FA: Emit('cli'); $FB: Emit('sti');
      $FC: Emit('cld'); $FD: Emit('std')
    else Emit('??? '); ConstantValue(C,2) end
  end;

  procedure ShowCode;
  var J: Integer;
  begin
    IP:=Base;
    while IP<Limit do begin
      Start:=IP; Len:=0; ShortRead:=False;
      Instruction;
      if ShortRead then begin IP:=Start+1; Len:=0; Emit('db '); ConstantValue(Raw[Start],2) end;
      Put('0'); Hex(Start-Base,4); Text('h:');
      for J:=Start to IP-1 do begin Put(' '); Hex(Raw[J],2) end;
      for J:=(IP-Start)*3+1 to 17 do Put(' ');
      for J:=0 to Len-1 do Put(Line[J]);
      Put(#10)
    end
  end;

begin
  Used:=0;
  if tskArgs.WordCount<>1 then begin
    Text('re <code file name> [-gpmc]'#10'  -g  print global data'#10+
      '  -p  print procedure table'#10'  -m  print table of indirect globals'#10+
      '  -c  inhibit printing of code'#10{$ifdef RE_RAW}+'  -b  not .obj file'#10{$endif});
    Flush; Exit
  end;
  {$ifdef RE_RAW}
  if tskArgs.HasFlag('-','b') then WithSuffix(tskArgs.WordAt(0),'',Path)
  else
  {$endif}
    WithSuffix(tskArgs.WordAt(0),'.obj',Path);
  Size:=UsrFileIO.FileSize(Path,Length(Raw));
  for I:=0 to (Size+65535) div 65536-1 do begin
    Offset:=I*65536; Fixed:=Size-Offset;
    if Fixed>65536 then Fixed:=65536;
    ReadAt(Path,Offset,@Raw[Offset],Fixed)
  end;
  {$ifdef RE_RAW}
  if tskArgs.HasFlag('-','b') then begin Base:=0; Limit:=Size; ShowCode; Flush; Exit end;
  {$endif}
  if Size<64 then Invalid;
  DataBytes:=Field(16); CodeBytes:=Field(20); Multi:=Field(24); Procs:=Field(44);
  Fixed:=64; CheckSize(DataBytes,1); CheckSize(CodeBytes,1);
  CheckSize(Multi,8); CheckSize(Procs,4); CheckSize(Field(40),2);
  Text('global area     : '); Decimal(DataBytes,4); Text(' bytes'#10);
  if tskArgs.HasFlag('-','g') then begin
    for I:=0 to DataBytes-1 do begin
      if I and 15=0 then begin Hex(I,8); Put(':') end;
      Put(' '); Hex(Raw[I+64],2);
      if I and 15=15 then Put(#10)
    end;
    Put(#10)
  end;
  Text('indirect globals: '); Decimal(Multi,4); Put(#10);
  Offset:=64+DataBytes+CodeBytes;
  if tskArgs.HasFlag('-','m') then begin
    Text('   offset   size'#10);
    for I:=0 to Multi-1 do begin
      Text('  '); Hex(Field(Offset,3),6); Text('h  '); Decimal(Field(Offset+4,3),5);
      Put(#10); Inc(Offset,8)
    end
  end else Inc(Offset,Multi*8);
  Text('procedures      : '); Decimal(Procs,4); Put(#10);
  if tskArgs.HasFlag('-','p') then for I:=0 to Procs-1 do begin
    Text('proc '); Decimal(I,3); Text(': '); Hex(Field(Offset,2),4); Text('h'#10); Inc(Offset,4)
  end;
  Text('code segnemt    : '); Decimal(CodeBytes,4); Text(' bytes'#10);
  Base:=64+DataBytes; Limit:=Base+CodeBytes;
  if not tskArgs.HasFlag('-','c') then ShowCode;
  Flush
end;

begin
  Run
end.

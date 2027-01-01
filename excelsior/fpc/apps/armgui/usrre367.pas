program UsrRe367;
{$mode objfpc}{$H+}{$B-}{$J-}
uses UsrFileIO, StdIO, tskArgs;

{ NS32032 object reader and disassembly, based on ns/re.m and visNS.m. }
procedure Run;
const
  HexDigits: PAnsiChar='0123456789ABCDEF';
  Sizes: PAnsiChar='bw?d';
  Cond: PAnsiChar='eqnecscchilsgtlefsfclohsltger ??';
  Names: array[0..15] of PAnsiChar=('bsr','ret','cxp','rxp','rett','reti','save','restore',
    'enter','exit','nop','wait','dia','flag','svc','bpt');
  ALU: array[0..15] of PAnsiChar=('add','cmp','bic','?','addc','mov','or','?',
    'sub','addr','and','?','subc','tbit','xor','?');
  Quick: array[0..7] of PAnsiChar=('addq','cmpq','spr','s','acb','movq','lpr','');
  Base: array[0..3] of PAnsiChar=('FP','SP','SB','PC');
  Scale: PAnsiChar='BWDQ';
  Unary: array[0..7] of PAnsiChar=('cxpd','bicpsr','jump','bispsr','adjsp','jsr','case','case');
  Ext: array[0..15] of PAnsiChar=('rot','ash','cbit','cbiti','?','lsh','sbit','sbiti',
    'neg','not','?','?','abs','com','ibiti','?');
var
  Image: array[0..262143] of Byte;
  Path: TFilePath;
  N,I,IP,Size,BasePC,Last,First,DSize,CSize,K: Integer;
  Unfinished: Boolean;
  {$I usrgrammaroutput.inc}

  procedure H(Value: Cardinal; Width: Integer);
  var J: Integer;
  begin
    J:=7;
    while (J>=Width) and ((Value shr (J*4))=0) do Dec(J);
    while J>=0 do begin Put(HexDigits[(Value shr (J*4)) and 15]); Dec(J) end
  end;

  function Get: Integer;
  begin
    if IP>=Last then begin Unfinished:=True; Exit(0) end;
    Result:=Image[IP]; Inc(IP)
  end;

  function Displacement: Integer;
  var A: Integer;
  begin
    A:=Get;
    if A<128 then begin
      if A>=64 then Dec(A,128)
    end else if A<192 then begin
      A:=(A and 63) shl 8+Get;
      if A>=$2000 then Dec(A,$4000)
    end else begin
      A:=(A and 63) shl 8+Get;
      A:=A shl 8+Get; A:=A shl 8+Get;
      if A>=$20000000 then Dec(A,$40000000)
    end;
    Result:=A
  end;

  procedure Relative;
  var D: Integer;
  begin
    D:=Displacement; Put('*'); if D>=0 then Put('+');
    Decimal(D); Text('   ['); H(BasePC+First+D,4); Put(']')
  end;

  procedure Operand(Mode,Width,Index: Integer; ReadOnly: Boolean);
  var A,B: Integer;
  begin
    if (Mode>=28) and (Index>=0) then begin
      Operand(Index shr 3,Width,-1,ReadOnly);
      Text('[R'); Decimal(Index and 7); Put(':'); Put(Scale[Mode-28]); Put(']'); Exit
    end;
    case Mode of
      0..7: begin Put('R'); Decimal(Mode) end;
      8..15: begin Decimal(Displacement); Text('(R'); Decimal(Mode-8); Put(')') end;
      16..18: begin
        A:=Displacement; B:=Displacement;
        Decimal(B); Put('('); Decimal(A); Put('('); Text(Base[Mode-16]); Text('))')
      end;
      20: begin
        Put('$');
        for A:=0 to Width do H(Get,2)
      end;
      21: begin Put('@'); H(Displacement,1) end;
      22: begin Text('EXT('); Decimal(Displacement); Text(')+'); Decimal(Displacement) end;
      23: if ReadOnly then Text('pop') else Text('push');
      24..26: begin Decimal(Displacement); Put('('); Text(Base[Mode-24]); Put(')') end;
      27: Relative
    else Text('illegal_mode') end
  end;

  procedure Instruction;
  var B,C,D,W,Src,Dst,SI,DI,QuickNo,Mask,J,Padding: Integer;
      Op: PAnsiChar;

    procedure Name(S: PAnsiChar; Suffix: Integer=-1);
    begin
      Padding:=9;
      while S^<>#0 do begin Put(S^); Dec(Padding); Inc(S) end;
      if Suffix>=0 then begin Put(Sizes[Suffix]); Dec(Padding) end;
      while Padding>0 do begin Put(' '); Dec(Padding) end
    end;

    procedure Pair;
    begin
      Src:=D shr 3; Dst:=((D and 7) shl 2) or (B shr 6);
      if Src>=28 then SI:=Get;
      if Dst>=28 then DI:=Get;
      Operand(Src,W,SI,True); Text('  '); Operand(Dst,W,DI,False)
    end;

  begin
    First:=IP; Unfinished:=False; SI:=-1; DI:=-1;
    H(BasePC+First,3); Text('h: ');
    B:=Get; C:=B shr 4; W:=B and 3;
    case B and 15 of
      2: begin
        Name(Names[C]);
        case C of
          0: Relative;
          1..4: Decimal(Displacement);
          6..9: begin
            Mask:=Get; Put('{');
            for J:=0 to 7 do if Mask and (1 shl (J xor ((C and 1)*7)))<>0 then begin
              Put(' '); Decimal(J)
            end;
            Put('}'); if C=8 then begin Text('  '); Decimal(Displacement) end
          end
        end
      end;
      6: H(B,2);
      10: begin Put('b'); Put(Cond[2*C]); Put(Cond[2*C+1]); Text('      '); Relative end;
      14: begin
        if B=$4E then begin
          B:=Get; D:=Get; W:=B and 3; Name(Ext[(B shr 2) and 15],W); Pair
        end else begin Text('db '); H(B,2) end
      end;
      12,13,15: begin
        D:=Get; Dst:=D shr 3; QuickNo:=(C shr 3)+2*(D and 7); C:=C and 7;
        if Dst>=28 then DI:=Get;
        if C=7 then Name(Unary[QuickNo shr 1],W) else Name(Quick[C],W);
        if C<7 then begin
          if (QuickNo>=8) and (C in [0,1,4,5]) then Dec(QuickNo,16);
          Decimal(QuickNo); Text('  ')
        end;
        Operand(Dst,W,DI,C=6);
        if C=4 then begin Text('  '); Relative end
      end
    else
      D:=Get; Op:=ALU[(B shr 2) and 15];
      if B and $3F=$27 then Name(Op) else Name(Op,W);
      Pair
    end;
    if Unfinished then Text(' <truncated>');
    if tskArgs.HasFlag('-','r') then begin
      Put(' ');
      for J:=First to IP-1 do begin Put(' '); H(Image[J],2) end;
      Put(' ');
      for J:=First to IP-1 do if Image[J] in [32..122] then Put(Chr(Image[J])) else Put('.')
    end;
    EndLine
  end;

begin
  Used:=0;
  if tskArgs.WordCount=0 then begin Text('re {<file name>}'#10); Flush; Exit end;
  for I:=0 to tskArgs.WordCount-1 do begin
    WithSuffix(tskArgs.WordAt(I),'',Path);
    Size:=UsrFileIO.FileSize(Path,Length(Image));
    N:=0;
    while N<Size do begin
      K:=Size-N;
      if K>65536 then K:=65536;
      ReadAt(Path,N,@Image[N],K); Inc(N,K)
    end;
    if tskArgs.HasFlag('-','r') then begin IP:=0; Last:=Size; BasePC:=$F80000 end
    else begin
      if Size<64 then StdIO.Fail('Short object file: ',Path);
      DSize:=PLongInt(@Image[12])^; CSize:=PLongInt(@Image[16])^;
      if (Cardinal(DSize)>Cardinal(Size-64)) or (Cardinal(CSize)>Cardinal(Size-64-DSize)) then
        StdIO.Fail('Invalid object file: ',Path);
      Text('globals: '); Decimal(DSize,4); Text(' bytes'#10'code   : '); Decimal(CSize,4); Text(' bytes'#10);
      IP:=64; Last:=64+DSize; BasePC:=-Last;
      while IP<Last do begin
        H(IP-64,6); Text(': '); K:=0;
        for N:=0 to 3 do K:=K or (Get shl (N*8));
        H(K,8); EndLine
      end;
      Inc(Last,CSize)
    end;
    while IP<Last do Instruction;
    Flush
  end
end;

begin
  Run
end.

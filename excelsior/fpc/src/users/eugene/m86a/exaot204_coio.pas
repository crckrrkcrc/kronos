unit ExAot204_coIO;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from m86a/coIO.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init204(var Image: TCodeModule);
procedure Run204(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init204(var Image: TCodeModule);
  const DataBytes: array[0..255] of Byte = (
    99,111,73,79,0,0,0,0,34,37,115,34,58,32,37,37,115,0,0,0,37,115,0,0,0,0,0,0,114,0,0,0,
    114,0,0,0,0,0,0,0,37,115,46,100,0,0,0,0,37,115,46,109,0,0,0,0,37,115,46,115,121,109,0,0,
    37,115,46,115,121,109,0,0,104,119,0,0,37,115,46,114,101,102,0,0,104,119,0,0,37,115,46,99,111,100,0,0,
    104,119,0,0,37,115,46,99,111,100,0,0,119,0,0,0,211,2,0,0,245,2,0,0,245,2,0,0,23,3,0,0,
    29,3,0,0,63,3,0,0,101,3,0,0,139,3,0,0,177,3,0,0,0,0,0,0,0,0,0,0,0,0,0,0,
    87,65,82,78,73,78,71,58,32,34,37,115,34,32,37,37,115,0,0,0,37,115,0,0,114,119,0,0,0,0,0,0,
    17,6,0,0,155,2,0,0,220,3,0,0,109,5,0,0,141,4,0,0,64,0,0,0,134,0,0,0,194,0,0,0,
    44,1,0,0,171,1,0,0,176,1,0,0,26,2,0,0,68,2,0,0,189,4,0,0,243,4,0,0,65,5,0,0);

  begin with Image do begin
    Name := 'coIO'; Path := Name+'.pas';
    Pool := 48; Procs := 16; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 13; SetLength(Imports,7);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 37;
    Imports[1].Target := 64;
    Imports[2].Target := 38;
    Imports[3].Target := 36;
    Imports[4].Target := 34;
    Imports[5].Target := 32;
    Imports[6].Target := 231;
  end end;

procedure Run204(var PC: Integer; const D: TDirectContext);
  procedure Routine5;
  label B64, B85, B113, B114, B115, B119, B131, B133;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      64: goto B64;
      85: goto B85;
      113: goto B113;
      114: goto B114;
      115: goto B115;
      119: goto B119;
      131: goto B131;
      133: goto B133;
    else D.Trap('invalid continuation') end;
  B64:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(32);
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.ExternalWord(D.Target(4),8);
    D.Words[D.Check(Int64(v5)+2)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(Int64(v7)+2)];
    v9 := Ord(v8=0);
    if v9=0 then begin D.Step(133); goto B133 end else begin D.Step(85); goto B85 end;
  B85:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 127;
    v4 := D.ExternalWord(D.Target(4),9);
    v5 := D.Pool()+2;
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(9);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v6)+0)] := v7;
    D.RestoreValues(v6);
    D.ResultWord(0);
    PC := 113;
    D.Invoke(D.Target(5),6);
    Exit;
  B113:
    D.ResultWord(3);
    begin D.Step(114); goto B114 end;
  B114:
    v1 := D.Argument();
    D.Release(v1);
    begin D.Step(115); goto B115 end;
  B115:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    begin D.Step(119); goto B119 end;
  B119:
    v1 := D.Pool()+5;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 131;
    D.IndirectCall();
    Exit;
  B131:
    D.Release(1);
    begin D.Step(133); goto B133 end;
  B133:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B134, B146, B148, B155, B159, B178;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      134: goto B134;
      146: goto B146;
      148: goto B148;
      155: goto B155;
      159: goto B159;
      178: goto B178;
    else D.Trap('invalid continuation') end;
  B134:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := Ord(v3 <= 0);
    if v4=0 then begin D.Step(148); goto B148 end else begin D.Step(146); goto B146 end;
  B146:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B148:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 > 4096);
    if v2=0 then begin D.Step(159); goto B159 end else begin D.Step(155); goto B155 end;
  B155:
    D.Words[D.Check(D.Frame^+5)] := 4096;
    begin D.Step(159); goto B159 end;
  B159:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Check(Int64(v3)+2)];
    v6 := LongInt(Int64(v5) + (4));
    v7 := SarLongInt(v6,2 and 31);
    v8 := LongInt(Int64(v7) - (1));
    v9 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 178;
    D.Invoke(D.Target(4),34);
    Exit;
  B178:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := LongInt(Int64(v3) + (5));
    v5 := D.Words[D.Check(D.Frame^+5)];
    Dec(D.Words[D.Check(v4)],v5);
    v6 := D.Words[D.Check(D.Frame^+4)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v6)+3)] := 0;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B194, B205, B214, B216, B218, B223, B229, B250, B267, B281, B283;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      194: goto B194;
      205: goto B205;
      214: goto B214;
      216: goto B216;
      218: goto B218;
      223: goto B223;
      229: goto B229;
      250: goto B250;
      267: goto B267;
      281: goto B281;
      283: goto B283;
    else D.Trap('invalid continuation') end;
  B194:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+7)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(205); goto B205 end;
  B205:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := Ord(v2 >= v4);
    if v5=0 then begin D.Step(229); goto B229 end else begin D.Step(214); goto B214 end;
  B214:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 216;
    D.Enter(6,D.Frame^);
    Exit;
  B216:
    v1 := D.Argument();
    if v1=0 then begin D.Step(223); goto B223 end else begin D.Step(218); goto B218 end;
  B218:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v1)+2)] := 0;
    D.ReturnFrame();
    Exit;
  B223:
    v1 := D.Pool()+6;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(v2);
    PC := 229;
    D.Enter(5,D.Frame^);
    Exit;
  B229:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+1)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := D.Bytes[D.ByteIndex(v2,v4)];
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := LongInt(Int64(v6) + (3));
    Inc(D.Words[D.Check(v7)],1);
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := Ord(v8 = 30);
    v10 := Ord(v9=0);
    if v10=0 then begin D.Step(283); goto B283 end else begin D.Step(250); goto B250 end;
  B250:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Bytes[D.ByteIndex(v2,v3)] := Byte(v4);
    v5 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v5)],1);
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(Int64(v7)+5)];
    v9 := Ord(v6 >= v8);
    if v9=0 then begin D.Step(205); goto B205 end else begin D.Step(267); goto B267 end;
  B267:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (4));
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Check(Int64(v4)+16);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(1);
    PC := 281;
    D.Invoke(D.Target(7),3);
    Exit;
  B281:
    begin D.Step(205); goto B205 end;
  B283:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (4));
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    D.Bytes[D.ByteIndex(v5,v3)] := Byte(0);
    v6 := D.Words[D.Check(D.Frame^+4)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v6)+6)] := v7;
    v8 := D.Words[D.Check(D.Frame^+4)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v8)+2)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B300, B328, B334, B339, B345, B362, B373, B379, B383, B399, B426;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      300: goto B300;
      328: goto B328;
      334: goto B334;
      339: goto B339;
      345: goto B345;
      362: goto B362;
      373: goto B373;
      379: goto B379;
      383: goto B383;
      399: goto B399;
      426: goto B426;
    else D.Trap('invalid continuation') end;
  B300:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+4)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Token(0,7);
    D.Words[D.Check(Int64(v4)+1)] := v5;
    v6 := D.Words[D.Global(3)];
    D.Store(v6);
    v7 := D.Check(D.Frame^+7);
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Pool()+7;
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(1);
    PC := 328;
    D.Invoke(D.Target(4),63);
    Exit;
  B328:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 334;
    D.Enter(5,D.Frame^);
    Exit;
  B334:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    if v2=0 then begin D.Step(426); goto B426 end else begin D.Step(339); goto B339 end;
  B339:
    v1 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    D.ResultWord(6);
    PC := 345;
    D.Invoke(D.Target(7),1);
    Exit;
  B345:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+8)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v5);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+8)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+0)];
    D.ResultWord(v7);
    PC := 362;
    D.Invoke(D.Target(4),18);
    Exit;
  B362:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+5)] := v2;
    v4 := D.Words[D.Check(D.Frame^+8)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := Ord(v5 > 4096);
    if v6=0 then begin D.Step(379); goto B379 end else begin D.Step(373); goto B373 end;
  B373:
    D.Words[D.Check(D.Frame^+9)] := 4096;
    begin D.Step(383); goto B383 end;
  B379:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    begin D.Step(383); goto B383 end;
  B383:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (1));
    v3 := LongInt(Int64(v2) + (1));
    v4 := -(1);
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(1);
    PC := 399;
    D.Invoke(D.Target(7),3);
    Exit;
  B399:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v1)+3)] := 0;
    v2 := D.Words[D.Check(D.Frame^+8)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+4)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := LongInt(Int64(v4) + (4));
    v6 := LongInt(Int64(v5) + (1));
    v7 := -(1);
    D.Words[D.Check(Int64(v6)+0)] := v7;
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(256);
    D.ResultWord(1);
    PC := 426;
    D.Invoke(D.Target(7),3);
    Exit;
  B426:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B427, B431;
  var v1: LongInt;
  begin
    case PC of
      427: goto B427;
      431: goto B431;
    else D.Trap('invalid continuation') end;
  B427:
    v1 := D.Argument();
    D.Store(v1);
    D.Trap('TRAP 72');
    Exit;
  B431:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B432, B458, B464, B469, B485, B490, B511, B523, B528, B533, B537;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      432: goto B432;
      458: goto B458;
      464: goto B464;
      469: goto B469;
      485: goto B485;
      490: goto B490;
      511: goto B511;
      523: goto B523;
      528: goto B528;
      533: goto B533;
      537: goto B537;
    else D.Trap('invalid continuation') end;
  B432:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+4)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Token(0,9);
    D.Words[D.Check(Int64(v4)+1)] := v5;
    v6 := D.Words[D.Global(2)];
    D.Store(v6);
    v7 := D.Check(D.Frame^+7);
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Pool()+8;
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(1);
    PC := 458;
    D.Invoke(D.Target(4),63);
    Exit;
  B458:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 464;
    D.Enter(5,D.Frame^);
    Exit;
  B464:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    if v2=0 then begin D.Step(523); goto B523 end else begin D.Step(469); goto B469 end;
  B469:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (4));
    v3 := LongInt(Int64(v2) + (1));
    v4 := -(1);
    D.Words[D.Check(Int64(v3)+0)] := v4;
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v5);
    PC := 485;
    D.Invoke(D.Target(4),18);
    Exit;
  B485:
    v1 := D.Argument();
    D.RestoreValues(v1);
    D.ResultWord(1);
    PC := 490;
    D.Invoke(D.Target(7),3);
    Exit;
  B490:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(Int64(v2)+5)];
    v5 := LongInt(Int64(v4) + (4));
    v6 := SarLongInt(v5,2 and 31);
    v7 := LongInt(Int64(v6) - (1));
    v8 := D.Words[D.Check(D.Frame^+4)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := D.Words[D.Check(Int64(v8)+5)];
    v10 := LongInt(Int64(v9) + (1));
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v7);
    D.ResultWord(v10);
    PC := 511;
    D.Invoke(D.Target(4),34);
    Exit;
  B511:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(Int64(v1)+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 523;
    D.Enter(5,D.Frame^);
    Exit;
  B523:
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    PC := 528;
    D.Invoke(D.Target(4),3);
    Exit;
  B528:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    if v2=0 then begin D.Step(537); goto B537 end else begin D.Step(533); goto B533 end;
  B533:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 537;
    D.Enter(5,D.Frame^);
    Exit;
  B537:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B538, B549, B550, B573, B579;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      538: goto B538;
      549: goto B549;
      550: goto B550;
      573: goto B573;
      579: goto B579;
    else D.Trap('invalid continuation') end;
  B538:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(550); goto B550 end else begin D.Step(549); goto B549 end;
  B549:
    D.ReturnFrame();
    Exit;
  B550:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := D.Words[D.Check(Int64(v3)+5)];
    v6 := LongInt(Int64(v5) + (4));
    v7 := SarLongInt(v6,2 and 31);
    v8 := LongInt(Int64(v7) - (1));
    v9 := D.Words[D.Check(D.Frame^+4)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    v10 := D.Words[D.Check(Int64(v9)+6)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v8);
    D.ResultWord(v10);
    PC := 573;
    D.Invoke(D.Target(4),35);
    Exit;
  B573:
    v1 := D.Pool()+9;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(v2);
    PC := 579;
    D.Enter(5,D.Frame^);
    Exit;
  B579:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B580, B595, B600, B609, B612, B618, B623, B634, B638, B656, B658, B662;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      580: goto B580;
      595: goto B595;
      600: goto B600;
      609: goto B609;
      612: goto B612;
      618: goto B618;
      623: goto B623;
      634: goto B634;
      638: goto B638;
      656: goto B656;
      658: goto B658;
      662: goto B662;
    else D.Trap('invalid continuation') end;
  B580:
    D.SaveValues();
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Token(0,11);
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Global(4)];
    D.Words[D.Check(D.Frame^+10)] := v3;
    begin D.Step(595); goto B595 end;
  B595:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(618); goto B618 end else begin D.Step(600); goto B600 end;
  B600:
    v1 := D.Words[D.Check(D.Frame^+10)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(0);
    PC := 609;
    D.Invoke(D.Target(6),3);
    Exit;
  B609:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(618); goto B618 end else begin D.Step(612); goto B612 end;
  B612:
    v1 := D.Words[D.Check(D.Frame^+10)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(D.Frame^+10)] := v2;
    begin D.Step(595); goto B595 end;
  B618:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(638); goto B638 end else begin D.Step(623); goto B623 end;
  B623:
    v1 := D.Check(D.Frame^+9);
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(1);
    PC := 634;
    D.Invoke(D.Target(4),2);
    Exit;
  B634:
    D.Release(1);
    begin D.Step(658); goto B658 end;
  B638:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+10)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Check(D.Frame^+9);
    D.Words[D.Check(Int64(v1)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(1);
    PC := 656;
    D.Invoke(D.Target(4),47);
    Exit;
  B656:
    D.Release(2);
    begin D.Step(658); goto B658 end;
  B658:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 662;
    D.Enter(5,D.Frame^);
    Exit;
  B662:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v1)+7)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B667, B683, B720, B723, B748, B756, B757, B782, B790, B791, B796, B797, B822, B830, B831, B856, B868, B869, B894, B906, B907, B932, B944, B945, B970, B982, B983, B987;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      667: goto B667;
      683: goto B683;
      720: goto B720;
      723: goto B723;
      748: goto B748;
      756: goto B756;
      757: goto B757;
      782: goto B782;
      790: goto B790;
      791: goto B791;
      796: goto B796;
      797: goto B797;
      822: goto B822;
      830: goto B830;
      831: goto B831;
      856: goto B856;
      868: goto B868;
      869: goto B869;
      894: goto B894;
      906: goto B906;
      907: goto B907;
      932: goto B932;
      944: goto B944;
      945: goto B945;
      970: goto B970;
      982: goto B982;
      983: goto B983;
      987: goto B987;
    else D.Trap('invalid continuation') end;
  B667:
    D.SaveValues();
    D.Reserve(2);
    v1 := D.Pool()+28;
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v3);
    D.ResultWord(8);
    PC := 683;
    D.Invoke(D.Target(7),1);
    Exit;
  B683:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := LongInt(Int64(v2) + (4));
    v4 := LongInt(Int64(v3) + (1));
    v5 := -(1);
    D.Words[D.Check(Int64(v4)+0)] := v5;
    D.Words[D.Check(Int64(v3)+0)] := 2147483520;
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v7)+7)] := 2147483520;
    v8 := D.Words[D.Check(D.Frame^+8)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    v10 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v9)+0)] := v10;
    v11 := D.Words[D.Check(D.Frame^+8)];
    v12 := D.Words[D.Check(Int64(v11)+0)];
    if v12=$7FFFFF80 then D.Trap('NIL');
    v13 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v12)+3)] := v13;
    v14 := D.Words[D.Check(D.Frame^+5)];
    v15 := Ord((v14>=0) and (v14<=8));
    D.ResultWord(v14);
    if v15=0 then begin D.Step(983); goto B983 end else begin D.Step(720); goto B720 end;
  B720:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B723:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 255;
    v4 := D.Pool()+10;
    D.ResultWord(v4);
    D.ResultWord(4);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 748;
    D.Invoke(D.Target(3),4);
    Exit;
  B748:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.ResultWord(v1);
    D.ResultWord(255);
    D.ResultWord(v3);
    PC := 756;
    D.Enter(8,D.Frame^);
    Exit;
  B756:
    D.ReturnFrame();
    Exit;
  B757:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 255;
    v4 := D.Pool()+12;
    D.ResultWord(v4);
    D.ResultWord(4);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 782;
    D.Invoke(D.Target(3),4);
    Exit;
  B782:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.ResultWord(v1);
    D.ResultWord(255);
    D.ResultWord(v3);
    PC := 790;
    D.Enter(8,D.Frame^);
    Exit;
  B790:
    D.ReturnFrame();
    Exit;
  B791:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 796;
    D.Enter(8,D.Frame^);
    Exit;
  B796:
    D.ReturnFrame();
    Exit;
  B797:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 255;
    v4 := D.Pool()+14;
    D.ResultWord(v4);
    D.ResultWord(6);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 822;
    D.Invoke(D.Target(3),4);
    Exit;
  B822:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.ResultWord(v1);
    D.ResultWord(255);
    D.ResultWord(v3);
    PC := 830;
    D.Enter(10,D.Frame^);
    Exit;
  B830:
    D.ReturnFrame();
    Exit;
  B831:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 255;
    v4 := D.Pool()+16;
    D.ResultWord(v4);
    D.ResultWord(6);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 856;
    D.Invoke(D.Target(3),4);
    Exit;
  B856:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Pool()+18;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.ResultWord(v1);
    D.ResultWord(255);
    D.ResultWord(v2);
    D.ResultWord(2);
    D.ResultWord(v4);
    PC := 868;
    D.Enter(12,D.Frame^);
    Exit;
  B868:
    D.ReturnFrame();
    Exit;
  B869:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 255;
    v4 := D.Pool()+19;
    D.ResultWord(v4);
    D.ResultWord(6);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 894;
    D.Invoke(D.Target(3),4);
    Exit;
  B894:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Pool()+21;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.ResultWord(v1);
    D.ResultWord(255);
    D.ResultWord(v2);
    D.ResultWord(2);
    D.ResultWord(v4);
    PC := 906;
    D.Enter(12,D.Frame^);
    Exit;
  B906:
    D.ReturnFrame();
    Exit;
  B907:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 255;
    v4 := D.Pool()+22;
    D.ResultWord(v4);
    D.ResultWord(6);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 932;
    D.Invoke(D.Target(3),4);
    Exit;
  B932:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Pool()+24;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.ResultWord(v1);
    D.ResultWord(255);
    D.ResultWord(v2);
    D.ResultWord(2);
    D.ResultWord(v4);
    PC := 944;
    D.Enter(12,D.Frame^);
    Exit;
  B944:
    D.ReturnFrame();
    Exit;
  B945:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 255;
    v4 := D.Pool()+25;
    D.ResultWord(v4);
    D.ResultWord(6);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 970;
    D.Invoke(D.Target(3),4);
    Exit;
  B970:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Pool()+27;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.ResultWord(v1);
    D.ResultWord(255);
    D.ResultWord(v2);
    D.ResultWord(1);
    D.ResultWord(v4);
    PC := 982;
    D.Enter(12,D.Frame^);
    Exit;
  B982:
    D.ReturnFrame();
    Exit;
  B983:
    v1 := D.Argument();
    D.Trap('TRAP 72');
    Exit;
  B987:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B988, B1003, B1013, B1018, B1025, B1037, B1043, B1056, B1058, B1068, B1076, B1087, B1097, B1104, B1111, B1117, B1122, B1124, B1129, B1136, B1138, B1146, B1159, B1164;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      988: goto B988;
      1003: goto B1003;
      1013: goto B1013;
      1018: goto B1018;
      1025: goto B1025;
      1037: goto B1037;
      1043: goto B1043;
      1056: goto B1056;
      1058: goto B1058;
      1068: goto B1068;
      1076: goto B1076;
      1087: goto B1087;
      1097: goto B1097;
      1104: goto B1104;
      1111: goto B1111;
      1117: goto B1117;
      1122: goto B1122;
      1124: goto B1124;
      1129: goto B1129;
      1136: goto B1136;
      1138: goto B1138;
      1146: goto B1146;
      1159: goto B1159;
      1164: goto B1164;
    else D.Trap('invalid continuation') end;
  B988:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord((Cardinal(v4)<32) and Odd(Cardinal(7) shr (v4 and 31)));
    if v5=0 then begin D.Step(1058); goto B1058 end else begin D.Step(1003); goto B1003 end;
  B1003:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+7)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := Ord(v3 <> 2147483520);
    if v4=0 then begin D.Step(1159); goto B1159 end else begin D.Step(1013); goto B1013 end;
  B1013:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v1);
    PC := 1018;
    D.Invoke(D.Target(4),3);
    Exit;
  B1018:
    v1 := D.Pool()+37;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(v3);
    PC := 1025;
    D.Enter(5,D.Frame^);
    Exit;
  B1025:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (1));
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 1037;
    D.Invoke(D.Target(7),3);
    Exit;
  B1037:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(6);
    PC := 1043;
    D.Invoke(D.Target(7),2);
    Exit;
  B1043:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := LongInt(Int64(v2) + (4));
    v4 := LongInt(Int64(v3) + (1));
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 1056;
    D.Invoke(D.Target(7),3);
    Exit;
  B1056:
    begin D.Step(1159); goto B1159 end;
  B1058:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord((Cardinal(v3)<32) and Odd(Cardinal(480) shr (v3 and 31)));
    if v4=0 then begin D.Step(1138); goto B1138 end else begin D.Step(1068); goto B1068 end;
  B1068:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := Ord(v3 <> 2147483520);
    if v4=0 then begin D.Step(1159); goto B1159 end else begin D.Step(1076); goto B1076 end;
  B1076:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+7)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+2)];
    if v6=0 then begin D.Step(1111); goto B1111 end else begin D.Step(1087); goto B1087 end;
  B1087:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord((Cardinal(v3)<32) and Odd(Cardinal(384) shr (v3 and 31)));
    if v4=0 then begin D.Step(1111); goto B1111 end else begin D.Step(1097); goto B1097 end;
  B1097:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.ExternalWord(D.Target(4),6);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1104;
    D.Invoke(D.Target(4),44);
    Exit;
  B1104:
    v1 := D.Pool()+38;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(v3);
    PC := 1111;
    D.Enter(5,D.Frame^);
    Exit;
  B1111:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+2)];
    if v3=0 then begin D.Step(1124); goto B1124 end else begin D.Step(1117); goto B1117 end;
  B1117:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 1122;
    D.Invoke(D.Target(4),3);
    Exit;
  B1122:
    begin D.Step(1129); goto B1129 end;
  B1124:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 1129;
    D.Invoke(D.Target(4),4);
    Exit;
  B1129:
    v1 := D.Pool()+39;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(v3);
    PC := 1136;
    D.Enter(5,D.Frame^);
    Exit;
  B1136:
    begin D.Step(1159); goto B1159 end;
  B1138:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 = 4);
    if v4=0 then begin D.Step(1159); goto B1159 end else begin D.Step(1146); goto B1146 end;
  B1146:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := LongInt(Int64(v2) + (4));
    v4 := LongInt(Int64(v3) + (1));
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 1159;
    D.Invoke(D.Target(7),3);
    Exit;
  B1159:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(8);
    PC := 1164;
    D.Invoke(D.Target(7),2);
    Exit;
  B1164:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B1165, B1176, B1181, B1186, B1197, B1204, B1210, B1212;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1165: goto B1165;
      1176: goto B1176;
      1181: goto B1181;
      1186: goto B1186;
      1197: goto B1197;
      1204: goto B1204;
      1210: goto B1210;
      1212: goto B1212;
    else D.Trap('invalid continuation') end;
  B1165:
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    v1 := D.Words[D.Global(2)];
    v2 := D.ExternalWord(D.Target(4),4);
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(1181); goto B1181 end else begin D.Step(1176); goto B1176 end;
  B1176:
    v1 := D.Global(2);
    D.ResultWord(v1);
    PC := 1181;
    D.Invoke(D.Target(4),61);
    Exit;
  B1181:
    v1 := D.Words[D.Global(4)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1212); goto B1212 end else begin D.Step(1186); goto B1186 end;
  B1186:
    v1 := D.Words[D.Global(4)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Global(4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v3);
    PC := 1197;
    D.Invoke(D.Target(6),7);
    Exit;
  B1197:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v2);
    PC := 1204;
    D.Invoke(D.Target(4),3);
    Exit;
  B1204:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 1210;
    D.Invoke(D.Target(7),2);
    Exit;
  B1210:
    begin D.Step(1181); goto B1181 end;
  B1212:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B1213, B1249, B1264;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      1213: goto B1213;
      1249: goto B1249;
      1264: goto B1264;
    else D.Trap('invalid continuation') end;
  B1213:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(32);
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+8)] := v5;
    v6 := D.Reserve(2);
    v7 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v6)+1)] := v7;
    D.Words[D.Check(Int64(v6)+0)] := 127;
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Pool()+40;
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(17);
    D.SaveValues();
    v10 := D.Words[D.Check(D.Frame^+8)];
    v11 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v10)+0)] := v11;
    D.RestoreValues(v10);
    D.ResultWord(0);
    PC := 1249;
    D.Invoke(D.Target(5),6);
    Exit;
  B1249:
    D.Release(3);
    v1 := D.Pool()+45;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    D.Store(v5);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1264;
    D.IndirectCall();
    Exit;
  B1264:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B1267, B1283, B1289, B1297, B1298, B1309, B1315, B1323, B1324, B1330;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1267: goto B1267;
      1283: goto B1283;
      1289: goto B1289;
      1297: goto B1297;
      1298: goto B1298;
      1309: goto B1309;
      1315: goto B1315;
      1323: goto B1323;
      1324: goto B1324;
      1330: goto B1330;
    else D.Trap('invalid continuation') end;
  B1267:
    D.SaveValues();
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1283;
    D.Invoke(D.Target(6),1);
    Exit;
  B1283:
    v1 := D.ExternalWord(D.Target(6),3);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1298); goto B1298 end else begin D.Step(1289); goto B1289 end;
  B1289:
    v1 := D.ExternalWord(D.Target(6),5);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1297;
    D.Enter(13,v4);
    Exit;
  B1297:
    D.ReturnFrame();
    Exit;
  B1298:
    v1 := D.Check(D.Frame^+9);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Pool()+46;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(2);
    PC := 1309;
    D.Invoke(D.Target(4),1);
    Exit;
  B1309:
    v1 := D.ExternalWord(D.Target(4),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1324); goto B1324 end else begin D.Step(1315); goto B1315 end;
  B1315:
    v1 := D.ExternalWord(D.Target(4),9);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1323;
    D.Enter(13,v4);
    Exit;
  B1323:
    D.ReturnFrame();
    Exit;
  B1324:
    v1 := D.Check(D.Frame^+10);
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 1330;
    D.Invoke(D.Target(7),1);
    Exit;
  B1330:
    v1 := D.Words[D.Check(D.Frame^+10)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v3)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^+10)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v5)+2)] := v6;
    v7 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Global(4)] := v7;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B1345, B1355, B1361, B1363, B1365, B1371, B1377, B1385, B1387;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1345: goto B1345;
      1355: goto B1355;
      1361: goto B1361;
      1363: goto B1363;
      1365: goto B1365;
      1371: goto B1371;
      1377: goto B1377;
      1385: goto B1385;
      1387: goto B1387;
    else D.Trap('invalid continuation') end;
  B1345:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v4 < 0);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(1361); goto B1361 end end else begin D.Step(1355); goto B1355 end;
  B1355:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (0<0) or (0>v2) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,0)];
    v4 := Ord(v3=0);
    D.ResultWord(v4);
    begin D.Step(1361); goto B1361 end;
  B1361:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1365); goto B1365 end else begin D.Step(1363); goto B1363 end;
  B1363:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1365:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1371;
    D.Invoke(D.Target(4),60);
    Exit;
  B1371:
    v1 := D.ExternalWord(D.Target(4),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1387); goto B1387 end else begin D.Step(1377); goto B1377 end;
  B1377:
    v1 := D.ExternalWord(D.Target(4),9);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1385;
    D.Enter(13,v4);
    Exit;
  B1385:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1387:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B1389, B1401, B1406, B1409, B1413, B1420, B1423, B1427, B1429, B1438, B1449, B1454, B1462, B1464, B1465, B1482, B1497, B1514, B1524, B1525, B1532, B1537, B1545, B1547, B1548;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      1389: goto B1389;
      1401: goto B1401;
      1406: goto B1406;
      1409: goto B1409;
      1413: goto B1413;
      1420: goto B1420;
      1423: goto B1423;
      1427: goto B1427;
      1429: goto B1429;
      1438: goto B1438;
      1449: goto B1449;
      1454: goto B1454;
      1462: goto B1462;
      1464: goto B1464;
      1465: goto B1465;
      1482: goto B1482;
      1497: goto B1497;
      1514: goto B1514;
      1524: goto B1524;
      1525: goto B1525;
      1532: goto B1532;
      1537: goto B1537;
      1545: goto B1545;
      1547: goto B1547;
      1548: goto B1548;
    else D.Trap('invalid continuation') end;
  B1389:
    D.SaveValues();
    D.Reserve(3);
    v1 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+12)] := v2;
    PC := 1401;
    D.Enter(4,D.Frame^);
    Exit;
  B1401:
    v1 := D.Global(2);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1406;
    D.Enter(15,D.Frame^);
    Exit;
  B1406:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1413); goto B1413 end else begin D.Step(1409); goto B1409 end;
  B1409:
    v1 := D.ExternalWord(D.Target(4),4);
    D.Words[D.Global(2)] := v1;
    begin D.Step(1413); goto B1413 end;
  B1413:
    v1 := D.Global(3);
    v2 := D.Words[D.Check(D.Frame^-1)];
    v3 := D.Words[D.Check(D.Frame^-2)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1420;
    D.Enter(15,D.Frame^);
    Exit;
  B1420:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1427); goto B1427 end else begin D.Step(1423); goto B1423 end;
  B1423:
    v1 := D.ExternalWord(D.Target(4),4);
    D.Words[D.Global(3)] := v1;
    begin D.Step(1427); goto B1427 end;
  B1427:
    D.Words[D.Check(D.Frame^+9)] := 0;
    begin D.Step(1429); goto B1429 end;
  B1429:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(32);
    PC := 1438;
    D.Invoke(D.Target(3),12);
    Exit;
  B1438:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Check(D.Frame^+9);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(61);
    PC := 1449;
    D.Invoke(D.Target(3),13);
    Exit;
  B1449:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 > v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(1462); goto B1462 end end else begin D.Step(1454); goto B1454 end;
  B1454:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 <> 61);
    D.ResultWord(v5);
    begin D.Step(1462); goto B1462 end;
  B1462:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1465); goto B1465 end else begin D.Step(1464); goto B1464 end;
  B1464:
    D.ReturnFrame();
    Exit;
  B1465:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 255;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := D.Words[D.Check(D.Frame^+10)];
    v8 := LongInt(Int64(v6) - (v7));
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v8);
    PC := 1482;
    D.Invoke(D.Target(3),9);
    Exit;
  B1482:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Check(D.Frame^+9);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(32);
    PC := 1497;
    D.Invoke(D.Target(3),13);
    Exit;
  B1497:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 255;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := D.Words[D.Check(D.Frame^+10)];
    v8 := LongInt(Int64(v6) - (v7));
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v8);
    PC := 1514;
    D.Invoke(D.Target(3),9);
    Exit;
  B1514:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Pool()+47;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(1525); goto B1525 end else begin D.Step(1524); goto B1524 end;
  B1524:
    D.ReturnFrame();
    Exit;
  B1525:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    D.ResultWord(255);
    D.ResultWord(v2);
    D.ResultWord(255);
    PC := 1532;
    D.Enter(14,D.Frame^);
    Exit;
  B1532:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 > v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(1545); goto B1545 end end else begin D.Step(1537); goto B1537 end;
  B1537:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 <> 32);
    D.ResultWord(v5);
    begin D.Step(1545); goto B1545 end;
  B1545:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1548); goto B1548 end else begin D.Step(1547); goto B1547 end;
  B1547:
    D.ReturnFrame();
    Exit;
  B1548:
    v1 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(1429); goto B1429 end;
  end;
  procedure Routine0;
  label B1553;
  var v1, v2: LongInt;
  begin
    case PC of
      1553: goto B1553;
    else D.Trap('invalid continuation') end;
  B1553:
    D.Words[D.Global(2)] := 2147483520;
    D.Words[D.Global(3)] := 2147483520;
    D.Words[D.Global(4)] := 2147483520;
    v1 := D.ExternalWord(D.Target(4),4);
    D.Words[D.Global(2)] := v1;
    v2 := D.ExternalWord(D.Target(4),4);
    D.Words[D.Global(3)] := v2;
    D.Words[D.Global(4)] := 2147483520;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    64..133: Routine5;
    134..178: Routine6;
    194..283: Routine7;
    300..426: Routine8;
    427..431: Routine9;
    432..537: Routine10;
    538..579: Routine11;
    580..662: Routine12;
    667..987: Routine1;
    988..1164: Routine2;
    1165..1212: Routine4;
    1213..1264: Routine13;
    1267..1330: Routine14;
    1345..1387: Routine15;
    1389..1548: Routine3;
    1553..1553: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

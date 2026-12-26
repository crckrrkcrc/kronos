unit ExAot619_pedChain;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from ped.1/pedChain.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init619(var Image: TCodeModule);
procedure Run619(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init619(var Image: TCodeModule);
  const DataBytes: array[0..783] of Byte = (
    112,101,100,67,104,97,105,110,0,0,0,0,32,32,42,42,42,42,42,32,76,105,110,101,32,37,51,100,32,37,50,100,
    46,32,37,115,92,110,0,0,37,115,92,110,0,0,0,0,69,114,114,111,114,32,114,101,97,100,105,110,103,32,99,111,
    109,109,97,110,100,32,102,105,108,101,46,92,110,0,0,0,37,52,100,92,114,0,0,0,78,101,115,116,105,110,103,32,
    109,97,99,114,111,46,0,0,78,101,115,116,105,110,103,32,109,97,99,114,111,46,0,0,85,110,107,110,111,119,110,32,
    99,104,97,114,46,0,0,0,250,1,0,0,50,2,0,0,244,1,0,0,183,2,0,0,183,2,0,0,183,2,0,0,
    183,2,0,0,183,2,0,0,183,2,0,0,183,2,0,0,244,1,0,0,244,1,0,0,183,2,0,0,183,2,0,0,
    183,2,0,0,183,2,0,0,183,2,0,0,183,2,0,0,183,2,0,0,183,2,0,0,183,2,0,0,183,2,0,0,
    183,2,0,0,183,2,0,0,244,1,0,0,244,1,0,0,183,2,0,0,244,1,0,0,32,42,42,42,32,32,67,114,
    101,97,116,101,100,32,110,101,119,32,115,105,103,110,97,108,58,32,37,115,92,110,0,0,67,104,105,112,32,116,121,112,
    101,32,37,115,0,0,0,0,32,110,111,116,32,102,111,117,110,100,32,105,110,32,109,111,100,101,108,44,32,101,110,116,
    101,114,32,102,105,108,101,32,110,97,109,101,58,32,0,0,92,110,0,0,0,0,0,0,67,104,105,112,32,116,121,112,
    101,32,109,117,115,116,32,98,101,32,100,101,102,105,110,101,100,46,0,0,32,42,42,42,32,32,67,114,101,97,116,101,
    100,32,110,101,119,32,99,104,105,112,58,32,37,115,92,110,0,0,0,0,73,108,108,101,103,97,108,32,99,104,105,112,
    32,110,97,109,101,46,0,0,73,108,108,101,103,97,108,32,99,104,105,112,32,116,121,112,101,46,0,0,73,108,108,101,
    103,97,108,32,99,111,45,111,100,105,110,97,116,101,115,46,0,0,0,0,73,108,108,101,103,97,108,32,99,111,45,111,
    100,105,110,97,116,101,115,46,0,0,0,0,73,108,108,101,103,97,108,32,114,111,116,97,116,105,111,110,46,0,0,0,
    73,108,108,101,103,97,108,32,118,97,108,117,101,46,0,0,77,117,115,116,32,98,101,32,112,105,110,32,110,117,109,98,
    101,114,46,0,77,117,115,116,32,98,101,32,45,32,46,0,77,117,115,116,32,98,101,32,115,105,103,110,97,108,32,110,
    97,109,101,46,0,0,0,0,73,108,108,101,103,97,108,32,112,105,110,32,110,111,46,0,32,32,32,32,32,99,104,105,
    112,32,32,32,32,32,32,32,112,105,110,32,32,32,115,105,103,110,97,108,92,110,0,0,37,49,53,115,32,37,51,100,
    32,37,45,49,53,115,92,110,0,0,0,0,73,108,108,101,103,97,108,32,99,111,45,111,100,105,110,97,116,101,115,46,
    0,0,0,0,73,108,108,101,103,97,108,32,99,111,45,111,100,105,110,97,116,101,115,46,0,0,0,0,7,7,0,0,
    102,6,0,0,44,0,0,0,98,0,0,0,201,0,0,0,228,0,0,0,212,1,0,0,139,3,0,0,229,3,0,0,
    93,4,0,0,210,4,0,0,20,0,0,0,4,0,0,0,11,0,0,0,210,0,0,0,10,0,0,0,251,0,0,0,
    5,0,0,0,64,0,0,0,2,0,0,0,88,1,0,0);

  begin with Image do begin
    Name := 'pedChain'; Path := Name+'.pas';
    Pool := 175; Procs := 11; Code := Procs;
    Multi := 5; Extra := 873;
    Globals := 29; SetLength(Imports,4);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 620;
    Imports[1].Target := 32;
    Imports[2].Target := 852;
    Imports[3].Target := 849;
  end end;

procedure Run619(var PC: Integer; const D: TDirectContext);
  procedure Routine2;
  label B44, B46, B57, B73, B83, B97;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      44: goto B44;
      46: goto B46;
      57: goto B57;
      73: goto B73;
      83: goto B83;
      97: goto B97;
    else D.Trap('invalid continuation') end;
  B44:
    D.Reserve(3);
    begin D.Step(46); goto B46 end;
  B46:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := v4 div 4+1;
    v6 := D.Reserve(v5);
    D.Words[D.Check(D.Frame^+5)] := v6;
    D.CopyWords(v6,v3,v5);
    v7 := D.Words[D.Global(3)];
    v8 := Ord(v7 <= 7);
    if v8=0 then begin D.Step(97); goto B97 end else begin D.Step(57); goto B57 end;
  B57:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(3)];
    if (v2<0) or (v2>7) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*43);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := LongInt(Int64(v3) + (3));
    D.ResultWord(v4);
    D.ResultWord(79);
    PC := 73;
    D.Invoke(D.Target(2),2);
    Exit;
  B73:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Check(Int64(v1)+23);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(79);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 83;
    D.Invoke(D.Target(2),3);
    Exit;
  B83:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(6)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Global(9)];
    D.Words[D.Check(Int64(v3)+2)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Global(7)];
    D.Words[D.Check(Int64(v5)+1)] := v6;
    D.Words[D.Global(4)] := 1;
    v7 := D.Global(3);
    Inc(D.Words[D.Check(v7)],1);
    begin D.Step(97); goto B97 end;
  B97:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B98, B111, B114, B143, B151, B154, B164, B189, B200;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      98: goto B98;
      111: goto B111;
      114: goto B114;
      143: goto B143;
      151: goto B151;
      154: goto B154;
      164: goto B164;
      189: goto B189;
      200: goto B200;
    else D.Trap('invalid continuation') end;
  B98:
    D.Reserve(3);
    D.Words[D.Check(D.Frame^+4)] := 0;
    v1 := D.Words[D.Global(3)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(200); goto B200 end else begin D.Step(111); goto B111 end;
  B111:
    PC := 114;
    D.Invoke(D.Target(1),14);
    Exit;
  B114:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>7) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*43);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Pool()+3;
    v5 := D.Reserve(0);
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    D.Store(v7);
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(Int64(v8)+1)];
    D.Store(v9);
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := D.Check(Int64(v10)+23);
    D.Store(v11);
    D.ResultWord(v4);
    D.ResultWord(26);
    D.ResultWord(v5);
    D.ResultWord(2);
    PC := 143;
    D.Invoke(D.Target(1),12);
    Exit;
  B143:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(154); goto B154 end else begin D.Step(151); goto B151 end;
  B151:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+2)] := 0;
    begin D.Step(154); goto B154 end;
  B154:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (3));
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    D.ResultWord(v2);
    D.ResultWord(79);
    D.ResultWord(v4);
    PC := 164;
    D.Invoke(D.Target(2),8);
    Exit;
  B164:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (3));
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    if (v4<0) or (v4>79) then D.Trap('range');
    D.Bytes[D.ByteIndex(v2,v4)] := Byte(36);
    v5 := D.Pool()+10;
    v6 := D.Reserve(0);
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := LongInt(Int64(v7) + (3));
    D.Store(v8);
    D.ResultWord(v5);
    D.ResultWord(4);
    D.ResultWord(v6);
    D.ResultWord(0);
    PC := 189;
    D.Invoke(D.Target(1),12);
    Exit;
  B189:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(111); goto B111 end else begin D.Step(200); goto B200 end;
  B200:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B201, B207, B209, B220, B224, B227;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      201: goto B201;
      207: goto B207;
      209: goto B209;
      220: goto B220;
      224: goto B224;
      227: goto B227;
    else D.Trap('invalid continuation') end;
  B201:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(209); goto B209 end else begin D.Step(207); goto B207 end;
  B207:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B209:
    v1 := D.Pool()+12;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(29);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 220;
    D.Invoke(D.Target(1),12);
    Exit;
  B220:
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B224:
    D.Trap('TRAP 70');
    Exit;
  B227:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B228, B237, B240, B258, B270, B282, B299, B308, B310, B314, B319, B322, B331, B343, B345, B351, B375, B379, B396, B401, B408, B409, B418, B425, B431, B440, B448, B449, B452, B456;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      228: goto B228;
      237: goto B237;
      240: goto B240;
      258: goto B258;
      270: goto B270;
      282: goto B282;
      299: goto B299;
      308: goto B308;
      310: goto B310;
      314: goto B314;
      319: goto B319;
      322: goto B322;
      331: goto B331;
      343: goto B343;
      345: goto B345;
      351: goto B351;
      375: goto B375;
      379: goto B379;
      396: goto B396;
      401: goto B401;
      408: goto B408;
      409: goto B409;
      418: goto B418;
      425: goto B425;
      431: goto B431;
      440: goto B440;
      448: goto B448;
      449: goto B449;
      452: goto B452;
      456: goto B456;
    else D.Trap('invalid continuation') end;
  B228:
    D.Reserve(2);
    v1 := D.Words[D.Global(18)];
    v2 := Ord(v1 = 30);
    if v2=0 then begin D.Step(345); goto B345 end else begin D.Step(237); goto B237 end;
  B237:
    v1 := D.Words[D.Global(4)];
    if v1=0 then begin D.Step(310); goto B310 end else begin D.Step(240); goto B240 end;
  B240:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(8)];
    if (v2<0) or (v2>255) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    D.Words[D.Check(D.Frame^+4)] := 0;
    v3 := D.Words[D.Global(3)];
    v4 := LongInt(Int64(v3) - (1));
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := Ord(v4 >= 0);
    if v5=0 then begin D.Step(308); goto B308 end else begin D.Step(258); goto B258 end;
  B258:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>7) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*43);
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Global(6)];
    v6 := Ord(v4 = v5);
    if v6=0 then begin D.Step(299); goto B299 end else begin D.Step(270); goto B270 end;
  B270:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>7) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*43);
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Global(7)];
    v6 := Ord(v4 = v5);
    if v6=0 then begin D.Step(299); goto B299 end else begin D.Step(282); goto B282 end;
  B282:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>7) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*43);
    v4 := LongInt(Int64(v3) + (3));
    v5 := D.Words[D.Global(5)];
    D.ResultWord(v4);
    D.ResultWord(79);
    D.ResultWord(v5);
    D.ResultWord(255);
    PC := 299;
    D.Invoke(D.Target(2),3);
    Exit;
  B299:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(258); goto B258 end else begin D.Step(308); goto B308 end;
  B308:
    D.Words[D.Global(4)] := 0;
    begin D.Step(310); goto B310 end;
  B310:
    v1 := D.Words[D.Global(16)];
    if v1=0 then begin D.Step(319); goto B319 end else begin D.Step(314); goto B314 end;
  B314:
    v1 := D.Global(7);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(322); goto B322 end;
  B319:
    v1 := D.Global(6);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(322); goto B322 end;
  B322:
    v1 := -(1);
    D.Words[D.Global(8)] := v1;
    v2 := D.Words[D.Global(6)];
    v3 := v2 and (15);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(345); goto B345 end else begin D.Step(331); goto B331 end;
  B331:
    v1 := D.Pool()+20;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(6)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 343;
    D.Invoke(D.Target(1),12);
    Exit;
  B343:
    D.Release(1);
    begin D.Step(345); goto B345 end;
  B345:
    D.Words[D.Global(18)] := 0;
    v1 := D.Words[D.Global(15)];
    if v1=0 then begin D.Step(375); goto B375 end else begin D.Step(351); goto B351 end;
  B351:
    v1 := D.Words[D.Global(11)];
    v2 := D.Words[D.Global(12)];
    if (v2<0) or (v2>9) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*21);
    v4 := D.Words[D.Global(13)];
    if (v4<0) or (v4>80) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v3,v4)];
    D.Words[D.Global(18)] := v5;
    v6 := D.Global(13);
    Inc(D.Words[D.Check(v6)],1);
    v7 := D.Words[D.Global(18)];
    v8 := Ord(v7 <> 0);
    D.Words[D.Global(15)] := v8;
    begin D.Step(452); goto B452 end;
  B375:
    v1 := D.Words[D.Global(16)];
    if v1=0 then begin D.Step(440); goto B440 end else begin D.Step(379); goto B379 end;
  B379:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Global(14)];
    if (v2<0) or (v2>1000) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    D.Words[D.Global(18)] := v3;
    v4 := D.Global(14);
    Inc(D.Words[D.Check(v4)],1);
    v5 := D.Words[D.Global(18)];
    v6 := Ord(v5=0);
    if v6=0 then begin D.Step(401); goto B401 end else begin D.Step(396); goto B396 end;
  B396:
    D.Words[D.Global(16)] := 0;
    D.Words[D.Global(7)] := 0;
    begin D.Step(401); goto B401 end;
  B401:
    v1 := D.Words[D.Global(18)];
    v2 := Ord(v1 = 33);
    if v2=0 then begin D.Step(452); goto B452 end else begin D.Step(408); goto B408 end;
  B408:
    PC := 409;
    D.Enter(5,D.Frame^);
    Exit;
  B409:
    D.Words[D.Global(12)] := 0;
    v1 := D.Words[D.Global(18)];
    v2 := Ord(v1 >= 48);
    if v2=0 then begin D.Step(431); goto B431 end else begin D.Step(418); goto B418 end;
  B418:
    v1 := D.Words[D.Global(18)];
    v2 := Ord(v1 <= 57);
    if v2=0 then begin D.Step(431); goto B431 end else begin D.Step(425); goto B425 end;
  B425:
    v1 := D.Words[D.Global(18)];
    v2 := LongInt(Int64(v1) - (48));
    D.Words[D.Global(12)] := v2;
    begin D.Step(431); goto B431 end;
  B431:
    D.Words[D.Global(18)] := 0;
    D.Words[D.Global(13)] := 0;
    D.Words[D.Global(15)] := 1;
    begin D.Step(452); goto B452 end;
  B440:
    v1 := D.Words[D.Global(17)];
    v2 := D.Global(18);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 448;
    D.Invoke(D.Target(1),6);
    Exit;
  B448:
    PC := 449;
    D.Enter(4,D.Frame^);
    Exit;
  B449:
    v1 := D.Argument();
    v2 := Ord(v1 < 0);
    begin D.Step(452); goto B452 end;
  B452:
    v1 := D.Words[D.Global(18)];
    if v1=0 then begin D.Step(345); goto B345 end else begin D.Step(456); goto B456 end;
  B456:
    v1 := D.Global(8);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(5)];
    v3 := D.Words[D.Global(8)];
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := D.Words[D.Global(18)];
    D.Bytes[D.ByteIndex(v2,v3)] := Byte(v4);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B468, B474, B481, B482, B484, B497, B500, B505, B506, B510, B515, B518, B525, B538, B540, B560, B562, B566, B571, B575, B582, B583, B585, B592, B597, B604, B611, B629, B631, B644, B651, B652, B654, B665, B686, B692, B694, B695, B702, B707, B709, B716, B721, B723, B730, B735, B737, B742, B744, B749, B754, B765, B766, B773, B778, B780, B787, B792, B794, B801, B808, B813, B815, B822, B827, B830, B838, B845, B852, B858, B871, B878, B883, B886, B887, B894, B895, B898, B903, B904;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      468: goto B468;
      474: goto B474;
      481: goto B481;
      482: goto B482;
      484: goto B484;
      497: goto B497;
      500: goto B500;
      505: goto B505;
      506: goto B506;
      510: goto B510;
      515: goto B515;
      518: goto B518;
      525: goto B525;
      538: goto B538;
      540: goto B540;
      560: goto B560;
      562: goto B562;
      566: goto B566;
      571: goto B571;
      575: goto B575;
      582: goto B582;
      583: goto B583;
      585: goto B585;
      592: goto B592;
      597: goto B597;
      604: goto B604;
      611: goto B611;
      629: goto B629;
      631: goto B631;
      644: goto B644;
      651: goto B651;
      652: goto B652;
      654: goto B654;
      665: goto B665;
      686: goto B686;
      692: goto B692;
      694: goto B694;
      695: goto B695;
      702: goto B702;
      707: goto B707;
      709: goto B709;
      716: goto B716;
      721: goto B721;
      723: goto B723;
      730: goto B730;
      735: goto B735;
      737: goto B737;
      742: goto B742;
      744: goto B744;
      749: goto B749;
      754: goto B754;
      765: goto B765;
      766: goto B766;
      773: goto B773;
      778: goto B778;
      780: goto B780;
      787: goto B787;
      792: goto B792;
      794: goto B794;
      801: goto B801;
      808: goto B808;
      813: goto B813;
      815: goto B815;
      822: goto B822;
      827: goto B827;
      830: goto B830;
      838: goto B838;
      845: goto B845;
      852: goto B852;
      858: goto B858;
      871: goto B871;
      878: goto B878;
      883: goto B883;
      886: goto B886;
      887: goto B887;
      894: goto B894;
      895: goto B895;
      898: goto B898;
      903: goto B903;
      904: goto B904;
    else D.Trap('invalid continuation') end;
  B468:
    D.Reserve(4);
    v1 := D.Pool()+34;
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin D.Step(474); goto B474 end;
  B474:
    v1 := D.Words[D.Global(18)];
    v2 := Ord(v1 = 32);
    if v2=0 then begin D.Step(484); goto B484 end else begin D.Step(481); goto B481 end;
  B481:
    PC := 482;
    D.Enter(5,D.Frame^);
    Exit;
  B482:
    begin D.Step(474); goto B474 end;
  B484:
    v1 := D.Words[D.Global(8)];
    D.Words[D.Global(9)] := v1;
    v2 := D.Words[D.Global(18)];
    v3 := LongInt(Int64(v2) - (34));
    v4 := Ord((v3>=0) and (v3<=27));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(694); goto B694 end else begin D.Step(497); goto B497 end;
  B497:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B500:
    v1 := D.Words[D.Global(18)];
    D.Words[D.Global(19)] := v1;
    PC := 505;
    D.Enter(5,D.Frame^);
    Exit;
  B505:
    D.ReturnFrame();
    Exit;
  B506:
    v1 := D.Words[D.Global(16)];
    if v1=0 then begin D.Step(515); goto B515 end else begin D.Step(510); goto B510 end;
  B510:
    v1 := D.Pool()+22;
    D.ResultWord(v1);
    D.ResultWord(14);
    PC := 515;
    D.Enter(2,D.Frame^);
    Exit;
  B515:
    D.Words[D.Check(D.Frame^+5)] := 0;
    PC := 518;
    D.Enter(5,D.Frame^);
    Exit;
  B518:
    v1 := D.Words[D.Global(18)];
    v2 := Ord(v1 <> 34);
    if v2=0 then begin D.Step(540); goto B540 end else begin D.Step(525); goto B525 end;
  B525:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>1000) then D.Trap('range');
    v3 := D.Words[D.Global(18)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v3);
    v4 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v4)],1);
    PC := 538;
    D.Enter(5,D.Frame^);
    Exit;
  B538:
    begin D.Step(518); goto B518 end;
  B540:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>1000) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(30);
    v3 := D.Words[D.Global(10)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v4) + (1));
    if (v5<0) or (v5>1000) then D.Trap('range');
    D.Bytes[D.ByteIndex(v3,v5)] := Byte(0);
    PC := 560;
    D.Enter(5,D.Frame^);
    Exit;
  B560:
    begin D.Step(474); goto B474 end;
  B562:
    v1 := D.Words[D.Global(16)];
    if v1=0 then begin D.Step(571); goto B571 end else begin D.Step(566); goto B566 end;
  B566:
    v1 := D.Pool()+26;
    D.ResultWord(v1);
    D.ResultWord(14);
    PC := 571;
    D.Enter(2,D.Frame^);
    Exit;
  B571:
    v1 := -(1);
    D.Words[D.Global(12)] := v1;
    PC := 575;
    D.Enter(5,D.Frame^);
    Exit;
  B575:
    v1 := D.Words[D.Global(18)];
    v2 := Ord(v1 = 32);
    if v2=0 then begin D.Step(585); goto B585 end else begin D.Step(582); goto B582 end;
  B582:
    PC := 583;
    D.Enter(5,D.Frame^);
    Exit;
  B583:
    begin D.Step(575); goto B575 end;
  B585:
    v1 := D.Words[D.Global(18)];
    v2 := Ord(v1 <> 35);
    if v2=0 then begin D.Step(654); goto B654 end else begin D.Step(592); goto B592 end;
  B592:
    v1 := D.Global(12);
    Inc(D.Words[D.Check(v1)],1);
    D.Words[D.Check(D.Frame^+5)] := 0;
    begin D.Step(597); goto B597 end;
  B597:
    v1 := D.Words[D.Global(18)];
    v2 := Ord(v1 <> 32);
    if v2=0 then begin D.Step(631); goto B631 end else begin D.Step(604); goto B604 end;
  B604:
    v1 := D.Words[D.Global(18)];
    v2 := Ord(v1 <> 35);
    if v2=0 then begin D.Step(631); goto B631 end else begin D.Step(611); goto B611 end;
  B611:
    v1 := D.Words[D.Global(11)];
    v2 := D.Words[D.Global(12)];
    if (v2<0) or (v2>9) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*21);
    v4 := D.Words[D.Check(D.Frame^+5)];
    if (v4<0) or (v4>80) then D.Trap('range');
    v5 := D.Words[D.Global(18)];
    D.Bytes[D.ByteIndex(v3,v4)] := Byte(v5);
    v6 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v6)],1);
    PC := 629;
    D.Enter(5,D.Frame^);
    Exit;
  B629:
    begin D.Step(597); goto B597 end;
  B631:
    v1 := D.Words[D.Global(11)];
    v2 := D.Words[D.Global(12)];
    if (v2<0) or (v2>9) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*21);
    v4 := D.Words[D.Check(D.Frame^+5)];
    if (v4<0) or (v4>80) then D.Trap('range');
    D.Bytes[D.ByteIndex(v3,v4)] := Byte(0);
    begin D.Step(644); goto B644 end;
  B644:
    v1 := D.Words[D.Global(18)];
    v2 := Ord(v1 = 32);
    if v2=0 then begin D.Step(585); goto B585 end else begin D.Step(651); goto B651 end;
  B651:
    PC := 652;
    D.Enter(5,D.Frame^);
    Exit;
  B652:
    begin D.Step(644); goto B644 end;
  B654:
    v1 := D.Words[D.Global(12)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    D.Words[D.Check(D.Frame^+7)] := 9;
    v3 := Ord(v2 <= 9);
    if v3=0 then begin D.Step(686); goto B686 end else begin D.Step(665); goto B665 end;
  B665:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(12)] := v1;
    v2 := D.Words[D.Global(11)];
    v3 := D.Words[D.Global(12)];
    if (v3<0) or (v3>9) then D.Trap('range');
    v4 := D.Check(Int64(v2)+Int64(v3)*21);
    D.Bytes[D.ByteIndex(v4,0)] := Byte(0);
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := LongInt(Int64(v5) + (1));
    D.Words[D.Check(D.Frame^+4)] := v6;
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := Ord(v6 > v7);
    if v8=0 then begin D.Step(665); goto B665 end else begin D.Step(686); goto B686 end;
  B686:
    D.Words[D.Global(14)] := 0;
    D.Words[D.Global(16)] := 1;
    PC := 692;
    D.Enter(5,D.Frame^);
    Exit;
  B692:
    begin D.Step(474); goto B474 end;
  B694:
    v1 := D.Argument();
    begin D.Step(695); goto B695 end;
  B695:
    v1 := D.Words[D.Global(18)];
    v2 := Ord(v1 >= 65);
    if v2=0 then begin D.ResultWord(0); begin D.Step(707); goto B707 end end else begin D.Step(702); goto B702 end;
  B702:
    v1 := D.Words[D.Global(18)];
    v2 := Ord(v1 <= 90);
    D.ResultWord(v2);
    begin D.Step(707); goto B707 end;
  B707:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(742); goto B742 end end else begin D.Step(709); goto B709 end;
  B709:
    v1 := D.Words[D.Global(18)];
    v2 := Ord(v1 >= 97);
    if v2=0 then begin D.ResultWord(0); begin D.Step(721); goto B721 end end else begin D.Step(716); goto B716 end;
  B716:
    v1 := D.Words[D.Global(18)];
    v2 := Ord(v1 <= 122);
    D.ResultWord(v2);
    begin D.Step(721); goto B721 end;
  B721:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(742); goto B742 end end else begin D.Step(723); goto B723 end;
  B723:
    v1 := D.Words[D.Global(18)];
    v2 := Ord(v1 >= 128);
    if v2=0 then begin D.ResultWord(0); begin D.Step(735); goto B735 end end else begin D.Step(730); goto B730 end;
  B730:
    v1 := D.Words[D.Global(18)];
    v2 := Ord(v1 <= 254);
    D.ResultWord(v2);
    begin D.Step(735); goto B735 end;
  B735:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(742); goto B742 end end else begin D.Step(737); goto B737 end;
  B737:
    v1 := D.Words[D.Global(18)];
    v2 := Ord(v1 = 46);
    D.ResultWord(v2);
    begin D.Step(742); goto B742 end;
  B742:
    v1 := D.Argument();
    if v1=0 then begin D.Step(838); goto B838 end else begin D.Step(744); goto B744 end;
  B744:
    D.Words[D.Global(19)] := 1;
    D.Words[D.Check(D.Frame^+5)] := 0;
    begin D.Step(749); goto B749 end;
  B749:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 < 15);
    if v2=0 then begin D.Step(765); goto B765 end else begin D.Step(754); goto B754 end;
  B754:
    v1 := D.Words[D.Global(20)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := D.Words[D.Global(18)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v3);
    v4 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v4)],1);
    begin D.Step(765); goto B765 end;
  B765:
    PC := 766;
    D.Enter(5,D.Frame^);
    Exit;
  B766:
    v1 := D.Words[D.Global(18)];
    v2 := Ord(v1 >= 65);
    if v2=0 then begin D.ResultWord(0); begin D.Step(778); goto B778 end end else begin D.Step(773); goto B773 end;
  B773:
    v1 := D.Words[D.Global(18)];
    v2 := Ord(v1 <= 90);
    D.ResultWord(v2);
    begin D.Step(778); goto B778 end;
  B778:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(827); goto B827 end end else begin D.Step(780); goto B780 end;
  B780:
    v1 := D.Words[D.Global(18)];
    v2 := Ord(v1 >= 97);
    if v2=0 then begin D.ResultWord(0); begin D.Step(792); goto B792 end end else begin D.Step(787); goto B787 end;
  B787:
    v1 := D.Words[D.Global(18)];
    v2 := Ord(v1 <= 122);
    D.ResultWord(v2);
    begin D.Step(792); goto B792 end;
  B792:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(827); goto B827 end end else begin D.Step(794); goto B794 end;
  B794:
    v1 := D.Words[D.Global(18)];
    v2 := Ord(v1 = 46);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(827); goto B827 end end else begin D.Step(801); goto B801 end;
  B801:
    v1 := D.Words[D.Global(18)];
    v2 := Ord(v1 >= 48);
    if v2=0 then begin D.ResultWord(0); begin D.Step(813); goto B813 end end else begin D.Step(808); goto B808 end;
  B808:
    v1 := D.Words[D.Global(18)];
    v2 := Ord(v1 <= 57);
    D.ResultWord(v2);
    begin D.Step(813); goto B813 end;
  B813:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(827); goto B827 end end else begin D.Step(815); goto B815 end;
  B815:
    v1 := D.Words[D.Global(18)];
    v2 := Ord(v1 >= 128);
    if v2=0 then begin D.ResultWord(0); begin D.Step(827); goto B827 end end else begin D.Step(822); goto B822 end;
  B822:
    v1 := D.Words[D.Global(18)];
    v2 := Ord(v1 <= 254);
    D.ResultWord(v2);
    begin D.Step(827); goto B827 end;
  B827:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(749); goto B749 end else begin D.Step(830); goto B830 end;
  B830:
    v1 := D.Words[D.Global(20)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>15) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    D.ReturnFrame();
    Exit;
  B838:
    v1 := D.Words[D.Global(18)];
    v2 := Ord(v1 >= 48);
    if v2=0 then begin D.Step(887); goto B887 end else begin D.Step(845); goto B845 end;
  B845:
    v1 := D.Words[D.Global(18)];
    v2 := Ord(v1 <= 57);
    if v2=0 then begin D.Step(887); goto B887 end else begin D.Step(852); goto B852 end;
  B852:
    D.Words[D.Global(19)] := 2;
    D.Words[D.Global(21)] := 0;
    begin D.Step(858); goto B858 end;
  B858:
    v1 := D.Words[D.Global(21)];
    v2 := LongInt(Int64(v1) * (10));
    v3 := D.Words[D.Global(18)];
    v4 := LongInt(Int64(v3) - (48));
    v5 := LongInt(Int64(v2) + (v4));
    D.Words[D.Global(21)] := v5;
    PC := 871;
    D.Enter(5,D.Frame^);
    Exit;
  B871:
    v1 := D.Words[D.Global(18)];
    v2 := Ord(v1 >= 48);
    if v2=0 then begin D.ResultWord(0); begin D.Step(883); goto B883 end end else begin D.Step(878); goto B878 end;
  B878:
    v1 := D.Words[D.Global(18)];
    v2 := Ord(v1 <= 57);
    D.ResultWord(v2);
    begin D.Step(883); goto B883 end;
  B883:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(858); goto B858 end else begin D.Step(886); goto B886 end;
  B886:
    D.ReturnFrame();
    Exit;
  B887:
    v1 := D.Words[D.Global(18)];
    v2 := Ord(v1 = 30);
    if v2=0 then begin D.Step(898); goto B898 end else begin D.Step(894); goto B894 end;
  B894:
    PC := 895;
    D.Enter(5,D.Frame^);
    Exit;
  B895:
    begin D.Step(474); goto B474 end;
  B898:
    v1 := D.Pool()+30;
    D.ResultWord(v1);
    D.ResultWord(13);
    PC := 903;
    D.Enter(2,D.Frame^);
    Exit;
  B903:
    PC := 904;
    D.Enter(5,D.Frame^);
    Exit;
  B904:
    begin D.Step(474); goto B474 end;
  end;
  procedure Routine7;
  label B907, B929, B945, B955, B964, B971, B990;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      907: goto B907;
      929: goto B929;
      945: goto B945;
      955: goto B955;
      964: goto B964;
      971: goto B971;
      990: goto B990;
    else D.Trap('invalid continuation') end;
  B907:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := 3+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+4)] := v4;
    D.CopyWords(v4,v2,v3);
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 0;
    v5 := D.Words[D.Global(22)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := LongInt(Int64(v6) - (1));
    D.Words[D.Check(D.Frame^+7)] := v7;
    v8 := Ord(v7 >= 0);
    if v8=0 then begin D.Step(964); goto B964 end else begin D.Step(929); goto B929 end;
  B929:
    v1 := D.Words[D.Global(22)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v3<0) or (v3>65535) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    v5 := LongInt(Int64(v4) + (7));
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.CompareText(v5,v6,v7,v8);
    v9 := Ord(v7 = v8);
    if v9=0 then begin D.Step(955); goto B955 end else begin D.Step(945); goto B945 end;
  B945:
    v1 := D.Words[D.Global(22)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v3<0) or (v3>65535) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    D.ResultWord(v4);
    D.ReturnFrame();
    Exit;
  B955:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(929); goto B929 end else begin D.Step(964); goto B964 end;
  B964:
    v1 := D.Check(D.Frame^+5);
    v2 := D.Words[D.Global(22)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 971;
    D.Invoke(D.Target(4),2);
    Exit;
  B971:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (7));
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ForwardWords(v2,v3,4);
    v4 := D.Pool()+62;
    v5 := D.Reserve(0);
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v6);
    D.ResultWord(v4);
    D.ResultWord(30);
    D.ResultWord(v5);
    D.ResultWord(0);
    PC := 990;
    D.Invoke(D.Target(1),12);
    Exit;
  B990:
    D.Release(1);
    D.Words[D.Global(23)] := 0;
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B997, B1022, B1038, B1048, B1057, B1060, B1072, B1081, B1091, B1101, B1109, B1115;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      997: goto B997;
      1022: goto B1022;
      1038: goto B1038;
      1048: goto B1048;
      1057: goto B1057;
      1060: goto B1060;
      1072: goto B1072;
      1081: goto B1081;
      1091: goto B1091;
      1101: goto B1101;
      1109: goto B1109;
      1115: goto B1115;
    else D.Trap('invalid continuation') end;
  B997:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := 3+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+4)] := v4;
    D.CopyWords(v4,v2,v3);
    v5 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+6)] := v5;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+5)] := 0;
    v6 := D.Words[D.Global(22)];
    v7 := D.Words[D.Check(Int64(v6)+5)];
    v8 := LongInt(Int64(v7) - (1));
    D.Words[D.Check(D.Frame^+8)] := v8;
    v9 := Ord(v8 >= 0);
    if v9=0 then begin D.Step(1057); goto B1057 end else begin D.Step(1022); goto B1022 end;
  B1022:
    v1 := D.Words[D.Global(22)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    if (v3<0) or (v3>65535) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    v5 := LongInt(Int64(v4) + (3));
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.CompareText(v5,v6,v7,v8);
    v9 := Ord(v7 = v8);
    if v9=0 then begin D.Step(1048); goto B1048 end else begin D.Step(1038); goto B1038 end;
  B1038:
    v1 := D.Words[D.Global(22)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    if (v3<0) or (v3>65535) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    D.ResultWord(v4);
    D.ReturnFrame();
    Exit;
  B1048:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1022); goto B1022 end else begin D.Step(1057); goto B1057 end;
  B1057:
    D.Words[D.Global(23)] := 0;
    begin D.Step(1060); goto B1060 end;
  B1060:
    v1 := D.Pool()+70;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(12);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1072;
    D.Invoke(D.Target(1),12);
    Exit;
  B1072:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(15);
    D.ResultWord(v2);
    D.ResultWord(15);
    PC := 1081;
    D.Invoke(D.Target(2),3);
    Exit;
  B1081:
    v1 := D.Pool()+74;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(38);
    D.ResultWord(v2);
    D.ResultWord(15);
    PC := 1091;
    D.Invoke(D.Target(1),35);
    Exit;
  B1091:
    v1 := D.Pool()+84;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1101;
    D.Invoke(D.Target(1),12);
    Exit;
  B1101:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Global(22)];
    D.ResultWord(v1);
    D.ResultWord(15);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1109;
    D.Invoke(D.Target(4),8);
    Exit;
  B1109:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1060); goto B1060 end else begin D.Step(1115); goto B1115 end;
  B1115:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B1117, B1146, B1162, B1172, B1181, B1189, B1195, B1197, B1199, B1208, B1227;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      1117: goto B1117;
      1146: goto B1146;
      1162: goto B1162;
      1172: goto B1172;
      1181: goto B1181;
      1189: goto B1189;
      1195: goto B1195;
      1197: goto B1197;
      1199: goto B1199;
      1208: goto B1208;
      1227: goto B1227;
    else D.Trap('invalid continuation') end;
  B1117:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := 3+1;
    v5 := D.Reserve(v4);
    D.Words[D.Check(D.Frame^+5)] := v5;
    D.CopyWords(v5,v3,v4);
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := 3+1;
    v8 := D.Reserve(v7);
    D.Words[D.Check(D.Frame^+4)] := v8;
    D.CopyWords(v8,v6,v7);
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 0;
    v9 := D.Words[D.Global(22)];
    v10 := D.Words[D.Check(Int64(v9)+3)];
    v11 := LongInt(Int64(v10) - (1));
    D.Words[D.Check(D.Frame^+9)] := v11;
    v12 := Ord(v11 >= 0);
    if v12=0 then begin D.Step(1181); goto B1181 end else begin D.Step(1146); goto B1146 end;
  B1146:
    v1 := D.Words[D.Global(22)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    if (v3<0) or (v3>65535) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    v5 := LongInt(Int64(v4) + (4));
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.CompareText(v5,v6,v7,v8);
    v9 := Ord(v7 = v8);
    if v9=0 then begin D.Step(1172); goto B1172 end else begin D.Step(1162); goto B1162 end;
  B1162:
    v1 := D.Words[D.Global(22)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    if (v3<0) or (v3>65535) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    D.ResultWord(v4);
    D.ReturnFrame();
    Exit;
  B1172:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1146); goto B1146 end else begin D.Step(1181); goto B1181 end;
  B1181:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+85;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(1197); goto B1197 end else begin D.Step(1189); goto B1189 end;
  B1189:
    v1 := D.Pool()+86;
    D.ResultWord(v1);
    D.ResultWord(26);
    PC := 1195;
    D.Enter(2,D.Frame^);
    Exit;
  B1195:
    D.ResultWord(2147483520);
    D.ReturnFrame();
    Exit;
  B1197:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1199;
    D.Enter(8,D.Frame^);
    Exit;
  B1199:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Check(D.Frame^+7);
    v3 := D.Words[D.Global(22)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1208;
    D.Invoke(D.Target(4),4);
    Exit;
  B1208:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ForwardWords(v2,v3,4);
    v4 := D.Pool()+93;
    v5 := D.Reserve(0);
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v6);
    D.ResultWord(v4);
    D.ResultWord(28);
    D.ResultWord(v5);
    D.ResultWord(0);
    PC := 1227;
    D.Invoke(D.Target(1),12);
    Exit;
  B1227:
    D.Release(1);
    D.Words[D.Global(23)] := 0;
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B1234, B1255, B1261, B1262, B1263, B1269, B1287, B1294, B1301, B1306, B1308, B1315, B1316, B1322, B1328, B1330, B1335, B1336, B1338, B1345, B1346, B1352, B1358, B1360, B1371, B1372, B1378, B1384, B1386, B1397, B1398, B1404, B1410, B1412, B1415, B1416, B1418, B1425, B1426, B1432, B1437, B1439, B1442, B1443, B1445, B1449, B1452, B1458, B1463, B1466, B1471, B1474, B1479, B1482, B1489, B1496, B1497, B1503, B1509, B1513, B1516, B1517, B1524, B1529, B1535, B1536, B1538, B1539, B1545, B1551, B1557, B1562, B1563, B1567, B1569, B1575, B1580, B1582, B1587, B1598, B1601, B1622, B1634, B1636, B1637;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1234: goto B1234;
      1255: goto B1255;
      1261: goto B1261;
      1262: goto B1262;
      1263: goto B1263;
      1269: goto B1269;
      1287: goto B1287;
      1294: goto B1294;
      1301: goto B1301;
      1306: goto B1306;
      1308: goto B1308;
      1315: goto B1315;
      1316: goto B1316;
      1322: goto B1322;
      1328: goto B1328;
      1330: goto B1330;
      1335: goto B1335;
      1336: goto B1336;
      1338: goto B1338;
      1345: goto B1345;
      1346: goto B1346;
      1352: goto B1352;
      1358: goto B1358;
      1360: goto B1360;
      1371: goto B1371;
      1372: goto B1372;
      1378: goto B1378;
      1384: goto B1384;
      1386: goto B1386;
      1397: goto B1397;
      1398: goto B1398;
      1404: goto B1404;
      1410: goto B1410;
      1412: goto B1412;
      1415: goto B1415;
      1416: goto B1416;
      1418: goto B1418;
      1425: goto B1425;
      1426: goto B1426;
      1432: goto B1432;
      1437: goto B1437;
      1439: goto B1439;
      1442: goto B1442;
      1443: goto B1443;
      1445: goto B1445;
      1449: goto B1449;
      1452: goto B1452;
      1458: goto B1458;
      1463: goto B1463;
      1466: goto B1466;
      1471: goto B1471;
      1474: goto B1474;
      1479: goto B1479;
      1482: goto B1482;
      1489: goto B1489;
      1496: goto B1496;
      1497: goto B1497;
      1503: goto B1503;
      1509: goto B1509;
      1513: goto B1513;
      1516: goto B1516;
      1517: goto B1517;
      1524: goto B1524;
      1529: goto B1529;
      1535: goto B1535;
      1536: goto B1536;
      1538: goto B1538;
      1539: goto B1539;
      1545: goto B1545;
      1551: goto B1551;
      1557: goto B1557;
      1562: goto B1562;
      1563: goto B1563;
      1567: goto B1567;
      1569: goto B1569;
      1575: goto B1575;
      1580: goto B1580;
      1582: goto B1582;
      1587: goto B1587;
      1598: goto B1598;
      1601: goto B1601;
      1622: goto B1622;
      1634: goto B1634;
      1636: goto B1636;
      1637: goto B1637;
    else D.Trap('invalid continuation') end;
  B1234:
    D.Reserve(10);
    v1 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v4 := D.Words[D.Global(19)];
    v5 := Ord(v4 <> 1);
    if v5=0 then begin D.Step(1263); goto B1263 end else begin D.Step(1255); goto B1255 end;
  B1255:
    v1 := D.Pool()+101;
    D.ResultWord(v1);
    D.ResultWord(18);
    PC := 1261;
    D.Enter(2,D.Frame^);
    Exit;
  B1261:
    PC := 1262;
    D.Enter(6,D.Frame^);
    Exit;
  B1262:
    D.ReturnFrame();
    Exit;
  B1263:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(20)];
    D.ForwardWords(v1,v2,4);
    PC := 1269;
    D.Enter(6,D.Frame^);
    Exit;
  B1269:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Bytes[D.ByteIndex(v1,0)] := Byte(0);
    v2 := -(1);
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := -(1);
    D.Words[D.Check(D.Frame^+11)] := v3;
    v4 := -(1);
    D.Words[D.Check(D.Frame^+12)] := v4;
    v5 := -(1);
    D.Words[D.Check(D.Frame^+13)] := v5;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    begin D.Step(1287); goto B1287 end;
  B1287:
    v1 := D.Words[D.Global(19)];
    v2 := Ord(v1 = 58);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1306); goto B1306 end end else begin D.Step(1294); goto B1294 end;
  B1294:
    v1 := D.Words[D.Global(19)];
    v2 := Ord(v1 = 45);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1306); goto B1306 end end else begin D.Step(1301); goto B1301 end;
  B1301:
    v1 := D.Words[D.Global(19)];
    v2 := Ord(v1 = 61);
    D.ResultWord(v2);
    begin D.Step(1306); goto B1306 end;
  B1306:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1445); goto B1445 end else begin D.Step(1308); goto B1308 end;
  B1308:
    v1 := D.Words[D.Global(19)];
    v2 := Ord(v1 = 45);
    if v2=0 then begin D.Step(1338); goto B1338 end else begin D.Step(1315); goto B1315 end;
  B1315:
    PC := 1316;
    D.Enter(6,D.Frame^);
    Exit;
  B1316:
    v1 := D.Words[D.Global(19)];
    v2 := Ord(v1 <> 1);
    if v2=0 then begin D.Step(1330); goto B1330 end else begin D.Step(1322); goto B1322 end;
  B1322:
    v1 := D.Pool()+106;
    D.ResultWord(v1);
    D.ResultWord(18);
    PC := 1328;
    D.Enter(2,D.Frame^);
    Exit;
  B1328:
    begin D.Step(1335); goto B1335 end;
  B1330:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(20)];
    D.ForwardWords(v1,v2,4);
    begin D.Step(1335); goto B1335 end;
  B1335:
    PC := 1336;
    D.Enter(6,D.Frame^);
    Exit;
  B1336:
    begin D.Step(1287); goto B1287 end;
  B1338:
    v1 := D.Words[D.Global(19)];
    v2 := Ord(v1 = 58);
    if v2=0 then begin D.Step(1418); goto B1418 end else begin D.Step(1345); goto B1345 end;
  B1345:
    PC := 1346;
    D.Enter(6,D.Frame^);
    Exit;
  B1346:
    v1 := D.Words[D.Global(19)];
    v2 := Ord(v1 <> 2);
    if v2=0 then begin D.Step(1360); goto B1360 end else begin D.Step(1352); goto B1352 end;
  B1352:
    v1 := D.Pool()+111;
    D.ResultWord(v1);
    D.ResultWord(20);
    PC := 1358;
    D.Enter(2,D.Frame^);
    Exit;
  B1358:
    begin D.Step(1371); goto B1371 end;
  B1360:
    v1 := D.Words[D.Global(21)];
    v2 := LongInt(Int64(v1) * (960));
    v3 := KronosDivide(v2,25000,kdDiv);
    D.Words[D.Check(D.Frame^+10)] := v3;
    begin D.Step(1371); goto B1371 end;
  B1371:
    PC := 1372;
    D.Enter(6,D.Frame^);
    Exit;
  B1372:
    v1 := D.Words[D.Global(19)];
    v2 := Ord(v1 <> 2);
    if v2=0 then begin D.Step(1386); goto B1386 end else begin D.Step(1378); goto B1378 end;
  B1378:
    v1 := D.Pool()+117;
    D.ResultWord(v1);
    D.ResultWord(20);
    PC := 1384;
    D.Enter(2,D.Frame^);
    Exit;
  B1384:
    begin D.Step(1397); goto B1397 end;
  B1386:
    v1 := D.Words[D.Global(21)];
    v2 := LongInt(Int64(v1) * (960));
    v3 := KronosDivide(v2,25000,kdDiv);
    D.Words[D.Check(D.Frame^+11)] := v3;
    begin D.Step(1397); goto B1397 end;
  B1397:
    PC := 1398;
    D.Enter(6,D.Frame^);
    Exit;
  B1398:
    v1 := D.Words[D.Global(19)];
    v2 := Ord(v1 <> 2);
    if v2=0 then begin D.Step(1412); goto B1412 end else begin D.Step(1404); goto B1404 end;
  B1404:
    v1 := D.Pool()+123;
    D.ResultWord(v1);
    D.ResultWord(17);
    PC := 1410;
    D.Enter(2,D.Frame^);
    Exit;
  B1410:
    begin D.Step(1415); goto B1415 end;
  B1412:
    v1 := D.Words[D.Global(21)];
    D.Words[D.Check(D.Frame^+12)] := v1;
    begin D.Step(1415); goto B1415 end;
  B1415:
    PC := 1416;
    D.Enter(6,D.Frame^);
    Exit;
  B1416:
    begin D.Step(1287); goto B1287 end;
  B1418:
    v1 := D.Words[D.Global(19)];
    v2 := Ord(v1 = 61);
    if v2=0 then begin D.Step(1287); goto B1287 end else begin D.Step(1425); goto B1425 end;
  B1425:
    PC := 1426;
    D.Enter(6,D.Frame^);
    Exit;
  B1426:
    v1 := D.Words[D.Global(19)];
    v2 := Ord(v1 <> 2);
    if v2=0 then begin D.Step(1439); goto B1439 end else begin D.Step(1432); goto B1432 end;
  B1432:
    v1 := D.Pool()+128;
    D.ResultWord(v1);
    D.ResultWord(14);
    PC := 1437;
    D.Enter(2,D.Frame^);
    Exit;
  B1437:
    begin D.Step(1442); goto B1442 end;
  B1439:
    v1 := D.Words[D.Global(21)];
    D.Words[D.Check(D.Frame^+13)] := v1;
    begin D.Step(1442); goto B1442 end;
  B1442:
    PC := 1443;
    D.Enter(6,D.Frame^);
    Exit;
  B1443:
    begin D.Step(1287); goto B1287 end;
  B1445:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1482); goto B1482 end else begin D.Step(1449); goto B1449 end;
  B1449:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1452;
    D.Enter(9,D.Frame^);
    Exit;
  B1452:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1482); goto B1482 end else begin D.Step(1458); goto B1458 end;
  B1458:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(1466); goto B1466 end else begin D.Step(1463); goto B1463 end;
  B1463:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    begin D.Step(1466); goto B1466 end;
  B1466:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(1474); goto B1474 end else begin D.Step(1471); goto B1471 end;
  B1471:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    begin D.Step(1474); goto B1474 end;
  B1474:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(1482); goto B1482 end else begin D.Step(1479); goto B1479 end;
  B1479:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v1)+3)] := v2;
    begin D.Step(1482); goto B1482 end;
  B1482:
    v1 := D.Words[D.Global(19)];
    v2 := Ord(v1 <> 59);
    if v2=0 then begin D.Step(1636); goto B1636 end else begin D.Step(1489); goto B1489 end;
  B1489:
    v1 := D.Words[D.Global(19)];
    v2 := Ord(v1 = 44);
    if v2=0 then begin D.Step(1497); goto B1497 end else begin D.Step(1496); goto B1496 end;
  B1496:
    PC := 1497;
    D.Enter(6,D.Frame^);
    Exit;
  B1497:
    v1 := D.Words[D.Global(19)];
    v2 := Ord(v1 <> 2);
    if v2=0 then begin D.Step(1513); goto B1513 end else begin D.Step(1503); goto B1503 end;
  B1503:
    v1 := D.Pool()+132;
    D.ResultWord(v1);
    D.ResultWord(19);
    PC := 1509;
    D.Enter(2,D.Frame^);
    Exit;
  B1509:
    D.Words[D.Check(D.Frame^+9)] := 0;
    begin D.Step(1516); goto B1516 end;
  B1513:
    v1 := D.Words[D.Global(21)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    begin D.Step(1516); goto B1516 end;
  B1516:
    PC := 1517;
    D.Enter(6,D.Frame^);
    Exit;
  B1517:
    v1 := D.Words[D.Global(19)];
    v2 := Ord(v1 <> 45);
    if v2=0 then begin D.Step(1538); goto B1538 end else begin D.Step(1524); goto B1524 end;
  B1524:
    v1 := D.Pool()+137;
    D.ResultWord(v1);
    D.ResultWord(11);
    PC := 1529;
    D.Enter(2,D.Frame^);
    Exit;
  B1529:
    v1 := D.Words[D.Global(19)];
    v2 := Ord(v1 <> 1);
    if v2=0 then begin D.Step(1539); goto B1539 end else begin D.Step(1535); goto B1535 end;
  B1535:
    PC := 1536;
    D.Enter(6,D.Frame^);
    Exit;
  B1536:
    begin D.Step(1539); goto B1539 end;
  B1538:
    PC := 1539;
    D.Enter(6,D.Frame^);
    Exit;
  B1539:
    v1 := D.Words[D.Global(19)];
    v2 := Ord(v1 <> 1);
    if v2=0 then begin D.Step(1557); goto B1557 end else begin D.Step(1545); goto B1545 end;
  B1545:
    v1 := D.Pool()+140;
    D.ResultWord(v1);
    D.ResultWord(20);
    PC := 1551;
    D.Enter(2,D.Frame^);
    Exit;
  B1551:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Bytes[D.ByteIndex(v1,0)] := Byte(0);
    begin D.Step(1562); goto B1562 end;
  B1557:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(20)];
    D.ForwardWords(v1,v2,4);
    begin D.Step(1562); goto B1562 end;
  B1562:
    PC := 1563;
    D.Enter(6,D.Frame^);
    Exit;
  B1563:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1482); goto B1482 end else begin D.Step(1567); goto B1567 end;
  B1567:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 1569;
    D.Enter(7,D.Frame^);
    Exit;
  B1569:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := Ord(v2 < 1);
    if v3=0 then begin D.Step(1582); goto B1582 end else begin D.Step(1575); goto B1575 end;
  B1575:
    v1 := D.Pool()+146;
    D.ResultWord(v1);
    D.ResultWord(15);
    PC := 1580;
    D.Enter(2,D.Frame^);
    Exit;
  B1580:
    begin D.Step(1482); goto B1482 end;
  B1582:
    v1 := D.Words[D.Global(23)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1601); goto B1601 end else begin D.Step(1587); goto B1587 end;
  B1587:
    v1 := D.Pool()+150;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(30);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1598;
    D.Invoke(D.Target(1),12);
    Exit;
  B1598:
    D.Words[D.Global(23)] := 1;
    begin D.Step(1601); goto B1601 end;
  B1601:
    v1 := D.Pool()+158;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Int64(v3) + (4));
    D.Store(v4);
    v5 := D.Words[D.Check(D.Frame^+9)];
    D.Store(v5);
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := LongInt(Int64(v6) + (7));
    D.Store(v7);
    D.ResultWord(v1);
    D.ResultWord(16);
    D.ResultWord(v2);
    D.ResultWord(2);
    PC := 1622;
    D.Invoke(D.Target(1),12);
    Exit;
  B1622:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := LongInt(Int64(v3) - (1));
    v5 := D.Words[D.Global(22)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1634;
    D.Invoke(D.Target(4),6);
    Exit;
  B1634:
    begin D.Step(1482); goto B1482 end;
  B1636:
    PC := 1637;
    D.Enter(6,D.Frame^);
    Exit;
  B1637:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B1638, B1653, B1657, B1679, B1680, B1695, B1696, B1706, B1707, B1713, B1719, B1721, B1734, B1735, B1741, B1747, B1749, B1762, B1763, B1770, B1771, B1778, B1783, B1784, B1786, B1787, B1789, B1794, B1795, B1798;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      1638: goto B1638;
      1653: goto B1653;
      1657: goto B1657;
      1679: goto B1679;
      1680: goto B1680;
      1695: goto B1695;
      1696: goto B1696;
      1706: goto B1706;
      1707: goto B1707;
      1713: goto B1713;
      1719: goto B1719;
      1721: goto B1721;
      1734: goto B1734;
      1735: goto B1735;
      1741: goto B1741;
      1747: goto B1747;
      1749: goto B1749;
      1762: goto B1762;
      1763: goto B1763;
      1770: goto B1770;
      1771: goto B1771;
      1778: goto B1778;
      1783: goto B1783;
      1784: goto B1784;
      1786: goto B1786;
      1787: goto B1787;
      1789: goto B1789;
      1794: goto B1794;
      1795: goto B1795;
      1798: goto B1798;
    else D.Trap('invalid continuation') end;
  B1638:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := v5 div 4+1;
    v7 := D.Reserve(v6);
    D.Words[D.Check(D.Frame^+5)] := v7;
    D.CopyWords(v7,v4,v6);
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    v10 := Ord(v9 = 2147483520);
    if v10=0 then begin D.Step(1657); goto B1657 end else begin D.Step(1653); goto B1653 end;
  B1653:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 1657;
    D.Invoke(D.Target(4),1);
    Exit;
  B1657:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Global(22)] := v2;
    D.Words[D.Global(13)] := 0;
    D.Words[D.Global(14)] := 0;
    D.Words[D.Global(16)] := 0;
    D.Words[D.Global(15)] := 0;
    v3 := D.Words[D.Global(10)];
    D.Bytes[D.ByteIndex(v3,0)] := Byte(0);
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1679;
    D.Invoke(D.Target(1),1);
    Exit;
  B1679:
    PC := 1680;
    D.Enter(4,D.Frame^);
    Exit;
  B1680:
    v1 := D.Argument();
    D.Words[D.Global(17)] := v1;
    D.Words[D.Global(6)] := 0;
    D.Words[D.Global(18)] := 0;
    D.Words[D.Global(7)] := 0;
    v2 := -(1);
    D.Words[D.Global(8)] := v2;
    D.Words[D.Global(3)] := 0;
    PC := 1695;
    D.Enter(5,D.Frame^);
    Exit;
  B1695:
    PC := 1696;
    D.Enter(6,D.Frame^);
    Exit;
  B1696:
    D.Words[D.Global(23)] := 0;
    v1 := D.Words[D.Global(19)];
    v2 := Ord(v1 = 58);
    if v2=0 then begin D.Step(1771); goto B1771 end else begin D.Step(1706); goto B1706 end;
  B1706:
    PC := 1707;
    D.Enter(6,D.Frame^);
    Exit;
  B1707:
    v1 := D.Words[D.Global(19)];
    v2 := Ord(v1 <> 2);
    if v2=0 then begin D.Step(1721); goto B1721 end else begin D.Step(1713); goto B1713 end;
  B1713:
    v1 := D.Pool()+163;
    D.ResultWord(v1);
    D.ResultWord(20);
    PC := 1719;
    D.Enter(2,D.Frame^);
    Exit;
  B1719:
    begin D.Step(1734); goto B1734 end;
  B1721:
    v1 := D.Words[D.Global(22)];
    v2 := D.Words[D.Global(21)];
    v3 := LongInt(Int64(v2) * (960));
    v4 := KronosDivide(v3,25000,kdDiv);
    D.Words[D.Check(Int64(v1)+10)] := v4;
    begin D.Step(1734); goto B1734 end;
  B1734:
    PC := 1735;
    D.Enter(6,D.Frame^);
    Exit;
  B1735:
    v1 := D.Words[D.Global(19)];
    v2 := Ord(v1 <> 2);
    if v2=0 then begin D.Step(1749); goto B1749 end else begin D.Step(1741); goto B1741 end;
  B1741:
    v1 := D.Pool()+169;
    D.ResultWord(v1);
    D.ResultWord(20);
    PC := 1747;
    D.Enter(2,D.Frame^);
    Exit;
  B1747:
    begin D.Step(1762); goto B1762 end;
  B1749:
    v1 := D.Words[D.Global(22)];
    v2 := D.Words[D.Global(21)];
    v3 := LongInt(Int64(v2) * (960));
    v4 := KronosDivide(v3,25000,kdDiv);
    D.Words[D.Check(Int64(v1)+11)] := v4;
    begin D.Step(1762); goto B1762 end;
  B1762:
    PC := 1763;
    D.Enter(6,D.Frame^);
    Exit;
  B1763:
    v1 := D.Words[D.Global(19)];
    v2 := Ord(v1 = 59);
    if v2=0 then begin D.Step(1771); goto B1771 end else begin D.Step(1770); goto B1770 end;
  B1770:
    PC := 1771;
    D.Enter(6,D.Frame^);
    Exit;
  B1771:
    v1 := D.Words[D.Global(19)];
    v2 := Ord(v1 <> 36);
    if v2=0 then begin D.Step(1789); goto B1789 end else begin D.Step(1778); goto B1778 end;
  B1778:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1 <= 7);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1784); goto B1784 end end else begin D.Step(1783); goto B1783 end;
  B1783:
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    begin D.Step(1784); goto B1784 end;
  B1784:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1789); goto B1789 end else begin D.Step(1786); goto B1786 end;
  B1786:
    PC := 1787;
    D.Enter(10,D.Frame^);
    Exit;
  B1787:
    begin D.Step(1771); goto B1771 end;
  B1789:
    v1 := D.Words[D.Global(17)];
    D.ResultWord(v1);
    PC := 1794;
    D.Invoke(D.Target(1),4);
    Exit;
  B1794:
    PC := 1795;
    D.Enter(4,D.Frame^);
    Exit;
  B1795:
    v1 := D.Argument();
    D.Words[D.Global(17)] := v1;
    PC := 1798;
    D.Enter(3,D.Frame^);
    Exit;
  B1798:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B1799;
  begin
    case PC of
      1799: goto B1799;
    else D.Trap('invalid continuation') end;
  B1799:
    D.Words[D.Global(22)] := 2147483520;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    44..97: Routine2;
    98..200: Routine3;
    201..227: Routine4;
    228..456: Routine5;
    468..904: Routine6;
    907..990: Routine7;
    997..1115: Routine8;
    1117..1227: Routine9;
    1234..1637: Routine10;
    1638..1798: Routine1;
    1799..1799: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

unit ExAot240_Chain;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from ped/Chain.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init240(var Image: TCodeModule);
procedure Run240(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init240(var Image: TCodeModule);
  const DataBytes: array[0..891] of Byte = (
    67,104,97,105,110,0,0,0,0,0,0,0,32,32,42,42,42,42,42,32,76,105,110,101,32,37,51,100,32,37,50,100,
    46,32,37,115,92,110,0,0,37,115,92,110,0,0,0,0,69,114,114,111,114,32,114,101,97,100,105,110,103,32,99,111,
    109,109,97,110,100,32,102,105,108,101,46,32,37,37,115,0,37,52,100,92,114,0,0,0,78,101,115,116,105,110,103,32,
    109,97,99,114,111,46,0,0,78,101,115,116,105,110,103,32,109,97,99,114,111,46,0,0,85,110,107,110,111,119,110,32,
    99,104,97,114,46,0,0,0,23,2,0,0,79,2,0,0,17,2,0,0,212,2,0,0,212,2,0,0,212,2,0,0,
    212,2,0,0,212,2,0,0,212,2,0,0,212,2,0,0,17,2,0,0,17,2,0,0,212,2,0,0,212,2,0,0,
    212,2,0,0,212,2,0,0,212,2,0,0,212,2,0,0,212,2,0,0,212,2,0,0,212,2,0,0,212,2,0,0,
    212,2,0,0,212,2,0,0,17,2,0,0,17,2,0,0,212,2,0,0,17,2,0,0,68,97,110,103,101,58,32,105,
    108,108,101,103,97,108,32,100,97,116,97,32,105,110,32,109,111,100,101,108,46,0,0,0,32,42,42,42,32,32,67,114,
    101,97,116,101,100,32,110,101,119,32,115,105,103,110,97,108,58,32,0,0,37,115,92,110,0,0,0,0,67,104,105,112,
    32,116,121,112,101,32,0,0,32,110,111,116,32,102,111,117,110,100,32,105,110,32,109,111,100,101,108,44,32,101,110,116,
    101,114,32,102,105,108,101,32,110,97,109,101,58,32,0,0,37,115,92,110,0,0,0,0,69,110,116,101,114,32,102,105,
    108,101,32,110,97,109,101,58,32,0,0,0,46,46,102,114,101,101,46,46,0,0,0,0,32,42,42,42,32,32,67,114,
    101,97,116,101,100,32,110,101,119,32,99,104,105,112,58,32,0,0,0,0,37,115,92,110,0,0,0,0,37,115,92,110,
    0,0,0,0,67,104,105,112,32,110,97,109,101,32,32,32,32,32,32,32,80,105,110,32,32,83,105,103,110,97,108,32,
    110,97,109,101,0,0,0,0,37,45,49,53,115,32,37,51,100,32,32,37,115,92,110,0,73,108,108,101,103,97,108,32,
    99,104,105,112,32,110,97,109,101,46,0,0,73,108,108,101,103,97,108,32,99,104,105,112,32,116,121,112,101,46,0,0,
    73,108,108,101,103,97,108,32,99,111,45,111,114,100,105,110,97,116,101,115,46,0,0,0,73,108,108,101,103,97,108,32,
    99,111,45,111,114,100,105,110,97,116,101,115,46,0,0,0,73,108,108,101,103,97,108,32,114,111,116,97,116,105,111,110,
    46,0,0,0,73,108,108,101,103,97,108,32,118,97,108,117,101,46,0,0,77,117,115,116,32,98,101,32,112,105,110,32,
    110,117,109,98,101,114,46,0,77,117,115,116,32,98,101,32,45,32,46,0,77,117,115,116,32,98,101,32,115,105,103,110,
    97,108,32,110,97,109,101,46,0,0,0,0,73,108,108,101,103,97,108,32,112,105,110,32,110,111,46,0,33,8,0,0,
    48,8,0,0,48,8,0,0,26,8,0,0,40,8,0,0,77,111,100,101,108,32,37,115,92,110,0,0,114,0,0,0,
    73,108,108,101,103,97,108,32,99,111,45,111,100,105,110,97,116,101,115,46,0,0,0,0,73,108,108,101,103,97,108,32,
    99,111,45,111,100,105,110,97,116,101,115,46,0,0,0,0,15,9,0,0,49,8,0,0,60,0,0,0,114,0,0,0,
    218,0,0,0,255,0,0,0,241,1,0,0,231,3,0,0,15,4,0,0,102,4,0,0,32,5,0,0,102,5,0,0,
    14,6,0,0,153,6,0,0,7,8,0,0,22,0,0,0,4,0,0,0,20,0,0,0,4,0,0,0,11,0,0,0,
    210,0,0,0,10,0,0,0,251,0,0,0,5,0,0,0,64,0,0,0,2,0,0,0,88,1,0,0);

  begin with Image do begin
    Name := 'Chain'; Path := Name+'.pas';
    Pool := 196; Procs := 15; Code := Procs;
    Multi := 6; Extra := 877;
    Globals := 46; SetLength(Imports,11);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 8;
    Imports[1].Target := 38;
    Imports[2].Target := 243;
    Imports[3].Target := 36;
    Imports[4].Target := 41;
    Imports[5].Target := 34;
    Imports[6].Target := 0;
    Imports[7].Target := 245;
    Imports[8].Target := 32;
    Imports[9].Target := 55;
    Imports[10].Target := 241;
  end end;

procedure Run240(var PC: Integer; const D: TDirectContext);
  procedure Routine2;
  label B60, B73, B99, B110, B113;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      60: goto B60;
      73: goto B73;
      99: goto B99;
      110: goto B110;
      113: goto B113;
    else D.Trap('invalid continuation') end;
  B60:
    D.Reserve(3);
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
    if v8=0 then begin D.Step(113); goto B113 end else begin D.Step(73); goto B73 end;
  B73:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(3)];
    if (v2<0) or (v2>7) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*43);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := LongInt(Int64(v3) + (3));
    v5 := D.Pool()+2;
    v6 := D.Words[D.Check(Int64(v5)+0)];
    D.Words[D.Check(Int64(v4)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Check(Int64(v7)+23);
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v8);
    D.ResultWord(79);
    D.ResultWord(v9);
    D.ResultWord(v10);
    PC := 99;
    D.Invoke(D.Target(6),3);
    Exit;
  B99:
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
    begin D.Step(110); goto B110 end;
  B110:
    v1 := D.Global(3);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(113); goto B113 end;
  B113:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B114, B127, B130, B159, B167, B170, B181, B206, B217;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      114: goto B114;
      127: goto B127;
      130: goto B130;
      159: goto B159;
      167: goto B167;
      170: goto B170;
      181: goto B181;
      206: goto B206;
      217: goto B217;
    else D.Trap('invalid continuation') end;
  B114:
    D.Reserve(3);
    D.Words[D.Check(D.Frame^+4)] := 0;
    v1 := D.Words[D.Global(3)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(217); goto B217 end else begin D.Step(127); goto B127 end;
  B127:
    PC := 130;
    D.Invoke(D.Target(7),4);
    Exit;
  B130:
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
    PC := 159;
    D.Invoke(D.Target(7),12);
    Exit;
  B159:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(170); goto B170 end else begin D.Step(167); goto B167 end;
  B167:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+2)] := 0;
    begin D.Step(170); goto B170 end;
  B170:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (3));
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    D.ResultWord(v2);
    D.ResultWord(79);
    D.ResultWord(v4);
    D.ResultWord(1);
    PC := 181;
    D.Invoke(D.Target(6),8);
    Exit;
  B181:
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
    PC := 206;
    D.Invoke(D.Target(7),12);
    Exit;
  B206:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(127); goto B127 end else begin D.Step(217); goto B217 end;
  B217:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B218, B225, B226, B248, B254;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      218: goto B218;
      225: goto B225;
      226: goto B226;
      248: goto B248;
      254: goto B254;
    else D.Trap('invalid continuation') end;
  B218:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    if v3=0 then begin D.Step(226); goto B226 end else begin D.Step(225); goto B225 end;
  B225:
    D.ReturnFrame();
    Exit;
  B226:
    v1 := D.Reserve(2);
    v2 := D.ExternalWord(D.Target(4),2);
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 80;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Pool()+12;
    v5 := -(1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(31);
    D.ResultWord(2147483520);
    D.ResultWord(v5);
    PC := 248;
    D.Invoke(D.Target(10),6);
    Exit;
  B248:
    D.Release(2);
    D.ResultWord(4);
    PC := 254;
    D.Invoke(D.Target(4),4);
    Exit;
  B254:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B255, B264, B267, B285, B297, B309, B326, B335, B337, B341, B346, B349, B358, B370, B372, B378, B402, B406, B423, B428, B435, B436, B445, B452, B458, B467, B474, B481, B485;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      255: goto B255;
      264: goto B264;
      267: goto B267;
      285: goto B285;
      297: goto B297;
      309: goto B309;
      326: goto B326;
      335: goto B335;
      337: goto B337;
      341: goto B341;
      346: goto B346;
      349: goto B349;
      358: goto B358;
      370: goto B370;
      372: goto B372;
      378: goto B378;
      402: goto B402;
      406: goto B406;
      423: goto B423;
      428: goto B428;
      435: goto B435;
      436: goto B436;
      445: goto B445;
      452: goto B452;
      458: goto B458;
      467: goto B467;
      474: goto B474;
      481: goto B481;
      485: goto B485;
    else D.Trap('invalid continuation') end;
  B255:
    D.Reserve(2);
    v1 := D.Words[D.Global(18)];
    v2 := Ord(v1 = 30);
    if v2=0 then begin D.Step(372); goto B372 end else begin D.Step(264); goto B264 end;
  B264:
    v1 := D.Words[D.Global(4)];
    if v1=0 then begin D.Step(337); goto B337 end else begin D.Step(267); goto B267 end;
  B267:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(8)];
    if (v2<0) or (v2>255) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    D.Words[D.Check(D.Frame^+4)] := 0;
    v3 := D.Words[D.Global(3)];
    v4 := LongInt(Int64(v3) - (1));
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := Ord(v4 >= 0);
    if v5=0 then begin D.Step(335); goto B335 end else begin D.Step(285); goto B285 end;
  B285:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>7) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*43);
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Global(6)];
    v6 := Ord(v4 = v5);
    if v6=0 then begin D.Step(326); goto B326 end else begin D.Step(297); goto B297 end;
  B297:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>7) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*43);
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Global(7)];
    v6 := Ord(v4 = v5);
    if v6=0 then begin D.Step(326); goto B326 end else begin D.Step(309); goto B309 end;
  B309:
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
    PC := 326;
    D.Invoke(D.Target(6),3);
    Exit;
  B326:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(285); goto B285 end else begin D.Step(335); goto B335 end;
  B335:
    D.Words[D.Global(4)] := 0;
    begin D.Step(337); goto B337 end;
  B337:
    v1 := D.Words[D.Global(16)];
    if v1=0 then begin D.Step(346); goto B346 end else begin D.Step(341); goto B341 end;
  B341:
    v1 := D.Global(7);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(349); goto B349 end;
  B346:
    v1 := D.Global(6);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(349); goto B349 end;
  B349:
    v1 := -(1);
    D.Words[D.Global(8)] := v1;
    v2 := D.Words[D.Global(6)];
    v3 := v2 and (15);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(372); goto B372 end else begin D.Step(358); goto B358 end;
  B358:
    v1 := D.Pool()+20;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(6)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 370;
    D.Invoke(D.Target(7),12);
    Exit;
  B370:
    D.Release(1);
    begin D.Step(372); goto B372 end;
  B372:
    D.Words[D.Global(18)] := 0;
    v1 := D.Words[D.Global(15)];
    if v1=0 then begin D.Step(402); goto B402 end else begin D.Step(378); goto B378 end;
  B378:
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
    begin D.Step(481); goto B481 end;
  B402:
    v1 := D.Words[D.Global(16)];
    if v1=0 then begin D.Step(467); goto B467 end else begin D.Step(406); goto B406 end;
  B406:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Global(14)];
    if (v2<0) or (v2>1000) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    D.Words[D.Global(18)] := v3;
    v4 := D.Global(14);
    Inc(D.Words[D.Check(v4)],1);
    v5 := D.Words[D.Global(18)];
    v6 := Ord(v5=0);
    if v6=0 then begin D.Step(428); goto B428 end else begin D.Step(423); goto B423 end;
  B423:
    D.Words[D.Global(16)] := 0;
    D.Words[D.Global(7)] := 0;
    begin D.Step(428); goto B428 end;
  B428:
    v1 := D.Words[D.Global(18)];
    v2 := Ord(v1 = 33);
    if v2=0 then begin D.Step(481); goto B481 end else begin D.Step(435); goto B435 end;
  B435:
    PC := 436;
    D.Enter(5,D.Frame^);
    Exit;
  B436:
    D.Words[D.Global(12)] := 0;
    v1 := D.Words[D.Global(18)];
    v2 := Ord(v1 >= 48);
    if v2=0 then begin D.Step(458); goto B458 end else begin D.Step(445); goto B445 end;
  B445:
    v1 := D.Words[D.Global(18)];
    v2 := Ord(v1 <= 57);
    if v2=0 then begin D.Step(458); goto B458 end else begin D.Step(452); goto B452 end;
  B452:
    v1 := D.Words[D.Global(18)];
    v2 := LongInt(Int64(v1) - (48));
    D.Words[D.Global(12)] := v2;
    begin D.Step(458); goto B458 end;
  B458:
    D.Words[D.Global(18)] := 0;
    D.Words[D.Global(13)] := 0;
    D.Words[D.Global(15)] := 1;
    begin D.Step(481); goto B481 end;
  B467:
    v1 := D.Words[D.Global(17)];
    v2 := D.Global(18);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 474;
    D.Invoke(D.Target(8),36);
    Exit;
  B474:
    v1 := D.ExternalWord(D.Target(8),8);
    v2 := D.ExternalWord(D.Target(8),9);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 481;
    D.Enter(4,D.Frame^);
    Exit;
  B481:
    v1 := D.Words[D.Global(18)];
    if v1=0 then begin D.Step(372); goto B372 end else begin D.Step(485); goto B485 end;
  B485:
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
  label B497, B503, B510, B511, B513, B526, B529, B534, B535, B539, B544, B547, B554, B567, B569, B589, B591, B595, B600, B604, B611, B612, B614, B621, B626, B633, B640, B658, B660, B673, B680, B681, B683, B694, B713, B721, B723, B724, B731, B736, B738, B745, B750, B752, B759, B766, B773, B778, B780, B785, B787, B792, B797, B808, B809, B816, B821, B823, B830, B835, B837, B844, B851, B858, B865, B872, B879, B886, B893, B900, B905, B907, B914, B919, B922, B930, B937, B944, B950, B963, B970, B975, B978, B979, B986, B987, B990, B995, B996;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      497: goto B497;
      503: goto B503;
      510: goto B510;
      511: goto B511;
      513: goto B513;
      526: goto B526;
      529: goto B529;
      534: goto B534;
      535: goto B535;
      539: goto B539;
      544: goto B544;
      547: goto B547;
      554: goto B554;
      567: goto B567;
      569: goto B569;
      589: goto B589;
      591: goto B591;
      595: goto B595;
      600: goto B600;
      604: goto B604;
      611: goto B611;
      612: goto B612;
      614: goto B614;
      621: goto B621;
      626: goto B626;
      633: goto B633;
      640: goto B640;
      658: goto B658;
      660: goto B660;
      673: goto B673;
      680: goto B680;
      681: goto B681;
      683: goto B683;
      694: goto B694;
      713: goto B713;
      721: goto B721;
      723: goto B723;
      724: goto B724;
      731: goto B731;
      736: goto B736;
      738: goto B738;
      745: goto B745;
      750: goto B750;
      752: goto B752;
      759: goto B759;
      766: goto B766;
      773: goto B773;
      778: goto B778;
      780: goto B780;
      785: goto B785;
      787: goto B787;
      792: goto B792;
      797: goto B797;
      808: goto B808;
      809: goto B809;
      816: goto B816;
      821: goto B821;
      823: goto B823;
      830: goto B830;
      835: goto B835;
      837: goto B837;
      844: goto B844;
      851: goto B851;
      858: goto B858;
      865: goto B865;
      872: goto B872;
      879: goto B879;
      886: goto B886;
      893: goto B893;
      900: goto B900;
      905: goto B905;
      907: goto B907;
      914: goto B914;
      919: goto B919;
      922: goto B922;
      930: goto B930;
      937: goto B937;
      944: goto B944;
      950: goto B950;
      963: goto B963;
      970: goto B970;
      975: goto B975;
      978: goto B978;
      979: goto B979;
      986: goto B986;
      987: goto B987;
      990: goto B990;
      995: goto B995;
      996: goto B996;
    else D.Trap('invalid continuation') end;
  B497:
    D.Reserve(4);
    v1 := D.Pool()+34;
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin D.Step(503); goto B503 end;
  B503:
    v1 := D.Words[D.Global(18)];
    v2 := Ord(v1 = 32);
    if v2=0 then begin D.Step(513); goto B513 end else begin D.Step(510); goto B510 end;
  B510:
    PC := 511;
    D.Enter(5,D.Frame^);
    Exit;
  B511:
    begin D.Step(503); goto B503 end;
  B513:
    v1 := D.Words[D.Global(8)];
    D.Words[D.Global(9)] := v1;
    v2 := D.Words[D.Global(18)];
    v3 := LongInt(Int64(v2) - (34));
    v4 := Ord((v3>=0) and (v3<=27));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(723); goto B723 end else begin D.Step(526); goto B526 end;
  B526:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B529:
    v1 := D.Words[D.Global(18)];
    D.Words[D.Global(19)] := v1;
    PC := 534;
    D.Enter(5,D.Frame^);
    Exit;
  B534:
    D.ReturnFrame();
    Exit;
  B535:
    v1 := D.Words[D.Global(16)];
    if v1=0 then begin D.Step(544); goto B544 end else begin D.Step(539); goto B539 end;
  B539:
    v1 := D.Pool()+22;
    D.ResultWord(v1);
    D.ResultWord(14);
    PC := 544;
    D.Enter(2,D.Frame^);
    Exit;
  B544:
    D.Words[D.Check(D.Frame^+4)] := 0;
    PC := 547;
    D.Enter(5,D.Frame^);
    Exit;
  B547:
    v1 := D.Words[D.Global(18)];
    v2 := Ord(v1 <> 34);
    if v2=0 then begin D.Step(569); goto B569 end else begin D.Step(554); goto B554 end;
  B554:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>1000) then D.Trap('range');
    v3 := D.Words[D.Global(18)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v3);
    v4 := D.Check(D.Frame^+4);
    Inc(D.Words[D.Check(v4)],1);
    PC := 567;
    D.Enter(5,D.Frame^);
    Exit;
  B567:
    begin D.Step(547); goto B547 end;
  B569:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>1000) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(30);
    v3 := D.Words[D.Global(10)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v4) + (1));
    if (v5<0) or (v5>1000) then D.Trap('range');
    D.Bytes[D.ByteIndex(v3,v5)] := Byte(0);
    PC := 589;
    D.Enter(5,D.Frame^);
    Exit;
  B589:
    begin D.Step(503); goto B503 end;
  B591:
    v1 := D.Words[D.Global(16)];
    if v1=0 then begin D.Step(600); goto B600 end else begin D.Step(595); goto B595 end;
  B595:
    v1 := D.Pool()+26;
    D.ResultWord(v1);
    D.ResultWord(14);
    PC := 600;
    D.Enter(2,D.Frame^);
    Exit;
  B600:
    v1 := -(1);
    D.Words[D.Global(12)] := v1;
    PC := 604;
    D.Enter(5,D.Frame^);
    Exit;
  B604:
    v1 := D.Words[D.Global(18)];
    v2 := Ord(v1 = 32);
    if v2=0 then begin D.Step(614); goto B614 end else begin D.Step(611); goto B611 end;
  B611:
    PC := 612;
    D.Enter(5,D.Frame^);
    Exit;
  B612:
    begin D.Step(604); goto B604 end;
  B614:
    v1 := D.Words[D.Global(18)];
    v2 := Ord(v1 <> 35);
    if v2=0 then begin D.Step(683); goto B683 end else begin D.Step(621); goto B621 end;
  B621:
    v1 := D.Global(12);
    Inc(D.Words[D.Check(v1)],1);
    D.Words[D.Check(D.Frame^+4)] := 0;
    begin D.Step(626); goto B626 end;
  B626:
    v1 := D.Words[D.Global(18)];
    v2 := Ord(v1 <> 32);
    if v2=0 then begin D.Step(660); goto B660 end else begin D.Step(633); goto B633 end;
  B633:
    v1 := D.Words[D.Global(18)];
    v2 := Ord(v1 <> 35);
    if v2=0 then begin D.Step(660); goto B660 end else begin D.Step(640); goto B640 end;
  B640:
    v1 := D.Words[D.Global(11)];
    v2 := D.Words[D.Global(12)];
    if (v2<0) or (v2>9) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*21);
    v4 := D.Words[D.Check(D.Frame^+4)];
    if (v4<0) or (v4>80) then D.Trap('range');
    v5 := D.Words[D.Global(18)];
    D.Bytes[D.ByteIndex(v3,v4)] := Byte(v5);
    v6 := D.Check(D.Frame^+4);
    Inc(D.Words[D.Check(v6)],1);
    PC := 658;
    D.Enter(5,D.Frame^);
    Exit;
  B658:
    begin D.Step(626); goto B626 end;
  B660:
    v1 := D.Words[D.Global(11)];
    v2 := D.Words[D.Global(12)];
    if (v2<0) or (v2>9) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*21);
    v4 := D.Words[D.Check(D.Frame^+4)];
    if (v4<0) or (v4>80) then D.Trap('range');
    D.Bytes[D.ByteIndex(v3,v4)] := Byte(0);
    begin D.Step(673); goto B673 end;
  B673:
    v1 := D.Words[D.Global(18)];
    v2 := Ord(v1 = 32);
    if v2=0 then begin D.Step(614); goto B614 end else begin D.Step(680); goto B680 end;
  B680:
    PC := 681;
    D.Enter(5,D.Frame^);
    Exit;
  B681:
    begin D.Step(673); goto B673 end;
  B683:
    v1 := D.Words[D.Global(12)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+7)] := 9;
    v3 := Ord(v2 <= 9);
    if v3=0 then begin D.Step(713); goto B713 end else begin D.Step(694); goto B694 end;
  B694:
    v1 := D.Words[D.Global(11)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>9) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*21);
    D.Bytes[D.ByteIndex(v3,0)] := Byte(0);
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(D.Frame^+5)] := v5;
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := Ord(v5 > v6);
    if v7=0 then begin D.Step(694); goto B694 end else begin D.Step(713); goto B713 end;
  B713:
    D.Words[D.Global(12)] := 9;
    D.Words[D.Global(14)] := 0;
    D.Words[D.Global(16)] := 1;
    PC := 721;
    D.Enter(5,D.Frame^);
    Exit;
  B721:
    begin D.Step(503); goto B503 end;
  B723:
    v1 := D.Argument();
    begin D.Step(724); goto B724 end;
  B724:
    v1 := D.Words[D.Global(18)];
    v2 := Ord(v1 >= 65);
    if v2=0 then begin D.ResultWord(0); begin D.Step(736); goto B736 end end else begin D.Step(731); goto B731 end;
  B731:
    v1 := D.Words[D.Global(18)];
    v2 := Ord(v1 <= 90);
    D.ResultWord(v2);
    begin D.Step(736); goto B736 end;
  B736:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(785); goto B785 end end else begin D.Step(738); goto B738 end;
  B738:
    v1 := D.Words[D.Global(18)];
    v2 := Ord(v1 >= 97);
    if v2=0 then begin D.ResultWord(0); begin D.Step(750); goto B750 end end else begin D.Step(745); goto B745 end;
  B745:
    v1 := D.Words[D.Global(18)];
    v2 := Ord(v1 <= 122);
    D.ResultWord(v2);
    begin D.Step(750); goto B750 end;
  B750:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(785); goto B785 end end else begin D.Step(752); goto B752 end;
  B752:
    v1 := D.Words[D.Global(18)];
    v2 := Ord(v1 = 94);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(785); goto B785 end end else begin D.Step(759); goto B759 end;
  B759:
    v1 := D.Words[D.Global(18)];
    v2 := Ord(v1 = 95);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(785); goto B785 end end else begin D.Step(766); goto B766 end;
  B766:
    v1 := D.Words[D.Global(18)];
    v2 := Ord(v1 >= 128);
    if v2=0 then begin D.ResultWord(0); begin D.Step(778); goto B778 end end else begin D.Step(773); goto B773 end;
  B773:
    v1 := D.Words[D.Global(18)];
    v2 := Ord(v1 <= 254);
    D.ResultWord(v2);
    begin D.Step(778); goto B778 end;
  B778:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(785); goto B785 end end else begin D.Step(780); goto B780 end;
  B780:
    v1 := D.Words[D.Global(18)];
    v2 := Ord(v1 = 46);
    D.ResultWord(v2);
    begin D.Step(785); goto B785 end;
  B785:
    v1 := D.Argument();
    if v1=0 then begin D.Step(930); goto B930 end else begin D.Step(787); goto B787 end;
  B787:
    D.Words[D.Global(19)] := 1;
    D.Words[D.Check(D.Frame^+4)] := 0;
    begin D.Step(792); goto B792 end;
  B792:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 15);
    if v2=0 then begin D.Step(808); goto B808 end else begin D.Step(797); goto B797 end;
  B797:
    v1 := D.Words[D.Global(20)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := D.Words[D.Global(18)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v3);
    v4 := D.Check(D.Frame^+4);
    Inc(D.Words[D.Check(v4)],1);
    begin D.Step(808); goto B808 end;
  B808:
    PC := 809;
    D.Enter(5,D.Frame^);
    Exit;
  B809:
    v1 := D.Words[D.Global(18)];
    v2 := Ord(v1 >= 65);
    if v2=0 then begin D.ResultWord(0); begin D.Step(821); goto B821 end end else begin D.Step(816); goto B816 end;
  B816:
    v1 := D.Words[D.Global(18)];
    v2 := Ord(v1 <= 90);
    D.ResultWord(v2);
    begin D.Step(821); goto B821 end;
  B821:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(919); goto B919 end end else begin D.Step(823); goto B823 end;
  B823:
    v1 := D.Words[D.Global(18)];
    v2 := Ord(v1 >= 97);
    if v2=0 then begin D.ResultWord(0); begin D.Step(835); goto B835 end end else begin D.Step(830); goto B830 end;
  B830:
    v1 := D.Words[D.Global(18)];
    v2 := Ord(v1 <= 122);
    D.ResultWord(v2);
    begin D.Step(835); goto B835 end;
  B835:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(919); goto B919 end end else begin D.Step(837); goto B837 end;
  B837:
    v1 := D.Words[D.Global(18)];
    v2 := Ord(v1 = 43);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(919); goto B919 end end else begin D.Step(844); goto B844 end;
  B844:
    v1 := D.Words[D.Global(18)];
    v2 := Ord(v1 = 41);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(919); goto B919 end end else begin D.Step(851); goto B851 end;
  B851:
    v1 := D.Words[D.Global(18)];
    v2 := Ord(v1 = 46);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(919); goto B919 end end else begin D.Step(858); goto B858 end;
  B858:
    v1 := D.Words[D.Global(18)];
    v2 := Ord(v1 = 95);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(919); goto B919 end end else begin D.Step(865); goto B865 end;
  B865:
    v1 := D.Words[D.Global(18)];
    v2 := Ord(v1 = 94);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(919); goto B919 end end else begin D.Step(872); goto B872 end;
  B872:
    v1 := D.Words[D.Global(18)];
    v2 := Ord(v1 = 47);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(919); goto B919 end end else begin D.Step(879); goto B879 end;
  B879:
    v1 := D.Words[D.Global(18)];
    v2 := Ord(v1 = 95);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(919); goto B919 end end else begin D.Step(886); goto B886 end;
  B886:
    v1 := D.Words[D.Global(18)];
    v2 := Ord(v1 = 40);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(919); goto B919 end end else begin D.Step(893); goto B893 end;
  B893:
    v1 := D.Words[D.Global(18)];
    v2 := Ord(v1 >= 48);
    if v2=0 then begin D.ResultWord(0); begin D.Step(905); goto B905 end end else begin D.Step(900); goto B900 end;
  B900:
    v1 := D.Words[D.Global(18)];
    v2 := Ord(v1 <= 57);
    D.ResultWord(v2);
    begin D.Step(905); goto B905 end;
  B905:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(919); goto B919 end end else begin D.Step(907); goto B907 end;
  B907:
    v1 := D.Words[D.Global(18)];
    v2 := Ord(v1 >= 128);
    if v2=0 then begin D.ResultWord(0); begin D.Step(919); goto B919 end end else begin D.Step(914); goto B914 end;
  B914:
    v1 := D.Words[D.Global(18)];
    v2 := Ord(v1 <= 254);
    D.ResultWord(v2);
    begin D.Step(919); goto B919 end;
  B919:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(792); goto B792 end else begin D.Step(922); goto B922 end;
  B922:
    v1 := D.Words[D.Global(20)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>15) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    D.ReturnFrame();
    Exit;
  B930:
    v1 := D.Words[D.Global(18)];
    v2 := Ord(v1 >= 48);
    if v2=0 then begin D.Step(979); goto B979 end else begin D.Step(937); goto B937 end;
  B937:
    v1 := D.Words[D.Global(18)];
    v2 := Ord(v1 <= 57);
    if v2=0 then begin D.Step(979); goto B979 end else begin D.Step(944); goto B944 end;
  B944:
    D.Words[D.Global(19)] := 2;
    D.Words[D.Global(21)] := 0;
    begin D.Step(950); goto B950 end;
  B950:
    v1 := D.Words[D.Global(21)];
    v2 := LongInt(Int64(v1) * (10));
    v3 := D.Words[D.Global(18)];
    v4 := LongInt(Int64(v3) - (48));
    v5 := LongInt(Int64(v2) + (v4));
    D.Words[D.Global(21)] := v5;
    PC := 963;
    D.Enter(5,D.Frame^);
    Exit;
  B963:
    v1 := D.Words[D.Global(18)];
    v2 := Ord(v1 >= 48);
    if v2=0 then begin D.ResultWord(0); begin D.Step(975); goto B975 end end else begin D.Step(970); goto B970 end;
  B970:
    v1 := D.Words[D.Global(18)];
    v2 := Ord(v1 <= 57);
    D.ResultWord(v2);
    begin D.Step(975); goto B975 end;
  B975:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(950); goto B950 end else begin D.Step(978); goto B978 end;
  B978:
    D.ReturnFrame();
    Exit;
  B979:
    v1 := D.Words[D.Global(18)];
    v2 := Ord(v1 = 30);
    if v2=0 then begin D.Step(990); goto B990 end else begin D.Step(986); goto B986 end;
  B986:
    PC := 987;
    D.Enter(5,D.Frame^);
    Exit;
  B987:
    begin D.Step(503); goto B503 end;
  B990:
    v1 := D.Pool()+30;
    D.ResultWord(v1);
    D.ResultWord(13);
    PC := 995;
    D.Enter(2,D.Frame^);
    Exit;
  B995:
    PC := 996;
    D.Enter(5,D.Frame^);
    Exit;
  B996:
    begin D.Step(503); goto B503 end;
  end;
  procedure Routine7;
  label B999, B1012, B1018, B1031, B1035, B1038;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      999: goto B999;
      1012: goto B1012;
      1018: goto B1018;
      1031: goto B1031;
      1035: goto B1035;
      1038: goto B1038;
    else D.Trap('invalid continuation') end;
  B999:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v3) + (11));
    v5 := D.Words[D.Global(22)];
    D.CompareText(v4,v5,v6,v7);
    v8 := Ord(v6 = v7);
    if v8=0 then begin D.Step(1038); goto B1038 end else begin D.Step(1012); goto B1012 end;
  B1012:
    v1 := D.Words[D.Global(23)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1035); goto B1035 end else begin D.Step(1018); goto B1018 end;
  B1018:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := D.Pool()+62;
    D.ResultWord(v1);
    D.ResultWord(80);
    D.ResultWord(v2);
    D.ResultWord(29);
    PC := 1031;
    D.Invoke(D.Target(6),3);
    Exit;
  B1031:
    D.ResultWord(6);
    PC := 1035;
    D.Invoke(D.Target(4),4);
    Exit;
  B1035:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(23)] := v1;
    begin D.Step(1038); goto B1038 end;
  B1038:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B1039, B1061, B1067, B1070, B1074, B1089, B1098, B1106, B1118;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      1039: goto B1039;
      1061: goto B1061;
      1067: goto B1067;
      1070: goto B1070;
      1074: goto B1074;
      1089: goto B1089;
      1098: goto B1098;
      1106: goto B1106;
      1118: goto B1118;
    else D.Trap('invalid continuation') end;
  B1039:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := 3+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+4)] := v4;
    D.CopyWords(v4,v2,v3);
    v5 := D.Words[D.Global(22)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ForwardWords(v5,v6,4);
    D.Words[D.Global(23)] := 2147483520;
    v7 := D.Global(26);
    v8 := D.Token(0,7);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(0);
    PC := 1061;
    D.Invoke(D.Target(1),5);
    Exit;
  B1061:
    v1 := D.Words[D.Global(23)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1070); goto B1070 end else begin D.Step(1067); goto B1067 end;
  B1067:
    v1 := D.Words[D.Global(23)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B1070:
    D.ResultWord(0);
    PC := 1074;
    D.Invoke(D.Target(1),10);
    Exit;
  B1074:
    v1 := D.Argument();
    D.Words[D.Global(23)] := v1;
    v2 := LongInt(Int64(v1) + (11));
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ForwardWords(v2,v3,4);
    v4 := D.Global(26);
    v5 := D.Words[D.Global(23)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1089;
    D.Invoke(D.Target(1),3);
    Exit;
  B1089:
    v1 := D.Words[D.Global(30)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Global(23)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1098;
    D.Invoke(D.Target(1),3);
    Exit;
  B1098:
    v1 := D.Pool()+70;
    D.ResultWord(v1);
    D.ResultWord(26);
    PC := 1106;
    D.Invoke(D.Target(7),3);
    Exit;
  B1106:
    v1 := D.Pool()+77;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1118;
    D.Invoke(D.Target(7),12);
    Exit;
  B1118:
    D.Release(1);
    D.Words[D.Global(31)] := 0;
    v1 := D.Words[D.Global(23)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B1126, B1155, B1161, B1164, B1171, B1176, B1182, B1187, B1191, B1213, B1218, B1222, B1226, B1231, B1235, B1249, B1270, B1275, B1277, B1282, B1288, B1293, B1300, B1309;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      1126: goto B1126;
      1155: goto B1155;
      1161: goto B1161;
      1164: goto B1164;
      1171: goto B1171;
      1176: goto B1176;
      1182: goto B1182;
      1187: goto B1187;
      1191: goto B1191;
      1213: goto B1213;
      1218: goto B1218;
      1222: goto B1222;
      1226: goto B1226;
      1231: goto B1231;
      1235: goto B1235;
      1249: goto B1249;
      1270: goto B1270;
      1275: goto B1275;
      1277: goto B1277;
      1282: goto B1282;
      1288: goto B1288;
      1293: goto B1293;
      1300: goto B1300;
      1309: goto B1309;
    else D.Trap('invalid continuation') end;
  B1126:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := 3+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+4)] := v4;
    D.CopyWords(v4,v2,v3);
    v5 := D.Reserve(11);
    D.Words[D.Check(D.Frame^+5)] := v5;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v6 := D.Words[D.Global(22)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.ForwardWords(v6,v7,4);
    D.Words[D.Global(23)] := 2147483520;
    v8 := D.Global(28);
    v9 := D.Token(0,7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(0);
    PC := 1155;
    D.Invoke(D.Target(1),5);
    Exit;
  B1155:
    v1 := D.Words[D.Global(23)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1164); goto B1164 end else begin D.Step(1161); goto B1161 end;
  B1161:
    v1 := D.Words[D.Global(23)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B1164:
    v1 := D.Pool()+79;
    D.ResultWord(v1);
    D.ResultWord(10);
    PC := 1171;
    D.Invoke(D.Target(7),3);
    Exit;
  B1171:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(15);
    PC := 1176;
    D.Invoke(D.Target(7),3);
    Exit;
  B1176:
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 1182;
    D.Invoke(D.Target(11),3);
    Exit;
  B1182:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(1191); goto B1191 end else begin D.Step(1187); goto B1187 end;
  B1187:
    D.ResultWord(3);
    PC := 1191;
    D.Invoke(D.Target(4),4);
    Exit;
  B1191:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+5)] := 4;
    v2 := D.Reserve(2);
    v3 := D.Pool()+82;
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 38;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := -(1);
    D.ResultWord(v4);
    D.ResultWord(15);
    D.ResultWord(v5);
    D.ResultWord(2147483520);
    D.ResultWord(v6);
    PC := 1213;
    D.Invoke(D.Target(11),1);
    Exit;
  B1213:
    D.Release(2);
    PC := 1218;
    D.Invoke(D.Target(7),4);
    Exit;
  B1218:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 1222;
    D.Invoke(D.Target(4),1);
    Exit;
  B1222:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    if v1=0 then begin D.Step(1277); goto B1277 end else begin D.Step(1226); goto B1226 end;
  B1226:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <> 4);
    if v2=0 then begin D.Step(1235); goto B1235 end else begin D.Step(1231); goto B1231 end;
  B1231:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 1235;
    D.Invoke(D.Target(4),4);
    Exit;
  B1235:
    v1 := D.Pool()+92;
    v2 := D.Reserve(0);
    v3 := D.ExternalWord(D.Target(4),2);
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1249;
    D.Invoke(D.Target(7),12);
    Exit;
  B1249:
    D.Release(1);
    v1 := D.Reserve(2);
    v2 := D.Pool()+94;
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 17;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := -(1);
    D.ResultWord(v3);
    D.ResultWord(15);
    D.ResultWord(v4);
    D.ResultWord(2147483520);
    D.ResultWord(v5);
    PC := 1270;
    D.Invoke(D.Target(11),1);
    Exit;
  B1270:
    D.Release(2);
    PC := 1275;
    D.Invoke(D.Target(7),4);
    Exit;
  B1275:
    begin D.Step(1218); goto B1218 end;
  B1277:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(15);
    PC := 1282;
    D.Invoke(D.Target(9),1);
    Exit;
  B1282:
    v1 := D.Argument();
    D.Words[D.Global(23)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    PC := 1288;
    D.Invoke(D.Target(4),2);
    Exit;
  B1288:
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    PC := 1293;
    D.Invoke(D.Target(11),4);
    Exit;
  B1293:
    v1 := D.Global(28);
    v2 := D.Words[D.Global(23)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1300;
    D.Invoke(D.Target(1),3);
    Exit;
  B1300:
    v1 := D.Words[D.Global(30)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Global(23)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1309;
    D.Invoke(D.Target(1),3);
    Exit;
  B1309:
    v1 := D.Words[D.Global(23)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B1312, B1329, B1335, B1339, B1358, B1366, B1370, B1381;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      1312: goto B1312;
      1329: goto B1329;
      1335: goto B1335;
      1339: goto B1339;
      1358: goto B1358;
      1366: goto B1366;
      1370: goto B1370;
      1381: goto B1381;
    else D.Trap('invalid continuation') end;
  B1312:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v3 := D.Words[D.Global(33)];
    v4 := LongInt(Int64(v3) + (2));
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    D.ResultWord(v4);
    D.ResultWord(v6);
    PC := 1329;
    D.Invoke(D.Target(1),7);
    Exit;
  B1329:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(1381); goto B1381 end else begin D.Step(1335); goto B1335 end;
  B1335:
    D.ResultWord(1);
    PC := 1339;
    D.Invoke(D.Target(1),10);
    Exit;
  B1339:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Global(33)];
    D.Words[D.Check(Int64(v4)+3)] := v5;
    v6 := D.Words[D.Global(33)];
    v7 := LongInt(Int64(v6) + (2));
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(Int64(v8)+2)];
    v10 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v7);
    D.ResultWord(v9);
    D.ResultWord(v10);
    PC := 1358;
    D.Invoke(D.Target(1),6);
    Exit;
  B1358:
    v1 := D.Words[D.Global(30)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1366;
    D.Invoke(D.Target(1),3);
    Exit;
  B1366:
    v1 := D.Pool()+99;
    D.ResultWord(v1);
    PC := 1370;
    D.Enter(8,D.Frame^);
    Exit;
  B1370:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+2)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := LongInt(Int64(v4) + (1));
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 1381;
    D.Invoke(D.Target(1),3);
    Exit;
  B1381:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B1382, B1415, B1423, B1429, B1436, B1438, B1440, B1445, B1447, B1450, B1452, B1457, B1462, B1465, B1467, B1471, B1490, B1499, B1512, B1522, B1530, B1542;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      1382: goto B1382;
      1415: goto B1415;
      1423: goto B1423;
      1429: goto B1429;
      1436: goto B1436;
      1438: goto B1438;
      1440: goto B1440;
      1445: goto B1445;
      1447: goto B1447;
      1450: goto B1450;
      1452: goto B1452;
      1457: goto B1457;
      1462: goto B1462;
      1465: goto B1465;
      1467: goto B1467;
      1471: goto B1471;
      1490: goto B1490;
      1499: goto B1499;
      1512: goto B1512;
      1522: goto B1522;
      1530: goto B1530;
      1542: goto B1542;
    else D.Trap('invalid continuation') end;
  B1382:
    D.Reserve(4);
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
    v9 := D.Words[D.Global(22)];
    v10 := D.Words[D.Check(D.Frame^+5)];
    D.ForwardWords(v9,v10,4);
    D.Words[D.Global(23)] := 2147483520;
    v11 := D.Global(24);
    v12 := D.Token(0,7);
    D.ResultWord(v11);
    D.ResultWord(v12);
    D.ResultWord(0);
    PC := 1415;
    D.Invoke(D.Target(1),5);
    Exit;
  B1415:
    v1 := D.Words[D.Global(23)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1440); goto B1440 end else begin D.Step(1423); goto B1423 end;
  B1423:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    v3 := Ord(v2=0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(1436); goto B1436 end end else begin D.Step(1429); goto B1429 end;
  B1429:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := LongInt(Int64(v2) + (11));
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.CompareText(v3,v4,v5,v6);
    v7 := Ord(v5 = v6);
    D.ResultWord(v7);
    begin D.Step(1436); goto B1436 end;
  B1436:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1440); goto B1440 end else begin D.Step(1438); goto B1438 end;
  B1438:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B1440:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    if v2=0 then begin D.Step(1450); goto B1450 end else begin D.Step(1445); goto B1445 end;
  B1445:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1447;
    D.Enter(9,D.Frame^);
    Exit;
  B1447:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin D.Step(1452); goto B1452 end;
  B1450:
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    begin D.Step(1452); goto B1452 end;
  B1452:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1467); goto B1467 end else begin D.Step(1457); goto B1457 end;
  B1457:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1465); goto B1465 end else begin D.Step(1462); goto B1462 end;
  B1462:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    begin D.Step(1465); goto B1465 end;
  B1465:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B1467:
    D.ResultWord(3);
    PC := 1471;
    D.Invoke(D.Target(1),10);
    Exit;
  B1471:
    v1 := D.Argument();
    D.Words[D.Global(23)] := v1;
    v2 := LongInt(Int64(v1) + (11));
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ForwardWords(v2,v3,4);
    v4 := D.Words[D.Global(23)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v4)+1)] := v5;
    v6 := D.Global(24);
    v7 := D.Words[D.Global(23)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 1490;
    D.Invoke(D.Target(1),3);
    Exit;
  B1490:
    v1 := D.Words[D.Global(30)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Global(23)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1499;
    D.Invoke(D.Target(1),3);
    Exit;
  B1499:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Global(32)] := v1;
    v2 := D.Words[D.Global(23)];
    D.Words[D.Global(33)] := v2;
    v3 := D.Words[D.Global(32)];
    v4 := Ord(v3 <> 2147483520);
    if v4=0 then begin D.Step(1522); goto B1522 end else begin D.Step(1512); goto B1512 end;
  B1512:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (3));
    v3 := D.Token(0,10);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 1522;
    D.Invoke(D.Target(1),5);
    Exit;
  B1522:
    v1 := D.Pool()+102;
    D.ResultWord(v1);
    D.ResultWord(24);
    PC := 1530;
    D.Invoke(D.Target(7),3);
    Exit;
  B1530:
    v1 := D.Pool()+109;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1542;
    D.Invoke(D.Target(7),12);
    Exit;
  B1542:
    D.Release(1);
    D.Words[D.Global(31)] := 0;
    v1 := D.Words[D.Global(33)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B1550, B1564, B1565, B1572, B1578, B1582, B1597, B1605, B1613, B1618, B1619, B1626, B1633, B1641, B1644, B1658, B1663, B1686;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      1550: goto B1550;
      1564: goto B1564;
      1565: goto B1565;
      1572: goto B1572;
      1578: goto B1578;
      1582: goto B1582;
      1597: goto B1597;
      1605: goto B1605;
      1613: goto B1613;
      1618: goto B1618;
      1619: goto B1619;
      1626: goto B1626;
      1633: goto B1633;
      1641: goto B1641;
      1644: goto B1644;
      1658: goto B1658;
      1663: goto B1663;
      1686: goto B1686;
    else D.Trap('invalid continuation') end;
  B1550:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := Ord(v4 = 2147483520);
    if v5=0 then begin D.Step(1565); goto B1565 end else begin D.Step(1564); goto B1564 end;
  B1564:
    D.ReturnFrame();
    Exit;
  B1565:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1572;
    D.Invoke(D.Target(1),7);
    Exit;
  B1572:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(1605); goto B1605 end else begin D.Step(1578); goto B1578 end;
  B1578:
    D.ResultWord(1);
    PC := 1582;
    D.Invoke(D.Target(1),10);
    Exit;
  B1582:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+3)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := LongInt(Int64(v5) + (2));
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 1597;
    D.Invoke(D.Target(1),6);
    Exit;
  B1597:
    v1 := D.Words[D.Global(30)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1605;
    D.Invoke(D.Target(1),3);
    Exit;
  B1605:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(1626); goto B1626 end else begin D.Step(1613); goto B1613 end;
  B1613:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(1619); goto B1619 end else begin D.Step(1618); goto B1618 end;
  B1618:
    D.ReturnFrame();
    Exit;
  B1619:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1626;
    D.Invoke(D.Target(1),4);
    Exit;
  B1626:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1633;
    D.Invoke(D.Target(1),3);
    Exit;
  B1633:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Words[D.Global(31)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(1663); goto B1663 end else begin D.Step(1641); goto B1641 end;
  B1641:
    PC := 1644;
    D.Invoke(D.Target(7),4);
    Exit;
  B1644:
    v1 := D.Pool()+111;
    v2 := D.Reserve(0);
    v3 := D.Pool()+113;
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1658;
    D.Invoke(D.Target(7),12);
    Exit;
  B1658:
    D.Release(1);
    D.Words[D.Global(31)] := 1;
    begin D.Step(1663); goto B1663 end;
  B1663:
    v1 := D.Pool()+122;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v3) + (11));
    D.Store(v4);
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := LongInt(Int64(v6) + (1));
    D.Store(v7);
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := LongInt(Int64(v8) + (11));
    D.Store(v9);
    D.ResultWord(v1);
    D.ResultWord(15);
    D.ResultWord(v2);
    D.ResultWord(2);
    PC := 1686;
    D.Invoke(D.Target(7),12);
    Exit;
  B1686:
    D.Release(3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B1689, B1710, B1716, B1717, B1718, B1724, B1742, B1749, B1756, B1761, B1763, B1770, B1771, B1777, B1783, B1785, B1790, B1791, B1793, B1800, B1801, B1807, B1813, B1815, B1826, B1827, B1833, B1839, B1841, B1852, B1853, B1859, B1865, B1867, B1870, B1871, B1873, B1880, B1881, B1887, B1892, B1894, B1897, B1898, B1900, B1904, B1907, B1913, B1916, B1921, B1924, B1930, B1933, B1938, B1941, B1948, B1955, B1956, B1962, B1968, B1969, B1975, B1976, B1980, B1987, B1992, B1998, B1999, B2001, B2002, B2008, B2014, B2020, B2025, B2026, B2030, B2032, B2038, B2043, B2045, B2051, B2053, B2054;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1689: goto B1689;
      1710: goto B1710;
      1716: goto B1716;
      1717: goto B1717;
      1718: goto B1718;
      1724: goto B1724;
      1742: goto B1742;
      1749: goto B1749;
      1756: goto B1756;
      1761: goto B1761;
      1763: goto B1763;
      1770: goto B1770;
      1771: goto B1771;
      1777: goto B1777;
      1783: goto B1783;
      1785: goto B1785;
      1790: goto B1790;
      1791: goto B1791;
      1793: goto B1793;
      1800: goto B1800;
      1801: goto B1801;
      1807: goto B1807;
      1813: goto B1813;
      1815: goto B1815;
      1826: goto B1826;
      1827: goto B1827;
      1833: goto B1833;
      1839: goto B1839;
      1841: goto B1841;
      1852: goto B1852;
      1853: goto B1853;
      1859: goto B1859;
      1865: goto B1865;
      1867: goto B1867;
      1870: goto B1870;
      1871: goto B1871;
      1873: goto B1873;
      1880: goto B1880;
      1881: goto B1881;
      1887: goto B1887;
      1892: goto B1892;
      1894: goto B1894;
      1897: goto B1897;
      1898: goto B1898;
      1900: goto B1900;
      1904: goto B1904;
      1907: goto B1907;
      1913: goto B1913;
      1916: goto B1916;
      1921: goto B1921;
      1924: goto B1924;
      1930: goto B1930;
      1933: goto B1933;
      1938: goto B1938;
      1941: goto B1941;
      1948: goto B1948;
      1955: goto B1955;
      1956: goto B1956;
      1962: goto B1962;
      1968: goto B1968;
      1969: goto B1969;
      1975: goto B1975;
      1976: goto B1976;
      1980: goto B1980;
      1987: goto B1987;
      1992: goto B1992;
      1998: goto B1998;
      1999: goto B1999;
      2001: goto B2001;
      2002: goto B2002;
      2008: goto B2008;
      2014: goto B2014;
      2020: goto B2020;
      2025: goto B2025;
      2026: goto B2026;
      2030: goto B2030;
      2032: goto B2032;
      2038: goto B2038;
      2043: goto B2043;
      2045: goto B2045;
      2051: goto B2051;
      2053: goto B2053;
      2054: goto B2054;
    else D.Trap('invalid continuation') end;
  B1689:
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
    if v5=0 then begin D.Step(1718); goto B1718 end else begin D.Step(1710); goto B1710 end;
  B1710:
    v1 := D.Pool()+126;
    D.ResultWord(v1);
    D.ResultWord(18);
    PC := 1716;
    D.Enter(2,D.Frame^);
    Exit;
  B1716:
    PC := 1717;
    D.Enter(6,D.Frame^);
    Exit;
  B1717:
    D.ReturnFrame();
    Exit;
  B1718:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(20)];
    D.ForwardWords(v1,v2,4);
    PC := 1724;
    D.Enter(6,D.Frame^);
    Exit;
  B1724:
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
    begin D.Step(1742); goto B1742 end;
  B1742:
    v1 := D.Words[D.Global(19)];
    v2 := Ord(v1 = 58);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1761); goto B1761 end end else begin D.Step(1749); goto B1749 end;
  B1749:
    v1 := D.Words[D.Global(19)];
    v2 := Ord(v1 = 45);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1761); goto B1761 end end else begin D.Step(1756); goto B1756 end;
  B1756:
    v1 := D.Words[D.Global(19)];
    v2 := Ord(v1 = 61);
    D.ResultWord(v2);
    begin D.Step(1761); goto B1761 end;
  B1761:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1900); goto B1900 end else begin D.Step(1763); goto B1763 end;
  B1763:
    v1 := D.Words[D.Global(19)];
    v2 := Ord(v1 = 45);
    if v2=0 then begin D.Step(1793); goto B1793 end else begin D.Step(1770); goto B1770 end;
  B1770:
    PC := 1771;
    D.Enter(6,D.Frame^);
    Exit;
  B1771:
    v1 := D.Words[D.Global(19)];
    v2 := Ord(v1 <> 1);
    if v2=0 then begin D.Step(1785); goto B1785 end else begin D.Step(1777); goto B1777 end;
  B1777:
    v1 := D.Pool()+131;
    D.ResultWord(v1);
    D.ResultWord(18);
    PC := 1783;
    D.Enter(2,D.Frame^);
    Exit;
  B1783:
    begin D.Step(1790); goto B1790 end;
  B1785:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(20)];
    D.ForwardWords(v1,v2,4);
    begin D.Step(1790); goto B1790 end;
  B1790:
    PC := 1791;
    D.Enter(6,D.Frame^);
    Exit;
  B1791:
    begin D.Step(1742); goto B1742 end;
  B1793:
    v1 := D.Words[D.Global(19)];
    v2 := Ord(v1 = 58);
    if v2=0 then begin D.Step(1873); goto B1873 end else begin D.Step(1800); goto B1800 end;
  B1800:
    PC := 1801;
    D.Enter(6,D.Frame^);
    Exit;
  B1801:
    v1 := D.Words[D.Global(19)];
    v2 := Ord(v1 <> 2);
    if v2=0 then begin D.Step(1815); goto B1815 end else begin D.Step(1807); goto B1807 end;
  B1807:
    v1 := D.Pool()+136;
    D.ResultWord(v1);
    D.ResultWord(21);
    PC := 1813;
    D.Enter(2,D.Frame^);
    Exit;
  B1813:
    begin D.Step(1826); goto B1826 end;
  B1815:
    v1 := D.Words[D.Global(21)];
    v2 := LongInt(Int64(v1) * (960));
    v3 := KronosDivide(v2,25000,kdDiv);
    D.Words[D.Check(D.Frame^+10)] := v3;
    begin D.Step(1826); goto B1826 end;
  B1826:
    PC := 1827;
    D.Enter(6,D.Frame^);
    Exit;
  B1827:
    v1 := D.Words[D.Global(19)];
    v2 := Ord(v1 <> 2);
    if v2=0 then begin D.Step(1841); goto B1841 end else begin D.Step(1833); goto B1833 end;
  B1833:
    v1 := D.Pool()+142;
    D.ResultWord(v1);
    D.ResultWord(21);
    PC := 1839;
    D.Enter(2,D.Frame^);
    Exit;
  B1839:
    begin D.Step(1852); goto B1852 end;
  B1841:
    v1 := D.Words[D.Global(21)];
    v2 := LongInt(Int64(v1) * (960));
    v3 := KronosDivide(v2,25000,kdDiv);
    D.Words[D.Check(D.Frame^+11)] := v3;
    begin D.Step(1852); goto B1852 end;
  B1852:
    PC := 1853;
    D.Enter(6,D.Frame^);
    Exit;
  B1853:
    v1 := D.Words[D.Global(19)];
    v2 := Ord(v1 <> 2);
    if v2=0 then begin D.Step(1867); goto B1867 end else begin D.Step(1859); goto B1859 end;
  B1859:
    v1 := D.Pool()+148;
    D.ResultWord(v1);
    D.ResultWord(17);
    PC := 1865;
    D.Enter(2,D.Frame^);
    Exit;
  B1865:
    begin D.Step(1870); goto B1870 end;
  B1867:
    v1 := D.Words[D.Global(21)];
    D.Words[D.Check(D.Frame^+12)] := v1;
    begin D.Step(1870); goto B1870 end;
  B1870:
    PC := 1871;
    D.Enter(6,D.Frame^);
    Exit;
  B1871:
    begin D.Step(1742); goto B1742 end;
  B1873:
    v1 := D.Words[D.Global(19)];
    v2 := Ord(v1 = 61);
    if v2=0 then begin D.Step(1742); goto B1742 end else begin D.Step(1880); goto B1880 end;
  B1880:
    PC := 1881;
    D.Enter(6,D.Frame^);
    Exit;
  B1881:
    v1 := D.Words[D.Global(19)];
    v2 := Ord(v1 <> 2);
    if v2=0 then begin D.Step(1894); goto B1894 end else begin D.Step(1887); goto B1887 end;
  B1887:
    v1 := D.Pool()+153;
    D.ResultWord(v1);
    D.ResultWord(14);
    PC := 1892;
    D.Enter(2,D.Frame^);
    Exit;
  B1892:
    begin D.Step(1897); goto B1897 end;
  B1894:
    v1 := D.Words[D.Global(21)];
    D.Words[D.Check(D.Frame^+13)] := v1;
    begin D.Step(1897); goto B1897 end;
  B1897:
    PC := 1898;
    D.Enter(6,D.Frame^);
    Exit;
  B1898:
    begin D.Step(1742); goto B1742 end;
  B1900:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1941); goto B1941 end else begin D.Step(1904); goto B1904 end;
  B1904:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1907;
    D.Enter(11,D.Frame^);
    Exit;
  B1907:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(1916); goto B1916 end else begin D.Step(1913); goto B1913 end;
  B1913:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v1)+4)] := v2;
    begin D.Step(1916); goto B1916 end;
  B1916:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(1924); goto B1924 end else begin D.Step(1921); goto B1921 end;
  B1921:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v1)+5)] := v2;
    begin D.Step(1924); goto B1924 end;
  B1924:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := -(1);
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(1933); goto B1933 end else begin D.Step(1930); goto B1930 end;
  B1930:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v1)+6)] := v2;
    begin D.Step(1933); goto B1933 end;
  B1933:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(1941); goto B1941 end else begin D.Step(1938); goto B1938 end;
  B1938:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    D.Words[D.Check(Int64(v1)+10)] := v2;
    begin D.Step(1941); goto B1941 end;
  B1941:
    v1 := D.Words[D.Global(19)];
    v2 := Ord(v1 <> 59);
    if v2=0 then begin D.Step(2053); goto B2053 end else begin D.Step(1948); goto B1948 end;
  B1948:
    v1 := D.Words[D.Global(19)];
    v2 := Ord(v1 = 44);
    if v2=0 then begin D.Step(1956); goto B1956 end else begin D.Step(1955); goto B1955 end;
  B1955:
    PC := 1956;
    D.Enter(6,D.Frame^);
    Exit;
  B1956:
    v1 := D.Words[D.Global(19)];
    v2 := Ord(v1 <> 2);
    if v2=0 then begin D.Step(1976); goto B1976 end else begin D.Step(1962); goto B1962 end;
  B1962:
    v1 := D.Pool()+157;
    D.ResultWord(v1);
    D.ResultWord(19);
    PC := 1968;
    D.Enter(2,D.Frame^);
    Exit;
  B1968:
    PC := 1969;
    D.Enter(6,D.Frame^);
    Exit;
  B1969:
    v1 := D.Words[D.Global(19)];
    v2 := Ord(v1 <> 2);
    if v2=0 then begin D.Step(1976); goto B1976 end else begin D.Step(1975); goto B1975 end;
  B1975:
    D.ReturnFrame();
    Exit;
  B1976:
    v1 := D.Words[D.Global(21)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    PC := 1980;
    D.Enter(6,D.Frame^);
    Exit;
  B1980:
    v1 := D.Words[D.Global(19)];
    v2 := Ord(v1 <> 45);
    if v2=0 then begin D.Step(2001); goto B2001 end else begin D.Step(1987); goto B1987 end;
  B1987:
    v1 := D.Pool()+162;
    D.ResultWord(v1);
    D.ResultWord(11);
    PC := 1992;
    D.Enter(2,D.Frame^);
    Exit;
  B1992:
    v1 := D.Words[D.Global(19)];
    v2 := Ord(v1 <> 1);
    if v2=0 then begin D.Step(2002); goto B2002 end else begin D.Step(1998); goto B1998 end;
  B1998:
    PC := 1999;
    D.Enter(6,D.Frame^);
    Exit;
  B1999:
    begin D.Step(2002); goto B2002 end;
  B2001:
    PC := 2002;
    D.Enter(6,D.Frame^);
    Exit;
  B2002:
    v1 := D.Words[D.Global(19)];
    v2 := Ord(v1 <> 1);
    if v2=0 then begin D.Step(2020); goto B2020 end else begin D.Step(2008); goto B2008 end;
  B2008:
    v1 := D.Pool()+165;
    D.ResultWord(v1);
    D.ResultWord(20);
    PC := 2014;
    D.Enter(2,D.Frame^);
    Exit;
  B2014:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Bytes[D.ByteIndex(v1,0)] := Byte(0);
    begin D.Step(2025); goto B2025 end;
  B2020:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(20)];
    D.ForwardWords(v1,v2,4);
    begin D.Step(2025); goto B2025 end;
  B2025:
    PC := 2026;
    D.Enter(6,D.Frame^);
    Exit;
  B2026:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1941); goto B1941 end else begin D.Step(2030); goto B2030 end;
  B2030:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 2032;
    D.Enter(8,D.Frame^);
    Exit;
  B2032:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := Ord(v2 < 1);
    if v3=0 then begin D.Step(2045); goto B2045 end else begin D.Step(2038); goto B2038 end;
  B2038:
    v1 := D.Pool()+171;
    D.ResultWord(v1);
    D.ResultWord(15);
    PC := 2043;
    D.Enter(2,D.Frame^);
    Exit;
  B2043:
    begin D.Step(1941); goto B1941 end;
  B2045:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := LongInt(Int64(v3) - (1));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 2051;
    D.Enter(12,D.Frame^);
    Exit;
  B2051:
    begin D.Step(1941); goto B1941 end;
  B2053:
    PC := 2054;
    D.Enter(6,D.Frame^);
    Exit;
  B2054:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B2055, B2071, B2074, B2080, B2081, B2087, B2088, B2094, B2095, B2096;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      2055: goto B2055;
      2071: goto B2071;
      2074: goto B2074;
      2080: goto B2080;
      2081: goto B2081;
      2087: goto B2087;
      2088: goto B2088;
      2094: goto B2094;
      2095: goto B2095;
      2096: goto B2096;
    else D.Trap('invalid continuation') end;
  B2055:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+175;
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Bytes[D.ByteIndex(v4,0)];
    v6 := Ord((v5>=0) and (v5<=4));
    D.ResultWord(v5);
    if v6=0 then begin D.Step(2095); goto B2095 end else begin D.Step(2071); goto B2071 end;
  B2071:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B2074:
    v1 := D.Global(24);
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2080;
    D.Invoke(D.Target(1),3);
    Exit;
  B2080:
    D.ReturnFrame();
    Exit;
  B2081:
    v1 := D.Global(26);
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2087;
    D.Invoke(D.Target(1),3);
    Exit;
  B2087:
    D.ReturnFrame();
    Exit;
  B2088:
    v1 := D.Global(28);
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2094;
    D.Invoke(D.Target(1),3);
    Exit;
  B2094:
    D.ReturnFrame();
    Exit;
  B2095:
    v1 := D.Argument();
    begin D.Step(2096); goto B2096 end;
  B2096:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B2097, B2123, B2130, B2135, B2140, B2151, B2175, B2182, B2195, B2196, B2206, B2207, B2213, B2219, B2221, B2234, B2235, B2241, B2247, B2249, B2262, B2263, B2270, B2271, B2278, B2283, B2284, B2286, B2287, B2289, B2294, B2301, B2306, B2311, B2316, B2317;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      2097: goto B2097;
      2123: goto B2123;
      2130: goto B2130;
      2135: goto B2135;
      2140: goto B2140;
      2151: goto B2151;
      2175: goto B2175;
      2182: goto B2182;
      2195: goto B2195;
      2196: goto B2196;
      2206: goto B2206;
      2207: goto B2207;
      2213: goto B2213;
      2219: goto B2219;
      2221: goto B2221;
      2234: goto B2234;
      2235: goto B2235;
      2241: goto B2241;
      2247: goto B2247;
      2249: goto B2249;
      2262: goto B2262;
      2263: goto B2263;
      2270: goto B2270;
      2271: goto B2271;
      2278: goto B2278;
      2283: goto B2283;
      2284: goto B2284;
      2286: goto B2286;
      2287: goto B2287;
      2289: goto B2289;
      2294: goto B2294;
      2301: goto B2301;
      2306: goto B2306;
      2311: goto B2311;
      2316: goto B2316;
      2317: goto B2317;
    else D.Trap('invalid continuation') end;
  B2097:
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
    D.Words[D.Global(30)] := v8;
    v9 := D.Pool()+180;
    v10 := D.Reserve(0);
    v11 := D.Words[D.Check(D.Frame^+6)];
    v12 := LongInt(Int64(v11) + (11));
    D.Store(v12);
    D.ResultWord(v9);
    D.ResultWord(10);
    D.ResultWord(v10);
    D.ResultWord(0);
    PC := 2123;
    D.Invoke(D.Target(7),12);
    Exit;
  B2123:
    D.Release(1);
    v1 := D.Global(24);
    D.ResultWord(v1);
    PC := 2130;
    D.Invoke(D.Target(1),1);
    Exit;
  B2130:
    v1 := D.Global(26);
    D.ResultWord(v1);
    PC := 2135;
    D.Invoke(D.Target(1),1);
    Exit;
  B2135:
    v1 := D.Global(28);
    D.ResultWord(v1);
    PC := 2140;
    D.Invoke(D.Target(1),1);
    Exit;
  B2140:
    v1 := D.Words[D.Global(30)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Token(0,14);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 2151;
    D.Invoke(D.Target(1),5);
    Exit;
  B2151:
    D.Words[D.Global(13)] := 0;
    D.Words[D.Global(14)] := 0;
    D.Words[D.Global(16)] := 0;
    D.Words[D.Global(15)] := 0;
    v1 := D.Words[D.Global(10)];
    D.Bytes[D.ByteIndex(v1,0)] := Byte(0);
    v2 := D.Global(17);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Pool()+183;
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(1);
    PC := 2175;
    D.Invoke(D.Target(8),1);
    Exit;
  B2175:
    v1 := D.ExternalWord(D.Target(8),8);
    v2 := D.ExternalWord(D.Target(8),9);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2182;
    D.Enter(4,D.Frame^);
    Exit;
  B2182:
    D.Words[D.Global(6)] := 0;
    D.Words[D.Global(18)] := 0;
    D.Words[D.Global(7)] := 0;
    v1 := -(1);
    D.Words[D.Global(8)] := v1;
    D.Words[D.Global(3)] := 0;
    PC := 2195;
    D.Enter(5,D.Frame^);
    Exit;
  B2195:
    PC := 2196;
    D.Enter(6,D.Frame^);
    Exit;
  B2196:
    D.Words[D.Global(31)] := 0;
    v1 := D.Words[D.Global(19)];
    v2 := Ord(v1 = 58);
    if v2=0 then begin D.Step(2271); goto B2271 end else begin D.Step(2206); goto B2206 end;
  B2206:
    PC := 2207;
    D.Enter(6,D.Frame^);
    Exit;
  B2207:
    v1 := D.Words[D.Global(19)];
    v2 := Ord(v1 <> 2);
    if v2=0 then begin D.Step(2221); goto B2221 end else begin D.Step(2213); goto B2213 end;
  B2213:
    v1 := D.Pool()+184;
    D.ResultWord(v1);
    D.ResultWord(20);
    PC := 2219;
    D.Enter(2,D.Frame^);
    Exit;
  B2219:
    begin D.Step(2234); goto B2234 end;
  B2221:
    v1 := D.Words[D.Global(30)];
    v2 := D.Words[D.Global(21)];
    v3 := LongInt(Int64(v2) * (960));
    v4 := KronosDivide(v3,25000,kdDiv);
    D.Words[D.Check(Int64(v1)+5)] := v4;
    begin D.Step(2234); goto B2234 end;
  B2234:
    PC := 2235;
    D.Enter(6,D.Frame^);
    Exit;
  B2235:
    v1 := D.Words[D.Global(19)];
    v2 := Ord(v1 <> 2);
    if v2=0 then begin D.Step(2249); goto B2249 end else begin D.Step(2241); goto B2241 end;
  B2241:
    v1 := D.Pool()+190;
    D.ResultWord(v1);
    D.ResultWord(20);
    PC := 2247;
    D.Enter(2,D.Frame^);
    Exit;
  B2247:
    begin D.Step(2262); goto B2262 end;
  B2249:
    v1 := D.Words[D.Global(30)];
    v2 := D.Words[D.Global(21)];
    v3 := LongInt(Int64(v2) * (960));
    v4 := KronosDivide(v3,25000,kdDiv);
    D.Words[D.Check(Int64(v1)+6)] := v4;
    begin D.Step(2262); goto B2262 end;
  B2262:
    PC := 2263;
    D.Enter(6,D.Frame^);
    Exit;
  B2263:
    v1 := D.Words[D.Global(19)];
    v2 := Ord(v1 = 59);
    if v2=0 then begin D.Step(2271); goto B2271 end else begin D.Step(2270); goto B2270 end;
  B2270:
    PC := 2271;
    D.Enter(6,D.Frame^);
    Exit;
  B2271:
    v1 := D.Words[D.Global(19)];
    v2 := Ord(v1 <> 36);
    if v2=0 then begin D.Step(2289); goto B2289 end else begin D.Step(2278); goto B2278 end;
  B2278:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1 <= 7);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(2284); goto B2284 end end else begin D.Step(2283); goto B2283 end;
  B2283:
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    begin D.Step(2284); goto B2284 end;
  B2284:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2289); goto B2289 end else begin D.Step(2286); goto B2286 end;
  B2286:
    PC := 2287;
    D.Enter(13,D.Frame^);
    Exit;
  B2287:
    begin D.Step(2271); goto B2271 end;
  B2289:
    v1 := D.Global(17);
    D.ResultWord(v1);
    PC := 2294;
    D.Invoke(D.Target(8),3);
    Exit;
  B2294:
    v1 := D.ExternalWord(D.Target(8),8);
    v2 := D.ExternalWord(D.Target(8),9);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2301;
    D.Enter(4,D.Frame^);
    Exit;
  B2301:
    v1 := D.Global(24);
    D.ResultWord(v1);
    PC := 2306;
    D.Invoke(D.Target(1),2);
    Exit;
  B2306:
    v1 := D.Global(26);
    D.ResultWord(v1);
    PC := 2311;
    D.Invoke(D.Target(1),2);
    Exit;
  B2311:
    v1 := D.Global(28);
    D.ResultWord(v1);
    PC := 2316;
    D.Invoke(D.Target(1),2);
    Exit;
  B2316:
    PC := 2317;
    D.Enter(3,D.Frame^);
    Exit;
  B2317:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B2319;
  begin
    case PC of
      2319: goto B2319;
    else D.Trap('invalid continuation') end;
  B2319:
    D.Words[D.Global(17)] := 2147483520;
    D.Words[D.Global(23)] := 2147483520;
    D.Words[D.Global(30)] := 2147483520;
    D.Words[D.Global(32)] := 2147483520;
    D.Words[D.Global(33)] := 2147483520;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    60..113: Routine2;
    114..217: Routine3;
    218..254: Routine4;
    255..485: Routine5;
    497..996: Routine6;
    999..1038: Routine7;
    1039..1118: Routine8;
    1126..1309: Routine9;
    1312..1381: Routine10;
    1382..1542: Routine11;
    1550..1686: Routine12;
    1689..2054: Routine13;
    2055..2096: Routine14;
    2097..2317: Routine1;
    2319..2319: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

unit ExAot605_Chain;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from ped-exciv/Chain.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init605(var Image: TCodeModule);
procedure Run605(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init605(var Image: TCodeModule);
  const DataBytes: array[0..847] of Byte = (
    67,104,97,105,110,0,0,0,32,32,42,42,42,42,42,32,76,105,110,101,32,37,51,100,32,37,50,100,46,32,37,115,
    92,110,0,0,37,115,92,110,0,0,0,0,69,114,114,111,114,32,114,101,97,100,105,110,103,32,99,111,109,109,97,110,
    100,32,102,105,108,101,46,0,37,52,100,92,114,0,0,0,78,101,115,116,105,110,103,32,109,97,99,114,111,46,0,0,
    78,101,115,116,105,110,103,32,109,97,99,114,111,46,0,0,85,110,107,110,111,119,110,32,99,104,97,114,46,0,0,0,
    12,2,0,0,68,2,0,0,6,2,0,0,201,2,0,0,201,2,0,0,201,2,0,0,201,2,0,0,201,2,0,0,
    201,2,0,0,201,2,0,0,6,2,0,0,6,2,0,0,201,2,0,0,201,2,0,0,201,2,0,0,201,2,0,0,
    201,2,0,0,201,2,0,0,201,2,0,0,201,2,0,0,201,2,0,0,201,2,0,0,201,2,0,0,201,2,0,0,
    6,2,0,0,6,2,0,0,201,2,0,0,6,2,0,0,68,97,110,103,101,58,32,105,108,108,101,103,97,108,32,100,
    97,116,97,32,105,110,32,109,111,100,101,108,46,0,0,0,32,42,42,42,32,32,67,114,101,97,116,101,100,32,110,101,
    119,32,115,105,103,110,97,108,58,32,0,0,67,104,105,112,32,116,121,112,101,32,0,0,32,110,111,116,32,102,111,117,
    110,100,32,105,110,32,109,111,100,101,108,44,32,101,110,116,101,114,32,102,105,108,101,32,110,97,109,101,58,32,0,0,
    69,110,116,101,114,32,102,105,108,101,32,110,97,109,101,58,32,0,0,0,46,46,102,114,101,101,46,46,0,0,0,0,
    32,42,42,42,32,32,67,114,101,97,116,101,100,32,110,101,119,32,99,104,105,112,58,32,0,0,0,0,67,104,105,112,
    32,110,97,109,101,32,32,32,32,32,32,32,80,105,110,32,32,83,105,103,110,97,108,32,110,97,109,101,0,0,0,0,
    37,45,49,53,115,32,37,51,100,32,32,37,115,92,110,0,73,108,108,101,103,97,108,32,99,104,105,112,32,110,97,109,
    101,46,0,0,73,108,108,101,103,97,108,32,99,104,105,112,32,116,121,112,101,46,0,0,73,108,108,101,103,97,108,32,
    99,111,45,111,114,100,105,110,97,116,101,115,46,0,0,0,73,108,108,101,103,97,108,32,99,111,45,111,114,100,105,110,
    97,116,101,115,46,0,0,0,73,108,108,101,103,97,108,32,114,111,116,97,116,105,111,110,46,0,0,0,73,108,108,101,
    103,97,108,32,118,97,108,117,101,46,0,0,77,117,115,116,32,98,101,32,112,105,110,32,110,117,109,98,101,114,46,0,
    77,117,115,116,32,98,101,32,45,32,46,0,77,117,115,116,32,98,101,32,115,105,103,110,97,108,32,110,97,109,101,46,
    0,0,0,0,73,108,108,101,103,97,108,32,112,105,110,32,110,111,46,0,197,7,0,0,212,7,0,0,212,7,0,0,
    190,7,0,0,204,7,0,0,77,111,100,101,108,32,37,115,92,110,0,0,73,108,108,101,103,97,108,32,99,111,45,111,
    100,105,110,97,116,101,115,46,0,0,0,0,73,108,108,101,103,97,108,32,99,111,45,111,100,105,110,97,116,101,115,46,
    0,0,0,0,165,8,0,0,213,7,0,0,60,0,0,0,114,0,0,0,217,0,0,0,246,0,0,0,230,1,0,0,
    220,3,0,0,4,4,0,0,82,4,0,0,213,4,0,0,27,5,0,0,186,5,0,0,61,6,0,0,171,7,0,0,
    22,0,0,0,4,0,0,0,20,0,0,0,4,0,0,0,11,0,0,0,210,0,0,0,10,0,0,0,251,0,0,0,
    5,0,0,0,64,0,0,0,2,0,0,0,88,1,0,0);

  begin with Image do begin
    Name := 'Chain'; Path := Name+'.pas';
    Pool := 185; Procs := 15; Code := Procs;
    Multi := 6; Extra := 877;
    Globals := 43; SetLength(Imports,8);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 55;
    Imports[1].Target := 32;
    Imports[2].Target := 401;
    Imports[3].Target := 852;
    Imports[4].Target := 0;
    Imports[5].Target := 403;
    Imports[6].Target := 849;
    Imports[7].Target := 399;
  end end;

procedure Run605(var PC: Integer; const D: TDirectContext);
  procedure Routine2;
  label B60, B73, B89, B99, B110, B113;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      60: goto B60;
      73: goto B73;
      89: goto B89;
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
    D.ResultWord(v4);
    D.ResultWord(79);
    PC := 89;
    D.Invoke(D.Target(5),2);
    Exit;
  B89:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Check(Int64(v1)+23);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(79);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 99;
    D.Invoke(D.Target(5),3);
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
  label B114, B127, B130, B159, B167, B170, B180, B205, B216;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      114: goto B114;
      127: goto B127;
      130: goto B130;
      159: goto B159;
      167: goto B167;
      170: goto B170;
      180: goto B180;
      205: goto B205;
      216: goto B216;
    else D.Trap('invalid continuation') end;
  B114:
    D.Reserve(3);
    D.Words[D.Check(D.Frame^+4)] := 0;
    v1 := D.Words[D.Global(3)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(216); goto B216 end else begin D.Step(127); goto B127 end;
  B127:
    PC := 130;
    D.Invoke(D.Target(2),14);
    Exit;
  B130:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>7) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*43);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Pool()+2;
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
    D.Invoke(D.Target(2),12);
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
    PC := 180;
    D.Invoke(D.Target(5),8);
    Exit;
  B180:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (3));
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    if (v4<0) or (v4>79) then D.Trap('range');
    D.Bytes[D.ByteIndex(v2,v4)] := Byte(36);
    v5 := D.Pool()+9;
    v6 := D.Reserve(0);
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := LongInt(Int64(v7) + (3));
    D.Store(v8);
    D.ResultWord(v5);
    D.ResultWord(4);
    D.ResultWord(v6);
    D.ResultWord(0);
    PC := 205;
    D.Invoke(D.Target(2),12);
    Exit;
  B205:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(127); goto B127 end else begin D.Step(216); goto B216 end;
  B216:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B217, B223, B225, B238, B242, B245;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      217: goto B217;
      223: goto B223;
      225: goto B225;
      238: goto B238;
      242: goto B242;
      245: goto B245;
    else D.Trap('invalid continuation') end;
  B217:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(225); goto B225 end else begin D.Step(223); goto B223 end;
  B223:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B225:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := D.Pool()+11;
    D.ResultWord(v1);
    D.ResultWord(80);
    D.ResultWord(v2);
    D.ResultWord(27);
    PC := 238;
    D.Invoke(D.Target(5),3);
    Exit;
  B238:
    D.ResultWord(4);
    PC := 242;
    D.Invoke(D.Target(3),4);
    Exit;
  B242:
    D.Trap('TRAP 70');
    Exit;
  B245:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B246, B255, B258, B276, B288, B300, B317, B326, B328, B332, B337, B340, B349, B361, B363, B369, B393, B397, B414, B419, B426, B427, B436, B443, B449, B458, B466, B467, B470, B474;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      246: goto B246;
      255: goto B255;
      258: goto B258;
      276: goto B276;
      288: goto B288;
      300: goto B300;
      317: goto B317;
      326: goto B326;
      328: goto B328;
      332: goto B332;
      337: goto B337;
      340: goto B340;
      349: goto B349;
      361: goto B361;
      363: goto B363;
      369: goto B369;
      393: goto B393;
      397: goto B397;
      414: goto B414;
      419: goto B419;
      426: goto B426;
      427: goto B427;
      436: goto B436;
      443: goto B443;
      449: goto B449;
      458: goto B458;
      466: goto B466;
      467: goto B467;
      470: goto B470;
      474: goto B474;
    else D.Trap('invalid continuation') end;
  B246:
    D.Reserve(2);
    v1 := D.Words[D.Global(18)];
    v2 := Ord(v1 = 30);
    if v2=0 then begin D.Step(363); goto B363 end else begin D.Step(255); goto B255 end;
  B255:
    v1 := D.Words[D.Global(4)];
    if v1=0 then begin D.Step(328); goto B328 end else begin D.Step(258); goto B258 end;
  B258:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(8)];
    if (v2<0) or (v2>255) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    D.Words[D.Check(D.Frame^+4)] := 0;
    v3 := D.Words[D.Global(3)];
    v4 := LongInt(Int64(v3) - (1));
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := Ord(v4 >= 0);
    if v5=0 then begin D.Step(326); goto B326 end else begin D.Step(276); goto B276 end;
  B276:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>7) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*43);
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Global(6)];
    v6 := Ord(v4 = v5);
    if v6=0 then begin D.Step(317); goto B317 end else begin D.Step(288); goto B288 end;
  B288:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>7) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*43);
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Global(7)];
    v6 := Ord(v4 = v5);
    if v6=0 then begin D.Step(317); goto B317 end else begin D.Step(300); goto B300 end;
  B300:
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
    PC := 317;
    D.Invoke(D.Target(5),3);
    Exit;
  B317:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(276); goto B276 end else begin D.Step(326); goto B326 end;
  B326:
    D.Words[D.Global(4)] := 0;
    begin D.Step(328); goto B328 end;
  B328:
    v1 := D.Words[D.Global(16)];
    if v1=0 then begin D.Step(337); goto B337 end else begin D.Step(332); goto B332 end;
  B332:
    v1 := D.Global(7);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(340); goto B340 end;
  B337:
    v1 := D.Global(6);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(340); goto B340 end;
  B340:
    v1 := -(1);
    D.Words[D.Global(8)] := v1;
    v2 := D.Words[D.Global(6)];
    v3 := v2 and (15);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(363); goto B363 end else begin D.Step(349); goto B349 end;
  B349:
    v1 := D.Pool()+18;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(6)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 361;
    D.Invoke(D.Target(2),12);
    Exit;
  B361:
    D.Release(1);
    begin D.Step(363); goto B363 end;
  B363:
    D.Words[D.Global(18)] := 0;
    v1 := D.Words[D.Global(15)];
    if v1=0 then begin D.Step(393); goto B393 end else begin D.Step(369); goto B369 end;
  B369:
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
    begin D.Step(470); goto B470 end;
  B393:
    v1 := D.Words[D.Global(16)];
    if v1=0 then begin D.Step(458); goto B458 end else begin D.Step(397); goto B397 end;
  B397:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Global(14)];
    if (v2<0) or (v2>1000) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    D.Words[D.Global(18)] := v3;
    v4 := D.Global(14);
    Inc(D.Words[D.Check(v4)],1);
    v5 := D.Words[D.Global(18)];
    v6 := Ord(v5=0);
    if v6=0 then begin D.Step(419); goto B419 end else begin D.Step(414); goto B414 end;
  B414:
    D.Words[D.Global(16)] := 0;
    D.Words[D.Global(7)] := 0;
    begin D.Step(419); goto B419 end;
  B419:
    v1 := D.Words[D.Global(18)];
    v2 := Ord(v1 = 33);
    if v2=0 then begin D.Step(470); goto B470 end else begin D.Step(426); goto B426 end;
  B426:
    PC := 427;
    D.Enter(5,D.Frame^);
    Exit;
  B427:
    D.Words[D.Global(12)] := 0;
    v1 := D.Words[D.Global(18)];
    v2 := Ord(v1 >= 48);
    if v2=0 then begin D.Step(449); goto B449 end else begin D.Step(436); goto B436 end;
  B436:
    v1 := D.Words[D.Global(18)];
    v2 := Ord(v1 <= 57);
    if v2=0 then begin D.Step(449); goto B449 end else begin D.Step(443); goto B443 end;
  B443:
    v1 := D.Words[D.Global(18)];
    v2 := LongInt(Int64(v1) - (48));
    D.Words[D.Global(12)] := v2;
    begin D.Step(449); goto B449 end;
  B449:
    D.Words[D.Global(18)] := 0;
    D.Words[D.Global(13)] := 0;
    D.Words[D.Global(15)] := 1;
    begin D.Step(470); goto B470 end;
  B458:
    v1 := D.Words[D.Global(17)];
    v2 := D.Global(18);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 466;
    D.Invoke(D.Target(2),6);
    Exit;
  B466:
    PC := 467;
    D.Enter(4,D.Frame^);
    Exit;
  B467:
    v1 := D.Argument();
    v2 := Ord(v1 < 0);
    begin D.Step(470); goto B470 end;
  B470:
    v1 := D.Words[D.Global(18)];
    if v1=0 then begin D.Step(363); goto B363 end else begin D.Step(474); goto B474 end;
  B474:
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
  label B486, B492, B499, B500, B502, B515, B518, B523, B524, B528, B533, B536, B543, B556, B558, B578, B580, B584, B589, B593, B600, B601, B603, B610, B615, B622, B629, B647, B649, B662, B669, B670, B672, B683, B702, B710, B712, B713, B720, B725, B727, B734, B739, B741, B748, B755, B762, B767, B769, B774, B776, B781, B786, B797, B798, B805, B810, B812, B819, B824, B826, B833, B840, B847, B854, B861, B868, B875, B882, B889, B894, B896, B903, B908, B911, B919, B926, B933, B939, B952, B959, B964, B967, B968, B975, B976, B979, B984, B985;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      486: goto B486;
      492: goto B492;
      499: goto B499;
      500: goto B500;
      502: goto B502;
      515: goto B515;
      518: goto B518;
      523: goto B523;
      524: goto B524;
      528: goto B528;
      533: goto B533;
      536: goto B536;
      543: goto B543;
      556: goto B556;
      558: goto B558;
      578: goto B578;
      580: goto B580;
      584: goto B584;
      589: goto B589;
      593: goto B593;
      600: goto B600;
      601: goto B601;
      603: goto B603;
      610: goto B610;
      615: goto B615;
      622: goto B622;
      629: goto B629;
      647: goto B647;
      649: goto B649;
      662: goto B662;
      669: goto B669;
      670: goto B670;
      672: goto B672;
      683: goto B683;
      702: goto B702;
      710: goto B710;
      712: goto B712;
      713: goto B713;
      720: goto B720;
      725: goto B725;
      727: goto B727;
      734: goto B734;
      739: goto B739;
      741: goto B741;
      748: goto B748;
      755: goto B755;
      762: goto B762;
      767: goto B767;
      769: goto B769;
      774: goto B774;
      776: goto B776;
      781: goto B781;
      786: goto B786;
      797: goto B797;
      798: goto B798;
      805: goto B805;
      810: goto B810;
      812: goto B812;
      819: goto B819;
      824: goto B824;
      826: goto B826;
      833: goto B833;
      840: goto B840;
      847: goto B847;
      854: goto B854;
      861: goto B861;
      868: goto B868;
      875: goto B875;
      882: goto B882;
      889: goto B889;
      894: goto B894;
      896: goto B896;
      903: goto B903;
      908: goto B908;
      911: goto B911;
      919: goto B919;
      926: goto B926;
      933: goto B933;
      939: goto B939;
      952: goto B952;
      959: goto B959;
      964: goto B964;
      967: goto B967;
      968: goto B968;
      975: goto B975;
      976: goto B976;
      979: goto B979;
      984: goto B984;
      985: goto B985;
    else D.Trap('invalid continuation') end;
  B486:
    D.Reserve(5);
    v1 := D.Pool()+32;
    D.Words[D.Check(D.Frame^+7)] := v1;
    begin D.Step(492); goto B492 end;
  B492:
    v1 := D.Words[D.Global(18)];
    v2 := Ord(v1 = 32);
    if v2=0 then begin D.Step(502); goto B502 end else begin D.Step(499); goto B499 end;
  B499:
    PC := 500;
    D.Enter(5,D.Frame^);
    Exit;
  B500:
    begin D.Step(492); goto B492 end;
  B502:
    v1 := D.Words[D.Global(8)];
    D.Words[D.Global(9)] := v1;
    v2 := D.Words[D.Global(18)];
    v3 := LongInt(Int64(v2) - (34));
    v4 := Ord((v3>=0) and (v3<=27));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(712); goto B712 end else begin D.Step(515); goto B515 end;
  B515:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B518:
    v1 := D.Words[D.Global(18)];
    D.Words[D.Global(19)] := v1;
    PC := 523;
    D.Enter(5,D.Frame^);
    Exit;
  B523:
    D.ReturnFrame();
    Exit;
  B524:
    v1 := D.Words[D.Global(16)];
    if v1=0 then begin D.Step(533); goto B533 end else begin D.Step(528); goto B528 end;
  B528:
    v1 := D.Pool()+20;
    D.ResultWord(v1);
    D.ResultWord(14);
    PC := 533;
    D.Enter(2,D.Frame^);
    Exit;
  B533:
    D.Words[D.Check(D.Frame^+5)] := 0;
    PC := 536;
    D.Enter(5,D.Frame^);
    Exit;
  B536:
    v1 := D.Words[D.Global(18)];
    v2 := Ord(v1 <> 34);
    if v2=0 then begin D.Step(558); goto B558 end else begin D.Step(543); goto B543 end;
  B543:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>1000) then D.Trap('range');
    v3 := D.Words[D.Global(18)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v3);
    v4 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v4)],1);
    PC := 556;
    D.Enter(5,D.Frame^);
    Exit;
  B556:
    begin D.Step(536); goto B536 end;
  B558:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>1000) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(30);
    v3 := D.Words[D.Global(10)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v4) + (1));
    if (v5<0) or (v5>1000) then D.Trap('range');
    D.Bytes[D.ByteIndex(v3,v5)] := Byte(0);
    PC := 578;
    D.Enter(5,D.Frame^);
    Exit;
  B578:
    begin D.Step(492); goto B492 end;
  B580:
    v1 := D.Words[D.Global(16)];
    if v1=0 then begin D.Step(589); goto B589 end else begin D.Step(584); goto B584 end;
  B584:
    v1 := D.Pool()+24;
    D.ResultWord(v1);
    D.ResultWord(14);
    PC := 589;
    D.Enter(2,D.Frame^);
    Exit;
  B589:
    v1 := -(1);
    D.Words[D.Global(12)] := v1;
    PC := 593;
    D.Enter(5,D.Frame^);
    Exit;
  B593:
    v1 := D.Words[D.Global(18)];
    v2 := Ord(v1 = 32);
    if v2=0 then begin D.Step(603); goto B603 end else begin D.Step(600); goto B600 end;
  B600:
    PC := 601;
    D.Enter(5,D.Frame^);
    Exit;
  B601:
    begin D.Step(593); goto B593 end;
  B603:
    v1 := D.Words[D.Global(18)];
    v2 := Ord(v1 <> 35);
    if v2=0 then begin D.Step(672); goto B672 end else begin D.Step(610); goto B610 end;
  B610:
    v1 := D.Global(12);
    Inc(D.Words[D.Check(v1)],1);
    D.Words[D.Check(D.Frame^+5)] := 0;
    begin D.Step(615); goto B615 end;
  B615:
    v1 := D.Words[D.Global(18)];
    v2 := Ord(v1 <> 32);
    if v2=0 then begin D.Step(649); goto B649 end else begin D.Step(622); goto B622 end;
  B622:
    v1 := D.Words[D.Global(18)];
    v2 := Ord(v1 <> 35);
    if v2=0 then begin D.Step(649); goto B649 end else begin D.Step(629); goto B629 end;
  B629:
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
    PC := 647;
    D.Enter(5,D.Frame^);
    Exit;
  B647:
    begin D.Step(615); goto B615 end;
  B649:
    v1 := D.Words[D.Global(11)];
    v2 := D.Words[D.Global(12)];
    if (v2<0) or (v2>9) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*21);
    v4 := D.Words[D.Check(D.Frame^+5)];
    if (v4<0) or (v4>80) then D.Trap('range');
    D.Bytes[D.ByteIndex(v3,v4)] := Byte(0);
    begin D.Step(662); goto B662 end;
  B662:
    v1 := D.Words[D.Global(18)];
    v2 := Ord(v1 = 32);
    if v2=0 then begin D.Step(603); goto B603 end else begin D.Step(669); goto B669 end;
  B669:
    PC := 670;
    D.Enter(5,D.Frame^);
    Exit;
  B670:
    begin D.Step(662); goto B662 end;
  B672:
    v1 := D.Words[D.Global(12)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    D.Words[D.Check(D.Frame^+8)] := 9;
    v3 := Ord(v2 <= 9);
    if v3=0 then begin D.Step(702); goto B702 end else begin D.Step(683); goto B683 end;
  B683:
    v1 := D.Words[D.Global(11)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>9) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*21);
    D.Bytes[D.ByteIndex(v3,0)] := Byte(0);
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := Ord(v5 > v6);
    if v7=0 then begin D.Step(683); goto B683 end else begin D.Step(702); goto B702 end;
  B702:
    D.Words[D.Global(12)] := 9;
    D.Words[D.Global(14)] := 0;
    D.Words[D.Global(16)] := 1;
    PC := 710;
    D.Enter(5,D.Frame^);
    Exit;
  B710:
    begin D.Step(492); goto B492 end;
  B712:
    v1 := D.Argument();
    begin D.Step(713); goto B713 end;
  B713:
    v1 := D.Words[D.Global(18)];
    v2 := Ord(v1 >= 65);
    if v2=0 then begin D.ResultWord(0); begin D.Step(725); goto B725 end end else begin D.Step(720); goto B720 end;
  B720:
    v1 := D.Words[D.Global(18)];
    v2 := Ord(v1 <= 90);
    D.ResultWord(v2);
    begin D.Step(725); goto B725 end;
  B725:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(774); goto B774 end end else begin D.Step(727); goto B727 end;
  B727:
    v1 := D.Words[D.Global(18)];
    v2 := Ord(v1 >= 97);
    if v2=0 then begin D.ResultWord(0); begin D.Step(739); goto B739 end end else begin D.Step(734); goto B734 end;
  B734:
    v1 := D.Words[D.Global(18)];
    v2 := Ord(v1 <= 122);
    D.ResultWord(v2);
    begin D.Step(739); goto B739 end;
  B739:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(774); goto B774 end end else begin D.Step(741); goto B741 end;
  B741:
    v1 := D.Words[D.Global(18)];
    v2 := Ord(v1 = 94);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(774); goto B774 end end else begin D.Step(748); goto B748 end;
  B748:
    v1 := D.Words[D.Global(18)];
    v2 := Ord(v1 = 95);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(774); goto B774 end end else begin D.Step(755); goto B755 end;
  B755:
    v1 := D.Words[D.Global(18)];
    v2 := Ord(v1 >= 128);
    if v2=0 then begin D.ResultWord(0); begin D.Step(767); goto B767 end end else begin D.Step(762); goto B762 end;
  B762:
    v1 := D.Words[D.Global(18)];
    v2 := Ord(v1 <= 254);
    D.ResultWord(v2);
    begin D.Step(767); goto B767 end;
  B767:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(774); goto B774 end end else begin D.Step(769); goto B769 end;
  B769:
    v1 := D.Words[D.Global(18)];
    v2 := Ord(v1 = 46);
    D.ResultWord(v2);
    begin D.Step(774); goto B774 end;
  B774:
    v1 := D.Argument();
    if v1=0 then begin D.Step(919); goto B919 end else begin D.Step(776); goto B776 end;
  B776:
    D.Words[D.Global(19)] := 1;
    D.Words[D.Check(D.Frame^+5)] := 0;
    begin D.Step(781); goto B781 end;
  B781:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 < 15);
    if v2=0 then begin D.Step(797); goto B797 end else begin D.Step(786); goto B786 end;
  B786:
    v1 := D.Words[D.Global(20)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := D.Words[D.Global(18)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v3);
    v4 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v4)],1);
    begin D.Step(797); goto B797 end;
  B797:
    PC := 798;
    D.Enter(5,D.Frame^);
    Exit;
  B798:
    v1 := D.Words[D.Global(18)];
    v2 := Ord(v1 >= 65);
    if v2=0 then begin D.ResultWord(0); begin D.Step(810); goto B810 end end else begin D.Step(805); goto B805 end;
  B805:
    v1 := D.Words[D.Global(18)];
    v2 := Ord(v1 <= 90);
    D.ResultWord(v2);
    begin D.Step(810); goto B810 end;
  B810:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(908); goto B908 end end else begin D.Step(812); goto B812 end;
  B812:
    v1 := D.Words[D.Global(18)];
    v2 := Ord(v1 >= 97);
    if v2=0 then begin D.ResultWord(0); begin D.Step(824); goto B824 end end else begin D.Step(819); goto B819 end;
  B819:
    v1 := D.Words[D.Global(18)];
    v2 := Ord(v1 <= 122);
    D.ResultWord(v2);
    begin D.Step(824); goto B824 end;
  B824:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(908); goto B908 end end else begin D.Step(826); goto B826 end;
  B826:
    v1 := D.Words[D.Global(18)];
    v2 := Ord(v1 = 43);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(908); goto B908 end end else begin D.Step(833); goto B833 end;
  B833:
    v1 := D.Words[D.Global(18)];
    v2 := Ord(v1 = 41);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(908); goto B908 end end else begin D.Step(840); goto B840 end;
  B840:
    v1 := D.Words[D.Global(18)];
    v2 := Ord(v1 = 46);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(908); goto B908 end end else begin D.Step(847); goto B847 end;
  B847:
    v1 := D.Words[D.Global(18)];
    v2 := Ord(v1 = 95);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(908); goto B908 end end else begin D.Step(854); goto B854 end;
  B854:
    v1 := D.Words[D.Global(18)];
    v2 := Ord(v1 = 94);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(908); goto B908 end end else begin D.Step(861); goto B861 end;
  B861:
    v1 := D.Words[D.Global(18)];
    v2 := Ord(v1 = 47);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(908); goto B908 end end else begin D.Step(868); goto B868 end;
  B868:
    v1 := D.Words[D.Global(18)];
    v2 := Ord(v1 = 95);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(908); goto B908 end end else begin D.Step(875); goto B875 end;
  B875:
    v1 := D.Words[D.Global(18)];
    v2 := Ord(v1 = 40);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(908); goto B908 end end else begin D.Step(882); goto B882 end;
  B882:
    v1 := D.Words[D.Global(18)];
    v2 := Ord(v1 >= 48);
    if v2=0 then begin D.ResultWord(0); begin D.Step(894); goto B894 end end else begin D.Step(889); goto B889 end;
  B889:
    v1 := D.Words[D.Global(18)];
    v2 := Ord(v1 <= 57);
    D.ResultWord(v2);
    begin D.Step(894); goto B894 end;
  B894:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(908); goto B908 end end else begin D.Step(896); goto B896 end;
  B896:
    v1 := D.Words[D.Global(18)];
    v2 := Ord(v1 >= 128);
    if v2=0 then begin D.ResultWord(0); begin D.Step(908); goto B908 end end else begin D.Step(903); goto B903 end;
  B903:
    v1 := D.Words[D.Global(18)];
    v2 := Ord(v1 <= 254);
    D.ResultWord(v2);
    begin D.Step(908); goto B908 end;
  B908:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(781); goto B781 end else begin D.Step(911); goto B911 end;
  B911:
    v1 := D.Words[D.Global(20)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>15) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    D.ReturnFrame();
    Exit;
  B919:
    v1 := D.Words[D.Global(18)];
    v2 := Ord(v1 >= 48);
    if v2=0 then begin D.Step(968); goto B968 end else begin D.Step(926); goto B926 end;
  B926:
    v1 := D.Words[D.Global(18)];
    v2 := Ord(v1 <= 57);
    if v2=0 then begin D.Step(968); goto B968 end else begin D.Step(933); goto B933 end;
  B933:
    D.Words[D.Global(19)] := 2;
    D.Words[D.Global(21)] := 0;
    begin D.Step(939); goto B939 end;
  B939:
    v1 := D.Words[D.Global(21)];
    v2 := LongInt(Int64(v1) * (10));
    v3 := D.Words[D.Global(18)];
    v4 := LongInt(Int64(v3) - (48));
    v5 := LongInt(Int64(v2) + (v4));
    D.Words[D.Global(21)] := v5;
    PC := 952;
    D.Enter(5,D.Frame^);
    Exit;
  B952:
    v1 := D.Words[D.Global(18)];
    v2 := Ord(v1 >= 48);
    if v2=0 then begin D.ResultWord(0); begin D.Step(964); goto B964 end end else begin D.Step(959); goto B959 end;
  B959:
    v1 := D.Words[D.Global(18)];
    v2 := Ord(v1 <= 57);
    D.ResultWord(v2);
    begin D.Step(964); goto B964 end;
  B964:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(939); goto B939 end else begin D.Step(967); goto B967 end;
  B967:
    D.ReturnFrame();
    Exit;
  B968:
    v1 := D.Words[D.Global(18)];
    v2 := Ord(v1 = 30);
    if v2=0 then begin D.Step(979); goto B979 end else begin D.Step(975); goto B975 end;
  B975:
    PC := 976;
    D.Enter(5,D.Frame^);
    Exit;
  B976:
    begin D.Step(492); goto B492 end;
  B979:
    v1 := D.Pool()+28;
    D.ResultWord(v1);
    D.ResultWord(13);
    PC := 984;
    D.Enter(2,D.Frame^);
    Exit;
  B984:
    PC := 985;
    D.Enter(5,D.Frame^);
    Exit;
  B985:
    begin D.Step(492); goto B492 end;
  end;
  procedure Routine7;
  label B988, B1001, B1007, B1020, B1024, B1027;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      988: goto B988;
      1001: goto B1001;
      1007: goto B1007;
      1020: goto B1020;
      1024: goto B1024;
      1027: goto B1027;
    else D.Trap('invalid continuation') end;
  B988:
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
    if v8=0 then begin D.Step(1027); goto B1027 end else begin D.Step(1001); goto B1001 end;
  B1001:
    v1 := D.Words[D.Global(23)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1024); goto B1024 end else begin D.Step(1007); goto B1007 end;
  B1007:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := D.Pool()+60;
    D.ResultWord(v1);
    D.ResultWord(80);
    D.ResultWord(v2);
    D.ResultWord(29);
    PC := 1020;
    D.Invoke(D.Target(5),3);
    Exit;
  B1020:
    D.ResultWord(6);
    PC := 1024;
    D.Invoke(D.Target(3),4);
    Exit;
  B1024:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(23)] := v1;
    begin D.Step(1027); goto B1027 end;
  B1027:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B1028, B1050, B1056, B1059, B1063, B1078, B1087, B1095, B1100;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      1028: goto B1028;
      1050: goto B1050;
      1056: goto B1056;
      1059: goto B1059;
      1063: goto B1063;
      1078: goto B1078;
      1087: goto B1087;
      1095: goto B1095;
      1100: goto B1100;
    else D.Trap('invalid continuation') end;
  B1028:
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
    PC := 1050;
    D.Invoke(D.Target(1),5);
    Exit;
  B1050:
    v1 := D.Words[D.Global(23)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1059); goto B1059 end else begin D.Step(1056); goto B1056 end;
  B1056:
    v1 := D.Words[D.Global(23)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B1059:
    D.ResultWord(0);
    PC := 1063;
    D.Invoke(D.Target(1),10);
    Exit;
  B1063:
    v1 := D.Argument();
    D.Words[D.Global(23)] := v1;
    v2 := LongInt(Int64(v1) + (11));
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ForwardWords(v2,v3,4);
    v4 := D.Global(26);
    v5 := D.Words[D.Global(23)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1078;
    D.Invoke(D.Target(1),3);
    Exit;
  B1078:
    v1 := D.Words[D.Global(30)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Global(23)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1087;
    D.Invoke(D.Target(1),3);
    Exit;
  B1087:
    v1 := D.Pool()+68;
    D.ResultWord(v1);
    D.ResultWord(26);
    PC := 1095;
    D.Invoke(D.Target(2),15);
    Exit;
  B1095:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(15);
    PC := 1100;
    D.Invoke(D.Target(2),16);
    Exit;
  B1100:
    D.Words[D.Global(31)] := 0;
    v1 := D.Words[D.Global(23)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B1106, B1133, B1139, B1142, B1149, B1154, B1164, B1167, B1171, B1175, B1180, B1184, B1192, B1202, B1205, B1207, B1212, B1218, B1225, B1234;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      1106: goto B1106;
      1133: goto B1133;
      1139: goto B1139;
      1142: goto B1142;
      1149: goto B1149;
      1154: goto B1154;
      1164: goto B1164;
      1167: goto B1167;
      1171: goto B1171;
      1175: goto B1175;
      1180: goto B1180;
      1184: goto B1184;
      1192: goto B1192;
      1202: goto B1202;
      1205: goto B1205;
      1207: goto B1207;
      1212: goto B1212;
      1218: goto B1218;
      1225: goto B1225;
      1234: goto B1234;
    else D.Trap('invalid continuation') end;
  B1106:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := 3+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+4)] := v4;
    D.CopyWords(v4,v2,v3);
    v5 := D.Reserve(11);
    D.Words[D.Check(D.Frame^+5)] := v5;
    v6 := D.Words[D.Global(22)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.ForwardWords(v6,v7,4);
    D.Words[D.Global(23)] := 2147483520;
    v8 := D.Global(28);
    v9 := D.Token(0,7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(0);
    PC := 1133;
    D.Invoke(D.Target(1),5);
    Exit;
  B1133:
    v1 := D.Words[D.Global(23)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1142); goto B1142 end else begin D.Step(1139); goto B1139 end;
  B1139:
    v1 := D.Words[D.Global(23)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B1142:
    v1 := D.Pool()+75;
    D.ResultWord(v1);
    D.ResultWord(10);
    PC := 1149;
    D.Invoke(D.Target(2),15);
    Exit;
  B1149:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(15);
    PC := 1154;
    D.Invoke(D.Target(2),15);
    Exit;
  B1154:
    v1 := D.Pool()+78;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(38);
    D.ResultWord(v2);
    D.ResultWord(15);
    PC := 1164;
    D.Invoke(D.Target(2),35);
    Exit;
  B1164:
    PC := 1167;
    D.Invoke(D.Target(2),14);
    Exit;
  B1167:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 1171;
    D.Invoke(D.Target(3),1);
    Exit;
  B1171:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    if v1=0 then begin D.Step(1207); goto B1207 end else begin D.Step(1175); goto B1175 end;
  B1175:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <> 4);
    if v2=0 then begin D.Step(1184); goto B1184 end else begin D.Step(1180); goto B1180 end;
  B1180:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 1184;
    D.Invoke(D.Target(3),4);
    Exit;
  B1184:
    v1 := D.ExternalWord(D.Target(3),2);
    D.ResultWord(v1);
    D.ResultWord(80);
    PC := 1192;
    D.Invoke(D.Target(2),16);
    Exit;
  B1192:
    v1 := D.Pool()+88;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(17);
    D.ResultWord(v2);
    D.ResultWord(15);
    PC := 1202;
    D.Invoke(D.Target(2),35);
    Exit;
  B1202:
    PC := 1205;
    D.Invoke(D.Target(2),14);
    Exit;
  B1205:
    begin D.Step(1167); goto B1167 end;
  B1207:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(15);
    PC := 1212;
    D.Invoke(D.Target(6),1);
    Exit;
  B1212:
    v1 := D.Argument();
    D.Words[D.Global(23)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    PC := 1218;
    D.Invoke(D.Target(3),2);
    Exit;
  B1218:
    v1 := D.Global(28);
    v2 := D.Words[D.Global(23)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1225;
    D.Invoke(D.Target(1),3);
    Exit;
  B1225:
    v1 := D.Words[D.Global(30)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Global(23)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1234;
    D.Invoke(D.Target(1),3);
    Exit;
  B1234:
    v1 := D.Words[D.Global(23)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B1237, B1254, B1260, B1264, B1283, B1291, B1295, B1306;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      1237: goto B1237;
      1254: goto B1254;
      1260: goto B1260;
      1264: goto B1264;
      1283: goto B1283;
      1291: goto B1291;
      1295: goto B1295;
      1306: goto B1306;
    else D.Trap('invalid continuation') end;
  B1237:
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
    PC := 1254;
    D.Invoke(D.Target(1),7);
    Exit;
  B1254:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(1306); goto B1306 end else begin D.Step(1260); goto B1260 end;
  B1260:
    D.ResultWord(1);
    PC := 1264;
    D.Invoke(D.Target(1),10);
    Exit;
  B1264:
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
    PC := 1283;
    D.Invoke(D.Target(1),6);
    Exit;
  B1283:
    v1 := D.Words[D.Global(30)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1291;
    D.Invoke(D.Target(1),3);
    Exit;
  B1291:
    v1 := D.Pool()+93;
    D.ResultWord(v1);
    PC := 1295;
    D.Enter(8,D.Frame^);
    Exit;
  B1295:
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
    PC := 1306;
    D.Invoke(D.Target(1),3);
    Exit;
  B1306:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B1307, B1340, B1348, B1354, B1361, B1363, B1365, B1370, B1372, B1375, B1377, B1382, B1387, B1390, B1392, B1396, B1415, B1424, B1437, B1447, B1455, B1460;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      1307: goto B1307;
      1340: goto B1340;
      1348: goto B1348;
      1354: goto B1354;
      1361: goto B1361;
      1363: goto B1363;
      1365: goto B1365;
      1370: goto B1370;
      1372: goto B1372;
      1375: goto B1375;
      1377: goto B1377;
      1382: goto B1382;
      1387: goto B1387;
      1390: goto B1390;
      1392: goto B1392;
      1396: goto B1396;
      1415: goto B1415;
      1424: goto B1424;
      1437: goto B1437;
      1447: goto B1447;
      1455: goto B1455;
      1460: goto B1460;
    else D.Trap('invalid continuation') end;
  B1307:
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
    PC := 1340;
    D.Invoke(D.Target(1),5);
    Exit;
  B1340:
    v1 := D.Words[D.Global(23)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1365); goto B1365 end else begin D.Step(1348); goto B1348 end;
  B1348:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    v3 := Ord(v2=0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(1361); goto B1361 end end else begin D.Step(1354); goto B1354 end;
  B1354:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := LongInt(Int64(v2) + (11));
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.CompareText(v3,v4,v5,v6);
    v7 := Ord(v5 = v6);
    D.ResultWord(v7);
    begin D.Step(1361); goto B1361 end;
  B1361:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1365); goto B1365 end else begin D.Step(1363); goto B1363 end;
  B1363:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B1365:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    if v2=0 then begin D.Step(1375); goto B1375 end else begin D.Step(1370); goto B1370 end;
  B1370:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1372;
    D.Enter(9,D.Frame^);
    Exit;
  B1372:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin D.Step(1377); goto B1377 end;
  B1375:
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    begin D.Step(1377); goto B1377 end;
  B1377:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1392); goto B1392 end else begin D.Step(1382); goto B1382 end;
  B1382:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1390); goto B1390 end else begin D.Step(1387); goto B1387 end;
  B1387:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    begin D.Step(1390); goto B1390 end;
  B1390:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B1392:
    D.ResultWord(3);
    PC := 1396;
    D.Invoke(D.Target(1),10);
    Exit;
  B1396:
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
    PC := 1415;
    D.Invoke(D.Target(1),3);
    Exit;
  B1415:
    v1 := D.Words[D.Global(30)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Global(23)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1424;
    D.Invoke(D.Target(1),3);
    Exit;
  B1424:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Global(32)] := v1;
    v2 := D.Words[D.Global(23)];
    D.Words[D.Global(33)] := v2;
    v3 := D.Words[D.Global(32)];
    v4 := Ord(v3 <> 2147483520);
    if v4=0 then begin D.Step(1447); goto B1447 end else begin D.Step(1437); goto B1437 end;
  B1437:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (3));
    v3 := D.Token(0,10);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 1447;
    D.Invoke(D.Target(1),5);
    Exit;
  B1447:
    v1 := D.Pool()+96;
    D.ResultWord(v1);
    D.ResultWord(24);
    PC := 1455;
    D.Invoke(D.Target(2),15);
    Exit;
  B1455:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(15);
    PC := 1460;
    D.Invoke(D.Target(2),16);
    Exit;
  B1460:
    D.Words[D.Global(31)] := 0;
    v1 := D.Words[D.Global(33)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B1466, B1480, B1481, B1488, B1494, B1498, B1513, B1521, B1529, B1534, B1535, B1542, B1549, B1557, B1560, B1568, B1571, B1594;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      1466: goto B1466;
      1480: goto B1480;
      1481: goto B1481;
      1488: goto B1488;
      1494: goto B1494;
      1498: goto B1498;
      1513: goto B1513;
      1521: goto B1521;
      1529: goto B1529;
      1534: goto B1534;
      1535: goto B1535;
      1542: goto B1542;
      1549: goto B1549;
      1557: goto B1557;
      1560: goto B1560;
      1568: goto B1568;
      1571: goto B1571;
      1594: goto B1594;
    else D.Trap('invalid continuation') end;
  B1466:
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
    if v5=0 then begin D.Step(1481); goto B1481 end else begin D.Step(1480); goto B1480 end;
  B1480:
    D.ReturnFrame();
    Exit;
  B1481:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1488;
    D.Invoke(D.Target(1),7);
    Exit;
  B1488:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(1521); goto B1521 end else begin D.Step(1494); goto B1494 end;
  B1494:
    D.ResultWord(1);
    PC := 1498;
    D.Invoke(D.Target(1),10);
    Exit;
  B1498:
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
    PC := 1513;
    D.Invoke(D.Target(1),6);
    Exit;
  B1513:
    v1 := D.Words[D.Global(30)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1521;
    D.Invoke(D.Target(1),3);
    Exit;
  B1521:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(1542); goto B1542 end else begin D.Step(1529); goto B1529 end;
  B1529:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(1535); goto B1535 end else begin D.Step(1534); goto B1534 end;
  B1534:
    D.ReturnFrame();
    Exit;
  B1535:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1542;
    D.Invoke(D.Target(1),4);
    Exit;
  B1542:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1549;
    D.Invoke(D.Target(1),3);
    Exit;
  B1549:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Words[D.Global(31)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(1571); goto B1571 end else begin D.Step(1557); goto B1557 end;
  B1557:
    PC := 1560;
    D.Invoke(D.Target(2),14);
    Exit;
  B1560:
    v1 := D.Pool()+103;
    D.ResultWord(v1);
    D.ResultWord(32);
    PC := 1568;
    D.Invoke(D.Target(2),16);
    Exit;
  B1568:
    D.Words[D.Global(31)] := 1;
    begin D.Step(1571); goto B1571 end;
  B1571:
    v1 := D.Pool()+112;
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
    PC := 1594;
    D.Invoke(D.Target(2),12);
    Exit;
  B1594:
    D.Release(3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B1597, B1618, B1624, B1625, B1626, B1632, B1650, B1657, B1664, B1669, B1671, B1678, B1679, B1685, B1691, B1693, B1698, B1699, B1701, B1708, B1709, B1715, B1721, B1723, B1734, B1735, B1741, B1747, B1749, B1760, B1761, B1767, B1773, B1775, B1778, B1779, B1781, B1788, B1789, B1795, B1800, B1802, B1805, B1806, B1808, B1812, B1815, B1821, B1824, B1829, B1832, B1838, B1841, B1846, B1849, B1856, B1863, B1864, B1870, B1876, B1877, B1883, B1884, B1888, B1895, B1900, B1906, B1907, B1909, B1910, B1916, B1922, B1928, B1933, B1934, B1938, B1940, B1946, B1951, B1953, B1959, B1961, B1962;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1597: goto B1597;
      1618: goto B1618;
      1624: goto B1624;
      1625: goto B1625;
      1626: goto B1626;
      1632: goto B1632;
      1650: goto B1650;
      1657: goto B1657;
      1664: goto B1664;
      1669: goto B1669;
      1671: goto B1671;
      1678: goto B1678;
      1679: goto B1679;
      1685: goto B1685;
      1691: goto B1691;
      1693: goto B1693;
      1698: goto B1698;
      1699: goto B1699;
      1701: goto B1701;
      1708: goto B1708;
      1709: goto B1709;
      1715: goto B1715;
      1721: goto B1721;
      1723: goto B1723;
      1734: goto B1734;
      1735: goto B1735;
      1741: goto B1741;
      1747: goto B1747;
      1749: goto B1749;
      1760: goto B1760;
      1761: goto B1761;
      1767: goto B1767;
      1773: goto B1773;
      1775: goto B1775;
      1778: goto B1778;
      1779: goto B1779;
      1781: goto B1781;
      1788: goto B1788;
      1789: goto B1789;
      1795: goto B1795;
      1800: goto B1800;
      1802: goto B1802;
      1805: goto B1805;
      1806: goto B1806;
      1808: goto B1808;
      1812: goto B1812;
      1815: goto B1815;
      1821: goto B1821;
      1824: goto B1824;
      1829: goto B1829;
      1832: goto B1832;
      1838: goto B1838;
      1841: goto B1841;
      1846: goto B1846;
      1849: goto B1849;
      1856: goto B1856;
      1863: goto B1863;
      1864: goto B1864;
      1870: goto B1870;
      1876: goto B1876;
      1877: goto B1877;
      1883: goto B1883;
      1884: goto B1884;
      1888: goto B1888;
      1895: goto B1895;
      1900: goto B1900;
      1906: goto B1906;
      1907: goto B1907;
      1909: goto B1909;
      1910: goto B1910;
      1916: goto B1916;
      1922: goto B1922;
      1928: goto B1928;
      1933: goto B1933;
      1934: goto B1934;
      1938: goto B1938;
      1940: goto B1940;
      1946: goto B1946;
      1951: goto B1951;
      1953: goto B1953;
      1959: goto B1959;
      1961: goto B1961;
      1962: goto B1962;
    else D.Trap('invalid continuation') end;
  B1597:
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
    if v5=0 then begin D.Step(1626); goto B1626 end else begin D.Step(1618); goto B1618 end;
  B1618:
    v1 := D.Pool()+116;
    D.ResultWord(v1);
    D.ResultWord(18);
    PC := 1624;
    D.Enter(2,D.Frame^);
    Exit;
  B1624:
    PC := 1625;
    D.Enter(6,D.Frame^);
    Exit;
  B1625:
    D.ReturnFrame();
    Exit;
  B1626:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(20)];
    D.ForwardWords(v1,v2,4);
    PC := 1632;
    D.Enter(6,D.Frame^);
    Exit;
  B1632:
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
    begin D.Step(1650); goto B1650 end;
  B1650:
    v1 := D.Words[D.Global(19)];
    v2 := Ord(v1 = 58);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1669); goto B1669 end end else begin D.Step(1657); goto B1657 end;
  B1657:
    v1 := D.Words[D.Global(19)];
    v2 := Ord(v1 = 45);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1669); goto B1669 end end else begin D.Step(1664); goto B1664 end;
  B1664:
    v1 := D.Words[D.Global(19)];
    v2 := Ord(v1 = 61);
    D.ResultWord(v2);
    begin D.Step(1669); goto B1669 end;
  B1669:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1808); goto B1808 end else begin D.Step(1671); goto B1671 end;
  B1671:
    v1 := D.Words[D.Global(19)];
    v2 := Ord(v1 = 45);
    if v2=0 then begin D.Step(1701); goto B1701 end else begin D.Step(1678); goto B1678 end;
  B1678:
    PC := 1679;
    D.Enter(6,D.Frame^);
    Exit;
  B1679:
    v1 := D.Words[D.Global(19)];
    v2 := Ord(v1 <> 1);
    if v2=0 then begin D.Step(1693); goto B1693 end else begin D.Step(1685); goto B1685 end;
  B1685:
    v1 := D.Pool()+121;
    D.ResultWord(v1);
    D.ResultWord(18);
    PC := 1691;
    D.Enter(2,D.Frame^);
    Exit;
  B1691:
    begin D.Step(1698); goto B1698 end;
  B1693:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(20)];
    D.ForwardWords(v1,v2,4);
    begin D.Step(1698); goto B1698 end;
  B1698:
    PC := 1699;
    D.Enter(6,D.Frame^);
    Exit;
  B1699:
    begin D.Step(1650); goto B1650 end;
  B1701:
    v1 := D.Words[D.Global(19)];
    v2 := Ord(v1 = 58);
    if v2=0 then begin D.Step(1781); goto B1781 end else begin D.Step(1708); goto B1708 end;
  B1708:
    PC := 1709;
    D.Enter(6,D.Frame^);
    Exit;
  B1709:
    v1 := D.Words[D.Global(19)];
    v2 := Ord(v1 <> 2);
    if v2=0 then begin D.Step(1723); goto B1723 end else begin D.Step(1715); goto B1715 end;
  B1715:
    v1 := D.Pool()+126;
    D.ResultWord(v1);
    D.ResultWord(21);
    PC := 1721;
    D.Enter(2,D.Frame^);
    Exit;
  B1721:
    begin D.Step(1734); goto B1734 end;
  B1723:
    v1 := D.Words[D.Global(21)];
    v2 := LongInt(Int64(v1) * (960));
    v3 := KronosDivide(v2,25000,kdDiv);
    D.Words[D.Check(D.Frame^+10)] := v3;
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
    v1 := D.Pool()+132;
    D.ResultWord(v1);
    D.ResultWord(21);
    PC := 1747;
    D.Enter(2,D.Frame^);
    Exit;
  B1747:
    begin D.Step(1760); goto B1760 end;
  B1749:
    v1 := D.Words[D.Global(21)];
    v2 := LongInt(Int64(v1) * (960));
    v3 := KronosDivide(v2,25000,kdDiv);
    D.Words[D.Check(D.Frame^+11)] := v3;
    begin D.Step(1760); goto B1760 end;
  B1760:
    PC := 1761;
    D.Enter(6,D.Frame^);
    Exit;
  B1761:
    v1 := D.Words[D.Global(19)];
    v2 := Ord(v1 <> 2);
    if v2=0 then begin D.Step(1775); goto B1775 end else begin D.Step(1767); goto B1767 end;
  B1767:
    v1 := D.Pool()+138;
    D.ResultWord(v1);
    D.ResultWord(17);
    PC := 1773;
    D.Enter(2,D.Frame^);
    Exit;
  B1773:
    begin D.Step(1778); goto B1778 end;
  B1775:
    v1 := D.Words[D.Global(21)];
    D.Words[D.Check(D.Frame^+12)] := v1;
    begin D.Step(1778); goto B1778 end;
  B1778:
    PC := 1779;
    D.Enter(6,D.Frame^);
    Exit;
  B1779:
    begin D.Step(1650); goto B1650 end;
  B1781:
    v1 := D.Words[D.Global(19)];
    v2 := Ord(v1 = 61);
    if v2=0 then begin D.Step(1650); goto B1650 end else begin D.Step(1788); goto B1788 end;
  B1788:
    PC := 1789;
    D.Enter(6,D.Frame^);
    Exit;
  B1789:
    v1 := D.Words[D.Global(19)];
    v2 := Ord(v1 <> 2);
    if v2=0 then begin D.Step(1802); goto B1802 end else begin D.Step(1795); goto B1795 end;
  B1795:
    v1 := D.Pool()+143;
    D.ResultWord(v1);
    D.ResultWord(14);
    PC := 1800;
    D.Enter(2,D.Frame^);
    Exit;
  B1800:
    begin D.Step(1805); goto B1805 end;
  B1802:
    v1 := D.Words[D.Global(21)];
    D.Words[D.Check(D.Frame^+13)] := v1;
    begin D.Step(1805); goto B1805 end;
  B1805:
    PC := 1806;
    D.Enter(6,D.Frame^);
    Exit;
  B1806:
    begin D.Step(1650); goto B1650 end;
  B1808:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1849); goto B1849 end else begin D.Step(1812); goto B1812 end;
  B1812:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1815;
    D.Enter(11,D.Frame^);
    Exit;
  B1815:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(1824); goto B1824 end else begin D.Step(1821); goto B1821 end;
  B1821:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v1)+4)] := v2;
    begin D.Step(1824); goto B1824 end;
  B1824:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(1832); goto B1832 end else begin D.Step(1829); goto B1829 end;
  B1829:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v1)+5)] := v2;
    begin D.Step(1832); goto B1832 end;
  B1832:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := -(1);
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(1841); goto B1841 end else begin D.Step(1838); goto B1838 end;
  B1838:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v1)+6)] := v2;
    begin D.Step(1841); goto B1841 end;
  B1841:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(1849); goto B1849 end else begin D.Step(1846); goto B1846 end;
  B1846:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    D.Words[D.Check(Int64(v1)+10)] := v2;
    begin D.Step(1849); goto B1849 end;
  B1849:
    v1 := D.Words[D.Global(19)];
    v2 := Ord(v1 <> 59);
    if v2=0 then begin D.Step(1961); goto B1961 end else begin D.Step(1856); goto B1856 end;
  B1856:
    v1 := D.Words[D.Global(19)];
    v2 := Ord(v1 = 44);
    if v2=0 then begin D.Step(1864); goto B1864 end else begin D.Step(1863); goto B1863 end;
  B1863:
    PC := 1864;
    D.Enter(6,D.Frame^);
    Exit;
  B1864:
    v1 := D.Words[D.Global(19)];
    v2 := Ord(v1 <> 2);
    if v2=0 then begin D.Step(1884); goto B1884 end else begin D.Step(1870); goto B1870 end;
  B1870:
    v1 := D.Pool()+147;
    D.ResultWord(v1);
    D.ResultWord(19);
    PC := 1876;
    D.Enter(2,D.Frame^);
    Exit;
  B1876:
    PC := 1877;
    D.Enter(6,D.Frame^);
    Exit;
  B1877:
    v1 := D.Words[D.Global(19)];
    v2 := Ord(v1 <> 2);
    if v2=0 then begin D.Step(1884); goto B1884 end else begin D.Step(1883); goto B1883 end;
  B1883:
    D.ReturnFrame();
    Exit;
  B1884:
    v1 := D.Words[D.Global(21)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    PC := 1888;
    D.Enter(6,D.Frame^);
    Exit;
  B1888:
    v1 := D.Words[D.Global(19)];
    v2 := Ord(v1 <> 45);
    if v2=0 then begin D.Step(1909); goto B1909 end else begin D.Step(1895); goto B1895 end;
  B1895:
    v1 := D.Pool()+152;
    D.ResultWord(v1);
    D.ResultWord(11);
    PC := 1900;
    D.Enter(2,D.Frame^);
    Exit;
  B1900:
    v1 := D.Words[D.Global(19)];
    v2 := Ord(v1 <> 1);
    if v2=0 then begin D.Step(1910); goto B1910 end else begin D.Step(1906); goto B1906 end;
  B1906:
    PC := 1907;
    D.Enter(6,D.Frame^);
    Exit;
  B1907:
    begin D.Step(1910); goto B1910 end;
  B1909:
    PC := 1910;
    D.Enter(6,D.Frame^);
    Exit;
  B1910:
    v1 := D.Words[D.Global(19)];
    v2 := Ord(v1 <> 1);
    if v2=0 then begin D.Step(1928); goto B1928 end else begin D.Step(1916); goto B1916 end;
  B1916:
    v1 := D.Pool()+155;
    D.ResultWord(v1);
    D.ResultWord(20);
    PC := 1922;
    D.Enter(2,D.Frame^);
    Exit;
  B1922:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Bytes[D.ByteIndex(v1,0)] := Byte(0);
    begin D.Step(1933); goto B1933 end;
  B1928:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(20)];
    D.ForwardWords(v1,v2,4);
    begin D.Step(1933); goto B1933 end;
  B1933:
    PC := 1934;
    D.Enter(6,D.Frame^);
    Exit;
  B1934:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1849); goto B1849 end else begin D.Step(1938); goto B1938 end;
  B1938:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 1940;
    D.Enter(8,D.Frame^);
    Exit;
  B1940:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := Ord(v2 < 1);
    if v3=0 then begin D.Step(1953); goto B1953 end else begin D.Step(1946); goto B1946 end;
  B1946:
    v1 := D.Pool()+161;
    D.ResultWord(v1);
    D.ResultWord(15);
    PC := 1951;
    D.Enter(2,D.Frame^);
    Exit;
  B1951:
    begin D.Step(1849); goto B1849 end;
  B1953:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := LongInt(Int64(v3) - (1));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 1959;
    D.Enter(12,D.Frame^);
    Exit;
  B1959:
    begin D.Step(1849); goto B1849 end;
  B1961:
    PC := 1962;
    D.Enter(6,D.Frame^);
    Exit;
  B1962:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B1963, B1979, B1982, B1988, B1989, B1995, B1996, B2002, B2003, B2004;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1963: goto B1963;
      1979: goto B1979;
      1982: goto B1982;
      1988: goto B1988;
      1989: goto B1989;
      1995: goto B1995;
      1996: goto B1996;
      2002: goto B2002;
      2003: goto B2003;
      2004: goto B2004;
    else D.Trap('invalid continuation') end;
  B1963:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+165;
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Bytes[D.ByteIndex(v4,0)];
    v6 := Ord((v5>=0) and (v5<=4));
    D.ResultWord(v5);
    if v6=0 then begin D.Step(2003); goto B2003 end else begin D.Step(1979); goto B1979 end;
  B1979:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1982:
    v1 := D.Global(24);
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1988;
    D.Invoke(D.Target(1),3);
    Exit;
  B1988:
    D.ReturnFrame();
    Exit;
  B1989:
    v1 := D.Global(26);
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1995;
    D.Invoke(D.Target(1),3);
    Exit;
  B1995:
    D.ReturnFrame();
    Exit;
  B1996:
    v1 := D.Global(28);
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2002;
    D.Invoke(D.Target(1),3);
    Exit;
  B2002:
    D.ReturnFrame();
    Exit;
  B2003:
    v1 := D.Argument();
    begin D.Step(2004); goto B2004 end;
  B2004:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B2005, B2031, B2038, B2043, B2048, B2059, B2077, B2078, B2093, B2094, B2104, B2105, B2111, B2117, B2119, B2132, B2133, B2139, B2145, B2147, B2160, B2161, B2168, B2169, B2176, B2181, B2182, B2184, B2185, B2187, B2192, B2193, B2200, B2205, B2210, B2211;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      2005: goto B2005;
      2031: goto B2031;
      2038: goto B2038;
      2043: goto B2043;
      2048: goto B2048;
      2059: goto B2059;
      2077: goto B2077;
      2078: goto B2078;
      2093: goto B2093;
      2094: goto B2094;
      2104: goto B2104;
      2105: goto B2105;
      2111: goto B2111;
      2117: goto B2117;
      2119: goto B2119;
      2132: goto B2132;
      2133: goto B2133;
      2139: goto B2139;
      2145: goto B2145;
      2147: goto B2147;
      2160: goto B2160;
      2161: goto B2161;
      2168: goto B2168;
      2169: goto B2169;
      2176: goto B2176;
      2181: goto B2181;
      2182: goto B2182;
      2184: goto B2184;
      2185: goto B2185;
      2187: goto B2187;
      2192: goto B2192;
      2193: goto B2193;
      2200: goto B2200;
      2205: goto B2205;
      2210: goto B2210;
      2211: goto B2211;
    else D.Trap('invalid continuation') end;
  B2005:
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
    v9 := D.Pool()+170;
    v10 := D.Reserve(0);
    v11 := D.Words[D.Check(D.Frame^+6)];
    v12 := LongInt(Int64(v11) + (11));
    D.Store(v12);
    D.ResultWord(v9);
    D.ResultWord(10);
    D.ResultWord(v10);
    D.ResultWord(0);
    PC := 2031;
    D.Invoke(D.Target(2),12);
    Exit;
  B2031:
    D.Release(1);
    v1 := D.Global(24);
    D.ResultWord(v1);
    PC := 2038;
    D.Invoke(D.Target(1),1);
    Exit;
  B2038:
    v1 := D.Global(26);
    D.ResultWord(v1);
    PC := 2043;
    D.Invoke(D.Target(1),1);
    Exit;
  B2043:
    v1 := D.Global(28);
    D.ResultWord(v1);
    PC := 2048;
    D.Invoke(D.Target(1),1);
    Exit;
  B2048:
    v1 := D.Words[D.Global(30)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Token(0,14);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 2059;
    D.Invoke(D.Target(1),5);
    Exit;
  B2059:
    D.Words[D.Global(13)] := 0;
    D.Words[D.Global(14)] := 0;
    D.Words[D.Global(16)] := 0;
    D.Words[D.Global(15)] := 0;
    v1 := D.Words[D.Global(10)];
    D.Bytes[D.ByteIndex(v1,0)] := Byte(0);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2077;
    D.Invoke(D.Target(2),1);
    Exit;
  B2077:
    PC := 2078;
    D.Enter(4,D.Frame^);
    Exit;
  B2078:
    v1 := D.Argument();
    D.Words[D.Global(17)] := v1;
    D.Words[D.Global(6)] := 0;
    D.Words[D.Global(18)] := 0;
    D.Words[D.Global(7)] := 0;
    v2 := -(1);
    D.Words[D.Global(8)] := v2;
    D.Words[D.Global(3)] := 0;
    PC := 2093;
    D.Enter(5,D.Frame^);
    Exit;
  B2093:
    PC := 2094;
    D.Enter(6,D.Frame^);
    Exit;
  B2094:
    D.Words[D.Global(31)] := 0;
    v1 := D.Words[D.Global(19)];
    v2 := Ord(v1 = 58);
    if v2=0 then begin D.Step(2169); goto B2169 end else begin D.Step(2104); goto B2104 end;
  B2104:
    PC := 2105;
    D.Enter(6,D.Frame^);
    Exit;
  B2105:
    v1 := D.Words[D.Global(19)];
    v2 := Ord(v1 <> 2);
    if v2=0 then begin D.Step(2119); goto B2119 end else begin D.Step(2111); goto B2111 end;
  B2111:
    v1 := D.Pool()+173;
    D.ResultWord(v1);
    D.ResultWord(20);
    PC := 2117;
    D.Enter(2,D.Frame^);
    Exit;
  B2117:
    begin D.Step(2132); goto B2132 end;
  B2119:
    v1 := D.Words[D.Global(30)];
    v2 := D.Words[D.Global(21)];
    v3 := LongInt(Int64(v2) * (960));
    v4 := KronosDivide(v3,25000,kdDiv);
    D.Words[D.Check(Int64(v1)+5)] := v4;
    begin D.Step(2132); goto B2132 end;
  B2132:
    PC := 2133;
    D.Enter(6,D.Frame^);
    Exit;
  B2133:
    v1 := D.Words[D.Global(19)];
    v2 := Ord(v1 <> 2);
    if v2=0 then begin D.Step(2147); goto B2147 end else begin D.Step(2139); goto B2139 end;
  B2139:
    v1 := D.Pool()+179;
    D.ResultWord(v1);
    D.ResultWord(20);
    PC := 2145;
    D.Enter(2,D.Frame^);
    Exit;
  B2145:
    begin D.Step(2160); goto B2160 end;
  B2147:
    v1 := D.Words[D.Global(30)];
    v2 := D.Words[D.Global(21)];
    v3 := LongInt(Int64(v2) * (960));
    v4 := KronosDivide(v3,25000,kdDiv);
    D.Words[D.Check(Int64(v1)+6)] := v4;
    begin D.Step(2160); goto B2160 end;
  B2160:
    PC := 2161;
    D.Enter(6,D.Frame^);
    Exit;
  B2161:
    v1 := D.Words[D.Global(19)];
    v2 := Ord(v1 = 59);
    if v2=0 then begin D.Step(2169); goto B2169 end else begin D.Step(2168); goto B2168 end;
  B2168:
    PC := 2169;
    D.Enter(6,D.Frame^);
    Exit;
  B2169:
    v1 := D.Words[D.Global(19)];
    v2 := Ord(v1 <> 36);
    if v2=0 then begin D.Step(2187); goto B2187 end else begin D.Step(2176); goto B2176 end;
  B2176:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1 <= 7);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(2182); goto B2182 end end else begin D.Step(2181); goto B2181 end;
  B2181:
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    begin D.Step(2182); goto B2182 end;
  B2182:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2187); goto B2187 end else begin D.Step(2184); goto B2184 end;
  B2184:
    PC := 2185;
    D.Enter(13,D.Frame^);
    Exit;
  B2185:
    begin D.Step(2169); goto B2169 end;
  B2187:
    v1 := D.Words[D.Global(17)];
    D.ResultWord(v1);
    PC := 2192;
    D.Invoke(D.Target(2),4);
    Exit;
  B2192:
    PC := 2193;
    D.Enter(4,D.Frame^);
    Exit;
  B2193:
    v1 := D.Argument();
    D.Words[D.Global(17)] := v1;
    v2 := D.Global(24);
    D.ResultWord(v2);
    PC := 2200;
    D.Invoke(D.Target(1),2);
    Exit;
  B2200:
    v1 := D.Global(26);
    D.ResultWord(v1);
    PC := 2205;
    D.Invoke(D.Target(1),2);
    Exit;
  B2205:
    v1 := D.Global(28);
    D.ResultWord(v1);
    PC := 2210;
    D.Invoke(D.Target(1),2);
    Exit;
  B2210:
    PC := 2211;
    D.Enter(3,D.Frame^);
    Exit;
  B2211:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B2213;
  begin
    case PC of
      2213: goto B2213;
    else D.Trap('invalid continuation') end;
  B2213:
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
    114..216: Routine3;
    217..245: Routine4;
    246..474: Routine5;
    486..985: Routine6;
    988..1027: Routine7;
    1028..1100: Routine8;
    1106..1234: Routine9;
    1237..1306: Routine10;
    1307..1460: Routine11;
    1466..1594: Routine12;
    1597..1962: Routine13;
    1963..2004: Routine14;
    2005..2211: Routine1;
    2213..2213: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

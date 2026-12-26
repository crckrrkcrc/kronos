unit ExAot558_ModelIO;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from cds/ModelIO.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init558(var Image: TCodeModule);
procedure Run558(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init558(var Image: TCodeModule);
  const DataBytes: array[0..155] of Byte = (
    77,111,100,101,108,73,79,0,82,101,97,100,105,110,103,32,109,111,100,101,108,32,45,32,118,101,114,115,105,111,110,32,
    99,111,110,102,108,105,99,116,46,0,0,0,238,197,211,207,207,212,215,197,212,211,212,215,201,197,32,215,197,210,211,201,
    202,32,208,210,201,32,222,212,197,206,201,201,201,32,205,207,196,197,204,201,46,0,0,0,211,4,0,0,144,3,0,0,
    81,2,0,0,248,2,0,0,177,3,0,0,60,0,0,0,62,0,0,0,128,0,0,0,59,1,0,0,80,1,0,0,
    154,1,0,0,194,1,0,0,48,2,0,0,237,2,0,0,242,2,0,0,3,0,0,0,184,11,0,0);

  begin with Image do begin
    Name := 'ModelIO'; Path := Name+'.pas';
    Pool := 22; Procs := 15; Code := Procs;
    Multi := 1; Extra := 3000;
    Globals := 18; SetLength(Imports,8);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 854;
    Imports[1].Target := 852;
    Imports[2].Target := 851;
    Imports[3].Target := 850;
    Imports[4].Target := 853;
    Imports[5].Target := 557;
    Imports[6].Target := 55;
    Imports[7].Target := 556;
  end end;

procedure Run558(var PC: Integer; const D: TDirectContext);
  procedure Routine5;
  label B60;
  var v1: LongInt;
  begin
    case PC of
      60: goto B60;
    else D.Trap('invalid continuation') end;
  B60:
    v1 := D.Argument();
    D.Store(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B62, B72, B76, B82, B93, B99, B102, B108, B114, B118, B127;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      62: goto B62;
      72: goto B72;
      76: goto B76;
      82: goto B82;
      93: goto B93;
      99: goto B99;
      102: goto B102;
      108: goto B108;
      114: goto B114;
      118: goto B118;
      127: goto B127;
    else D.Trap('invalid continuation') end;
  B62:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.ResultWord(v3);
    PC := 72;
    D.Invoke(D.Target(3),5);
    Exit;
  B72:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 76;
    D.Invoke(D.Target(1),5);
    Exit;
  B76:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 82;
    D.Invoke(D.Target(3),3);
    Exit;
  B82:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(127); goto B127 end else begin D.Step(93); goto B93 end;
  B93:
    v1 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 99;
    D.Invoke(D.Target(3),3);
    Exit;
  B99:
    PC := 102;
    D.Invoke(D.Target(3),6);
    Exit;
  B102:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Global(6)];
    D.Store(v2);
    v3 := D.Check(D.Frame^+8);
    D.ResultWord(v3);
    PC := 108;
    D.IndirectCall();
    Exit;
  B108:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 114;
    D.Invoke(D.Target(1),10);
    Exit;
  B114:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 118;
    D.Invoke(D.Target(3),5);
    Exit;
  B118:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(93); goto B93 end else begin D.Step(127); goto B127 end;
  B127:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B128, B137, B141, B149, B152, B157, B160, B167, B173, B180, B186, B191, B195, B201, B212, B230, B232, B237, B240, B246, B256, B274, B278, B285, B290, B291, B314;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      128: goto B128;
      137: goto B137;
      141: goto B141;
      149: goto B149;
      152: goto B152;
      157: goto B157;
      160: goto B160;
      167: goto B167;
      173: goto B173;
      180: goto B180;
      186: goto B186;
      191: goto B191;
      195: goto B195;
      201: goto B201;
      212: goto B212;
      230: goto B230;
      232: goto B232;
      237: goto B237;
      240: goto B240;
      246: goto B246;
      256: goto B256;
      274: goto B274;
      278: goto B278;
      285: goto B285;
      290: goto B290;
      291: goto B291;
      314: goto B314;
    else D.Trap('invalid continuation') end;
  B128:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Global(5)];
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(141); goto B141 end else begin D.Step(137); goto B137 end;
  B137:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    D.ReturnFrame();
    Exit;
  B141:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v3 < 0);
    if v4=0 then begin D.Step(152); goto B152 end else begin D.Step(149); goto B149 end;
  B149:
    D.Trap('TRAP 72');
    Exit;
  B152:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(4)];
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(160); goto B160 end else begin D.Step(157); goto B157 end;
  B157:
    D.Trap('TRAP 72');
    Exit;
  B160:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := Ord(v3 > 0);
    if v4=0 then begin D.Step(173); goto B173 end else begin D.Step(167); goto B167 end;
  B167:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(2)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    D.Words[D.Check(Int64(v1)+0)] := v4;
    D.ReturnFrame();
    Exit;
  B173:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := -(v3);
    D.ResultWord(v4);
    PC := 180;
    D.Invoke(D.Target(3),5);
    Exit;
  B180:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 186;
    D.Invoke(D.Target(3),3);
    Exit;
  B186:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 191;
    D.Invoke(D.Target(1),1);
    Exit;
  B191:
    v1 := D.Argument();
    v2 := Ord(v1 = 5);
    if v2=0 then begin D.Step(232); goto B232 end else begin D.Step(195); goto B195 end;
  B195:
    v1 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 201;
    D.Invoke(D.Target(3),3);
    Exit;
  B201:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) * (3));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := LongInt(Int64(v4) + (3));
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 212;
    D.Invoke(D.Target(8),1);
    Exit;
  B212:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v5)+2)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := LongInt(Int64(v8) + (2));
    v10 := D.Words[D.Check(D.Frame^+7)];
    v11 := LongInt(Int64(v10) + (1));
    D.ResultWord(v9);
    D.ResultWord(v11);
    PC := 230;
    D.Invoke(D.Target(3),3);
    Exit;
  B230:
    begin D.Step(256); goto B256 end;
  B232:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 237;
    D.Invoke(D.Target(1),1);
    Exit;
  B237:
    PC := 240;
    D.Invoke(D.Target(1),13);
    Exit;
  B240:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 246;
    D.Invoke(D.Target(8),1);
    Exit;
  B246:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := LongInt(Int64(v4) - (1));
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 256;
    D.Invoke(D.Target(3),3);
    Exit;
  B256:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.ExternalAddress(D.Target(1),5);
    Inc(D.Words[D.Check(v4)],1);
    v5 := D.Words[D.Global(2)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    D.Words[D.Check(Int64(v5)+(v6))] := v8;
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    D.ResultWord(v10);
    PC := 274;
    D.Invoke(D.Target(1),1);
    Exit;
  B274:
    v1 := D.Argument();
    v2 := Ord(v1 = 4);
    if v2=0 then begin D.Step(291); goto B291 end else begin D.Step(278); goto B278 end;
  B278:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v3);
    PC := 285;
    D.Invoke(D.Target(1),5);
    Exit;
  B285:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (3));
    D.ResultWord(v3);
    PC := 290;
    D.Enter(6,D.Frame^);
    Exit;
  B290:
    D.ReturnFrame();
    Exit;
  B291:
    v1 := D.Token(0,7);
    D.Words[D.ExternalAddress(D.Target(1),3)] := v1;
    v2 := D.Token(0,6);
    D.Words[D.ExternalAddress(D.Target(1),2)] := v2;
    v3 := D.Token(0,5);
    D.Words[D.ExternalAddress(D.Target(1),4)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.ResultWord(v5);
    PC := 314;
    D.Invoke(D.Target(1),18);
    Exit;
  B314:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B315, B322, B326, B333;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      315: goto B315;
      322: goto B322;
      326: goto B326;
      333: goto B333;
    else D.Trap('invalid continuation') end;
  B315:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(326); goto B326 end else begin D.Step(322); goto B322 end;
  B322:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ReturnFrame();
    Exit;
  B326:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.ResultWord(v3);
    PC := 333;
    D.Invoke(D.Target(1),3);
    Exit;
  B333:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B336, B345, B349, B356, B367, B372, B378, B382, B389, B391, B397, B406;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      336: goto B336;
      345: goto B345;
      349: goto B349;
      356: goto B356;
      367: goto B367;
      372: goto B372;
      378: goto B378;
      382: goto B382;
      389: goto B389;
      391: goto B391;
      397: goto B397;
      406: goto B406;
    else D.Trap('invalid continuation') end;
  B336:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 345;
    D.Invoke(D.Target(1),12);
    Exit;
  B345:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    PC := 349;
    D.Invoke(D.Target(3),6);
    Exit;
  B349:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Check(D.Frame^+6);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 356;
    D.Invoke(D.Target(3),4);
    Exit;
  B356:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(406); goto B406 end else begin D.Step(367); goto B367 end;
  B367:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 372;
    D.Invoke(D.Target(1),11);
    Exit;
  B372:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(391); goto B391 end else begin D.Step(378); goto B378 end;
  B378:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 382;
    D.Invoke(D.Target(1),3);
    Exit;
  B382:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Check(D.Frame^+8);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 389;
    D.Invoke(D.Target(3),4);
    Exit;
  B389:
    begin D.Step(397); goto B397 end;
  B391:
    v1 := D.Global(5);
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 397;
    D.Invoke(D.Target(3),4);
    Exit;
  B397:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(367); goto B367 end else begin D.Step(406); goto B406 end;
  B406:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B410, B421, B429, B434, B440, B449;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      410: goto B410;
      421: goto B421;
      429: goto B429;
      434: goto B434;
      440: goto B440;
      449: goto B449;
    else D.Trap('invalid continuation') end;
  B410:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+5)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 421;
    D.Invoke(D.Target(1),12);
    Exit;
  B421:
    v1 := D.Argument();
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(449); goto B449 end else begin D.Step(429); goto B429 end;
  B429:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 434;
    D.Invoke(D.Target(1),11);
    Exit;
  B434:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Global(8)];
    D.Store(v2);
    v3 := D.Check(D.Frame^+6);
    D.ResultWord(v3);
    PC := 440;
    D.IndirectCall();
    Exit;
  B440:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(429); goto B429 end else begin D.Step(449); goto B449 end;
  B449:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B450, B457, B458, B463, B467, B472, B476, B479, B486, B493, B496, B497, B504, B507, B513, B526, B530, B553, B554, B559;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      450: goto B450;
      457: goto B457;
      458: goto B458;
      463: goto B463;
      467: goto B467;
      472: goto B472;
      476: goto B476;
      479: goto B479;
      486: goto B486;
      493: goto B493;
      496: goto B496;
      497: goto B497;
      504: goto B504;
      507: goto B507;
      513: goto B513;
      526: goto B526;
      530: goto B530;
      553: goto B553;
      554: goto B554;
      559: goto B559;
    else D.Trap('invalid continuation') end;
  B450:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(458); goto B458 end else begin D.Step(457); goto B457 end;
  B457:
    D.ReturnFrame();
    Exit;
  B458:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 463;
    D.Invoke(D.Target(1),3);
    Exit;
  B463:
    v1 := D.Argument();
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(497); goto B497 end else begin D.Step(467); goto B467 end;
  B467:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 472;
    D.Invoke(D.Target(1),3);
    Exit;
  B472:
    v1 := D.Words[D.Global(4)];
    v2 := D.Argument();
    v3 := Ord(v2 >= v1);
    if v3=0 then begin D.Step(479); goto B479 end else begin D.Step(476); goto B476 end;
  B476:
    D.Trap('TRAP 72');
    Exit;
  B479:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.ResultWord(v3);
    PC := 486;
    D.Invoke(D.Target(1),3);
    Exit;
  B486:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := D.Words[D.Check(Int64(v3)+(v2))];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := Ord(v4 <> v6);
    if v7=0 then begin D.Step(496); goto B496 end else begin D.Step(493); goto B493 end;
  B493:
    D.Trap('TRAP 72');
    Exit;
  B496:
    D.ReturnFrame();
    Exit;
  B497:
    v1 := D.Words[D.Global(4)];
    v2 := D.ExternalWord(D.Target(1),5);
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(507); goto B507 end else begin D.Step(504); goto B504 end;
  B504:
    D.Trap('TRAP 72');
    Exit;
  B507:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 513;
    D.Invoke(D.Target(1),4);
    Exit;
  B513:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(Int64(v1)+(v2))] := v4;
    v5 := D.Global(4);
    Inc(D.Words[D.Check(v5)],1);
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    D.ResultWord(v7);
    PC := 526;
    D.Invoke(D.Target(1),1);
    Exit;
  B526:
    v1 := D.Argument();
    v2 := Ord(v1 <> 4);
    if v2=0 then begin D.Step(554); goto B554 end else begin D.Step(530); goto B530 end;
  B530:
    v1 := D.Token(0,11);
    D.Words[D.ExternalAddress(D.Target(1),3)] := v1;
    v2 := D.Token(0,10);
    D.Words[D.ExternalAddress(D.Target(1),2)] := v2;
    v3 := D.Token(0,5);
    D.Words[D.ExternalAddress(D.Target(1),4)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.ResultWord(v5);
    PC := 553;
    D.Invoke(D.Target(1),18);
    Exit;
  B553:
    D.ReturnFrame();
    Exit;
  B554:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (3));
    D.ResultWord(v3);
    PC := 559;
    D.Enter(10,D.Frame^);
    Exit;
  B559:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B560, B565, B570, B592;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      560: goto B560;
      565: goto B565;
      570: goto B570;
      592: goto B592;
    else D.Trap('invalid continuation') end;
  B560:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 565;
    D.Invoke(D.Target(1),16);
    Exit;
  B565:
    D.Words[D.Global(4)] := 0;
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 570;
    D.Enter(11,D.Frame^);
    Exit;
  B570:
    v1 := D.Token(0,11);
    D.Words[D.ExternalAddress(D.Target(1),3)] := v1;
    v2 := D.Token(0,10);
    D.Words[D.ExternalAddress(D.Target(1),2)] := v2;
    v3 := D.Token(0,5);
    D.Words[D.ExternalAddress(D.Target(1),4)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    PC := 592;
    D.Invoke(D.Target(1),18);
    Exit;
  B592:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B593, B600, B604, B607, B613, B620, B626, B632, B635, B648, B652, B658, B664, B669, B674, B685, B701, B707, B710, B714, B739, B742, B748;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      593: goto B593;
      600: goto B600;
      604: goto B604;
      607: goto B607;
      613: goto B613;
      620: goto B620;
      626: goto B626;
      632: goto B632;
      635: goto B635;
      648: goto B648;
      652: goto B652;
      658: goto B658;
      664: goto B664;
      669: goto B669;
      674: goto B674;
      685: goto B685;
      701: goto B701;
      707: goto B707;
      710: goto B710;
      714: goto B714;
      739: goto B739;
      742: goto B742;
      748: goto B748;
    else D.Trap('invalid continuation') end;
  B593:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 600;
    D.Invoke(D.Target(1),1);
    Exit;
  B600:
    v1 := D.Argument();
    v2 := Ord(v1 <> 4);
    if v2=0 then begin D.Step(607); goto B607 end else begin D.Step(604); goto B604 end;
  B604:
    D.Trap('TRAP 72');
    Exit;
  B607:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (3));
    D.ResultWord(v2);
    PC := 613;
    D.Invoke(D.Target(1),6);
    Exit;
  B613:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (11));
    D.ResultWord(v2);
    D.ResultWord(15);
    PC := 620;
    D.Invoke(D.Target(3),1);
    Exit;
  B620:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 626;
    D.Invoke(D.Target(3),3);
    Exit;
  B626:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 22);
    if v2=0 then begin D.Step(652); goto B652 end else begin D.Step(632); goto B632 end;
  B632:
    PC := 635;
    D.Invoke(D.Target(3),7);
    Exit;
  B635:
    v1 := D.ExternalWord(D.Target(5),2);
    v2 := D.Pool()+2;
    D.ResultWord(v1);
    D.ResultWord(80);
    D.ResultWord(v2);
    D.ResultWord(33);
    PC := 648;
    D.Invoke(D.Target(7),3);
    Exit;
  B648:
    D.ResultWord(4);
    PC := 652;
    D.Invoke(D.Target(5),4);
    Exit;
  B652:
    v1 := D.Global(4);
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 658;
    D.Invoke(D.Target(3),3);
    Exit;
  B658:
    v1 := D.Global(2);
    v2 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 664;
    D.Invoke(D.Target(8),2);
    Exit;
  B664:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 669;
    D.Invoke(D.Target(3),3);
    Exit;
  B669:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 674;
    D.Invoke(D.Target(3),5);
    Exit;
  B674:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Global(4)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(701); goto B701 end else begin D.Step(685); goto B685 end;
  B685:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Global(2)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v3)+(v4))];
    v6 := -(v5);
    D.Words[D.Check(Int64(v1)+(v2))] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := LongInt(Int64(v7) + (1));
    D.Words[D.Check(D.Frame^+5)] := v8;
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := Ord(v8 > v9);
    if v10=0 then begin D.Step(685); goto B685 end else begin D.Step(701); goto B701 end;
  B701:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 707;
    D.Invoke(D.Target(1),1);
    Exit;
  B707:
    PC := 710;
    D.Invoke(D.Target(1),13);
    Exit;
  B710:
    v1 := D.Argument();
    D.RestoreValues(v1);
    PC := 714;
    D.Invoke(D.Target(3),3);
    Exit;
  B714:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Token(0,7);
    D.Words[D.ExternalAddress(D.Target(1),3)] := v3;
    v4 := D.Token(0,6);
    D.Words[D.ExternalAddress(D.Target(1),2)] := v4;
    v5 := D.Token(0,5);
    D.Words[D.ExternalAddress(D.Target(1),4)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v6);
    PC := 739;
    D.Invoke(D.Target(1),18);
    Exit;
  B739:
    PC := 742;
    D.Invoke(D.Target(3),7);
    Exit;
  B742:
    v1 := D.Global(2);
    v2 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 748;
    D.Invoke(D.Target(8),3);
    Exit;
  B748:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B749;
  var v1, v2: LongInt;
  begin
    case PC of
      749: goto B749;
    else D.Trap('invalid continuation') end;
  B749:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+0)] := 2147483520;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B754, B759;
  var v1, v2: LongInt;
  begin
    case PC of
      754: goto B754;
      759: goto B759;
    else D.Trap('invalid continuation') end;
  B754:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 759;
    D.Invoke(D.Target(1),5);
    Exit;
  B759:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B760, B775, B779, B788, B800, B806, B809, B822, B826, B832, B838, B843, B848, B859, B875, B881, B884, B888, B897, B901, B904, B910;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      760: goto B760;
      775: goto B775;
      779: goto B779;
      788: goto B788;
      800: goto B800;
      806: goto B806;
      809: goto B809;
      822: goto B822;
      826: goto B826;
      832: goto B832;
      838: goto B838;
      843: goto B843;
      848: goto B848;
      859: goto B859;
      875: goto B875;
      881: goto B881;
      884: goto B884;
      888: goto B888;
      897: goto B897;
      901: goto B901;
      904: goto B904;
      910: goto B910;
    else D.Trap('invalid continuation') end;
  B760:
    D.Reserve(5);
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
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 775;
    D.Invoke(D.Target(3),1);
    Exit;
  B775:
    D.ResultWord(4);
    PC := 779;
    D.Invoke(D.Target(1),14);
    Exit;
  B779:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := LongInt(Int64(v1) + (11));
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(4);
    PC := 788;
    D.Invoke(D.Target(4),1);
    Exit;
  B788:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (11));
    D.Bytes[D.ByteIndex(v2,15)] := Byte(0);
    v3 := D.Check(D.Frame^+6);
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 800;
    D.Invoke(D.Target(3),3);
    Exit;
  B800:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <> 22);
    if v2=0 then begin D.Step(826); goto B826 end else begin D.Step(806); goto B806 end;
  B806:
    PC := 809;
    D.Invoke(D.Target(3),7);
    Exit;
  B809:
    v1 := D.ExternalWord(D.Target(5),2);
    v2 := D.Pool()+11;
    D.ResultWord(v1);
    D.ResultWord(80);
    D.ResultWord(v2);
    D.ResultWord(41);
    PC := 822;
    D.Invoke(D.Target(7),3);
    Exit;
  B822:
    D.ResultWord(4);
    PC := 826;
    D.Invoke(D.Target(5),4);
    Exit;
  B826:
    v1 := D.Global(4);
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 832;
    D.Invoke(D.Target(3),3);
    Exit;
  B832:
    v1 := D.Global(2);
    v2 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 838;
    D.Invoke(D.Target(8),2);
    Exit;
  B838:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 843;
    D.Invoke(D.Target(3),3);
    Exit;
  B843:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 848;
    D.Invoke(D.Target(3),5);
    Exit;
  B848:
    D.Words[D.Check(D.Frame^+6)] := 0;
    v1 := D.Words[D.Global(4)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(875); goto B875 end else begin D.Step(859); goto B859 end;
  B859:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Global(2)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v3)+(v4))];
    v6 := -(v5);
    D.Words[D.Check(Int64(v1)+(v2))] := v6;
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := LongInt(Int64(v7) + (1));
    D.Words[D.Check(D.Frame^+6)] := v8;
    v9 := D.Words[D.Check(D.Frame^+8)];
    v10 := Ord(v8 > v9);
    if v10=0 then begin D.Step(859); goto B859 end else begin D.Step(875); goto B875 end;
  B875:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    PC := 881;
    D.Invoke(D.Target(1),1);
    Exit;
  B881:
    PC := 884;
    D.Invoke(D.Target(1),13);
    Exit;
  B884:
    v1 := D.Argument();
    D.RestoreValues(v1);
    PC := 888;
    D.Invoke(D.Target(3),3);
    Exit;
  B888:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Int64(v3) + (1));
    D.ResultWord(v4);
    PC := 897;
    D.Invoke(D.Target(1),5);
    Exit;
  B897:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (3));
    D.ResultWord(v2);
    PC := 901;
    D.Enter(6,D.Frame^);
    Exit;
  B901:
    PC := 904;
    D.Invoke(D.Target(3),7);
    Exit;
  B904:
    v1 := D.Global(2);
    v2 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 910;
    D.Invoke(D.Target(8),3);
    Exit;
  B910:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B912, B926, B935, B943;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      912: goto B912;
      926: goto B926;
      935: goto B935;
      943: goto B943;
    else D.Trap('invalid continuation') end;
  B912:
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
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.ResultWord(4);
    PC := 926;
    D.Invoke(D.Target(1),14);
    Exit;
  B926:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := LongInt(Int64(v1) + (11));
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(4);
    PC := 935;
    D.Invoke(D.Target(4),1);
    Exit;
  B935:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (11));
    D.Bytes[D.ByteIndex(v2,15)] := Byte(0);
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v3);
    PC := 943;
    D.Enter(2,D.Frame^);
    Exit;
  B943:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B945, B959, B963, B966, B975, B983, B985, B987, B991, B995, B1000, B1008, B1010, B1012, B1016, B1023, B1025, B1034, B1040, B1043, B1050, B1061, B1069, B1073, B1079, B1085, B1095, B1127, B1132, B1141, B1145, B1148, B1155, B1179, B1185, B1192, B1201, B1205, B1210, B1213, B1218, B1226, B1228, B1230, B1234;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      945: goto B945;
      959: goto B959;
      963: goto B963;
      966: goto B966;
      975: goto B975;
      983: goto B983;
      985: goto B985;
      987: goto B987;
      991: goto B991;
      995: goto B995;
      1000: goto B1000;
      1008: goto B1008;
      1010: goto B1010;
      1012: goto B1012;
      1016: goto B1016;
      1023: goto B1023;
      1025: goto B1025;
      1034: goto B1034;
      1040: goto B1040;
      1043: goto B1043;
      1050: goto B1050;
      1061: goto B1061;
      1069: goto B1069;
      1073: goto B1073;
      1079: goto B1079;
      1085: goto B1085;
      1095: goto B1095;
      1127: goto B1127;
      1132: goto B1132;
      1141: goto B1141;
      1145: goto B1145;
      1148: goto B1148;
      1155: goto B1155;
      1179: goto B1179;
      1185: goto B1185;
      1192: goto B1192;
      1201: goto B1201;
      1205: goto B1205;
      1210: goto B1210;
      1213: goto B1213;
      1218: goto B1218;
      1226: goto B1226;
      1228: goto B1228;
      1230: goto B1230;
      1234: goto B1234;
    else D.Trap('invalid continuation') end;
  B945:
    D.Reserve(9);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(30);
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Reserve(11);
    D.Words[D.Check(D.Frame^+10)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    PC := 959;
    D.Invoke(D.Target(1),1);
    Exit;
  B959:
    v1 := D.Argument();
    v2 := Ord(v1 <> 4);
    if v2=0 then begin D.Step(966); goto B966 end else begin D.Step(963); goto B963 end;
  B963:
    D.Trap('TRAP 72');
    Exit;
  B966:
    v1 := D.ExternalWord(D.Target(1),5);
    v2 := Ord(v1 > 3000);
    if v2=0 then begin D.Step(985); goto B985 end else begin D.Step(975); goto B975 end;
  B975:
    v1 := D.Global(2);
    v2 := D.ExternalWord(D.Target(1),5);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 983;
    D.Invoke(D.Target(8),2);
    Exit;
  B983:
    begin D.Step(987); goto B987 end;
  B985:
    v1 := D.Words[D.Global(3)];
    D.Words[D.Global(2)] := v1;
    begin D.Step(987); goto B987 end;
  B987:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    PC := 991;
    D.Invoke(D.Target(5),1);
    Exit;
  B991:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+11)] := v1;
    if v1=0 then begin D.Step(1016); goto B1016 end else begin D.Step(995); goto B995 end;
  B995:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(3)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(1010); goto B1010 end else begin D.Step(1000); goto B1000 end;
  B1000:
    v1 := D.Global(2);
    v2 := D.ExternalWord(D.Target(1),5);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1008;
    D.Invoke(D.Target(8),3);
    Exit;
  B1008:
    begin D.Step(1012); goto B1012 end;
  B1010:
    D.Words[D.Global(2)] := 2147483520;
    begin D.Step(1012); goto B1012 end;
  B1012:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    PC := 1016;
    D.Invoke(D.Target(5),4);
    Exit;
  B1016:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (11));
    D.ResultWord(v2);
    D.ResultWord(15);
    PC := 1023;
    D.Invoke(D.Target(3),2);
    Exit;
  B1023:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1025;
    D.Enter(12,D.Frame^);
    Exit;
  B1025:
    D.Words[D.Check(D.Frame^+5)] := 22;
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 1034;
    D.Invoke(D.Target(3),4);
    Exit;
  B1034:
    v1 := D.Global(4);
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 1040;
    D.Invoke(D.Target(3),4);
    Exit;
  B1040:
    PC := 1043;
    D.Invoke(D.Target(3),6);
    Exit;
  B1043:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v1) + (v2));
    D.ResultWord(v3);
    PC := 1050;
    D.Invoke(D.Target(3),5);
    Exit;
  B1050:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Global(4)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(1201); goto B1201 end else begin D.Step(1061); goto B1061 end;
  B1061:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    D.Words[D.Check(D.Frame^+4)] := v3;
    D.ResultWord(v3);
    PC := 1069;
    D.Invoke(D.Target(1),1);
    Exit;
  B1069:
    v1 := D.Argument();
    v2 := Ord(v1 = 5);
    if v2=0 then begin D.Step(1141); goto B1141 end else begin D.Step(1073); goto B1073 end;
  B1073:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(1079); goto B1079 end;
  B1079:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v1 < v3);
    if v4=0 then begin D.Step(1132); goto B1132 end else begin D.Step(1085); goto B1085 end;
  B1085:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (3));
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Check(Int64(v2)+Int64(v3)*3);
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := Ord(v5=0);
    if v6=0 then begin D.Step(1127); goto B1127 end else begin D.Step(1095); goto B1095 end;
  B1095:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (3));
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Check(Int64(v2)+Int64(v3)*3);
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := LongInt(Int64(v5) + (3));
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+2)];
    v9 := LongInt(Int64(v8) - (1));
    v10 := D.Check(Int64(v6)+Int64(v9)*3);
    D.ForwardWords(v4,v10,3);
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := LongInt(Int64(v11) + (2));
    Dec(D.Words[D.Check(v12)],1);
    v13 := D.Words[D.Check(D.Frame^+4)];
    v14 := LongInt(Int64(v13) + (3));
    v15 := D.Words[D.Check(D.Frame^+4)];
    v16 := D.Words[D.Check(Int64(v15)+2)];
    v17 := D.Check(Int64(v14)+Int64(v16)*3);
    D.Words[D.Check(Int64(v17)+2)] := 0;
    begin D.Step(1079); goto B1079 end;
  B1127:
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(1079); goto B1079 end;
  B1132:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(v2) * (3));
    v4 := LongInt(Int64(3) + (v3));
    D.Words[D.Check(D.Frame^+7)] := v4;
    begin D.Step(1179); goto B1179 end;
  B1141:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1145;
    D.Invoke(D.Target(1),1);
    Exit;
  B1145:
    PC := 1148;
    D.Invoke(D.Target(1),13);
    Exit;
  B1148:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1155;
    D.Invoke(D.Target(4),1);
    Exit;
  B1155:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Token(0,8);
    D.Words[D.ExternalAddress(D.Target(1),3)] := v2;
    v3 := D.Token(0,9);
    D.Words[D.ExternalAddress(D.Target(1),2)] := v3;
    v4 := D.Token(0,5);
    D.Words[D.ExternalAddress(D.Target(1),4)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v5);
    PC := 1179;
    D.Invoke(D.Target(1),18);
    Exit;
  B1179:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.SaveValues();
    PC := 1185;
    D.Invoke(D.Target(3),6);
    Exit;
  B1185:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := D.Argument();
    D.Words[D.Check(Int64(v4)+(v3))] := v2;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 1192;
    D.Invoke(D.Target(3),4);
    Exit;
  B1192:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1061); goto B1061 end else begin D.Step(1201); goto B1201 end;
  B1201:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 1205;
    D.Invoke(D.Target(3),5);
    Exit;
  B1205:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1210;
    D.Invoke(D.Target(3),4);
    Exit;
  B1210:
    PC := 1213;
    D.Invoke(D.Target(3),7);
    Exit;
  B1213:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(3)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(1228); goto B1228 end else begin D.Step(1218); goto B1218 end;
  B1218:
    v1 := D.Global(2);
    v2 := D.ExternalWord(D.Target(1),5);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1226;
    D.Invoke(D.Target(8),3);
    Exit;
  B1226:
    begin D.Step(1230); goto B1230 end;
  B1228:
    D.Words[D.Global(2)] := 2147483520;
    begin D.Step(1230); goto B1230 end;
  B1230:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    PC := 1234;
    D.Invoke(D.Target(5),2);
    Exit;
  B1234:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B1235;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1235: goto B1235;
    else D.Trap('invalid continuation') end;
  B1235:
    D.Words[D.Global(2)] := 2147483520;
    D.Words[D.Global(2)] := 2147483520;
    v1 := -(1);
    D.Words[D.Global(5)] := v1;
    v2 := D.Token(0,7);
    D.Words[D.Global(6)] := v2;
    v3 := D.Token(0,8);
    D.Words[D.Global(7)] := v3;
    v4 := D.Token(0,11);
    D.Words[D.Global(8)] := v4;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    60..60: Routine5;
    62..127: Routine6;
    128..314: Routine7;
    315..333: Routine8;
    336..406: Routine9;
    410..449: Routine10;
    450..559: Routine11;
    560..592: Routine12;
    593..748: Routine2;
    749..749: Routine13;
    754..759: Routine14;
    760..910: Routine3;
    912..943: Routine1;
    945..1234: Routine4;
    1235..1235: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

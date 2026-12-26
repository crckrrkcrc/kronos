unit ExAot595_as;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from ns/as.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init595(var Image: TCodeModule);
procedure Run595(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init595(var Image: TCodeModule);
  const DataBytes: array[0..2031] of Byte = (
    97,115,0,0,42,42,42,32,34,37,115,34,32,37,52,100,46,37,36,50,100,58,32,37,115,92,110,0,46,92,110,92,
    110,0,0,0,157,1,0,0,93,2,0,0,115,1,0,0,58,2,0,0,24,2,0,0,190,1,0,0,93,2,0,0,
    93,2,0,0,93,2,0,0,223,1,0,0,93,2,0,0,136,1,0,0,100,111,117,98,108,101,32,100,101,99,108,97,
    114,97,116,105,111,110,58,32,37,115,0,0,92,110,0,0,37,45,49,54,115,32,32,37,36,56,104,104,32,32,32,32,
    32,0,0,0,92,110,0,0,110,117,109,98,101,114,32,101,120,112,101,99,116,101,100,0,0,0,0,0,110,111,116,32,
    102,111,117,110,100,58,32,37,115,0,0,0,109,117,115,116,32,98,101,32,108,97,98,101,108,58,32,37,115,0,0,0,
    105,110,118,97,108,105,100,32,101,120,112,114,101,115,115,105,111,110,0,0,34,37,99,34,32,101,120,112,101,99,116,101,
    100,0,0,0,116,111,115,0,102,112,0,0,115,112,0,0,115,98,0,0,102,112,0,0,115,112,0,0,115,98,0,0,
    105,110,118,97,108,105,100,32,114,101,103,105,115,116,101,114,58,32,37,115,0,0,0,0,114,101,103,105,115,116,101,114,
    32,110,97,109,101,32,101,120,112,101,99,116,101,100,0,0,105,108,108,101,103,97,108,32,115,99,97,108,101,0,0,0,
    114,101,103,105,115,116,101,114,32,110,97,109,101,32,101,120,112,101,99,116,101,100,0,0,117,112,115,114,0,0,0,0,
    102,112,0,0,115,112,0,0,115,98,0,0,112,115,114,0,105,110,116,98,97,115,101,0,109,111,100,0,99,112,117,32,
    114,101,103,105,115,116,101,114,32,110,97,109,101,32,101,120,112,101,99,116,101,100,0,0,98,112,114,48,0,0,0,0,
    98,112,114,49,0,0,0,0,112,102,48,0,112,102,49,0,115,99,0,0,109,115,114,0,98,99,110,116,0,0,0,0,
    112,116,98,48,0,0,0,0,112,116,98,49,0,0,0,0,101,105,97,0,109,109,117,32,114,101,103,105,115,116,101,114,
    32,110,97,109,101,32,101,120,112,101,99,116,101,100,0,0,247,8,0,0,253,8,0,0,3,9,0,0,105,108,108,101,
    103,97,108,32,99,111,109,109,97,110,100,32,37,100,0,0,185,9,0,0,197,9,0,0,209,9,0,0,221,9,0,0,
    234,9,0,0,247,9,0,0,3,10,0,0,16,10,0,0,29,10,0,0,42,10,0,0,55,10,0,0,68,10,0,0,
    81,10,0,0,94,10,0,0,106,10,0,0,118,10,0,0,130,10,0,0,143,10,0,0,156,10,0,0,169,10,0,0,
    182,10,0,0,195,10,0,0,207,10,0,0,88,14,0,0,88,14,0,0,88,14,0,0,219,10,0,0,232,10,0,0,
    245,10,0,0,2,11,0,0,11,11,0,0,24,11,0,0,37,11,0,0,50,11,0,0,63,11,0,0,76,11,0,0,
    89,11,0,0,94,11,0,0,107,11,0,0,135,11,0,0,163,11,0,0,190,11,0,0,217,11,0,0,227,11,0,0,
    236,11,0,0,246,11,0,0,255,11,0,0,9,12,0,0,18,12,0,0,31,12,0,0,44,12,0,0,64,12,0,0,
    84,12,0,0,103,12,0,0,122,12,0,0,129,12,0,0,151,12,0,0,176,12,0,0,184,12,0,0,216,12,0,0,
    223,12,0,0,244,12,0,0,2,13,0,0,8,13,0,0,22,13,0,0,30,13,0,0,38,13,0,0,54,13,0,0,
    62,13,0,0,79,13,0,0,96,13,0,0,104,13,0,0,112,13,0,0,120,13,0,0,238,13,0,0,244,13,0,0,
    250,13,0,0,6,14,0,0,12,14,0,0,16,14,0,0,22,14,0,0,75,14,0,0,75,14,0,0,75,14,0,0,
    75,14,0,0,75,14,0,0,75,14,0,0,75,14,0,0,75,14,0,0,75,14,0,0,75,14,0,0,75,14,0,0,
    75,14,0,0,75,14,0,0,75,14,0,0,28,14,0,0,35,14,0,0,42,14,0,0,58,14,0,0,101,113,110,101,
    99,115,99,99,104,105,108,115,103,116,108,101,102,115,102,99,108,111,104,115,108,116,103,101,0,0,0,0,105,108,108,101,
    103,97,108,32,99,111,109,109,97,110,100,58,32,37,115,0,0,0,0,0,109,117,115,116,32,98,101,32,100,101,102,105,
    110,101,100,58,32,37,115,0,109,117,115,116,32,98,101,32,108,97,98,101,108,58,32,37,115,0,0,0,0,0,0,0,
    0,0,0,0,105,108,108,101,103,97,108,32,116,101,120,116,44,32,105,103,110,111,114,101,100,0,0,0,109,111,118,37,
    0,0,0,0,97,100,100,37,0,0,0,0,97,100,100,99,37,0,0,0,115,117,98,37,0,0,0,0,115,117,98,99,
    37,0,0,0,99,109,112,37,0,0,0,0,110,101,103,37,0,0,0,0,97,98,115,37,0,0,0,0,109,117,108,37,
    0,0,0,0,100,105,118,37,0,0,0,0,109,111,100,37,0,0,0,0,113,117,111,37,0,0,0,0,114,101,109,37,
    0,0,0,0,97,110,100,37,0,0,0,0,111,114,37,0,98,105,99,37,0,0,0,0,120,111,114,37,0,0,0,0,
    99,111,109,37,0,0,0,0,97,115,104,37,0,0,0,0,108,115,104,37,0,0,0,0,114,111,116,37,0,0,0,0,
    109,111,118,120,37,37,0,0,109,111,118,122,37,37,0,0,109,111,118,113,37,0,0,0,97,100,100,113,37,0,0,0,
    99,109,112,113,37,0,0,0,109,101,105,37,0,0,0,0,100,101,105,37,0,0,0,0,110,111,116,37,0,0,0,0,
    115,42,42,37,0,0,0,0,116,98,105,116,37,0,0,0,115,98,105,116,37,0,0,0,99,98,105,116,37,0,0,0,
    115,98,105,116,105,37,0,0,99,98,105,116,105,37,0,0,105,98,105,116,37,0,0,0,99,118,116,112,0,0,0,0,
    102,102,115,37,0,0,0,0,101,120,116,37,0,0,0,0,105,110,115,37,0,0,0,0,101,120,116,115,37,0,0,0,
    105,110,115,115,37,0,0,0,109,111,118,115,37,0,0,0,109,111,118,115,116,0,0,0,99,109,112,115,37,0,0,0,
    99,109,112,115,116,0,0,0,115,107,112,115,37,0,0,0,115,107,112,115,116,0,0,0,97,100,100,112,37,0,0,0,
    115,117,98,112,37,0,0,0,105,110,100,101,120,37,0,0,99,104,101,99,107,37,0,0,109,111,118,109,37,0,0,0,
    99,109,112,109,37,0,0,0,106,117,109,112,0,0,0,0,98,114,0,0,98,42,42,0,99,97,115,101,37,0,0,0,
    97,99,98,37,0,0,0,0,106,115,114,0,98,115,114,0,114,101,116,0,114,101,116,105,0,0,0,0,114,101,116,116,
    0,0,0,0,115,97,118,101,0,0,0,0,114,101,115,116,111,114,101,0,101,110,116,101,114,0,0,0,101,120,105,116,
    0,0,0,0,108,112,114,37,0,0,0,0,115,112,114,37,0,0,0,0,97,100,106,115,112,37,0,0,98,105,115,112,
    115,114,37,0,98,105,99,112,115,114,37,0,115,101,116,99,102,103,0,0,110,111,112,0,119,97,105,116,0,0,0,0,
    97,100,100,114,0,0,0,0,115,118,99,0,102,108,97,103,0,0,0,0,98,112,116,0,100,105,97,0,109,111,118,36,
    0,0,0,0,109,111,118,108,102,0,0,0,109,111,118,102,108,0,0,0,109,111,118,37,36,0,0,0,99,109,112,36,
    0,0,0,0,97,100,100,36,0,0,0,0,115,117,98,36,0,0,0,0,109,117,108,36,0,0,0,0,100,105,118,36,
    0,0,0,0,110,101,103,36,0,0,0,0,97,98,115,36,0,0,0,0,114,111,117,110,100,36,37,0,116,114,117,110,
    99,36,37,0,102,108,111,111,114,36,37,0,108,102,115,114,0,0,0,0,115,102,115,114,0,0,0,0,108,109,114,0,
    115,109,114,0,114,100,118,97,108,0,0,0,119,114,118,97,108,0,0,0,109,111,118,115,117,37,0,0,109,111,118,117,
    115,37,0,0,34,37,115,34,58,32,37,37,115,46,92,110,0,0,0,0,97,115,32,123,60,102,105,108,101,32,110,97,
    109,101,62,125,92,110,0,0,111,114,103,0,45,45,45,32,112,97,115,115,32,37,100,32,45,45,45,92,110,0,0,0,
    37,115,46,97,51,50,0,0,114,0,0,0,37,115,46,101,120,101,0,0,119,0,0,0,46,19,0,0,112,0,0,0,
    6,1,0,0,21,1,0,0,143,2,0,0,235,2,0,0,88,3,0,0,21,3,0,0,112,3,0,0,141,3,0,0,
    162,3,0,0,52,4,0,0,200,4,0,0,242,4,0,0,41,5,0,0,69,5,0,0,6,7,0,0,167,7,0,0,
    233,7,0,0,83,8,0,0,154,9,0,0,222,8,0,0,18,9,0,0,98,9,0,0,89,14,0,0,105,15,0,0,
    76,16,0,0,14,19,0,0,11,0,0,0,64,0,0,0);

  begin with Image do begin
    Name := 'as'; Path := Name+'.pas';
    Pool := 478; Procs := 28; Code := Procs;
    Multi := 1; Extra := 64;
    Globals := 28; SetLength(Imports,11);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 597;
    Imports[1].Target := 45;
    Imports[2].Target := 369;
    Imports[3].Target := 34;
    Imports[4].Target := 36;
    Imports[5].Target := 41;
    Imports[6].Target := 7;
    Imports[7].Target := 234;
    Imports[8].Target := 231;
    Imports[9].Target := 226;
    Imports[10].Target := 55;
  end end;

procedure Run595(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B112, B115, B116, B119, B125, B129, B135, B145, B150, B161, B180, B190, B195, B198, B203, B231, B240, B250, B258, B261;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      112: goto B112;
      115: goto B115;
      116: goto B116;
      119: goto B119;
      125: goto B125;
      129: goto B129;
      135: goto B135;
      145: goto B145;
      150: goto B150;
      161: goto B161;
      180: goto B180;
      190: goto B190;
      195: goto B195;
      198: goto B198;
      203: goto B203;
      231: goto B231;
      240: goto B240;
      250: goto B250;
      258: goto B258;
      261: goto B261;
    else D.Trap('invalid continuation') end;
  B112:
    D.SaveValues();
    D.Reserve(3);
    begin D.Step(115); goto B115 end;
  B115:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    begin D.Step(116); goto B116 end;
  B116:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := v1 div 4+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+7)] := v4;
    D.CopyWords(v4,v2,v3);
    begin D.Step(119); goto B119 end;
  B119:
    v1 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Global(10)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    begin D.Step(125); goto B125 end;
  B125:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(D.Frame^+10)] := v1;
    D.Words[D.Check(D.Frame^+11)] := 0;
    begin D.Step(129); goto B129 end;
  B129:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 < 40);
    if v2=0 then begin D.Step(180); goto B180 end else begin D.Step(135); goto B135 end;
  B135:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Global(4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 <> 30);
    if v5=0 then begin D.Step(180); goto B180 end else begin D.Step(145); goto B145 end;
  B145:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Global(5)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(161); goto B161 end else begin D.Step(150); goto B150 end;
  B150:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    if (v2<0) or (v2>255) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(36);
    v3 := D.Check(D.Frame^+11);
    Inc(D.Words[D.Check(v3)],1);
    begin D.Step(161); goto B161 end;
  B161:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Words[D.Global(3)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := D.Words[D.Global(4)];
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v3,v4)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v6);
    v7 := D.Check(D.Frame^+11);
    Inc(D.Words[D.Check(v7)],1);
    v8 := D.Check(D.Frame^+10);
    Inc(D.Words[D.Check(v8)],1);
    begin D.Step(129); goto B129 end;
  B180:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Global(4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 = 30);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(195); goto B195 end end else begin D.Step(190); goto B190 end;
  B190:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Global(5)];
    v3 := D.Check(Int64(v2)+20);
    v4 := Ord(v1 >= v3);
    D.ResultWord(v4);
    begin D.Step(195); goto B195 end;
  B195:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(203); goto B203 end else begin D.Step(198); goto B198 end;
  B198:
    v1 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(125); goto B125 end;
  B203:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    if (v2<0) or (v2>255) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    v3 := D.Pool()+1;
    v4 := D.Reserve(0);
    v5 := D.Words[D.Global(11)];
    D.Store(v5);
    v6 := D.Words[D.Global(9)];
    D.Store(v6);
    v7 := D.Words[D.Global(5)];
    v8 := D.Words[D.Global(10)];
    v9 := LongInt(Int64(v7) - (v8));
    D.Store(v9);
    v10 := D.Words[D.Check(D.Frame^+8)];
    D.Store(v10);
    D.ResultWord(v3);
    D.ResultWord(23);
    D.ResultWord(v4);
    D.ResultWord(3);
    PC := 231;
    D.Invoke(D.Target(6),12);
    Exit;
  B231:
    D.Release(4);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 240;
    D.Invoke(D.Target(6),12);
    Exit;
  B240:
    v1 := D.Pool()+7;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 250;
    D.Invoke(D.Target(6),12);
    Exit;
  B250:
    v1 := D.Global(12);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(12)];
    v3 := Ord(v2 >= 7);
    if v3=0 then begin D.Step(261); goto B261 end else begin D.Step(258); goto B258 end;
  B258:
    D.Finished^ := True;
    Exit;
  B261:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B262, B272, B276;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      262: goto B262;
      272: goto B272;
      276: goto B276;
    else D.Trap('invalid continuation') end;
  B262:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := v2 div 4+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+7)] := v4;
    D.CopyWords(v4,v1,v3);
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 272;
    D.Enter(1,D.Frame^);
    Exit;
  B272:
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B276:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B277, B287, B297, B307, B317, B327, B335, B337, B342, B345, B355, B368, B371, B383, B389, B392, B404, B410, B413, B425, B435, B437, B443, B446, B458, B468, B470, B476, B479, B491, B503, B515, B525, B527, B533, B536, B548, B558, B560, B567, B570, B582, B592, B594, B601, B604, B605, B608, B621, B624, B637, B639, B647, B649;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      277: goto B277;
      287: goto B287;
      297: goto B297;
      307: goto B307;
      317: goto B317;
      327: goto B327;
      335: goto B335;
      337: goto B337;
      342: goto B342;
      345: goto B345;
      355: goto B355;
      368: goto B368;
      371: goto B371;
      383: goto B383;
      389: goto B389;
      392: goto B392;
      404: goto B404;
      410: goto B410;
      413: goto B413;
      425: goto B425;
      435: goto B435;
      437: goto B437;
      443: goto B443;
      446: goto B446;
      458: goto B458;
      468: goto B468;
      470: goto B470;
      476: goto B476;
      479: goto B479;
      491: goto B491;
      503: goto B503;
      515: goto B515;
      525: goto B525;
      527: goto B527;
      533: goto B533;
      536: goto B536;
      548: goto B548;
      558: goto B558;
      560: goto B560;
      567: goto B567;
      570: goto B570;
      582: goto B582;
      592: goto B592;
      594: goto B594;
      601: goto B601;
      604: goto B604;
      605: goto B605;
      608: goto B608;
      621: goto B621;
      624: goto B624;
      637: goto B637;
      639: goto B639;
      647: goto B647;
      649: goto B649;
    else D.Trap('invalid continuation') end;
  B277:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+9;
    D.Words[D.Check(D.Frame^+7)] := v3;
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(287); goto B287 end;
  B287:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 = 37);
    if v4=0 then begin D.Step(345); goto B345 end else begin D.Step(297); goto B297 end;
  B297:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 = 98);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(335); goto B335 end end else begin D.Step(307); goto B307 end;
  B307:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 = 119);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(335); goto B335 end end else begin D.Step(317); goto B317 end;
  B317:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 = 100);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(335); goto B335 end end else begin D.Step(327); goto B327 end;
  B327:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 = 37);
    D.ResultWord(v4);
    begin D.Step(335); goto B335 end;
  B335:
    v1 := D.Argument();
    if v1=0 then begin D.Step(342); goto B342 end else begin D.Step(337); goto B337 end;
  B337:
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(287); goto B287 end;
  B342:
    v1 := -(1);
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B345:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 = 42);
    if v4=0 then begin D.Step(608); goto B608 end else begin D.Step(355); goto B355 end;
  B355:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := LongInt(Int64(v3) - (99));
    v5 := Ord((v4>=0) and (v4<=11));
    D.ResultWord(v4);
    if v5=0 then begin D.Step(604); goto B604 end else begin D.Step(368); goto B368 end;
  B368:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B371:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v2) + (1));
    if (v3<0) or (v3>15) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v3)];
    v5 := Ord(v4 = 113);
    if v5=0 then begin D.Step(389); goto B389 end else begin D.Step(383); goto B383 end;
  B383:
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],2);
    begin D.Step(287); goto B287 end;
  B389:
    v1 := -(1);
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B392:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v2) + (1));
    if (v3<0) or (v3>15) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v3)];
    v5 := Ord(v4 = 101);
    if v5=0 then begin D.Step(410); goto B410 end else begin D.Step(404); goto B404 end;
  B404:
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],2);
    begin D.Step(287); goto B287 end;
  B410:
    v1 := -(1);
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B413:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v2) + (1));
    if (v3<0) or (v3>15) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v3)];
    v5 := Ord(v4 = 115);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(435); goto B435 end end else begin D.Step(425); goto B425 end;
  B425:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v2) + (1));
    if (v3<0) or (v3>15) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v3)];
    v5 := Ord(v4 = 99);
    D.ResultWord(v5);
    begin D.Step(435); goto B435 end;
  B435:
    v1 := D.Argument();
    if v1=0 then begin D.Step(443); goto B443 end else begin D.Step(437); goto B437 end;
  B437:
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],2);
    begin D.Step(287); goto B287 end;
  B443:
    v1 := -(1);
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B446:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v2) + (1));
    if (v3<0) or (v3>15) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v3)];
    v5 := Ord(v4 = 115);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(468); goto B468 end end else begin D.Step(458); goto B458 end;
  B458:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v2) + (1));
    if (v3<0) or (v3>15) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v3)];
    v5 := Ord(v4 = 105);
    D.ResultWord(v5);
    begin D.Step(468); goto B468 end;
  B468:
    v1 := D.Argument();
    if v1=0 then begin D.Step(476); goto B476 end else begin D.Step(470); goto B470 end;
  B470:
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],2);
    begin D.Step(287); goto B287 end;
  B476:
    v1 := -(1);
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B479:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v2) + (1));
    if (v3<0) or (v3>15) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v3)];
    v5 := Ord(v4 = 115);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(525); goto B525 end end else begin D.Step(491); goto B491 end;
  B491:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v2) + (1));
    if (v3<0) or (v3>15) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v3)];
    v5 := Ord(v4 = 101);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(525); goto B525 end end else begin D.Step(503); goto B503 end;
  B503:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v2) + (1));
    if (v3<0) or (v3>15) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v3)];
    v5 := Ord(v4 = 111);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(525); goto B525 end end else begin D.Step(515); goto B515 end;
  B515:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v2) + (1));
    if (v3<0) or (v3>15) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v3)];
    v5 := Ord(v4 = 116);
    D.ResultWord(v5);
    begin D.Step(525); goto B525 end;
  B525:
    v1 := D.Argument();
    if v1=0 then begin D.Step(533); goto B533 end else begin D.Step(527); goto B527 end;
  B527:
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],2);
    begin D.Step(287); goto B287 end;
  B533:
    v1 := -(1);
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B536:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v2) + (1));
    if (v3<0) or (v3>15) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v3)];
    v5 := Ord(v4 = 116);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(558); goto B558 end end else begin D.Step(548); goto B548 end;
  B548:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v2) + (1));
    if (v3<0) or (v3>15) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v3)];
    v5 := Ord(v4 = 101);
    D.ResultWord(v5);
    begin D.Step(558); goto B558 end;
  B558:
    v1 := D.Argument();
    if v1=0 then begin D.Step(567); goto B567 end else begin D.Step(560); goto B560 end;
  B560:
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],2);
    begin D.Step(287); goto B287 end;
  B567:
    v1 := -(1);
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B570:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v2) + (1));
    if (v3<0) or (v3>15) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v3)];
    v5 := Ord(v4 = 115);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(592); goto B592 end end else begin D.Step(582); goto B582 end;
  B582:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v2) + (1));
    if (v3<0) or (v3>15) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v3)];
    v5 := Ord(v4 = 99);
    D.ResultWord(v5);
    begin D.Step(592); goto B592 end;
  B592:
    v1 := D.Argument();
    if v1=0 then begin D.Step(601); goto B601 end else begin D.Step(594); goto B594 end;
  B594:
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],2);
    begin D.Step(287); goto B287 end;
  B601:
    v1 := -(1);
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B604:
    v1 := D.Argument();
    begin D.Step(605); goto B605 end;
  B605:
    v1 := -(1);
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B608:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    if (v5<0) or (v5>15) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v4,v5)];
    v7 := Ord(v3 < v6);
    if v7=0 then begin D.Step(624); goto B624 end else begin D.Step(621); goto B621 end;
  B621:
    v1 := -(1);
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B624:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    if (v5<0) or (v5>15) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v4,v5)];
    v7 := Ord(v3 > v6);
    if v7=0 then begin D.Step(639); goto B639 end else begin D.Step(637); goto B637 end;
  B637:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B639:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(649); goto B649 end else begin D.Step(647); goto B647 end;
  B647:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B649:
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(287); goto B287 end;
  end;
  procedure Routine4;
  label B655, B665, B671, B676, B702, B708, B714, B721, B726, B733, B744;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      655: goto B655;
      665: goto B665;
      671: goto B671;
      676: goto B676;
      702: goto B702;
      708: goto B708;
      714: goto B714;
      721: goto B721;
      726: goto B726;
      733: goto B733;
      744: goto B744;
    else D.Trap('invalid continuation') end;
  B655:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v4 := D.Global(2);
    D.Words[D.Check(D.Frame^+7)] := v4;
    begin D.Step(665); goto B665 end;
  B665:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(702); goto B702 end else begin D.Step(671); goto B671 end;
  B671:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(8);
    PC := 676;
    D.Invoke(D.Target(2),8);
    Exit;
  B676:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(Int64(v2)+1)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(Int64(v4)+2)] := 2147483520;
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := LongInt(Int64(v6) + (3));
    v8 := D.Words[D.Check(D.Frame^+6)];
    D.ForwardWords(v7,v8,4);
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    v11 := D.Words[D.Check(D.Frame^+5)];
    if (v11<0) or (v11>2) then D.Trap('range');
    D.Words[D.Check(Int64(v10)+0)] := v11;
    v12 := D.Words[D.Check(D.Frame^+7)];
    v13 := D.Words[D.Check(Int64(v12)+0)];
    v14 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v13)+7)] := v14;
    D.ReturnFrame();
    Exit;
  B702:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (3));
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 708;
    D.Enter(3,D.Frame^);
    Exit;
  B708:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(721); goto B721 end else begin D.Step(714); goto B714 end;
  B714:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (2));
    D.Words[D.Check(D.Frame^+7)] := v3;
    begin D.Step(665); goto B665 end;
  B721:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(733); goto B733 end else begin D.Step(726); goto B726 end;
  B726:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (1));
    D.Words[D.Check(D.Frame^+7)] := v3;
    begin D.Step(665); goto B665 end;
  B733:
    v1 := D.Pool()+21;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(22);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 744;
    D.Enter(1,D.Frame^);
    Exit;
  B744:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B747, B754, B759, B761, B766, B772, B777, B782, B787;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      747: goto B747;
      754: goto B754;
      759: goto B759;
      761: goto B761;
      766: goto B766;
      772: goto B772;
      777: goto B777;
      782: goto B782;
      787: goto B787;
    else D.Trap('invalid continuation') end;
  B747:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Global(2)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(754); goto B754 end;
  B754:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(761); goto B761 end else begin D.Step(759); goto B759 end;
  B759:
    D.ResultWord(2147483520);
    D.ReturnFrame();
    Exit;
  B761:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (3));
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 766;
    D.Enter(3,D.Frame^);
    Exit;
  B766:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(777); goto B777 end else begin D.Step(772); goto B772 end;
  B772:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(754); goto B754 end;
  B777:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(787); goto B787 end else begin D.Step(782); goto B782 end;
  B782:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(754); goto B754 end;
  B787:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B789, B795, B796, B801, B807, B813, B823, B826, B844, B850, B855;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      789: goto B789;
      795: goto B795;
      796: goto B796;
      801: goto B801;
      807: goto B807;
      813: goto B813;
      823: goto B823;
      826: goto B826;
      844: goto B844;
      850: goto B850;
      855: goto B855;
    else D.Trap('invalid continuation') end;
  B789:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(796); goto B796 end else begin D.Step(795); goto B795 end;
  B795:
    D.ReturnFrame();
    Exit;
  B796:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 801;
    D.Enter(7,v3);
    Exit;
  B801:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(850); goto B850 end else begin D.Step(807); goto B807 end;
  B807:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2 >= 2);
    if v3=0 then begin D.Step(826); goto B826 end else begin D.Step(813); goto B813 end;
  B813:
    v1 := D.Pool()+27;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 823;
    D.Invoke(D.Target(6),12);
    Exit;
  B823:
    v1 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v1)+4)] := 0;
    begin D.Step(826); goto B826 end;
  B826:
    v1 := D.Pool()+28;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) + (3));
    D.Store(v4);
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    D.Store(v6);
    D.ResultWord(v1);
    D.ResultWord(17);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 844;
    D.Invoke(D.Target(6),12);
    Exit;
  B844:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (4));
    Inc(D.Words[D.Check(v2)],1);
    begin D.Step(850); goto B850 end;
  B850:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 855;
    D.Enter(7,v3);
    Exit;
  B855:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B856, B862, B867, B877, B879;
  var v1, v2: LongInt;
  begin
    case PC of
      856: goto B856;
      862: goto B862;
      867: goto B867;
      877: goto B877;
      879: goto B879;
    else D.Trap('invalid continuation') end;
  B856:
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+4)] := 0;
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    PC := 862;
    D.Enter(7,D.Frame^);
    Exit;
  B862:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 >= 2);
    if v2=0 then begin D.Step(879); goto B879 end else begin D.Step(867); goto B867 end;
  B867:
    v1 := D.Pool()+33;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 877;
    D.Invoke(D.Target(6),12);
    Exit;
  B877:
    D.Words[D.Check(D.Frame^+4)] := 0;
    begin D.Step(879); goto B879 end;
  B879:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B880, B893, B897, B905, B908;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      880: goto B880;
      893: goto B893;
      897: goto B897;
      905: goto B905;
      908: goto B908;
    else D.Trap('invalid continuation') end;
  B880:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Global(3)];
    v4 := D.Words[D.Global(4)];
    v5 := D.Global(5);
    v6 := D.Check(D.Frame^+5);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 893;
    D.Invoke(D.Target(8),15);
    Exit;
  B893:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(908); goto B908 end else begin D.Step(897); goto B897 end;
  B897:
    v1 := D.Pool()+34;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(15);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 905;
    D.Enter(1,D.Frame^);
    Exit;
  B905:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    begin D.Step(908); goto B908 end;
  B908:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B909, B914, B924, B929;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      909: goto B909;
      914: goto B914;
      924: goto B924;
      929: goto B929;
    else D.Trap('invalid continuation') end;
  B909:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(4)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(929); goto B929 end else begin D.Step(914); goto B914 end;
  B914:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Global(5)];
    v3 := D.Words[D.Global(4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 = 32);
    if v5=0 then begin D.Step(929); goto B929 end else begin D.Step(924); goto B924 end;
  B924:
    v1 := D.Global(5);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(909); goto B909 end;
  B929:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B930, B943, B951, B953, B963, B971, B973, B975, B1001, B1009, B1011, B1021, B1029, B1031, B1041, B1049, B1051, B1059, B1062, B1069;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      930: goto B930;
      943: goto B943;
      951: goto B951;
      953: goto B953;
      963: goto B963;
      971: goto B971;
      973: goto B973;
      975: goto B975;
      1001: goto B1001;
      1009: goto B1009;
      1011: goto B1011;
      1021: goto B1021;
      1029: goto B1029;
      1031: goto B1031;
      1041: goto B1041;
      1049: goto B1049;
      1051: goto B1051;
      1059: goto B1059;
      1062: goto B1062;
      1069: goto B1069;
    else D.Trap('invalid continuation') end;
  B930:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(3)];
    v3 := D.Words[D.Global(5)];
    v4 := D.Words[D.Global(4)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v2,v3)];
    v6 := Ord(v5 >= 65);
    if v6=0 then begin D.ResultWord(0); begin D.Step(951); goto B951 end end else begin D.Step(943); goto B943 end;
  B943:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Global(5)];
    v3 := D.Words[D.Global(4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 <= 90);
    D.ResultWord(v5);
    begin D.Step(951); goto B951 end;
  B951:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(971); goto B971 end end else begin D.Step(953); goto B953 end;
  B953:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Global(5)];
    v3 := D.Words[D.Global(4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 >= 97);
    if v5=0 then begin D.Step(1069); goto B1069 end else begin D.Step(963); goto B963 end;
  B963:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Global(5)];
    v3 := D.Words[D.Global(4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 <= 122);
    D.ResultWord(v5);
    begin D.Step(971); goto B971 end;
  B971:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1069); goto B1069 end else begin D.Step(973); goto B973 end;
  B973:
    D.Words[D.Check(D.Frame^+5)] := 0;
    begin D.Step(975); goto B975 end;
  B975:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := D.Words[D.Global(3)];
    v4 := D.Words[D.Global(5)];
    v5 := D.Words[D.Global(4)];
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v3,v4)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v6);
    v7 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v7)],1);
    v8 := D.Global(5);
    Inc(D.Words[D.Check(v8)],1);
    v9 := D.Words[D.Global(3)];
    v10 := D.Words[D.Global(5)];
    v11 := D.Words[D.Global(4)];
    if (v10<0) or (v10>v11) then D.Trap('range');
    v12 := D.Bytes[D.ByteIndex(v9,v10)];
    v13 := Ord(v12 >= 65);
    if v13=0 then begin D.ResultWord(0); begin D.Step(1009); goto B1009 end end else begin D.Step(1001); goto B1001 end;
  B1001:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Global(5)];
    v3 := D.Words[D.Global(4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 <= 90);
    D.ResultWord(v5);
    begin D.Step(1009); goto B1009 end;
  B1009:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(1059); goto B1059 end end else begin D.Step(1011); goto B1011 end;
  B1011:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Global(5)];
    v3 := D.Words[D.Global(4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 >= 97);
    if v5=0 then begin D.ResultWord(0); begin D.Step(1029); goto B1029 end end else begin D.Step(1021); goto B1021 end;
  B1021:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Global(5)];
    v3 := D.Words[D.Global(4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 <= 122);
    D.ResultWord(v5);
    begin D.Step(1029); goto B1029 end;
  B1029:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(1059); goto B1059 end end else begin D.Step(1031); goto B1031 end;
  B1031:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Global(5)];
    v3 := D.Words[D.Global(4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 >= 48);
    if v5=0 then begin D.ResultWord(0); begin D.Step(1049); goto B1049 end end else begin D.Step(1041); goto B1041 end;
  B1041:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Global(5)];
    v3 := D.Words[D.Global(4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 <= 57);
    D.ResultWord(v5);
    begin D.Step(1049); goto B1049 end;
  B1049:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(1059); goto B1059 end end else begin D.Step(1051); goto B1051 end;
  B1051:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Global(5)];
    v3 := D.Words[D.Global(4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 = 95);
    D.ResultWord(v5);
    begin D.Step(1059); goto B1059 end;
  B1059:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(975); goto B975 end else begin D.Step(1062); goto B1062 end;
  B1062:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>15) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    D.ReturnFrame();
    Exit;
  B1069:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+38;
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B1076, B1085, B1095, B1105, B1107, B1108, B1118, B1126, B1128, B1138, B1146, B1148, B1150, B1155, B1161, B1163, B1169, B1179, B1184, B1190, B1201, B1206, B1211, B1220;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1076: goto B1076;
      1085: goto B1085;
      1095: goto B1095;
      1105: goto B1105;
      1107: goto B1107;
      1108: goto B1108;
      1118: goto B1118;
      1126: goto B1126;
      1128: goto B1128;
      1138: goto B1138;
      1146: goto B1146;
      1148: goto B1148;
      1150: goto B1150;
      1155: goto B1155;
      1161: goto B1161;
      1163: goto B1163;
      1169: goto B1169;
      1179: goto B1179;
      1184: goto B1184;
      1190: goto B1190;
      1201: goto B1201;
      1206: goto B1206;
      1211: goto B1211;
      1220: goto B1220;
    else D.Trap('invalid continuation') end;
  B1076:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    PC := 1085;
    D.Enter(9,D.Frame^);
    Exit;
  B1085:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Global(5)];
    v3 := D.Words[D.Global(4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 >= 48);
    if v5=0 then begin D.Step(1108); goto B1108 end else begin D.Step(1095); goto B1095 end;
  B1095:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Global(5)];
    v3 := D.Words[D.Global(4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 <= 57);
    if v5=0 then begin D.Step(1108); goto B1108 end else begin D.Step(1105); goto B1105 end;
  B1105:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1107;
    D.Enter(8,D.Frame^);
    Exit;
  B1107:
    D.ReturnFrame();
    Exit;
  B1108:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Global(5)];
    v3 := D.Words[D.Global(4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 >= 65);
    if v5=0 then begin D.ResultWord(0); begin D.Step(1126); goto B1126 end end else begin D.Step(1118); goto B1118 end;
  B1118:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Global(5)];
    v3 := D.Words[D.Global(4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 <= 90);
    D.ResultWord(v5);
    begin D.Step(1126); goto B1126 end;
  B1126:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(1146); goto B1146 end end else begin D.Step(1128); goto B1128 end;
  B1128:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Global(5)];
    v3 := D.Words[D.Global(4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 >= 97);
    if v5=0 then begin D.Step(1211); goto B1211 end else begin D.Step(1138); goto B1138 end;
  B1138:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Global(5)];
    v3 := D.Words[D.Global(4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 <= 122);
    D.ResultWord(v5);
    begin D.Step(1146); goto B1146 end;
  B1146:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1211); goto B1211 end else begin D.Step(1148); goto B1148 end;
  B1148:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 1150;
    D.Enter(10,D.Frame^);
    Exit;
  B1150:
    v1 := D.Words[D.Global(6)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(1161); goto B1161 end else begin D.Step(1155); goto B1155 end;
  B1155:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(11),4);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ReturnFrame();
    Exit;
  B1161:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 1163;
    D.Enter(5,D.Frame^);
    Exit;
  B1163:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(1184); goto B1184 end else begin D.Step(1169); goto B1169 end;
  B1169:
    v1 := D.Pool()+39;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(13);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1179;
    D.Enter(1,D.Frame^);
    Exit;
  B1179:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    begin D.Step(1184); goto B1184 end;
  B1184:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 1);
    if v3=0 then begin D.Step(1206); goto B1206 end else begin D.Step(1190); goto B1190 end;
  B1190:
    v1 := D.Pool()+43;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(17);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1201;
    D.Enter(1,D.Frame^);
    Exit;
  B1201:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    begin D.Step(1206); goto B1206 end;
  B1206:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.ReturnFrame();
    Exit;
  B1211:
    v1 := D.Pool()+48;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(18);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1220;
    D.Enter(1,D.Frame^);
    Exit;
  B1220:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B1224, B1226, B1236, B1241, B1242, B1252, B1257, B1263, B1265;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1224: goto B1224;
      1226: goto B1226;
      1236: goto B1236;
      1241: goto B1241;
      1242: goto B1242;
      1252: goto B1252;
      1257: goto B1257;
      1263: goto B1263;
      1265: goto B1265;
    else D.Trap('invalid continuation') end;
  B1224:
    v1 := D.Argument();
    D.Store(v1);
    PC := 1226;
    D.Enter(9,D.Frame^);
    Exit;
  B1226:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Global(5)];
    v3 := D.Words[D.Global(4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 = 43);
    if v5=0 then begin D.Step(1242); goto B1242 end else begin D.Step(1236); goto B1236 end;
  B1236:
    v1 := D.Global(5);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 1241;
    D.Enter(11,D.Frame^);
    Exit;
  B1241:
    D.ReturnFrame();
    Exit;
  B1242:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Global(5)];
    v3 := D.Words[D.Global(4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 = 45);
    if v5=0 then begin D.Step(1263); goto B1263 end else begin D.Step(1252); goto B1252 end;
  B1252:
    v1 := D.Global(5);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 1257;
    D.Enter(11,D.Frame^);
    Exit;
  B1257:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := -(v2);
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.ReturnFrame();
    Exit;
  B1263:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1265;
    D.Enter(11,D.Frame^);
    Exit;
  B1265:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B1266, B1271, B1272, B1282, B1288, B1296, B1306, B1312, B1320;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1266: goto B1266;
      1271: goto B1271;
      1272: goto B1272;
      1282: goto B1282;
      1288: goto B1288;
      1296: goto B1296;
      1306: goto B1306;
      1312: goto B1312;
      1320: goto B1320;
    else D.Trap('invalid continuation') end;
  B1266:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 1271;
    D.Enter(12,D.Frame^);
    Exit;
  B1271:
    PC := 1272;
    D.Enter(9,D.Frame^);
    Exit;
  B1272:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Global(5)];
    v3 := D.Words[D.Global(4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 = 43);
    if v5=0 then begin D.Step(1296); goto B1296 end else begin D.Step(1282); goto B1282 end;
  B1282:
    v1 := D.Global(5);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Check(D.Frame^+5);
    D.ResultWord(v2);
    PC := 1288;
    D.Enter(12,D.Frame^);
    Exit;
  B1288:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v2) + (v3));
    D.Words[D.Check(Int64(v1)+0)] := v4;
    begin D.Step(1271); goto B1271 end;
  B1296:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Global(5)];
    v3 := D.Words[D.Global(4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 = 45);
    if v5=0 then begin D.Step(1320); goto B1320 end else begin D.Step(1306); goto B1306 end;
  B1306:
    v1 := D.Global(5);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Check(D.Frame^+5);
    D.ResultWord(v2);
    PC := 1312;
    D.Enter(12,D.Frame^);
    Exit;
  B1312:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v2) - (v3));
    D.Words[D.Check(Int64(v1)+0)] := v4;
    begin D.Step(1271); goto B1271 end;
  B1320:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B1321, B1323, B1332, B1336, B1346;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1321: goto B1321;
      1323: goto B1323;
      1332: goto B1332;
      1336: goto B1336;
      1346: goto B1346;
    else D.Trap('invalid continuation') end;
  B1321:
    v1 := D.Argument();
    D.Store(v1);
    PC := 1323;
    D.Enter(9,D.Frame^);
    Exit;
  B1323:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Global(5)];
    v3 := D.Words[D.Global(4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := Ord(v4 = v5);
    if v6=0 then begin D.Step(1336); goto B1336 end else begin D.Step(1332); goto B1332 end;
  B1332:
    v1 := D.Global(5);
    Inc(D.Words[D.Check(v1)],1);
    D.ReturnFrame();
    Exit;
  B1336:
    v1 := D.Pool()+53;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(13);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1346;
    D.Enter(1,D.Frame^);
    Exit;
  B1346:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B1349, B1356, B1360, B1368, B1374, B1376, B1384, B1392, B1398, B1427, B1435, B1459, B1471, B1478, B1499, B1502, B1503, B1514, B1521, B1529, B1537, B1545, B1551, B1582, B1583, B1591, B1617, B1618, B1626, B1652, B1653, B1661, B1687, B1688, B1693, B1696, B1698, B1726, B1731, B1739, B1744, B1752, B1757, B1768, B1770, B1773, B1774;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      1349: goto B1349;
      1356: goto B1356;
      1360: goto B1360;
      1368: goto B1368;
      1374: goto B1374;
      1376: goto B1376;
      1384: goto B1384;
      1392: goto B1392;
      1398: goto B1398;
      1427: goto B1427;
      1435: goto B1435;
      1459: goto B1459;
      1471: goto B1471;
      1478: goto B1478;
      1499: goto B1499;
      1502: goto B1502;
      1503: goto B1503;
      1514: goto B1514;
      1521: goto B1521;
      1529: goto B1529;
      1537: goto B1537;
      1545: goto B1545;
      1551: goto B1551;
      1582: goto B1582;
      1583: goto B1583;
      1591: goto B1591;
      1617: goto B1617;
      1618: goto B1618;
      1626: goto B1626;
      1652: goto B1652;
      1653: goto B1653;
      1661: goto B1661;
      1687: goto B1687;
      1688: goto B1688;
      1693: goto B1693;
      1696: goto B1696;
      1698: goto B1698;
      1726: goto B1726;
      1731: goto B1731;
      1739: goto B1739;
      1744: goto B1744;
      1752: goto B1752;
      1757: goto B1757;
      1768: goto B1768;
      1770: goto B1770;
      1773: goto B1773;
      1774: goto B1774;
    else D.Trap('invalid continuation') end;
  B1349:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+5)] := v2;
    PC := 1356;
    D.Enter(9,D.Frame^);
    Exit;
  B1356:
    v1 := D.Words[D.Global(5)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    PC := 1360;
    D.Enter(10,D.Frame^);
    Exit;
  B1360:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    v3 := Ord(v2 = 114);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(1374); goto B1374 end end else begin D.Step(1368); goto B1368 end;
  B1368:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    v3 := Ord(v2 = 102);
    D.ResultWord(v3);
    begin D.Step(1374); goto B1374 end;
  B1374:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1427); goto B1427 end else begin D.Step(1376); goto B1376 end;
  B1376:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Bytes[D.ByteIndex(v1,1)];
    v3 := Ord(v2 >= 48);
    if v3=0 then begin D.Step(1427); goto B1427 end else begin D.Step(1384); goto B1384 end;
  B1384:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Bytes[D.ByteIndex(v1,1)];
    v3 := Ord(v2 <= 55);
    if v3=0 then begin D.Step(1427); goto B1427 end else begin D.Step(1392); goto B1392 end;
  B1392:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Bytes[D.ByteIndex(v1,2)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1427); goto B1427 end else begin D.Step(1398); goto B1398 end;
  B1398:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v2)+1)] := 0;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Bytes[D.ByteIndex(v4,1)];
    v6 := LongInt(Int64(v5) - (48));
    D.Words[D.Check(Int64(v3)+2)] := v6;
    v7 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v7)+3)] := 0;
    v8 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v8)+4)] := 0;
    v9 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v9)+5)] := 0;
    v10 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v10)+6)] := 0;
    D.ReturnFrame();
    Exit;
  B1427:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+57;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(1459); goto B1459 end else begin D.Step(1435); goto B1435 end;
  B1435:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    D.Words[D.Check(Int64(v1)+0)] := 10;
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v2)+1)] := 0;
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v3)+2)] := 0;
    v4 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v4)+3)] := 0;
    v5 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v5)+4)] := 0;
    v6 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v6)+5)] := 0;
    v7 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v7)+6)] := 0;
    D.ReturnFrame();
    Exit;
  B1459:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Global(5)] := v1;
    v2 := D.Words[D.Global(3)];
    v3 := D.Words[D.Global(5)];
    v4 := D.Words[D.Global(4)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v2,v3)];
    v6 := Ord(v5 = 36);
    if v6=0 then begin D.Step(1499); goto B1499 end else begin D.Step(1471); goto B1471 end;
  B1471:
    v1 := D.Global(5);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (4));
    D.ResultWord(v3);
    PC := 1478;
    D.Enter(13,D.Frame^);
    Exit;
  B1478:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    D.Words[D.Check(Int64(v1)+0)] := 7;
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v2)+1)] := 0;
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v3)+2)] := 0;
    v4 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v4)+3)] := 0;
    v5 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v5)+5)] := 0;
    v6 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v6)+6)] := 0;
    D.ReturnFrame();
    Exit;
  B1499:
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    PC := 1502;
    D.Enter(13,D.Frame^);
    Exit;
  B1502:
    PC := 1503;
    D.Enter(9,D.Frame^);
    Exit;
  B1503:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Global(5)];
    v3 := D.Words[D.Global(4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 = 40);
    if v5=0 then begin D.Step(1774); goto B1774 end else begin D.Step(1514); goto B1514 end;
  B1514:
    v1 := D.Global(5);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(5)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    PC := 1521;
    D.Enter(10,D.Frame^);
    Exit;
  B1521:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    v3 := Ord(v2 = 114);
    if v3=0 then begin D.Step(1583); goto B1583 end else begin D.Step(1529); goto B1529 end;
  B1529:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Bytes[D.ByteIndex(v1,1)];
    v3 := Ord(v2 >= 48);
    if v3=0 then begin D.Step(1583); goto B1583 end else begin D.Step(1537); goto B1537 end;
  B1537:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Bytes[D.ByteIndex(v1,1)];
    v3 := Ord(v2 <= 55);
    if v3=0 then begin D.Step(1583); goto B1583 end else begin D.Step(1545); goto B1545 end;
  B1545:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Bytes[D.ByteIndex(v1,2)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1583); goto B1583 end else begin D.Step(1551); goto B1551 end;
  B1551:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    D.Words[D.Check(Int64(v1)+0)] := 3;
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v2)+1)] := 0;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Bytes[D.ByteIndex(v4,1)];
    v6 := LongInt(Int64(v5) - (48));
    D.Words[D.Check(Int64(v3)+2)] := v6;
    v7 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v7)+3)] := 0;
    v8 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v8)+4)] := 0;
    v9 := D.Words[D.Check(D.Frame^+9)];
    v10 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v9)+5)] := v10;
    v11 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v11)+6)] := 0;
    D.ResultWord(41);
    PC := 1582;
    D.Enter(14,D.Frame^);
    Exit;
  B1582:
    D.ReturnFrame();
    Exit;
  B1583:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+58;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(1618); goto B1618 end else begin D.Step(1591); goto B1591 end;
  B1591:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    D.Words[D.Check(Int64(v1)+0)] := 11;
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v2)+1)] := 0;
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v3)+2)] := 0;
    v4 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v4)+3)] := 0;
    v5 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v5)+4)] := 0;
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v6)+5)] := v7;
    v8 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v8)+6)] := 0;
    D.ResultWord(41);
    PC := 1617;
    D.Enter(14,D.Frame^);
    Exit;
  B1617:
    D.ReturnFrame();
    Exit;
  B1618:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+59;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(1653); goto B1653 end else begin D.Step(1626); goto B1626 end;
  B1626:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    D.Words[D.Check(Int64(v1)+0)] := 13;
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v2)+1)] := 0;
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v3)+2)] := 0;
    v4 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v4)+3)] := 0;
    v5 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v5)+4)] := 0;
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v6)+5)] := v7;
    v8 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v8)+6)] := 0;
    D.ResultWord(41);
    PC := 1652;
    D.Enter(14,D.Frame^);
    Exit;
  B1652:
    D.ReturnFrame();
    Exit;
  B1653:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+60;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(1688); goto B1688 end else begin D.Step(1661); goto B1661 end;
  B1661:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    D.Words[D.Check(Int64(v1)+0)] := 14;
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v2)+1)] := 0;
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v3)+2)] := 0;
    v4 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v4)+3)] := 0;
    v5 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v5)+4)] := 0;
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v6)+5)] := v7;
    v8 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v8)+6)] := 0;
    D.ResultWord(41);
    PC := 1687;
    D.Enter(14,D.Frame^);
    Exit;
  B1687:
    D.ReturnFrame();
    Exit;
  B1688:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Global(5)] := v1;
    v2 := D.Check(D.Frame^+8);
    D.ResultWord(v2);
    PC := 1693;
    D.Enter(13,D.Frame^);
    Exit;
  B1693:
    D.ResultWord(40);
    PC := 1696;
    D.Enter(14,D.Frame^);
    Exit;
  B1696:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 1698;
    D.Enter(10,D.Frame^);
    Exit;
  B1698:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    D.Words[D.Check(Int64(v1)+1)] := 0;
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v2)+2)] := 0;
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v3)+3)] := 0;
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v4)+4)] := v5;
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v6)+5)] := v7;
    v8 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v8)+6)] := 0;
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Pool()+61;
    D.CompareText(v9,v10,v11,v12);
    v13 := Ord(v11 = v12);
    if v13=0 then begin D.Step(1731); goto B1731 end else begin D.Step(1726); goto B1726 end;
  B1726:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 4;
    begin D.Step(1770); goto B1770 end;
  B1731:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+62;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(1744); goto B1744 end else begin D.Step(1739); goto B1739 end;
  B1739:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 5;
    begin D.Step(1770); goto B1770 end;
  B1744:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+63;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(1757); goto B1757 end else begin D.Step(1752); goto B1752 end;
  B1752:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 6;
    begin D.Step(1770); goto B1770 end;
  B1757:
    v1 := D.Pool()+64;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(20);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1768;
    D.Enter(2,D.Frame^);
    Exit;
  B1768:
    D.Release(1);
    begin D.Step(1770); goto B1770 end;
  B1770:
    D.ResultWord(41);
    PC := 1773;
    D.Enter(14,D.Frame^);
    Exit;
  B1773:
    D.ReturnFrame();
    Exit;
  B1774:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    D.Words[D.Check(Int64(v1)+0)] := 8;
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v2)+1)] := 0;
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v3)+2)] := 0;
    v4 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v4)+3)] := 0;
    v5 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v5)+4)] := 0;
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v6)+5)] := v7;
    v8 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v8)+6)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B1798, B1801, B1802, B1812, B1816, B1826, B1838, B1848, B1850, B1859, B1864, B1880, B1883, B1884, B1894, B1899, B1909, B1914, B1924, B1929, B1939, B1944, B1952, B1955, B1958;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      1798: goto B1798;
      1801: goto B1801;
      1802: goto B1802;
      1812: goto B1812;
      1816: goto B1816;
      1826: goto B1826;
      1838: goto B1838;
      1848: goto B1848;
      1850: goto B1850;
      1859: goto B1859;
      1864: goto B1864;
      1880: goto B1880;
      1883: goto B1883;
      1884: goto B1884;
      1894: goto B1894;
      1899: goto B1899;
      1909: goto B1909;
      1914: goto B1914;
      1924: goto B1924;
      1929: goto B1929;
      1939: goto B1939;
      1944: goto B1944;
      1952: goto B1952;
      1955: goto B1955;
      1958: goto B1958;
    else D.Trap('invalid continuation') end;
  B1798:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 1801;
    D.Enter(15,D.Frame^);
    Exit;
  B1801:
    PC := 1802;
    D.Enter(9,D.Frame^);
    Exit;
  B1802:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Global(5)];
    v3 := D.Words[D.Global(4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 = 91);
    if v5=0 then begin D.Step(1958); goto B1958 end else begin D.Step(1812); goto B1812 end;
  B1812:
    v1 := D.Global(5);
    Inc(D.Words[D.Check(v1)],1);
    PC := 1816;
    D.Enter(9,D.Frame^);
    Exit;
  B1816:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Global(5)];
    v3 := D.Words[D.Global(4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 <> 114);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(1848); goto B1848 end end else begin D.Step(1826); goto B1826 end;
  B1826:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Global(5)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Global(4)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v1,v3)];
    v6 := Ord(v5 < 48);
    if v6<>0 then begin D.ResultWord(1); begin D.Step(1848); goto B1848 end end else begin D.Step(1838); goto B1838 end;
  B1838:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Global(5)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Global(4)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v1,v3)];
    v6 := Ord(v5 > 55);
    D.ResultWord(v6);
    begin D.Step(1848); goto B1848 end;
  B1848:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1864); goto B1864 end else begin D.Step(1850); goto B1850 end;
  B1850:
    v1 := D.Pool()+70;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(22);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1859;
    D.Enter(1,D.Frame^);
    Exit;
  B1859:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+3)] := 0;
    begin D.Step(1880); goto B1880 end;
  B1864:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(3)];
    v3 := D.Words[D.Global(5)];
    v4 := LongInt(Int64(v3) + (1));
    v5 := D.Words[D.Global(4)];
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v2,v4)];
    v7 := LongInt(Int64(v6) - (48));
    D.Words[D.Check(Int64(v1)+3)] := v7;
    v8 := D.Global(5);
    Inc(D.Words[D.Check(v8)],2);
    begin D.Step(1880); goto B1880 end;
  B1880:
    D.ResultWord(58);
    PC := 1883;
    D.Enter(14,D.Frame^);
    Exit;
  B1883:
    PC := 1884;
    D.Enter(9,D.Frame^);
    Exit;
  B1884:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Global(5)];
    v3 := D.Words[D.Global(4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 = 98);
    if v5=0 then begin D.Step(1899); goto B1899 end else begin D.Step(1894); goto B1894 end;
  B1894:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+1)] := 1;
    begin D.Step(1955); goto B1955 end;
  B1899:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Global(5)];
    v3 := D.Words[D.Global(4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 = 119);
    if v5=0 then begin D.Step(1914); goto B1914 end else begin D.Step(1909); goto B1909 end;
  B1909:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+1)] := 2;
    begin D.Step(1955); goto B1955 end;
  B1914:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Global(5)];
    v3 := D.Words[D.Global(4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 = 100);
    if v5=0 then begin D.Step(1929); goto B1929 end else begin D.Step(1924); goto B1924 end;
  B1924:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+1)] := 3;
    begin D.Step(1955); goto B1955 end;
  B1929:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Global(5)];
    v3 := D.Words[D.Global(4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 = 113);
    if v5=0 then begin D.Step(1944); goto B1944 end else begin D.Step(1939); goto B1939 end;
  B1939:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+1)] := 4;
    begin D.Step(1955); goto B1955 end;
  B1944:
    v1 := D.Pool()+76;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(13);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1952;
    D.Enter(1,D.Frame^);
    Exit;
  B1952:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+1)] := 1;
    begin D.Step(1955); goto B1955 end;
  B1955:
    v1 := D.Global(5);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(1958); goto B1958 end;
  B1958:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B1959, B1961, B1971, B1983, B1995, B2012, B2021;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      1959: goto B1959;
      1961: goto B1961;
      1971: goto B1971;
      1983: goto B1983;
      1995: goto B1995;
      2012: goto B2012;
      2021: goto B2021;
    else D.Trap('invalid continuation') end;
  B1959:
    v1 := D.Argument();
    D.Store(v1);
    PC := 1961;
    D.Enter(9,D.Frame^);
    Exit;
  B1961:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Global(5)];
    v3 := D.Words[D.Global(4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 = 114);
    if v5=0 then begin D.Step(2012); goto B2012 end else begin D.Step(1971); goto B1971 end;
  B1971:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Global(5)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Global(4)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v1,v3)];
    v6 := Ord(v5 >= 48);
    if v6=0 then begin D.Step(2012); goto B2012 end else begin D.Step(1983); goto B1983 end;
  B1983:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Global(5)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Global(4)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v1,v3)];
    v6 := Ord(v5 <= 55);
    if v6=0 then begin D.Step(2012); goto B2012 end else begin D.Step(1995); goto B1995 end;
  B1995:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(3)];
    v3 := D.Words[D.Global(5)];
    v4 := LongInt(Int64(v3) + (1));
    v5 := D.Words[D.Global(4)];
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v2,v4)];
    v7 := LongInt(Int64(v6) - (48));
    D.Words[D.Check(Int64(v1)+0)] := v7;
    v8 := D.Global(5);
    Inc(D.Words[D.Check(v8)],2);
    D.ReturnFrame();
    Exit;
  B2012:
    v1 := D.Pool()+80;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(22);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2021;
    D.Enter(1,D.Frame^);
    Exit;
  B2021:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B2025, B2032, B2034, B2042, B2046, B2054, B2058, B2066, B2070, B2078, B2082, B2090, B2094, B2102, B2106, B2114, B2118, B2127;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      2025: goto B2025;
      2032: goto B2032;
      2034: goto B2034;
      2042: goto B2042;
      2046: goto B2046;
      2054: goto B2054;
      2058: goto B2058;
      2066: goto B2066;
      2070: goto B2070;
      2078: goto B2078;
      2082: goto B2082;
      2090: goto B2090;
      2094: goto B2094;
      2102: goto B2102;
      2106: goto B2106;
      2114: goto B2114;
      2118: goto B2118;
      2127: goto B2127;
    else D.Trap('invalid continuation') end;
  B2025:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+5)] := v2;
    PC := 2032;
    D.Enter(9,D.Frame^);
    Exit;
  B2032:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 2034;
    D.Enter(10,D.Frame^);
    Exit;
  B2034:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+86;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(2046); goto B2046 end else begin D.Step(2042); goto B2042 end;
  B2042:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B2046:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+88;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(2058); goto B2058 end else begin D.Step(2054); goto B2054 end;
  B2054:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 8;
    D.ReturnFrame();
    Exit;
  B2058:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+89;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(2070); goto B2070 end else begin D.Step(2066); goto B2066 end;
  B2066:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 9;
    D.ReturnFrame();
    Exit;
  B2070:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+90;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(2082); goto B2082 end else begin D.Step(2078); goto B2078 end;
  B2078:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 10;
    D.ReturnFrame();
    Exit;
  B2082:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+91;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(2094); goto B2094 end else begin D.Step(2090); goto B2090 end;
  B2090:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 13;
    D.ReturnFrame();
    Exit;
  B2094:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+92;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(2106); goto B2106 end else begin D.Step(2102); goto B2102 end;
  B2102:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 14;
    D.ReturnFrame();
    Exit;
  B2106:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+94;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(2118); goto B2118 end else begin D.Step(2114); goto B2114 end;
  B2114:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 15;
    D.ReturnFrame();
    Exit;
  B2118:
    v1 := D.Pool()+95;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(26);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2127;
    D.Enter(1,D.Frame^);
    Exit;
  B2127:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B2131, B2138, B2140, B2148, B2152, B2160, B2164, B2172, B2176, B2184, B2188, B2196, B2200, B2208, B2212, B2220, B2224, B2232, B2236, B2244, B2248, B2256, B2260, B2269;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      2131: goto B2131;
      2138: goto B2138;
      2140: goto B2140;
      2148: goto B2148;
      2152: goto B2152;
      2160: goto B2160;
      2164: goto B2164;
      2172: goto B2172;
      2176: goto B2176;
      2184: goto B2184;
      2188: goto B2188;
      2196: goto B2196;
      2200: goto B2200;
      2208: goto B2208;
      2212: goto B2212;
      2220: goto B2220;
      2224: goto B2224;
      2232: goto B2232;
      2236: goto B2236;
      2244: goto B2244;
      2248: goto B2248;
      2256: goto B2256;
      2260: goto B2260;
      2269: goto B2269;
    else D.Trap('invalid continuation') end;
  B2131:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+5)] := v2;
    PC := 2138;
    D.Enter(9,D.Frame^);
    Exit;
  B2138:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 2140;
    D.Enter(10,D.Frame^);
    Exit;
  B2140:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+102;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(2152); goto B2152 end else begin D.Step(2148); goto B2148 end;
  B2148:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B2152:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+104;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(2164); goto B2164 end else begin D.Step(2160); goto B2160 end;
  B2160:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    D.ReturnFrame();
    Exit;
  B2164:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+106;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(2176); goto B2176 end else begin D.Step(2172); goto B2172 end;
  B2172:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 4;
    D.ReturnFrame();
    Exit;
  B2176:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+107;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(2188); goto B2188 end else begin D.Step(2184); goto B2184 end;
  B2184:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 5;
    D.ReturnFrame();
    Exit;
  B2188:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+108;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(2200); goto B2200 end else begin D.Step(2196); goto B2196 end;
  B2196:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 8;
    D.ReturnFrame();
    Exit;
  B2200:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+109;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(2212); goto B2212 end else begin D.Step(2208); goto B2208 end;
  B2208:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 10;
    D.ReturnFrame();
    Exit;
  B2212:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+110;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(2224); goto B2224 end else begin D.Step(2220); goto B2220 end;
  B2220:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 11;
    D.ReturnFrame();
    Exit;
  B2224:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+112;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(2236); goto B2236 end else begin D.Step(2232); goto B2232 end;
  B2232:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 12;
    D.ReturnFrame();
    Exit;
  B2236:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+114;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(2248); goto B2248 end else begin D.Step(2244); goto B2244 end;
  B2244:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 13;
    D.ReturnFrame();
    Exit;
  B2248:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+116;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(2260); goto B2260 end else begin D.Step(2256); goto B2256 end;
  B2256:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 15;
    D.ReturnFrame();
    Exit;
  B2260:
    v1 := D.Pool()+117;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(26);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2269;
    D.Enter(1,D.Frame^);
    Exit;
  B2269:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B2270, B2282, B2285, B2292, B2295, B2299, B2301, B2305, B2307, B2311, B2313, B2317;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      2270: goto B2270;
      2282: goto B2282;
      2285: goto B2285;
      2292: goto B2292;
      2295: goto B2295;
      2299: goto B2299;
      2301: goto B2301;
      2305: goto B2305;
      2307: goto B2307;
      2311: goto B2311;
      2313: goto B2313;
      2317: goto B2317;
    else D.Trap('invalid continuation') end;
  B2270:
    D.Reserve(1);
    v1 := D.Pool()+124;
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+12)];
    v4 := Ord(v3 > 0);
    if v4=0 then begin D.Step(2285); goto B2285 end else begin D.Step(2282); goto B2282 end;
  B2282:
    D.ResultWord(44);
    PC := 2285;
    D.Enter(14,D.Frame^);
    Exit;
  B2285:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+12)];
    v3 := Ord((v2>=0) and (v2<=2));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(2313); goto B2313 end else begin D.Step(2292); goto B2292 end;
  B2292:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B2295:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    D.ResultWord(v2);
    PC := 2299;
    D.Enter(16,D.Frame^);
    Exit;
  B2299:
    begin D.Step(2317); goto B2317 end;
  B2301:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    D.ResultWord(v2);
    PC := 2305;
    D.Enter(16,D.Frame^);
    Exit;
  B2305:
    begin D.Step(2317); goto B2317 end;
  B2307:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    D.ResultWord(v2);
    PC := 2311;
    D.Enter(16,D.Frame^);
    Exit;
  B2311:
    begin D.Step(2317); goto B2317 end;
  B2313:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B2317:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (12));
    Inc(D.Words[D.Check(v2)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine22;
  label B2322, B2323, B2332, B2342, B2347, B2355, B2365, B2370, B2378, B2388, B2393, B2401;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      2322: goto B2322;
      2323: goto B2323;
      2332: goto B2332;
      2342: goto B2342;
      2347: goto B2347;
      2355: goto B2355;
      2365: goto B2365;
      2370: goto B2370;
      2378: goto B2378;
      2388: goto B2388;
      2393: goto B2393;
      2401: goto B2401;
    else D.Trap('invalid continuation') end;
  B2322:
    PC := 2323;
    D.Enter(9,D.Frame^);
    Exit;
  B2323:
    v1 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v1)+13)] := 0;
    v2 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v2)+14)] := 0;
    v3 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v3)+15)] := 0;
    begin D.Step(2332); goto B2332 end;
  B2332:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Global(5)];
    v3 := D.Words[D.Global(4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 = 98);
    if v5=0 then begin D.Step(2355); goto B2355 end else begin D.Step(2342); goto B2342 end;
  B2342:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(2355); goto B2355 end else begin D.Step(2347); goto B2347 end;
  B2347:
    v1 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v1)+13)] := 1;
    v2 := D.Global(5);
    Inc(D.Words[D.Check(v2)],1);
    begin D.Step(2332); goto B2332 end;
  B2355:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Global(5)];
    v3 := D.Words[D.Global(4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 = 119);
    if v5=0 then begin D.Step(2378); goto B2378 end else begin D.Step(2365); goto B2365 end;
  B2365:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+14)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(2378); goto B2378 end else begin D.Step(2370); goto B2370 end;
  B2370:
    v1 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v1)+14)] := 1;
    v2 := D.Global(5);
    Inc(D.Words[D.Check(v2)],1);
    begin D.Step(2332); goto B2332 end;
  B2378:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Global(5)];
    v3 := D.Words[D.Global(4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 = 117);
    if v5=0 then begin D.Step(2401); goto B2401 end else begin D.Step(2388); goto B2388 end;
  B2388:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+15)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(2401); goto B2401 end else begin D.Step(2393); goto B2393 end;
  B2393:
    v1 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v1)+15)] := 1;
    v2 := D.Global(5);
    Inc(D.Words[D.Check(v2)],1);
    begin D.Step(2332); goto B2332 end;
  B2401:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine23;
  label B2402, B2411, B2412, B2422, B2426, B2430, B2439, B2449, B2453, B2456;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      2402: goto B2402;
      2411: goto B2411;
      2412: goto B2412;
      2422: goto B2422;
      2426: goto B2426;
      2430: goto B2430;
      2439: goto B2439;
      2449: goto B2449;
      2453: goto B2453;
      2456: goto B2456;
    else D.Trap('invalid continuation') end;
  B2402:
    D.Reserve(1);
    v1 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v1)+16)] := 0;
    D.ResultWord(91);
    PC := 2411;
    D.Enter(14,D.Frame^);
    Exit;
  B2411:
    PC := 2412;
    D.Enter(9,D.Frame^);
    Exit;
  B2412:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Global(5)];
    v3 := D.Words[D.Global(4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 = 93);
    if v5=0 then begin D.Step(2426); goto B2426 end else begin D.Step(2422); goto B2422 end;
  B2422:
    v1 := D.Global(5);
    Inc(D.Words[D.Check(v1)],1);
    D.ReturnFrame();
    Exit;
  B2426:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 2430;
    D.Enter(17,D.Frame^);
    Exit;
  B2430:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Check(Int64(v1)+16);
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>31) then D.Trap('range');
    v4 := D.Check(v2);
    if Cardinal(v3)>31 then D.Trap('set element');
    D.Words[v4] := D.Words[v4] or (1 shl v3);
    PC := 2439;
    D.Enter(9,D.Frame^);
    Exit;
  B2439:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Global(5)];
    v3 := D.Words[D.Global(4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 = 93);
    if v5=0 then begin D.Step(2453); goto B2453 end else begin D.Step(2449); goto B2449 end;
  B2449:
    v1 := D.Global(5);
    Inc(D.Words[D.Check(v1)],1);
    D.ReturnFrame();
    Exit;
  B2453:
    D.ResultWord(44);
    PC := 2456;
    D.Enter(14,D.Frame^);
    Exit;
  B2456:
    begin D.Step(2426); goto B2426 end;
  end;
  procedure Routine20;
  label B2458, B2485, B2489, B2491, B2493, B2500, B2501, B2503, B2505, B2512, B2513, B2515, B2517, B2524, B2525, B2527, B2529, B2537, B2538, B2540, B2542, B2550, B2551, B2553, B2555, B2562, B2563, B2565, B2567, B2575, B2576, B2578, B2580, B2588, B2589, B2591, B2593, B2601, B2602, B2604, B2606, B2614, B2615, B2617, B2619, B2627, B2628, B2630, B2632, B2640, B2641, B2643, B2645, B2653, B2654, B2656, B2658, B2665, B2666, B2668, B2670, B2677, B2678, B2680, B2682, B2689, B2690, B2692, B2694, B2702, B2703, B2705, B2707, B2715, B2716, B2718, B2720, B2728, B2729, B2731, B2733, B2741, B2742, B2744, B2746, B2754, B2755, B2757, B2759, B2766, B2767, B2769, B2771, B2778, B2779, B2781;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      2458: goto B2458;
      2485: goto B2485;
      2489: goto B2489;
      2491: goto B2491;
      2493: goto B2493;
      2500: goto B2500;
      2501: goto B2501;
      2503: goto B2503;
      2505: goto B2505;
      2512: goto B2512;
      2513: goto B2513;
      2515: goto B2515;
      2517: goto B2517;
      2524: goto B2524;
      2525: goto B2525;
      2527: goto B2527;
      2529: goto B2529;
      2537: goto B2537;
      2538: goto B2538;
      2540: goto B2540;
      2542: goto B2542;
      2550: goto B2550;
      2551: goto B2551;
      2553: goto B2553;
      2555: goto B2555;
      2562: goto B2562;
      2563: goto B2563;
      2565: goto B2565;
      2567: goto B2567;
      2575: goto B2575;
      2576: goto B2576;
      2578: goto B2578;
      2580: goto B2580;
      2588: goto B2588;
      2589: goto B2589;
      2591: goto B2591;
      2593: goto B2593;
      2601: goto B2601;
      2602: goto B2602;
      2604: goto B2604;
      2606: goto B2606;
      2614: goto B2614;
      2615: goto B2615;
      2617: goto B2617;
      2619: goto B2619;
      2627: goto B2627;
      2628: goto B2628;
      2630: goto B2630;
      2632: goto B2632;
      2640: goto B2640;
      2641: goto B2641;
      2643: goto B2643;
      2645: goto B2645;
      2653: goto B2653;
      2654: goto B2654;
      2656: goto B2656;
      2658: goto B2658;
      2665: goto B2665;
      2666: goto B2666;
      2668: goto B2668;
      2670: goto B2670;
      2677: goto B2677;
      2678: goto B2678;
      2680: goto B2680;
      2682: goto B2682;
      2689: goto B2689;
      2690: goto B2690;
      2692: goto B2692;
      2694: goto B2694;
      2702: goto B2702;
      2703: goto B2703;
      2705: goto B2705;
      2707: goto B2707;
      2715: goto B2715;
      2716: goto B2716;
      2718: goto B2718;
      2720: goto B2720;
      2728: goto B2728;
      2729: goto B2729;
      2731: goto B2731;
      2733: goto B2733;
      2741: goto B2741;
      2742: goto B2742;
      2744: goto B2744;
      2746: goto B2746;
      2754: goto B2754;
      2755: goto B2755;
      2757: goto B2757;
      2759: goto B2759;
      2766: goto B2766;
      2767: goto B2767;
      2769: goto B2769;
      2771: goto B2771;
      2778: goto B2778;
      2779: goto B2779;
      2781: goto B2781;
    else D.Trap('invalid continuation') end;
  B2458:
    D.SaveValues();
    D.Reserve(12);
    v1 := D.Pool()+132;
    D.Words[D.Check(D.Frame^+21)] := v1;
    v2 := D.Reserve(7);
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Reserve(7);
    D.Words[D.Check(D.Frame^+10)] := v3;
    v4 := D.Reserve(7);
    D.Words[D.Check(D.Frame^+11)] := v4;
    D.Words[D.Check(D.Frame^+12)] := 0;
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := Ord((v5>=0) and (v5<=98));
    D.ResultWord(v5);
    if v6=0 then begin PC := 3658; Exit end else begin D.Step(2485); goto B2485 end;
  B2485:
    v1 := D.Words[D.Check(D.Frame^+21)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B2489:
    PC := 2491;
    D.Enter(21,D.Frame^);
    Exit;
  B2491:
    PC := 2493;
    D.Enter(21,D.Frame^);
    Exit;
  B2493:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(14);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2500;
    D.Invoke(D.Target(11),9);
    Exit;
  B2500:
    D.ReturnFrame();
    Exit;
  B2501:
    PC := 2503;
    D.Enter(21,D.Frame^);
    Exit;
  B2503:
    PC := 2505;
    D.Enter(21,D.Frame^);
    Exit;
  B2505:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(8);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2512;
    D.Invoke(D.Target(11),9);
    Exit;
  B2512:
    D.ReturnFrame();
    Exit;
  B2513:
    PC := 2515;
    D.Enter(21,D.Frame^);
    Exit;
  B2515:
    PC := 2517;
    D.Enter(21,D.Frame^);
    Exit;
  B2517:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(9);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2524;
    D.Invoke(D.Target(11),9);
    Exit;
  B2524:
    D.ReturnFrame();
    Exit;
  B2525:
    PC := 2527;
    D.Enter(21,D.Frame^);
    Exit;
  B2527:
    PC := 2529;
    D.Enter(21,D.Frame^);
    Exit;
  B2529:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(16);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2537;
    D.Invoke(D.Target(11),9);
    Exit;
  B2537:
    D.ReturnFrame();
    Exit;
  B2538:
    PC := 2540;
    D.Enter(21,D.Frame^);
    Exit;
  B2540:
    PC := 2542;
    D.Enter(21,D.Frame^);
    Exit;
  B2542:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(17);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2550;
    D.Invoke(D.Target(11),9);
    Exit;
  B2550:
    D.ReturnFrame();
    Exit;
  B2551:
    PC := 2553;
    D.Enter(21,D.Frame^);
    Exit;
  B2553:
    PC := 2555;
    D.Enter(21,D.Frame^);
    Exit;
  B2555:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(13);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2562;
    D.Invoke(D.Target(11),9);
    Exit;
  B2562:
    D.ReturnFrame();
    Exit;
  B2563:
    PC := 2565;
    D.Enter(21,D.Frame^);
    Exit;
  B2565:
    PC := 2567;
    D.Enter(21,D.Frame^);
    Exit;
  B2567:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(30);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2575;
    D.Invoke(D.Target(11),9);
    Exit;
  B2575:
    D.ReturnFrame();
    Exit;
  B2576:
    PC := 2578;
    D.Enter(21,D.Frame^);
    Exit;
  B2578:
    PC := 2580;
    D.Enter(21,D.Frame^);
    Exit;
  B2580:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(20);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2588;
    D.Invoke(D.Target(11),9);
    Exit;
  B2588:
    D.ReturnFrame();
    Exit;
  B2589:
    PC := 2591;
    D.Enter(21,D.Frame^);
    Exit;
  B2591:
    PC := 2593;
    D.Enter(21,D.Frame^);
    Exit;
  B2593:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(38);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2601;
    D.Invoke(D.Target(11),9);
    Exit;
  B2601:
    D.ReturnFrame();
    Exit;
  B2602:
    PC := 2604;
    D.Enter(21,D.Frame^);
    Exit;
  B2604:
    PC := 2606;
    D.Enter(21,D.Frame^);
    Exit;
  B2606:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(35);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2614;
    D.Invoke(D.Target(11),9);
    Exit;
  B2614:
    D.ReturnFrame();
    Exit;
  B2615:
    PC := 2617;
    D.Enter(21,D.Frame^);
    Exit;
  B2617:
    PC := 2619;
    D.Enter(21,D.Frame^);
    Exit;
  B2619:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(37);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2627;
    D.Invoke(D.Target(11),9);
    Exit;
  B2627:
    D.ReturnFrame();
    Exit;
  B2628:
    PC := 2630;
    D.Enter(21,D.Frame^);
    Exit;
  B2630:
    PC := 2632;
    D.Enter(21,D.Frame^);
    Exit;
  B2632:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(39);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2640;
    D.Invoke(D.Target(11),9);
    Exit;
  B2640:
    D.ReturnFrame();
    Exit;
  B2641:
    PC := 2643;
    D.Enter(21,D.Frame^);
    Exit;
  B2643:
    PC := 2645;
    D.Enter(21,D.Frame^);
    Exit;
  B2645:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(40);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2653;
    D.Invoke(D.Target(11),9);
    Exit;
  B2653:
    D.ReturnFrame();
    Exit;
  B2654:
    PC := 2656;
    D.Enter(21,D.Frame^);
    Exit;
  B2656:
    PC := 2658;
    D.Enter(21,D.Frame^);
    Exit;
  B2658:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(11);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2665;
    D.Invoke(D.Target(11),9);
    Exit;
  B2665:
    D.ReturnFrame();
    Exit;
  B2666:
    PC := 2668;
    D.Enter(21,D.Frame^);
    Exit;
  B2668:
    PC := 2670;
    D.Enter(21,D.Frame^);
    Exit;
  B2670:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(15);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2677;
    D.Invoke(D.Target(11),9);
    Exit;
  B2677:
    D.ReturnFrame();
    Exit;
  B2678:
    PC := 2680;
    D.Enter(21,D.Frame^);
    Exit;
  B2680:
    PC := 2682;
    D.Enter(21,D.Frame^);
    Exit;
  B2682:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(12);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2689;
    D.Invoke(D.Target(11),9);
    Exit;
  B2689:
    D.ReturnFrame();
    Exit;
  B2690:
    PC := 2692;
    D.Enter(21,D.Frame^);
    Exit;
  B2692:
    PC := 2694;
    D.Enter(21,D.Frame^);
    Exit;
  B2694:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(19);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2702;
    D.Invoke(D.Target(11),9);
    Exit;
  B2702:
    D.ReturnFrame();
    Exit;
  B2703:
    PC := 2705;
    D.Enter(21,D.Frame^);
    Exit;
  B2705:
    PC := 2707;
    D.Enter(21,D.Frame^);
    Exit;
  B2707:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(27);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2715;
    D.Invoke(D.Target(11),9);
    Exit;
  B2715:
    D.ReturnFrame();
    Exit;
  B2716:
    PC := 2718;
    D.Enter(21,D.Frame^);
    Exit;
  B2718:
    PC := 2720;
    D.Enter(21,D.Frame^);
    Exit;
  B2720:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(22);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2728;
    D.Invoke(D.Target(11),9);
    Exit;
  B2728:
    D.ReturnFrame();
    Exit;
  B2729:
    PC := 2731;
    D.Enter(21,D.Frame^);
    Exit;
  B2731:
    PC := 2733;
    D.Enter(21,D.Frame^);
    Exit;
  B2733:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(29);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2741;
    D.Invoke(D.Target(11),9);
    Exit;
  B2741:
    D.ReturnFrame();
    Exit;
  B2742:
    PC := 2744;
    D.Enter(21,D.Frame^);
    Exit;
  B2744:
    PC := 2746;
    D.Enter(21,D.Frame^);
    Exit;
  B2746:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(32);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2754;
    D.Invoke(D.Target(11),9);
    Exit;
  B2754:
    D.ReturnFrame();
    Exit;
  B2755:
    PC := 2757;
    D.Enter(21,D.Frame^);
    Exit;
  B2757:
    PC := 2759;
    D.Enter(21,D.Frame^);
    Exit;
  B2759:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2766;
    D.Invoke(D.Target(11),35);
    Exit;
  B2766:
    D.ReturnFrame();
    Exit;
  B2767:
    PC := 2769;
    D.Enter(21,D.Frame^);
    Exit;
  B2769:
    PC := 2771;
    D.Enter(21,D.Frame^);
    Exit;
  B2771:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2778;
    D.Invoke(D.Target(11),36);
    Exit;
  B2778:
    D.ReturnFrame();
    Exit;
  B2779:
    PC := 2781;
    D.Enter(21,D.Frame^);
    Exit;
  B2781:
    PC := 2783;
    D.Enter(21,D.Frame^);
    Exit;
  end;
  procedure Routine20_1;
  label B2783, B2791, B2792, B2794, B2796, B2804, B2805, B2807, B2809, B2817, B2818, B2820, B2826, B2827, B2829, B2831, B2839, B2840, B2842, B2844, B2852, B2853, B2855, B2857, B2865, B2866, B2868, B2870, B2878, B2879, B2881, B2883, B2891, B2892, B2894, B2896, B2904, B2905, B2909, B2910, B2912, B2914, B2922, B2923, B2927, B2930, B2932, B2934, B2937, B2940, B2950, B2951, B2955, B2958, B2960, B2962, B2965, B2968, B2978, B2979, B2981, B2983, B2986, B2989, B2992, B2995, B3005, B3006, B3008, B3010, B3013, B3016, B3019, B3022, B3032, B3033, B3035, B3042, B3043, B3045, B3051, B3052, B3054, B3061, B3062, B3064, B3070, B3071, B3073, B3080, B3081, B3083, B3089, B3090, B3092, B3094;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      2783: goto B2783;
      2791: goto B2791;
      2792: goto B2792;
      2794: goto B2794;
      2796: goto B2796;
      2804: goto B2804;
      2805: goto B2805;
      2807: goto B2807;
      2809: goto B2809;
      2817: goto B2817;
      2818: goto B2818;
      2820: goto B2820;
      2826: goto B2826;
      2827: goto B2827;
      2829: goto B2829;
      2831: goto B2831;
      2839: goto B2839;
      2840: goto B2840;
      2842: goto B2842;
      2844: goto B2844;
      2852: goto B2852;
      2853: goto B2853;
      2855: goto B2855;
      2857: goto B2857;
      2865: goto B2865;
      2866: goto B2866;
      2868: goto B2868;
      2870: goto B2870;
      2878: goto B2878;
      2879: goto B2879;
      2881: goto B2881;
      2883: goto B2883;
      2891: goto B2891;
      2892: goto B2892;
      2894: goto B2894;
      2896: goto B2896;
      2904: goto B2904;
      2905: goto B2905;
      2909: goto B2909;
      2910: goto B2910;
      2912: goto B2912;
      2914: goto B2914;
      2922: goto B2922;
      2923: goto B2923;
      2927: goto B2927;
      2930: goto B2930;
      2932: goto B2932;
      2934: goto B2934;
      2937: goto B2937;
      2940: goto B2940;
      2950: goto B2950;
      2951: goto B2951;
      2955: goto B2955;
      2958: goto B2958;
      2960: goto B2960;
      2962: goto B2962;
      2965: goto B2965;
      2968: goto B2968;
      2978: goto B2978;
      2979: goto B2979;
      2981: goto B2981;
      2983: goto B2983;
      2986: goto B2986;
      2989: goto B2989;
      2992: goto B2992;
      2995: goto B2995;
      3005: goto B3005;
      3006: goto B3006;
      3008: goto B3008;
      3010: goto B3010;
      3013: goto B3013;
      3016: goto B3016;
      3019: goto B3019;
      3022: goto B3022;
      3032: goto B3032;
      3033: goto B3033;
      3035: goto B3035;
      3042: goto B3042;
      3043: goto B3043;
      3045: goto B3045;
      3051: goto B3051;
      3052: goto B3052;
      3054: goto B3054;
      3061: goto B3061;
      3062: goto B3062;
      3064: goto B3064;
      3070: goto B3070;
      3071: goto B3071;
      3073: goto B3073;
      3080: goto B3080;
      3081: goto B3081;
      3083: goto B3083;
      3089: goto B3089;
      3090: goto B3090;
      3092: goto B3092;
      3094: goto B3094;
    else D.Trap('invalid continuation') end;
  B2783:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(36);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2791;
    D.Invoke(D.Target(11),9);
    Exit;
  B2791:
    D.ReturnFrame();
    Exit;
  B2792:
    PC := 2794;
    D.Enter(21,D.Frame^);
    Exit;
  B2794:
    PC := 2796;
    D.Enter(21,D.Frame^);
    Exit;
  B2796:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(34);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2804;
    D.Invoke(D.Target(11),9);
    Exit;
  B2804:
    D.ReturnFrame();
    Exit;
  B2805:
    PC := 2807;
    D.Enter(21,D.Frame^);
    Exit;
  B2807:
    PC := 2809;
    D.Enter(21,D.Frame^);
    Exit;
  B2809:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(31);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2817;
    D.Invoke(D.Target(11),9);
    Exit;
  B2817:
    D.ReturnFrame();
    Exit;
  B2818:
    PC := 2820;
    D.Enter(21,D.Frame^);
    Exit;
  B2820:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2826;
    D.Invoke(D.Target(11),50);
    Exit;
  B2826:
    D.ReturnFrame();
    Exit;
  B2827:
    PC := 2829;
    D.Enter(21,D.Frame^);
    Exit;
  B2829:
    PC := 2831;
    D.Enter(21,D.Frame^);
    Exit;
  B2831:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(18);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2839;
    D.Invoke(D.Target(11),9);
    Exit;
  B2839:
    D.ReturnFrame();
    Exit;
  B2840:
    PC := 2842;
    D.Enter(21,D.Frame^);
    Exit;
  B2842:
    PC := 2844;
    D.Enter(21,D.Frame^);
    Exit;
  B2844:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(25);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2852;
    D.Invoke(D.Target(11),9);
    Exit;
  B2852:
    D.ReturnFrame();
    Exit;
  B2853:
    PC := 2855;
    D.Enter(21,D.Frame^);
    Exit;
  B2855:
    PC := 2857;
    D.Enter(21,D.Frame^);
    Exit;
  B2857:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(23);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2865;
    D.Invoke(D.Target(11),9);
    Exit;
  B2865:
    D.ReturnFrame();
    Exit;
  B2866:
    PC := 2868;
    D.Enter(21,D.Frame^);
    Exit;
  B2868:
    PC := 2870;
    D.Enter(21,D.Frame^);
    Exit;
  B2870:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(26);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2878;
    D.Invoke(D.Target(11),9);
    Exit;
  B2878:
    D.ReturnFrame();
    Exit;
  B2879:
    PC := 2881;
    D.Enter(21,D.Frame^);
    Exit;
  B2881:
    PC := 2883;
    D.Enter(21,D.Frame^);
    Exit;
  B2883:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(24);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2891;
    D.Invoke(D.Target(11),9);
    Exit;
  B2891:
    D.ReturnFrame();
    Exit;
  B2892:
    PC := 2894;
    D.Enter(21,D.Frame^);
    Exit;
  B2894:
    PC := 2896;
    D.Enter(21,D.Frame^);
    Exit;
  B2896:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(28);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2904;
    D.Invoke(D.Target(11),9);
    Exit;
  B2904:
    D.ReturnFrame();
    Exit;
  B2905:
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B2909:
    D.ReturnFrame();
    Exit;
  B2910:
    PC := 2912;
    D.Enter(21,D.Frame^);
    Exit;
  B2912:
    PC := 2914;
    D.Enter(21,D.Frame^);
    Exit;
  B2914:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(41);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2922;
    D.Invoke(D.Target(11),9);
    Exit;
  B2922:
    D.ReturnFrame();
    Exit;
  B2923:
    v1 := D.Check(D.Frame^+17);
    D.ResultWord(v1);
    PC := 2927;
    D.Enter(17,D.Frame^);
    Exit;
  B2927:
    D.ResultWord(44);
    PC := 2930;
    D.Enter(14,D.Frame^);
    Exit;
  B2930:
    PC := 2932;
    D.Enter(21,D.Frame^);
    Exit;
  B2932:
    PC := 2934;
    D.Enter(21,D.Frame^);
    Exit;
  B2934:
    D.ResultWord(44);
    PC := 2937;
    D.Enter(14,D.Frame^);
    Exit;
  B2937:
    v1 := D.Check(D.Frame^+18);
    D.ResultWord(v1);
    PC := 2940;
    D.Enter(13,D.Frame^);
    Exit;
  B2940:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+17)];
    v5 := D.Words[D.Check(D.Frame^+18)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2950;
    D.Invoke(D.Target(11),37);
    Exit;
  B2950:
    D.ReturnFrame();
    Exit;
  B2951:
    v1 := D.Check(D.Frame^+17);
    D.ResultWord(v1);
    PC := 2955;
    D.Enter(17,D.Frame^);
    Exit;
  B2955:
    D.ResultWord(44);
    PC := 2958;
    D.Enter(14,D.Frame^);
    Exit;
  B2958:
    PC := 2960;
    D.Enter(21,D.Frame^);
    Exit;
  B2960:
    PC := 2962;
    D.Enter(21,D.Frame^);
    Exit;
  B2962:
    D.ResultWord(44);
    PC := 2965;
    D.Enter(14,D.Frame^);
    Exit;
  B2965:
    v1 := D.Check(D.Frame^+18);
    D.ResultWord(v1);
    PC := 2968;
    D.Enter(13,D.Frame^);
    Exit;
  B2968:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+17)];
    v5 := D.Words[D.Check(D.Frame^+18)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2978;
    D.Invoke(D.Target(11),38);
    Exit;
  B2978:
    D.ReturnFrame();
    Exit;
  B2979:
    PC := 2981;
    D.Enter(21,D.Frame^);
    Exit;
  B2981:
    PC := 2983;
    D.Enter(21,D.Frame^);
    Exit;
  B2983:
    D.ResultWord(44);
    PC := 2986;
    D.Enter(14,D.Frame^);
    Exit;
  B2986:
    v1 := D.Check(D.Frame^+17);
    D.ResultWord(v1);
    PC := 2989;
    D.Enter(13,D.Frame^);
    Exit;
  B2989:
    D.ResultWord(44);
    PC := 2992;
    D.Enter(14,D.Frame^);
    Exit;
  B2992:
    v1 := D.Check(D.Frame^+18);
    D.ResultWord(v1);
    PC := 2995;
    D.Enter(13,D.Frame^);
    Exit;
  B2995:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+17)];
    v5 := D.Words[D.Check(D.Frame^+18)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 3005;
    D.Invoke(D.Target(11),39);
    Exit;
  B3005:
    D.ReturnFrame();
    Exit;
  B3006:
    PC := 3008;
    D.Enter(21,D.Frame^);
    Exit;
  B3008:
    PC := 3010;
    D.Enter(21,D.Frame^);
    Exit;
  B3010:
    D.ResultWord(44);
    PC := 3013;
    D.Enter(14,D.Frame^);
    Exit;
  B3013:
    v1 := D.Check(D.Frame^+17);
    D.ResultWord(v1);
    PC := 3016;
    D.Enter(13,D.Frame^);
    Exit;
  B3016:
    D.ResultWord(44);
    PC := 3019;
    D.Enter(14,D.Frame^);
    Exit;
  B3019:
    v1 := D.Check(D.Frame^+18);
    D.ResultWord(v1);
    PC := 3022;
    D.Enter(13,D.Frame^);
    Exit;
  B3022:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+17)];
    v5 := D.Words[D.Check(D.Frame^+18)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 3032;
    D.Invoke(D.Target(11),40);
    Exit;
  B3032:
    D.ReturnFrame();
    Exit;
  B3033:
    PC := 3035;
    D.Enter(22,D.Frame^);
    Exit;
  B3035:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 3042;
    D.Invoke(D.Target(11),29);
    Exit;
  B3042:
    D.ReturnFrame();
    Exit;
  B3043:
    PC := 3045;
    D.Enter(22,D.Frame^);
    Exit;
  B3045:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3051;
    D.Invoke(D.Target(11),30);
    Exit;
  B3051:
    D.ReturnFrame();
    Exit;
  B3052:
    PC := 3054;
    D.Enter(22,D.Frame^);
    Exit;
  B3054:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 3061;
    D.Invoke(D.Target(11),31);
    Exit;
  B3061:
    D.ReturnFrame();
    Exit;
  B3062:
    PC := 3064;
    D.Enter(22,D.Frame^);
    Exit;
  B3064:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3070;
    D.Invoke(D.Target(11),32);
    Exit;
  B3070:
    D.ReturnFrame();
    Exit;
  B3071:
    PC := 3073;
    D.Enter(22,D.Frame^);
    Exit;
  B3073:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 3080;
    D.Invoke(D.Target(11),33);
    Exit;
  B3080:
    D.ReturnFrame();
    Exit;
  B3081:
    PC := 3083;
    D.Enter(22,D.Frame^);
    Exit;
  B3083:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3089;
    D.Invoke(D.Target(11),34);
    Exit;
  B3089:
    D.ReturnFrame();
    Exit;
  B3090:
    PC := 3092;
    D.Enter(21,D.Frame^);
    Exit;
  B3092:
    PC := 3094;
    D.Enter(21,D.Frame^);
    Exit;
  B3094:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(21);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3102;
    D.Invoke(D.Target(11),9);
    Exit;
  end;
  procedure Routine20_2;
  label B3102, B3103, B3105, B3107, B3115, B3116, B3120, B3123, B3125, B3127, B3135, B3136, B3140, B3143, B3145, B3147, B3155, B3156, B3158, B3160, B3163, B3166, B3174, B3175, B3177, B3179, B3182, B3185, B3193, B3194, B3196, B3200, B3201, B3204, B3217, B3222, B3223, B3226, B3242, B3247, B3248, B3250, B3255, B3256, B3259, B3262, B3264, B3267, B3270, B3287, B3288, B3290, B3294, B3295, B3298, B3310, B3315, B3316, B3319, B3324, B3329, B3330, B3335, B3336, B3339, B3344, B3349, B3350, B3352, B3357, B3358, B3360, B3365, B3366, B3368, B3371, B3374, B3381, B3382, B3384, B3389, B3390, B3394, B3397, B3399, B3406, B3407, B3411, B3414, B3416, B3423, B3424, B3426, B3431, B3432, B3434;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      3102: goto B3102;
      3103: goto B3103;
      3105: goto B3105;
      3107: goto B3107;
      3115: goto B3115;
      3116: goto B3116;
      3120: goto B3120;
      3123: goto B3123;
      3125: goto B3125;
      3127: goto B3127;
      3135: goto B3135;
      3136: goto B3136;
      3140: goto B3140;
      3143: goto B3143;
      3145: goto B3145;
      3147: goto B3147;
      3155: goto B3155;
      3156: goto B3156;
      3158: goto B3158;
      3160: goto B3160;
      3163: goto B3163;
      3166: goto B3166;
      3174: goto B3174;
      3175: goto B3175;
      3177: goto B3177;
      3179: goto B3179;
      3182: goto B3182;
      3185: goto B3185;
      3193: goto B3193;
      3194: goto B3194;
      3196: goto B3196;
      3200: goto B3200;
      3201: goto B3201;
      3204: goto B3204;
      3217: goto B3217;
      3222: goto B3222;
      3223: goto B3223;
      3226: goto B3226;
      3242: goto B3242;
      3247: goto B3247;
      3248: goto B3248;
      3250: goto B3250;
      3255: goto B3255;
      3256: goto B3256;
      3259: goto B3259;
      3262: goto B3262;
      3264: goto B3264;
      3267: goto B3267;
      3270: goto B3270;
      3287: goto B3287;
      3288: goto B3288;
      3290: goto B3290;
      3294: goto B3294;
      3295: goto B3295;
      3298: goto B3298;
      3310: goto B3310;
      3315: goto B3315;
      3316: goto B3316;
      3319: goto B3319;
      3324: goto B3324;
      3329: goto B3329;
      3330: goto B3330;
      3335: goto B3335;
      3336: goto B3336;
      3339: goto B3339;
      3344: goto B3344;
      3349: goto B3349;
      3350: goto B3350;
      3352: goto B3352;
      3357: goto B3357;
      3358: goto B3358;
      3360: goto B3360;
      3365: goto B3365;
      3366: goto B3366;
      3368: goto B3368;
      3371: goto B3371;
      3374: goto B3374;
      3381: goto B3381;
      3382: goto B3382;
      3384: goto B3384;
      3389: goto B3389;
      3390: goto B3390;
      3394: goto B3394;
      3397: goto B3397;
      3399: goto B3399;
      3406: goto B3406;
      3407: goto B3407;
      3411: goto B3411;
      3414: goto B3414;
      3416: goto B3416;
      3423: goto B3423;
      3424: goto B3424;
      3426: goto B3426;
      3431: goto B3431;
      3432: goto B3432;
      3434: goto B3434;
    else D.Trap('invalid continuation') end;
  B3102:
    D.ReturnFrame();
    Exit;
  B3103:
    PC := 3105;
    D.Enter(21,D.Frame^);
    Exit;
  B3105:
    PC := 3107;
    D.Enter(21,D.Frame^);
    Exit;
  B3107:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(33);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3115;
    D.Invoke(D.Target(11),9);
    Exit;
  B3115:
    D.ReturnFrame();
    Exit;
  B3116:
    v1 := D.Check(D.Frame^+17);
    D.ResultWord(v1);
    PC := 3120;
    D.Enter(17,D.Frame^);
    Exit;
  B3120:
    D.ResultWord(44);
    PC := 3123;
    D.Enter(14,D.Frame^);
    Exit;
  B3123:
    PC := 3125;
    D.Enter(21,D.Frame^);
    Exit;
  B3125:
    PC := 3127;
    D.Enter(21,D.Frame^);
    Exit;
  B3127:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(D.Frame^+17)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 3135;
    D.Invoke(D.Target(11),17);
    Exit;
  B3135:
    D.ReturnFrame();
    Exit;
  B3136:
    v1 := D.Check(D.Frame^+17);
    D.ResultWord(v1);
    PC := 3140;
    D.Enter(17,D.Frame^);
    Exit;
  B3140:
    D.ResultWord(44);
    PC := 3143;
    D.Enter(14,D.Frame^);
    Exit;
  B3143:
    PC := 3145;
    D.Enter(21,D.Frame^);
    Exit;
  B3145:
    PC := 3147;
    D.Enter(21,D.Frame^);
    Exit;
  B3147:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(D.Frame^+17)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 3155;
    D.Invoke(D.Target(11),18);
    Exit;
  B3155:
    D.ReturnFrame();
    Exit;
  B3156:
    PC := 3158;
    D.Enter(21,D.Frame^);
    Exit;
  B3158:
    PC := 3160;
    D.Enter(21,D.Frame^);
    Exit;
  B3160:
    D.ResultWord(44);
    PC := 3163;
    D.Enter(14,D.Frame^);
    Exit;
  B3163:
    v1 := D.Check(D.Frame^+17);
    D.ResultWord(v1);
    PC := 3166;
    D.Enter(13,D.Frame^);
    Exit;
  B3166:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+17)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 3174;
    D.Invoke(D.Target(11),27);
    Exit;
  B3174:
    D.ReturnFrame();
    Exit;
  B3175:
    PC := 3177;
    D.Enter(21,D.Frame^);
    Exit;
  B3177:
    PC := 3179;
    D.Enter(21,D.Frame^);
    Exit;
  B3179:
    D.ResultWord(44);
    PC := 3182;
    D.Enter(14,D.Frame^);
    Exit;
  B3182:
    v1 := D.Check(D.Frame^+17);
    D.ResultWord(v1);
    PC := 3185;
    D.Enter(13,D.Frame^);
    Exit;
  B3185:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+17)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 3193;
    D.Invoke(D.Target(11),28);
    Exit;
  B3193:
    D.ReturnFrame();
    Exit;
  B3194:
    PC := 3196;
    D.Enter(21,D.Frame^);
    Exit;
  B3196:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 3200;
    D.Invoke(D.Target(11),52);
    Exit;
  B3200:
    D.ReturnFrame();
    Exit;
  B3201:
    v1 := D.Check(D.Frame^+17);
    D.ResultWord(v1);
    PC := 3204;
    D.Enter(13,D.Frame^);
    Exit;
  B3204:
    v1 := D.Check(D.Frame^+17);
    v2 := D.Words[D.Global(8)];
    v3 := D.ExternalWord(D.Target(11),4);
    v4 := LongInt(Int64(v2) + (v3));
    Dec(D.Words[D.Check(v1)],v4);
    D.ResultWord(234);
    PC := 3217;
    D.Invoke(D.Target(11),2);
    Exit;
  B3217:
    v1 := D.Words[D.Check(D.Frame^+17)];
    D.ResultWord(v1);
    PC := 3222;
    D.Invoke(D.Target(11),4);
    Exit;
  B3222:
    D.ReturnFrame();
    Exit;
  B3223:
    v1 := D.Check(D.Frame^+17);
    D.ResultWord(v1);
    PC := 3226;
    D.Enter(13,D.Frame^);
    Exit;
  B3226:
    v1 := D.Check(D.Frame^+17);
    v2 := D.Words[D.Global(8)];
    v3 := D.ExternalWord(D.Target(11),4);
    v4 := LongInt(Int64(v2) + (v3));
    Dec(D.Words[D.Check(v1)],v4);
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := LongInt(RolDWord(Cardinal(v5),4 and 31));
    v7 := v6 or (10);
    D.ResultWord(v7);
    PC := 3242;
    D.Invoke(D.Target(11),2);
    Exit;
  B3242:
    v1 := D.Words[D.Check(D.Frame^+17)];
    D.ResultWord(v1);
    PC := 3247;
    D.Invoke(D.Target(11),4);
    Exit;
  B3247:
    D.ReturnFrame();
    Exit;
  B3248:
    PC := 3250;
    D.Enter(21,D.Frame^);
    Exit;
  B3250:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3255;
    D.Invoke(D.Target(11),16);
    Exit;
  B3255:
    D.ReturnFrame();
    Exit;
  B3256:
    v1 := D.Check(D.Frame^+17);
    D.ResultWord(v1);
    PC := 3259;
    D.Enter(13,D.Frame^);
    Exit;
  B3259:
    D.ResultWord(44);
    PC := 3262;
    D.Enter(14,D.Frame^);
    Exit;
  B3262:
    PC := 3264;
    D.Enter(21,D.Frame^);
    Exit;
  B3264:
    D.ResultWord(44);
    PC := 3267;
    D.Enter(14,D.Frame^);
    Exit;
  B3267:
    v1 := D.Check(D.Frame^+18);
    D.ResultWord(v1);
    PC := 3270;
    D.Enter(13,D.Frame^);
    Exit;
  B3270:
    v1 := D.Check(D.Frame^+18);
    v2 := D.Words[D.Global(8)];
    v3 := D.ExternalWord(D.Target(11),4);
    v4 := LongInt(Int64(v2) + (v3));
    Dec(D.Words[D.Check(v1)],v4);
    v5 := D.Words[D.Check(D.Frame^+17)];
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := D.Words[D.Check(D.Frame^+18)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 3287;
    D.Invoke(D.Target(11),54);
    Exit;
  B3287:
    D.ReturnFrame();
    Exit;
  B3288:
    PC := 3290;
    D.Enter(21,D.Frame^);
    Exit;
  B3290:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 3294;
    D.Invoke(D.Target(11),53);
    Exit;
  B3294:
    D.ReturnFrame();
    Exit;
  B3295:
    v1 := D.Check(D.Frame^+17);
    D.ResultWord(v1);
    PC := 3298;
    D.Enter(13,D.Frame^);
    Exit;
  B3298:
    v1 := D.Check(D.Frame^+17);
    v2 := D.Words[D.Global(8)];
    v3 := D.ExternalWord(D.Target(11),4);
    v4 := LongInt(Int64(v2) + (v3));
    Dec(D.Words[D.Check(v1)],v4);
    D.ResultWord(2);
    PC := 3310;
    D.Invoke(D.Target(11),2);
    Exit;
  B3310:
    v1 := D.Words[D.Check(D.Frame^+17)];
    D.ResultWord(v1);
    PC := 3315;
    D.Invoke(D.Target(11),4);
    Exit;
  B3315:
    D.ReturnFrame();
    Exit;
  B3316:
    v1 := D.Check(D.Frame^+17);
    D.ResultWord(v1);
    PC := 3319;
    D.Enter(13,D.Frame^);
    Exit;
  B3319:
    D.ResultWord(18);
    PC := 3324;
    D.Invoke(D.Target(11),2);
    Exit;
  B3324:
    v1 := D.Words[D.Check(D.Frame^+17)];
    D.ResultWord(v1);
    PC := 3329;
    D.Invoke(D.Target(11),4);
    Exit;
  B3329:
    D.ReturnFrame();
    Exit;
  B3330:
    D.ResultWord(82);
    PC := 3335;
    D.Invoke(D.Target(11),2);
    Exit;
  B3335:
    D.ReturnFrame();
    Exit;
  B3336:
    v1 := D.Check(D.Frame^+17);
    D.ResultWord(v1);
    PC := 3339;
    D.Enter(13,D.Frame^);
    Exit;
  B3339:
    D.ResultWord(66);
    PC := 3344;
    D.Invoke(D.Target(11),2);
    Exit;
  B3344:
    v1 := D.Words[D.Check(D.Frame^+17)];
    D.ResultWord(v1);
    PC := 3349;
    D.Invoke(D.Target(11),4);
    Exit;
  B3349:
    D.ReturnFrame();
    Exit;
  B3350:
    PC := 3352;
    D.Enter(23,D.Frame^);
    Exit;
  B3352:
    v1 := D.Words[D.Check(D.Frame^+16)];
    D.ResultWord(v1);
    PC := 3357;
    D.Invoke(D.Target(11),13);
    Exit;
  B3357:
    D.ReturnFrame();
    Exit;
  B3358:
    PC := 3360;
    D.Enter(23,D.Frame^);
    Exit;
  B3360:
    v1 := D.Words[D.Check(D.Frame^+16)];
    D.ResultWord(v1);
    PC := 3365;
    D.Invoke(D.Target(11),12);
    Exit;
  B3365:
    D.ReturnFrame();
    Exit;
  B3366:
    PC := 3368;
    D.Enter(23,D.Frame^);
    Exit;
  B3368:
    D.ResultWord(44);
    PC := 3371;
    D.Enter(14,D.Frame^);
    Exit;
  B3371:
    v1 := D.Check(D.Frame^+17);
    D.ResultWord(v1);
    PC := 3374;
    D.Enter(13,D.Frame^);
    Exit;
  B3374:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(D.Frame^+17)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3381;
    D.Invoke(D.Target(11),10);
    Exit;
  B3381:
    D.ReturnFrame();
    Exit;
  B3382:
    PC := 3384;
    D.Enter(23,D.Frame^);
    Exit;
  B3384:
    v1 := D.Words[D.Check(D.Frame^+16)];
    D.ResultWord(v1);
    PC := 3389;
    D.Invoke(D.Target(11),11);
    Exit;
  B3389:
    D.ReturnFrame();
    Exit;
  B3390:
    v1 := D.Check(D.Frame^+19);
    D.ResultWord(v1);
    PC := 3394;
    D.Enter(18,D.Frame^);
    Exit;
  B3394:
    D.ResultWord(44);
    PC := 3397;
    D.Enter(14,D.Frame^);
    Exit;
  B3397:
    PC := 3399;
    D.Enter(21,D.Frame^);
    Exit;
  B3399:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+19)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3406;
    D.Invoke(D.Target(11),43);
    Exit;
  B3406:
    D.ReturnFrame();
    Exit;
  B3407:
    v1 := D.Check(D.Frame^+19);
    D.ResultWord(v1);
    PC := 3411;
    D.Enter(18,D.Frame^);
    Exit;
  B3411:
    D.ResultWord(44);
    PC := 3414;
    D.Enter(14,D.Frame^);
    Exit;
  B3414:
    PC := 3416;
    D.Enter(21,D.Frame^);
    Exit;
  B3416:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+19)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3423;
    D.Invoke(D.Target(11),44);
    Exit;
  B3423:
    D.ReturnFrame();
    Exit;
  B3424:
    PC := 3426;
    D.Enter(21,D.Frame^);
    Exit;
  B3426:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3431;
    D.Invoke(D.Target(11),49);
    Exit;
  B3431:
    D.ReturnFrame();
    Exit;
  B3432:
    PC := 3434;
    D.Enter(21,D.Frame^);
    Exit;
  B3434:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3439;
    D.Invoke(D.Target(11),47);
    Exit;
  end;
  procedure Routine20_3;
  label B3439, B3440, B3442, B3447, B3448, B3452, B3462, B3469, B3478, B3488, B3495, B3504, B3514, B3521, B3530, B3540, B3547, B3556, B3560, B3565, B3566, B3571, B3572, B3577, B3578, B3580, B3582, B3589, B3590, B3595, B3596, B3599, B3600, B3605, B3606, B3611, B3612, B3614, B3618, B3619, B3621, B3625, B3626, B3630, B3633, B3635, B3641, B3642, B3646, B3649, B3651, B3657, B3658, B3659, B3670, B3672;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      3439: goto B3439;
      3440: goto B3440;
      3442: goto B3442;
      3447: goto B3447;
      3448: goto B3448;
      3452: goto B3452;
      3462: goto B3462;
      3469: goto B3469;
      3478: goto B3478;
      3488: goto B3488;
      3495: goto B3495;
      3504: goto B3504;
      3514: goto B3514;
      3521: goto B3521;
      3530: goto B3530;
      3540: goto B3540;
      3547: goto B3547;
      3556: goto B3556;
      3560: goto B3560;
      3565: goto B3565;
      3566: goto B3566;
      3571: goto B3571;
      3572: goto B3572;
      3577: goto B3577;
      3578: goto B3578;
      3580: goto B3580;
      3582: goto B3582;
      3589: goto B3589;
      3590: goto B3590;
      3595: goto B3595;
      3596: goto B3596;
      3599: goto B3599;
      3600: goto B3600;
      3605: goto B3605;
      3606: goto B3606;
      3611: goto B3611;
      3612: goto B3612;
      3614: goto B3614;
      3618: goto B3618;
      3619: goto B3619;
      3621: goto B3621;
      3625: goto B3625;
      3626: goto B3626;
      3630: goto B3630;
      3633: goto B3633;
      3635: goto B3635;
      3641: goto B3641;
      3642: goto B3642;
      3646: goto B3646;
      3649: goto B3649;
      3651: goto B3651;
      3657: goto B3657;
      3658: goto B3658;
      3659: goto B3659;
      3670: goto B3670;
      3672: goto B3672;
    else D.Trap('invalid continuation') end;
  B3439:
    D.ReturnFrame();
    Exit;
  B3440:
    PC := 3442;
    D.Enter(21,D.Frame^);
    Exit;
  B3442:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3447;
    D.Invoke(D.Target(11),48);
    Exit;
  B3447:
    D.ReturnFrame();
    Exit;
  B3448:
    D.Words[D.Check(D.Frame^+16)] := 11;
    PC := 3452;
    D.Enter(9,D.Frame^);
    Exit;
  B3452:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Global(5)];
    v3 := D.Words[D.Global(4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 = 105);
    if v5=0 then begin D.Step(3478); goto B3478 end else begin D.Step(3462); goto B3462 end;
  B3462:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := Ord((Cardinal(7)<32) and Odd(Cardinal(v1) shr (7 and 31)));
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(3478); goto B3478 end else begin D.Step(3469); goto B3469 end;
  B3469:
    v1 := D.Global(5);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Check(D.Frame^+16);
    v3 := D.Check(v2);
    D.Words[v3] := D.Words[v3] or (1 shl 7);
    begin D.Step(3452); goto B3452 end;
  B3478:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Global(5)];
    v3 := D.Words[D.Global(4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 = 102);
    if v5=0 then begin D.Step(3504); goto B3504 end else begin D.Step(3488); goto B3488 end;
  B3488:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := Ord((Cardinal(8)<32) and Odd(Cardinal(v1) shr (8 and 31)));
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(3504); goto B3504 end else begin D.Step(3495); goto B3495 end;
  B3495:
    v1 := D.Global(5);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Check(D.Frame^+16);
    v3 := D.Check(v2);
    D.Words[v3] := D.Words[v3] or (1 shl 8);
    begin D.Step(3452); goto B3452 end;
  B3504:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Global(5)];
    v3 := D.Words[D.Global(4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 = 109);
    if v5=0 then begin D.Step(3530); goto B3530 end else begin D.Step(3514); goto B3514 end;
  B3514:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := Ord((Cardinal(9)<32) and Odd(Cardinal(v1) shr (9 and 31)));
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(3530); goto B3530 end else begin D.Step(3521); goto B3521 end;
  B3521:
    v1 := D.Global(5);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Check(D.Frame^+16);
    v3 := D.Check(v2);
    D.Words[v3] := D.Words[v3] or (1 shl 9);
    begin D.Step(3452); goto B3452 end;
  B3530:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Global(5)];
    v3 := D.Words[D.Global(4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 = 99);
    if v5=0 then begin D.Step(3556); goto B3556 end else begin D.Step(3540); goto B3540 end;
  B3540:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := Ord((Cardinal(10)<32) and Odd(Cardinal(v1) shr (10 and 31)));
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(3556); goto B3556 end else begin D.Step(3547); goto B3547 end;
  B3547:
    v1 := D.Global(5);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Check(D.Frame^+16);
    v3 := D.Check(v2);
    D.Words[v3] := D.Words[v3] or (1 shl 10);
    begin D.Step(3452); goto B3452 end;
  B3556:
    D.ResultWord(14);
    PC := 3560;
    D.Invoke(D.Target(11),2);
    Exit;
  B3560:
    v1 := D.Words[D.Check(D.Frame^+16)];
    D.ResultWord(v1);
    PC := 3565;
    D.Invoke(D.Target(11),3);
    Exit;
  B3565:
    D.ReturnFrame();
    Exit;
  B3566:
    D.ResultWord(162);
    PC := 3571;
    D.Invoke(D.Target(11),2);
    Exit;
  B3571:
    D.ReturnFrame();
    Exit;
  B3572:
    D.ResultWord(178);
    PC := 3577;
    D.Invoke(D.Target(11),2);
    Exit;
  B3577:
    D.ReturnFrame();
    Exit;
  B3578:
    PC := 3580;
    D.Enter(21,D.Frame^);
    Exit;
  B3580:
    PC := 3582;
    D.Enter(21,D.Frame^);
    Exit;
  B3582:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(10);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3589;
    D.Invoke(D.Target(11),9);
    Exit;
  B3589:
    D.ReturnFrame();
    Exit;
  B3590:
    D.ResultWord(226);
    PC := 3595;
    D.Invoke(D.Target(11),2);
    Exit;
  B3595:
    D.ReturnFrame();
    Exit;
  B3596:
    PC := 3599;
    D.Invoke(D.Target(11),19);
    Exit;
  B3599:
    D.ReturnFrame();
    Exit;
  B3600:
    D.ResultWord(242);
    PC := 3605;
    D.Invoke(D.Target(11),2);
    Exit;
  B3605:
    D.ReturnFrame();
    Exit;
  B3606:
    D.ResultWord(194);
    PC := 3611;
    D.Invoke(D.Target(11),2);
    Exit;
  B3611:
    D.ReturnFrame();
    Exit;
  B3612:
    PC := 3614;
    D.Enter(21,D.Frame^);
    Exit;
  B3614:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 3618;
    D.Invoke(D.Target(11),41);
    Exit;
  B3618:
    D.ReturnFrame();
    Exit;
  B3619:
    PC := 3621;
    D.Enter(21,D.Frame^);
    Exit;
  B3621:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 3625;
    D.Invoke(D.Target(11),42);
    Exit;
  B3625:
    D.ReturnFrame();
    Exit;
  B3626:
    v1 := D.Check(D.Frame^+20);
    D.ResultWord(v1);
    PC := 3630;
    D.Enter(19,D.Frame^);
    Exit;
  B3630:
    D.ResultWord(44);
    PC := 3633;
    D.Enter(14,D.Frame^);
    Exit;
  B3633:
    PC := 3635;
    D.Enter(21,D.Frame^);
    Exit;
  B3635:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+20)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3641;
    D.Invoke(D.Target(11),45);
    Exit;
  B3641:
    D.ReturnFrame();
    Exit;
  B3642:
    v1 := D.Check(D.Frame^+20);
    D.ResultWord(v1);
    PC := 3646;
    D.Enter(19,D.Frame^);
    Exit;
  B3646:
    D.ResultWord(44);
    PC := 3649;
    D.Enter(14,D.Frame^);
    Exit;
  B3649:
    PC := 3651;
    D.Enter(21,D.Frame^);
    Exit;
  B3651:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+20)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3657;
    D.Invoke(D.Target(11),46);
    Exit;
  B3657:
    D.ReturnFrame();
    Exit;
  B3658:
    v1 := D.Argument();
    begin D.Step(3659); goto B3659 end;
  B3659:
    v1 := D.Pool()+127;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(18);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 3670;
    D.Enter(1,D.Frame^);
    Exit;
  B3670:
    D.Release(1);
    begin D.Step(3672); goto B3672 end;
  B3672:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine24;
  label B3673, B3680, B3686, B3688, B3690, B3701, B3704, B3720, B3729, B3741, B3745, B3755, B3759, B3769, B3773, B3775, B3782, B3794, B3797, B3807, B3811, B3821, B3825, B3827, B3834, B3846, B3856, B3860, B3862, B3867, B3879, B3882, B3903, B3925, B3931, B3936, B3944;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      3673: goto B3673;
      3680: goto B3680;
      3686: goto B3686;
      3688: goto B3688;
      3690: goto B3690;
      3701: goto B3701;
      3704: goto B3704;
      3720: goto B3720;
      3729: goto B3729;
      3741: goto B3741;
      3745: goto B3745;
      3755: goto B3755;
      3759: goto B3759;
      3769: goto B3769;
      3773: goto B3773;
      3775: goto B3775;
      3782: goto B3782;
      3794: goto B3794;
      3797: goto B3797;
      3807: goto B3807;
      3811: goto B3811;
      3821: goto B3821;
      3825: goto B3825;
      3827: goto B3827;
      3834: goto B3834;
      3846: goto B3846;
      3856: goto B3856;
      3860: goto B3860;
      3862: goto B3862;
      3867: goto B3867;
      3879: goto B3879;
      3882: goto B3882;
      3903: goto B3903;
      3925: goto B3925;
      3931: goto B3931;
      3936: goto B3936;
      3944: goto B3944;
    else D.Trap('invalid continuation') end;
  B3673:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 3680;
    D.Enter(5,D.Frame^);
    Exit;
  B3680:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := Ord(v1 = 2147483520);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(3688); goto B3688 end end else begin D.Step(3686); goto B3686 end;
  B3686:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    begin D.Step(3688); goto B3688 end;
  B3688:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3704); goto B3704 end else begin D.Step(3690); goto B3690 end;
  B3690:
    v1 := D.Pool()+239;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(19);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 3701;
    D.Enter(1,D.Frame^);
    Exit;
  B3701:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B3704:
    D.Words[D.Check(D.Frame^+11)] := 0;
    v1 := -(1);
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := -(1);
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := -(1);
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := -(1);
    D.Words[D.Check(D.Frame^+8)] := v4;
    D.Words[D.Check(D.Frame^+9)] := 0;
    begin D.Step(3720); goto B3720 end;
  B3720:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(v1) + (3));
    v3 := D.Words[D.Check(D.Frame^+11)];
    if (v3<0) or (v3>15) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v2,v3)];
    if v4=0 then begin D.Step(3936); goto B3936 end else begin D.Step(3729); goto B3729 end;
  B3729:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(v1) + (3));
    v3 := D.Words[D.Check(D.Frame^+11)];
    if (v3<0) or (v3>15) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v2,v3)];
    v5 := Ord(v4 = 37);
    if v5=0 then begin D.Step(3782); goto B3782 end else begin D.Step(3741); goto B3741 end;
  B3741:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3782); goto B3782 end else begin D.Step(3745); goto B3745 end;
  B3745:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 = 98);
    if v4=0 then begin D.Step(3759); goto B3759 end else begin D.Step(3755); goto B3755 end;
  B3755:
    D.Words[D.Check(D.Frame^+7)] := 1;
    begin D.Step(3775); goto B3775 end;
  B3759:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 = 119);
    if v4=0 then begin D.Step(3773); goto B3773 end else begin D.Step(3769); goto B3769 end;
  B3769:
    D.Words[D.Check(D.Frame^+7)] := 2;
    begin D.Step(3775); goto B3775 end;
  B3773:
    D.Words[D.Check(D.Frame^+7)] := 4;
    begin D.Step(3775); goto B3775 end;
  B3775:
    D.Words[D.Check(D.Frame^+9)] := 1;
    v1 := D.Check(D.Frame^+11);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(3720); goto B3720 end;
  B3782:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(v1) + (3));
    v3 := D.Words[D.Check(D.Frame^+11)];
    if (v3<0) or (v3>15) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v2,v3)];
    v5 := Ord(v4 = 37);
    if v5=0 then begin D.Step(3834); goto B3834 end else begin D.Step(3794); goto B3794 end;
  B3794:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=0 then begin D.Step(3834); goto B3834 end else begin D.Step(3797); goto B3797 end;
  B3797:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 = 98);
    if v4=0 then begin D.Step(3811); goto B3811 end else begin D.Step(3807); goto B3807 end;
  B3807:
    D.Words[D.Check(D.Frame^+8)] := 1;
    begin D.Step(3827); goto B3827 end;
  B3811:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 = 119);
    if v4=0 then begin D.Step(3825); goto B3825 end else begin D.Step(3821); goto B3821 end;
  B3821:
    D.Words[D.Check(D.Frame^+8)] := 2;
    begin D.Step(3827); goto B3827 end;
  B3825:
    D.Words[D.Check(D.Frame^+8)] := 4;
    begin D.Step(3827); goto B3827 end;
  B3827:
    D.Words[D.Check(D.Frame^+9)] := 0;
    v1 := D.Check(D.Frame^+11);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(3720); goto B3720 end;
  B3834:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(v1) + (3));
    v3 := D.Words[D.Check(D.Frame^+11)];
    if (v3<0) or (v3>15) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v2,v3)];
    v5 := Ord(v4 = 36);
    if v5=0 then begin D.Step(3867); goto B3867 end else begin D.Step(3846); goto B3846 end;
  B3846:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 = 108);
    if v4=0 then begin D.Step(3860); goto B3860 end else begin D.Step(3856); goto B3856 end;
  B3856:
    D.Words[D.Check(D.Frame^+6)] := 8;
    begin D.Step(3862); goto B3862 end;
  B3860:
    D.Words[D.Check(D.Frame^+6)] := 4;
    begin D.Step(3862); goto B3862 end;
  B3862:
    v1 := D.Check(D.Frame^+11);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(3720); goto B3720 end;
  B3867:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(v1) + (3));
    v3 := D.Words[D.Check(D.Frame^+11)];
    if (v3<0) or (v3>15) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v2,v3)];
    v5 := Ord(v4 = 42);
    if v5=0 then begin D.Step(3931); goto B3931 end else begin D.Step(3879); goto B3879 end;
  B3879:
    v1 := -(1);
    D.Words[D.Check(D.Frame^+5)] := v1;
    begin D.Step(3882); goto B3882 end;
  B3882:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Pool()+231;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v3) + (v3));
    if (v4<0) or (v4>28) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v2,v4)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(D.Frame^+11)];
    if (v7<0) or (v7>15) then D.Trap('range');
    v8 := D.Bytes[D.ByteIndex(v6,v7)];
    v9 := Ord(v5 = v8);
    if v9=0 then begin D.Step(3882); goto B3882 end else begin D.Step(3903); goto B3903 end;
  B3903:
    v1 := D.Pool()+231;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v2) + (v2));
    v4 := LongInt(Int64(v3) + (1));
    if (v4<0) or (v4>28) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v1,v4)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(D.Frame^+11)];
    v8 := LongInt(Int64(v7) + (1));
    if (v8<0) or (v8>15) then D.Trap('range');
    v9 := D.Bytes[D.ByteIndex(v6,v8)];
    v10 := Ord(v5 = v9);
    if v10=0 then begin D.Step(3882); goto B3882 end else begin D.Step(3925); goto B3925 end;
  B3925:
    v1 := D.Check(D.Frame^+11);
    Inc(D.Words[D.Check(v1)],2);
    begin D.Step(3720); goto B3720 end;
  B3931:
    v1 := D.Check(D.Frame^+11);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(3720); goto B3720 end;
  B3936:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 3944;
    D.Enter(20,D.Frame^);
    Exit;
  B3944:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine25;
  label B3945, B3952, B3959, B3960, B3962, B3970, B3980, B3985, B3993, B3995, B3997, B4003, B4014, B4016, B4022, B4033, B4035, B4045, B4055, B4059, B4061, B4062, B4070, B4080, B4086, B4091, B4095, B4097, B4105, B4108, B4109, B4119, B4128, B4138, B4143, B4152, B4161, B4164, B4171;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      3945: goto B3945;
      3952: goto B3952;
      3959: goto B3959;
      3960: goto B3960;
      3962: goto B3962;
      3970: goto B3970;
      3980: goto B3980;
      3985: goto B3985;
      3993: goto B3993;
      3995: goto B3995;
      3997: goto B3997;
      4003: goto B4003;
      4014: goto B4014;
      4016: goto B4016;
      4022: goto B4022;
      4033: goto B4033;
      4035: goto B4035;
      4045: goto B4045;
      4055: goto B4055;
      4059: goto B4059;
      4061: goto B4061;
      4062: goto B4062;
      4070: goto B4070;
      4080: goto B4080;
      4086: goto B4086;
      4091: goto B4091;
      4095: goto B4095;
      4097: goto B4097;
      4105: goto B4105;
      4108: goto B4108;
      4109: goto B4109;
      4119: goto B4119;
      4128: goto B4128;
      4138: goto B4138;
      4143: goto B4143;
      4152: goto B4152;
      4161: goto B4161;
      4164: goto B4164;
      4171: goto B4171;
    else D.Trap('invalid continuation') end;
  B3945:
    D.Reserve(3);
    v1 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    begin D.Step(3952); goto B3952 end;
  B3952:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := Ord(v1 < v3);
    if v4=0 then begin D.Step(4171); goto B4171 end else begin D.Step(3959); goto B3959 end;
  B3959:
    PC := 3960;
    D.Enter(9,D.Frame^);
    Exit;
  B3960:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 3962;
    D.Enter(10,D.Frame^);
    Exit;
  B3962:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+244;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(4061); goto B4061 end else begin D.Step(3970); goto B3970 end;
  B3970:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Global(5)];
    v3 := D.Words[D.Global(4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 = 58);
    if v5=0 then begin D.Step(4061); goto B4061 end else begin D.Step(3980); goto B3980 end;
  B3980:
    v1 := D.Words[D.Global(6)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(3995); goto B3995 end else begin D.Step(3985); goto B3985 end;
  B3985:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(8)];
    v3 := D.ExternalWord(D.Target(11),4);
    v4 := LongInt(Int64(v2) + (v3));
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(v4);
    PC := 3993;
    D.Enter(4,D.Frame^);
    Exit;
  B3993:
    begin D.Step(4055); goto B4055 end;
  B3995:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 3997;
    D.Enter(5,D.Frame^);
    Exit;
  B3997:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(4016); goto B4016 end else begin D.Step(4003); goto B4003 end;
  B4003:
    v1 := D.Pool()+245;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(19);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 4014;
    D.Enter(2,D.Frame^);
    Exit;
  B4014:
    D.Release(1);
    begin D.Step(4016); goto B4016 end;
  B4016:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 1);
    if v3=0 then begin D.Step(4035); goto B4035 end else begin D.Step(4022); goto B4022 end;
  B4022:
    v1 := D.Pool()+250;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(17);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 4033;
    D.Enter(2,D.Frame^);
    Exit;
  B4033:
    D.Release(1);
    begin D.Step(4035); goto B4035 end;
  B4035:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Global(8)];
    v4 := D.ExternalWord(D.Target(11),4);
    v5 := LongInt(Int64(v3) + (v4));
    v6 := Ord(v2 <> v5);
    if v6=0 then begin D.Step(4055); goto B4055 end else begin D.Step(4045); goto B4045 end;
  B4045:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(8)];
    v3 := D.ExternalWord(D.Target(11),4);
    v4 := LongInt(Int64(v2) + (v3));
    D.Words[D.Check(Int64(v1)+7)] := v4;
    v5 := D.Global(7);
    Inc(D.Words[D.Check(v5)],1);
    begin D.Step(4055); goto B4055 end;
  B4055:
    v1 := D.Global(5);
    Inc(D.Words[D.Check(v1)],1);
    PC := 4059;
    D.Enter(9,D.Frame^);
    Exit;
  B4059:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 4061;
    D.Enter(10,D.Frame^);
    Exit;
  B4061:
    PC := 4062;
    D.Enter(9,D.Frame^);
    Exit;
  B4062:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+255;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(4097); goto B4097 end else begin D.Step(4070); goto B4070 end;
  B4070:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Global(5)];
    v3 := D.Words[D.Global(4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 = 61);
    if v5=0 then begin D.Step(4097); goto B4097 end else begin D.Step(4080); goto B4080 end;
  B4080:
    v1 := D.Global(5);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Check(D.Frame^+6);
    D.ResultWord(v2);
    PC := 4086;
    D.Enter(13,D.Frame^);
    Exit;
  B4086:
    v1 := D.Words[D.Global(6)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(4108); goto B4108 end else begin D.Step(4091); goto B4091 end;
  B4091:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(v2);
    PC := 4095;
    D.Enter(4,D.Frame^);
    Exit;
  B4095:
    begin D.Step(4108); goto B4108 end;
  B4097:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+256;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(4108); goto B4108 end else begin D.Step(4105); goto B4105 end;
  B4105:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 4108;
    D.Enter(24,D.Frame^);
    Exit;
  B4108:
    PC := 4109;
    D.Enter(9,D.Frame^);
    Exit;
  B4109:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Global(5)];
    v3 := D.Words[D.Global(4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 = 59);
    if v5=0 then begin D.Step(4128); goto B4128 end else begin D.Step(4119); goto B4119 end;
  B4119:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Global(4)];
    v3 := D.Global(5);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(30);
    PC := 4128;
    D.Invoke(D.Target(8),13);
    Exit;
  B4128:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Global(5)];
    v3 := D.Words[D.Global(4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 = 30);
    if v5=0 then begin D.Step(4143); goto B4143 end else begin D.Step(4138); goto B4138 end;
  B4138:
    v1 := D.Global(5);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(4164); goto B4164 end;
  B4143:
    v1 := D.Pool()+257;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(21);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 4152;
    D.Enter(1,D.Frame^);
    Exit;
  B4152:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Global(4)];
    v3 := D.Global(5);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(30);
    PC := 4161;
    D.Invoke(D.Target(8),13);
    Exit;
  B4161:
    v1 := D.Global(5);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(4164); goto B4164 end;
  B4164:
    v1 := D.Words[D.Global(5)];
    D.Words[D.Global(10)] := v1;
    v2 := D.Global(9);
    Inc(D.Words[D.Check(v2)],1);
    begin D.Step(3952); goto B3952 end;
  B4171:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine26;
  label B4172, B4178, B4184, B4190, B4196, B4202, B4208, B4214, B4220, B4226, B4232, B4238, B4244, B4250, B4256, B4262, B4268, B4275, B4282, B4289, B4296, B4303, B4310, B4317, B4324, B4331, B4338, B4345, B4352, B4359, B4366, B4373, B4380, B4387, B4394, B4401, B4408, B4415, B4422, B4429, B4436, B4443, B4450, B4457, B4464, B4471, B4478, B4485, B4492, B4499, B4506, B4513, B4520, B4527, B4534, B4541, B4548, B4555, B4562, B4569, B4576, B4583, B4590, B4597, B4604, B4611, B4618, B4625, B4632, B4639, B4646, B4653, B4660, B4667, B4674, B4681, B4688, B4695, B4702, B4709, B4716, B4723, B4730, B4737, B4744, B4751, B4758, B4765, B4772, B4779, B4786, B4793, B4800, B4807, B4814, B4821;
  var v1: LongInt;
  begin
    case PC of
      4172: goto B4172;
      4178: goto B4178;
      4184: goto B4184;
      4190: goto B4190;
      4196: goto B4196;
      4202: goto B4202;
      4208: goto B4208;
      4214: goto B4214;
      4220: goto B4220;
      4226: goto B4226;
      4232: goto B4232;
      4238: goto B4238;
      4244: goto B4244;
      4250: goto B4250;
      4256: goto B4256;
      4262: goto B4262;
      4268: goto B4268;
      4275: goto B4275;
      4282: goto B4282;
      4289: goto B4289;
      4296: goto B4296;
      4303: goto B4303;
      4310: goto B4310;
      4317: goto B4317;
      4324: goto B4324;
      4331: goto B4331;
      4338: goto B4338;
      4345: goto B4345;
      4352: goto B4352;
      4359: goto B4359;
      4366: goto B4366;
      4373: goto B4373;
      4380: goto B4380;
      4387: goto B4387;
      4394: goto B4394;
      4401: goto B4401;
      4408: goto B4408;
      4415: goto B4415;
      4422: goto B4422;
      4429: goto B4429;
      4436: goto B4436;
      4443: goto B4443;
      4450: goto B4450;
      4457: goto B4457;
      4464: goto B4464;
      4471: goto B4471;
      4478: goto B4478;
      4485: goto B4485;
      4492: goto B4492;
      4499: goto B4499;
      4506: goto B4506;
      4513: goto B4513;
      4520: goto B4520;
      4527: goto B4527;
      4534: goto B4534;
      4541: goto B4541;
      4548: goto B4548;
      4555: goto B4555;
      4562: goto B4562;
      4569: goto B4569;
      4576: goto B4576;
      4583: goto B4583;
      4590: goto B4590;
      4597: goto B4597;
      4604: goto B4604;
      4611: goto B4611;
      4618: goto B4618;
      4625: goto B4625;
      4632: goto B4632;
      4639: goto B4639;
      4646: goto B4646;
      4653: goto B4653;
      4660: goto B4660;
      4667: goto B4667;
      4674: goto B4674;
      4681: goto B4681;
      4688: goto B4688;
      4695: goto B4695;
      4702: goto B4702;
      4709: goto B4709;
      4716: goto B4716;
      4723: goto B4723;
      4730: goto B4730;
      4737: goto B4737;
      4744: goto B4744;
      4751: goto B4751;
      4758: goto B4758;
      4765: goto B4765;
      4772: goto B4772;
      4779: goto B4779;
      4786: goto B4786;
      4793: goto B4793;
      4800: goto B4800;
      4807: goto B4807;
      4814: goto B4814;
      4821: goto B4821;
    else D.Trap('invalid continuation') end;
  B4172:
    v1 := D.Pool()+263;
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 4178;
    D.Enter(4,D.Frame^);
    Exit;
  B4178:
    v1 := D.Pool()+265;
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 4184;
    D.Enter(4,D.Frame^);
    Exit;
  B4184:
    v1 := D.Pool()+267;
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(2);
    PC := 4190;
    D.Enter(4,D.Frame^);
    Exit;
  B4190:
    v1 := D.Pool()+269;
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(3);
    PC := 4196;
    D.Enter(4,D.Frame^);
    Exit;
  B4196:
    v1 := D.Pool()+271;
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(4);
    PC := 4202;
    D.Enter(4,D.Frame^);
    Exit;
  B4202:
    v1 := D.Pool()+273;
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(5);
    PC := 4208;
    D.Enter(4,D.Frame^);
    Exit;
  B4208:
    v1 := D.Pool()+275;
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(6);
    PC := 4214;
    D.Enter(4,D.Frame^);
    Exit;
  B4214:
    v1 := D.Pool()+277;
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(7);
    PC := 4220;
    D.Enter(4,D.Frame^);
    Exit;
  B4220:
    v1 := D.Pool()+279;
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(8);
    PC := 4226;
    D.Enter(4,D.Frame^);
    Exit;
  B4226:
    v1 := D.Pool()+281;
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(9);
    PC := 4232;
    D.Enter(4,D.Frame^);
    Exit;
  B4232:
    v1 := D.Pool()+283;
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(10);
    PC := 4238;
    D.Enter(4,D.Frame^);
    Exit;
  B4238:
    v1 := D.Pool()+285;
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(11);
    PC := 4244;
    D.Enter(4,D.Frame^);
    Exit;
  B4244:
    v1 := D.Pool()+287;
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(12);
    PC := 4250;
    D.Enter(4,D.Frame^);
    Exit;
  B4250:
    v1 := D.Pool()+289;
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(13);
    PC := 4256;
    D.Enter(4,D.Frame^);
    Exit;
  B4256:
    v1 := D.Pool()+291;
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(14);
    PC := 4262;
    D.Enter(4,D.Frame^);
    Exit;
  B4262:
    v1 := D.Pool()+292;
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(15);
    PC := 4268;
    D.Enter(4,D.Frame^);
    Exit;
  B4268:
    v1 := D.Pool()+294;
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(16);
    PC := 4275;
    D.Enter(4,D.Frame^);
    Exit;
  B4275:
    v1 := D.Pool()+296;
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(17);
    PC := 4282;
    D.Enter(4,D.Frame^);
    Exit;
  B4282:
    v1 := D.Pool()+298;
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(18);
    PC := 4289;
    D.Enter(4,D.Frame^);
    Exit;
  B4289:
    v1 := D.Pool()+300;
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(19);
    PC := 4296;
    D.Enter(4,D.Frame^);
    Exit;
  B4296:
    v1 := D.Pool()+302;
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(20);
    PC := 4303;
    D.Enter(4,D.Frame^);
    Exit;
  B4303:
    v1 := D.Pool()+304;
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(21);
    PC := 4310;
    D.Enter(4,D.Frame^);
    Exit;
  B4310:
    v1 := D.Pool()+306;
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(22);
    PC := 4317;
    D.Enter(4,D.Frame^);
    Exit;
  B4317:
    v1 := D.Pool()+308;
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(23);
    PC := 4324;
    D.Enter(4,D.Frame^);
    Exit;
  B4324:
    v1 := D.Pool()+310;
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(24);
    PC := 4331;
    D.Enter(4,D.Frame^);
    Exit;
  B4331:
    v1 := D.Pool()+312;
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(25);
    PC := 4338;
    D.Enter(4,D.Frame^);
    Exit;
  B4338:
    v1 := D.Pool()+314;
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(26);
    PC := 4345;
    D.Enter(4,D.Frame^);
    Exit;
  B4345:
    v1 := D.Pool()+316;
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(27);
    PC := 4352;
    D.Enter(4,D.Frame^);
    Exit;
  B4352:
    v1 := D.Pool()+318;
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(28);
    PC := 4359;
    D.Enter(4,D.Frame^);
    Exit;
  B4359:
    v1 := D.Pool()+320;
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(29);
    PC := 4366;
    D.Enter(4,D.Frame^);
    Exit;
  B4366:
    v1 := D.Pool()+322;
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(30);
    PC := 4373;
    D.Enter(4,D.Frame^);
    Exit;
  B4373:
    v1 := D.Pool()+324;
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(31);
    PC := 4380;
    D.Enter(4,D.Frame^);
    Exit;
  B4380:
    v1 := D.Pool()+326;
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(32);
    PC := 4387;
    D.Enter(4,D.Frame^);
    Exit;
  B4387:
    v1 := D.Pool()+328;
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(33);
    PC := 4394;
    D.Enter(4,D.Frame^);
    Exit;
  B4394:
    v1 := D.Pool()+330;
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(34);
    PC := 4401;
    D.Enter(4,D.Frame^);
    Exit;
  B4401:
    v1 := D.Pool()+332;
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(35);
    PC := 4408;
    D.Enter(4,D.Frame^);
    Exit;
  B4408:
    v1 := D.Pool()+334;
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(36);
    PC := 4415;
    D.Enter(4,D.Frame^);
    Exit;
  B4415:
    v1 := D.Pool()+336;
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(37);
    PC := 4422;
    D.Enter(4,D.Frame^);
    Exit;
  B4422:
    v1 := D.Pool()+338;
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(38);
    PC := 4429;
    D.Enter(4,D.Frame^);
    Exit;
  B4429:
    v1 := D.Pool()+340;
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(39);
    PC := 4436;
    D.Enter(4,D.Frame^);
    Exit;
  B4436:
    v1 := D.Pool()+342;
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(40);
    PC := 4443;
    D.Enter(4,D.Frame^);
    Exit;
  B4443:
    v1 := D.Pool()+344;
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(41);
    PC := 4450;
    D.Enter(4,D.Frame^);
    Exit;
  B4450:
    v1 := D.Pool()+346;
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(42);
    PC := 4457;
    D.Enter(4,D.Frame^);
    Exit;
  B4457:
    v1 := D.Pool()+348;
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(43);
    PC := 4464;
    D.Enter(4,D.Frame^);
    Exit;
  B4464:
    v1 := D.Pool()+350;
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(44);
    PC := 4471;
    D.Enter(4,D.Frame^);
    Exit;
  B4471:
    v1 := D.Pool()+352;
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(45);
    PC := 4478;
    D.Enter(4,D.Frame^);
    Exit;
  B4478:
    v1 := D.Pool()+354;
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(46);
    PC := 4485;
    D.Enter(4,D.Frame^);
    Exit;
  B4485:
    v1 := D.Pool()+356;
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(47);
    PC := 4492;
    D.Enter(4,D.Frame^);
    Exit;
  B4492:
    v1 := D.Pool()+358;
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(48);
    PC := 4499;
    D.Enter(4,D.Frame^);
    Exit;
  B4499:
    v1 := D.Pool()+360;
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(49);
    PC := 4506;
    D.Enter(4,D.Frame^);
    Exit;
  B4506:
    v1 := D.Pool()+362;
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(50);
    PC := 4513;
    D.Enter(4,D.Frame^);
    Exit;
  B4513:
    v1 := D.Pool()+364;
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(51);
    PC := 4520;
    D.Enter(4,D.Frame^);
    Exit;
  B4520:
    v1 := D.Pool()+366;
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(52);
    PC := 4527;
    D.Enter(4,D.Frame^);
    Exit;
  B4527:
    v1 := D.Pool()+368;
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(53);
    PC := 4534;
    D.Enter(4,D.Frame^);
    Exit;
  B4534:
    v1 := D.Pool()+370;
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(54);
    PC := 4541;
    D.Enter(4,D.Frame^);
    Exit;
  B4541:
    v1 := D.Pool()+372;
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(55);
    PC := 4548;
    D.Enter(4,D.Frame^);
    Exit;
  B4548:
    v1 := D.Pool()+373;
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(56);
    PC := 4555;
    D.Enter(4,D.Frame^);
    Exit;
  B4555:
    v1 := D.Pool()+374;
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(57);
    PC := 4562;
    D.Enter(4,D.Frame^);
    Exit;
  B4562:
    v1 := D.Pool()+376;
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(58);
    PC := 4569;
    D.Enter(4,D.Frame^);
    Exit;
  B4569:
    v1 := D.Pool()+378;
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(59);
    PC := 4576;
    D.Enter(4,D.Frame^);
    Exit;
  B4576:
    v1 := D.Pool()+379;
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(60);
    PC := 4583;
    D.Enter(4,D.Frame^);
    Exit;
  B4583:
    v1 := D.Pool()+380;
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(61);
    PC := 4590;
    D.Enter(4,D.Frame^);
    Exit;
  B4590:
    v1 := D.Pool()+381;
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(62);
    PC := 4597;
    D.Enter(4,D.Frame^);
    Exit;
  B4597:
    v1 := D.Pool()+383;
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(63);
    PC := 4604;
    D.Enter(4,D.Frame^);
    Exit;
  B4604:
    v1 := D.Pool()+385;
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(64);
    PC := 4611;
    D.Enter(4,D.Frame^);
    Exit;
  B4611:
    v1 := D.Pool()+387;
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(65);
    PC := 4618;
    D.Enter(4,D.Frame^);
    Exit;
  B4618:
    v1 := D.Pool()+389;
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(66);
    PC := 4625;
    D.Enter(4,D.Frame^);
    Exit;
  B4625:
    v1 := D.Pool()+391;
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(67);
    PC := 4632;
    D.Enter(4,D.Frame^);
    Exit;
  B4632:
    v1 := D.Pool()+393;
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(68);
    PC := 4639;
    D.Enter(4,D.Frame^);
    Exit;
  B4639:
    v1 := D.Pool()+395;
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(69);
    PC := 4646;
    D.Enter(4,D.Frame^);
    Exit;
  B4646:
    v1 := D.Pool()+397;
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(70);
    PC := 4653;
    D.Enter(4,D.Frame^);
    Exit;
  B4653:
    v1 := D.Pool()+399;
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(71);
    PC := 4660;
    D.Enter(4,D.Frame^);
    Exit;
  B4660:
    v1 := D.Pool()+401;
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(72);
    PC := 4667;
    D.Enter(4,D.Frame^);
    Exit;
  B4667:
    v1 := D.Pool()+403;
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(73);
    PC := 4674;
    D.Enter(4,D.Frame^);
    Exit;
  B4674:
    v1 := D.Pool()+405;
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(74);
    PC := 4681;
    D.Enter(4,D.Frame^);
    Exit;
  B4681:
    v1 := D.Pool()+406;
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(75);
    PC := 4688;
    D.Enter(4,D.Frame^);
    Exit;
  B4688:
    v1 := D.Pool()+408;
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(76);
    PC := 4695;
    D.Enter(4,D.Frame^);
    Exit;
  B4695:
    v1 := D.Pool()+410;
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(77);
    PC := 4702;
    D.Enter(4,D.Frame^);
    Exit;
  B4702:
    v1 := D.Pool()+411;
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(78);
    PC := 4709;
    D.Enter(4,D.Frame^);
    Exit;
  B4709:
    v1 := D.Pool()+413;
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(79);
    PC := 4716;
    D.Enter(4,D.Frame^);
    Exit;
  B4716:
    v1 := D.Pool()+414;
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(80);
    PC := 4723;
    D.Enter(4,D.Frame^);
    Exit;
  B4723:
    v1 := D.Pool()+415;
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(81);
    PC := 4730;
    D.Enter(4,D.Frame^);
    Exit;
  B4730:
    v1 := D.Pool()+417;
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(82);
    PC := 4737;
    D.Enter(4,D.Frame^);
    Exit;
  B4737:
    v1 := D.Pool()+419;
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(83);
    PC := 4744;
    D.Enter(4,D.Frame^);
    Exit;
  B4744:
    v1 := D.Pool()+421;
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(84);
    PC := 4751;
    D.Enter(4,D.Frame^);
    Exit;
  B4751:
    v1 := D.Pool()+423;
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(85);
    PC := 4758;
    D.Enter(4,D.Frame^);
    Exit;
  B4758:
    v1 := D.Pool()+425;
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(86);
    PC := 4765;
    D.Enter(4,D.Frame^);
    Exit;
  B4765:
    v1 := D.Pool()+427;
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(87);
    PC := 4772;
    D.Enter(4,D.Frame^);
    Exit;
  B4772:
    v1 := D.Pool()+429;
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(88);
    PC := 4779;
    D.Enter(4,D.Frame^);
    Exit;
  B4779:
    v1 := D.Pool()+431;
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(89);
    PC := 4786;
    D.Enter(4,D.Frame^);
    Exit;
  B4786:
    v1 := D.Pool()+433;
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(90);
    PC := 4793;
    D.Enter(4,D.Frame^);
    Exit;
  B4793:
    v1 := D.Pool()+435;
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(91);
    PC := 4800;
    D.Enter(4,D.Frame^);
    Exit;
  B4800:
    v1 := D.Pool()+437;
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(92);
    PC := 4807;
    D.Enter(4,D.Frame^);
    Exit;
  B4807:
    v1 := D.Pool()+439;
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(93);
    PC := 4814;
    D.Enter(4,D.Frame^);
    Exit;
  B4814:
    v1 := D.Pool()+441;
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(94);
    PC := 4821;
    D.Enter(4,D.Frame^);
    Exit;
  B4821:
    v1 := D.Pool()+443;
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(95);
    PC := 4828;
    D.Enter(4,D.Frame^);
    Exit;
  end;
  procedure Routine26_1;
  label B4828, B4835, B4842, B4849, B4856, B4863, B4870, B4877;
  var v1: LongInt;
  begin
    case PC of
      4828: goto B4828;
      4835: goto B4835;
      4842: goto B4842;
      4849: goto B4849;
      4856: goto B4856;
      4863: goto B4863;
      4870: goto B4870;
      4877: goto B4877;
    else D.Trap('invalid continuation') end;
  B4828:
    v1 := D.Pool()+445;
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(96);
    PC := 4835;
    D.Enter(4,D.Frame^);
    Exit;
  B4835:
    v1 := D.Pool()+447;
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(97);
    PC := 4842;
    D.Enter(4,D.Frame^);
    Exit;
  B4842:
    v1 := D.Pool()+448;
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(98);
    PC := 4849;
    D.Enter(4,D.Frame^);
    Exit;
  B4849:
    v1 := D.Pool()+449;
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(99);
    PC := 4856;
    D.Enter(4,D.Frame^);
    Exit;
  B4856:
    v1 := D.Pool()+451;
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(100);
    PC := 4863;
    D.Enter(4,D.Frame^);
    Exit;
  B4863:
    v1 := D.Pool()+453;
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(101);
    PC := 4870;
    D.Enter(4,D.Frame^);
    Exit;
  B4870:
    v1 := D.Pool()+455;
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(102);
    PC := 4877;
    D.Enter(4,D.Frame^);
    Exit;
  B4877:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine27;
  label B4878, B4884, B4903, B4909;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      4878: goto B4878;
      4884: goto B4884;
      4903: goto B4903;
      4909: goto B4909;
    else D.Trap('invalid continuation') end;
  B4878:
    v1 := D.ExternalWord(D.Target(7),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4909); goto B4909 end else begin D.Step(4884); goto B4884 end;
  B4884:
    v1 := D.ExternalWord(D.Target(7),9);
    v2 := D.Pool()+457;
    v3 := D.Reserve(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(12);
    D.SaveValues();
    D.Store(v3);
    v4 := D.Take();
    v5 := D.Words[D.Global(11)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    D.RestoreValues(v4);
    D.ResultWord(0);
    PC := 4903;
    D.Invoke(D.Target(6),13);
    Exit;
  B4903:
    D.Release(1);
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B4909:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B4910, B4946, B4953, B4964, B4967, B4969, B4978, B4981, B4983, B4987, B5003, B5013, B5049, B5063, B5065, B5074, B5081, B5091, B5093, B5105, B5107, B5115, B5125, B5130, B5134, B5139, B5143, B5179, B5197, B5201, B5211, B5213, B5218, B5220, B5221;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      4910: goto B4910;
      4946: goto B4946;
      4953: goto B4953;
      4964: goto B4964;
      4967: goto B4967;
      4969: goto B4969;
      4978: goto B4978;
      4981: goto B4981;
      4983: goto B4983;
      4987: goto B4987;
      5003: goto B5003;
      5013: goto B5013;
      5049: goto B5049;
      5063: goto B5063;
      5065: goto B5065;
      5074: goto B5074;
      5081: goto B5081;
      5091: goto B5091;
      5093: goto B5093;
      5105: goto B5105;
      5107: goto B5107;
      5115: goto B5115;
      5125: goto B5125;
      5130: goto B5130;
      5134: goto B5134;
      5139: goto B5139;
      5143: goto B5143;
      5179: goto B5179;
      5197: goto B5197;
      5201: goto B5201;
      5211: goto B5211;
      5213: goto B5213;
      5218: goto B5218;
      5220: goto B5220;
      5221: goto B5221;
    else D.Trap('invalid continuation') end;
  B4910:
    D.Words[D.Global(2)] := 2147483520;
    D.Words[D.Global(3)] := 2147483520;
    v1 := -(1);
    D.Words[D.Global(4)] := v1;
    D.Words[D.Global(14)] := 2147483520;
    v2 := D.Global(3);
    v3 := D.Global(4);
    v4 := -(1);
    D.Words[D.Check(Int64(v3)+0)] := v4;
    D.Words[D.Check(Int64(v2)+0)] := 2147483520;
    v5 := D.ExternalAddress(D.Target(11),2);
    v6 := D.ExternalAddress(D.Target(11),3);
    v7 := -(1);
    D.Words[D.Check(Int64(v6)+0)] := v7;
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(100);
    D.ResultWord(1);
    PC := 4946;
    D.Invoke(D.Target(2),10);
    Exit;
  B4946:
    v1 := D.ExternalWord(D.Target(10),3);
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(4967); goto B4967 end else begin D.Step(4953); goto B4953 end;
  B4953:
    v1 := D.Pool()+461;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(18);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 4964;
    D.Invoke(D.Target(5),5);
    Exit;
  B4964:
    D.Finished^ := True;
    Exit;
  B4967:
    PC := 4969;
    D.Enter(26,D.Frame^);
    Exit;
  B4969:
    v1 := D.Pool()+466;
    v2 := D.Global(8);
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(v2);
    PC := 4978;
    D.Invoke(D.Target(10),5);
    Exit;
  B4978:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4983); goto B4983 end else begin D.Step(4981); goto B4981 end;
  B4981:
    D.Words[D.Global(8)] := 0;
    begin D.Step(4983); goto B4983 end;
  B4983:
    D.Words[D.Global(6)] := 0;
    D.Words[D.Global(12)] := 0;
    begin D.Step(4987); goto B4987 end;
  B4987:
    v1 := D.Global(6);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Pool()+467;
    v3 := D.Reserve(0);
    v4 := D.Words[D.Global(6)];
    D.Store(v4);
    D.ResultWord(v2);
    D.ResultWord(17);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 5003;
    D.Invoke(D.Target(5),5);
    Exit;
  B5003:
    D.Release(1);
    D.Words[D.Global(13)] := 0;
    D.Words[D.ExternalAddress(D.Target(11),4)] := 0;
    D.Words[D.Global(7)] := 0;
    begin D.Step(5013); goto B5013 end;
  B5013:
    v1 := D.Reserve(1);
    D.Words[D.Global(15)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Global(11)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 255;
    v4 := D.Pool()+472;
    D.ResultWord(v4);
    D.ResultWord(6);
    D.SaveValues();
    v5 := D.Words[D.Global(15)];
    v6 := D.ExternalWord(D.Target(10),2);
    v7 := D.Words[D.Global(13)];
    v8 := D.ExternalWord(D.Target(10),3);
    if (v7<0) or (v7>v8) then D.Trap('range');
    v9 := LongInt(Int64(v7) + (v7));
    v10 := LongInt(Int64(v6) + (v9));
    v11 := D.Words[D.Check(Int64(v10)+0)];
    D.Words[D.Check(Int64(v5)+0)] := v11;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 5049;
    D.Invoke(D.Target(8),4);
    Exit;
  B5049:
    D.Release(3);
    v1 := D.Global(14);
    v2 := D.Words[D.Global(11)];
    v3 := D.Pool()+474;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(255);
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 5063;
    D.Invoke(D.Target(7),1);
    Exit;
  B5063:
    PC := 5065;
    D.Enter(27,D.Frame^);
    Exit;
  B5065:
    v1 := D.Global(3);
    v2 := D.Global(4);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.SaveValues();
    v3 := D.Words[D.Global(14)];
    D.ResultWord(v3);
    PC := 5074;
    D.Invoke(D.Target(7),18);
    Exit;
  B5074:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 5081;
    D.Invoke(D.Target(2),10);
    Exit;
  B5081:
    v1 := D.Words[D.Global(14)];
    v2 := D.Words[D.Global(3)];
    v3 := D.Words[D.Global(4)];
    v4 := LongInt(Int64(v3) + (1));
    v5 := LongInt(Int64(v4) - (1));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v5);
    PC := 5091;
    D.Invoke(D.Target(7),30);
    Exit;
  B5091:
    PC := 5093;
    D.Enter(27,D.Frame^);
    Exit;
  B5093:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Global(4)];
    if (v2<0) or (v2>v2) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(30);
    v3 := D.Global(14);
    D.ResultWord(v3);
    PC := 5105;
    D.Invoke(D.Target(7),3);
    Exit;
  B5105:
    PC := 5107;
    D.Enter(27,D.Frame^);
    Exit;
  B5107:
    D.Words[D.Global(5)] := 0;
    D.Words[D.Global(9)] := 0;
    D.Words[D.Global(10)] := 0;
    PC := 5115;
    D.Enter(25,D.Frame^);
    Exit;
  B5115:
    v1 := D.Global(13);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(13)];
    v3 := D.ExternalWord(D.Target(10),3);
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(5013); goto B5013 end else begin D.Step(5125); goto B5125 end;
  B5125:
    v1 := D.Words[D.Global(12)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(5134); goto B5134 end else begin D.Step(5130); goto B5130 end;
  B5130:
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B5134:
    v1 := D.Words[D.Global(6)];
    v2 := Ord(v1 >= 2);
    if v2=0 then begin D.Step(4987); goto B4987 end else begin D.Step(5139); goto B5139 end;
  B5139:
    v1 := D.Words[D.Global(7)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4987); goto B4987 end else begin D.Step(5143); goto B5143 end;
  B5143:
    v1 := D.Reserve(1);
    D.Words[D.Global(15)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Global(11)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 255;
    v4 := D.Pool()+475;
    D.ResultWord(v4);
    D.ResultWord(6);
    D.SaveValues();
    v5 := D.Words[D.Global(15)];
    v6 := D.ExternalWord(D.Target(10),2);
    v7 := D.ExternalWord(D.Target(10),3);
    if (0<0) or (0>v7) then D.Trap('range');
    v8 := LongInt(Int64(0) + (0));
    v9 := LongInt(Int64(v6) + (v8));
    v10 := D.Words[D.Check(Int64(v9)+0)];
    D.Words[D.Check(Int64(v5)+0)] := v10;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 5179;
    D.Invoke(D.Target(8),4);
    Exit;
  B5179:
    D.Release(3);
    v1 := D.Global(14);
    D.Store(v1);
    v2 := D.Words[D.Global(11)];
    v3 := D.Pool()+477;
    v4 := D.ExternalWord(D.Target(11),4);
    D.ResultWord(v2);
    D.ResultWord(255);
    D.ResultWord(v3);
    D.ResultWord(1);
    D.ResultWord(v4);
    PC := 5197;
    D.Invoke(D.Target(7),2);
    Exit;
  B5197:
    D.Release(1);
    PC := 5201;
    D.Enter(27,D.Frame^);
    Exit;
  B5201:
    v1 := D.Words[D.Global(14)];
    v2 := D.ExternalWord(D.Target(11),2);
    v3 := D.ExternalWord(D.Target(11),4);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5211;
    D.Invoke(D.Target(7),31);
    Exit;
  B5211:
    PC := 5213;
    D.Enter(27,D.Frame^);
    Exit;
  B5213:
    v1 := D.Global(14);
    D.ResultWord(v1);
    PC := 5218;
    D.Invoke(D.Target(7),3);
    Exit;
  B5218:
    PC := 5220;
    D.Enter(27,D.Frame^);
    Exit;
  B5220:
    PC := 5221;
    D.Enter(6,D.Frame^);
    Exit;
  B5221:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    112..261: Routine1;
    262..276: Routine2;
    277..649: Routine3;
    655..744: Routine4;
    747..787: Routine5;
    789..855: Routine7;
    856..879: Routine6;
    880..908: Routine8;
    909..929: Routine9;
    930..1069: Routine10;
    1076..1220: Routine11;
    1224..1265: Routine12;
    1266..1320: Routine13;
    1321..1346: Routine14;
    1349..1774: Routine15;
    1798..1958: Routine16;
    1959..2021: Routine17;
    2025..2127: Routine18;
    2131..2269: Routine19;
    2270..2317: Routine21;
    2322..2401: Routine22;
    2402..2456: Routine23;
    2458..2781: Routine20;
    2783..3094: Routine20_1;
    3102..3434: Routine20_2;
    3439..3672: Routine20_3;
    3673..3944: Routine24;
    3945..4171: Routine25;
    4172..4821: Routine26;
    4828..4877: Routine26_1;
    4878..4909: Routine27;
    4910..5221: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

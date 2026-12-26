unit ExAot13_shell;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from major/shell.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init13(var Image: TCodeModule);
procedure Run13(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init13(var Image: TCodeModule);
  const DataBytes: array[0..531] of Byte = (
    115,104,101,108,108,0,0,0,115,104,101,108,108,32,32,118,49,46,48,50,48,32,32,40,99,41,32,49,57,57,48,32,
    75,82,79,78,79,83,0,0,112,114,111,102,105,108,101,46,64,0,0,0,32,37,37,115,92,110,0,0,32,37,37,115,
    92,110,0,0,67,68,61,37,115,0,0,0,0,0,0,0,112,114,111,102,105,108,101,0,98,121,101,0,104,111,109,101,
    0,0,0,0,0,0,0,0,0,0,0,0,35,104,111,109,101,32,105,115,32,34,37,115,34,92,110,0,35,104,111,109,
    101,32,105,115,32,110,111,116,32,100,101,102,105,110,101,100,92,110,0,0,0,0,0,0,92,110,0,0,92,110,0,0,
    37,115,95,117,112,46,64,0,85,83,69,82,0,0,0,0,37,115,92,110,32,32,34,115,104,101,108,108,34,32,45,32,
    105,110,116,101,114,102,97,99,101,32,119,105,116,104,32,115,121,115,116,101,109,32,117,116,105,108,105,116,121,32,40,99,
    41,32,75,82,79,78,79,83,92,110,117,115,97,103,101,58,92,110,32,32,32,115,104,101,108,108,32,114,111,111,116,61,
    114,111,111,116,95,100,105,114,32,91,112,114,111,102,105,108,101,61,102,105,108,101,93,92,110,32,32,32,115,104,101,108,
    108,32,104,111,109,101,61,104,111,109,101,95,100,105,114,32,91,112,114,111,102,105,108,101,61,102,105,108,101,93,92,110,
    0,0,0,0,32,32,32,115,104,101,108,108,32,60,99,111,109,109,97,110,100,95,102,105,108,101,32,123,32,119,111,114,
    100,32,125,92,110,32,32,32,115,104,101,108,108,92,110,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,
    32,32,32,32,32,32,32,32,32,72,97,100,114,105,97,110,44,32,83,101,112,32,51,32,49,57,57,48,92,110,0,0,
    37,115,92,110,0,0,0,0,114,111,111,116,0,0,0,0,104,111,109,101,0,0,0,0,63,4,0,0,76,0,0,0,
    153,0,0,0,184,0,0,0,223,0,0,0,253,0,0,0,2,3,0,0,19,1,0,0,144,1,0,0,118,2,0,0,
    91,2,0,0,247,2,0,0,13,3,0,0,97,3,0,0,106,3,0,0,108,3,0,0,164,3,0,0,198,3,0,0,
    221,3,0,0,4,0,0,0,8,0,0,0,3,0,0,0,64,0,0,0);

  begin with Image do begin
    Name := 'shell'; Path := Name+'.pas';
    Pool := 110; Procs := 19; Code := Procs;
    Multi := 2; Extra := 72;
    Globals := 27; SetLength(Imports,17);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 32;
    Imports[1].Target := 43;
    Imports[2].Target := 37;
    Imports[3].Target := 40;
    Imports[4].Target := 34;
    Imports[5].Target := 36;
    Imports[6].Target := 8;
    Imports[7].Target := 6;
    Imports[8].Target := 7;
    Imports[9].Target := 45;
    Imports[10].Target := 46;
    Imports[11].Target := 48;
    Imports[12].Target := 39;
    Imports[13].Target := 59;
    Imports[14].Target := 42;
    Imports[15].Target := 56;
    Imports[16].Target := 3;
  end end;

procedure Run13(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B76, B82, B84, B86, B92, B101, B106, B121, B123, B133, B138, B144, B152;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      76: goto B76;
      82: goto B82;
      84: goto B84;
      86: goto B86;
      92: goto B92;
      101: goto B101;
      106: goto B106;
      121: goto B121;
      123: goto B123;
      133: goto B133;
      138: goto B138;
      144: goto B144;
      152: goto B152;
    else D.Trap('invalid continuation') end;
  B76:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(84); goto B84 end else begin D.Step(82); goto B82 end;
  B82:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B84:
    D.Words[D.Check(D.Frame^+8)] := 0;
    begin D.Step(86); goto B86 end;
  B86:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^-2)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(133); goto B133 end else begin D.Step(92); goto B92 end;
  B92:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^-2)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    if v4=0 then begin D.Step(133); goto B133 end else begin D.Step(101); goto B101 end;
  B101:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(133); goto B133 end else begin D.Step(106); goto B106 end;
  B106:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := D.Words[D.Check(D.Frame^-1)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(D.Frame^-2)];
    if (v6<0) or (v6>v7) then D.Trap('range');
    v8 := D.Bytes[D.ByteIndex(v5,v6)];
    v9 := Ord(v4 <> v8);
    if v9=0 then begin D.Step(123); goto B123 end else begin D.Step(121); goto B121 end;
  B121:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B123:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+8)] := v4;
    begin D.Step(86); goto B86 end;
  B133:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.ResultWord(0); begin D.Step(152); goto B152 end end else begin D.Step(138); goto B138 end;
  B138:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^-2)];
    v3 := Ord(v1 > v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(152); goto B152 end end else begin D.Step(144); goto B144 end;
  B144:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^-2)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4=0);
    D.ResultWord(v5);
    begin D.Step(152); goto B152 end;
  B152:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B153, B158, B164, B175, B183;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      153: goto B153;
      158: goto B158;
      164: goto B164;
      175: goto B175;
      183: goto B183;
    else D.Trap('invalid continuation') end;
  B153:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    begin D.Step(158); goto B158 end;
  B158:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 <= v3);
    if v4=0 then begin D.Step(183); goto B183 end else begin D.Step(164); goto B164 end;
  B164:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v1,v3)];
    v6 := Ord(v5 = 32);
    if v6=0 then begin D.Step(183); goto B183 end else begin D.Step(175); goto B175 end;
  B175:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (1));
    D.Words[D.Check(Int64(v1)+0)] := v3;
    begin D.Step(158); goto B158 end;
  B183:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B184, B189, B195, B206, B214, B222;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      184: goto B184;
      189: goto B189;
      195: goto B195;
      206: goto B206;
      214: goto B214;
      222: goto B222;
    else D.Trap('invalid continuation') end;
  B184:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    begin D.Step(189); goto B189 end;
  B189:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 <= v3);
    if v4=0 then begin D.Step(222); goto B222 end else begin D.Step(195); goto B195 end;
  B195:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v1,v3)];
    v6 := Ord(v5 <> 32);
    if v6=0 then begin D.Step(222); goto B222 end else begin D.Step(206); goto B206 end;
  B206:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v1,v3)];
    if v5=0 then begin D.Step(222); goto B222 end else begin D.Step(214); goto B214 end;
  B214:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (1));
    D.Words[D.Check(Int64(v1)+0)] := v3;
    begin D.Step(189); goto B189 end;
  B222:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B223, B229, B231, B238, B251;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      223: goto B223;
      229: goto B229;
      231: goto B231;
      238: goto B238;
      251: goto B251;
    else D.Trap('invalid continuation') end;
  B223:
    D.SaveValues();
    v1 := D.ExternalWord(D.Target(12),8);
    if v1=0 then begin D.Step(231); goto B231 end else begin D.Step(229); goto B229 end;
  B229:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B231:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 238;
    D.Invoke(D.Target(9),5);
    Exit;
  B238:
    v1 := D.ExternalWord(D.Target(12),9);
    v2 := D.Pool()+13;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(6);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 251;
    D.Invoke(D.Target(9),7);
    Exit;
  B251:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B253, B258, B260, B273;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      253: goto B253;
      258: goto B258;
      260: goto B260;
      273: goto B273;
    else D.Trap('invalid continuation') end;
  B253:
    v1 := D.ExternalWord(D.Target(15),2);
    if v1=0 then begin D.Step(260); goto B260 end else begin D.Step(258); goto B258 end;
  B258:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B260:
    v1 := D.ExternalWord(D.Target(15),3);
    v2 := D.Pool()+15;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(6);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 273;
    D.Invoke(D.Target(9),7);
    Exit;
  B273:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B275, B298, B305, B311, B317, B341, B352, B361, B366, B367, B379, B388, B390, B393, B394, B399;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      275: goto B275;
      298: goto B298;
      305: goto B305;
      311: goto B311;
      317: goto B317;
      341: goto B341;
      352: goto B352;
      361: goto B361;
      366: goto B366;
      367: goto B367;
      379: goto B379;
      388: goto B388;
      390: goto B390;
      393: goto B393;
      394: goto B394;
      399: goto B399;
    else D.Trap('invalid continuation') end;
  B275:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := -(1);
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Check(D.Frame^+6);
    v5 := D.Check(D.Frame^+7);
    v6 := -(1);
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.SaveValues();
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 298;
    D.Invoke(D.Target(13),1);
    Exit;
  B298:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := LongInt(Int64(v2) + (4));
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 305;
    D.Invoke(D.Target(15),6);
    Exit;
  B305:
    v1 := D.ExternalWord(D.Target(15),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(317); goto B317 end else begin D.Step(311); goto B311 end;
  B311:
    v1 := D.ExternalWord(D.Target(15),3);
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B317:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    v5 := D.Pool()+17;
    D.ResultWord(v5);
    D.ResultWord(5);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v6)+0)] := v7;
    D.RestoreValues(v6);
    D.ResultWord(0);
    PC := 341;
    D.Invoke(D.Target(13),4);
    Exit;
  B341:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Pool()+19;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 352;
    D.Invoke(D.Target(1),3);
    Exit;
  B352:
    v1 := D.Check(D.Frame^+6);
    v2 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 361;
    D.Invoke(D.Target(15),6);
    Exit;
  B361:
    v1 := D.ExternalWord(D.Target(1),4);
    if v1=0 then begin D.Step(367); goto B367 end else begin D.Step(366); goto B366 end;
  B366:
    D.ReturnFrame();
    Exit;
  B367:
    v1 := D.ExternalWord(D.Target(7),1);
    v2 := D.Check(Int64(v1)+53);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(0);
    PC := 379;
    D.Invoke(D.Target(7),4);
    Exit;
  B379:
    v1 := D.Pool()+20;
    v2 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(7);
    D.ResultWord(v2);
    PC := 388;
    D.Invoke(D.Target(8),4);
    Exit;
  B388:
    v1 := D.Argument();
    if v1=0 then begin D.Step(394); goto B394 end else begin D.Step(390); goto B390 end;
  B390:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 393;
    D.Enter(6,D.Frame^);
    Exit;
  B393:
    D.ReturnFrame();
    Exit;
  B394:
    v1 := D.Pool()+10;
    D.ResultWord(v1);
    D.ResultWord(9);
    PC := 399;
    D.Enter(6,D.Frame^);
    Exit;
  B399:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B400, B423, B428, B434, B436, B437, B444, B460, B464, B467, B468, B484, B488, B501, B506, B513, B520, B537, B539, B547, B558, B563, B575, B578, B589, B590, B594, B595, B602;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      400: goto B400;
      423: goto B423;
      428: goto B428;
      434: goto B434;
      436: goto B436;
      437: goto B437;
      444: goto B444;
      460: goto B460;
      464: goto B464;
      467: goto B467;
      468: goto B468;
      484: goto B484;
      488: goto B488;
      501: goto B501;
      506: goto B506;
      513: goto B513;
      520: goto B520;
      537: goto B537;
      539: goto B539;
      547: goto B547;
      558: goto B558;
      563: goto B563;
      575: goto B575;
      578: goto B578;
      589: goto B589;
      590: goto B590;
      594: goto B594;
      595: goto B595;
      602: goto B602;
    else D.Trap('invalid continuation') end;
  B400:
    D.SaveValues();
    D.Reserve(4);
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := v2 div 4+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+5)] := v4;
    D.CopyWords(v4,v1,v3);
    v5 := D.Reserve(20);
    D.Words[D.Check(D.Frame^+10)] := v5;
    D.Words[D.Check(D.Frame^+11)] := 2147483520;
    v6 := -(1);
    D.Words[D.Check(D.Frame^+12)] := v6;
    D.Words[D.Check(D.Frame^+8)] := 0;
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Check(D.Frame^+8);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 423;
    D.Enter(2,D.Frame^);
    Exit;
  B423:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 > v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(434); goto B434 end end else begin D.Step(428); goto B428 end;
  B428:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4=0);
    D.ResultWord(v5);
    begin D.Step(434); goto B434 end;
  B434:
    v1 := D.Argument();
    if v1=0 then begin D.Step(437); goto B437 end else begin D.Step(436); goto B436 end;
  B436:
    D.ReturnFrame();
    Exit;
  B437:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Check(D.Frame^+9);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 444;
    D.Enter(3,D.Frame^);
    Exit;
  B444:
    v1 := D.Reserve(2);
    v2 := D.Pool()+22;
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 3;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := LongInt(Int64(v6) - (1));
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v7);
    PC := 460;
    D.Enter(1,D.Frame^);
    Exit;
  B460:
    D.Release(2);
    v1 := D.Argument();
    if v1=0 then begin D.Step(468); goto B468 end else begin D.Step(464); goto B464 end;
  B464:
    D.Finished^ := True;
    Exit;
  B467:
    D.ReturnFrame();
    Exit;
  B468:
    v1 := D.Reserve(2);
    v2 := D.Pool()+23;
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 4;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := LongInt(Int64(v6) - (1));
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v7);
    PC := 484;
    D.Enter(1,D.Frame^);
    Exit;
  B484:
    D.Release(2);
    v1 := D.Argument();
    if v1=0 then begin D.Step(595); goto B595 end else begin D.Step(488); goto B488 end;
  B488:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Pool()+25;
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Check(D.Frame^+8);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 501;
    D.Enter(2,D.Frame^);
    Exit;
  B501:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(539); goto B539 end else begin D.Step(506); goto B506 end;
  B506:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    if v4=0 then begin D.Step(539); goto B539 end else begin D.Step(513); goto B513 end;
  B513:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Check(D.Frame^+9);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 520;
    D.Enter(3,D.Frame^);
    Exit;
  B520:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 79;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := LongInt(Int64(v6) - (v7));
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v8);
    PC := 537;
    D.Invoke(D.Target(13),9);
    Exit;
  B537:
    D.Release(2);
    begin D.Step(539); goto B539 end;
  B539:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Pool()+26;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(590); goto B590 end else begin D.Step(547); goto B547 end;
  B547:
    v1 := D.ExternalWord(D.Target(7),1);
    v2 := D.Check(Int64(v1)+53);
    v3 := D.Check(D.Frame^+11);
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(v3);
    PC := 558;
    D.Invoke(D.Target(7),1);
    Exit;
  B558:
    v1 := D.ExternalWord(D.Target(7),3);
    if v1=0 then begin D.Step(578); goto B578 end else begin D.Step(563); goto B563 end;
  B563:
    v1 := D.Pool()+27;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+11)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(15);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 575;
    D.Invoke(D.Target(9),5);
    Exit;
  B575:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B578:
    v1 := D.Pool()+31;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(22);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 589;
    D.Invoke(D.Target(9),5);
    Exit;
  B589:
    D.ReturnFrame();
    Exit;
  B590:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 594;
    D.Enter(7,D.Frame^);
    Exit;
  B594:
    D.ReturnFrame();
    Exit;
  B595:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 602;
    D.Invoke(D.Target(1),3);
    Exit;
  B602:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B603, B618, B623, B629;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      603: goto B603;
      618: goto B618;
      623: goto B623;
      629: goto B629;
    else D.Trap('invalid continuation') end;
  B603:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 0;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Check(D.Frame^+6);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(32);
    PC := 618;
    D.Invoke(D.Target(13),12);
    Exit;
  B618:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 > v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(629); goto B629 end end else begin D.Step(623); goto B623 end;
  B623:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4=0);
    D.ResultWord(v5);
    begin D.Step(629); goto B629 end;
  B629:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B630, B650, B662, B708, B716, B717, B727, B731, B734, B740, B747, B757;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      630: goto B630;
      650: goto B650;
      662: goto B662;
      708: goto B708;
      716: goto B716;
      717: goto B717;
      727: goto B727;
      731: goto B731;
      734: goto B734;
      740: goto B740;
      747: goto B747;
      757: goto B757;
    else D.Trap('invalid continuation') end;
  B630:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(20);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Pool()+37;
    v6 := D.Words[D.Check(Int64(v5)+0)];
    D.Words[D.Check(Int64(v4)+0)] := v6;
    PC := 650;
    D.Invoke(D.Target(9),39);
    Exit;
  B650:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(2)];
    v3 := LongInt(Int64(v2) + (3));
    v4 := D.Words[D.Global(2)];
    v5 := LongInt(Int64(v4) + (4));
    D.ResultWord(v1);
    D.ResultWord(79);
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 662;
    D.Invoke(D.Target(1),1);
    Exit;
  B662:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Reserve(5);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 79;
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+3)] := v4;
    D.Words[D.Check(Int64(v2)+2)] := 255;
    v5 := D.ExternalWord(D.Target(9),5);
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := LongInt(Int64(v6) - (1));
    D.Words[D.Check(Int64(v2)+4)] := v7;
    v8 := D.ExternalWord(D.Target(9),5);
    v9 := D.Words[D.Check(Int64(v8)+4)];
    v10 := LongInt(Int64(v9) - (2));
    v11 := D.Words[D.Global(2)];
    D.ResultWord(0);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.SaveValues();
    v12 := D.Words[D.Check(D.Frame^+8)];
    v13 := D.Words[D.Check(D.Frame^+4)];
    D.Bytes[D.ByteIndex(v12,0)] := Byte(v13);
    D.RestoreValues(v12);
    D.ResultWord(0);
    PC := 708;
    D.Invoke(D.Target(11),2);
    Exit;
  B708:
    D.Release(6);
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(717); goto B717 end else begin D.Step(716); goto B716 end;
  B716:
    D.ReturnFrame();
    Exit;
  B717:
    v1 := D.Pool()+38;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 727;
    D.Invoke(D.Target(9),5);
    Exit;
  B727:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(255);
    PC := 731;
    D.Enter(10,D.Frame^);
    Exit;
  B731:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(650); goto B650 end else begin D.Step(734); goto B734 end;
  B734:
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    D.ResultWord(31);
    PC := 740;
    D.Invoke(D.Target(1),2);
    Exit;
  B740:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    D.ResultWord(255);
    D.ResultWord(v2);
    D.ResultWord(31);
    PC := 747;
    D.Enter(8,D.Frame^);
    Exit;
  B747:
    v1 := D.Pool()+39;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 757;
    D.Invoke(D.Target(9),5);
    Exit;
  B757:
    begin D.Step(650); goto B650 end;
  end;
  procedure Routine11;
  label B759, B769;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      759: goto B759;
      769: goto B769;
    else D.Trap('invalid continuation') end;
  B759:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(0);
    PC := 769;
    D.Invoke(D.Target(1),4);
    Exit;
  B769:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B770, B780;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      770: goto B770;
      780: goto B780;
    else D.Trap('invalid continuation') end;
  B770:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(1);
    PC := 780;
    D.Invoke(D.Target(1),4);
    Exit;
  B780:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B781, B806, B811, B819, B828, B833, B858, B864;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      781: goto B781;
      806: goto B806;
      811: goto B811;
      819: goto B819;
      828: goto B828;
      833: goto B833;
      858: goto B858;
      864: goto B864;
    else D.Trap('invalid continuation') end;
  B781:
    D.Reserve(5);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    v1 := -(1);
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Reserve(20);
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.ExternalWord(D.Target(7),1);
    v5 := LongInt(Int64(v4) + (14));
    v6 := D.Check(D.Frame^+4);
    D.ResultWord(v5);
    D.ResultWord(3);
    D.ResultWord(v6);
    PC := 806;
    D.Invoke(D.Target(7),1);
    Exit;
  B806:
    v1 := D.ExternalWord(D.Target(7),3);
    if v1=0 then begin D.Step(864); goto B864 end else begin D.Step(811); goto B811 end;
  B811:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(79);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 819;
    D.Invoke(D.Target(13),3);
    Exit;
  B819:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(79);
    D.ResultWord(v2);
    D.ResultWord(31);
    PC := 828;
    D.Invoke(D.Target(12),55);
    Exit;
  B828:
    v1 := D.ExternalWord(D.Target(12),8);
    if v1=0 then begin D.Step(864); goto B864 end else begin D.Step(833); goto B833 end;
  B833:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 79;
    v4 := D.Pool()+40;
    D.ResultWord(v4);
    D.ResultWord(7);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 858;
    D.Invoke(D.Target(13),4);
    Exit;
  B858:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 864;
    D.Enter(11,D.Frame^);
    Exit;
  B864:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B865, B869, B873;
  var v1: LongInt;
  begin
    case PC of
      865: goto B865;
      869: goto B869;
      873: goto B873;
    else D.Trap('invalid continuation') end;
  B865:
    v1 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    PC := 869;
    D.Invoke(D.Target(10),10);
    Exit;
  B869:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    PC := 873;
    D.Invoke(D.Target(10),11);
    Exit;
  B873:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B874;
  var v1: LongInt;
  begin
    case PC of
      874: goto B874;
    else D.Trap('invalid continuation') end;
  B874:
    v1 := D.Argument();
    D.Store(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B876, B890, B901, B905, B917, B931;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      876: goto B876;
      890: goto B890;
      901: goto B901;
      905: goto B905;
      917: goto B917;
      931: goto B931;
    else D.Trap('invalid continuation') end;
  B876:
    D.Reserve(2);
    v1 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.ExternalWord(D.Target(3),6);
    v3 := D.Check(D.Frame^+5);
    D.ResultWord(v2);
    D.ResultWord(2);
    D.ResultWord(v3);
    PC := 890;
    D.Invoke(D.Target(3),14);
    Exit;
  B890:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v4) + (2));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 901;
    D.Invoke(D.Target(6),8);
    Exit;
  B901:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 905;
    D.Invoke(D.Target(6),1);
    Exit;
  B905:
    v1 := D.Pool()+42;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (3));
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v3);
    D.ResultWord(7);
    D.ResultWord(0);
    PC := 917;
    D.Invoke(D.Target(7),4);
    Exit;
  B917:
    v1 := D.ExternalWord(D.Target(7),1);
    v2 := D.Check(Int64(v1)+22);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) + (3));
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(v4);
    D.ResultWord(7);
    D.ResultWord(0);
    PC := 931;
    D.Invoke(D.Target(7),4);
    Exit;
  B931:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B932, B942, B951, B956, B959, B965;
  var v1, v2: LongInt;
  begin
    case PC of
      932: goto B932;
      942: goto B942;
      951: goto B951;
      956: goto B956;
      959: goto B959;
      965: goto B965;
    else D.Trap('invalid continuation') end;
  B932:
    D.Reserve(1);
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(515);
    D.ResultWord(v1);
    PC := 942;
    D.Invoke(D.Target(14),1);
    Exit;
  B942:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 > 131072);
    if v2=0 then begin D.Step(956); goto B956 end else begin D.Step(951); goto B951 end;
  B951:
    D.Words[D.Check(D.Frame^+4)] := 32;
    begin D.Step(959); goto B959 end;
  B956:
    D.Words[D.Check(D.Frame^+4)] := 16;
    begin D.Step(959); goto B959 end;
  B959:
    v1 := D.Global(2);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 965;
    D.Invoke(D.Target(11),3);
    Exit;
  B965:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B966, B977, B988;
  var v1, v2: LongInt;
  begin
    case PC of
      966: goto B966;
      977: goto B977;
      988: goto B988;
    else D.Trap('invalid continuation') end;
  B966:
    v1 := D.Pool()+44;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(144);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 977;
    D.Invoke(D.Target(9),5);
    Exit;
  B977:
    v1 := D.Pool()+81;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(90);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 988;
    D.Invoke(D.Target(9),5);
    Exit;
  B988:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B989, B1021, B1032, B1043, B1048, B1058, B1061, B1080, B1086;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      989: goto B989;
      1021: goto B1021;
      1032: goto B1032;
      1043: goto B1043;
      1048: goto B1048;
      1058: goto B1058;
      1061: goto B1061;
      1080: goto B1080;
      1086: goto B1086;
    else D.Trap('invalid continuation') end;
  B989:
    D.Reserve(3);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    v1 := -(1);
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.ExternalWord(D.Target(7),1);
    v3 := D.Check(Int64(v2)+22);
    v4 := D.ExternalWord(D.Target(8),2);
    v5 := D.ExternalWord(D.Target(8),3);
    if (0<0) or (0>v5) then D.Trap('range');
    v6 := LongInt(Int64(0) + (0));
    v7 := LongInt(Int64(v4) + (v6));
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := D.Words[D.Check(Int64(v7)+1)];
    D.ResultWord(v3);
    D.ResultWord(4);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(1);
    PC := 1021;
    D.Invoke(D.Target(7),4);
    Exit;
  B1021:
    v1 := D.ExternalWord(D.Target(7),1);
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Check(D.Frame^+4);
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(v3);
    PC := 1032;
    D.Invoke(D.Target(7),1);
    Exit;
  B1032:
    D.Words[D.Check(D.Frame^+6)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(32);
    PC := 1043;
    D.Invoke(D.Target(13),12);
    Exit;
  B1043:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(1061); goto B1061 end else begin D.Step(1048); goto B1048 end;
  B1048:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 = 60);
    if v5=0 then begin D.Step(1061); goto B1061 end else begin D.Step(1058); goto B1058 end;
  B1058:
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(1061); goto B1061 end;
  B1061:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 255;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := LongInt(Int64(v6) - (v7));
    v9 := LongInt(Int64(v8) + (1));
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v9);
    PC := 1080;
    D.Invoke(D.Target(13),9);
    Exit;
  B1080:
    D.Release(2);
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(255);
    PC := 1086;
    D.Enter(11,D.Frame^);
    Exit;
  B1086:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B1087, B1101, B1103, B1105, B1108, B1115, B1117, B1131, B1136, B1138, B1147, B1149, B1152, B1155, B1157, B1166, B1168, B1171, B1182, B1186, B1192, B1193, B1194, B1197, B1200, B1202, B1209, B1213, B1216, B1220, B1222, B1241, B1243, B1245, B1247;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      1087: goto B1087;
      1101: goto B1101;
      1103: goto B1103;
      1105: goto B1105;
      1108: goto B1108;
      1115: goto B1115;
      1117: goto B1117;
      1131: goto B1131;
      1136: goto B1136;
      1138: goto B1138;
      1147: goto B1147;
      1149: goto B1149;
      1152: goto B1152;
      1155: goto B1155;
      1157: goto B1157;
      1166: goto B1166;
      1168: goto B1168;
      1171: goto B1171;
      1182: goto B1182;
      1186: goto B1186;
      1192: goto B1192;
      1193: goto B1193;
      1194: goto B1194;
      1197: goto B1197;
      1200: goto B1200;
      1202: goto B1202;
      1209: goto B1209;
      1213: goto B1213;
      1216: goto B1216;
      1220: goto B1220;
      1222: goto B1222;
      1241: goto B1241;
      1243: goto B1243;
      1245: goto B1245;
      1247: goto B1247;
    else D.Trap('invalid continuation') end;
  B1087:
    D.Words[D.Global(2)] := 2147483520;
    D.Words[D.Global(7)] := 2147483520;
    v1 := -(1);
    D.Words[D.Global(8)] := v1;
    D.ResultWord(45);
    D.ResultWord(104);
    PC := 1101;
    D.Invoke(D.Target(8),3);
    Exit;
  B1101:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1108); goto B1108 end else begin D.Step(1103); goto B1103 end;
  B1103:
    PC := 1105;
    D.Enter(17,D.Frame^);
    Exit;
  B1105:
    D.Finished^ := True;
    Exit;
  B1108:
    D.ResultWord(45);
    D.ResultWord(35);
    PC := 1115;
    D.Invoke(D.Target(8),3);
    Exit;
  B1115:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1136); goto B1136 end else begin D.Step(1117); goto B1117 end;
  B1117:
    v1 := D.Pool()+104;
    v2 := D.Reserve(0);
    v3 := D.Pool()+2;
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1131;
    D.Invoke(D.Target(9),5);
    Exit;
  B1131:
    D.Release(1);
    D.Finished^ := True;
    Exit;
  B1136:
    PC := 1138;
    D.Enter(16,D.Frame^);
    Exit;
  B1138:
    v1 := D.Pool()+106;
    v2 := D.Global(7);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    PC := 1147;
    D.Invoke(D.Target(8),4);
    Exit;
  B1147:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1157); goto B1157 end else begin D.Step(1149); goto B1149 end;
  B1149:
    PC := 1152;
    D.Invoke(D.Target(7),8);
    Exit;
  B1152:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Global(8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1155;
    D.Enter(7,D.Frame^);
    Exit;
  B1155:
    begin D.Step(1247); goto B1247 end;
  B1157:
    v1 := D.Pool()+108;
    v2 := D.Global(7);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    PC := 1166;
    D.Invoke(D.Target(8),4);
    Exit;
  B1166:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1202); goto B1202 end else begin D.Step(1168); goto B1168 end;
  B1168:
    PC := 1171;
    D.Invoke(D.Target(10),21);
    Exit;
  B1171:
    v1 := D.ExternalWord(D.Target(10),4);
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Global(5)] := v2;
    v3 := D.Token(0,14);
    D.ResultWord(v3);
    PC := 1182;
    D.Invoke(D.Target(10),10);
    Exit;
  B1182:
    D.ResultWord(1);
    PC := 1186;
    D.Invoke(D.Target(1),5);
    Exit;
  B1186:
    v1 := D.Token(0,13);
    D.ResultWord(v1);
    PC := 1192;
    D.Invoke(D.Target(7),6);
    Exit;
  B1192:
    PC := 1193;
    D.Enter(12,D.Frame^);
    Exit;
  B1193:
    PC := 1194;
    D.Enter(15,D.Frame^);
    Exit;
  B1194:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Global(8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1197;
    D.Enter(7,D.Frame^);
    Exit;
  B1197:
    v1 := -(1);
    D.ResultWord(v1);
    PC := 1200;
    D.Enter(9,D.Frame^);
    Exit;
  B1200:
    begin D.Step(1247); goto B1247 end;
  B1202:
    v1 := D.ExternalWord(D.Target(8),3);
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(1222); goto B1222 end else begin D.Step(1209); goto B1209 end;
  B1209:
    D.ResultWord(1);
    PC := 1213;
    D.Invoke(D.Target(1),5);
    Exit;
  B1213:
    D.ResultWord(27);
    PC := 1216;
    D.Enter(9,D.Frame^);
    Exit;
  B1216:
    D.ResultWord(0);
    PC := 1220;
    D.Invoke(D.Target(1),5);
    Exit;
  B1220:
    begin D.Step(1247); goto B1247 end;
  B1222:
    v1 := D.ExternalWord(D.Target(8),2);
    v2 := D.ExternalWord(D.Target(8),3);
    if (0<0) or (0>v2) then D.Trap('range');
    v3 := LongInt(Int64(0) + (0));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Check(v4);
    if (0<0) or (0>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := D.Bytes[D.ByteIndex(v6,0)];
    v8 := Ord(v7 = 60);
    if v8=0 then begin D.Step(1245); goto B1245 end else begin D.Step(1241); goto B1241 end;
  B1241:
    PC := 1243;
    D.Enter(18,D.Frame^);
    Exit;
  B1243:
    begin D.Step(1247); goto B1247 end;
  B1245:
    PC := 1247;
    D.Enter(17,D.Frame^);
    Exit;
  B1247:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    76..152: Routine1;
    153..183: Routine2;
    184..222: Routine3;
    223..251: Routine4;
    253..273: Routine5;
    275..399: Routine7;
    400..602: Routine8;
    603..629: Routine10;
    630..757: Routine9;
    759..769: Routine11;
    770..780: Routine6;
    781..864: Routine12;
    865..873: Routine13;
    874..874: Routine14;
    876..931: Routine15;
    932..965: Routine16;
    966..988: Routine17;
    989..1086: Routine18;
    1087..1247: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

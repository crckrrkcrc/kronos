unit ExAot101_DKqMSCP;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from drv6/DKqMSCP.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init101(var Image: TCodeModule);
procedure Run101(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init101(var Image: TCodeModule);
  const DataBytes: array[0..1723] of Byte = (
    68,75,113,77,83,67,80,0,78,111,32,105,110,102,111,114,109,97,116,105,111,110,32,105,110,32,109,101,115,115,97,103,
    101,32,112,97,99,107,101,116,46,0,0,0,80,97,114,105,116,121,32,111,114,32,116,105,109,101,111,117,116,32,101,114,
    114,111,114,32,119,104,101,110,32,114,101,97,100,32,100,97,116,97,32,102,114,111,109,32,97,32,109,101,115,115,97,103,
    101,32,112,97,99,107,101,116,46,0,0,0,80,97,114,105,116,121,32,111,114,32,116,105,109,101,111,117,116,32,101,114,
    114,111,114,32,119,104,101,110,32,119,114,105,116,101,32,100,97,116,97,32,116,111,32,97,32,109,101,115,115,97,103,101,
    32,112,97,99,107,101,116,46,0,0,0,0,83,101,108,102,45,116,101,115,116,32,105,110,100,105,99,97,116,101,100,32,
    97,32,99,111,110,116,114,111,108,108,101,114,32,82,65,77,32,101,114,114,111,114,46,0,83,101,108,102,45,116,101,115,
    116,32,105,110,100,105,99,97,116,101,100,32,97,32,99,111,110,116,114,111,108,108,101,114,32,102,105,114,109,119,97,114,
    101,32,99,104,101,99,107,115,117,109,32,101,114,114,111,114,46,0,0,0,80,97,114,105,116,121,32,111,114,32,116,105,
    109,101,111,117,116,32,101,114,114,111,114,32,32,119,104,101,110,32,114,101,97,100,32,101,110,118,101,108,111,112,101,32,
    97,100,100,114,101,115,115,32,102,114,111,109,32,97,32,99,111,109,109,97,110,100,32,114,105,110,103,46,0,0,0,0,
    80,97,114,105,116,121,32,111,114,32,116,105,109,101,111,117,116,32,101,114,114,111,114,32,32,119,104,101,110,32,119,114,
    105,116,101,32,101,110,118,101,108,111,112,101,32,97,100,100,114,101,115,115,32,102,114,111,109,32,97,32,99,111,109,109,
    97,110,100,32,114,105,110,103,46,0,0,0,72,111,115,116,32,100,105,100,32,110,111,116,32,99,111,109,109,117,110,105,
    99,97,116,101,32,119,105,116,104,32,99,111,110,116,114,111,108,108,101,114,32,32,119,105,116,104,105,110,32,116,104,101,
    32,116,105,109,101,32,102,114,97,109,101,32,101,115,116,97,98,108,105,115,104,101,100,32,119,104,105,108,101,32,32,98,
    114,105,110,103,105,110,103,32,116,104,101,32,99,111,110,116,114,111,108,108,101,114,32,111,110,108,105,110,101,46,0,0,
    79,112,101,114,97,116,105,110,103,32,115,121,115,116,101,109,32,115,101,110,116,32,109,111,114,101,32,99,111,109,109,97,
    110,100,115,32,32,116,104,97,110,32,116,104,101,32,99,111,110,116,114,111,108,108,101,114,32,99,97,110,32,97,99,99,
    101,112,116,46,0,0,0,0,67,111,110,116,114,111,108,108,101,114,32,117,110,97,98,108,101,32,116,111,32,112,101,114,
    102,111,114,109,32,68,77,65,32,116,114,97,110,115,102,101,114,32,111,112,101,114,97,116,105,111,110,46,0,0,0,0,
    83,101,108,102,45,116,101,115,116,32,105,110,100,105,99,97,116,101,100,32,99,111,110,116,114,111,108,108,101,114,32,102,
    97,116,97,108,32,101,114,114,111,114,46,0,84,104,101,32,77,83,67,80,32,99,111,110,110,101,99,116,105,111,110,32,
    105,100,101,110,116,105,102,105,101,114,32,105,115,32,105,110,118,97,108,105,100,46,0,0,65,110,32,101,114,114,111,114,
    32,100,117,114,105,110,103,32,105,110,105,116,105,97,108,105,122,97,116,105,111,110,32,115,101,113,117,101,110,99,101,46,
    0,0,0,0,65,117,116,111,98,111,111,116,32,116,105,109,101,111,117,116,46,0,0,0,70,46,82,46,68,32,108,111,
    97,100,32,116,111,32,109,101,109,111,114,121,32,102,97,105,108,101,100,46,0,0,0,0,85,110,107,110,111,119,110,32,
    102,97,116,97,108,32,101,114,114,111,114,46,0,0,0,0,94,0,0,0,102,0,0,0,110,0,0,0,215,0,0,0,
    118,0,0,0,126,0,0,0,134,0,0,0,142,0,0,0,215,0,0,0,150,0,0,0,158,0,0,0,166,0,0,0,
    174,0,0,0,215,0,0,0,182,0,0,0,215,0,0,0,215,0,0,0,215,0,0,0,215,0,0,0,190,0,0,0,
    215,0,0,0,215,0,0,0,215,0,0,0,215,0,0,0,215,0,0,0,215,0,0,0,215,0,0,0,215,0,0,0,
    215,0,0,0,215,0,0,0,215,0,0,0,215,0,0,0,215,0,0,0,215,0,0,0,215,0,0,0,215,0,0,0,
    215,0,0,0,215,0,0,0,215,0,0,0,215,0,0,0,215,0,0,0,215,0,0,0,215,0,0,0,215,0,0,0,
    215,0,0,0,215,0,0,0,215,0,0,0,215,0,0,0,215,0,0,0,215,0,0,0,215,0,0,0,215,0,0,0,
    215,0,0,0,215,0,0,0,215,0,0,0,215,0,0,0,215,0,0,0,215,0,0,0,215,0,0,0,215,0,0,0,
    215,0,0,0,215,0,0,0,215,0,0,0,215,0,0,0,215,0,0,0,215,0,0,0,215,0,0,0,215,0,0,0,
    215,0,0,0,215,0,0,0,215,0,0,0,215,0,0,0,215,0,0,0,198,0,0,0,215,0,0,0,215,0,0,0,
    215,0,0,0,215,0,0,0,215,0,0,0,215,0,0,0,215,0,0,0,206,0,0,0,78,111,32,114,101,115,112,111,
    110,115,101,32,102,114,111,109,32,99,111,110,116,114,111,108,108,101,114,46,0,0,0,0,79,112,101,114,97,116,105,111,
    110,32,97,98,111,114,116,101,100,58,32,115,116,114,97,110,103,101,32,114,101,115,112,111,115,101,46,0,80,111,114,116,
    32,110,111,116,32,102,111,117,110,100,0,0,83,101,108,102,45,116,101,115,116,32,101,114,114,111,114,32,40,105,110,105,
    116,105,97,108,105,122,97,116,105,111,110,41,0,0,0,0,80,111,114,116,32,105,110,116,101,114,114,117,112,32,108,111,
    115,116,0,0,83,101,108,102,45,116,101,115,116,32,101,114,114,111,114,32,40,105,110,105,116,105,97,108,105,122,97,116,
    105,111,110,41,0,0,0,0,80,111,114,116,32,101,114,114,111,114,0,0,84,105,109,101,32,111,117,116,32,40,105,110,
    105,116,105,97,108,105,122,97,116,105,111,110,32,50,41,0,83,101,108,102,45,116,101,115,116,32,101,114,114,111,114,32,
    40,105,110,105,116,105,97,108,105,122,97,116,105,111,110,32,50,41,0,0,80,111,114,116,32,101,114,114,111,114,32,50,
    0,0,0,0,80,111,114,116,32,101,114,114,111,114,32,40,118,101,99,116,111,114,41,0,84,105,109,101,32,111,117,116,
    32,40,105,110,105,116,105,97,108,105,122,97,116,105,111,110,32,51,41,0,83,101,108,102,45,116,101,115,116,32,101,114,
    114,111,114,32,40,105,110,105,116,105,97,108,105,122,97,116,105,111,110,32,51,41,0,0,80,111,114,116,32,101,114,114,
    111,114,0,0,162,4,0,0,158,4,0,0,158,4,0,0,130,4,0,0,133,4,0,0,158,4,0,0,158,4,0,0,
    158,4,0,0,154,4,0,0,158,4,0,0,151,4,0,0,158,4,0,0,158,4,0,0,136,4,0,0,162,4,0,0,
    100,117,48,0,0,0,0,0,100,117,49,0,100,117,48,0,100,117,48,32,100,117,49,0,7,5,0,0,52,0,0,0,
    69,0,0,0,224,0,0,0,9,1,0,0,116,1,0,0,187,1,0,0,41,3,0,0,20,4,0,0,51,4,0,0,
    89,4,0,0,163,4,0,0,244,4,0,0,16,0,0,0,2,0,0,0,2,0,0,0,4,0,0,0);

  begin with Image do begin
    Name := 'DKqMSCP'; Path := Name+'.pas';
    Pool := 414; Procs := 13; Code := Procs;
    Multi := 2; Extra := 6;
    Globals := 26; SetLength(Imports,7);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 46;
    Imports[1].Target := 50;
    Imports[2].Target := 0;
    Imports[3].Target := 55;
    Imports[4].Target := 58;
    Imports[5].Target := 56;
    Imports[6].Target := 35;
  end end;

procedure Run101(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B52, B68;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      52: goto B52;
      68: goto B68;
    else D.Trap('invalid continuation') end;
  B52:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.ExternalWord(D.Target(7),1);
    v4 := D.Check(Int64(v3)+22);
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(1);
    PC := 68;
    D.Invoke(D.Target(7),4);
    Exit;
  B68:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B69, B80, B81, B91, B94, B100, B102, B108, B110, B116, B118, B124, B126, B132, B134, B140, B142, B148, B150, B156, B158, B164, B166, B172, B174, B180, B182, B188, B190, B196, B198, B204, B206, B212, B214, B215, B221;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      69: goto B69;
      80: goto B80;
      81: goto B81;
      91: goto B91;
      94: goto B94;
      100: goto B100;
      102: goto B102;
      108: goto B108;
      110: goto B110;
      116: goto B116;
      118: goto B118;
      124: goto B124;
      126: goto B126;
      132: goto B132;
      134: goto B134;
      140: goto B140;
      142: goto B142;
      148: goto B148;
      150: goto B150;
      156: goto B156;
      158: goto B158;
      164: goto B164;
      166: goto B166;
      172: goto B172;
      174: goto B174;
      180: goto B180;
      182: goto B182;
      188: goto B188;
      190: goto B190;
      196: goto B196;
      198: goto B198;
      204: goto B204;
      206: goto B206;
      212: goto B212;
      214: goto B214;
      215: goto B215;
      221: goto B221;
    else D.Trap('invalid continuation') end;
  B69:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+220;
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(81); goto B81 end else begin D.Step(80); goto B80 end;
  B80:
    D.ReturnFrame();
    Exit;
  B81:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := v1 and (255);
    v3 := Ord((v2>=0) and (v2<=81));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(214); goto B214 end else begin D.Step(91); goto B91 end;
  B91:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B94:
    v1 := D.Pool()+2;
    D.ResultWord(v1);
    D.ResultWord(33);
    PC := 100;
    D.Enter(1,D.Frame^);
    Exit;
  B100:
    begin D.Step(221); goto B221 end;
  B102:
    v1 := D.Pool()+11;
    D.ResultWord(v1);
    D.ResultWord(61);
    PC := 108;
    D.Enter(1,D.Frame^);
    Exit;
  B108:
    begin D.Step(221); goto B221 end;
  B110:
    v1 := D.Pool()+27;
    D.ResultWord(v1);
    D.ResultWord(60);
    PC := 116;
    D.Enter(1,D.Frame^);
    Exit;
  B116:
    begin D.Step(221); goto B221 end;
  B118:
    v1 := D.Pool()+43;
    D.ResultWord(v1);
    D.ResultWord(43);
    PC := 124;
    D.Enter(1,D.Frame^);
    Exit;
  B124:
    begin D.Step(221); goto B221 end;
  B126:
    v1 := D.Pool()+54;
    D.ResultWord(v1);
    D.ResultWord(57);
    PC := 132;
    D.Enter(1,D.Frame^);
    Exit;
  B132:
    begin D.Step(221); goto B221 end;
  B134:
    v1 := D.Pool()+69;
    D.ResultWord(v1);
    D.ResultWord(72);
    PC := 140;
    D.Enter(1,D.Frame^);
    Exit;
  B140:
    begin D.Step(221); goto B221 end;
  B142:
    v1 := D.Pool()+88;
    D.ResultWord(v1);
    D.ResultWord(73);
    PC := 148;
    D.Enter(1,D.Frame^);
    Exit;
  B148:
    begin D.Step(221); goto B221 end;
  B150:
    v1 := D.Pool()+107;
    D.ResultWord(v1);
    D.ResultWord(114);
    PC := 156;
    D.Enter(1,D.Frame^);
    Exit;
  B156:
    begin D.Step(221); goto B221 end;
  B158:
    v1 := D.Pool()+136;
    D.ResultWord(v1);
    D.ResultWord(68);
    PC := 164;
    D.Enter(1,D.Frame^);
    Exit;
  B164:
    begin D.Step(221); goto B221 end;
  B166:
    v1 := D.Pool()+154;
    D.ResultWord(v1);
    D.ResultWord(52);
    PC := 172;
    D.Enter(1,D.Frame^);
    Exit;
  B172:
    begin D.Step(221); goto B221 end;
  B174:
    v1 := D.Pool()+168;
    D.ResultWord(v1);
    D.ResultWord(43);
    PC := 180;
    D.Enter(1,D.Frame^);
    Exit;
  B180:
    begin D.Step(221); goto B221 end;
  B182:
    v1 := D.Pool()+179;
    D.ResultWord(v1);
    D.ResultWord(42);
    PC := 188;
    D.Enter(1,D.Frame^);
    Exit;
  B188:
    begin D.Step(221); goto B221 end;
  B190:
    v1 := D.Pool()+190;
    D.ResultWord(v1);
    D.ResultWord(40);
    PC := 196;
    D.Enter(1,D.Frame^);
    Exit;
  B196:
    begin D.Step(221); goto B221 end;
  B198:
    v1 := D.Pool()+201;
    D.ResultWord(v1);
    D.ResultWord(17);
    PC := 204;
    D.Enter(1,D.Frame^);
    Exit;
  B204:
    begin D.Step(221); goto B221 end;
  B206:
    v1 := D.Pool()+206;
    D.ResultWord(v1);
    D.ResultWord(28);
    PC := 212;
    D.Enter(1,D.Frame^);
    Exit;
  B212:
    begin D.Step(221); goto B221 end;
  B214:
    v1 := D.Argument();
    begin D.Step(215); goto B215 end;
  B215:
    v1 := D.Pool()+214;
    D.ResultWord(v1);
    D.ResultWord(20);
    PC := 221;
    D.Enter(1,D.Frame^);
    Exit;
  B221:
    D.Words[D.Global(11)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B224, B230, B231;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      224: goto B224;
      230: goto B230;
      231: goto B231;
    else D.Trap('invalid continuation') end;
  B224:
    D.Reserve(1);
    v1 := D.Words[D.Global(11)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(231); goto B231 end else begin D.Step(230); goto B230 end;
  B230:
    D.ReturnFrame();
    Exit;
  B231:
    v1 := D.Words[D.Global(6)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Global(10);
    Inc(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Global(9)];
    v4 := LongInt(Int64(v3) + (1));
    v5 := D.Words[D.Global(10)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    v6 := D.Words[D.Global(7)];
    v7 := D.Words[D.Global(9)];
    v8 := LongInt(Int64(v7) + (1));
    v9 := LongInt(Cardinal(v8) shl (2 and 31));
    v10 := v9 and (4194303);
    v11 := LongInt(RorDWord(Cardinal(1),1 and 31));
    v12 := v10 or (v11);
    D.Words[D.Check(Int64(v6)+0)] := v12;
    v13 := D.Ports[Word(31284)];
    D.Words[D.Check(D.Frame^+4)] := v13;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B265, B269, B280, B306, B310, B312, B320, B322, B326, B327, B335, B339, B341, B346, B352, B355, B363, B369, B371;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      265: goto B265;
      269: goto B269;
      280: goto B280;
      306: goto B306;
      310: goto B310;
      312: goto B312;
      320: goto B320;
      322: goto B322;
      326: goto B326;
      327: goto B327;
      335: goto B335;
      339: goto B339;
      341: goto B341;
      346: goto B346;
      352: goto B352;
      355: goto B355;
      363: goto B363;
      369: goto B369;
      371: goto B371;
    else D.Trap('invalid continuation') end;
  B265:
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+5)] := 8;
    begin D.Step(269); goto B269 end;
  B269:
    v1 := D.Words[D.Global(8)];
    D.Words[D.Check(Int64(v1)+0)] := 60;
    v2 := D.Words[D.Global(8)];
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v3);
    D.ResultWord(14);
    PC := 280;
    D.Invoke(D.Target(1),5);
    Exit;
  B280:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(8)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := LongInt(Cardinal(v3) shl (2 and 31));
    v5 := v4 and (4194303);
    v6 := v5 or (-1073741824);
    D.Words[D.Check(Int64(v1)+0)] := v6;
    v7 := D.Words[D.Global(2)];
    D.ResultWord(2000);
    D.ResultWord(v7);
    PC := 306;
    D.Invoke(D.Target(5),16);
    Exit;
  B306:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    if v1=0 then begin D.Step(312); goto B312 end else begin D.Step(310); goto B310 end;
  B310:
    D.Words[D.Global(11)] := 0;
    begin D.Step(312); goto B312 end;
  B312:
    v1 := D.Ports[Word(31285)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    if v1=0 then begin D.Step(322); goto B322 end else begin D.Step(320); goto B320 end;
  B320:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 322;
    D.Enter(2,D.Frame^);
    Exit;
  B322:
    v1 := D.Words[D.Global(11)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(327); goto B327 end else begin D.Step(326); goto B326 end;
  B326:
    D.ReturnFrame();
    Exit;
  B327:
    v1 := D.Check(D.Frame^+5);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v2 <= 0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(339); goto B339 end end else begin D.Step(335); goto B335 end;
  B335:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 >= 0);
    D.ResultWord(v3);
    begin D.Step(339); goto B339 end;
  B339:
    v1 := D.Argument();
    if v1=0 then begin D.Step(269); goto B269 end else begin D.Step(341); goto B341 end;
  B341:
    v1 := D.Words[D.Global(6)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(355); goto B355 end else begin D.Step(346); goto B346 end;
  B346:
    v1 := D.Pool()+302;
    D.ResultWord(v1);
    D.ResultWord(28);
    PC := 352;
    D.Enter(1,D.Frame^);
    Exit;
  B352:
    D.Words[D.Global(11)] := 0;
    D.ReturnFrame();
    Exit;
  B355:
    v1 := D.Words[D.Global(8)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Global(10)];
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(371); goto B371 end else begin D.Step(363); goto B363 end;
  B363:
    v1 := D.Pool()+310;
    D.ResultWord(v1);
    D.ResultWord(35);
    PC := 369;
    D.Enter(1,D.Frame^);
    Exit;
  B369:
    D.Words[D.Global(11)] := 0;
    begin D.Step(371); goto B371 end;
  B371:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B372, B383, B400, B401, B405, B411, B421, B429, B437;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      372: goto B372;
      383: goto B383;
      400: goto B400;
      401: goto B401;
      405: goto B405;
      411: goto B411;
      421: goto B421;
      429: goto B429;
      437: goto B437;
    else D.Trap('invalid continuation') end;
  B372:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(9)];
    v4 := LongInt(Int64(v3) + (1));
    D.ResultWord(v4);
    D.ResultWord(14);
    PC := 383;
    D.Invoke(D.Target(1),5);
    Exit;
  B383:
    v1 := D.Words[D.Global(9)];
    D.Words[D.Check(Int64(v1)+0)] := 60;
    v2 := D.Words[D.Global(9)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Bytes[D.ByteIndex(v3,4)] := Byte(v4);
    v5 := D.Words[D.Global(9)];
    v6 := LongInt(Int64(v5) + (1));
    D.Bytes[D.ByteIndex(v6,8)] := Byte(9);
    PC := 400;
    D.Enter(3,D.Frame^);
    Exit;
  B400:
    PC := 401;
    D.Enter(4,D.Frame^);
    Exit;
  B401:
    v1 := D.Words[D.Global(11)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(411); goto B411 end else begin D.Step(405); goto B405 end;
  B405:
    D.ResultWord(-2147352575);
    D.ReturnFrame();
    Exit;
  B411:
    v1 := D.Words[D.Global(8)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Bytes[D.ByteIndex(v2,8)];
    v4 := Ord(v3 = 137);
    if v4=0 then begin D.Step(400); goto B400 end else begin D.Step(421); goto B421 end;
  B421:
    v1 := D.Words[D.Global(8)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Bytes[D.ByteIndex(v2,10)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(437); goto B437 end else begin D.Step(429); goto B429 end;
  B429:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(8)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Check(Int64(v3)+9)];
    D.Words[D.Check(Int64(v1)+0)] := v4;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B437:
    D.ResultWord(-2147483647);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B443, B497, B508, B510, B512, B518, B523, B524, B529, B535, B536, B550, B554, B560, B561, B571, B577, B578, B584, B589, B590, B616, B620, B626, B627, B637, B643, B644, B650, B655, B656, B665, B671, B672, B692, B696, B702, B703, B713, B719, B720, B726, B731, B732, B744, B755, B757, B761, B762, B769, B780, B781, B785, B786, B796, B800, B807;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      443: goto B443;
      497: goto B497;
      508: goto B508;
      510: goto B510;
      512: goto B512;
      518: goto B518;
      523: goto B523;
      524: goto B524;
      529: goto B529;
      535: goto B535;
      536: goto B536;
      550: goto B550;
      554: goto B554;
      560: goto B560;
      561: goto B561;
      571: goto B571;
      577: goto B577;
      578: goto B578;
      584: goto B584;
      589: goto B589;
      590: goto B590;
      616: goto B616;
      620: goto B620;
      626: goto B626;
      627: goto B627;
      637: goto B637;
      643: goto B643;
      644: goto B644;
      650: goto B650;
      655: goto B655;
      656: goto B656;
      665: goto B665;
      671: goto B671;
      672: goto B672;
      692: goto B692;
      696: goto B696;
      702: goto B702;
      703: goto B703;
      713: goto B713;
      719: goto B719;
      720: goto B720;
      726: goto B726;
      731: goto B731;
      732: goto B732;
      744: goto B744;
      755: goto B755;
      757: goto B757;
      761: goto B761;
      762: goto B762;
      769: goto B769;
      780: goto B780;
      781: goto B781;
      785: goto B785;
      786: goto B786;
      796: goto B796;
      800: goto B800;
      807: goto B807;
    else D.Trap('invalid continuation') end;
  B443:
    D.Reserve(4);
    D.Words[D.Global(12)] := 1;
    D.Words[D.Global(10)] := 334;
    D.Words[D.Global(5)] := 4201728;
    v1 := LongInt(Int64(4201728) + (1));
    D.Words[D.Global(6)] := v1;
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Global(7)] := v2;
    v3 := LongInt(Int64(v2) + (1));
    D.Words[D.Global(8)] := v3;
    v4 := D.Check(Int64(v3)+16);
    D.Words[D.Global(9)] := v4;
    v5 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v5)+0)] := 0;
    v6 := D.Words[D.Global(6)];
    D.Words[D.Check(D.Frame^+6)] := v6;
    D.Words[D.Check(Int64(v6)+0)] := 0;
    v7 := D.Words[D.Global(7)];
    D.Words[D.Check(D.Frame^+6)] := v7;
    D.Words[D.Check(Int64(v7)+0)] := 0;
    D.Ports[Word(31284)] := 2048;
    D.Words[D.Check(D.Frame^+5)] := 10000;
    begin D.Step(497); goto B497 end;
  B497:
    v1 := D.Ports[Word(31285)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Check(D.Frame^+5);
    Dec(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Check(D.Frame^+7)];
    if v3<>0 then begin D.ResultWord(1); begin D.Step(510); goto B510 end end else begin D.Step(508); goto B508 end;
  B508:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1=0);
    D.ResultWord(v2);
    begin D.Step(510); goto B510 end;
  B510:
    v1 := D.Argument();
    if v1=0 then begin D.Step(497); goto B497 end else begin D.Step(512); goto B512 end;
  B512:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord((Cardinal(11)<32) and Odd(Cardinal(v1) shr (11 and 31)));
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(524); goto B524 end else begin D.Step(518); goto B518 end;
  B518:
    v1 := D.Pool()+319;
    D.ResultWord(v1);
    D.ResultWord(14);
    PC := 523;
    D.Enter(1,D.Frame^);
    Exit;
  B523:
    D.ReturnFrame();
    Exit;
  B524:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord((Cardinal(15)<32) and Odd(Cardinal(v1) shr (15 and 31)));
    if v2=0 then begin D.Step(536); goto B536 end else begin D.Step(529); goto B529 end;
  B529:
    v1 := D.Pool()+323;
    D.ResultWord(v1);
    D.ResultWord(32);
    PC := 535;
    D.Enter(1,D.Frame^);
    Exit;
  B535:
    D.ReturnFrame();
    Exit;
  B536:
    D.Ports[Word(31285)] := 32923;
    v1 := D.Words[D.Global(2)];
    D.ResultWord(1000);
    D.ResultWord(v1);
    PC := 550;
    D.Invoke(D.Target(5),16);
    Exit;
  B550:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    if v1=0 then begin D.Step(561); goto B561 end else begin D.Step(554); goto B554 end;
  B554:
    v1 := D.Pool()+332;
    D.ResultWord(v1);
    D.ResultWord(18);
    PC := 560;
    D.Enter(1,D.Frame^);
    Exit;
  B560:
    D.ReturnFrame();
    Exit;
  B561:
    v1 := D.Ports[Word(31285)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord((Cardinal(15)<32) and Odd(Cardinal(v2) shr (15 and 31)));
    if v3=0 then begin D.Step(578); goto B578 end else begin D.Step(571); goto B571 end;
  B571:
    v1 := D.Pool()+337;
    D.ResultWord(v1);
    D.ResultWord(32);
    PC := 577;
    D.Enter(1,D.Frame^);
    Exit;
  B577:
    D.ReturnFrame();
    Exit;
  B578:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord((Cardinal(12)<32) and Odd(Cardinal(v1) shr (12 and 31)));
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(590); goto B590 end else begin D.Step(584); goto B584 end;
  B584:
    v1 := D.Pool()+346;
    D.ResultWord(v1);
    D.ResultWord(10);
    PC := 589;
    D.Enter(1,D.Frame^);
    Exit;
  B589:
    D.ReturnFrame();
    Exit;
  B590:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := v1 and (1792);
    v3 := LongInt(RorDWord(Cardinal(v2),8 and 31));
    D.Words[D.Global(13)] := v3;
    v4 := D.Words[D.Global(6)];
    v5 := LongInt(Cardinal(v4) shl (2 and 31));
    v6 := v5 and (65535);
    D.Ports[Word(31285)] := v6;
    v7 := D.Words[D.Global(2)];
    D.ResultWord(1000);
    D.ResultWord(v7);
    PC := 616;
    D.Invoke(D.Target(5),16);
    Exit;
  B616:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    if v1=0 then begin D.Step(627); goto B627 end else begin D.Step(620); goto B620 end;
  B620:
    v1 := D.Pool()+349;
    D.ResultWord(v1);
    D.ResultWord(27);
    PC := 626;
    D.Enter(1,D.Frame^);
    Exit;
  B626:
    D.ReturnFrame();
    Exit;
  B627:
    v1 := D.Ports[Word(31285)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord((Cardinal(15)<32) and Odd(Cardinal(v2) shr (15 and 31)));
    if v3=0 then begin D.Step(644); goto B644 end else begin D.Step(637); goto B637 end;
  B637:
    v1 := D.Pool()+356;
    D.ResultWord(v1);
    D.ResultWord(34);
    PC := 643;
    D.Enter(1,D.Frame^);
    Exit;
  B643:
    D.ReturnFrame();
    Exit;
  B644:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord((Cardinal(13)<32) and Odd(Cardinal(v1) shr (13 and 31)));
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(656); goto B656 end else begin D.Step(650); goto B650 end;
  B650:
    v1 := D.Pool()+365;
    D.ResultWord(v1);
    D.ResultWord(12);
    PC := 655;
    D.Enter(1,D.Frame^);
    Exit;
  B655:
    D.ReturnFrame();
    Exit;
  B656:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := v1 and (255);
    v3 := Ord(v2 <> 155);
    if v3=0 then begin D.Step(672); goto B672 end else begin D.Step(665); goto B665 end;
  B665:
    v1 := D.Pool()+369;
    D.ResultWord(v1);
    D.ResultWord(19);
    PC := 671;
    D.Enter(1,D.Frame^);
    Exit;
  B671:
    D.ReturnFrame();
    Exit;
  B672:
    v1 := D.Words[D.Global(6)];
    v2 := LongInt(Cardinal(v1) shl (2 and 31));
    v3 := LongInt(RorDWord(Cardinal(v2),16 and 31));
    v4 := v3 and (63);
    D.Ports[Word(31285)] := v4;
    v5 := D.Words[D.Global(2)];
    D.ResultWord(1000);
    D.ResultWord(v5);
    PC := 692;
    D.Invoke(D.Target(5),16);
    Exit;
  B692:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    if v1=0 then begin D.Step(703); goto B703 end else begin D.Step(696); goto B696 end;
  B696:
    v1 := D.Pool()+374;
    D.ResultWord(v1);
    D.ResultWord(27);
    PC := 702;
    D.Enter(1,D.Frame^);
    Exit;
  B702:
    D.ReturnFrame();
    Exit;
  B703:
    v1 := D.Ports[Word(31285)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord((Cardinal(15)<32) and Odd(Cardinal(v2) shr (15 and 31)));
    if v3=0 then begin D.Step(720); goto B720 end else begin D.Step(713); goto B713 end;
  B713:
    v1 := D.Pool()+381;
    D.ResultWord(v1);
    D.ResultWord(34);
    PC := 719;
    D.Enter(1,D.Frame^);
    Exit;
  B719:
    D.ReturnFrame();
    Exit;
  B720:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord((Cardinal(14)<32) and Odd(Cardinal(v1) shr (14 and 31)));
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(732); goto B732 end else begin D.Step(726); goto B726 end;
  B726:
    v1 := D.Pool()+390;
    D.ResultWord(v1);
    D.ResultWord(10);
    PC := 731;
    D.Enter(1,D.Frame^);
    Exit;
  B731:
    D.ReturnFrame();
    Exit;
  B732:
    D.Ports[Word(31285)] := 1;
    v1 := D.Words[D.Global(2)];
    D.ResultWord(1000);
    D.ResultWord(v1);
    PC := 744;
    D.Invoke(D.Target(5),16);
    Exit;
  B744:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Ports[Word(31285)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    D.Words[D.Global(11)] := 1;
    v3 := D.Words[D.Check(D.Frame^+4)];
    if v3=0 then begin D.Step(757); goto B757 end else begin D.Step(755); goto B755 end;
  B755:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 757;
    D.Enter(2,D.Frame^);
    Exit;
  B757:
    v1 := D.Words[D.Global(11)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(762); goto B762 end else begin D.Step(761); goto B761 end;
  B761:
    D.ReturnFrame();
    Exit;
  B762:
    v1 := D.Words[D.Global(9)];
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v2);
    D.ResultWord(14);
    PC := 769;
    D.Invoke(D.Target(1),5);
    Exit;
  B769:
    v1 := D.Words[D.Global(9)];
    D.Words[D.Check(Int64(v1)+0)] := 60;
    v2 := D.Words[D.Global(9)];
    v3 := LongInt(Int64(v2) + (1));
    D.Bytes[D.ByteIndex(v3,8)] := Byte(4);
    PC := 780;
    D.Enter(3,D.Frame^);
    Exit;
  B780:
    PC := 781;
    D.Enter(4,D.Frame^);
    Exit;
  B781:
    v1 := D.Words[D.Global(11)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(786); goto B786 end else begin D.Step(785); goto B785 end;
  B785:
    D.ReturnFrame();
    Exit;
  B786:
    v1 := D.Words[D.Global(8)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Bytes[D.ByteIndex(v2,8)];
    v4 := Ord(v3 = 132);
    if v4=0 then begin D.Step(780); goto B780 end else begin D.Step(796); goto B796 end;
  B796:
    v1 := D.Words[D.Global(16)];
    D.ResultWord(0);
    D.ResultWord(v1);
    PC := 800;
    D.Enter(5,D.Frame^);
    Exit;
  B800:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Global(16)];
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(1);
    D.ResultWord(v3);
    PC := 807;
    D.Enter(5,D.Frame^);
    Exit;
  B807:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B809, B816, B824, B842, B853, B854, B863, B865, B871, B874, B880, B885, B888, B895, B916, B931, B944, B957, B961, B962, B966, B973, B975, B981, B984, B990, B994, B1002, B1009, B1016, B1024, B1027, B1029, B1043;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      809: goto B809;
      816: goto B816;
      824: goto B824;
      842: goto B842;
      853: goto B853;
      854: goto B854;
      863: goto B863;
      865: goto B865;
      871: goto B871;
      874: goto B874;
      880: goto B880;
      885: goto B885;
      888: goto B888;
      895: goto B895;
      916: goto B916;
      931: goto B931;
      944: goto B944;
      957: goto B957;
      961: goto B961;
      962: goto B962;
      966: goto B966;
      973: goto B973;
      975: goto B975;
      981: goto B981;
      984: goto B984;
      990: goto B990;
      994: goto B994;
      1002: goto B1002;
      1009: goto B1009;
      1016: goto B1016;
      1024: goto B1024;
      1027: goto B1027;
      1029: goto B1029;
      1043: goto B1043;
    else D.Trap('invalid continuation') end;
  B809:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(11)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(824); goto B824 end else begin D.Step(816); goto B816 end;
  B816:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := -2147352575;
    D.ReturnFrame();
    Exit;
  B824:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v5)+2)] := 0;
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := Ord(v6 < 4194304);
    if v7<>0 then begin D.ResultWord(1); begin D.Step(853); goto B853 end end else begin D.Step(842); goto B842 end;
  B842:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Cardinal(v2) shl (7 and 31));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := Ord(v4 > 5242880);
    D.ResultWord(v5);
    begin D.Step(853); goto B853 end;
  B853:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+10)] := v1;
    begin D.Step(854); goto B854 end;
  B854:
    v1 := D.Words[D.Global(14)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := Ord(v2 > 8);
    if v3=0 then begin D.Step(865); goto B865 end else begin D.Step(863); goto B863 end;
  B863:
    D.Words[D.Check(D.Frame^+8)] := 8;
    begin D.Step(865); goto B865 end;
  B865:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 4);
    if v3=0 then begin D.Step(885); goto B885 end else begin D.Step(871); goto B871 end;
  B871:
    v1 := D.Words[D.Check(D.Frame^+10)];
    if v1=0 then begin D.Step(880); goto B880 end else begin D.Step(874); goto B874 end;
  B874:
    v1 := D.Words[D.Global(15)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := LongInt(Cardinal(v3) shl (7 and 31));
    D.ForwardWords(v1,v2,v4);
    begin D.Step(880); goto B880 end;
  B880:
    D.Words[D.Check(D.Frame^+9)] := 34;
    begin D.Step(888); goto B888 end;
  B885:
    D.Words[D.Check(D.Frame^+9)] := 33;
    begin D.Step(888); goto B888 end;
  B888:
    v1 := D.Words[D.Global(9)];
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v2);
    D.ResultWord(14);
    PC := 895;
    D.Invoke(D.Target(1),5);
    Exit;
  B895:
    v1 := D.Words[D.Global(9)];
    D.Words[D.Check(Int64(v1)+0)] := 60;
    v2 := D.Words[D.Global(9)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    D.Bytes[D.ByteIndex(v3,4)] := Byte(v5);
    v6 := D.Words[D.Global(9)];
    v7 := LongInt(Int64(v6) + (1));
    v8 := D.Words[D.Check(D.Frame^+8)];
    v9 := LongInt(Cardinal(v8) shl (9 and 31));
    D.Words[D.Check(Int64(v7)+3)] := v9;
    v10 := D.Words[D.Check(D.Frame^+10)];
    if v10=0 then begin D.Step(931); goto B931 end else begin D.Step(916); goto B916 end;
  B916:
    v1 := D.Words[D.Global(9)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Global(15)];
    v4 := LongInt(Cardinal(v3) shl (2 and 31));
    v5 := v4 and (4194303);
    D.Words[D.Check(Int64(v2)+4)] := v5;
    begin D.Step(944); goto B944 end;
  B931:
    v1 := D.Words[D.Global(9)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Cardinal(v3) shl (2 and 31));
    v5 := v4 and (4194303);
    D.Words[D.Check(Int64(v2)+4)] := v5;
    begin D.Step(944); goto B944 end;
  B944:
    v1 := D.Words[D.Global(9)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    D.Words[D.Check(Int64(v2)+7)] := v4;
    v5 := D.Words[D.Global(9)];
    v6 := LongInt(Int64(v5) + (1));
    v7 := D.Words[D.Check(D.Frame^+9)];
    D.Bytes[D.ByteIndex(v6,8)] := Byte(v7);
    PC := 957;
    D.Enter(3,D.Frame^);
    Exit;
  B957:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Check(Int64(v1)+128);
    D.Words[D.Check(D.Frame^+9)] := v2;
    begin D.Step(961); goto B961 end;
  B961:
    PC := 962;
    D.Enter(4,D.Frame^);
    Exit;
  B962:
    v1 := D.Words[D.Global(11)];
    v2 := Ord(v1=0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(973); goto B973 end end else begin D.Step(966); goto B966 end;
  B966:
    v1 := D.Words[D.Global(8)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Bytes[D.ByteIndex(v2,8)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := Ord(v3 = v4);
    D.ResultWord(v5);
    begin D.Step(973); goto B973 end;
  B973:
    v1 := D.Argument();
    if v1=0 then begin D.Step(961); goto B961 end else begin D.Step(975); goto B975 end;
  B975:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 3);
    if v3=0 then begin D.Step(990); goto B990 end else begin D.Step(981); goto B981 end;
  B981:
    v1 := D.Words[D.Check(D.Frame^+10)];
    if v1=0 then begin D.Step(990); goto B990 end else begin D.Step(984); goto B984 end;
  B984:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(15)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := LongInt(Cardinal(v3) shl (7 and 31));
    D.ForwardWords(v1,v2,v4);
    begin D.Step(990); goto B990 end;
  B990:
    v1 := D.Words[D.Global(11)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1002); goto B1002 end else begin D.Step(994); goto B994 end;
  B994:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := -2147352575;
    D.ReturnFrame();
    Exit;
  B1002:
    v1 := D.Words[D.Global(8)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Bytes[D.ByteIndex(v2,10)];
    if v3=0 then begin D.Step(1016); goto B1016 end else begin D.Step(1009); goto B1009 end;
  B1009:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := -2147483647;
    begin D.Step(1016); goto B1016 end;
  B1016:
    v1 := D.Check(D.Frame^+5);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3=0);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(1027); goto B1027 end end else begin D.Step(1024); goto B1024 end;
  B1024:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <= 0);
    D.ResultWord(v2);
    begin D.Step(1027); goto B1027 end;
  B1027:
    v1 := D.Argument();
    if v1=0 then begin D.Step(865); goto B865 end else begin D.Step(1029); goto B1029 end;
  B1029:
    v1 := D.Check(D.Frame^+7);
    v2 := D.Words[D.Check(D.Frame^+8)];
    Dec(D.Words[D.Check(v1)],v2);
    v3 := D.Check(D.Frame^+6);
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := LongInt(Cardinal(v4) shl (7 and 31));
    Inc(D.Words[D.Check(v3)],v5);
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := Ord(v6=0);
    if v7=0 then begin D.Step(854); goto B854 end else begin D.Step(1043); goto B1043 end;
  B1043:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B1044, B1074;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      1044: goto B1044;
      1074: goto B1074;
    else D.Trap('invalid continuation') end;
  B1044:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := 13+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+4)] := v4;
    D.CopyWords(v4,v2,v3);
    D.Words[D.Global(17)] := 1;
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v5)+0)] := 3;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Global(16)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(Int64(v8)+1)];
    if (v9<0) or (v9>1) then D.Trap('range');
    v10 := D.Words[D.Check(Int64(v7)+(v9))];
    v11 := LongInt(Int64(v10) - (1));
    D.Words[D.Check(Int64(v6)+3)] := v11;
    v12 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v12)+6)] := 1;
    v13 := D.Words[D.Check(D.Frame^+4)];
    v14 := D.Words[D.Global(15)];
    D.Words[D.Check(Int64(v13)+4)] := v14;
    v15 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v15);
    PC := 1074;
    D.Enter(7,D.Frame^);
    Exit;
  B1074:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B1075;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      1075: goto B1075;
    else D.Trap('invalid continuation') end;
  B1075:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(16)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    if (v5<0) or (v5>1) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v3)+(v5))];
    D.Words[D.Check(Int64(v2)+4)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := -(1);
    D.Words[D.Check(Int64(v7)+9)] := v8;
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := -(1);
    D.Words[D.Check(Int64(v9)+9)] := v10;
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := -(1);
    D.Words[D.Check(Int64(v11)+7)] := v12;
    v13 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v13)+5)] := 9;
    v14 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v14)+6)] := 512;
    v15 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v15)+11)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B1113, B1124, B1125, B1129, B1135, B1140, B1150, B1153, B1154, B1156, B1157, B1159, B1160, B1172, B1175, B1177, B1178, B1180, B1181, B1182, B1186;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1113: goto B1113;
      1124: goto B1124;
      1125: goto B1125;
      1129: goto B1129;
      1135: goto B1135;
      1140: goto B1140;
      1150: goto B1150;
      1153: goto B1153;
      1154: goto B1154;
      1156: goto B1156;
      1157: goto B1157;
      1159: goto B1159;
      1160: goto B1160;
      1172: goto B1172;
      1175: goto B1175;
      1177: goto B1177;
      1178: goto B1178;
      1180: goto B1180;
      1181: goto B1181;
      1182: goto B1182;
      1186: goto B1186;
    else D.Trap('invalid continuation') end;
  B1113:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+393;
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(12)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(1125); goto B1125 end else begin D.Step(1124); goto B1124 end;
  B1124:
    PC := 1125;
    D.Enter(6,D.Frame^);
    Exit;
  B1125:
    v1 := D.Words[D.Global(17)];
    if v1=0 then begin D.Step(1140); goto B1140 end else begin D.Step(1129); goto B1129 end;
  B1129:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 10);
    if v3=0 then begin D.Step(1140); goto B1140 end else begin D.Step(1135); goto B1135 end;
  B1135:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := 144;
    D.ReturnFrame();
    Exit;
  B1140:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord((v3>=0) and (v3<=14));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(1181); goto B1181 end else begin D.Step(1150); goto B1150 end;
  B1150:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1153:
    D.ReturnFrame();
    Exit;
  B1154:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1156;
    D.Enter(7,D.Frame^);
    Exit;
  B1156:
    D.ReturnFrame();
    Exit;
  B1157:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1159;
    D.Enter(7,D.Frame^);
    Exit;
  B1159:
    D.ReturnFrame();
    Exit;
  B1160:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Global(16)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    if (v6<0) or (v6>1) then D.Trap('range');
    v7 := LongInt(Int64(v4) + (v6));
    D.ResultWord(v3);
    D.ResultWord(v7);
    PC := 1172;
    D.Enter(5,D.Frame^);
    Exit;
  B1172:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+2)] := v2;
    D.ReturnFrame();
    Exit;
  B1175:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1177;
    D.Enter(8,D.Frame^);
    Exit;
  B1177:
    D.ReturnFrame();
    Exit;
  B1178:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1180;
    D.Enter(9,D.Frame^);
    Exit;
  B1180:
    D.ReturnFrame();
    Exit;
  B1181:
    v1 := D.Argument();
    begin D.Step(1182); goto B1182 end;
  B1182:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := 133;
    begin D.Step(1186); goto B1186 end;
  B1186:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B1187, B1211, B1217, B1221, B1243, B1249, B1253, B1267;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1187: goto B1187;
      1211: goto B1211;
      1217: goto B1217;
      1221: goto B1221;
      1243: goto B1243;
      1249: goto B1249;
      1253: goto B1253;
      1267: goto B1267;
    else D.Trap('invalid continuation') end;
  B1187:
    D.Reserve(2);
    v1 := D.Reserve(2);
    v2 := D.Pool()+408;
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 3;
    v3 := D.Pool()+409;
    v4 := D.Token(0,10);
    D.ResultWord(v3);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(64);
    D.ResultWord(v4);
    PC := 1211;
    D.Invoke(D.Target(6),33);
    Exit;
  B1211:
    D.Release(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    if v1=0 then begin D.Step(1221); goto B1221 end else begin D.Step(1217); goto B1217 end;
  B1217:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B1221:
    v1 := D.Reserve(2);
    v2 := D.Pool()+410;
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 3;
    v3 := D.Pool()+411;
    v4 := D.Token(0,10);
    D.ResultWord(v3);
    D.ResultWord(3);
    D.ResultWord(1);
    D.ResultWord(64);
    D.ResultWord(v4);
    PC := 1243;
    D.Invoke(D.Target(6),33);
    Exit;
  B1243:
    D.Release(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    if v1=0 then begin D.Step(1253); goto B1253 end else begin D.Step(1249); goto B1249 end;
  B1249:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B1253:
    v1 := D.ExternalWord(D.Target(7),1);
    v2 := D.Check(Int64(v1)+22);
    v3 := D.Pool()+412;
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(v3);
    D.ResultWord(7);
    D.ResultWord(1);
    PC := 1267;
    D.Invoke(D.Target(7),4);
    Exit;
  B1267:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B1268;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1268: goto B1268;
    else D.Trap('invalid continuation') end;
  B1268:
    D.Reserve(1);
    v1 := D.ProcessBase^;
    D.Words[D.Global(4)] := v1;
    D.Words[D.Check(D.Frame^+4)] := 54;
    v2 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(54)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+4)] := v4;
    v5 := D.Global(3);
    D.Words[D.Check(Int64(v4)+0)] := v5;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B1287, B1319, B1322, B1328, B1333, B1336, B1341, B1345, B1350;
  var v1, v2: LongInt;
  begin
    case PC of
      1287: goto B1287;
      1319: goto B1319;
      1322: goto B1322;
      1328: goto B1328;
      1333: goto B1333;
      1336: goto B1336;
      1341: goto B1341;
      1345: goto B1345;
      1350: goto B1350;
    else D.Trap('invalid continuation') end;
  B1287:
    D.Words[D.Global(3)] := 2147483520;
    D.Words[D.Global(4)] := 2147483520;
    D.Words[D.Global(8)] := 2147483520;
    D.Words[D.Global(9)] := 2147483520;
    D.Words[D.Global(15)] := 4200448;
    v1 := D.Words[D.Global(16)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Global(16)];
    D.Words[D.Check(Int64(v2)+1)] := 0;
    D.Words[D.Global(14)] := 2;
    D.Words[D.Global(17)] := 0;
    D.Words[D.Global(11)] := 0;
    D.Words[D.Global(12)] := 0;
    PC := 1319;
    D.Enter(11,D.Frame^);
    Exit;
  B1319:
    PC := 1322;
    D.Invoke(D.Target(7),8);
    Exit;
  B1322:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 1328;
    D.Invoke(D.Target(5),11);
    Exit;
  B1328:
    v1 := D.Mask^;
    v2 := v1 and not (3);
    D.Mask^ := v2;
    PC := 1333;
    D.Enter(12,D.Frame^);
    Exit;
  B1333:
    PC := 1336;
    D.Invoke(D.Target(5),1);
    Exit;
  B1336:
    v1 := -(1);
    D.ResultWord(v1);
    PC := 1341;
    D.Invoke(D.Target(5),9);
    Exit;
  B1341:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    PC := 1345;
    D.Invoke(D.Target(5),12);
    Exit;
  B1345:
    v1 := D.Global(4);
    v2 := D.Global(3);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1350;
    D.TransferProcess();
    Exit;
  B1350:
    begin D.Step(1341); goto B1341 end;
  end;
begin
  case PC of
    52..68: Routine1;
    69..221: Routine2;
    224..231: Routine3;
    265..371: Routine4;
    372..437: Routine5;
    443..807: Routine6;
    809..1043: Routine7;
    1044..1074: Routine8;
    1075..1075: Routine9;
    1113..1186: Routine10;
    1187..1267: Routine11;
    1268..1268: Routine12;
    1287..1350: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

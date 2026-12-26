unit ExAot119_MOUSEwsi;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from drvws/MOUSEwsi.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init119(var Image: TCodeModule);
procedure Run119(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init119(var Image: TCodeModule);
  const DataBytes: array[0..187] of Byte = (
    77,79,85,83,69,119,115,105,0,0,0,0,0,0,0,0,4,0,0,0,2,0,0,0,6,0,0,0,1,0,0,0,
    5,0,0,0,3,0,0,0,7,0,0,0,218,0,0,0,241,0,0,0,241,0,0,0,52,1,0,0,48,1,0,0,
    48,1,0,0,21,1,0,0,48,1,0,0,18,1,0,0,24,1,0,0,27,1,0,0,88,1,0,0,117,1,0,0,
    139,1,0,0,117,1,0,0,139,1,0,0,109,111,117,48,0,0,0,0,0,0,0,0,81,2,0,0,36,0,0,0,
    58,0,0,0,153,0,0,0,198,0,0,0,243,0,0,0,53,1,0,0,236,1,0,0,240,1,0,0,9,0,0,0,
    2,0,0,0,8,0,0,0,8,0,0,0,5,0,0,0,4,0,0,0,2,0,0,0,0,1,0,0);

  begin with Image do begin
    Name := 'MOUSEwsi'; Path := Name+'.pas';
    Pool := 30; Procs := 9; Code := Procs;
    Multi := 4; Extra := 270;
    Globals := 22; SetLength(Imports,7);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 46;
    Imports[1].Target := 56;
    Imports[2].Target := 69;
    Imports[3].Target := 50;
    Imports[4].Target := 58;
    Imports[5].Target := 122;
    Imports[6].Target := 0;
  end end;

procedure Run119(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B36, B42, B48;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      36: goto B36;
      42: goto B42;
      48: goto B48;
    else D.Trap('invalid continuation') end;
  B36:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Global(3)];
    v3 := D.Words[D.Global(4)];
    v4 := Ord(v2 <= v3);
    if v4=0 then begin D.Step(48); goto B48 end else begin D.Step(42); goto B42 end;
  B42:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(4)];
    v3 := D.Words[D.Global(3)];
    v4 := LongInt(Int64(v2) - (v3));
    D.Words[D.Check(Int64(v1)+6)] := v4;
    D.ReturnFrame();
    Exit;
  B48:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(3)];
    v3 := D.Words[D.Global(4)];
    v4 := LongInt(Int64(v2) - (v3));
    v5 := LongInt(Int64(256) - (v4));
    D.Words[D.Check(Int64(v1)+6)] := v5;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B58, B72, B76, B78, B80, B85, B94, B98, B103;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23: LongInt;
  begin
    case PC of
      58: goto B58;
      72: goto B72;
      76: goto B76;
      78: goto B78;
      80: goto B80;
      85: goto B85;
      94: goto B94;
      98: goto B98;
      103: goto B103;
    else D.Trap('invalid continuation') end;
  B58:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := -(1);
    v6 := Ord(v4 <> v5);
    if v6<>0 then begin D.ResultWord(1); begin D.Step(78); goto B78 end end else begin D.Step(72); goto B72 end;
  B72:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2<>0 then begin D.ResultWord(1); begin D.Step(78); goto B78 end end else begin D.Step(76); goto B76 end;
  B76:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.ResultWord(v2);
    begin D.Step(78); goto B78 end;
  B78:
    v1 := D.Argument();
    if v1=0 then begin D.Step(85); goto B85 end else begin D.Step(80); goto B80 end;
  B80:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := 132;
    D.ReturnFrame();
    Exit;
  B85:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+2)] := 0;
    v2 := -(1);
    v3 := D.Words[D.Global(5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 94;
    D.Invoke(D.Target(1),16);
    Exit;
  B94:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    if v1=0 then begin D.Step(103); goto B103 end else begin D.Step(98); goto B98 end;
  B98:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+2)] := 134;
    D.ReturnFrame();
    Exit;
  B103:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(2)];
    v4 := D.Words[D.Global(3)];
    v5 := D.Words[D.Check(Int64(v3)+(v4))];
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := v7 and (1023);
    v9 := LongInt(Int64(v8) - (512));
    D.Words[D.Check(Int64(v6)+0)] := v9;
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := LongInt(RorDWord(Cardinal(v10),10 and 31));
    D.Words[D.Check(D.Frame^+6)] := v11;
    v12 := D.Words[D.Check(D.Frame^+5)];
    v13 := D.Words[D.Check(D.Frame^+6)];
    v14 := v13 and (1023);
    v15 := LongInt(Int64(v14) - (512));
    D.Words[D.Check(Int64(v12)+1)] := v15;
    v16 := D.Words[D.Check(D.Frame^+6)];
    v17 := LongInt(RorDWord(Cardinal(v16),10 and 31));
    D.Words[D.Check(D.Frame^+6)] := v17;
    v18 := D.Words[D.Check(D.Frame^+5)];
    v19 := D.Words[D.Check(D.Frame^+6)];
    v20 := v19 and (7);
    D.Words[D.Check(Int64(v18)+2)] := v20;
    v21 := D.Words[D.Global(3)];
    v22 := LongInt(Int64(v21) + (1));
    v23 := v22 and (255);
    D.Words[D.Global(3)] := v23;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B153, B169, B175, B180, B185, B193, B197;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      153: goto B153;
      169: goto B169;
      175: goto B175;
      180: goto B180;
      185: goto B185;
      193: goto B193;
      197: goto B197;
    else D.Trap('invalid continuation') end;
  B153:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Check(Int64(v3)+19);
    v5 := KronosDivide(v4,20,kdDiv);
    D.Words[D.Check(D.Frame^+5)] := v5;
    v6 := D.Words[D.Global(5)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 169;
    D.Invoke(D.Target(1),16);
    Exit;
  B169:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(180); goto B180 end else begin D.Step(175); goto B175 end;
  B175:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := 134;
    D.ReturnFrame();
    Exit;
  B180:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(193); goto B193 end else begin D.Step(185); goto B185 end;
  B185:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := -2147483135;
    D.ReturnFrame();
    Exit;
  B193:
    v1 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    PC := 197;
    D.Invoke(D.Target(1),12);
    Exit;
  B197:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B198, B215, B218, B223, B226, B237, B241;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      198: goto B198;
      215: goto B215;
      218: goto B218;
      223: goto B223;
      226: goto B226;
      237: goto B237;
      241: goto B241;
    else D.Trap('invalid continuation') end;
  B198:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Pool()+11;
    D.Words[D.Check(D.Frame^+9)] := v4;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := Ord((v5>=0) and (v5<=2));
    D.ResultWord(v5);
    if v6=0 then begin D.Step(237); goto B237 end else begin D.Step(215); goto B215 end;
  B215:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B218:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(226); goto B226 end else begin D.Step(223); goto B223 end;
  B223:
    D.ResultWord(132);
    D.ReturnFrame();
    Exit;
  B226:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+(0))];
    D.Words[D.Check(D.Frame^+7)] := v2;
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Global(8)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    begin D.Step(241); goto B241 end;
  B237:
    v1 := D.Argument();
    D.ResultWord(133);
    D.ReturnFrame();
    Exit;
  B241:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B243, B270, B273, B274, B276, B277, B279, B280, B282, B283, B300, B303, B304, B308;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      243: goto B243;
      270: goto B270;
      273: goto B273;
      274: goto B274;
      276: goto B276;
      277: goto B277;
      279: goto B279;
      280: goto B280;
      282: goto B282;
      283: goto B283;
      300: goto B300;
      303: goto B303;
      304: goto B304;
      308: goto B308;
    else D.Trap('invalid continuation') end;
  B243:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+14;
    D.Words[D.Check(D.Frame^+8)] := v2;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v3 := -(1);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+7)] := v4;
    D.Words[D.Check(Int64(v4)+2)] := 0;
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := v6 and (255);
    v8 := Ord((v7>=0) and (v7<=7));
    D.ResultWord(v7);
    if v8=0 then begin D.Step(303); goto B303 end else begin D.Step(270); goto B270 end;
  B270:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B273:
    D.ReturnFrame();
    Exit;
  B274:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 276;
    D.Enter(3,D.Frame^);
    Exit;
  B276:
    D.ReturnFrame();
    Exit;
  B277:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 279;
    D.Enter(2,D.Frame^);
    Exit;
  B279:
    D.ReturnFrame();
    Exit;
  B280:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 282;
    D.Enter(1,D.Frame^);
    Exit;
  B282:
    D.ReturnFrame();
    Exit;
  B283:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := LongInt(Int64(v4) - (1));
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v6);
    D.SaveValues();
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := SarLongInt(v8,8 and 31);
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(v11);
    PC := 300;
    D.Enter(4,D.Frame^);
    Exit;
  B300:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+2)] := v2;
    D.ReturnFrame();
    Exit;
  B303:
    v1 := D.Argument();
    begin D.Step(304); goto B304 end;
  B304:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+2)] := 133;
    begin D.Step(308); goto B308 end;
  B308:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B309, B322, B325, B341, B344, B350, B356, B368, B373, B379, B385, B395, B401, B407, B417, B421, B426, B429, B432, B435, B437, B449, B484;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      309: goto B309;
      322: goto B322;
      325: goto B325;
      341: goto B341;
      344: goto B344;
      350: goto B350;
      356: goto B356;
      368: goto B368;
      373: goto B373;
      379: goto B379;
      385: goto B385;
      395: goto B395;
      401: goto B401;
      407: goto B407;
      417: goto B417;
      421: goto B421;
      426: goto B426;
      429: goto B429;
      432: goto B432;
      435: goto B435;
      437: goto B437;
      449: goto B449;
      484: goto B484;
    else D.Trap('invalid continuation') end;
  B309:
    D.Reserve(7);
    v1 := D.Pool()+22;
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := -(1);
    D.Words[D.Check(D.Frame^+7)] := v2;
    D.Words[D.Check(D.Frame^+8)] := 0;
    D.Words[D.Check(D.Frame^+9)] := 0;
    begin D.Step(322); goto B322 end;
  B322:
    PC := 325;
    D.Invoke(D.Target(2),8);
    Exit;
  B325:
    v1 := D.Argument();
    v2 := v1 and (255);
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Int64(v3) + (1));
    v5 := KronosDivide(v4,5,kdMod);
    D.Words[D.Check(D.Frame^+7)] := v5;
    v6 := Ord((v5>=0) and (v5<=4));
    D.ResultWord(v5);
    if v6=0 then begin D.Step(417); goto B417 end else begin D.Step(341); goto B341 end;
  B341:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B344:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 >= 128);
    if v2=0 then begin D.Step(368); goto B368 end else begin D.Step(350); goto B350 end;
  B350:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 135);
    if v2=0 then begin D.Step(368); goto B368 end else begin D.Step(356); goto B356 end;
  B356:
    v1 := D.Pool()+3;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := v2 and (7);
    v4 := v3 xor (7);
    v5 := D.Words[D.Check(Int64(v1)+(v4))];
    D.Words[D.Check(D.Frame^+5)] := v5;
    begin D.Step(421); goto B421 end;
  B368:
    v1 := -(1);
    D.Words[D.Check(D.Frame^+7)] := v1;
    begin D.Step(421); goto B421 end;
  B373:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 128);
    if v2=0 then begin D.Step(385); goto B385 end else begin D.Step(379); goto B379 end;
  B379:
    v1 := D.Check(D.Frame^+8);
    v2 := D.Words[D.Check(D.Frame^+4)];
    Inc(D.Words[D.Check(v1)],v2);
    begin D.Step(421); goto B421 end;
  B385:
    v1 := D.Check(D.Frame^+8);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) - (256));
    Inc(D.Words[D.Check(v1)],v3);
    begin D.Step(421); goto B421 end;
  B395:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 128);
    if v2=0 then begin D.Step(407); goto B407 end else begin D.Step(401); goto B401 end;
  B401:
    v1 := D.Check(D.Frame^+9);
    v2 := D.Words[D.Check(D.Frame^+4)];
    Inc(D.Words[D.Check(v1)],v2);
    begin D.Step(421); goto B421 end;
  B407:
    v1 := D.Check(D.Frame^+9);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) - (256));
    Inc(D.Words[D.Check(v1)],v3);
    begin D.Step(421); goto B421 end;
  B417:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B421:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 4);
    if v2=0 then begin D.Step(322); goto B322 end else begin D.Step(426); goto B426 end;
  B426:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1<>0 then begin D.ResultWord(1); begin D.Step(435); goto B435 end end else begin D.Step(429); goto B429 end;
  B429:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1<>0 then begin D.ResultWord(1); begin D.Step(435); goto B435 end end else begin D.Step(432); goto B432 end;
  B432:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(10)];
    v3 := Ord(v1 <> v2);
    D.ResultWord(v3);
    begin D.Step(435); goto B435 end;
  B435:
    v1 := D.Argument();
    if v1=0 then begin D.Step(322); goto B322 end else begin D.Step(437); goto B437 end;
  B437:
    v1 := D.Words[D.Global(4)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := v2 and (255);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Global(3)];
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(322); goto B322 end else begin D.Step(449); goto B449 end;
  B449:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(4)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := LongInt(Int64(v3) + (512));
    v5 := v4 and (1023);
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := LongInt(Int64(v6) + (512));
    v8 := v7 and (1023);
    v9 := LongInt(RolDWord(Cardinal(v8),10 and 31));
    v10 := v5 or (v9);
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := LongInt(RolDWord(Cardinal(v11),20 and 31));
    v13 := v10 or (v12);
    D.Words[D.Check(Int64(v1)+(v2))] := v13;
    v14 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Global(4)] := v14;
    v15 := D.Words[D.Global(5)];
    D.ResultWord(v15);
    PC := 484;
    D.Invoke(D.Target(1),12);
    Exit;
  B484:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(10)] := v1;
    D.Words[D.Check(D.Frame^+8)] := 0;
    D.Words[D.Check(D.Frame^+9)] := 0;
    begin D.Step(322); goto B322 end;
  end;
  procedure Routine7;
  label B492, B495;
  begin
    case PC of
      492: goto B492;
      495: goto B495;
    else D.Trap('invalid continuation') end;
  B492:
    PC := 495;
    D.Invoke(D.Target(2),3);
    Exit;
  B495:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B496, B517, B523, B527, B531, B535, B564, B570, B574, B586, B592;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      496: goto B496;
      517: goto B517;
      523: goto B523;
      527: goto B527;
      531: goto B531;
      535: goto B535;
      564: goto B564;
      570: goto B570;
      574: goto B574;
      586: goto B586;
      592: goto B592;
    else D.Trap('invalid continuation') end;
  B496:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Global(3)] := 0;
    D.Words[D.Global(4)] := 0;
    D.Words[D.Global(10)] := 0;
    v2 := D.Words[D.Global(9)];
    v3 := D.Pool()+27;
    D.ForwardWords(v2,v3,2);
    v4 := D.Words[D.Global(5)];
    D.ResultWord(v4);
    D.ResultWord(6);
    D.ResultWord(0);
    PC := 517;
    D.Invoke(D.Target(1),11);
    Exit;
  B517:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(206);
    PC := 523;
    D.Invoke(D.Target(2),2);
    Exit;
  B523:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    if v1=0 then begin D.Step(531); goto B531 end else begin D.Step(527); goto B527 end;
  B527:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B531:
    D.ResultWord(0);
    PC := 535;
    D.Invoke(D.Target(2),5);
    Exit;
  B535:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Global(9)];
    v3 := D.Bytes[D.ByteIndex(v2,3)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v3) + (v4));
    D.Bytes[D.ByteIndex(v1,3)] := Byte(v5);
    v6 := D.Reserve(2);
    v7 := D.Words[D.Global(9)];
    D.Words[D.Check(Int64(v6)+1)] := v7;
    D.Words[D.Check(Int64(v6)+0)] := 7;
    v8 := D.Pool()+29;
    v9 := D.Token(0,5);
    D.ResultWord(v8);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(256);
    D.ResultWord(v9);
    PC := 564;
    D.Invoke(D.Target(4),33);
    Exit;
  B564:
    D.Release(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    if v1=0 then begin D.Step(574); goto B574 end else begin D.Step(570); goto B570 end;
  B570:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B574:
    v1 := D.ExternalWord(D.Target(7),1);
    v2 := D.Check(Int64(v1)+22);
    v3 := D.Words[D.Global(9)];
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(v3);
    D.ResultWord(7);
    D.ResultWord(1);
    PC := 586;
    D.Invoke(D.Target(7),4);
    Exit;
  B586:
    v1 := D.Token(0,7);
    D.ResultWord(v1);
    PC := 592;
    D.Invoke(D.Target(7),6);
    Exit;
  B592:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B593, B609, B615, B621, B626, B634, B640, B642, B647, B654, B683, B689;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      593: goto B593;
      609: goto B609;
      615: goto B615;
      621: goto B621;
      626: goto B626;
      634: goto B634;
      640: goto B640;
      642: goto B642;
      647: goto B647;
      654: goto B654;
      683: goto B683;
      689: goto B689;
    else D.Trap('invalid continuation') end;
  B593:
    D.Words[D.Global(11)] := 2147483520;
    v1 := -(1);
    D.Words[D.Global(12)] := v1;
    v2 := D.ExternalWord(D.Target(7),1);
    v3 := LongInt(Int64(v2) + (2));
    v4 := D.Global(11);
    D.ResultWord(v3);
    D.ResultWord(4);
    D.ResultWord(v4);
    PC := 609;
    D.Invoke(D.Target(7),1);
    Exit;
  B609:
    v1 := D.ExternalWord(D.Target(7),3);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(621); goto B621 end else begin D.Step(615); goto B615 end;
  B615:
    v1 := D.ExternalWord(D.Target(7),4);
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B621:
    v1 := D.Words[D.Global(12)];
    v2 := Ord(v1 < 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(640); goto B640 end end else begin D.Step(626); goto B626 end;
  B626:
    v1 := D.Words[D.Global(11)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    v3 := Ord(v2 < 48);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(640); goto B640 end end else begin D.Step(634); goto B634 end;
  B634:
    v1 := D.Words[D.Global(11)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    v3 := Ord(v2 > 57);
    D.ResultWord(v3);
    begin D.Step(640); goto B640 end;
  B640:
    v1 := D.Argument();
    if v1=0 then begin D.Step(647); goto B647 end else begin D.Step(642); goto B642 end;
  B642:
    D.ResultWord(132);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B647:
    v1 := D.Words[D.Global(11)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    v3 := LongInt(Int64(v2) - (48));
    D.ResultWord(v3);
    PC := 654;
    D.Enter(8,D.Frame^);
    Exit;
  B654:
    v1 := D.Words[D.Global(8)];
    D.Words[D.Global(13)] := v1;
    D.Words[D.Check(Int64(v1)+0)] := 1;
    v2 := D.Words[D.Global(13)];
    D.Words[D.Check(Int64(v2)+1)] := 3;
    v3 := D.Words[D.Global(13)];
    D.Words[D.Check(Int64(v3)+3)] := 0;
    v4 := D.Words[D.Global(13)];
    D.Words[D.Check(Int64(v4)+4)] := 0;
    v5 := D.Words[D.Global(13)];
    D.Words[D.Check(Int64(v5)+2)] := 1;
    v6 := D.Words[D.Global(13)];
    D.Words[D.Check(Int64(v6)+5)] := 0;
    v7 := D.Words[D.Global(13)];
    D.Words[D.Check(Int64(v7)+6)] := 0;
    v8 := D.Words[D.Global(13)];
    D.Words[D.Check(Int64(v8)+7)] := 0;
    PC := 683;
    D.Invoke(D.Target(7),8);
    Exit;
  B683:
    v1 := D.Token(0,6);
    D.ResultWord(v1);
    PC := 689;
    D.Invoke(D.Target(2),6);
    Exit;
  B689:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    36..48: Routine1;
    58..103: Routine2;
    153..197: Routine3;
    198..241: Routine4;
    243..308: Routine5;
    309..484: Routine6;
    492..495: Routine7;
    496..592: Routine8;
    593..689: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

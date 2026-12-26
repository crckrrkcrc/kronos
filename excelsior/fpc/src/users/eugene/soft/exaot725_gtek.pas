unit ExAot725_Gtek;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from soft/Gtek.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init725(var Image: TCodeModule);
procedure Run725(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init725(var Image: TCodeModule);
  const DataBytes: array[0..495] of Byte = (
    71,116,101,107,0,0,0,0,238,197,212,32,207,212,215,197,212,193,32,207,212,32,208,210,207,199,210,193,205,205,193,212,
    207,210,193,46,0,0,0,0,238,197,215,197,210,206,217,202,32,207,212,215,197,212,32,207,212,32,208,210,207,199,210,193,
    205,205,193,212,207,210,193,46,0,0,0,0,238,197,212,32,207,212,215,197,212,193,32,207,212,32,208,210,207,199,210,193,
    205,205,193,212,207,210,193,46,0,0,0,0,238,197,212,32,207,212,215,197,212,193,32,207,212,32,208,210,207,199,210,193,
    205,205,193,212,207,210,193,46,0,0,0,0,238,197,215,197,210,206,217,202,32,207,212,215,197,212,32,207,212,32,208,210,
    207,199,210,193,205,205,193,212,207,210,193,46,0,0,0,0,238,197,212,32,207,212,215,197,212,193,32,207,212,32,208,210,
    207,199,210,193,205,205,193,212,207,210,193,46,0,0,0,0,238,197,215,197,210,206,217,202,32,207,212,215,197,212,32,207,
    212,32,208,210,207,199,210,193,205,205,193,212,207,210,193,46,0,0,0,0,187,3,0,0,187,3,0,0,187,3,0,0,
    187,3,0,0,190,3,0,0,190,3,0,0,190,3,0,0,187,3,0,0,187,3,0,0,187,3,0,0,190,3,0,0,
    190,3,0,0,190,3,0,0,190,3,0,0,190,3,0,0,190,3,0,0,190,3,0,0,187,3,0,0,187,3,0,0,
    187,3,0,0,187,3,0,0,187,3,0,0,187,3,0,0,187,3,0,0,187,3,0,0,187,3,0,0,187,3,0,0,
    187,3,0,0,187,3,0,0,187,3,0,0,187,3,0,0,187,3,0,0,187,3,0,0,187,3,0,0,187,3,0,0,
    187,3,0,0,187,3,0,0,187,3,0,0,187,3,0,0,187,3,0,0,187,3,0,0,187,3,0,0,187,3,0,0,
    41,4,0,0,165,3,0,0,203,0,0,0,68,3,0,0,92,2,0,0,192,3,0,0,38,4,0,0,72,0,0,0,
    116,0,0,0,161,0,0,0,49,1,0,0,73,1,0,0,125,1,0,0,165,1,0,0,247,1,0,0,41,2,0,0,
    239,2,0,0,167,3,0,0,2,0,0,0,4,0,0,0);

  begin with Image do begin
    Name := 'Gtek'; Path := Name+'.pas';
    Pool := 104; Procs := 18; Code := Procs;
    Multi := 1; Extra := 4;
    Globals := 9; SetLength(Imports,3);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 847;
    Imports[1].Target := 43;
    Imports[2].Target := 870;
  end end;

procedure Run725(var PC: Integer; const D: TDirectContext);
  procedure Routine7;
  label B72, B86, B89, B98, B102, B106, B110, B114;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      72: goto B72;
      86: goto B86;
      89: goto B89;
      98: goto B98;
      102: goto B102;
      106: goto B106;
      110: goto B110;
      114: goto B114;
    else D.Trap('invalid continuation') end;
  B72:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 1;
    D.ResultWord(0);
    PC := 86;
    D.Invoke(D.Target(2),5);
    Exit;
  B86:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Argument();
    v3 := LongInt(Int64(v2) + (v1));
    D.Words[D.Check(D.Frame^+4)] := v3;
    begin D.Step(89); goto B89 end;
  B89:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(D.Frame^+6);
    v3 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 98;
    D.Invoke(D.Target(1),2);
    Exit;
  B98:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(106); goto B106 end else begin D.Step(102); goto B102 end;
  B102:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  B106:
    D.ResultWord(0);
    PC := 110;
    D.Invoke(D.Target(2),5);
    Exit;
  B110:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Argument();
    v3 := Ord(v2 >= v1);
    if v3=0 then begin D.Step(89); goto B89 end else begin D.Step(114); goto B114 end;
  B114:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B116, B130, B139, B143, B144, B150, B159;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      116: goto B116;
      130: goto B130;
      139: goto B139;
      143: goto B143;
      144: goto B144;
      150: goto B150;
      159: goto B159;
    else D.Trap('invalid continuation') end;
  B116:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 1;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Bytes[D.ByteIndex(v3,0)] := Byte(v4);
    begin D.Step(130); goto B130 end;
  B130:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(D.Frame^+6);
    v3 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 139;
    D.Invoke(D.Target(1),3);
    Exit;
  B139:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(144); goto B144 end else begin D.Step(143); goto B143 end;
  B143:
    D.ReturnFrame();
    Exit;
  B144:
    D.Words[D.Check(D.Frame^+8)] := 0;
    D.Words[D.Check(D.Frame^+9)] := 4000;
    begin D.Step(150); goto B150 end;
  B150:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(150); goto B150 end else begin D.Step(159); goto B159 end;
  B159:
    begin D.Step(130); goto B130 end;
  end;
  procedure Routine9;
  label B161, B167, B170, B176, B184, B186, B191, B199, B201;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      161: goto B161;
      167: goto B167;
      170: goto B170;
      176: goto B176;
      184: goto B184;
      186: goto B186;
      191: goto B191;
      199: goto B199;
      201: goto B201;
    else D.Trap('invalid continuation') end;
  B161:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    PC := 167;
    D.Enter(8,D.Frame^);
    Exit;
  B167:
    D.ResultWord(50);
    PC := 170;
    D.Enter(7,D.Frame^);
    Exit;
  B170:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(186); goto B186 end else begin D.Step(176); goto B176 end;
  B176:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v1);
    v2 := D.Pool()+2;
    D.ResultWord(v2);
    D.ResultWord(28);
    PC := 184;
    D.IndirectCall();
    Exit;
  B184:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B186:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(201); goto B201 end else begin D.Step(191); goto B191 end;
  B191:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v1);
    v2 := D.Pool()+10;
    D.ResultWord(v2);
    D.ResultWord(32);
    PC := 199;
    D.IndirectCall();
    Exit;
  B199:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B201:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B203, B210, B212, B218, B222, B224, B225, B227, B229, B233, B240, B241, B246, B249, B251, B263, B269, B273, B278, B286, B287, B293;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      203: goto B203;
      210: goto B210;
      212: goto B212;
      218: goto B218;
      222: goto B222;
      224: goto B224;
      225: goto B225;
      227: goto B227;
      229: goto B229;
      233: goto B233;
      240: goto B240;
      241: goto B241;
      246: goto B246;
      249: goto B249;
      251: goto B251;
      263: goto B263;
      269: goto B269;
      273: goto B273;
      278: goto B278;
      286: goto B286;
      287: goto B287;
      293: goto B293;
    else D.Trap('invalid continuation') end;
  B203:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(20);
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(210); goto B210 end;
  B210:
    D.ResultWord(10);
    PC := 212;
    D.Enter(7,D.Frame^);
    Exit;
  B212:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(210); goto B210 end else begin D.Step(218); goto B218 end;
  B218:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(86);
    D.ResultWord(v1);
    PC := 222;
    D.Enter(9,D.Frame^);
    Exit;
  B222:
    v1 := D.Argument();
    if v1=0 then begin D.Step(225); goto B225 end else begin D.Step(224); goto B224 end;
  B224:
    D.ReturnFrame();
    Exit;
  B225:
    D.ResultWord(13);
    PC := 227;
    D.Enter(8,D.Frame^);
    Exit;
  B227:
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(229); goto B229 end;
  B229:
    D.ResultWord(3000);
    PC := 233;
    D.Enter(7,D.Frame^);
    Exit;
  B233:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := Ord(v1 = 62);
    if v2=0 then begin D.Step(241); goto B241 end else begin D.Step(240); goto B240 end;
  B240:
    D.ReturnFrame();
    Exit;
  B241:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 13);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(249); goto B249 end end else begin D.Step(246); goto B246 end;
  B246:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 10);
    D.ResultWord(v2);
    begin D.Step(249); goto B249 end;
  B249:
    v1 := D.Argument();
    if v1=0 then begin D.Step(273); goto B273 end else begin D.Step(251); goto B251 end;
  B251:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>79) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v3 > 0);
    if v4=0 then begin D.Step(229); goto B229 end else begin D.Step(263); goto B263 end;
  B263:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ResultWord(79);
    PC := 269;
    D.IndirectCall();
    Exit;
  B269:
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(229); goto B229 end;
  B273:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(287); goto B287 end else begin D.Step(278); goto B278 end;
  B278:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v1);
    v2 := D.Pool()+19;
    D.ResultWord(v2);
    D.ResultWord(28);
    PC := 286;
    D.IndirectCall();
    Exit;
  B286:
    D.ReturnFrame();
    Exit;
  B287:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 < 79);
    if v2=0 then begin D.Step(229); goto B229 end else begin D.Step(293); goto B293 end;
  B293:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>79) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v3);
    v4 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v4)],1);
    begin D.Step(229); goto B229 end;
  end;
  procedure Routine10;
  label B305, B317, B321, B328;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      305: goto B305;
      317: goto B317;
      321: goto B321;
      328: goto B328;
    else D.Trap('invalid continuation') end;
  B305:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := v2 and (15);
    D.Words[D.Check(D.Frame^+4)] := v3;
    v4 := Ord(v3 > 9);
    if v4=0 then begin D.Step(321); goto B321 end else begin D.Step(317); goto B317 end;
  B317:
    v1 := D.Check(D.Frame^+4);
    Inc(D.Words[D.Check(v1)],7);
    begin D.Step(321); goto B321 end;
  B321:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Check(Int64(v1)+48);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 328;
    D.Enter(9,D.Frame^);
    Exit;
  B328:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B329, B334, B336, B338, B340, B352, B355, B357, B362, B366, B368, B370, B379;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      329: goto B329;
      334: goto B334;
      336: goto B336;
      338: goto B338;
      340: goto B340;
      352: goto B352;
      355: goto B355;
      357: goto B357;
      362: goto B362;
      366: goto B366;
      368: goto B368;
      370: goto B370;
      379: goto B379;
    else D.Trap('invalid continuation') end;
  B329:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.ResultWord(0);
    PC := 334;
    D.Enter(10,D.Frame^);
    Exit;
  B334:
    v1 := D.Argument();
    if v1=0 then begin D.Step(338); goto B338 end else begin D.Step(336); goto B336 end;
  B336:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B338:
    D.Words[D.Check(D.Frame^+5)] := 0;
    begin D.Step(340); goto B340 end;
  B340:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(RolDWord(Cardinal(v2),4 and 31));
    D.Words[D.Check(D.Frame^+4)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := Ord(v4 = 9);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(355); goto B355 end end else begin D.Step(352); goto B352 end;
  B352:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := v1 and (15);
    D.ResultWord(v2);
    begin D.Step(355); goto B355 end;
  B355:
    v1 := D.Argument();
    if v1=0 then begin D.Step(340); goto B340 end else begin D.Step(357); goto B357 end;
  B357:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 < 9);
    if v2=0 then begin D.Step(379); goto B379 end else begin D.Step(362); goto B362 end;
  B362:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := v1 and (15);
    D.ResultWord(v2);
    PC := 366;
    D.Enter(10,D.Frame^);
    Exit;
  B366:
    v1 := D.Argument();
    if v1=0 then begin D.Step(370); goto B370 end else begin D.Step(368); goto B368 end;
  B368:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B370:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(RolDWord(Cardinal(v2),4 and 31));
    D.Words[D.Check(D.Frame^+4)] := v3;
    begin D.Step(357); goto B357 end;
  B379:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B381, B395, B399, B403, B412, B416, B420;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      381: goto B381;
      395: goto B395;
      399: goto B399;
      403: goto B403;
      412: goto B412;
      416: goto B416;
      420: goto B420;
    else D.Trap('invalid continuation') end;
  B381:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := SarLongInt(v2,4 and 31);
    v4 := v3 and (15);
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := Ord(v4 > 9);
    if v5=0 then begin D.Step(399); goto B399 end else begin D.Step(395); goto B395 end;
  B395:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],7);
    begin D.Step(399); goto B399 end;
  B399:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(Int64(v1)+48);
    D.ResultWord(v2);
    PC := 403;
    D.Enter(8,D.Frame^);
    Exit;
  B403:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := v1 and (15);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := Ord(v2 > 9);
    if v3=0 then begin D.Step(416); goto B416 end else begin D.Step(412); goto B412 end;
  B412:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],7);
    begin D.Step(416); goto B416 end;
  B416:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(Int64(v1)+48);
    D.ResultWord(v2);
    PC := 420;
    D.Enter(8,D.Frame^);
    Exit;
  B420:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B421, B430, B433, B439, B444, B447, B450, B456, B468, B481, B486, B487, B490, B496, B500, B502;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      421: goto B421;
      430: goto B430;
      433: goto B433;
      439: goto B439;
      444: goto B444;
      447: goto B447;
      450: goto B450;
      456: goto B456;
      468: goto B468;
      481: goto B481;
      486: goto B486;
      487: goto B487;
      490: goto B490;
      496: goto B496;
      500: goto B500;
      502: goto B502;
    else D.Trap('invalid continuation') end;
  B421:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(20);
    D.Words[D.Check(D.Frame^+6)] := v2;
    D.Words[D.Check(D.Frame^+5)] := 0;
    begin D.Step(430); goto B430 end;
  B430:
    D.ResultWord(25);
    PC := 433;
    D.Enter(7,D.Frame^);
    Exit;
  B433:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := Ord(v1 = 1);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(447); goto B447 end end else begin D.Step(439); goto B439 end;
  B439:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 13);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(447); goto B447 end end else begin D.Step(444); goto B444 end;
  B444:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 10);
    D.ResultWord(v2);
    begin D.Step(447); goto B447 end;
  B447:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(468); goto B468 end else begin D.Step(450); goto B450 end;
  B450:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 < 79);
    if v2=0 then begin D.Step(430); goto B430 end else begin D.Step(456); goto B456 end;
  B456:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>79) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v3);
    v4 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v4)],1);
    begin D.Step(430); goto B430 end;
  B468:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>79) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v4);
    D.ResultWord(79);
    PC := 481;
    D.IndirectCall();
    Exit;
  B481:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(487); goto B487 end else begin D.Step(486); goto B486 end;
  B486:
    D.ReturnFrame();
    Exit;
  B487:
    D.ResultWord(25);
    PC := 490;
    D.Enter(7,D.Frame^);
    Exit;
  B490:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := Ord(v1 = 1);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(500); goto B500 end end else begin D.Step(496); goto B496 end;
  B496:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 62);
    D.ResultWord(v2);
    begin D.Step(500); goto B500 end;
  B500:
    v1 := D.Argument();
    if v1=0 then begin D.Step(487); goto B487 end else begin D.Step(502); goto B502 end;
  B502:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B503, B510, B517, B519, B521, B526, B534, B536, B541, B549, B551;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      503: goto B503;
      510: goto B510;
      517: goto B517;
      519: goto B519;
      521: goto B521;
      526: goto B526;
      534: goto B534;
      536: goto B536;
      541: goto B541;
      549: goto B549;
      551: goto B551;
    else D.Trap('invalid continuation') end;
  B503:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.ResultWord(50);
    PC := 510;
    D.Enter(7,D.Frame^);
    Exit;
  B510:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := Ord(v1 = 42);
    if v2=0 then begin D.Step(521); goto B521 end else begin D.Step(517); goto B517 end;
  B517:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 519;
    D.Enter(13,D.Frame^);
    Exit;
  B519:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B521:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(536); goto B536 end else begin D.Step(526); goto B526 end;
  B526:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v1);
    v2 := D.Pool()+27;
    D.ResultWord(v2);
    D.ResultWord(28);
    PC := 534;
    D.IndirectCall();
    Exit;
  B534:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B536:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(551); goto B551 end else begin D.Step(541); goto B541 end;
  B541:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v1);
    v2 := D.Pool()+35;
    D.ResultWord(v2);
    D.ResultWord(32);
    PC := 549;
    D.IndirectCall();
    Exit;
  B549:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B551:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B553, B568, B572, B579, B581, B583, B592, B596, B603;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      553: goto B553;
      568: goto B568;
      572: goto B572;
      579: goto B579;
      581: goto B581;
      583: goto B583;
      592: goto B592;
      596: goto B596;
      603: goto B603;
    else D.Trap('invalid continuation') end;
  B553:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := SarLongInt(v3,4 and 31);
    v5 := v4 and (15);
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := Ord(v5 > 9);
    if v6=0 then begin D.Step(572); goto B572 end else begin D.Step(568); goto B568 end;
  B568:
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],7);
    begin D.Step(572); goto B572 end;
  B572:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Check(Int64(v1)+48);
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 579;
    D.Enter(14,D.Frame^);
    Exit;
  B579:
    v1 := D.Argument();
    if v1=0 then begin D.Step(583); goto B583 end else begin D.Step(581); goto B581 end;
  B581:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B583:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := v1 and (15);
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := Ord(v2 > 9);
    if v3=0 then begin D.Step(596); goto B596 end else begin D.Step(592); goto B592 end;
  B592:
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],7);
    begin D.Step(596); goto B596 end;
  B596:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Check(Int64(v1)+48);
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 603;
    D.Enter(14,D.Frame^);
    Exit;
  B603:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B604, B609, B611, B617, B621, B623, B625, B627, B631, B633, B634, B643, B648, B652, B653, B658, B664, B665, B670, B676, B678, B680, B681, B686, B690, B692, B694, B695, B704, B707, B713, B718, B724, B726, B728, B732, B734, B735, B738, B744, B748, B750;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      604: goto B604;
      609: goto B609;
      611: goto B611;
      617: goto B617;
      621: goto B621;
      623: goto B623;
      625: goto B625;
      627: goto B627;
      631: goto B631;
      633: goto B633;
      634: goto B634;
      643: goto B643;
      648: goto B648;
      652: goto B652;
      653: goto B653;
      658: goto B658;
      664: goto B664;
      665: goto B665;
      670: goto B670;
      676: goto B676;
      678: goto B678;
      680: goto B680;
      681: goto B681;
      686: goto B686;
      690: goto B690;
      692: goto B692;
      694: goto B694;
      695: goto B695;
      704: goto B704;
      707: goto B707;
      713: goto B713;
      718: goto B718;
      724: goto B724;
      726: goto B726;
      728: goto B728;
      732: goto B732;
      734: goto B734;
      735: goto B735;
      738: goto B738;
      744: goto B744;
      748: goto B748;
      750: goto B750;
    else D.Trap('invalid continuation') end;
  B604:
    D.SaveValues();
    D.Reserve(2);
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(4)] := v1;
    begin D.Step(609); goto B609 end;
  B609:
    D.ResultWord(10);
    PC := 611;
    D.Enter(7,D.Frame^);
    Exit;
  B611:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(609); goto B609 end else begin D.Step(617); goto B617 end;
  B617:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(80);
    D.ResultWord(v1);
    PC := 621;
    D.Enter(9,D.Frame^);
    Exit;
  B621:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(631); goto B631 end end else begin D.Step(623); goto B623 end;
  B623:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 625;
    D.Enter(11,D.Frame^);
    Exit;
  B625:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(631); goto B631 end end else begin D.Step(627); goto B627 end;
  B627:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(45);
    D.ResultWord(v1);
    PC := 631;
    D.Enter(9,D.Frame^);
    Exit;
  B631:
    v1 := D.Argument();
    if v1=0 then begin D.Step(634); goto B634 end else begin D.Step(633); goto B633 end;
  B633:
    D.ReturnFrame();
    Exit;
  B634:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(704); goto B704 end else begin D.Step(643); goto B643 end;
  B643:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(653); goto B653 end else begin D.Step(648); goto B648 end;
  B648:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    PC := 652;
    D.IndirectCall();
    Exit;
  B652:
    PC := 653;
    D.Enter(12,D.Frame^);
    Exit;
  B653:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(665); goto B665 end else begin D.Step(658); goto B658 end;
  B658:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v3);
    PC := 664;
    D.IndirectCall();
    Exit;
  B664:
    PC := 665;
    D.Enter(12,D.Frame^);
    Exit;
  B665:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(681); goto B681 end else begin D.Step(670); goto B670 end;
  B670:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := LongInt(Int64(v2) - (1));
    D.ResultWord(v3);
    PC := 676;
    D.IndirectCall();
    Exit;
  B676:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 678;
    D.Enter(15,D.Frame^);
    Exit;
  B678:
    v1 := D.Argument();
    if v1=0 then begin D.Step(681); goto B681 end else begin D.Step(680); goto B680 end;
  B680:
    D.ReturnFrame();
    Exit;
  B681:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(695); goto B695 end else begin D.Step(686); goto B686 end;
  B686:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    PC := 690;
    D.IndirectCall();
    Exit;
  B690:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 692;
    D.Enter(15,D.Frame^);
    Exit;
  B692:
    v1 := D.Argument();
    if v1=0 then begin D.Step(695); goto B695 end else begin D.Step(694); goto B694 end;
  B694:
    D.ReturnFrame();
    Exit;
  B695:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(643); goto B643 end else begin D.Step(704); goto B704 end;
  B704:
    D.ResultWord(50);
    PC := 707;
    D.Enter(7,D.Frame^);
    Exit;
  B707:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := Ord(v1 <> 10);
    if v2=0 then begin D.Step(704); goto B704 end else begin D.Step(713); goto B713 end;
  B713:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 <> 13);
    if v2=0 then begin D.Step(704); goto B704 end else begin D.Step(718); goto B718 end;
  B718:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 = 42);
    if v2=0 then begin D.Step(728); goto B728 end else begin D.Step(724); goto B724 end;
  B724:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 726;
    D.Enter(13,D.Frame^);
    Exit;
  B726:
    begin D.Step(735); goto B735 end;
  B728:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(36);
    D.ResultWord(v1);
    PC := 732;
    D.Enter(9,D.Frame^);
    Exit;
  B732:
    v1 := D.Argument();
    if v1=0 then begin D.Step(735); goto B735 end else begin D.Step(734); goto B734 end;
  B734:
    D.ReturnFrame();
    Exit;
  B735:
    D.ResultWord(50);
    PC := 738;
    D.Enter(7,D.Frame^);
    Exit;
  B738:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := Ord(v1 = 1);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(748); goto B748 end end else begin D.Step(744); goto B744 end;
  B744:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 = 62);
    D.ResultWord(v2);
    begin D.Step(748); goto B748 end;
  B748:
    v1 := D.Argument();
    if v1=0 then begin D.Step(735); goto B735 end else begin D.Step(750); goto B750 end;
  B750:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B751, B758, B765, B771, B779, B785, B791, B801, B806, B814, B816, B822, B824, B826, B834;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      751: goto B751;
      758: goto B758;
      765: goto B765;
      771: goto B771;
      779: goto B779;
      785: goto B785;
      791: goto B791;
      801: goto B801;
      806: goto B806;
      814: goto B814;
      816: goto B816;
      822: goto B822;
      824: goto B824;
      826: goto B826;
      834: goto B834;
    else D.Trap('invalid continuation') end;
  B751:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.ResultWord(25);
    PC := 758;
    D.Enter(7,D.Frame^);
    Exit;
  B758:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := Ord(v1 >= 48);
    if v2=0 then begin D.Step(779); goto B779 end else begin D.Step(765); goto B765 end;
  B765:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <= 57);
    if v2=0 then begin D.Step(779); goto B779 end else begin D.Step(771); goto B771 end;
  B771:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v2) - (48));
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B779:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 >= 65);
    if v2=0 then begin D.Step(801); goto B801 end else begin D.Step(785); goto B785 end;
  B785:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <= 70);
    if v2=0 then begin D.Step(801); goto B801 end else begin D.Step(791); goto B791 end;
  B791:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v2) - (65));
    v4 := LongInt(Int64(v3) + (10));
    D.Words[D.Check(Int64(v1)+0)] := v4;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B801:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(816); goto B816 end else begin D.Step(806); goto B806 end;
  B806:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v1);
    v2 := D.Pool()+44;
    D.ResultWord(v2);
    D.ResultWord(28);
    PC := 814;
    D.IndirectCall();
    Exit;
  B814:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B816:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 42);
    if v2=0 then begin D.Step(826); goto B826 end else begin D.Step(822); goto B822 end;
  B822:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 824;
    D.Enter(13,D.Frame^);
    Exit;
  B824:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B826:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v1);
    v2 := D.Pool()+52;
    D.ResultWord(v2);
    D.ResultWord(32);
    PC := 834;
    D.IndirectCall();
    Exit;
  B834:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B836, B839, B841, B847, B851, B853, B855, B857, B858, B862, B864, B866, B868, B869, B872, B874, B875, B884, B889, B891, B896, B898, B899, B908, B917, B920, B926, B930, B932;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      836: goto B836;
      839: goto B839;
      841: goto B841;
      847: goto B847;
      851: goto B851;
      853: goto B853;
      855: goto B855;
      857: goto B857;
      858: goto B858;
      862: goto B862;
      864: goto B864;
      866: goto B866;
      868: goto B868;
      869: goto B869;
      872: goto B872;
      874: goto B874;
      875: goto B875;
      884: goto B884;
      889: goto B889;
      891: goto B891;
      896: goto B896;
      898: goto B898;
      899: goto B899;
      908: goto B908;
      917: goto B917;
      920: goto B920;
      926: goto B926;
      930: goto B930;
      932: goto B932;
    else D.Trap('invalid continuation') end;
  B836:
    D.SaveValues();
    D.Reserve(4);
    begin D.Step(839); goto B839 end;
  B839:
    D.ResultWord(10);
    PC := 841;
    D.Enter(7,D.Frame^);
    Exit;
  B841:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(839); goto B839 end else begin D.Step(847); goto B847 end;
  B847:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(82);
    D.ResultWord(v1);
    PC := 851;
    D.Enter(9,D.Frame^);
    Exit;
  B851:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(855); goto B855 end end else begin D.Step(853); goto B853 end;
  B853:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 855;
    D.Enter(11,D.Frame^);
    Exit;
  B855:
    v1 := D.Argument();
    if v1=0 then begin D.Step(858); goto B858 end else begin D.Step(857); goto B857 end;
  B857:
    D.ReturnFrame();
    Exit;
  B858:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(44);
    D.ResultWord(v1);
    PC := 862;
    D.Enter(9,D.Frame^);
    Exit;
  B862:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(866); goto B866 end end else begin D.Step(864); goto B864 end;
  B864:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 866;
    D.Enter(11,D.Frame^);
    Exit;
  B866:
    v1 := D.Argument();
    if v1=0 then begin D.Step(869); goto B869 end else begin D.Step(868); goto B868 end;
  B868:
    D.ReturnFrame();
    Exit;
  B869:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(13);
    D.ResultWord(v1);
    PC := 872;
    D.Enter(9,D.Frame^);
    Exit;
  B872:
    v1 := D.Argument();
    if v1=0 then begin D.Step(875); goto B875 end else begin D.Step(874); goto B874 end;
  B874:
    D.ReturnFrame();
    Exit;
  B875:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(917); goto B917 end else begin D.Step(884); goto B884 end;
  B884:
    v1 := D.Check(D.Frame^+9);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 889;
    D.Enter(16,D.Frame^);
    Exit;
  B889:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(896); goto B896 end end else begin D.Step(891); goto B891 end;
  B891:
    v1 := D.Check(D.Frame^+10);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 896;
    D.Enter(16,D.Frame^);
    Exit;
  B896:
    v1 := D.Argument();
    if v1=0 then begin D.Step(899); goto B899 end else begin D.Step(898); goto B898 end;
  B898:
    D.ReturnFrame();
    Exit;
  B899:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := LongInt(Cardinal(v3) shl (4 and 31));
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := LongInt(Int64(v4) + (v5));
    D.ResultWord(v2);
    D.ResultWord(v6);
    PC := 908;
    D.IndirectCall();
    Exit;
  B908:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(884); goto B884 end else begin D.Step(917); goto B917 end;
  B917:
    D.ResultWord(50);
    PC := 920;
    D.Enter(7,D.Frame^);
    Exit;
  B920:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := Ord(v1 = 1);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(930); goto B930 end end else begin D.Step(926); goto B926 end;
  B926:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 = 62);
    D.ResultWord(v2);
    begin D.Step(930); goto B930 end;
  B930:
    v1 := D.Argument();
    if v1=0 then begin D.Step(917); goto B917 end else begin D.Step(932); goto B932 end;
  B932:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B933;
  var v1: LongInt;
  begin
    case PC of
      933: goto B933;
    else D.Trap('invalid continuation') end;
  B933:
    v1 := D.Argument();
    D.Store(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B935, B952, B955, B957, B958;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      935: goto B935;
      952: goto B952;
      955: goto B955;
      957: goto B957;
      958: goto B958;
    else D.Trap('invalid continuation') end;
  B935:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+61;
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) - (48));
    v5 := Ord((v4>=0) and (v4<=42));
    D.ResultWord(v4);
    if v5=0 then begin D.Step(957); goto B957 end else begin D.Step(952); goto B952 end;
  B952:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B955:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B957:
    v1 := D.Argument();
    begin D.Step(958); goto B958 end;
  B958:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B960, B966, B968, B970, B974, B980, B983, B989, B992, B998, B1001, B1004, B1011, B1013, B1016, B1022, B1026, B1028, B1034, B1036, B1039, B1045, B1048, B1054, B1058, B1060;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      960: goto B960;
      966: goto B966;
      968: goto B968;
      970: goto B970;
      974: goto B974;
      980: goto B980;
      983: goto B983;
      989: goto B989;
      992: goto B992;
      998: goto B998;
      1001: goto B1001;
      1004: goto B1004;
      1011: goto B1011;
      1013: goto B1013;
      1016: goto B1016;
      1022: goto B1022;
      1026: goto B1026;
      1028: goto B1028;
      1034: goto B1034;
      1036: goto B1036;
      1039: goto B1039;
      1045: goto B1045;
      1048: goto B1048;
      1054: goto B1054;
      1058: goto B1058;
      1060: goto B1060;
    else D.Trap('invalid continuation') end;
  B960:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 966;
    D.Enter(17,D.Frame^);
    Exit;
  B966:
    v1 := D.Argument();
    if v1=0 then begin D.Step(970); goto B970 end else begin D.Step(968); goto B968 end;
  B968:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B970:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(980); goto B980 end else begin D.Step(974); goto B974 end;
  B974:
    D.Words[D.Global(3)] := 1;
    D.ResultWord(2);
    PC := 980;
    D.Invoke(D.Target(1),1);
    Exit;
  B980:
    D.ResultWord(25);
    PC := 983;
    D.Enter(7,D.Frame^);
    Exit;
  B983:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(992); goto B992 end else begin D.Step(989); goto B989 end;
  B989:
    D.ResultWord(32);
    PC := 992;
    D.Enter(8,D.Frame^);
    Exit;
  B992:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 62);
    if v2=0 then begin D.Step(980); goto B980 end else begin D.Step(998); goto B998 end;
  B998:
    D.ResultWord(77);
    PC := 1001;
    D.Enter(8,D.Frame^);
    Exit;
  B1001:
    D.ResultWord(25);
    PC := 1004;
    D.Enter(7,D.Frame^);
    Exit;
  B1004:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := Ord(v1 = 77);
    if v2=0 then begin D.Step(980); goto B980 end else begin D.Step(1011); goto B1011 end;
  B1011:
    D.ResultWord(13);
    PC := 1013;
    D.Enter(8,D.Frame^);
    Exit;
  B1013:
    D.ResultWord(25);
    PC := 1016;
    D.Enter(7,D.Frame^);
    Exit;
  B1016:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := Ord(v1 = 1);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1026); goto B1026 end end else begin D.Step(1022); goto B1022 end;
  B1022:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 62);
    D.ResultWord(v2);
    begin D.Step(1026); goto B1026 end;
  B1026:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1013); goto B1013 end else begin D.Step(1028); goto B1028 end;
  B1028:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 62);
    if v2=0 then begin D.Step(980); goto B980 end else begin D.Step(1034); goto B1034 end;
  B1034:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1036;
    D.Enter(8,D.Frame^);
    Exit;
  B1036:
    D.ResultWord(25);
    PC := 1039;
    D.Enter(7,D.Frame^);
    Exit;
  B1039:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(980); goto B980 end else begin D.Step(1045); goto B1045 end;
  B1045:
    D.ResultWord(50);
    PC := 1048;
    D.Enter(7,D.Frame^);
    Exit;
  B1048:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := Ord(v1 = 1);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1058); goto B1058 end end else begin D.Step(1054); goto B1054 end;
  B1054:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 62);
    D.ResultWord(v2);
    begin D.Step(1058); goto B1058 end;
  B1058:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1045); goto B1045 end else begin D.Step(1060); goto B1060 end;
  B1060:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B1062;
  begin
    case PC of
      1062: goto B1062;
    else D.Trap('invalid continuation') end;
  B1062:
    D.Words[D.Global(3)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B1065;
  begin
    case PC of
      1065: goto B1065;
    else D.Trap('invalid continuation') end;
  B1065:
    D.Words[D.Global(3)] := 0;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    72..114: Routine7;
    116..159: Routine8;
    161..201: Routine9;
    203..293: Routine2;
    305..328: Routine10;
    329..379: Routine11;
    381..420: Routine12;
    421..502: Routine13;
    503..551: Routine14;
    553..603: Routine15;
    604..750: Routine4;
    751..834: Routine16;
    836..932: Routine3;
    933..933: Routine1;
    935..958: Routine17;
    960..1060: Routine5;
    1062..1062: Routine6;
    1065..1065: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

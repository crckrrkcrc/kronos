unit ExAot386_tl;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from ped/tl.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init386(var Image: TCodeModule);
procedure Run386(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init386(var Image: TCodeModule);
  const DataBytes: array[0..603] of Byte = (
    116,108,0,0,37,50,100,58,37,50,36,100,58,37,50,36,100,32,45,45,32,37,50,100,58,37,50,36,100,58,37,50,
    36,100,32,37,51,100,32,37,115,0,0,0,116,0,0,0,118,0,0,0,32,32,32,32,116,108,32,60,109,111,100,101,
    108,32,110,97,109,101,62,32,91,116,61,60,116,111,111,108,62,93,92,110,32,32,225,215,212,207,205,193,212,201,222,197,
    211,203,193,209,32,212,210,193,211,211,201,210,207,215,203,193,32,211,215,209,218,197,202,32,215,32,205,207,196,197,204,201,
    32,208,197,222,193,212,206,207,202,32,208,204,193,212,217,46,92,110,32,32,235,204,192,222,201,58,92,110,116,61,60,116,
    111,111,108,62,32,32,215,217,194,207,210,32,201,206,211,212,210,213,205,197,206,212,193,46,92,110,0,0,45,110,32,32,
    32,32,32,32,32,32,213,196,193,204,201,212,216,32,210,197,218,213,204,216,212,193,212,217,32,208,210,197,196,201,196,213,
    221,201,200,32,217,212,197,210,193,195,201,202,46,92,110,45,99,32,32,32,32,32,32,32,32,213,196,193,204,201,212,216,
    32,210,197,218,213,204,216,212,193,212,217,32,208,210,197,196,201,196,213,221,201,200,32,217,212,197,210,193,195,201,202,32,
    201,32,203,207,206,222,201,212,216,46,92,110,45,103,32,32,32,32,32,32,32,32,207,211,213,221,197,211,212,215,201,212,
    216,32,211,199,204,193,214,201,215,193,206,201,197,46,92,110,0,0,0,0,244,210,193,211,211,201,210,207,215,203,193,32,
    194,213,196,197,212,32,215,197,211,212,201,211,216,32,201,206,211,212,210,213,205,197,206,212,207,205,32,35,37,100,58,92,
    110,92,110,32,32,32,219,201,210,201,206,193,32,212,210,193,211,211,217,32,32,32,32,32,32,32,32,32,32,32,32,32,
    32,32,58,32,37,53,100,109,107,109,92,110,32,32,32,196,201,193,205,197,212,210,32,208,197,210,197,200,207,196,206,217,
    200,32,207,212,215,197,210,211,212,201,202,58,32,37,53,100,109,107,109,92,110,32,32,32,206,207,205,197,210,32,211,215,
    197,210,204,193,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,58,32,37,53,100,92,110,92,110,0,0,0,
    247,217,32,211,207,199,204,193,211,206,217,32,211,32,215,217,194,207,210,207,205,32,201,206,211,212,210,213,205,197,206,212,
    193,63,0,0,121,92,110,0,37,115,92,110,0,0,0,0,233,1,0,0,28,0,0,0,79,0,0,0,23,1,0,0,
    59,1,0,0,96,1,0,0,116,1,0,0,3,0,0,0,21,0,0,0,2,0,0,0,11,0,0,0);

  begin with Image do begin
    Name := 'tl'; Path := Name+'.pas';
    Pool := 140; Procs := 7; Code := Procs;
    Multi := 2; Extra := 32;
    Globals := 35; SetLength(Imports,22);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 391;
    Imports[1].Target := 392;
    Imports[2].Target := 7;
    Imports[3].Target := 395;
    Imports[4].Target := 376;
    Imports[5].Target := 370;
    Imports[6].Target := 43;
    Imports[7].Target := 389;
    Imports[8].Target := 393;
    Imports[9].Target := 373;
    Imports[10].Target := 371;
    Imports[11].Target := 383;
    Imports[12].Target := 384;
    Imports[13].Target := 375;
    Imports[14].Target := 380;
    Imports[15].Target := 382;
    Imports[16].Target := 0;
    Imports[17].Target := 390;
    Imports[18].Target := 388;
    Imports[19].Target := 387;
    Imports[20].Target := 45;
    Imports[21].Target := 55;
  end end;

procedure Run386(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B28, B37, B38, B44, B48, B50, B54, B59, B60, B68, B75;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      28: goto B28;
      37: goto B37;
      38: goto B38;
      44: goto B44;
      48: goto B48;
      50: goto B50;
      54: goto B54;
      59: goto B59;
      60: goto B60;
      68: goto B68;
      75: goto B75;
    else D.Trap('invalid continuation') end;
  B28:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Bytes[D.ByteIndex(v3,0)];
    if v4=0 then begin D.Step(38); goto B38 end else begin D.Step(37); goto B37 end;
  B37:
    D.ReturnFrame();
    Exit;
  B38:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord((Cardinal(2)<32) and Odd(Cardinal(v2) shr (2 and 31)));
    if v3<>0 then begin D.ResultWord(1); begin D.Step(48); goto B48 end end else begin D.Step(44); goto B44 end;
  B44:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord((Cardinal(0)<32) and Odd(Cardinal(v2) shr (0 and 31)));
    D.ResultWord(v3);
    begin D.Step(48); goto B48 end;
  B48:
    v1 := D.Argument();
    if v1=0 then begin D.Step(54); goto B54 end else begin D.Step(50); goto B50 end;
  B50:
    D.Words[D.Check(D.Frame^+6)] := 1;
    begin D.Step(60); goto B60 end;
  B54:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 59;
    D.Invoke(D.Target(10),12);
    Exit;
  B59:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin D.Step(60); goto B60 end;
  B60:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v3 > 1);
    if v4=0 then begin D.Step(75); goto B75 end else begin D.Step(68); goto B68 end;
  B68:
    v1 := D.ExternalAddress(D.Target(12),2);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v2) - (1));
    Inc(D.Words[D.Check(v1)],v3);
    begin D.Step(75); goto B75 end;
  B75:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+8)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B79, B95, B96, B98, B99, B105, B106, B110, B191, B202, B206, B210, B215, B218, B222, B224, B228, B230, B234, B238, B242, B243, B253, B256, B258, B261, B270, B273;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25: LongInt;
  begin
    case PC of
      79: goto B79;
      95: goto B95;
      96: goto B96;
      98: goto B98;
      99: goto B99;
      105: goto B105;
      106: goto B106;
      110: goto B110;
      191: goto B191;
      202: goto B202;
      206: goto B206;
      210: goto B210;
      215: goto B215;
      218: goto B218;
      222: goto B222;
      224: goto B224;
      228: goto B228;
      230: goto B230;
      234: goto B234;
      238: goto B238;
      242: goto B242;
      243: goto B243;
      253: goto B253;
      256: goto B256;
      258: goto B258;
      261: goto B261;
      270: goto B270;
      273: goto B273;
    else D.Trap('invalid continuation') end;
  B79:
    D.Reserve(11);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(20);
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Reserve(11);
    D.Words[D.Check(D.Frame^+9)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Bytes[D.ByteIndex(v5,0)];
    if v6<>0 then begin D.ResultWord(1); begin D.Step(96); goto B96 end end else begin D.Step(95); goto B95 end;
  B95:
    v1 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    begin D.Step(96); goto B96 end;
  B96:
    v1 := D.Argument();
    if v1=0 then begin D.Step(99); goto B99 end else begin D.Step(98); goto B98 end;
  B98:
    D.ReturnFrame();
    Exit;
  B99:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := Ord(v2 <= 1);
    if v3=0 then begin D.Step(106); goto B106 end else begin D.Step(105); goto B105 end;
  B105:
    D.ReturnFrame();
    Exit;
  B106:
    D.ResultWord(3);
    PC := 110;
    D.Invoke(D.Target(16),5);
    Exit;
  B110:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Global(6)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+14)] := v3;
    v4 := D.Words[D.Global(8)];
    D.Store(v4);
    v5 := D.Pool()+1;
    D.ResultWord(0);
    D.ResultWord(v5);
    D.ResultWord(37);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+14)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := KronosDivide(v7,3600,kdDiv);
    v9 := KronosDivide(v8,24,kdMod);
    D.Words[D.Check(Int64(v6)+0)] := v9;
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := KronosDivide(v10,60,kdDiv);
    v12 := KronosDivide(v11,60,kdMod);
    D.Words[D.Check(Int64(v6)+1)] := v12;
    v13 := D.Words[D.Check(D.Frame^+6)];
    v14 := KronosDivide(v13,60,kdMod);
    D.Words[D.Check(Int64(v6)+2)] := v14;
    v15 := D.Words[D.Check(D.Frame^+7)];
    v16 := KronosDivide(v15,3600,kdDiv);
    v17 := KronosDivide(v16,24,kdMod);
    D.Words[D.Check(Int64(v6)+3)] := v17;
    v18 := D.Words[D.Check(D.Frame^+7)];
    v19 := KronosDivide(v18,60,kdDiv);
    v20 := KronosDivide(v19,60,kdMod);
    D.Words[D.Check(Int64(v6)+4)] := v20;
    v21 := D.Words[D.Check(D.Frame^+7)];
    v22 := KronosDivide(v21,60,kdMod);
    D.Words[D.Check(Int64(v6)+5)] := v22;
    v23 := D.ExternalWord(D.Target(12),2);
    D.Words[D.Check(Int64(v6)+6)] := v23;
    v24 := D.Words[D.Check(D.Frame^+5)];
    v25 := LongInt(Int64(v24) + (11));
    D.Words[D.Check(Int64(v6)+7)] := v25;
    D.RestoreValues(v6);
    D.ResultWord(7);
    PC := 191;
    D.Invoke(D.Target(7),7);
    Exit;
  B191:
    D.Release(9);
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := Ord(v3 >= 1800);
    if v4=0 then begin D.Step(243); goto B243 end else begin D.Step(202); goto B202 end;
  B202:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 206;
    D.Invoke(D.Target(5),1);
    Exit;
  B206:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+10)] := v1;
    if v1=0 then begin D.Step(230); goto B230 end else begin D.Step(210); goto B210 end;
  B210:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 = 3);
    if v2=0 then begin D.Step(224); goto B224 end else begin D.Step(215); goto B215 end;
  B215:
    PC := 218;
    D.Invoke(D.Target(13),10);
    Exit;
  B218:
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    PC := 222;
    D.Invoke(D.Target(4),3);
    Exit;
  B222:
    begin D.Step(238); goto B238 end;
  B224:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    PC := 228;
    D.Invoke(D.Target(5),4);
    Exit;
  B228:
    begin D.Step(238); goto B238 end;
  B230:
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    PC := 234;
    D.Invoke(D.Target(4),3);
    Exit;
  B234:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 238;
    D.Invoke(D.Target(5),2);
    Exit;
  B238:
    D.ResultWord(3);
    PC := 242;
    D.Invoke(D.Target(16),5);
    Exit;
  B242:
    v1 := D.Argument();
    D.Words[D.Global(6)] := v1;
    begin D.Step(243); goto B243 end;
  B243:
    v1 := D.Words[D.Global(8)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Global(5)];
    v4 := D.Global(9);
    v5 := D.Global(10);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 253;
    D.Invoke(D.Target(12),1);
    Exit;
  B253:
    PC := 256;
    D.Invoke(D.Target(19),1);
    Exit;
  B256:
    v1 := D.Argument();
    if v1=0 then begin D.Step(261); goto B261 end else begin D.Step(258); goto B258 end;
  B258:
    D.Words[D.Global(7)] := 0;
    D.ReturnFrame();
    Exit;
  B261:
    v1 := D.Check(D.Frame^+11);
    v2 := D.Check(D.Frame^+12);
    v3 := D.Check(D.Frame^+13);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 270;
    D.Invoke(D.Target(19),2);
    Exit;
  B270:
    PC := 273;
    D.Invoke(D.Target(19),3);
    Exit;
  B273:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := Ord(v1 = 227);
    D.Words[D.Global(7)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B279, B288, B289, B294, B300, B306, B309, B312, B314;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      279: goto B279;
      288: goto B288;
      289: goto B289;
      294: goto B294;
      300: goto B300;
      306: goto B306;
      309: goto B309;
      312: goto B312;
      314: goto B314;
    else D.Trap('invalid continuation') end;
  B279:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Bytes[D.ByteIndex(v3,0)];
    if v4=0 then begin D.Step(289); goto B289 end else begin D.Step(288); goto B288 end;
  B288:
    D.ReturnFrame();
    Exit;
  B289:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 294;
    D.Invoke(D.Target(15),1);
    Exit;
  B294:
    v1 := D.ExternalWord(D.Target(15),10);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(314); goto B314 end else begin D.Step(300); goto B300 end;
  B300:
    v1 := D.ExternalWord(D.Target(15),9);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(309); goto B309 end else begin D.Step(306); goto B306 end;
  B306:
    PC := 309;
    D.Invoke(D.Target(15),4);
    Exit;
  B309:
    PC := 312;
    D.Invoke(D.Target(15),2);
    Exit;
  B312:
    begin D.Step(294); goto B294 end;
  B314:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B315, B324, B325, B330, B336, B342, B346, B349, B351;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      315: goto B315;
      324: goto B324;
      325: goto B325;
      330: goto B330;
      336: goto B336;
      342: goto B342;
      346: goto B346;
      349: goto B349;
      351: goto B351;
    else D.Trap('invalid continuation') end;
  B315:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Bytes[D.ByteIndex(v3,0)];
    if v4=0 then begin D.Step(325); goto B325 end else begin D.Step(324); goto B324 end;
  B324:
    D.ReturnFrame();
    Exit;
  B325:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 330;
    D.Invoke(D.Target(15),1);
    Exit;
  B330:
    v1 := D.ExternalWord(D.Target(15),10);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(351); goto B351 end else begin D.Step(336); goto B336 end;
  B336:
    v1 := D.ExternalWord(D.Target(15),9);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(346); goto B346 end else begin D.Step(342); goto B342 end;
  B342:
    v1 := D.Words[D.Global(8)];
    D.ResultWord(v1);
    PC := 346;
    D.Invoke(D.Target(10),2);
    Exit;
  B346:
    PC := 349;
    D.Invoke(D.Target(15),2);
    Exit;
  B349:
    begin D.Step(330); goto B330 end;
  B351:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B352, B361, B362, B365, B368, B371;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      352: goto B352;
      361: goto B361;
      362: goto B362;
      365: goto B365;
      368: goto B368;
      371: goto B371;
    else D.Trap('invalid continuation') end;
  B352:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Bytes[D.ByteIndex(v3,0)];
    if v4=0 then begin D.Step(362); goto B362 end else begin D.Step(361); goto B361 end;
  B361:
    D.ReturnFrame();
    Exit;
  B362:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 365;
    D.Enter(4,D.Frame^);
    Exit;
  B365:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 368;
    D.Enter(1,D.Frame^);
    Exit;
  B368:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 371;
    D.Enter(2,D.Frame^);
    Exit;
  B371:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B372, B379, B386, B393, B400, B407, B414, B421, B428, B435, B442, B449, B456, B463, B470, B477, B484, B488;
  begin
    case PC of
      372: goto B372;
      379: goto B379;
      386: goto B386;
      393: goto B393;
      400: goto B400;
      407: goto B407;
      414: goto B414;
      421: goto B421;
      428: goto B428;
      435: goto B435;
      442: goto B442;
      449: goto B449;
      456: goto B456;
      463: goto B463;
      470: goto B470;
      477: goto B477;
      484: goto B484;
      488: goto B488;
    else D.Trap('invalid continuation') end;
  B372:
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 379;
    D.Invoke(D.Target(21),25);
    Exit;
  B379:
    D.ResultWord(1);
    D.ResultWord(11);
    D.ResultWord(7);
    D.ResultWord(0);
    PC := 386;
    D.Invoke(D.Target(21),25);
    Exit;
  B386:
    D.ResultWord(2);
    D.ResultWord(0);
    D.ResultWord(8);
    D.ResultWord(0);
    PC := 393;
    D.Invoke(D.Target(21),25);
    Exit;
  B393:
    D.ResultWord(3);
    D.ResultWord(8);
    D.ResultWord(8);
    D.ResultWord(8);
    PC := 400;
    D.Invoke(D.Target(21),25);
    Exit;
  B400:
    D.ResultWord(4);
    D.ResultWord(8);
    D.ResultWord(8);
    D.ResultWord(8);
    PC := 407;
    D.Invoke(D.Target(21),25);
    Exit;
  B407:
    D.ResultWord(5);
    D.ResultWord(12);
    D.ResultWord(0);
    D.ResultWord(8);
    PC := 414;
    D.Invoke(D.Target(21),25);
    Exit;
  B414:
    D.ResultWord(6);
    D.ResultWord(0);
    D.ResultWord(8);
    D.ResultWord(8);
    PC := 421;
    D.Invoke(D.Target(21),25);
    Exit;
  B421:
    D.ResultWord(7);
    D.ResultWord(12);
    D.ResultWord(12);
    D.ResultWord(0);
    PC := 428;
    D.Invoke(D.Target(21),25);
    Exit;
  B428:
    D.ResultWord(8);
    D.ResultWord(13);
    D.ResultWord(13);
    D.ResultWord(13);
    PC := 435;
    D.Invoke(D.Target(21),25);
    Exit;
  B435:
    D.ResultWord(9);
    D.ResultWord(13);
    D.ResultWord(11);
    D.ResultWord(11);
    PC := 442;
    D.Invoke(D.Target(21),25);
    Exit;
  B442:
    D.ResultWord(10);
    D.ResultWord(11);
    D.ResultWord(13);
    D.ResultWord(11);
    PC := 449;
    D.Invoke(D.Target(21),25);
    Exit;
  B449:
    D.ResultWord(11);
    D.ResultWord(13);
    D.ResultWord(13);
    D.ResultWord(13);
    PC := 456;
    D.Invoke(D.Target(21),25);
    Exit;
  B456:
    D.ResultWord(12);
    D.ResultWord(11);
    D.ResultWord(11);
    D.ResultWord(13);
    PC := 463;
    D.Invoke(D.Target(21),25);
    Exit;
  B463:
    D.ResultWord(13);
    D.ResultWord(13);
    D.ResultWord(11);
    D.ResultWord(13);
    PC := 470;
    D.Invoke(D.Target(21),25);
    Exit;
  B470:
    D.ResultWord(14);
    D.ResultWord(11);
    D.ResultWord(13);
    D.ResultWord(13);
    PC := 477;
    D.Invoke(D.Target(21),25);
    Exit;
  B477:
    D.ResultWord(15);
    D.ResultWord(13);
    D.ResultWord(13);
    D.ResultWord(13);
    PC := 484;
    D.Invoke(D.Target(21),25);
    Exit;
  B484:
    D.ResultWord(0);
    PC := 488;
    D.Invoke(D.Target(21),24);
    Exit;
  B488:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B489, B494, B497, B506, B509, B511, B521, B524, B532, B539, B550, B561, B564, B649, B662, B665, B670, B673, B683, B687, B689, B703, B708, B714, B721, B740, B749, B757, B759, B766, B768, B778, B782, B786, B794, B796, B799, B806, B808, B821, B826, B831, B841, B845, B849, B853, B860, B862, B876, B881, B894, B919, B929, B933, B936, B939, B953, B959, B962, B967, B981, B993, B1000, B1004, B1014, B1021, B1023, B1027, B1031, B1034;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31: LongInt;
  begin
    case PC of
      489: goto B489;
      494: goto B494;
      497: goto B497;
      506: goto B506;
      509: goto B509;
      511: goto B511;
      521: goto B521;
      524: goto B524;
      532: goto B532;
      539: goto B539;
      550: goto B550;
      561: goto B561;
      564: goto B564;
      649: goto B649;
      662: goto B662;
      665: goto B665;
      670: goto B670;
      673: goto B673;
      683: goto B683;
      687: goto B687;
      689: goto B689;
      703: goto B703;
      708: goto B708;
      714: goto B714;
      721: goto B721;
      740: goto B740;
      749: goto B749;
      757: goto B757;
      759: goto B759;
      766: goto B766;
      768: goto B768;
      778: goto B778;
      782: goto B782;
      786: goto B786;
      794: goto B794;
      796: goto B796;
      799: goto B799;
      806: goto B806;
      808: goto B808;
      821: goto B821;
      826: goto B826;
      831: goto B831;
      841: goto B841;
      845: goto B845;
      849: goto B849;
      853: goto B853;
      860: goto B860;
      862: goto B862;
      876: goto B876;
      881: goto B881;
      894: goto B894;
      919: goto B919;
      929: goto B929;
      933: goto B933;
      936: goto B936;
      939: goto B939;
      953: goto B953;
      959: goto B959;
      962: goto B962;
      967: goto B967;
      981: goto B981;
      993: goto B993;
      1000: goto B1000;
      1004: goto B1004;
      1014: goto B1014;
      1021: goto B1021;
      1023: goto B1023;
      1027: goto B1027;
      1031: goto B1031;
      1034: goto B1034;
    else D.Trap('invalid continuation') end;
  B489:
    D.Words[D.Global(4)] := 2147483520;
    D.Words[D.Global(8)] := 2147483520;
    PC := 494;
    D.Enter(6,D.Frame^);
    Exit;
  B494:
    PC := 497;
    D.Invoke(D.Target(9),11);
    Exit;
  B497:
    v1 := D.Pool()+11;
    v2 := D.Global(5);
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(v2);
    PC := 506;
    D.Invoke(D.Target(2),5);
    Exit;
  B506:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(511); goto B511 end else begin D.Step(509); goto B509 end;
  B509:
    D.Words[D.Global(5)] := 4;
    begin D.Step(511); goto B511 end;
  B511:
    v1 := D.Pool()+12;
    v2 := D.ExternalAddress(D.Target(12),3);
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(v2);
    PC := 521;
    D.Invoke(D.Target(2),5);
    Exit;
  B521:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(532); goto B532 end else begin D.Step(524); goto B524 end;
  B524:
    D.Words[D.ExternalAddress(D.Target(12),3)] := 1000000;
    begin D.Step(532); goto B532 end;
  B532:
    v1 := D.ExternalWord(D.Target(2),3);
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(564); goto B564 end else begin D.Step(539); goto B539 end;
  B539:
    v1 := D.Pool()+13;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(134);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 550;
    D.Invoke(D.Target(20),5);
    Exit;
  B550:
    v1 := D.Pool()+47;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(148);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 561;
    D.Invoke(D.Target(20),5);
    Exit;
  B561:
    D.Finished^ := True;
    Exit;
  B564:
    v1 := D.Words[D.Global(3)];
    v2 := D.ExternalWord(D.Target(2),2);
    v3 := D.ExternalWord(D.Target(2),3);
    if (0<0) or (0>v3) then D.Trap('range');
    v4 := LongInt(Int64(0) + (0));
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(Int64(v5)+1)];
    if (v7<0) or (v7>80) then D.Trap('range');
    v8 := LongInt(Int64(v7) + (4));
    v9 := SarLongInt(v8,2 and 31);
    D.ForwardWords(v1,v6,v9);
    v10 := D.Pool()+85;
    v11 := D.Reserve(0);
    v12 := D.Words[D.Global(5)];
    D.Store(v12);
    v13 := D.ExternalWord(D.Target(11),2);
    v14 := D.Words[D.Global(5)];
    if (v14<0) or (v14>31) then D.Trap('range');
    v15 := LongInt(Cardinal(v14) shl (3 and 31));
    v16 := LongInt(Int64(v13) + (v15));
    v17 := D.Words[D.Check(Int64(v16)+0)];
    v18 := LongInt(Int64(v17) * (625));
    v19 := KronosDivide(v18,12,kdDiv);
    D.Store(v19);
    v20 := D.ExternalWord(D.Target(11),2);
    v21 := D.Words[D.Global(5)];
    if (v21<0) or (v21>31) then D.Trap('range');
    v22 := LongInt(Cardinal(v21) shl (3 and 31));
    v23 := LongInt(Int64(v20) + (v22));
    v24 := D.Words[D.Check(Int64(v23)+1)];
    v25 := LongInt(Int64(v24) * (625));
    v26 := KronosDivide(v25,12,kdDiv);
    D.Store(v26);
    v27 := D.ExternalWord(D.Target(11),2);
    v28 := D.Words[D.Global(5)];
    if (v28<0) or (v28>31) then D.Trap('range');
    v29 := LongInt(Cardinal(v28) shl (3 and 31));
    v30 := LongInt(Int64(v27) + (v29));
    v31 := D.Words[D.Check(Int64(v30)+2)];
    D.Store(v31);
    D.ResultWord(v10);
    D.ResultWord(169);
    D.ResultWord(v11);
    D.ResultWord(3);
    PC := 649;
    D.Invoke(D.Target(20),5);
    Exit;
  B649:
    D.Release(4);
    v1 := D.Pool()+128;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(34);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 662;
    D.Invoke(D.Target(20),5);
    Exit;
  B662:
    PC := 665;
    D.Invoke(D.Target(19),5);
    Exit;
  B665:
    v1 := D.Argument();
    v2 := Ord(v1 <> 121);
    if v2=0 then begin D.Step(673); goto B673 end else begin D.Step(670); goto B670 end;
  B670:
    D.Finished^ := True;
    Exit;
  B673:
    v1 := D.Pool()+137;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 683;
    D.Invoke(D.Target(20),5);
    Exit;
  B683:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    PC := 687;
    D.Invoke(D.Target(5),1);
    Exit;
  B687:
    v1 := D.Argument();
    if v1=0 then begin D.Step(708); goto B708 end else begin D.Step(689); goto B689 end;
  B689:
    v1 := D.Pool()+138;
    v2 := D.Reserve(0);
    v3 := D.ExternalWord(D.Target(5),2);
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 703;
    D.Invoke(D.Target(20),5);
    Exit;
  B703:
    D.Release(1);
    D.Finished^ := True;
    Exit;
  B708:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(80);
    PC := 714;
    D.Invoke(D.Target(4),1);
    Exit;
  B714:
    v1 := D.Argument();
    D.Words[D.Global(4)] := v1;
    v2 := D.Global(8);
    D.ResultWord(v2);
    D.ResultWord(5);
    PC := 721;
    D.Invoke(D.Target(14),1);
    Exit;
  B721:
    v1 := D.Words[D.Global(8)];
    v2 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Global(8)];
    D.Words[D.Check(Int64(v3)+1)] := 2147483520;
    v4 := D.Words[D.Global(8)];
    D.Words[D.Check(Int64(v4)+3)] := 2147483520;
    v5 := D.Words[D.Global(8)];
    D.Words[D.Check(Int64(v5)+2)] := 2147483520;
    v6 := D.Words[D.Global(8)];
    D.Words[D.Check(Int64(v6)+4)] := 2147483520;
    v7 := D.Words[D.Global(8)];
    D.ResultWord(v7);
    PC := 740;
    D.Invoke(D.Target(8),1);
    Exit;
  B740:
    v1 := D.Words[D.Global(8)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(Int64(v2)+20)] := 0;
    D.ResultWord(3);
    PC := 749;
    D.Invoke(D.Target(16),5);
    Exit;
  B749:
    v1 := D.Argument();
    D.Words[D.Global(6)] := v1;
    D.ResultWord(45);
    D.ResultWord(110);
    PC := 757;
    D.Invoke(D.Target(2),3);
    Exit;
  B757:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(766); goto B766 end end else begin D.Step(759); goto B759 end;
  B759:
    D.ResultWord(45);
    D.ResultWord(99);
    PC := 766;
    D.Invoke(D.Target(2),3);
    Exit;
  B766:
    v1 := D.Argument();
    if v1=0 then begin D.Step(799); goto B799 end else begin D.Step(768); goto B768 end;
  B768:
    v1 := D.Words[D.Global(4)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Token(0,3);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 778;
    D.Invoke(D.Target(3),5);
    Exit;
  B778:
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    PC := 782;
    D.Invoke(D.Target(4),3);
    Exit;
  B782:
    D.ResultWord(3);
    PC := 786;
    D.Invoke(D.Target(16),5);
    Exit;
  B786:
    v1 := D.Argument();
    D.Words[D.Global(6)] := v1;
    D.ResultWord(45);
    D.ResultWord(99);
    PC := 794;
    D.Invoke(D.Target(2),3);
    Exit;
  B794:
    v1 := D.Argument();
    if v1=0 then begin D.Step(799); goto B799 end else begin D.Step(796); goto B796 end;
  B796:
    D.Finished^ := True;
    Exit;
  B799:
    D.ResultWord(45);
    D.ResultWord(103);
    PC := 806;
    D.Invoke(D.Target(2),3);
    Exit;
  B806:
    v1 := D.Argument();
    if v1=0 then begin D.Step(853); goto B853 end else begin D.Step(808); goto B808 end;
  B808:
    v1 := D.Words[D.Global(8)];
    v2 := D.Words[D.Global(4)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := SarLongInt(v3,1 and 31);
    v5 := D.Words[D.Global(4)];
    v6 := D.Words[D.Check(Int64(v5)+6)];
    v7 := SarLongInt(v6,1 and 31);
    D.ResultWord(v1);
    D.ResultWord(12);
    D.ResultWord(v4);
    D.ResultWord(v7);
    PC := 821;
    D.Invoke(D.Target(7),2);
    Exit;
  B821:
    D.ResultWord(1);
    D.ResultWord(3);
    PC := 826;
    D.Invoke(D.Target(16),7);
    Exit;
  B826:
    D.ResultWord(1);
    D.ResultWord(3);
    PC := 831;
    D.Invoke(D.Target(16),7);
    Exit;
  B831:
    v1 := D.Words[D.Global(4)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Token(18,3);
    v4 := D.Words[D.Global(8)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 841;
    D.Invoke(D.Target(3),5);
    Exit;
  B841:
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    PC := 845;
    D.Invoke(D.Target(4),3);
    Exit;
  B845:
    D.ResultWord(3);
    PC := 849;
    D.Invoke(D.Target(16),5);
    Exit;
  B849:
    v1 := D.Argument();
    D.Words[D.Global(6)] := v1;
    D.Finished^ := True;
    Exit;
  B853:
    D.ResultWord(45);
    D.ResultWord(111);
    PC := 860;
    D.Invoke(D.Target(2),3);
    Exit;
  B860:
    v1 := D.Argument();
    if v1=0 then begin D.Step(939); goto B939 end else begin D.Step(862); goto B862 end;
  B862:
    D.Words[D.ExternalAddress(D.Target(12),2)] := 0;
    v1 := D.Words[D.Global(4)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Token(0,1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 876;
    D.Invoke(D.Target(3),5);
    Exit;
  B876:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 881;
    D.Invoke(D.Target(17),9);
    Exit;
  B881:
    v1 := D.Words[D.Global(8)];
    v2 := D.Words[D.Global(4)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := SarLongInt(v3,1 and 31);
    v5 := D.Words[D.Global(4)];
    v6 := D.Words[D.Check(Int64(v5)+6)];
    v7 := SarLongInt(v6,1 and 31);
    D.ResultWord(v1);
    D.ResultWord(12);
    D.ResultWord(v4);
    D.ResultWord(v7);
    PC := 894;
    D.Invoke(D.Target(7),2);
    Exit;
  B894:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := SarLongInt(v2,1 and 31);
    D.Words[D.Global(9)] := v3;
    v4 := D.Words[D.Global(4)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := SarLongInt(v5,1 and 31);
    D.Words[D.Global(10)] := v6;
    D.Words[D.Global(7)] := 0;
    v7 := D.Words[D.Global(8)];
    v8 := D.Words[D.Global(4)];
    v9 := D.Words[D.Check(Int64(v8)+5)];
    v10 := SarLongInt(v9,1 and 31);
    v11 := D.Words[D.Global(4)];
    v12 := D.Words[D.Check(Int64(v11)+6)];
    v13 := SarLongInt(v12,1 and 31);
    D.ResultWord(v7);
    D.ResultWord(12);
    D.ResultWord(v10);
    D.ResultWord(v13);
    PC := 919;
    D.Invoke(D.Target(7),2);
    Exit;
  B919:
    v1 := D.Words[D.Global(4)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Token(0,5);
    v4 := D.Words[D.Global(8)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 929;
    D.Invoke(D.Target(3),5);
    Exit;
  B929:
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    PC := 933;
    D.Invoke(D.Target(4),3);
    Exit;
  B933:
    PC := 936;
    D.Invoke(D.Target(17),10);
    Exit;
  B936:
    D.Finished^ := True;
    Exit;
  B939:
    D.Words[D.ExternalAddress(D.Target(12),2)] := 0;
    v1 := D.Words[D.Global(4)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Token(0,1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 953;
    D.Invoke(D.Target(3),5);
    Exit;
  B953:
    v1 := D.ExternalWord(D.Target(12),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(962); goto B962 end else begin D.Step(959); goto B959 end;
  B959:
    D.Finished^ := True;
    Exit;
  B962:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 967;
    D.Invoke(D.Target(17),9);
    Exit;
  B967:
    v1 := D.Words[D.Global(8)];
    v2 := D.Words[D.Global(4)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := SarLongInt(v3,1 and 31);
    v5 := D.Words[D.Global(4)];
    v6 := D.Words[D.Check(Int64(v5)+6)];
    v7 := SarLongInt(v6,1 and 31);
    D.ResultWord(v1);
    D.ResultWord(32);
    D.ResultWord(v4);
    D.ResultWord(v7);
    PC := 981;
    D.Invoke(D.Target(7),2);
    Exit;
  B981:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := SarLongInt(v2,1 and 31);
    D.Words[D.Global(9)] := v3;
    v4 := D.Words[D.Global(4)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := SarLongInt(v5,1 and 31);
    D.Words[D.Global(10)] := v6;
    D.Words[D.Global(7)] := 0;
    begin D.Step(993); goto B993 end;
  B993:
    v1 := D.ExternalWord(D.Target(12),2);
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(1027); goto B1027 end else begin D.Step(1000); goto B1000 end;
  B1000:
    v1 := D.Words[D.Global(7)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1027); goto B1027 end else begin D.Step(1004); goto B1004 end;
  B1004:
    v1 := D.Words[D.Global(4)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Token(0,2);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 1014;
    D.Invoke(D.Target(3),5);
    Exit;
  B1014:
    D.ResultWord(45);
    D.ResultWord(112);
    PC := 1021;
    D.Invoke(D.Target(2),3);
    Exit;
  B1021:
    v1 := D.Argument();
    if v1=0 then begin D.Step(993); goto B993 end else begin D.Step(1023); goto B1023 end;
  B1023:
    D.Words[D.Global(7)] := 1;
    begin D.Step(993); goto B993 end;
  B1027:
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    PC := 1031;
    D.Invoke(D.Target(4),3);
    Exit;
  B1031:
    PC := 1034;
    D.Invoke(D.Target(17),10);
    Exit;
  B1034:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    28..75: Routine1;
    79..273: Routine2;
    279..314: Routine3;
    315..351: Routine4;
    352..371: Routine5;
    372..488: Routine6;
    489..1034: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

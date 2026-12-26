unit ExAot748_tl;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from cds/tl.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init748(var Image: TCodeModule);
procedure Run748(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init748(var Image: TCodeModule);
  const DataBytes: array[0..591] of Byte = (
    116,108,0,0,37,50,100,58,37,50,36,100,58,37,50,36,100,32,45,45,32,37,50,100,58,37,50,36,100,58,37,50,
    36,100,32,37,51,100,32,37,115,0,0,0,87,114,105,116,101,32,109,111,100,101,108,46,46,46,0,0,32,32,32,32,
    116,108,32,60,109,111,100,101,108,32,110,97,109,101,62,32,91,116,61,60,116,111,111,108,62,93,92,110,32,32,225,215,
    212,207,205,193,212,201,222,197,211,203,193,209,32,212,210,193,211,211,201,210,207,215,203,193,32,211,215,209,218,197,202,32,
    215,32,205,207,196,197,204,201,32,208,197,222,193,212,206,207,202,32,208,204,193,212,217,46,92,110,32,32,235,204,192,222,
    201,58,92,110,116,61,60,116,111,111,108,62,32,32,215,217,194,207,210,32,201,206,211,212,210,213,205,197,206,212,193,46,
    92,110,0,0,45,110,32,32,32,32,32,32,32,32,213,196,193,204,201,212,216,32,210,197,218,213,204,216,212,193,212,217,
    32,208,210,197,196,201,196,213,221,201,200,32,201,212,197,210,193,195,201,202,46,92,110,45,99,32,32,32,32,32,32,32,
    32,213,196,193,204,201,212,216,32,210,197,218,213,204,216,212,193,212,217,32,208,210,197,196,201,196,213,221,201,200,32,201,
    212,197,210,193,195,201,202,32,201,32,203,207,206,222,201,212,216,46,92,110,45,103,32,32,32,32,32,32,32,32,207,211,
    213,221,197,211,212,215,201,212,216,32,211,199,204,193,214,201,215,193,206,201,197,46,92,110,0,0,0,0,244,210,193,211,
    211,201,210,207,215,203,193,32,194,213,196,197,212,32,215,197,211,212,201,211,216,32,201,206,211,212,210,213,205,197,206,212,
    207,205,32,35,37,100,58,92,110,92,110,32,32,32,219,201,210,201,206,193,32,212,210,193,211,211,217,32,32,32,32,32,
    32,32,32,32,32,32,32,32,32,32,58,32,37,53,100,109,107,109,92,110,32,32,32,196,201,193,205,197,212,210,32,208,
    197,210,197,200,207,196,206,217,200,32,207,212,215,197,210,211,212,201,202,58,32,37,53,100,109,107,109,92,110,32,32,32,
    206,207,205,197,210,32,211,215,197,210,204,193,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,58,32,37,53,
    100,92,110,92,110,0,0,0,247,217,32,211,207,199,204,193,211,206,217,32,211,32,215,217,194,207,210,207,205,32,201,206,
    211,212,210,213,205,197,206,212,193,63,0,0,92,110,0,0,28,1,0,0,16,0,0,0,61,0,0,0,251,0,0,0,
    3,0,0,0,21,0,0,0,2,0,0,0,11,0,0,0);

  begin with Image do begin
    Name := 'tl'; Path := Name+'.pas';
    Pool := 140; Procs := 4; Code := Procs;
    Multi := 2; Extra := 32;
    Globals := 32; SetLength(Imports,20);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 564;
    Imports[1].Target := 567;
    Imports[2].Target := 550;
    Imports[3].Target := 846;
    Imports[4].Target := 863;
    Imports[5].Target := 559;
    Imports[6].Target := 854;
    Imports[7].Target := 560;
    Imports[8].Target := 555;
    Imports[9].Target := 568;
    Imports[10].Target := 569;
    Imports[11].Target := 729;
    Imports[12].Target := 851;
    Imports[13].Target := 850;
    Imports[14].Target := 558;
    Imports[15].Target := 55;
    Imports[16].Target := 556;
    Imports[17].Target := 845;
    Imports[18].Target := 847;
    Imports[19].Target := 849;
  end end;

procedure Run748(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B16, B23, B25, B26, B32, B36, B38, B42, B46, B47;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      16: goto B16;
      23: goto B23;
      25: goto B25;
      26: goto B26;
      32: goto B32;
      36: goto B36;
      38: goto B38;
      42: goto B42;
      46: goto B46;
      47: goto B47;
    else D.Trap('invalid continuation') end;
  B16:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 23;
    D.Invoke(D.Target(4),1);
    Exit;
  B23:
    v1 := D.Argument();
    if v1=0 then begin D.Step(26); goto B26 end else begin D.Step(25); goto B25 end;
  B25:
    D.ReturnFrame();
    Exit;
  B26:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord((Cardinal(2)<32) and Odd(Cardinal(v2) shr (2 and 31)));
    if v3<>0 then begin D.ResultWord(1); begin D.Step(36); goto B36 end end else begin D.Step(32); goto B32 end;
  B32:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord((Cardinal(0)<32) and Odd(Cardinal(v2) shr (0 and 31)));
    D.ResultWord(v3);
    begin D.Step(36); goto B36 end;
  B36:
    v1 := D.Argument();
    if v1=0 then begin D.Step(42); goto B42 end else begin D.Step(38); goto B38 end;
  B38:
    D.Words[D.Check(D.Frame^+5)] := 1;
    begin D.Step(47); goto B47 end;
  B42:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 46;
    D.Invoke(D.Target(10),12);
    Exit;
  B46:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    begin D.Step(47); goto B47 end;
  B47:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+7)] := v2;
    v3 := D.ExternalAddress(D.Target(12),2);
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v4) - (1));
    Inc(D.Words[D.Check(v3)],v5);
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v6)+8)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B61, B75, B77, B78, B80, B81, B87, B88, B91, B177, B186, B195, B213, B222, B225, B229, B232, B233, B243, B246;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26: LongInt;
  begin
    case PC of
      61: goto B61;
      75: goto B75;
      77: goto B77;
      78: goto B78;
      80: goto B80;
      81: goto B81;
      87: goto B87;
      88: goto B88;
      91: goto B91;
      177: goto B177;
      186: goto B186;
      195: goto B195;
      213: goto B213;
      222: goto B222;
      225: goto B225;
      229: goto B229;
      232: goto B232;
      233: goto B233;
      243: goto B243;
      246: goto B246;
    else D.Trap('invalid continuation') end;
  B61:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(20);
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Reserve(11);
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    PC := 75;
    D.Invoke(D.Target(4),1);
    Exit;
  B75:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(78); goto B78 end end else begin D.Step(77); goto B77 end;
  B77:
    v1 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    begin D.Step(78); goto B78 end;
  B78:
    v1 := D.Argument();
    if v1=0 then begin D.Step(81); goto B81 end else begin D.Step(80); goto B80 end;
  B80:
    D.ReturnFrame();
    Exit;
  B81:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(88); goto B88 end else begin D.Step(87); goto B87 end;
  B87:
    D.ReturnFrame();
    Exit;
  B88:
    PC := 91;
    D.Invoke(D.Target(16),2);
    Exit;
  B91:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Global(6)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+10)] := v3;
    v4 := D.Reserve(2);
    v5 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v4)+1)] := v5;
    D.Words[D.Check(Int64(v4)+0)] := 79;
    v6 := D.Pool()+1;
    D.ResultWord(v6);
    D.ResultWord(37);
    D.SaveValues();
    v7 := D.Words[D.Check(D.Frame^+10)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := KronosDivide(v8,3600,kdDiv);
    v10 := KronosDivide(v9,24,kdMod);
    D.Words[D.Check(Int64(v7)+0)] := v10;
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := KronosDivide(v11,60,kdDiv);
    v13 := KronosDivide(v12,60,kdMod);
    D.Words[D.Check(Int64(v7)+1)] := v13;
    v14 := D.Words[D.Check(D.Frame^+5)];
    v15 := KronosDivide(v14,60,kdMod);
    D.Words[D.Check(Int64(v7)+2)] := v15;
    v16 := D.Words[D.Check(D.Frame^+6)];
    v17 := KronosDivide(v16,3600,kdDiv);
    v18 := KronosDivide(v17,24,kdMod);
    D.Words[D.Check(Int64(v7)+3)] := v18;
    v19 := D.Words[D.Check(D.Frame^+6)];
    v20 := KronosDivide(v19,60,kdDiv);
    v21 := KronosDivide(v20,60,kdMod);
    D.Words[D.Check(Int64(v7)+4)] := v21;
    v22 := D.Words[D.Check(D.Frame^+6)];
    v23 := KronosDivide(v22,60,kdMod);
    D.Words[D.Check(Int64(v7)+5)] := v23;
    v24 := D.ExternalWord(D.Target(12),2);
    D.Words[D.Check(Int64(v7)+6)] := v24;
    v25 := D.Words[D.Check(D.Frame^+4)];
    v26 := LongInt(Int64(v25) + (11));
    D.Words[D.Check(Int64(v7)+7)] := v26;
    D.RestoreValues(v7);
    D.ResultWord(7);
    PC := 177;
    D.Invoke(D.Target(17),1);
    Exit;
  B177:
    D.Release(10);
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(0);
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 186;
    D.Invoke(D.Target(9),5);
    Exit;
  B186:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := Ord(v3 >= 1800);
    if v4=0 then begin D.Step(233); goto B233 end else begin D.Step(195); goto B195 end;
  B195:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 79;
    v3 := D.Pool()+11;
    v4 := -(1);
    D.ResultWord(v3);
    D.ResultWord(14);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 213;
    D.Invoke(D.Target(17),1);
    Exit;
  B213:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(1);
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 222;
    D.Invoke(D.Target(9),5);
    Exit;
  B222:
    PC := 225;
    D.Invoke(D.Target(13),9);
    Exit;
  B225:
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    PC := 229;
    D.Invoke(D.Target(6),4);
    Exit;
  B229:
    PC := 232;
    D.Invoke(D.Target(16),2);
    Exit;
  B232:
    v1 := D.Argument();
    D.Words[D.Global(6)] := v1;
    begin D.Step(233); goto B233 end;
  B233:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Global(5)];
    v4 := D.Global(8);
    v5 := D.Global(9);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 243;
    D.Invoke(D.Target(12),1);
    Exit;
  B243:
    PC := 246;
    D.Invoke(D.Target(2),12);
    Exit;
  B246:
    v1 := D.Argument();
    v2 := Ord(v1 = 227);
    D.Words[D.Global(7)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B251, B256, B258, B259, B263, B269, B275, B278, B281, B283;
  var v1, v2: LongInt;
  begin
    case PC of
      251: goto B251;
      256: goto B256;
      258: goto B258;
      259: goto B259;
      263: goto B263;
      269: goto B269;
      275: goto B275;
      278: goto B278;
      281: goto B281;
      283: goto B283;
    else D.Trap('invalid continuation') end;
  B251:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 256;
    D.Invoke(D.Target(4),1);
    Exit;
  B256:
    v1 := D.Argument();
    if v1=0 then begin D.Step(259); goto B259 end else begin D.Step(258); goto B258 end;
  B258:
    D.ReturnFrame();
    Exit;
  B259:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 263;
    D.Invoke(D.Target(15),2);
    Exit;
  B263:
    v1 := D.ExternalWord(D.Target(15),10);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(283); goto B283 end else begin D.Step(269); goto B269 end;
  B269:
    v1 := D.ExternalWord(D.Target(15),9);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(278); goto B278 end else begin D.Step(275); goto B275 end;
  B275:
    PC := 278;
    D.Invoke(D.Target(15),5);
    Exit;
  B278:
    PC := 281;
    D.Invoke(D.Target(15),3);
    Exit;
  B281:
    begin D.Step(263); goto B263 end;
  B283:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B284, B289, B296, B298, B300, B308, B310, B318, B324, B330, B341, B352, B355, B416, B426, B429, B432, B442, B446, B448, B451, B459, B462, B468, B472, B478, B480, B485, B487, B496, B500, B503, B509, B511, B514, B519, B521, B534, B540, B546, B555, B559, B562, B566, B579, B585, B588, B593, B608, B620, B627, B631, B640, B645, B647, B651, B655, B658, B661;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22: LongInt;
  begin
    case PC of
      284: goto B284;
      289: goto B289;
      296: goto B296;
      298: goto B298;
      300: goto B300;
      308: goto B308;
      310: goto B310;
      318: goto B318;
      324: goto B324;
      330: goto B330;
      341: goto B341;
      352: goto B352;
      355: goto B355;
      416: goto B416;
      426: goto B426;
      429: goto B429;
      432: goto B432;
      442: goto B442;
      446: goto B446;
      448: goto B448;
      451: goto B451;
      459: goto B459;
      462: goto B462;
      468: goto B468;
      472: goto B472;
      478: goto B478;
      480: goto B480;
      485: goto B485;
      487: goto B487;
      496: goto B496;
      500: goto B500;
      503: goto B503;
      509: goto B509;
      511: goto B511;
      514: goto B514;
      519: goto B519;
      521: goto B521;
      534: goto B534;
      540: goto B540;
      546: goto B546;
      555: goto B555;
      559: goto B559;
      562: goto B562;
      566: goto B566;
      579: goto B579;
      585: goto B585;
      588: goto B588;
      593: goto B593;
      608: goto B608;
      620: goto B620;
      627: goto B627;
      631: goto B631;
      640: goto B640;
      645: goto B645;
      647: goto B647;
      651: goto B651;
      655: goto B655;
      658: goto B658;
      661: goto B661;
    else D.Trap('invalid continuation') end;
  B284:
    D.Words[D.Global(4)] := 2147483520;
    PC := 289;
    D.Invoke(D.Target(3),3);
    Exit;
  B289:
    v1 := D.Global(5);
    D.ResultWord(116);
    D.ResultWord(v1);
    PC := 296;
    D.Invoke(D.Target(3),5);
    Exit;
  B296:
    v1 := D.Argument();
    if v1=0 then begin D.Step(300); goto B300 end else begin D.Step(298); goto B298 end;
  B298:
    D.Words[D.Global(5)] := 4;
    begin D.Step(300); goto B300 end;
  B300:
    v1 := D.ExternalAddress(D.Target(12),3);
    D.ResultWord(118);
    D.ResultWord(v1);
    PC := 308;
    D.Invoke(D.Target(3),5);
    Exit;
  B308:
    v1 := D.Argument();
    if v1=0 then begin D.Step(318); goto B318 end else begin D.Step(310); goto B310 end;
  B310:
    D.Words[D.ExternalAddress(D.Target(12),3)] := 1000000;
    begin D.Step(318); goto B318 end;
  B318:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(80);
    PC := 324;
    D.Invoke(D.Target(3),1);
    Exit;
  B324:
    v1 := D.Words[D.Global(3)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(355); goto B355 end else begin D.Step(330); goto B330 end;
  B330:
    v1 := D.Pool()+15;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(134);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 341;
    D.Invoke(D.Target(1),12);
    Exit;
  B341:
    v1 := D.Pool()+49;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(148);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 352;
    D.Invoke(D.Target(1),12);
    Exit;
  B352:
    D.Finished^ := True;
    Exit;
  B355:
    v1 := D.Pool()+87;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(5)];
    D.Store(v3);
    v4 := D.ExternalWord(D.Target(11),2);
    v5 := D.Words[D.Global(5)];
    if (v5<0) or (v5>31) then D.Trap('range');
    v6 := LongInt(Cardinal(v5) shl (3 and 31));
    v7 := LongInt(Int64(v4) + (v6));
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := LongInt(Int64(v8) * (625));
    v10 := KronosDivide(v9,12,kdDiv);
    D.Store(v10);
    v11 := D.ExternalWord(D.Target(11),2);
    v12 := D.Words[D.Global(5)];
    if (v12<0) or (v12>31) then D.Trap('range');
    v13 := LongInt(Cardinal(v12) shl (3 and 31));
    v14 := LongInt(Int64(v11) + (v13));
    v15 := D.Words[D.Check(Int64(v14)+1)];
    v16 := LongInt(Int64(v15) * (625));
    v17 := KronosDivide(v16,12,kdDiv);
    D.Store(v17);
    v18 := D.ExternalWord(D.Target(11),2);
    v19 := D.Words[D.Global(5)];
    if (v19<0) or (v19>31) then D.Trap('range');
    v20 := LongInt(Cardinal(v19) shl (3 and 31));
    v21 := LongInt(Int64(v18) + (v20));
    v22 := D.Words[D.Check(Int64(v21)+2)];
    D.Store(v22);
    D.ResultWord(v1);
    D.ResultWord(169);
    D.ResultWord(v2);
    D.ResultWord(3);
    PC := 416;
    D.Invoke(D.Target(1),12);
    Exit;
  B416:
    D.Release(4);
    v1 := D.Pool()+130;
    D.ResultWord(v1);
    D.ResultWord(34);
    PC := 426;
    D.Invoke(D.Target(1),10);
    Exit;
  B426:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(432); goto B432 end else begin D.Step(429); goto B429 end;
  B429:
    D.Finished^ := True;
    Exit;
  B432:
    v1 := D.Pool()+139;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 442;
    D.Invoke(D.Target(1),12);
    Exit;
  B442:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    PC := 446;
    D.Invoke(D.Target(7),1);
    Exit;
  B446:
    v1 := D.Argument();
    if v1=0 then begin D.Step(462); goto B462 end else begin D.Step(448); goto B448 end;
  B448:
    PC := 451;
    D.Invoke(D.Target(9),3);
    Exit;
  B451:
    v1 := D.ExternalWord(D.Target(7),2);
    D.ResultWord(v1);
    D.ResultWord(80);
    PC := 459;
    D.Invoke(D.Target(1),16);
    Exit;
  B459:
    D.Finished^ := True;
    Exit;
  B462:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(80);
    PC := 468;
    D.Invoke(D.Target(6),1);
    Exit;
  B468:
    v1 := D.Argument();
    D.Words[D.Global(4)] := v1;
    PC := 472;
    D.Invoke(D.Target(16),2);
    Exit;
  B472:
    v1 := D.Argument();
    D.Words[D.Global(6)] := v1;
    D.ResultWord(110);
    PC := 478;
    D.Invoke(D.Target(3),4);
    Exit;
  B478:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(485); goto B485 end end else begin D.Step(480); goto B480 end;
  B480:
    D.ResultWord(99);
    PC := 485;
    D.Invoke(D.Target(3),4);
    Exit;
  B485:
    v1 := D.Argument();
    if v1=0 then begin D.Step(514); goto B514 end else begin D.Step(487); goto B487 end;
  B487:
    v1 := D.Words[D.Global(4)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Token(0,3);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 496;
    D.Invoke(D.Target(4),9);
    Exit;
  B496:
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    PC := 500;
    D.Invoke(D.Target(6),4);
    Exit;
  B500:
    PC := 503;
    D.Invoke(D.Target(16),2);
    Exit;
  B503:
    v1 := D.Argument();
    D.Words[D.Global(6)] := v1;
    D.ResultWord(99);
    PC := 509;
    D.Invoke(D.Target(3),4);
    Exit;
  B509:
    v1 := D.Argument();
    if v1=0 then begin D.Step(514); goto B514 end else begin D.Step(511); goto B511 end;
  B511:
    D.Finished^ := True;
    Exit;
  B514:
    D.ResultWord(103);
    PC := 519;
    D.Invoke(D.Target(3),4);
    Exit;
  B519:
    v1 := D.Argument();
    if v1=0 then begin D.Step(566); goto B566 end else begin D.Step(521); goto B521 end;
  B521:
    v1 := D.Words[D.Global(4)];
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
    PC := 534;
    D.Invoke(D.Target(9),1);
    Exit;
  B534:
    v1 := D.ExternalAddress(D.Target(8),2);
    D.ResultWord(v1);
    PC := 540;
    D.Invoke(D.Target(8),1);
    Exit;
  B540:
    v1 := D.ExternalAddress(D.Target(8),2);
    D.ResultWord(v1);
    PC := 546;
    D.Invoke(D.Target(8),1);
    Exit;
  B546:
    v1 := D.Words[D.Global(4)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Token(20,3);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 555;
    D.Invoke(D.Target(4),9);
    Exit;
  B555:
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    PC := 559;
    D.Invoke(D.Target(6),4);
    Exit;
  B559:
    PC := 562;
    D.Invoke(D.Target(16),2);
    Exit;
  B562:
    v1 := D.Argument();
    D.Words[D.Global(6)] := v1;
    D.Finished^ := True;
    Exit;
  B566:
    D.Words[D.ExternalAddress(D.Target(12),2)] := 0;
    v1 := D.Words[D.Global(4)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Token(0,1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 579;
    D.Invoke(D.Target(4),9);
    Exit;
  B579:
    v1 := D.ExternalWord(D.Target(12),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(588); goto B588 end else begin D.Step(585); goto B585 end;
  B585:
    D.Finished^ := True;
    Exit;
  B588:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 593;
    D.Invoke(D.Target(18),9);
    Exit;
  B593:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Global(4)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := SarLongInt(v3,1 and 31);
    v5 := D.Words[D.Global(4)];
    v6 := D.Words[D.Check(Int64(v5)+6)];
    v7 := LongInt(Int64(v6) * (3));
    v8 := SarLongInt(v7,2 and 31);
    D.ResultWord(v1);
    D.ResultWord(12);
    D.ResultWord(v4);
    D.ResultWord(v8);
    PC := 608;
    D.Invoke(D.Target(9),1);
    Exit;
  B608:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := SarLongInt(v2,1 and 31);
    D.Words[D.Global(8)] := v3;
    v4 := D.Words[D.Global(4)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := SarLongInt(v5,1 and 31);
    D.Words[D.Global(8)] := v6;
    D.Words[D.Global(7)] := 0;
    begin D.Step(620); goto B620 end;
  B620:
    v1 := D.ExternalWord(D.Target(12),2);
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(651); goto B651 end else begin D.Step(627); goto B627 end;
  B627:
    v1 := D.Words[D.Global(7)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(651); goto B651 end else begin D.Step(631); goto B631 end;
  B631:
    v1 := D.Words[D.Global(4)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Token(0,2);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 640;
    D.Invoke(D.Target(4),9);
    Exit;
  B640:
    D.ResultWord(112);
    PC := 645;
    D.Invoke(D.Target(3),4);
    Exit;
  B645:
    v1 := D.Argument();
    if v1=0 then begin D.Step(620); goto B620 end else begin D.Step(647); goto B647 end;
  B647:
    D.Words[D.Global(7)] := 1;
    begin D.Step(620); goto B620 end;
  B651:
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    PC := 655;
    D.Invoke(D.Target(6),4);
    Exit;
  B655:
    PC := 658;
    D.Invoke(D.Target(18),10);
    Exit;
  B658:
    PC := 661;
    D.Invoke(D.Target(9),3);
    Exit;
  B661:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    16..47: Routine1;
    61..246: Routine2;
    251..283: Routine3;
    284..661: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

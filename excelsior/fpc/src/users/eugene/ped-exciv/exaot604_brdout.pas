unit ExAot604_BRDout;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from ped-exciv/BRDout.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init604(var Image: TCodeModule);
procedure Run604(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init604(var Image: TCodeModule);
  const DataBytes: array[0..131] of Byte = (
    66,82,68,111,117,116,0,0,247,215,197,196,201,212,197,32,203,207,204,201,222,197,211,212,215,207,32,211,204,207,197,215,
    32,215,32,208,204,193,212,197,58,32,0,0,92,110,0,0,238,197,32,208,207,206,209,204,46,32,0,0,37,115,46,98,
    114,100,0,0,164,3,0,0,38,2,0,0,40,0,0,0,96,0,0,0,131,0,0,0,161,0,0,0,229,0,0,0,
    103,1,0,0,188,1,0,0,145,3,0,0,11,0,0,0,0,1,0,0,10,0,0,0,8,0,0,0,6,0,0,0,
    0,4,0,0);

  begin with Image do begin
    Name := 'BRDout'; Path := Name+'.pas';
    Pool := 17; Procs := 10; Code := Procs;
    Multi := 3; Extra := 1288;
    Globals := 27; SetLength(Imports,9);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 55;
    Imports[1].Target := 845;
    Imports[2].Target := 843;
    Imports[3].Target := 847;
    Imports[4].Target := 848;
    Imports[5].Target := 846;
    Imports[6].Target := 844;
    Imports[7].Target := 402;
    Imports[8].Target := 399;
  end end;

procedure Run604(var PC: Integer; const D: TDirectContext);
  procedure Routine2;
  label B40, B48, B57, B63, B68;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      40: goto B40;
      48: goto B48;
      57: goto B57;
      63: goto B63;
      68: goto B68;
    else D.Trap('invalid continuation') end;
  B40:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Global(8)];
    v3 := Ord(v2 > 4095);
    if v3=0 then begin D.Step(68); goto B68 end else begin D.Step(48); goto B48 end;
  B48:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Global(7)];
    v3 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(4096);
    PC := 57;
    D.Invoke(D.Target(7),12);
    Exit;
  B57:
    v1 := D.Words[D.Global(10)];
    D.ResultWord(v1);
    D.ResultWord(31);
    PC := 63;
    D.Invoke(D.Target(7),13);
    Exit;
  B63:
    v1 := D.Global(7);
    Inc(D.Words[D.Check(v1)],1);
    D.Words[D.Global(8)] := 0;
    begin D.Step(68); goto B68 end;
  B68:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(8)];
    if (v2<0) or (v2>4095) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := v3 and (255);
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v4);
    v5 := D.Words[D.Global(6)];
    v6 := D.Words[D.Global(8)];
    v7 := LongInt(Int64(v6) + (1));
    if (v7<0) or (v7>4095) then D.Trap('range');
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := SarLongInt(v8,8 and 31);
    D.Bytes[D.ByteIndex(v5,v7)] := Byte(v9);
    v10 := D.Global(8);
    Inc(D.Words[D.Check(v10)],2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B96, B111, B115, B116, B118, B120, B125, B126, B128, B130;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      96: goto B96;
      111: goto B111;
      115: goto B115;
      116: goto B116;
      118: goto B118;
      120: goto B120;
      125: goto B125;
      126: goto B126;
      128: goto B128;
      130: goto B130;
    else D.Trap('invalid continuation') end;
  B96:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := LongInt(Cardinal(v5) shl (8 and 31));
    v7 := LongInt(Int64(v4) + (v6));
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := LongInt(Cardinal(v8) shl (12 and 31));
    v10 := LongInt(Int64(v7) + (v9));
    D.ResultWord(v10);
    PC := 111;
    D.Enter(2,D.Frame^);
    Exit;
  B111:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(116); goto B116 end else begin D.Step(115); goto B115 end;
  B115:
    D.ReturnFrame();
    Exit;
  B116:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    PC := 118;
    D.Enter(2,D.Frame^);
    Exit;
  B118:
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    PC := 120;
    D.Enter(2,D.Frame^);
    Exit;
  B120:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(126); goto B126 end else begin D.Step(125); goto B125 end;
  B125:
    D.ReturnFrame();
    Exit;
  B126:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    PC := 128;
    D.Enter(2,D.Frame^);
    Exit;
  B128:
    v1 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    PC := 130;
    D.Enter(2,D.Frame^);
    Exit;
  B130:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B131, B160;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      131: goto B131;
      160: goto B160;
    else D.Trap('invalid continuation') end;
  B131:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v4) * (25));
    v6 := KronosDivide(v5,24,kdDiv);
    D.Words[D.Global(2)] := v6;
    D.Words[D.Global(3)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := LongInt(Int64(v7) * (25));
    v9 := KronosDivide(v8,24,kdDiv);
    D.Words[D.Global(4)] := v9;
    D.Words[D.Global(5)] := v9;
    v10 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(1);
    D.ResultWord(v10);
    D.ResultWord(0);
    PC := 160;
    D.Enter(3,D.Frame^);
    Exit;
  B160:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B161, B207, B212, B219, B228;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      161: goto B161;
      207: goto B207;
      212: goto B212;
      219: goto B219;
      228: goto B228;
    else D.Trap('invalid continuation') end;
  B161:
    D.SaveValues();
    D.Reserve(1);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) * (25));
    v3 := KronosDivide(v2,24,kdDiv);
    D.Words[D.Global(2)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v4) * (25));
    v6 := KronosDivide(v5,24,kdDiv);
    D.Words[D.Global(3)] := v6;
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := LongInt(Int64(v7) * (25));
    v9 := KronosDivide(v8,24,kdDiv);
    D.Words[D.Global(4)] := v9;
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := LongInt(Int64(v10) * (25));
    v12 := KronosDivide(v11,24,kdDiv);
    D.Words[D.Global(5)] := v12;
    D.Words[D.Check(D.Frame^+9)] := 0;
    v13 := D.Words[D.Global(12)];
    v14 := LongInt(Int64(v13) - (1));
    D.Words[D.Check(D.Frame^+10)] := v14;
    v15 := Ord(v14 >= 0);
    if v15=0 then begin D.Step(228); goto B228 end else begin D.Step(207); goto B207 end;
  B207:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := Ord((Cardinal(v1)<32) and Odd(Cardinal(v2) shr (v1 and 31)));
    if v3=0 then begin D.Step(219); goto B219 end else begin D.Step(212); goto B212 end;
  B212:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Global(12)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := LongInt(Int64(v2) - (v3));
    D.ResultWord(2);
    D.ResultWord(v1);
    D.ResultWord(v4);
    PC := 219;
    D.Enter(3,D.Frame^);
    Exit;
  B219:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(207); goto B207 end else begin D.Step(228); goto B228 end;
  B228:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B229, B285, B308, B310, B319, B324, B327, B338, B343, B349, B358;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22: LongInt;
  begin
    case PC of
      229: goto B229;
      285: goto B285;
      308: goto B308;
      310: goto B310;
      319: goto B319;
      324: goto B324;
      327: goto B327;
      338: goto B338;
      343: goto B343;
      349: goto B349;
      358: goto B358;
    else D.Trap('invalid continuation') end;
  B229:
    D.SaveValues();
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+9)] := 0;
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := LongInt(Int64(v1) + (v1));
    D.Words[D.Check(D.Frame^-1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Int64(v3) * (25));
    v5 := KronosDivide(v4,24,kdDiv);
    v6 := D.Words[D.Global(13)];
    v7 := LongInt(Int64(v5) + (v6));
    D.Words[D.Global(2)] := v7;
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := LongInt(Int64(v8) * (25));
    v10 := KronosDivide(v9,24,kdDiv);
    v11 := D.Words[D.Global(13)];
    v12 := LongInt(Int64(v10) + (v11));
    D.Words[D.Global(3)] := v12;
    v13 := D.Words[D.Check(D.Frame^+6)];
    v14 := LongInt(Int64(v13) * (25));
    v15 := KronosDivide(v14,24,kdDiv);
    v16 := D.Words[D.Global(14)];
    v17 := LongInt(Int64(v15) + (v16));
    D.Words[D.Global(4)] := v17;
    v18 := D.Words[D.Check(D.Frame^+4)];
    v19 := LongInt(Int64(v18) * (25));
    v20 := KronosDivide(v19,24,kdDiv);
    v21 := D.Words[D.Global(14)];
    v22 := LongInt(Int64(v20) + (v21));
    D.Words[D.Global(5)] := v22;
    D.Words[D.Check(D.Frame^+10)] := 1;
    D.Words[D.Check(D.Frame^+11)] := 255;
    begin D.Step(285); goto B285 end;
  B285:
    v1 := D.Words[D.Global(11)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := D.Words[D.Check(D.Frame^-1)];
    v5 := LongInt(Int64(v3) - (v4));
    v6 := Abs(v5);
    v7 := D.Words[D.Global(11)];
    v8 := D.Words[D.Check(D.Frame^+9)];
    if (v8<0) or (v8>255) then D.Trap('range');
    v9 := D.Words[D.Check(Int64(v7)+(v8))];
    v10 := D.Words[D.Check(D.Frame^-1)];
    v11 := LongInt(Int64(v9) - (v10));
    v12 := Abs(v11);
    v13 := Ord(v6 < v12);
    if v13=0 then begin D.Step(310); goto B310 end else begin D.Step(308); goto B308 end;
  B308:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    begin D.Step(310); goto B310 end;
  B310:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(285); goto B285 end else begin D.Step(319); goto B319 end;
  B319:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 = 13);
    if v2=0 then begin D.Step(327); goto B327 end else begin D.Step(324); goto B324 end;
  B324:
    D.Words[D.Check(D.Frame^+9)] := 46;
    begin D.Step(327); goto B327 end;
  B327:
    D.Words[D.Check(D.Frame^+10)] := 0;
    v1 := D.Words[D.Global(12)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(358); goto B358 end else begin D.Step(338); goto B338 end;
  B338:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := Ord((Cardinal(v1)<32) and Odd(Cardinal(v2) shr (v1 and 31)));
    if v3=0 then begin D.Step(349); goto B349 end else begin D.Step(343); goto B343 end;
  B343:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Global(12)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := LongInt(Int64(v2) - (v3));
    D.ResultWord(2);
    D.ResultWord(v1);
    D.ResultWord(v4);
    PC := 349;
    D.Enter(3,D.Frame^);
    Exit;
  B349:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(338); goto B338 end else begin D.Step(358); goto B358 end;
  B358:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B359, B399, B420, B422, B431, B436, B439, B443;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      359: goto B359;
      399: goto B399;
      420: goto B420;
      422: goto B422;
      431: goto B431;
      436: goto B436;
      439: goto B439;
      443: goto B443;
    else D.Trap('invalid continuation') end;
  B359:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 0;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := LongInt(Int64(v4) + (v4));
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := LongInt(Int64(v6) * (25));
    v8 := KronosDivide(v7,24,kdDiv);
    v9 := D.Words[D.Global(13)];
    v10 := LongInt(Int64(v8) + (v9));
    D.Words[D.Global(2)] := v10;
    D.Words[D.Global(3)] := v10;
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := LongInt(Int64(v11) * (25));
    v13 := KronosDivide(v12,24,kdDiv);
    v14 := D.Words[D.Global(14)];
    v15 := LongInt(Int64(v13) + (v14));
    D.Words[D.Global(4)] := v15;
    D.Words[D.Global(5)] := v15;
    D.Words[D.Check(D.Frame^+8)] := 1;
    D.Words[D.Check(D.Frame^+9)] := 255;
    begin D.Step(399); goto B399 end;
  B399:
    v1 := D.Words[D.Global(11)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := LongInt(Int64(v3) - (v4));
    v6 := Abs(v5);
    v7 := D.Words[D.Global(11)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    if (v8<0) or (v8>255) then D.Trap('range');
    v9 := D.Words[D.Check(Int64(v7)+(v8))];
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := LongInt(Int64(v9) - (v10));
    v12 := Abs(v11);
    v13 := Ord(v6 < v12);
    if v13=0 then begin D.Step(422); goto B422 end else begin D.Step(420); goto B420 end;
  B420:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    begin D.Step(422); goto B422 end;
  B422:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(399); goto B399 end else begin D.Step(431); goto B431 end;
  B431:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 13);
    if v2=0 then begin D.Step(439); goto B439 end else begin D.Step(436); goto B436 end;
  B436:
    D.Words[D.Check(D.Frame^+7)] := 46;
    begin D.Step(439); goto B439 end;
  B439:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(1);
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 443;
    D.Enter(3,D.Frame^);
    Exit;
  B443:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B444, B453, B454, B459, B465, B474, B483, B488, B498, B507, B516, B520, B522, B542, B544, B547, B549;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      444: goto B444;
      453: goto B453;
      454: goto B454;
      459: goto B459;
      465: goto B465;
      474: goto B474;
      483: goto B483;
      488: goto B488;
      498: goto B498;
      507: goto B507;
      516: goto B516;
      520: goto B520;
      522: goto B522;
      542: goto B542;
      544: goto B544;
      547: goto B547;
      549: goto B549;
    else D.Trap('invalid continuation') end;
  B444:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Bytes[D.ByteIndex(v3,0)];
    if v4=0 then begin D.Step(454); goto B454 end else begin D.Step(453); goto B453 end;
  B453:
    D.ReturnFrame();
    Exit;
  B454:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 459;
    D.Invoke(D.Target(2),1);
    Exit;
  B459:
    v1 := D.ExternalWord(D.Target(2),10);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(549); goto B549 end else begin D.Step(465); goto B465 end;
  B465:
    v1 := D.ExternalWord(D.Target(2),2);
    v2 := D.ExternalWord(D.Target(2),3);
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(498); goto B498 end else begin D.Step(474); goto B474 end;
  B474:
    v1 := D.ExternalWord(D.Target(2),4);
    v2 := D.ExternalWord(D.Target(2),5);
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(498); goto B498 end else begin D.Step(483); goto B483 end;
  B483:
    v1 := D.ExternalWord(D.Target(2),7);
    if v1=0 then begin D.Step(498); goto B498 end else begin D.Step(488); goto B488 end;
  B488:
    v1 := D.ExternalWord(D.Target(2),6);
    v2 := D.ExternalWord(D.Target(2),2);
    v3 := D.ExternalWord(D.Target(2),4);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 498;
    D.Enter(7,D.Frame^);
    Exit;
  B498:
    v1 := D.ExternalWord(D.Target(2),2);
    v2 := D.ExternalWord(D.Target(2),3);
    v3 := Ord(v1 <> v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(520); goto B520 end end else begin D.Step(507); goto B507 end;
  B507:
    v1 := D.ExternalWord(D.Target(2),4);
    v2 := D.ExternalWord(D.Target(2),5);
    v3 := Ord(v1 <> v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(520); goto B520 end end else begin D.Step(516); goto B516 end;
  B516:
    v1 := D.ExternalWord(D.Target(2),7);
    v2 := Ord(v1=0);
    D.ResultWord(v2);
    begin D.Step(520); goto B520 end;
  B520:
    v1 := D.Argument();
    if v1=0 then begin D.Step(544); goto B544 end else begin D.Step(522); goto B522 end;
  B522:
    v1 := D.ExternalWord(D.Target(2),6);
    D.Store(v1);
    v2 := D.ExternalWord(D.Target(2),8);
    v3 := D.ExternalWord(D.Target(2),2);
    v4 := D.ExternalWord(D.Target(2),4);
    v5 := D.ExternalWord(D.Target(2),3);
    v6 := D.ExternalWord(D.Target(2),5);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 542;
    D.Enter(6,D.Frame^);
    Exit;
  B542:
    D.Release(1);
    begin D.Step(544); goto B544 end;
  B544:
    PC := 547;
    D.Invoke(D.Target(2),2);
    Exit;
  B547:
    begin D.Step(459); goto B459 end;
  B549:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B550, B563, B566, B570, B581, B591, B599, B604, B614, B616, B647, B654, B660, B668, B676, B684, B697, B713, B726, B743, B760, B777, B792, B809, B826, B843, B855, B859, B864, B871, B877, B886, B889, B896, B902, B906, B912;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      550: goto B550;
      563: goto B563;
      566: goto B566;
      570: goto B570;
      581: goto B581;
      591: goto B591;
      599: goto B599;
      604: goto B604;
      614: goto B614;
      616: goto B616;
      647: goto B647;
      654: goto B654;
      660: goto B660;
      668: goto B668;
      676: goto B676;
      684: goto B684;
      697: goto B697;
      713: goto B713;
      726: goto B726;
      743: goto B743;
      760: goto B760;
      777: goto B777;
      792: goto B792;
      809: goto B809;
      826: goto B826;
      843: goto B843;
      855: goto B855;
      859: goto B859;
      864: goto B864;
      871: goto B871;
      877: goto B877;
      886: goto B886;
      889: goto B889;
      896: goto B896;
      902: goto B902;
      906: goto B906;
      912: goto B912;
    else D.Trap('invalid continuation') end;
  B550:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Bytes[D.ByteIndex(v3,0)];
    v5 := Ord(v4 <> 4);
    if v5=0 then begin D.Step(566); goto B566 end else begin D.Step(563); goto B563 end;
  B563:
    D.Trap('TRAP 72');
    Exit;
  B566:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 50;
    begin D.Step(570); goto B570 end;
  B570:
    v1 := D.Pool()+2;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(34);
    D.ResultWord(v2);
    D.ResultWord(31);
    PC := 581;
    D.Invoke(D.Target(5),1);
    Exit;
  B581:
    v1 := D.Pool()+11;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 591;
    D.Invoke(D.Target(6),1);
    Exit;
  B591:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Global(12);
    D.ResultWord(v1);
    D.ResultWord(31);
    D.ResultWord(v2);
    PC := 599;
    D.Invoke(D.Target(4),4);
    Exit;
  B599:
    v1 := D.Argument();
    v2 := Ord(v1 >= 0);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(616); goto B616 end else begin D.Step(604); goto B604 end;
  B604:
    v1 := D.Pool()+12;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(10);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 614;
    D.Invoke(D.Target(6),1);
    Exit;
  B614:
    begin D.Step(570); goto B570 end;
  B616:
    D.Words[D.Global(8)] := 0;
    D.Words[D.Global(7)] := 0;
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Global(10)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 31;
    v4 := D.Pool()+15;
    D.ResultWord(v4);
    D.ResultWord(6);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := LongInt(Int64(v6) + (11));
    D.Words[D.Check(Int64(v5)+0)] := v7;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 647;
    D.Invoke(D.Target(4),1);
    Exit;
  B647:
    D.Release(3);
    v1 := D.Global(9);
    D.ResultWord(v1);
    PC := 654;
    D.Invoke(D.Target(7),3);
    Exit;
  B654:
    v1 := D.Words[D.Global(10)];
    D.ResultWord(v1);
    D.ResultWord(31);
    PC := 660;
    D.Invoke(D.Target(7),13);
    Exit;
  B660:
    D.ResultWord(20);
    D.ResultWord(192);
    D.ResultWord(576);
    PC := 668;
    D.Enter(4,D.Frame^);
    Exit;
  B668:
    D.ResultWord(20);
    D.ResultWord(1536);
    D.ResultWord(96);
    PC := 676;
    D.Enter(4,D.Frame^);
    Exit;
  B676:
    D.ResultWord(20);
    D.ResultWord(10368);
    D.ResultWord(96);
    PC := 684;
    D.Enter(4,D.Frame^);
    Exit;
  B684:
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 0;
    v1 := D.Words[D.Global(12)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(713); goto B713 end else begin D.Step(697); goto B697 end;
  B697:
    v1 := D.Check(D.Frame^+6);
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>31) then D.Trap('range');
    v3 := D.Check(v1);
    if Cardinal(v2)>31 then D.Trap('set element');
    D.Words[v3] := D.Words[v3] or (1 shl v2);
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(D.Frame^+7)] := v5;
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := Ord(v5 > v6);
    if v7=0 then begin D.Step(697); goto B697 end else begin D.Step(713); goto B713 end;
  B713:
    D.Store(18);
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(3072);
    D.ResultWord(0);
    D.ResultWord(3552);
    D.ResultWord(0);
    PC := 726;
    D.Enter(5,D.Frame^);
    Exit;
  B726:
    D.Release(1);
    D.Store(18);
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(3072);
    D.ResultWord(48);
    D.ResultWord(3552);
    D.ResultWord(48);
    PC := 743;
    D.Enter(5,D.Frame^);
    Exit;
  B743:
    D.Release(1);
    D.Store(18);
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(3072);
    D.ResultWord(144);
    D.ResultWord(3552);
    D.ResultWord(144);
    PC := 760;
    D.Enter(5,D.Frame^);
    Exit;
  B760:
    D.Release(1);
    D.Store(18);
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(3072);
    D.ResultWord(240);
    D.ResultWord(3552);
    D.ResultWord(240);
    PC := 777;
    D.Enter(5,D.Frame^);
    Exit;
  B777:
    D.Release(1);
    D.Store(18);
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(8064);
    D.ResultWord(0);
    D.ResultWord(8544);
    D.ResultWord(0);
    PC := 792;
    D.Enter(5,D.Frame^);
    Exit;
  B792:
    D.Release(1);
    D.Store(18);
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(8064);
    D.ResultWord(48);
    D.ResultWord(8544);
    D.ResultWord(48);
    PC := 809;
    D.Enter(5,D.Frame^);
    Exit;
  B809:
    D.Release(1);
    D.Store(18);
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(8064);
    D.ResultWord(144);
    D.ResultWord(8544);
    D.ResultWord(144);
    PC := 826;
    D.Enter(5,D.Frame^);
    Exit;
  B826:
    D.Release(1);
    D.Store(18);
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(8064);
    D.ResultWord(240);
    D.ResultWord(8544);
    D.ResultWord(240);
    PC := 843;
    D.Enter(5,D.Frame^);
    Exit;
  B843:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Token(0,8);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 855;
    D.Invoke(D.Target(1),5);
    Exit;
  B855:
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 859;
    D.Enter(3,D.Frame^);
    Exit;
  B859:
    v1 := D.Words[D.Global(8)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(877); goto B877 end else begin D.Step(864); goto B864 end;
  B864:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Global(7)];
    v3 := D.Words[D.Global(6)];
    v4 := D.Words[D.Global(8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 871;
    D.Invoke(D.Target(7),12);
    Exit;
  B871:
    v1 := D.Words[D.Global(10)];
    D.ResultWord(v1);
    D.ResultWord(31);
    PC := 877;
    D.Invoke(D.Target(7),13);
    Exit;
  B877:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Global(7)];
    v3 := LongInt(Cardinal(v2) shl (12 and 31));
    v4 := D.Words[D.Global(8)];
    v5 := LongInt(Int64(v3) + (v4));
    D.ResultWord(v1);
    D.ResultWord(v5);
    PC := 886;
    D.Invoke(D.Target(7),10);
    Exit;
  B886:
    PC := 889;
    D.Invoke(D.Target(7),1);
    Exit;
  B889:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Global(9)];
    D.ResultWord(v1);
    D.ResultWord(31);
    D.ResultWord(v2);
    PC := 896;
    D.Invoke(D.Target(7),6);
    Exit;
  B896:
    v1 := D.Words[D.Global(10)];
    D.ResultWord(v1);
    D.ResultWord(31);
    PC := 902;
    D.Invoke(D.Target(7),13);
    Exit;
  B902:
    v1 := D.Words[D.Global(9)];
    D.ResultWord(v1);
    PC := 906;
    D.Invoke(D.Target(7),2);
    Exit;
  B906:
    v1 := D.Words[D.Global(10)];
    D.ResultWord(v1);
    D.ResultWord(31);
    PC := 912;
    D.Invoke(D.Target(7),13);
    Exit;
  B912:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B913;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      913: goto B913;
    else D.Trap('invalid continuation') end;
  B913:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(11)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    if (v4<0) or (v4>255) then D.Trap('range');
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := LongInt(Int64(v5) * (24));
    v7 := KronosDivide(v6,625,kdDiv);
    D.Words[D.Check(Int64(v3)+(v4))] := v7;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B932, B935, B942, B944, B948, B955, B957, B961, B967, B984, B989, B994, B999, B1004, B1010, B1016, B1022, B1028, B1034, B1040, B1045, B1050, B1056, B1062;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      932: goto B932;
      935: goto B935;
      942: goto B942;
      944: goto B944;
      948: goto B948;
      955: goto B955;
      957: goto B957;
      961: goto B961;
      967: goto B967;
      984: goto B984;
      989: goto B989;
      994: goto B994;
      999: goto B999;
      1004: goto B1004;
      1010: goto B1010;
      1016: goto B1016;
      1022: goto B1022;
      1028: goto B1028;
      1034: goto B1034;
      1040: goto B1040;
      1045: goto B1045;
      1050: goto B1050;
      1056: goto B1056;
      1062: goto B1062;
    else D.Trap('invalid continuation') end;
  B932:
    PC := 935;
    D.Invoke(D.Target(8),3);
    Exit;
  B935:
    v1 := D.Global(13);
    D.ResultWord(120);
    D.ResultWord(v1);
    PC := 942;
    D.Invoke(D.Target(8),5);
    Exit;
  B942:
    v1 := D.Argument();
    if v1=0 then begin D.Step(948); goto B948 end else begin D.Step(944); goto B944 end;
  B944:
    D.Words[D.Global(13)] := 600;
    begin D.Step(948); goto B948 end;
  B948:
    v1 := D.Global(14);
    D.ResultWord(121);
    D.ResultWord(v1);
    PC := 955;
    D.Invoke(D.Target(8),5);
    Exit;
  B955:
    v1 := D.Argument();
    if v1=0 then begin D.Step(961); goto B961 end else begin D.Step(957); goto B957 end;
  B957:
    D.Words[D.Global(14)] := 600;
    begin D.Step(961); goto B961 end;
  B961:
    D.Words[D.Global(15)] := 0;
    D.Words[D.Global(16)] := 255;
    begin D.Step(967); goto B967 end;
  B967:
    v1 := D.Words[D.Global(11)];
    v2 := D.Words[D.Global(15)];
    if (v2<0) or (v2>255) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v2))] := 0;
    v3 := D.Words[D.Global(15)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Global(15)] := v4;
    v5 := D.Words[D.Global(16)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(967); goto B967 end else begin D.Step(984); goto B984 end;
  B984:
    D.ResultWord(2200);
    D.ResultWord(11);
    PC := 989;
    D.Enter(9,D.Frame^);
    Exit;
  B989:
    D.ResultWord(1400);
    D.ResultWord(12);
    PC := 994;
    D.Enter(9,D.Frame^);
    Exit;
  B994:
    D.ResultWord(350);
    D.ResultWord(13);
    PC := 999;
    D.Enter(9,D.Frame^);
    Exit;
  B999:
    D.ResultWord(150);
    D.ResultWord(17);
    PC := 1004;
    D.Enter(9,D.Frame^);
    Exit;
  B1004:
    D.ResultWord(2800);
    D.ResultWord(18);
    PC := 1010;
    D.Enter(9,D.Frame^);
    Exit;
  B1010:
    D.ResultWord(1300);
    D.ResultWord(19);
    PC := 1016;
    D.Enter(9,D.Frame^);
    Exit;
  B1016:
    D.ResultWord(800);
    D.ResultWord(21);
    PC := 1022;
    D.Enter(9,D.Frame^);
    Exit;
  B1022:
    D.ResultWord(2000);
    D.ResultWord(22);
    PC := 1028;
    D.Enter(9,D.Frame^);
    Exit;
  B1028:
    D.ResultWord(1000);
    D.ResultWord(29);
    PC := 1034;
    D.Enter(9,D.Frame^);
    Exit;
  B1034:
    D.ResultWord(500);
    D.ResultWord(45);
    PC := 1040;
    D.Enter(9,D.Frame^);
    Exit;
  B1040:
    D.ResultWord(250);
    D.ResultWord(46);
    PC := 1045;
    D.Enter(9,D.Frame^);
    Exit;
  B1045:
    D.ResultWord(75);
    D.ResultWord(47);
    PC := 1050;
    D.Enter(9,D.Frame^);
    Exit;
  B1050:
    D.ResultWord(1400);
    D.ResultWord(48);
    PC := 1056;
    D.Enter(9,D.Frame^);
    Exit;
  B1056:
    D.ResultWord(2800);
    D.ResultWord(49);
    PC := 1062;
    D.Enter(9,D.Frame^);
    Exit;
  B1062:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    40..68: Routine2;
    96..130: Routine3;
    131..160: Routine4;
    161..228: Routine5;
    229..358: Routine6;
    359..443: Routine7;
    444..549: Routine8;
    550..912: Routine1;
    913..913: Routine9;
    932..1062: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

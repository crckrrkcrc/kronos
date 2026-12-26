unit ExAot548_BRDout;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from cds/BRDout.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init548(var Image: TCodeModule);
procedure Run548(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init548(var Image: TCodeModule);
  const DataBytes: array[0..131] of Byte = (
    66,82,68,111,117,116,0,0,247,215,197,196,201,212,197,32,203,207,204,201,222,197,211,212,215,207,32,211,204,207,197,215,
    32,215,32,208,204,193,212,197,58,32,0,0,92,110,0,0,238,197,32,208,207,206,209,204,46,32,0,0,37,115,46,98,
    114,100,0,0,139,3,0,0,13,2,0,0,40,0,0,0,96,0,0,0,131,0,0,0,161,0,0,0,229,0,0,0,
    103,1,0,0,184,1,0,0,120,3,0,0,11,0,0,0,0,1,0,0,10,0,0,0,8,0,0,0,6,0,0,0,
    0,4,0,0);

  begin with Image do begin
    Name := 'BRDout'; Path := Name+'.pas';
    Pool := 17; Procs := 10; Code := Procs;
    Multi := 3; Extra := 1288;
    Globals := 24; SetLength(Imports,8);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 843;
    Imports[1].Target := 847;
    Imports[2].Target := 848;
    Imports[3].Target := 846;
    Imports[4].Target := 844;
    Imports[5].Target := 559;
    Imports[6].Target := 55;
    Imports[7].Target := 556;
  end end;

procedure Run548(var PC: Integer; const D: TDirectContext);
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
    D.Invoke(D.Target(8),12);
    Exit;
  B57:
    v1 := D.Words[D.Global(10)];
    D.ResultWord(v1);
    D.ResultWord(31);
    PC := 63;
    D.Invoke(D.Target(8),13);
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
  label B229, B293, B316, B318, B327, B338, B343, B349, B358;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18: LongInt;
  begin
    case PC of
      229: goto B229;
      293: goto B293;
      316: goto B316;
      318: goto B318;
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
    v6 := LongInt(Int64(v5) + (600));
    D.Words[D.Global(2)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := LongInt(Int64(v7) * (25));
    v9 := KronosDivide(v8,24,kdDiv);
    v10 := LongInt(Int64(v9) + (600));
    D.Words[D.Global(3)] := v10;
    v11 := D.Words[D.Check(D.Frame^+6)];
    v12 := LongInt(Int64(v11) * (25));
    v13 := KronosDivide(v12,24,kdDiv);
    v14 := LongInt(Int64(v13) + (600));
    D.Words[D.Global(4)] := v14;
    v15 := D.Words[D.Check(D.Frame^+4)];
    v16 := LongInt(Int64(v15) * (25));
    v17 := KronosDivide(v16,24,kdDiv);
    v18 := LongInt(Int64(v17) + (600));
    D.Words[D.Global(5)] := v18;
    D.Words[D.Check(D.Frame^+10)] := 1;
    D.Words[D.Check(D.Frame^+11)] := 255;
    begin D.Step(293); goto B293 end;
  B293:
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
    if v13=0 then begin D.Step(318); goto B318 end else begin D.Step(316); goto B316 end;
  B316:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    begin D.Step(318); goto B318 end;
  B318:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(293); goto B293 end else begin D.Step(327); goto B327 end;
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
  label B359, B403, B424, B426, B435, B439;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      359: goto B359;
      403: goto B403;
      424: goto B424;
      426: goto B426;
      435: goto B435;
      439: goto B439;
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
    v9 := LongInt(Int64(v8) + (600));
    D.Words[D.Global(2)] := v9;
    D.Words[D.Global(3)] := v9;
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := LongInt(Int64(v10) * (25));
    v12 := KronosDivide(v11,24,kdDiv);
    v13 := LongInt(Int64(v12) + (600));
    D.Words[D.Global(4)] := v13;
    D.Words[D.Global(5)] := v13;
    D.Words[D.Check(D.Frame^+8)] := 1;
    D.Words[D.Check(D.Frame^+9)] := 255;
    begin D.Step(403); goto B403 end;
  B403:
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
    if v13=0 then begin D.Step(426); goto B426 end else begin D.Step(424); goto B424 end;
  B424:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    begin D.Step(426); goto B426 end;
  B426:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(403); goto B403 end else begin D.Step(435); goto B435 end;
  B435:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(1);
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 439;
    D.Enter(3,D.Frame^);
    Exit;
  B439:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B440, B445, B447, B448, B452, B458, B463, B473, B482, B491, B495, B497, B517, B519, B522, B524;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      440: goto B440;
      445: goto B445;
      447: goto B447;
      448: goto B448;
      452: goto B452;
      458: goto B458;
      463: goto B463;
      473: goto B473;
      482: goto B482;
      491: goto B491;
      495: goto B495;
      497: goto B497;
      517: goto B517;
      519: goto B519;
      522: goto B522;
      524: goto B524;
    else D.Trap('invalid continuation') end;
  B440:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 445;
    D.Invoke(D.Target(1),1);
    Exit;
  B445:
    v1 := D.Argument();
    if v1=0 then begin D.Step(448); goto B448 end else begin D.Step(447); goto B447 end;
  B447:
    D.ReturnFrame();
    Exit;
  B448:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 452;
    D.Invoke(D.Target(3),2);
    Exit;
  B452:
    v1 := D.ExternalWord(D.Target(3),10);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(524); goto B524 end else begin D.Step(458); goto B458 end;
  B458:
    v1 := D.ExternalWord(D.Target(3),7);
    if v1=0 then begin D.Step(473); goto B473 end else begin D.Step(463); goto B463 end;
  B463:
    v1 := D.ExternalWord(D.Target(3),6);
    v2 := D.ExternalWord(D.Target(3),2);
    v3 := D.ExternalWord(D.Target(3),4);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 473;
    D.Enter(7,D.Frame^);
    Exit;
  B473:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := D.ExternalWord(D.Target(3),3);
    v3 := Ord(v1 <> v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(495); goto B495 end end else begin D.Step(482); goto B482 end;
  B482:
    v1 := D.ExternalWord(D.Target(3),4);
    v2 := D.ExternalWord(D.Target(3),5);
    v3 := Ord(v1 <> v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(495); goto B495 end end else begin D.Step(491); goto B491 end;
  B491:
    v1 := D.ExternalWord(D.Target(3),7);
    v2 := Ord(v1=0);
    D.ResultWord(v2);
    begin D.Step(495); goto B495 end;
  B495:
    v1 := D.Argument();
    if v1=0 then begin D.Step(519); goto B519 end else begin D.Step(497); goto B497 end;
  B497:
    v1 := D.ExternalWord(D.Target(3),6);
    D.Store(v1);
    v2 := D.ExternalWord(D.Target(3),8);
    v3 := D.ExternalWord(D.Target(3),2);
    v4 := D.ExternalWord(D.Target(3),4);
    v5 := D.ExternalWord(D.Target(3),3);
    v6 := D.ExternalWord(D.Target(3),5);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 517;
    D.Enter(6,D.Frame^);
    Exit;
  B517:
    D.Release(1);
    begin D.Step(519); goto B519 end;
  B519:
    PC := 522;
    D.Invoke(D.Target(3),3);
    Exit;
  B522:
    begin D.Step(452); goto B452 end;
  B524:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B525, B535, B539, B542, B546, B557, B567, B575, B580, B590, B592, B623, B630, B636, B644, B652, B660, B673, B689, B702, B719, B736, B753, B768, B785, B802, B819, B830, B834, B839, B846, B852, B861, B864, B871, B877, B881, B887;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      525: goto B525;
      535: goto B535;
      539: goto B539;
      542: goto B542;
      546: goto B546;
      557: goto B557;
      567: goto B567;
      575: goto B575;
      580: goto B580;
      590: goto B590;
      592: goto B592;
      623: goto B623;
      630: goto B630;
      636: goto B636;
      644: goto B644;
      652: goto B652;
      660: goto B660;
      673: goto B673;
      689: goto B689;
      702: goto B702;
      719: goto B719;
      736: goto B736;
      753: goto B753;
      768: goto B768;
      785: goto B785;
      802: goto B802;
      819: goto B819;
      830: goto B830;
      834: goto B834;
      839: goto B839;
      846: goto B846;
      852: goto B852;
      861: goto B861;
      864: goto B864;
      871: goto B871;
      877: goto B877;
      881: goto B881;
      887: goto B887;
    else D.Trap('invalid continuation') end;
  B525:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    PC := 535;
    D.Invoke(D.Target(1),1);
    Exit;
  B535:
    v1 := D.Argument();
    v2 := Ord(v1 <> 4);
    if v2=0 then begin D.Step(542); goto B542 end else begin D.Step(539); goto B539 end;
  B539:
    D.Trap('TRAP 72');
    Exit;
  B542:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 50;
    begin D.Step(546); goto B546 end;
  B546:
    v1 := D.Pool()+2;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(34);
    D.ResultWord(v2);
    D.ResultWord(31);
    PC := 557;
    D.Invoke(D.Target(6),1);
    Exit;
  B557:
    v1 := D.Pool()+11;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 567;
    D.Invoke(D.Target(7),1);
    Exit;
  B567:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Global(12);
    D.ResultWord(v1);
    D.ResultWord(31);
    D.ResultWord(v2);
    PC := 575;
    D.Invoke(D.Target(5),4);
    Exit;
  B575:
    v1 := D.Argument();
    v2 := Ord(v1 >= 0);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(592); goto B592 end else begin D.Step(580); goto B580 end;
  B580:
    v1 := D.Pool()+12;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(10);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 590;
    D.Invoke(D.Target(7),1);
    Exit;
  B590:
    begin D.Step(546); goto B546 end;
  B592:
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
    PC := 623;
    D.Invoke(D.Target(5),1);
    Exit;
  B623:
    D.Release(3);
    v1 := D.Global(9);
    D.ResultWord(v1);
    PC := 630;
    D.Invoke(D.Target(8),3);
    Exit;
  B630:
    v1 := D.Words[D.Global(10)];
    D.ResultWord(v1);
    D.ResultWord(31);
    PC := 636;
    D.Invoke(D.Target(8),13);
    Exit;
  B636:
    D.ResultWord(20);
    D.ResultWord(192);
    D.ResultWord(576);
    PC := 644;
    D.Enter(4,D.Frame^);
    Exit;
  B644:
    D.ResultWord(20);
    D.ResultWord(1536);
    D.ResultWord(96);
    PC := 652;
    D.Enter(4,D.Frame^);
    Exit;
  B652:
    D.ResultWord(20);
    D.ResultWord(10368);
    D.ResultWord(96);
    PC := 660;
    D.Enter(4,D.Frame^);
    Exit;
  B660:
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 0;
    v1 := D.Words[D.Global(12)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(689); goto B689 end else begin D.Step(673); goto B673 end;
  B673:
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
    if v7=0 then begin D.Step(673); goto B673 end else begin D.Step(689); goto B689 end;
  B689:
    D.Store(18);
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(3072);
    D.ResultWord(0);
    D.ResultWord(3552);
    D.ResultWord(0);
    PC := 702;
    D.Enter(5,D.Frame^);
    Exit;
  B702:
    D.Release(1);
    D.Store(18);
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(3072);
    D.ResultWord(48);
    D.ResultWord(3552);
    D.ResultWord(48);
    PC := 719;
    D.Enter(5,D.Frame^);
    Exit;
  B719:
    D.Release(1);
    D.Store(18);
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(3072);
    D.ResultWord(144);
    D.ResultWord(3552);
    D.ResultWord(144);
    PC := 736;
    D.Enter(5,D.Frame^);
    Exit;
  B736:
    D.Release(1);
    D.Store(18);
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(3072);
    D.ResultWord(240);
    D.ResultWord(3552);
    D.ResultWord(240);
    PC := 753;
    D.Enter(5,D.Frame^);
    Exit;
  B753:
    D.Release(1);
    D.Store(18);
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(8064);
    D.ResultWord(0);
    D.ResultWord(8544);
    D.ResultWord(0);
    PC := 768;
    D.Enter(5,D.Frame^);
    Exit;
  B768:
    D.Release(1);
    D.Store(18);
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(8064);
    D.ResultWord(48);
    D.ResultWord(8544);
    D.ResultWord(48);
    PC := 785;
    D.Enter(5,D.Frame^);
    Exit;
  B785:
    D.Release(1);
    D.Store(18);
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(8064);
    D.ResultWord(144);
    D.ResultWord(8544);
    D.ResultWord(144);
    PC := 802;
    D.Enter(5,D.Frame^);
    Exit;
  B802:
    D.Release(1);
    D.Store(18);
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(8064);
    D.ResultWord(240);
    D.ResultWord(8544);
    D.ResultWord(240);
    PC := 819;
    D.Enter(5,D.Frame^);
    Exit;
  B819:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Token(0,8);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 830;
    D.Invoke(D.Target(1),9);
    Exit;
  B830:
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 834;
    D.Enter(3,D.Frame^);
    Exit;
  B834:
    v1 := D.Words[D.Global(8)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(852); goto B852 end else begin D.Step(839); goto B839 end;
  B839:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Global(7)];
    v3 := D.Words[D.Global(6)];
    v4 := D.Words[D.Global(8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 846;
    D.Invoke(D.Target(8),12);
    Exit;
  B846:
    v1 := D.Words[D.Global(10)];
    D.ResultWord(v1);
    D.ResultWord(31);
    PC := 852;
    D.Invoke(D.Target(8),13);
    Exit;
  B852:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Global(7)];
    v3 := LongInt(Cardinal(v2) shl (12 and 31));
    v4 := D.Words[D.Global(8)];
    v5 := LongInt(Int64(v3) + (v4));
    D.ResultWord(v1);
    D.ResultWord(v5);
    PC := 861;
    D.Invoke(D.Target(8),10);
    Exit;
  B861:
    PC := 864;
    D.Invoke(D.Target(8),1);
    Exit;
  B864:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Global(9)];
    D.ResultWord(v1);
    D.ResultWord(31);
    D.ResultWord(v2);
    PC := 871;
    D.Invoke(D.Target(8),6);
    Exit;
  B871:
    v1 := D.Words[D.Global(10)];
    D.ResultWord(v1);
    D.ResultWord(31);
    PC := 877;
    D.Invoke(D.Target(8),13);
    Exit;
  B877:
    v1 := D.Words[D.Global(9)];
    D.ResultWord(v1);
    PC := 881;
    D.Invoke(D.Target(8),2);
    Exit;
  B881:
    v1 := D.Words[D.Global(10)];
    D.ResultWord(v1);
    D.ResultWord(31);
    PC := 887;
    D.Invoke(D.Target(8),13);
    Exit;
  B887:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B888;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      888: goto B888;
    else D.Trap('invalid continuation') end;
  B888:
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
  label B907, B912, B928, B933, B938, B944, B950, B956, B962, B968;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      907: goto B907;
      912: goto B912;
      928: goto B928;
      933: goto B933;
      938: goto B938;
      944: goto B944;
      950: goto B950;
      956: goto B956;
      962: goto B962;
      968: goto B968;
    else D.Trap('invalid continuation') end;
  B907:
    D.Words[D.Global(13)] := 0;
    D.Words[D.Global(14)] := 255;
    begin D.Step(912); goto B912 end;
  B912:
    v1 := D.Words[D.Global(11)];
    v2 := D.Words[D.Global(13)];
    if (v2<0) or (v2>255) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v2))] := 0;
    v3 := D.Words[D.Global(13)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Global(13)] := v4;
    v5 := D.Words[D.Global(14)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(912); goto B912 end else begin D.Step(928); goto B928 end;
  B928:
    D.ResultWord(150);
    D.ResultWord(17);
    PC := 933;
    D.Enter(9,D.Frame^);
    Exit;
  B933:
    D.ResultWord(350);
    D.ResultWord(13);
    PC := 938;
    D.Enter(9,D.Frame^);
    Exit;
  B938:
    D.ResultWord(800);
    D.ResultWord(21);
    PC := 944;
    D.Enter(9,D.Frame^);
    Exit;
  B944:
    D.ResultWord(1000);
    D.ResultWord(29);
    PC := 950;
    D.Enter(9,D.Frame^);
    Exit;
  B950:
    D.ResultWord(1300);
    D.ResultWord(19);
    PC := 956;
    D.Enter(9,D.Frame^);
    Exit;
  B956:
    D.ResultWord(2000);
    D.ResultWord(22);
    PC := 962;
    D.Enter(9,D.Frame^);
    Exit;
  B962:
    D.ResultWord(2800);
    D.ResultWord(18);
    PC := 968;
    D.Enter(9,D.Frame^);
    Exit;
  B968:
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
    359..439: Routine7;
    440..524: Routine8;
    525..887: Routine1;
    888..888: Routine9;
    907..968: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

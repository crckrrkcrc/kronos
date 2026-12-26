unit ExAot532_ModelIO;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from cds/ModelIO.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init532(var Image: TCodeModule);
procedure Run532(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init532(var Image: TCodeModule);
  const DataBytes: array[0..99] of Byte = (
    77,111,100,101,108,73,79,0,82,101,97,100,105,110,103,32,109,111,100,101,108,32,45,32,118,101,114,115,105,111,110,32,
    99,111,110,102,108,105,99,116,46,0,0,0,65,4,0,0,229,2,0,0,48,2,0,0,127,3,0,0,56,0,0,0,
    122,0,0,0,58,0,0,0,33,1,0,0,55,1,0,0,170,1,0,0,132,1,0,0,36,2,0,0,218,2,0,0,
    223,2,0,0);

  begin with Image do begin
    Name := 'ModelIO'; Path := Name+'.pas';
    Pool := 11; Procs := 14; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 13; SetLength(Imports,6);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 0;
    Imports[1].Target := 543;
    Imports[2].Target := 544;
    Imports[3].Target := 55;
    Imports[4].Target := 531;
    Imports[5].Target := 530;
  end end;

procedure Run532(var PC: Integer; const D: TDirectContext);
  procedure Routine4;
  label B56;
  var v1: LongInt;
  begin
    case PC of
      56: goto B56;
    else D.Trap('invalid continuation') end;
  B56:
    v1 := D.Argument();
    D.Store(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B58, B68, B72, B78, B89, B95, B98, B102, B108, B112, B121;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      58: goto B58;
      68: goto B68;
      72: goto B72;
      78: goto B78;
      89: goto B89;
      95: goto B95;
      98: goto B98;
      102: goto B102;
      108: goto B108;
      112: goto B112;
      121: goto B121;
    else D.Trap('invalid continuation') end;
  B58:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.ResultWord(v3);
    PC := 68;
    D.Invoke(D.Target(2),5);
    Exit;
  B68:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 72;
    D.Invoke(D.Target(1),1);
    Exit;
  B72:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 78;
    D.Invoke(D.Target(2),3);
    Exit;
  B78:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(121); goto B121 end else begin D.Step(89); goto B89 end;
  B89:
    v1 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 95;
    D.Invoke(D.Target(2),3);
    Exit;
  B95:
    PC := 98;
    D.Invoke(D.Target(2),6);
    Exit;
  B98:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Check(D.Frame^+8);
    D.ResultWord(v2);
    PC := 102;
    D.Enter(5,D.Frame^);
    Exit;
  B102:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 108;
    D.Invoke(D.Target(1),6);
    Exit;
  B108:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 112;
    D.Invoke(D.Target(2),5);
    Exit;
  B112:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(89); goto B89 end else begin D.Step(121); goto B121 end;
  B121:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B122, B131, B135, B143, B146, B151, B154, B163, B171, B180, B186, B194, B200, B211, B229, B231, B238, B244, B254, B288;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      122: goto B122;
      131: goto B131;
      135: goto B135;
      143: goto B143;
      146: goto B146;
      151: goto B151;
      154: goto B154;
      163: goto B163;
      171: goto B171;
      180: goto B180;
      186: goto B186;
      194: goto B194;
      200: goto B200;
      211: goto B211;
      229: goto B229;
      231: goto B231;
      238: goto B238;
      244: goto B244;
      254: goto B254;
      288: goto B288;
    else D.Trap('invalid continuation') end;
  B122:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Global(2)];
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(135); goto B135 end else begin D.Step(131); goto B131 end;
  B131:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    D.ReturnFrame();
    Exit;
  B135:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v3 < 0);
    if v4=0 then begin D.Step(146); goto B146 end else begin D.Step(143); goto B143 end;
  B143:
    D.Trap('TRAP 72');
    Exit;
  B146:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(3)];
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(154); goto B154 end else begin D.Step(151); goto B151 end;
  B151:
    D.Trap('TRAP 72');
    Exit;
  B154:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Global(5)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v2))];
    v5 := Ord(v4 > 0);
    if v5=0 then begin D.Step(171); goto B171 end else begin D.Step(163); goto B163 end;
  B163:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(4)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Global(5)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v2)+(v3))];
    D.Words[D.Check(Int64(v1)+0)] := v5;
    D.ReturnFrame();
    Exit;
  B171:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Global(5)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v2))];
    v5 := -(v4);
    D.ResultWord(v5);
    PC := 180;
    D.Invoke(D.Target(2),5);
    Exit;
  B180:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 186;
    D.Invoke(D.Target(2),3);
    Exit;
  B186:
    v1 := D.Check(D.Frame^+5);
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    v3 := Ord(v2 = 5);
    if v3=0 then begin D.Step(231); goto B231 end else begin D.Step(194); goto B194 end;
  B194:
    v1 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 200;
    D.Invoke(D.Target(2),3);
    Exit;
  B200:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) * (3));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := LongInt(Int64(v4) + (3));
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 211;
    D.Invoke(D.Target(4),1);
    Exit;
  B211:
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
    PC := 229;
    D.Invoke(D.Target(2),3);
    Exit;
  B229:
    begin D.Step(254); goto B254 end;
  B231:
    v1 := D.Check(D.Frame^+5);
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    D.ResultWord(v2);
    PC := 238;
    D.Invoke(D.Target(1),9);
    Exit;
  B238:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 244;
    D.Invoke(D.Target(4),1);
    Exit;
  B244:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := LongInt(Int64(v4) - (1));
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 254;
    D.Invoke(D.Target(2),3);
    Exit;
  B254:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Global(4)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Global(5)];
    if (v5<0) or (v5>v6) then D.Trap('range');
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    D.Words[D.Check(Int64(v4)+(v5))] := v8;
    v9 := D.Token(0,5);
    D.Words[D.ExternalAddress(D.Target(1),3)] := v9;
    v10 := D.Token(0,6);
    D.Words[D.ExternalAddress(D.Target(1),2)] := v10;
    v11 := D.Token(0,4);
    D.Words[D.ExternalAddress(D.Target(1),4)] := v11;
    v12 := D.Words[D.Check(D.Frame^+4)];
    v13 := D.Words[D.Check(Int64(v12)+0)];
    D.ResultWord(v13);
    PC := 288;
    D.Invoke(D.Target(1),14);
    Exit;
  B288:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B289, B296, B300;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      289: goto B289;
      296: goto B296;
      300: goto B300;
    else D.Trap('invalid continuation') end;
  B289:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(300); goto B300 end else begin D.Step(296); goto B296 end;
  B296:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ReturnFrame();
    Exit;
  B300:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := v3 and not (255);
    v5 := SarLongInt(v4,8 and 31);
    D.Words[D.Check(Int64(v1)+0)] := v5;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B311, B320, B324, B331, B342, B347, B353, B367, B369, B375, B384;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      311: goto B311;
      320: goto B320;
      324: goto B324;
      331: goto B331;
      342: goto B342;
      347: goto B347;
      353: goto B353;
      367: goto B367;
      369: goto B369;
      375: goto B375;
      384: goto B384;
    else D.Trap('invalid continuation') end;
  B311:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 320;
    D.Invoke(D.Target(1),8);
    Exit;
  B320:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    PC := 324;
    D.Invoke(D.Target(2),6);
    Exit;
  B324:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Check(D.Frame^+6);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 331;
    D.Invoke(D.Target(2),4);
    Exit;
  B331:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(384); goto B384 end else begin D.Step(342); goto B342 end;
  B342:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 347;
    D.Invoke(D.Target(1),7);
    Exit;
  B347:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(369); goto B369 end else begin D.Step(353); goto B353 end;
  B353:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := v2 and not (255);
    v4 := SarLongInt(v3,8 and 31);
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := D.Check(D.Frame^+8);
    D.ResultWord(v5);
    D.ResultWord(1);
    PC := 367;
    D.Invoke(D.Target(2),4);
    Exit;
  B367:
    begin D.Step(375); goto B375 end;
  B369:
    v1 := D.Global(2);
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 375;
    D.Invoke(D.Target(2),4);
    Exit;
  B375:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(342); goto B342 end else begin D.Step(384); goto B384 end;
  B384:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B388, B399, B407, B412, B416, B425;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      388: goto B388;
      399: goto B399;
      407: goto B407;
      412: goto B412;
      416: goto B416;
      425: goto B425;
    else D.Trap('invalid continuation') end;
  B388:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+5)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 399;
    D.Invoke(D.Target(1),8);
    Exit;
  B399:
    v1 := D.Argument();
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(425); goto B425 end else begin D.Step(407); goto B407 end;
  B407:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 412;
    D.Invoke(D.Target(1),7);
    Exit;
  B412:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Check(D.Frame^+6);
    D.ResultWord(v2);
    PC := 416;
    D.Enter(9,D.Frame^);
    Exit;
  B416:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(407); goto B407 end else begin D.Step(425); goto B425 end;
  B425:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B426, B435, B436, B448, B460, B463, B480, B483, B484, B503, B514, B547;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      426: goto B426;
      435: goto B435;
      436: goto B436;
      448: goto B448;
      460: goto B460;
      463: goto B463;
      480: goto B480;
      483: goto B483;
      484: goto B484;
      503: goto B503;
      514: goto B514;
      547: goto B547;
    else D.Trap('invalid continuation') end;
  B426:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(436); goto B436 end else begin D.Step(435); goto B435 end;
  B435:
    D.ReturnFrame();
    Exit;
  B436:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := v3 and not (255);
    v5 := SarLongInt(v4,8 and 31);
    v6 := Ord(v5 >= 0);
    if v6=0 then begin D.Step(484); goto B484 end else begin D.Step(448); goto B448 end;
  B448:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := v3 and not (255);
    v5 := SarLongInt(v4,8 and 31);
    v6 := D.Words[D.Global(3)];
    v7 := Ord(v5 > v6);
    if v7=0 then begin D.Step(463); goto B463 end else begin D.Step(460); goto B460 end;
  B460:
    D.Trap('TRAP 67');
    Exit;
  B463:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := v4 and not (255);
    v6 := SarLongInt(v5,8 and 31);
    v7 := D.Words[D.Global(5)];
    if (v6<0) or (v6>v7) then D.Trap('range');
    v8 := D.Words[D.Check(Int64(v1)+(v6))];
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    v11 := Ord(v8 <> v10);
    if v11=0 then begin D.Step(483); goto B483 end else begin D.Step(480); goto B480 end;
  B480:
    D.Trap('TRAP 68');
    Exit;
  B483:
    D.ReturnFrame();
    Exit;
  B484:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(3)];
    D.Store(v3);
    v4 := D.Words[D.Check(Int64(v2)+0)];
    v5 := v4 and (255);
    v6 := D.Take();
    v7 := LongInt(Cardinal(v6) shl (8 and 31));
    v8 := LongInt(Int64(v5) + (v7));
    D.Words[D.Check(Int64(v2)+0)] := v8;
    v9 := D.Words[D.Global(3)];
    v10 := D.Words[D.Global(5)];
    v11 := Ord(v9 > v10);
    if v11=0 then begin D.Step(514); goto B514 end else begin D.Step(503); goto B503 end;
  B503:
    v1 := D.Global(4);
    v2 := D.Global(5);
    v3 := D.Words[D.Global(5)];
    v4 := D.Check(Int64(v3)+65);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(4);
    PC := 514;
    D.Invoke(D.Target(4),3);
    Exit;
  B514:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Global(3)];
    v3 := D.Words[D.Global(5)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.Words[D.Check(Int64(v1)+(v2))] := v5;
    v6 := D.Global(3);
    Inc(D.Words[D.Check(v6)],1);
    v7 := D.Token(0,9);
    D.Words[D.ExternalAddress(D.Target(1),3)] := v7;
    v8 := D.Token(0,10);
    D.Words[D.ExternalAddress(D.Target(1),2)] := v8;
    v9 := D.Token(0,4);
    D.Words[D.ExternalAddress(D.Target(1),4)] := v9;
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.Words[D.Check(Int64(v10)+0)];
    D.ResultWord(v11);
    PC := 547;
    D.Invoke(D.Target(1),14);
    Exit;
  B547:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B548, B554, B559;
  var v1, v2: LongInt;
  begin
    case PC of
      548: goto B548;
      554: goto B554;
      559: goto B559;
    else D.Trap('invalid continuation') end;
  B548:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 554;
    D.Invoke(D.Target(1),12);
    Exit;
  B554:
    D.Words[D.Global(3)] := 0;
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 559;
    D.Enter(9,D.Frame^);
    Exit;
  B559:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B560, B570, B573, B579, B586, B592, B598, B601, B612, B618, B633, B638, B646, B657, B677, B685, B689, B717, B720, B729;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      560: goto B560;
      570: goto B570;
      573: goto B573;
      579: goto B579;
      586: goto B586;
      592: goto B592;
      598: goto B598;
      601: goto B601;
      612: goto B612;
      618: goto B618;
      633: goto B633;
      638: goto B638;
      646: goto B646;
      657: goto B657;
      677: goto B677;
      685: goto B685;
      689: goto B689;
      717: goto B717;
      720: goto B720;
      729: goto B729;
    else D.Trap('invalid continuation') end;
  B560:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Bytes[D.ByteIndex(v2,0)];
    v4 := Ord(v3 <> 4);
    if v4=0 then begin D.Step(573); goto B573 end else begin D.Step(570); goto B570 end;
  B570:
    D.Trap('TRAP 72');
    Exit;
  B573:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (3));
    D.ResultWord(v2);
    PC := 579;
    D.Invoke(D.Target(1),2);
    Exit;
  B579:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (11));
    D.ResultWord(v2);
    D.ResultWord(15);
    PC := 586;
    D.Invoke(D.Target(2),1);
    Exit;
  B586:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 592;
    D.Invoke(D.Target(2),3);
    Exit;
  B592:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 22);
    if v2=0 then begin D.Step(612); goto B612 end else begin D.Step(598); goto B598 end;
  B598:
    PC := 601;
    D.Invoke(D.Target(2),7);
    Exit;
  B601:
    v1 := D.Pool()+2;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(33);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 612;
    D.Invoke(D.Target(5),3);
    Exit;
  B612:
    v1 := D.Global(3);
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 618;
    D.Invoke(D.Target(2),3);
    Exit;
  B618:
    v1 := D.Global(4);
    v2 := D.Global(5);
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Global(3)];
    v5 := LongInt(Int64(v4) + (1));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v5);
    D.ResultWord(4);
    PC := 633;
    D.Invoke(D.Target(4),3);
    Exit;
  B633:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 638;
    D.Invoke(D.Target(2),3);
    Exit;
  B638:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Global(5)];
    if (0<0) or (0>v2) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(0))];
    D.ResultWord(v3);
    PC := 646;
    D.Invoke(D.Target(2),5);
    Exit;
  B646:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Global(3)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(677); goto B677 end else begin D.Step(657); goto B657 end;
  B657:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Global(5)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Global(4)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Global(5)];
    if (v5<0) or (v5>v6) then D.Trap('range');
    v7 := D.Words[D.Check(Int64(v4)+(v5))];
    v8 := -(v7);
    D.Words[D.Check(Int64(v1)+(v2))] := v8;
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := LongInt(Int64(v9) + (1));
    D.Words[D.Check(D.Frame^+5)] := v10;
    v11 := D.Words[D.Check(D.Frame^+6)];
    v12 := Ord(v10 > v11);
    if v12=0 then begin D.Step(657); goto B657 end else begin D.Step(677); goto B677 end;
  B677:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Bytes[D.ByteIndex(v2,0)];
    D.ResultWord(v3);
    PC := 685;
    D.Invoke(D.Target(1),9);
    Exit;
  B685:
    v1 := D.Argument();
    D.RestoreValues(v1);
    PC := 689;
    D.Invoke(D.Target(2),3);
    Exit;
  B689:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Global(5)];
    if (0<0) or (0>v2) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+(0))] := v3;
    v4 := D.Token(0,5);
    D.Words[D.ExternalAddress(D.Target(1),3)] := v4;
    v5 := D.Token(0,6);
    D.Words[D.ExternalAddress(D.Target(1),2)] := v5;
    v6 := D.Token(0,4);
    D.Words[D.ExternalAddress(D.Target(1),4)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v7);
    PC := 717;
    D.Invoke(D.Target(1),14);
    Exit;
  B717:
    PC := 720;
    D.Invoke(D.Target(2),7);
    Exit;
  B720:
    v1 := D.Global(4);
    v2 := D.Global(5);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(4);
    PC := 729;
    D.Invoke(D.Target(4),3);
    Exit;
  B729:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B730;
  var v1, v2: LongInt;
  begin
    case PC of
      730: goto B730;
    else D.Trap('invalid continuation') end;
  B730:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+0)] := 2147483520;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B735, B740;
  var v1, v2: LongInt;
  begin
    case PC of
      735: goto B735;
      740: goto B740;
    else D.Trap('invalid continuation') end;
  B735:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 740;
    D.Invoke(D.Target(1),1);
    Exit;
  B740:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B741, B770, B774, B779, B788, B797, B808, B826, B828, B844, B848, B857, B866, B870, B874, B889, B893;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      741: goto B741;
      770: goto B770;
      774: goto B774;
      779: goto B779;
      788: goto B788;
      797: goto B797;
      808: goto B808;
      826: goto B826;
      828: goto B828;
      844: goto B844;
      848: goto B848;
      857: goto B857;
      866: goto B866;
      870: goto B870;
      874: goto B874;
      889: goto B889;
      893: goto B893;
    else D.Trap('invalid continuation') end;
  B741:
    D.Reserve(7);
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
    v7 := D.Reserve(78);
    D.Words[D.Check(D.Frame^+8)] := v7;
    v8 := D.Global(4);
    v9 := D.Global(5);
    v10 := -(1);
    D.Words[D.Check(Int64(v9)+0)] := v10;
    D.Words[D.Check(Int64(v8)+0)] := 2147483520;
    v11 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v11);
    PC := 770;
    D.Invoke(D.Target(5),1);
    Exit;
  B770:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    if v1=0 then begin D.Step(870); goto B870 end else begin D.Step(774); goto B774 end;
  B774:
    v1 := D.Words[D.Global(4)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(866); goto B866 end else begin D.Step(779); goto B779 end;
  B779:
    D.Words[D.Check(D.Frame^+9)] := 0;
    v1 := D.Words[D.Global(5)];
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(857); goto B857 end else begin D.Step(788); goto B788 end;
  B788:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Global(5)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v2))];
    v5 := Ord(v4 > 0);
    if v5=0 then begin D.Step(848); goto B848 end else begin D.Step(797); goto B797 end;
  B797:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Global(5)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v2))];
    v5 := D.Bytes[D.ByteIndex(v4,0)];
    v6 := Ord(v5 = 5);
    if v6=0 then begin D.Step(828); goto B828 end else begin D.Step(808); goto B808 end;
  B808:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Global(5)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := LongInt(Int64(v1) + (v2));
    v5 := D.Words[D.Global(4)];
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := D.Words[D.Global(5)];
    if (v6<0) or (v6>v7) then D.Trap('range');
    v8 := D.Words[D.Check(Int64(v5)+(v6))];
    v9 := D.Words[D.Check(Int64(v8)+1)];
    v10 := LongInt(Int64(v9) * (3));
    v11 := LongInt(Int64(v10) + (3));
    D.ResultWord(v4);
    D.ResultWord(v11);
    PC := 826;
    D.Invoke(D.Target(4),2);
    Exit;
  B826:
    begin D.Step(848); goto B848 end;
  B828:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Global(5)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := LongInt(Int64(v1) + (v2));
    D.ResultWord(v4);
    D.SaveValues();
    v5 := D.Words[D.Global(4)];
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := D.Words[D.Global(5)];
    if (v6<0) or (v6>v7) then D.Trap('range');
    v8 := D.Words[D.Check(Int64(v5)+(v6))];
    v9 := D.Bytes[D.ByteIndex(v8,0)];
    D.ResultWord(v9);
    PC := 844;
    D.Invoke(D.Target(1),9);
    Exit;
  B844:
    v1 := D.Argument();
    D.RestoreValues(v1);
    PC := 848;
    D.Invoke(D.Target(4),2);
    Exit;
  B848:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(788); goto B788 end else begin D.Step(857); goto B857 end;
  B857:
    v1 := D.Global(4);
    v2 := D.Global(5);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(4);
    PC := 866;
    D.Invoke(D.Target(4),3);
    Exit;
  B866:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 870;
    D.Invoke(D.Target(5),4);
    Exit;
  B870:
    D.ResultWord(4);
    PC := 874;
    D.Invoke(D.Target(1),10);
    Exit;
  B874:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := LongInt(Int64(v1) + (11));
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ForwardWords(v2,v3,4);
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := LongInt(Int64(v4) + (11));
    D.Bytes[D.ByteIndex(v5,15)] := Byte(0);
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v6);
    PC := 889;
    D.Enter(2,D.Frame^);
    Exit;
  B889:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 893;
    D.Invoke(D.Target(5),2);
    Exit;
  B893:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B895, B913, B916, B920, B924, B933, B937, B944, B946, B955, B961, B964, B971, B982, B995, B1004, B1010, B1039, B1047, B1054, B1063, B1067, B1072, B1075, B1084, B1088;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      895: goto B895;
      913: goto B913;
      916: goto B916;
      920: goto B920;
      924: goto B924;
      933: goto B933;
      937: goto B937;
      944: goto B944;
      946: goto B946;
      955: goto B955;
      961: goto B961;
      964: goto B964;
      971: goto B971;
      982: goto B982;
      995: goto B995;
      1004: goto B1004;
      1010: goto B1010;
      1039: goto B1039;
      1047: goto B1047;
      1054: goto B1054;
      1063: goto B1063;
      1067: goto B1067;
      1072: goto B1072;
      1075: goto B1075;
      1084: goto B1084;
      1088: goto B1088;
    else D.Trap('invalid continuation') end;
  B895:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(30);
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Reserve(78);
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Bytes[D.ByteIndex(v4,0)];
    v6 := Ord(v5 <> 4);
    if v6=0 then begin D.Step(916); goto B916 end else begin D.Step(913); goto B913 end;
  B913:
    D.Trap('TRAP 72');
    Exit;
  B916:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 920;
    D.Invoke(D.Target(5),1);
    Exit;
  B920:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+10)] := v1;
    if v1=0 then begin D.Step(937); goto B937 end else begin D.Step(924); goto B924 end;
  B924:
    v1 := D.Global(4);
    v2 := D.Global(5);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(4);
    PC := 933;
    D.Invoke(D.Target(4),3);
    Exit;
  B933:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 937;
    D.Invoke(D.Target(5),4);
    Exit;
  B937:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (11));
    D.ResultWord(v2);
    D.ResultWord(15);
    PC := 944;
    D.Invoke(D.Target(2),2);
    Exit;
  B944:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 946;
    D.Enter(11,D.Frame^);
    Exit;
  B946:
    D.Words[D.Check(D.Frame^+5)] := 22;
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 955;
    D.Invoke(D.Target(2),4);
    Exit;
  B955:
    v1 := D.Global(3);
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 961;
    D.Invoke(D.Target(2),4);
    Exit;
  B961:
    PC := 964;
    D.Invoke(D.Target(2),6);
    Exit;
  B964:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Global(3)];
    v3 := LongInt(Int64(v1) + (v2));
    D.ResultWord(v3);
    PC := 971;
    D.Invoke(D.Target(2),5);
    Exit;
  B971:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Global(3)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(1063); goto B1063 end else begin D.Step(982); goto B982 end;
  B982:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Global(5)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v2))];
    D.Words[D.Check(D.Frame^+4)] := v4;
    v5 := D.Bytes[D.ByteIndex(v4,0)];
    v6 := Ord(v5 = 5);
    if v6=0 then begin D.Step(1004); goto B1004 end else begin D.Step(995); goto B995 end;
  B995:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := LongInt(Int64(v2) * (3));
    v4 := LongInt(Int64(3) + (v3));
    D.Words[D.Check(D.Frame^+6)] := v4;
    begin D.Step(1039); goto B1039 end;
  B1004:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    D.ResultWord(v2);
    PC := 1010;
    D.Invoke(D.Target(1),9);
    Exit;
  B1010:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ForwardWords(v2,v3,v4);
    v5 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+4)] := v5;
    v6 := D.Token(0,7);
    D.Words[D.ExternalAddress(D.Target(1),3)] := v6;
    v7 := D.Token(0,8);
    D.Words[D.ExternalAddress(D.Target(1),2)] := v7;
    v8 := D.Token(0,4);
    D.Words[D.ExternalAddress(D.Target(1),4)] := v8;
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v9);
    PC := 1039;
    D.Invoke(D.Target(1),14);
    Exit;
  B1039:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Global(5)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.SaveValues();
    PC := 1047;
    D.Invoke(D.Target(2),6);
    Exit;
  B1047:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := D.Argument();
    D.Words[D.Check(Int64(v4)+(v3))] := v2;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 1054;
    D.Invoke(D.Target(2),4);
    Exit;
  B1054:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(982); goto B982 end else begin D.Step(1063); goto B1063 end;
  B1063:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 1067;
    D.Invoke(D.Target(2),5);
    Exit;
  B1067:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1072;
    D.Invoke(D.Target(2),4);
    Exit;
  B1072:
    PC := 1075;
    D.Invoke(D.Target(2),7);
    Exit;
  B1075:
    v1 := D.Global(4);
    v2 := D.Global(5);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(4);
    PC := 1084;
    D.Invoke(D.Target(4),3);
    Exit;
  B1084:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 1088;
    D.Invoke(D.Target(5),2);
    Exit;
  B1088:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B1089;
  var v1, v2: LongInt;
  begin
    case PC of
      1089: goto B1089;
    else D.Trap('invalid continuation') end;
  B1089:
    D.Words[D.Global(4)] := 2147483520;
    v1 := -(1);
    D.Words[D.Global(5)] := v1;
    v2 := -(1);
    D.Words[D.Global(2)] := v2;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    56..56: Routine4;
    58..121: Routine6;
    122..288: Routine5;
    289..300: Routine7;
    311..384: Routine8;
    388..425: Routine10;
    426..547: Routine9;
    548..559: Routine11;
    560..729: Routine2;
    730..730: Routine12;
    735..740: Routine13;
    741..893: Routine1;
    895..1088: Routine3;
    1089..1089: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

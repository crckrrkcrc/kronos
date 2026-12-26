unit ExAot31_mx;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from mx/mx.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init31(var Image: TCodeModule);
procedure Run31(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init31(var Image: TCodeModule);
  const DataBytes: array[0..575] of Byte = (
    109,120,0,0,37,52,100,58,32,37,45,55,50,46,55,50,115,92,110,0,34,37,115,34,58,32,0,0,92,110,0,0,
    243,204,201,219,203,207,205,32,205,206,207,199,207,32,207,219,201,194,207,203,92,110,0,0,92,110,0,0,101,114,114,111,
    114,115,58,32,37,100,32,32,108,105,110,101,115,32,37,100,32,32,32,116,105,109,101,32,32,37,36,50,100,99,112,32,
    43,32,37,36,50,100,105,111,92,110,0,0,42,42,42,32,34,37,115,34,32,32,101,114,114,111,114,115,58,32,37,100,
    32,42,42,42,92,110,0,0,108,105,110,101,115,32,37,100,32,32,32,116,105,109,101,32,32,37,36,50,100,99,112,32,
    43,32,37,36,50,100,105,111,32,32,0,0,32,32,32,34,37,115,46,37,115,34,0,0,115,121,109,0,32,32,32,34,
    37,115,46,37,115,34,32,37,100,32,119,111,114,100,115,0,99,111,100,0,92,110,0,0,45,45,45,45,45,45,45,45,
    45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,
    45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,92,110,0,0,0,
    102,105,108,101,115,32,37,100,32,32,108,105,110,101,115,32,37,100,32,32,116,105,109,101,32,99,112,117,37,36,50,100,
    58,37,36,50,100,32,32,105,111,37,36,50,100,58,37,36,50,100,32,32,115,112,101,101,100,32,37,100,32,108,47,109,
    0,0,0,0,32,32,99,111,100,101,32,37,100,32,119,111,114,100,115,0,92,110,0,0,92,114,0,0,37,115,46,115,
    121,109,92,114,0,0,0,0,92,114,0,0,37,100,92,114,0,0,0,0,42,37,100,42,32,37,115,32,32,37,100,0,
    37,115,32,32,37,100,0,0,37,115,32,91,37,100,44,37,115,93,32,34,37,115,34,92,110,0,0,0,37,115,32,32,
    37,100,0,0,46,109,0,0,109,120,70,76,65,71,83,0,109,120,79,85,84,0,0,0,109,120,84,69,88,84,0,0,
    109,120,69,82,82,76,73,77,0,0,0,0,109,120,67,80,85,0,0,0,168,4,0,0,52,0,0,0,146,0,0,0,
    151,0,0,0,240,0,0,0,3,1,0,0,183,1,0,0,34,2,0,0,97,2,0,0,115,2,0,0,253,2,0,0,
    152,3,0,0,220,3,0,0,18,0,0,0,20,0,0,0,5,0,0,0,8,0,0,0,2,0,0,0,64,0,0,0);

  begin with Image do begin
    Name := 'mx'; Path := Name+'.pas';
    Pool := 125; Procs := 13; Code := Procs;
    Multi := 3; Extra := 92;
    Globals := 38; SetLength(Imports,10);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 22;
    Imports[1].Target := 52;
    Imports[2].Target := 30;
    Imports[3].Target := 45;
    Imports[4].Target := 46;
    Imports[5].Target := 43;
    Imports[6].Target := 36;
    Imports[7].Target := 41;
    Imports[8].Target := 7;
    Imports[9].Target := 34;
  end end;

procedure Run31(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B52, B67, B69, B75, B83, B88, B97, B102, B121, B143;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      52: goto B52;
      67: goto B67;
      69: goto B69;
      75: goto B75;
      83: goto B83;
      88: goto B88;
      97: goto B97;
      102: goto B102;
      121: goto B121;
      143: goto B143;
    else D.Trap('invalid continuation') end;
  B52:
    D.SaveValues();
    D.Reserve(1);
    v1 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(255);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 67;
    D.Invoke(D.Target(1),3);
    Exit;
  B67:
    D.Words[D.Check(D.Frame^+9)] := 0;
    begin D.Step(69); goto B69 end;
  B69:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 < 71);
    if v2=0 then begin D.Step(88); goto B88 end else begin D.Step(75); goto B75 end;
  B75:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    if v3=0 then begin D.Step(88); goto B88 end else begin D.Step(83); goto B83 end;
  B83:
    v1 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(69); goto B69 end;
  B88:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v2) + (1));
    if (v3<0) or (v3>255) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v3)] := Byte(0);
    begin D.Step(97); goto B97 end;
  B97:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(121); goto B121 end else begin D.Step(102); goto B102 end;
  B102:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := LongInt(Int64(v4) - (1));
    if (v5<0) or (v5>255) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v3,v5)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v6);
    v7 := D.Check(D.Frame^+9);
    Dec(D.Words[D.Check(v7)],1);
    begin D.Step(97); goto B97 end;
  B121:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    if (v2<0) or (v2>255) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(36);
    v3 := D.Pool()+1;
    v4 := D.Reserve(0);
    v5 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v5);
    v6 := D.Words[D.Check(D.Frame^+8)];
    D.Store(v6);
    D.ResultWord(v3);
    D.ResultWord(15);
    D.ResultWord(v4);
    D.ResultWord(1);
    PC := 143;
    D.Invoke(D.Target(3),12);
    Exit;
  B143:
    D.Release(2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B146;
  var v1, v2: LongInt;
  begin
    case PC of
      146: goto B146;
    else D.Trap('invalid continuation') end;
  B146:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+2)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B151, B157, B163, B165, B177, B179, B186, B196, B205, B210, B226, B233, B235, B239;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      151: goto B151;
      157: goto B157;
      163: goto B163;
      165: goto B165;
      177: goto B177;
      179: goto B179;
      186: goto B186;
      196: goto B196;
      205: goto B205;
      210: goto B210;
      226: goto B226;
      233: goto B233;
      235: goto B235;
      239: goto B239;
    else D.Trap('invalid continuation') end;
  B151:
    D.SaveValues();
    v1 := D.Words[D.Global(8)];
    v2 := D.Words[D.Global(9)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(239); goto B239 end else begin D.Step(157); goto B157 end;
  B157:
    v1 := D.Global(8);
    Inc(D.Words[D.Check(v1)],1);
    PC := 163;
    D.Invoke(D.Target(6),7);
    Exit;
  B163:
    v1 := D.Argument();
    if v1=0 then begin D.Step(179); goto B179 end else begin D.Step(165); goto B165 end;
  B165:
    v1 := D.Pool()+5;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(2)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 177;
    D.Invoke(D.Target(3),12);
    Exit;
  B177:
    D.Release(1);
    begin D.Step(179); goto B179 end;
  B179:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 186;
    D.Invoke(D.Target(3),12);
    Exit;
  B186:
    v1 := D.Pool()+7;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 196;
    D.Invoke(D.Target(3),12);
    Exit;
  B196:
    v1 := D.Words[D.Check(D.Frame^-4)];
    v2 := D.Words[D.Check(D.Frame^-3)];
    v3 := D.Words[D.Check(D.Frame^-1)];
    v4 := D.Words[D.Check(D.Frame^-2)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 205;
    D.Enter(1,D.Frame^);
    Exit;
  B205:
    v1 := D.Words[D.Global(8)];
    v2 := D.Words[D.Global(9)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(239); goto B239 end else begin D.Step(210); goto B210 end;
  B210:
    v1 := D.Words[D.Global(6)];
    v2 := D.Token(0,2);
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Pool()+8;
    v4 := -(1);
    D.ResultWord(v3);
    D.ResultWord(22);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 226;
    D.Invoke(D.Target(3),12);
    Exit;
  B226:
    D.ResultWord(43);
    D.ResultWord(100);
    PC := 233;
    D.Invoke(D.Target(7),3);
    Exit;
  B233:
    v1 := D.Argument();
    if v1=0 then begin D.Step(239); goto B239 end else begin D.Step(235); goto B235 end;
  B235:
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B239:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B240, B248, B258;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      240: goto B240;
      248: goto B248;
      258: goto B258;
    else D.Trap('invalid continuation') end;
  B240:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 248;
    D.Invoke(D.Target(2),5);
    Exit;
  B248:
    v1 := D.Pool()+14;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 258;
    D.Invoke(D.Target(2),5);
    Exit;
  B258:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B259, B297, B316, B324, B327, B344, B347, B351, B356, B373, B381, B399, B403, B426, B428, B438;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      259: goto B259;
      297: goto B297;
      316: goto B316;
      324: goto B324;
      327: goto B327;
      344: goto B344;
      347: goto B347;
      351: goto B351;
      356: goto B356;
      373: goto B373;
      381: goto B381;
      399: goto B399;
      403: goto B403;
      426: goto B426;
      428: goto B428;
      438: goto B438;
    else D.Trap('invalid continuation') end;
  B259:
    v1 := D.Global(13);
    v2 := D.Words[D.Global(12)];
    Inc(D.Words[D.Check(v1)],v2);
    v3 := D.Global(15);
    v4 := D.Words[D.Global(14)];
    Inc(D.Words[D.Check(v3)],v4);
    v5 := D.Global(11);
    v6 := D.Words[D.Global(10)];
    Inc(D.Words[D.Check(v5)],v6);
    v7 := D.Global(16);
    Inc(D.Words[D.Check(v7)],1);
    v8 := D.Global(17);
    v9 := D.ExternalWord(D.Target(8),8);
    Inc(D.Words[D.Check(v8)],v9);
    v10 := D.Words[D.Global(12)];
    v11 := KronosDivide(v10,1000,kdDiv);
    D.Words[D.Global(12)] := v11;
    v12 := D.Words[D.Global(14)];
    v13 := KronosDivide(v12,1000,kdDiv);
    D.Words[D.Global(14)] := v13;
    v14 := D.Words[D.Global(8)];
    v15 := Ord(v14 > 0);
    if v15=0 then begin D.Step(347); goto B347 end else begin D.Step(297); goto B297 end;
  B297:
    v1 := D.Pool()+15;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(8)];
    D.Store(v3);
    v4 := D.Words[D.Global(10)];
    D.Store(v4);
    v5 := D.Words[D.Global(12)];
    D.Store(v5);
    v6 := D.Words[D.Global(14)];
    D.Store(v6);
    D.ResultWord(v1);
    D.ResultWord(46);
    D.ResultWord(v2);
    D.ResultWord(3);
    PC := 316;
    D.Invoke(D.Target(2),5);
    Exit;
  B316:
    D.Release(4);
    v1 := D.ExternalWord(D.Target(3),7);
    D.ResultWord(v1);
    PC := 324;
    D.Invoke(D.Target(3),6);
    Exit;
  B324:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(438); goto B438 end else begin D.Step(327); goto B327 end;
  B327:
    v1 := D.Pool()+27;
    v2 := D.Reserve(0);
    v3 := D.ExternalWord(D.Target(8),6);
    D.Store(v3);
    v4 := D.Words[D.Global(8)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(26);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 344;
    D.Invoke(D.Target(3),12);
    Exit;
  B344:
    D.Release(2);
    D.ReturnFrame();
    Exit;
  B347:
    v1 := D.Words[D.Global(12)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(356); goto B356 end else begin D.Step(351); goto B351 end;
  B351:
    D.Words[D.Global(12)] := 1;
    v1 := D.Global(14);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(356); goto B356 end;
  B356:
    v1 := D.Pool()+34;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(10)];
    D.Store(v3);
    v4 := D.Words[D.Global(12)];
    D.Store(v4);
    v5 := D.Words[D.Global(14)];
    D.Store(v5);
    D.ResultWord(v1);
    D.ResultWord(34);
    D.ResultWord(v2);
    D.ResultWord(2);
    PC := 373;
    D.Invoke(D.Target(2),5);
    Exit;
  B373:
    D.Release(3);
    v1 := D.ExternalWord(D.Target(8),7);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(403); goto B403 end else begin D.Step(381); goto B381 end;
  B381:
    v1 := D.Pool()+43;
    v2 := D.Reserve(0);
    v3 := D.ExternalWord(D.Target(8),6);
    D.Store(v3);
    v4 := D.Pool()+46;
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(10);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 399;
    D.Invoke(D.Target(2),5);
    Exit;
  B399:
    D.Release(2);
    begin D.Step(428); goto B428 end;
  B403:
    v1 := D.Pool()+47;
    v2 := D.Reserve(0);
    v3 := D.ExternalWord(D.Target(8),6);
    D.Store(v3);
    v4 := D.Pool()+52;
    D.Store(v4);
    v5 := D.ExternalWord(D.Target(8),8);
    D.Store(v5);
    D.ResultWord(v1);
    D.ResultWord(19);
    D.ResultWord(v2);
    D.ResultWord(2);
    PC := 426;
    D.Invoke(D.Target(2),5);
    Exit;
  B426:
    D.Release(3);
    begin D.Step(428); goto B428 end;
  B428:
    v1 := D.Pool()+53;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 438;
    D.Invoke(D.Target(2),5);
    Exit;
  B438:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B439, B456, B458, B469, B512, B520, B533, B535, B545;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      439: goto B439;
      456: goto B456;
      458: goto B458;
      469: goto B469;
      512: goto B512;
      520: goto B520;
      533: goto B533;
      535: goto B535;
      545: goto B545;
    else D.Trap('invalid continuation') end;
  B439:
    v1 := D.Words[D.Global(13)];
    v2 := KronosDivide(v1,1000,kdDiv);
    D.Words[D.Global(13)] := v2;
    v3 := D.Words[D.Global(15)];
    v4 := KronosDivide(v3,1000,kdDiv);
    D.Words[D.Global(15)] := v4;
    v5 := D.Words[D.Global(13)];
    v6 := Ord(v5 <= 0);
    if v6=0 then begin D.Step(458); goto B458 end else begin D.Step(456); goto B456 end;
  B456:
    D.Words[D.Global(13)] := 1;
    begin D.Step(458); goto B458 end;
  B458:
    v1 := D.Pool()+54;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(69);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 469;
    D.Invoke(D.Target(2),5);
    Exit;
  B469:
    v1 := D.Pool()+72;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(16)];
    D.Store(v3);
    v4 := D.Words[D.Global(11)];
    D.Store(v4);
    v5 := D.Words[D.Global(13)];
    v6 := KronosDivide(v5,60,kdDiv);
    D.Store(v6);
    v7 := D.Words[D.Global(13)];
    v8 := KronosDivide(v7,60,kdMod);
    D.Store(v8);
    v9 := D.Words[D.Global(15)];
    v10 := KronosDivide(v9,60,kdDiv);
    D.Store(v10);
    v11 := D.Words[D.Global(15)];
    v12 := KronosDivide(v11,60,kdMod);
    D.Store(v12);
    v13 := D.Words[D.Global(11)];
    v14 := LongInt(Int64(v13) * (60));
    v15 := D.Words[D.Global(13)];
    if v15=0 then D.Trap('division by zero');
    v16 := KronosDivide(v14,v15,kdDiv);
    D.Store(v16);
    D.ResultWord(v1);
    D.ResultWord(64);
    D.ResultWord(v2);
    D.ResultWord(6);
    PC := 512;
    D.Invoke(D.Target(2),5);
    Exit;
  B512:
    D.Release(7);
    v1 := D.Words[D.Global(17)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(535); goto B535 end else begin D.Step(520); goto B520 end;
  B520:
    v1 := D.Pool()+89;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(17)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(15);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 533;
    D.Invoke(D.Target(2),5);
    Exit;
  B533:
    D.Release(1);
    begin D.Step(535); goto B535 end;
  B535:
    v1 := D.Pool()+93;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 545;
    D.Invoke(D.Target(2),5);
    Exit;
  B545:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B546, B554, B558, B561, B569, B574, B577, B580, B590, B594, B606, B608;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      546: goto B546;
      554: goto B554;
      558: goto B558;
      561: goto B561;
      569: goto B569;
      574: goto B574;
      577: goto B577;
      580: goto B580;
      590: goto B590;
      594: goto B594;
      606: goto B606;
      608: goto B608;
    else D.Trap('invalid continuation') end;
  B546:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(384) shr (v1 and 31)));
    if v2=0 then begin D.Step(561); goto B561 end else begin D.Step(554); goto B554 end;
  B554:
    D.ResultWord(2);
    PC := 558;
    D.Invoke(D.Target(5),5);
    Exit;
  B558:
    v1 := D.Words[D.Global(12)];
    v2 := D.Argument();
    v3 := LongInt(Int64(v2) - (v1));
    D.Words[D.Global(12)] := v3;
    begin D.Step(561); goto B561 end;
  B561:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 569;
    D.Invoke(D.Target(10),1);
    Exit;
  B569:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 4);
    if v2=0 then begin D.Step(608); goto B608 end else begin D.Step(574); goto B574 end;
  B574:
    PC := 577;
    D.Invoke(D.Target(6),7);
    Exit;
  B577:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(608); goto B608 end else begin D.Step(580); goto B580 end;
  B580:
    v1 := D.Pool()+94;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 590;
    D.Invoke(D.Target(2),5);
    Exit;
  B590:
    D.ResultWord(0);
    PC := 594;
    D.Invoke(D.Target(2),13);
    Exit;
  B594:
    v1 := D.Pool()+95;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 606;
    D.Invoke(D.Target(2),5);
    Exit;
  B606:
    D.Release(1);
    begin D.Step(608); goto B608 end;
  B608:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B609, B617, B621, B622, B626;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      609: goto B609;
      617: goto B617;
      621: goto B621;
      622: goto B622;
      626: goto B626;
    else D.Trap('invalid continuation') end;
  B609:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v4 = 4);
    if v5=0 then begin D.Step(622); goto B622 end else begin D.Step(617); goto B617 end;
  B617:
    D.ResultWord(2);
    PC := 621;
    D.Invoke(D.Target(5),5);
    Exit;
  B621:
    v1 := D.Argument();
    D.Words[D.Global(12)] := v1;
    begin D.Step(622); goto B622 end;
  B622:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 626;
    D.Invoke(D.Target(10),2);
    Exit;
  B626:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B627, B634, B644, B647, B650, B660, B664, B676, B678, B683, B715, B719, B748, B750, B764;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      627: goto B627;
      634: goto B634;
      644: goto B644;
      647: goto B647;
      650: goto B650;
      660: goto B660;
      664: goto B664;
      676: goto B676;
      678: goto B678;
      683: goto B683;
      715: goto B715;
      719: goto B719;
      748: goto B748;
      750: goto B750;
      764: goto B764;
    else D.Trap('invalid continuation') end;
  B627:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(7)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    PC := 634;
    D.IndirectCall();
    Exit;
  B634:
    v1 := D.Global(10);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(10)];
    v3 := v2 and (63);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(764); goto B764 end else begin D.Step(644); goto B644 end;
  B644:
    PC := 647;
    D.Invoke(D.Target(6),7);
    Exit;
  B647:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(678); goto B678 end else begin D.Step(650); goto B650 end;
  B650:
    v1 := D.Pool()+98;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 660;
    D.Invoke(D.Target(2),5);
    Exit;
  B660:
    D.ResultWord(0);
    PC := 664;
    D.Invoke(D.Target(2),13);
    Exit;
  B664:
    v1 := D.Pool()+99;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(10)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 676;
    D.Invoke(D.Target(2),5);
    Exit;
  B676:
    D.Release(1);
    begin D.Step(678); goto B678 end;
  B678:
    v1 := D.Words[D.Global(8)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(719); goto B719 end else begin D.Step(683); goto B683 end;
  B683:
    v1 := D.Reserve(3);
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Global(18)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 79;
    v4 := D.Pool()+101;
    D.ResultWord(v4);
    D.ResultWord(11);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Global(8)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    v7 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v5)+1)] := v7;
    v8 := D.Words[D.Global(10)];
    D.Words[D.Check(Int64(v5)+2)] := v8;
    D.RestoreValues(v5);
    D.ResultWord(2);
    PC := 715;
    D.Invoke(D.Target(1),4);
    Exit;
  B715:
    D.Release(5);
    begin D.Step(750); goto B750 end;
  B719:
    v1 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Global(18)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 79;
    v4 := D.Pool()+104;
    D.ResultWord(v4);
    D.ResultWord(6);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    v7 := D.Words[D.Global(10)];
    D.Words[D.Check(Int64(v5)+1)] := v7;
    D.RestoreValues(v5);
    D.ResultWord(1);
    PC := 748;
    D.Invoke(D.Target(1),4);
    Exit;
  B748:
    D.Release(4);
    begin D.Step(750); goto B750 end;
  B750:
    v1 := D.ExternalWord(D.Target(6),1);
    v2 := D.Check(Int64(v1)+22);
    v3 := D.Words[D.Global(18)];
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(v3);
    D.ResultWord(79);
    D.ResultWord(1);
    PC := 764;
    D.Invoke(D.Target(6),4);
    Exit;
  B764:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B765, B777, B780, B801, B803, B832, B848, B857, B883, B891, B894, B896, B900, B903, B907, B915, B918, B919;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      765: goto B765;
      777: goto B777;
      780: goto B780;
      801: goto B801;
      803: goto B803;
      832: goto B832;
      848: goto B848;
      857: goto B857;
      883: goto B883;
      891: goto B891;
      894: goto B894;
      896: goto B896;
      900: goto B900;
      903: goto B903;
      907: goto B907;
      915: goto B915;
      918: goto B918;
      919: goto B919;
    else D.Trap('invalid continuation') end;
  B765:
    D.Reserve(1);
    D.Words[D.Global(8)] := 0;
    D.Words[D.Global(10)] := 0;
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Global(7)] := v2;
    PC := 777;
    D.Invoke(D.Target(6),7);
    Exit;
  B777:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(803); goto B803 end else begin D.Step(780); goto B780 end;
  B780:
    v1 := D.Pool()+106;
    v2 := D.Reserve(0);
    v3 := D.ExternalWord(D.Target(8),3);
    D.Store(v3);
    v4 := D.Words[D.Global(3)];
    D.Store(v4);
    v5 := D.Words[D.Global(5)];
    D.Store(v5);
    v6 := D.Words[D.Global(2)];
    D.Store(v6);
    D.ResultWord(v1);
    D.ResultWord(17);
    D.ResultWord(v2);
    D.ResultWord(3);
    PC := 801;
    D.Invoke(D.Target(2),5);
    Exit;
  B801:
    D.Release(4);
    begin D.Step(803); goto B803 end;
  B803:
    v1 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Global(18)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 79;
    v4 := D.Pool()+111;
    D.ResultWord(v4);
    D.ResultWord(6);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    v7 := D.Words[D.Global(10)];
    D.Words[D.Check(Int64(v5)+1)] := v7;
    D.RestoreValues(v5);
    D.ResultWord(1);
    PC := 832;
    D.Invoke(D.Target(1),4);
    Exit;
  B832:
    D.Release(4);
    v1 := D.ExternalWord(D.Target(6),1);
    v2 := D.Check(Int64(v1)+22);
    v3 := D.Words[D.Global(18)];
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(v3);
    D.ResultWord(79);
    D.ResultWord(1);
    PC := 848;
    D.Invoke(D.Target(6),4);
    Exit;
  B848:
    v1 := D.Words[D.Global(6)];
    v2 := D.Token(0,9);
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.ResultWord(2);
    PC := 857;
    D.Invoke(D.Target(5),5);
    Exit;
  B857:
    v1 := D.Argument();
    D.Words[D.Global(14)] := v1;
    D.Words[D.Global(12)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Global(6)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Token(0,7);
    D.Words[D.Check(Int64(v2)+1)] := v4;
    v5 := D.Token(0,8);
    v6 := D.Token(0,3);
    v7 := D.Token(0,4);
    v8 := D.Words[D.Global(4)];
    v9 := D.Words[D.Global(3)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 883;
    D.Invoke(D.Target(8),1);
    Exit;
  B883:
    D.Release(2);
    v1 := D.ExternalWord(D.Target(8),7);
    v2 := Ord(v1=0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(894); goto B894 end end else begin D.Step(891); goto B891 end;
  B891:
    v1 := D.Words[D.Global(8)];
    v2 := Ord(v1 > 0);
    D.ResultWord(v2);
    begin D.Step(894); goto B894 end;
  B894:
    v1 := D.Argument();
    if v1=0 then begin D.Step(903); goto B903 end else begin D.Step(896); goto B896 end;
  B896:
    D.ResultWord(2);
    PC := 900;
    D.Invoke(D.Target(5),5);
    Exit;
  B900:
    v1 := D.Words[D.Global(12)];
    v2 := D.Argument();
    v3 := LongInt(Int64(v2) - (v1));
    D.Words[D.Global(12)] := v3;
    begin D.Step(903); goto B903 end;
  B903:
    D.ResultWord(2);
    PC := 907;
    D.Invoke(D.Target(5),5);
    Exit;
  B907:
    v1 := D.Words[D.Global(14)];
    v2 := D.Argument();
    v3 := LongInt(Int64(v2) - (v1));
    v4 := D.Words[D.Global(12)];
    v5 := LongInt(Int64(v3) - (v4));
    D.Words[D.Global(14)] := v5;
    PC := 915;
    D.Invoke(D.Target(6),7);
    Exit;
  B915:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(919); goto B919 end else begin D.Step(918); goto B918 end;
  B918:
    PC := 919;
    D.Enter(5,D.Frame^);
    Exit;
  B919:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B920, B929, B932, B937, B947, B957, B962, B967, B977, B978, B987;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      920: goto B920;
      929: goto B929;
      932: goto B932;
      937: goto B937;
      947: goto B947;
      957: goto B957;
      962: goto B962;
      967: goto B967;
      977: goto B977;
      978: goto B978;
      987: goto B987;
    else D.Trap('invalid continuation') end;
  B920:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 929;
    D.Invoke(D.Target(1),1);
    Exit;
  B929:
    v1 := D.Argument();
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(932); goto B932 end;
  B932:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(962); goto B962 end else begin D.Step(937); goto B937 end;
  B937:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 <> 46);
    if v5=0 then begin D.Step(962); goto B962 end else begin D.Step(947); goto B947 end;
  B947:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 <> 47);
    if v5=0 then begin D.Step(962); goto B962 end else begin D.Step(957); goto B957 end;
  B957:
    v1 := D.Check(D.Frame^+6);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(932); goto B932 end;
  B962:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(978); goto B978 end else begin D.Step(967); goto B967 end;
  B967:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 = 46);
    if v5=0 then begin D.Step(978); goto B978 end else begin D.Step(977); goto B977 end;
  B977:
    D.ReturnFrame();
    Exit;
  B978:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Pool()+113;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(2);
    PC := 987;
    D.Invoke(D.Target(1),2);
    Exit;
  B987:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B988, B1008, B1010, B1012, B1017, B1023, B1026, B1053, B1057, B1060, B1066, B1078, B1084, B1096, B1102, B1108, B1110, B1122, B1128, B1130, B1140, B1149, B1157, B1165, B1175, B1184;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      988: goto B988;
      1008: goto B1008;
      1010: goto B1010;
      1012: goto B1012;
      1017: goto B1017;
      1023: goto B1023;
      1026: goto B1026;
      1053: goto B1053;
      1057: goto B1057;
      1060: goto B1060;
      1066: goto B1066;
      1078: goto B1078;
      1084: goto B1084;
      1096: goto B1096;
      1102: goto B1102;
      1108: goto B1108;
      1110: goto B1110;
      1122: goto B1122;
      1128: goto B1128;
      1130: goto B1130;
      1140: goto B1140;
      1149: goto B1149;
      1157: goto B1157;
      1165: goto B1165;
      1175: goto B1175;
      1184: goto B1184;
    else D.Trap('invalid continuation') end;
  B988:
    D.Reserve(6);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    v1 := -(1);
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.ExternalWord(D.Target(8),4);
    D.Words[D.Global(4)] := v2;
    v3 := D.Pool()+114;
    v4 := D.Check(D.Frame^+4);
    D.ResultWord(v3);
    D.ResultWord(7);
    D.ResultWord(v4);
    PC := 1008;
    D.Invoke(D.Target(7),4);
    Exit;
  B1008:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1096); goto B1096 end else begin D.Step(1010); goto B1010 end;
  B1010:
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(1012); goto B1012 end;
  B1012:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 >= v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(1023); goto B1023 end end else begin D.Step(1017); goto B1017 end;
  B1017:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4=0);
    D.ResultWord(v5);
    begin D.Step(1023); goto B1023 end;
  B1023:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1096); goto B1096 end else begin D.Step(1026); goto B1026 end;
  B1026:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := v4 and not (32);
    D.Words[D.Check(D.Frame^+7)] := v5;
    v6 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v6)],1);
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    if (v8<0) or (v8>v9) then D.Trap('range');
    v10 := D.Bytes[D.ByteIndex(v7,v8)];
    D.Words[D.Check(D.Frame^+8)] := v10;
    v11 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v11)],1);
    v12 := D.Words[D.Check(D.Frame^+7)];
    v13 := Ord(v12 < 65);
    if v13<>0 then begin D.ResultWord(1); begin D.Step(1057); goto B1057 end end else begin D.Step(1053); goto B1053 end;
  B1053:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 > 90);
    D.ResultWord(v2);
    begin D.Step(1057); goto B1057 end;
  B1057:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1096); goto B1096 end else begin D.Step(1060); goto B1060 end;
  B1060:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 = 43);
    if v2=0 then begin D.Step(1078); goto B1078 end else begin D.Step(1066); goto B1066 end;
  B1066:
    v1 := D.Global(4);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v2) - (65));
    if (v3<0) or (v3>31) then D.Trap('range');
    v4 := D.Check(v1);
    if Cardinal(v3)>31 then D.Trap('set element');
    D.Words[v4] := D.Words[v4] or (1 shl v3);
    begin D.Step(1012); goto B1012 end;
  B1078:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 = 45);
    if v2=0 then begin D.Step(1096); goto B1096 end else begin D.Step(1084); goto B1084 end;
  B1084:
    v1 := D.Global(4);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v2) - (65));
    if (v3<0) or (v3>31) then D.Trap('range');
    v4 := D.Check(v1);
    if Cardinal(v3)>31 then D.Trap('set element');
    D.Words[v4] := D.Words[v4] and not (1 shl v3);
    begin D.Step(1012); goto B1012 end;
  B1096:
    D.Words[D.Check(D.Frame^+7)] := 97;
    D.Words[D.Check(D.Frame^+9)] := 122;
    begin D.Step(1102); goto B1102 end;
  B1102:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(45);
    D.ResultWord(v1);
    PC := 1108;
    D.Invoke(D.Target(7),3);
    Exit;
  B1108:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1122); goto B1122 end else begin D.Step(1110); goto B1110 end;
  B1110:
    v1 := D.Global(4);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v2) - (97));
    if (v3<0) or (v3>31) then D.Trap('range');
    v4 := D.Check(v1);
    if Cardinal(v3)>31 then D.Trap('set element');
    D.Words[v4] := D.Words[v4] and not (1 shl v3);
    begin D.Step(1140); goto B1140 end;
  B1122:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(43);
    D.ResultWord(v1);
    PC := 1128;
    D.Invoke(D.Target(7),3);
    Exit;
  B1128:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1140); goto B1140 end else begin D.Step(1130); goto B1130 end;
  B1130:
    v1 := D.Global(4);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v2) - (97));
    if (v3<0) or (v3>31) then D.Trap('range');
    v4 := D.Check(v1);
    if Cardinal(v3)>31 then D.Trap('set element');
    D.Words[v4] := D.Words[v4] or (1 shl v3);
    begin D.Step(1140); goto B1140 end;
  B1140:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1102); goto B1102 end else begin D.Step(1149); goto B1149 end;
  B1149:
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 65;
    D.Words[D.Check(D.Frame^+9)] := 90;
    begin D.Step(1157); goto B1157 end;
  B1157:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) - (65));
    v3 := D.Words[D.Global(4)];
    v4 := Ord((Cardinal(v2)<32) and Odd(Cardinal(v3) shr (v2 and 31)));
    if v4=0 then begin D.Step(1175); goto B1175 end else begin D.Step(1165); goto B1165 end;
  B1165:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>31) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v3);
    v4 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v4)],1);
    begin D.Step(1175); goto B1175 end;
  B1175:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1157); goto B1157 end else begin D.Step(1184); goto B1184 end;
  B1184:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>31) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B1192, B1238, B1248, B1258, B1282, B1293, B1296, B1298, B1307, B1310, B1314, B1315, B1328, B1350, B1354, B1366, B1370, B1371, B1376, B1388, B1391, B1394, B1400, B1401;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      1192: goto B1192;
      1238: goto B1238;
      1248: goto B1248;
      1258: goto B1258;
      1282: goto B1282;
      1293: goto B1293;
      1296: goto B1296;
      1298: goto B1298;
      1307: goto B1307;
      1310: goto B1310;
      1314: goto B1314;
      1315: goto B1315;
      1328: goto B1328;
      1350: goto B1350;
      1354: goto B1354;
      1366: goto B1366;
      1370: goto B1370;
      1371: goto B1371;
      1376: goto B1376;
      1388: goto B1388;
      1391: goto B1391;
      1394: goto B1394;
      1400: goto B1400;
      1401: goto B1401;
    else D.Trap('invalid continuation') end;
  B1192:
    D.Words[D.Global(6)] := 2147483520;
    D.Words[D.Global(19)] := 2147483520;
    v1 := -(1);
    D.Words[D.Global(20)] := v1;
    D.Words[D.Global(21)] := 2147483520;
    v2 := -(1);
    D.Words[D.Global(22)] := v2;
    D.Words[D.Global(23)] := 2147483520;
    v3 := -(1);
    D.Words[D.Global(24)] := v3;
    D.Words[D.Global(11)] := 0;
    D.Words[D.Global(13)] := 0;
    D.Words[D.Global(15)] := 0;
    D.Words[D.Global(17)] := 0;
    D.Words[D.Global(16)] := 0;
    v4 := D.ExternalWord(D.Target(6),1);
    v5 := LongInt(Int64(v4) + (11));
    v6 := D.Global(19);
    D.ResultWord(v5);
    D.ResultWord(3);
    D.ResultWord(v6);
    PC := 1238;
    D.Invoke(D.Target(7),4);
    Exit;
  B1238:
    v1 := D.Argument();
    v2 := D.Pool()+116;
    v3 := D.Global(21);
    D.ResultWord(v2);
    D.ResultWord(5);
    D.ResultWord(v3);
    PC := 1248;
    D.Invoke(D.Target(7),4);
    Exit;
  B1248:
    v1 := D.Argument();
    v2 := D.Pool()+118;
    v3 := D.Global(23);
    D.ResultWord(v2);
    D.ResultWord(6);
    D.ResultWord(v3);
    PC := 1258;
    D.Invoke(D.Target(7),4);
    Exit;
  B1258:
    v1 := D.Argument();
    v2 := D.Reserve(2);
    v3 := D.Words[D.Global(23)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    v4 := D.Words[D.Global(24)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    v5 := D.Words[D.Global(19)];
    v6 := D.Words[D.Global(20)];
    v7 := D.Words[D.Global(21)];
    v8 := D.Words[D.Global(22)];
    v9 := D.Token(0,4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 1282;
    D.Invoke(D.Target(10),3);
    Exit;
  B1282:
    D.Release(2);
    v1 := D.Pool()+120;
    v2 := D.Global(9);
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(v2);
    PC := 1293;
    D.Invoke(D.Target(7),5);
    Exit;
  B1293:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1298); goto B1298 end else begin D.Step(1296); goto B1296 end;
  B1296:
    D.Words[D.Global(9)] := 8;
    begin D.Step(1298); goto B1298 end;
  B1298:
    v1 := D.Pool()+123;
    v2 := D.Global(3);
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(v2);
    PC := 1307;
    D.Invoke(D.Target(7),5);
    Exit;
  B1307:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1314); goto B1314 end else begin D.Step(1310); goto B1310 end;
  B1310:
    v1 := D.ExternalWord(D.Target(8),5);
    D.Words[D.Global(3)] := v1;
    begin D.Step(1314); goto B1314 end;
  B1314:
    PC := 1315;
    D.Enter(12,D.Frame^);
    Exit;
  B1315:
    D.Words[D.Global(25)] := 0;
    v1 := D.ExternalWord(D.Target(7),3);
    D.Words[D.Global(26)] := v1;
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(1388); goto B1388 end else begin D.Step(1328); goto B1328 end;
  B1328:
    v1 := D.Words[D.Global(2)];
    v2 := D.ExternalWord(D.Target(7),2);
    v3 := D.Words[D.Global(25)];
    v4 := D.ExternalWord(D.Target(7),3);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Int64(v3) + (v3));
    v6 := LongInt(Int64(v2) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := D.Words[D.Check(Int64(v6)+1)];
    D.ResultWord(v1);
    D.ResultWord(255);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 1350;
    D.Invoke(D.Target(1),3);
    Exit;
  B1350:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(255);
    PC := 1354;
    D.Enter(11,D.Frame^);
    Exit;
  B1354:
    v1 := D.Global(6);
    v2 := D.Words[D.Global(2)];
    v3 := D.Token(0,4);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(255);
    D.ResultWord(3);
    D.ResultWord(v3);
    PC := 1366;
    D.Invoke(D.Target(10),1);
    Exit;
  B1366:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    if v2=0 then begin D.Step(1376); goto B1376 end else begin D.Step(1370); goto B1370 end;
  B1370:
    PC := 1371;
    D.Enter(10,D.Frame^);
    Exit;
  B1371:
    v1 := D.Global(6);
    D.ResultWord(v1);
    PC := 1376;
    D.Invoke(D.Target(10),2);
    Exit;
  B1376:
    v1 := D.Words[D.Global(25)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Global(25)] := v2;
    v3 := D.Words[D.Global(26)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1328); goto B1328 end else begin D.Step(1388); goto B1388 end;
  B1388:
    PC := 1391;
    D.Invoke(D.Target(6),7);
    Exit;
  B1391:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1401); goto B1401 end else begin D.Step(1394); goto B1394 end;
  B1394:
    v1 := D.Words[D.Global(16)];
    v2 := Ord(v1 > 1);
    if v2=0 then begin D.Step(1401); goto B1401 end else begin D.Step(1400); goto B1400 end;
  B1400:
    PC := 1401;
    D.Enter(6,D.Frame^);
    Exit;
  B1401:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    52..143: Routine1;
    146..146: Routine2;
    151..239: Routine3;
    240..258: Routine4;
    259..438: Routine5;
    439..545: Routine6;
    546..608: Routine7;
    609..626: Routine8;
    627..764: Routine9;
    765..919: Routine10;
    920..987: Routine11;
    988..1184: Routine12;
    1192..1401: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

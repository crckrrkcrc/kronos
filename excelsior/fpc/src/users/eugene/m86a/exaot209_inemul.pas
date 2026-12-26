unit ExAot209_inEmul;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from m86a/inEmul.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init209(var Image: TCodeModule);
procedure Run209(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init209(var Image: TCodeModule);
  const DataBytes: array[0..95] of Byte = (
    105,110,69,109,117,108,0,0,108,105,98,46,97,115,0,0,69,84,67,0,114,0,0,0,82,84,83,32,112,114,111,99,
    101,100,117,114,101,32,34,37,115,34,32,110,111,116,32,102,111,117,110,100,0,0,0,0,0,3,0,0,204,2,0,0,
    244,2,0,0,40,0,0,0,56,0,0,0,67,1,0,0,123,0,0,0,136,0,0,0,231,0,0,0,84,2,0,0);

  begin with Image do begin
    Name := 'inEmul'; Path := Name+'.pas';
    Pool := 14; Procs := 10; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 16; SetLength(Imports,10);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 36;
    Imports[1].Target := 205;
    Imports[2].Target := 212;
    Imports[3].Target := 233;
    Imports[4].Target := 216;
    Imports[5].Target := 227;
    Imports[6].Target := 232;
    Imports[7].Target := 234;
    Imports[8].Target := 231;
    Imports[9].Target := 226;
  end end;

procedure Run209(var PC: Integer; const D: TDirectContext);
  procedure Routine3;
  label B40, B53;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      40: goto B40;
      53: goto B53;
    else D.Trap('invalid continuation') end;
  B40:
    D.SaveValues();
    v1 := D.Words[D.Global(4)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.ExternalWord(D.Target(5),10);
    D.Store(v6);
    D.ResultWord(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 53;
    D.IndirectCall();
    Exit;
  B53:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B56, B61, B101;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      56: goto B56;
      61: goto B61;
      101: goto B101;
    else D.Trap('invalid continuation') end;
  B56:
    D.Reserve(3);
    PC := 61;
    D.Invoke(D.Target(6),2);
    Exit;
  B61:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.ExternalWord(D.Target(6),11);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.ExternalWord(D.Target(6),12);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Check(Int64(v2)+Int64(v3)*7);
    D.Words[D.Check(D.Frame^+5)] := v5;
    D.Words[D.Check(Int64(v5)+0)] := 0;
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v6)+4)] := 0;
    v7 := D.ExternalWord(D.Target(6),2);
    D.Words[D.Check(D.Frame^+6)] := v7;
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    D.Words[D.Check(Int64(v8)+3)] := v10;
    v11 := D.Words[D.Check(D.Frame^+6)];
    Inc(D.Words[D.Check(v11)],1);
    v12 := D.ExternalAddress(D.Target(8),3);
    v13 := D.ExternalAddress(D.Target(8),4);
    v14 := D.Words[D.Check(D.Frame^+6)];
    v15 := D.Words[D.Check(Int64(v14)+0)];
    D.ResultWord(v12);
    D.ResultWord(v13);
    D.ResultWord(v15);
    D.ResultWord(4);
    PC := 101;
    D.Invoke(D.Target(1),10);
    Exit;
  B101:
    v1 := D.ExternalWord(D.Target(8),3);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := D.ExternalWord(D.Target(8),4);
    if (v3<0) or (v3>v4) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v3))] := 2147483520;
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v5)+2)] := 1;
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v6)+5)] := 0;
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v7)+6)] := 0;
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v8);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B123, B128, B129, B135;
  var v1: LongInt;
  begin
    case PC of
      123: goto B123;
      128: goto B128;
      129: goto B129;
      135: goto B135;
    else D.Trap('invalid continuation') end;
  B123:
    v1 := D.ExternalWord(D.Target(10),8);
    if v1=0 then begin D.Step(129); goto B129 end else begin D.Step(128); goto B128 end;
  B128:
    D.ReturnFrame();
    Exit;
  B129:
    v1 := D.ExternalWord(D.Target(10),9);
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B135:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B136, B138, B148, B156, B183, B187, B195, B198, B206, B209, B223, B224, B230;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      136: goto B136;
      138: goto B138;
      148: goto B148;
      156: goto B156;
      183: goto B183;
      187: goto B187;
      195: goto B195;
      198: goto B198;
      206: goto B206;
      209: goto B209;
      223: goto B223;
      224: goto B224;
      230: goto B230;
    else D.Trap('invalid continuation') end;
  B136:
    D.Reserve(1);
    begin D.Step(138); goto B138 end;
  B138:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+9)];
    v8 := Ord(v5 < v7);
    if v8=0 then begin D.Step(230); goto B230 end else begin D.Step(148); goto B148 end;
  B148:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := Ord(v2 >= 4096);
    if v3=0 then begin D.Step(209); goto B209 end else begin D.Step(156); goto B156 end;
  B156:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (7));
    Inc(D.Words[D.Check(v2)],4096);
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := LongInt(Int64(v3) + (8));
    Dec(D.Words[D.Check(v4)],4096);
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+9)];
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+7)];
    v9 := LongInt(Int64(v6) - (v8));
    D.Words[D.Check(D.Frame^+4)] := v9;
    v10 := Ord(v9 > 4096);
    if v10=0 then begin D.Step(187); goto B187 end else begin D.Step(183); goto B183 end;
  B183:
    D.Words[D.Check(D.Frame^+4)] := 4096;
    begin D.Step(187); goto B187 end;
  B187:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(0);
    PC := 195;
    D.Invoke(D.Target(10),16);
    Exit;
  B195:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 198;
    D.Enter(6,v1);
    Exit;
  B198:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 206;
    D.Invoke(D.Target(10),30);
    Exit;
  B206:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 209;
    D.Enter(6,v1);
    Exit;
  B209:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    if (v4<0) or (v4>4095) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v2,v4)];
    v6 := Ord(v5 = 63);
    if v6=0 then begin D.Step(224); goto B224 end else begin D.Step(223); goto B223 end;
  B223:
    D.ReturnFrame();
    Exit;
  B224:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (8));
    Inc(D.Words[D.Check(v2)],1);
    begin D.Step(138); goto B138 end;
  B230:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B231, B243, B246, B254, B281, B285, B293, B296, B304, B307;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      231: goto B231;
      243: goto B243;
      246: goto B246;
      254: goto B254;
      281: goto B281;
      285: goto B285;
      293: goto B293;
      296: goto B296;
      304: goto B304;
      307: goto B307;
    else D.Trap('invalid continuation') end;
  B231:
    D.Reserve(1);
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+9)];
    v8 := Ord(v5 >= v7);
    if v8=0 then begin D.Step(246); goto B246 end else begin D.Step(243); goto B243 end;
  B243:
    D.ResultWord(30);
    D.ReturnFrame();
    Exit;
  B246:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := Ord(v2 >= 4096);
    if v3=0 then begin D.Step(307); goto B307 end else begin D.Step(254); goto B254 end;
  B254:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (7));
    Inc(D.Words[D.Check(v2)],4096);
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := LongInt(Int64(v3) + (8));
    Dec(D.Words[D.Check(v4)],4096);
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+9)];
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+7)];
    v9 := LongInt(Int64(v6) - (v8));
    D.Words[D.Check(D.Frame^+4)] := v9;
    v10 := Ord(v9 > 4096);
    if v10=0 then begin D.Step(285); goto B285 end else begin D.Step(281); goto B281 end;
  B281:
    D.Words[D.Check(D.Frame^+4)] := 4096;
    begin D.Step(285); goto B285 end;
  B285:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(0);
    PC := 293;
    D.Invoke(D.Target(10),16);
    Exit;
  B293:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 296;
    D.Enter(6,v1);
    Exit;
  B296:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 304;
    D.Invoke(D.Target(10),30);
    Exit;
  B304:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 307;
    D.Enter(6,v1);
    Exit;
  B307:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (8));
    Inc(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+8)];
    v7 := LongInt(Int64(v6) - (1));
    if (v7<0) or (v7>4095) then D.Trap('range');
    v8 := D.Bytes[D.ByteIndex(v4,v7)];
    D.ResultWord(v8);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B323, B359, B360, B376, B379, B384, B385, B389, B399, B400, B407, B412, B413, B424, B428, B431, B436, B439, B447, B461, B465, B468, B473, B488, B493, B514, B520, B521, B529, B530, B535, B536, B543, B548, B551, B581, B584, B593;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      323: goto B323;
      359: goto B359;
      360: goto B360;
      376: goto B376;
      379: goto B379;
      384: goto B384;
      385: goto B385;
      389: goto B389;
      399: goto B399;
      400: goto B400;
      407: goto B407;
      412: goto B412;
      413: goto B413;
      424: goto B424;
      428: goto B428;
      431: goto B431;
      436: goto B436;
      439: goto B439;
      447: goto B447;
      461: goto B461;
      465: goto B465;
      468: goto B468;
      473: goto B473;
      488: goto B488;
      493: goto B493;
      514: goto B514;
      520: goto B520;
      521: goto B521;
      529: goto B529;
      530: goto B530;
      535: goto B535;
      536: goto B536;
      543: goto B543;
      548: goto B548;
      551: goto B551;
      581: goto B581;
      584: goto B584;
      593: goto B593;
    else D.Trap('invalid continuation') end;
  B323:
    D.Reserve(15);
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
    v7 := D.Reserve(1024);
    D.Words[D.Check(D.Frame^+6)] := v7;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    D.Words[D.Check(D.Frame^+11)] := 2147483520;
    v8 := -(1);
    D.Words[D.Check(D.Frame^+12)] := v8;
    v9 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+17)] := v9;
    D.Words[D.Check(D.Frame^+18)] := 2147483520;
    v10 := D.Check(D.Frame^+18);
    v11 := D.Pool()+4;
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(3);
    PC := 359;
    D.Invoke(D.Target(10),62);
    Exit;
  B359:
    PC := 360;
    D.Enter(6,D.Frame^);
    Exit;
  B360:
    v1 := D.Words[D.Check(D.Frame^+18)];
    D.Store(v1);
    v2 := D.Check(D.Frame^+10);
    v3 := D.Pool()+2;
    v4 := D.Pool()+5;
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(6);
    D.ResultWord(v4);
    D.ResultWord(1);
    PC := 376;
    D.Invoke(D.Target(10),63);
    Exit;
  B376:
    D.Release(1);
    PC := 379;
    D.Enter(6,D.Frame^);
    Exit;
  B379:
    v1 := D.Check(D.Frame^+18);
    D.ResultWord(v1);
    PC := 384;
    D.Invoke(D.Target(10),61);
    Exit;
  B384:
    PC := 385;
    D.Enter(6,D.Frame^);
    Exit;
  B385:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    PC := 389;
    D.Invoke(D.Target(10),18);
    Exit;
  B389:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    D.Words[D.Check(D.Frame^+8)] := 4096;
    v2 := -(4096);
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(399); goto B399 end;
  B399:
    PC := 400;
    D.Enter(7,D.Frame^);
    Exit;
  B400:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := Ord(v3 >= v4);
    if v5=0 then begin D.Step(428); goto B428 end else begin D.Step(407); goto B407 end;
  B407:
    v1 := D.Check(D.Frame^+10);
    D.ResultWord(v1);
    PC := 412;
    D.Invoke(D.Target(10),3);
    Exit;
  B412:
    PC := 413;
    D.Enter(6,D.Frame^);
    Exit;
  B413:
    v1 := D.Pool()+6;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(28);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 424;
    D.Enter(3,D.Frame^);
    Exit;
  B424:
    D.Release(1);
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B428:
    D.Words[D.Check(D.Frame^+13)] := 0;
    PC := 431;
    D.Enter(8,D.Frame^);
    Exit;
  B431:
    v1 := D.Argument();
    v2 := Ord(v1 <> 63);
    if v2=0 then begin D.Step(439); goto B439 end else begin D.Step(436); goto B436 end;
  B436:
    D.Trap('TRAP 72');
    Exit;
  B439:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    if (v2<0) or (v2>31) then D.Trap('range');
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.SaveValues();
    PC := 447;
    D.Enter(8,D.Frame^);
    Exit;
  B447:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := D.Argument();
    D.Bytes[D.ByteIndex(v4,v3)] := Byte(v2);
    v5 := D.Words[D.Check(D.Frame^+17)];
    v6 := D.Words[D.Check(D.Frame^+13)];
    if (v6<0) or (v6>31) then D.Trap('range');
    v7 := D.Bytes[D.ByteIndex(v5,v6)];
    v8 := Ord(v7 = 30);
    if v8<>0 then begin D.ResultWord(1); begin D.Step(465); goto B465 end end else begin D.Step(461); goto B461 end;
  B461:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := Ord(v1 = 31);
    D.ResultWord(v2);
    begin D.Step(465); goto B465 end;
  B465:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(473); goto B473 end else begin D.Step(468); goto B468 end;
  B468:
    v1 := D.Check(D.Frame^+13);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(439); goto B439 end;
  B473:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    if (v2<0) or (v2>31) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    v3 := D.Words[D.Check(D.Frame^+17)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.CompareText(v3,v4,v5,v6);
    v7 := Ord(v5 = v6);
    if v7=0 then begin D.Step(399); goto B399 end else begin D.Step(488); goto B488 end;
  B488:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := LongInt(Int64(v1) + (v2));
    D.Words[D.Check(D.Frame^+14)] := v3;
    PC := 493;
    D.Enter(7,D.Frame^);
    Exit;
  B493:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := LongInt(Int64(v1) + (v2));
    D.Words[D.Check(D.Frame^+15)] := v3;
    v4 := D.Check(D.Frame^+11);
    v5 := D.Check(D.Frame^+12);
    v6 := -(1);
    D.Words[D.Check(Int64(v5)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+15)];
    v8 := D.Words[D.Check(D.Frame^+14)];
    v9 := LongInt(Int64(v7) - (v8));
    v10 := LongInt(Int64(v9) + (1));
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v10);
    D.ResultWord(1);
    PC := 514;
    D.Invoke(D.Target(1),10);
    Exit;
  B514:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 520;
    D.Invoke(D.Target(10),16);
    Exit;
  B520:
    PC := 521;
    D.Enter(6,D.Frame^);
    Exit;
  B521:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := D.Words[D.Check(D.Frame^+14)];
    v5 := LongInt(Int64(v3) - (v4));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v5);
    PC := 529;
    D.Invoke(D.Target(10),30);
    Exit;
  B529:
    PC := 530;
    D.Enter(6,D.Frame^);
    Exit;
  B530:
    v1 := D.Check(D.Frame^+10);
    D.ResultWord(v1);
    PC := 535;
    D.Invoke(D.Target(10),3);
    Exit;
  B535:
    PC := 536;
    D.Enter(6,D.Frame^);
    Exit;
  B536:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    if (v2<0) or (v2>v2) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    PC := 543;
    D.Enter(4,D.Frame^);
    Exit;
  B543:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+16)] := v1;
    PC := 548;
    D.Invoke(D.Target(8),1);
    Exit;
  B548:
    PC := 551;
    D.Invoke(D.Target(8),3);
    Exit;
  B551:
    v1 := D.ExternalWord(D.Target(8),3);
    v2 := D.ExternalWord(D.Target(6),11);
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := D.ExternalWord(D.Target(6),12);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Check(Int64(v2)+Int64(v3)*7);
    v6 := D.Words[D.Check(Int64(v5)+3)];
    v7 := D.ExternalWord(D.Target(8),4);
    if (v6<0) or (v6>v7) then D.Trap('range');
    v8 := D.ExternalWord(D.Target(8),2);
    D.Words[D.Check(Int64(v1)+(v6))] := v8;
    v9 := D.Words[D.Global(4)];
    v10 := D.Words[D.Check(D.Frame^+11)];
    v11 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v9);
    D.ResultWord(1);
    D.ResultWord(v10);
    D.ResultWord(v11);
    PC := 581;
    D.Invoke(D.Target(9),1);
    Exit;
  B581:
    PC := 584;
    D.Invoke(D.Target(8),2);
    Exit;
  B584:
    v1 := D.Check(D.Frame^+11);
    v2 := D.Check(D.Frame^+12);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 593;
    D.Invoke(D.Target(1),10);
    Exit;
  B593:
    v1 := D.Words[D.Check(D.Frame^+16)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B596, B609, B622, B630, B639, B642, B657, B666, B671, B677, B684, B702;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      596: goto B596;
      609: goto B609;
      622: goto B622;
      630: goto B630;
      639: goto B639;
      642: goto B642;
      657: goto B657;
      666: goto B666;
      671: goto B671;
      677: goto B677;
      684: goto B684;
      702: goto B702;
    else D.Trap('invalid continuation') end;
  B596:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 0;
    v3 := D.Words[D.Global(3)];
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(639); goto B639 end else begin D.Step(609); goto B609 end;
  B609:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Global(3)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Check(Int64(v1)+Int64(v2)*9);
    v5 := LongInt(Int64(v4) + (1));
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.CompareText(v5,v6,v7,v8);
    v9 := Ord(v7 = v8);
    if v9=0 then begin D.Step(630); goto B630 end else begin D.Step(622); goto B622 end;
  B622:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Global(3)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Check(Int64(v1)+Int64(v2)*9);
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.ResultWord(v5);
    D.ReturnFrame();
    Exit;
  B630:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(609); goto B609 end else begin D.Step(639); goto B639 end;
  B639:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 642;
    D.Enter(5,D.Frame^);
    Exit;
  B642:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Global(2);
    v3 := D.Global(3);
    v4 := D.Words[D.Global(3)];
    v5 := LongInt(Int64(v4) + (1));
    v6 := LongInt(Int64(v5) + (1));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v6);
    D.ResultWord(36);
    PC := 657;
    D.Invoke(D.Target(1),10);
    Exit;
  B657:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(3)];
    if (v2<0) or (v2>v2) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*9);
    D.Words[D.Check(D.Frame^+8)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(666); goto B666 end;
  B666:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(702); goto B702 end else begin D.Step(671); goto B671 end;
  B671:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 < 31);
    if v2=0 then begin D.Step(702); goto B702 end else begin D.Step(677); goto B677 end;
  B677:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    if v4=0 then begin D.Step(702); goto B702 end else begin D.Step(684); goto B684 end;
  B684:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+7)];
    if (v3<0) or (v3>31) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    if (v5<0) or (v5>v6) then D.Trap('range');
    v7 := D.Bytes[D.ByteIndex(v4,v5)];
    D.Bytes[D.ByteIndex(v2,v3)] := Byte(v7);
    v8 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v8)],1);
    begin D.Step(666); goto B666 end;
  B702:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+7)];
    if (v3<0) or (v3>31) then D.Trap('range');
    D.Bytes[D.ByteIndex(v2,v3)] := Byte(0);
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v6);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B716, B730, B744, B749, B755;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      716: goto B716;
      730: goto B730;
      744: goto B744;
      749: goto B749;
      755: goto B755;
    else D.Trap('invalid continuation') end;
  B716:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Global(4)] := v4;
    PC := 730;
    D.Invoke(D.Target(8),1);
    Exit;
  B730:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.ExternalWord(D.Target(8),2);
    D.Words[D.Check(D.Frame^+7)] := v2;
    D.Words[D.Check(Int64(v2)+0)] := 0;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v3)+1)] := v4;
    PC := 744;
    D.Invoke(D.Target(8),2);
    Exit;
  B744:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 749;
    D.Enter(9,D.Frame^);
    Exit;
  B749:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+3)] := v2;
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v4);
    PC := 755;
    D.Invoke(D.Target(8),3);
    Exit;
  B755:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B756;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      756: goto B756;
    else D.Trap('invalid continuation') end;
  B756:
    v1 := D.Global(2);
    v2 := D.Global(3);
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B768;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      768: goto B768;
    else D.Trap('invalid continuation') end;
  B768:
    D.Words[D.Global(2)] := 2147483520;
    v1 := -(1);
    D.Words[D.Global(3)] := v1;
    v2 := D.Global(2);
    v3 := D.Global(3);
    v4 := -(1);
    D.Words[D.Check(Int64(v3)+0)] := v4;
    D.Words[D.Check(Int64(v2)+0)] := 2147483520;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    40..53: Routine3;
    56..101: Routine4;
    123..135: Routine6;
    136..230: Routine7;
    231..307: Routine8;
    323..593: Routine5;
    596..702: Routine9;
    716..755: Routine1;
    756..756: Routine2;
    768..768: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

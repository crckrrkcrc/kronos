unit ExAot379_pedEdit;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from ped/pedEdit.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init379(var Image: TCodeModule);
procedure Run379(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init379(var Image: TCodeModule);
  const DataBytes: array[0..163] of Byte = (
    112,101,100,69,100,105,116,0,37,99,0,0,37,99,0,0,32,0,0,0,224,3,0,0,220,3,0,0,229,3,0,0,
    229,3,0,0,229,3,0,0,229,3,0,0,216,3,0,0,0,0,0,0,118,4,0,0,105,4,0,0,101,4,0,0,
    75,4,0,0,109,4,0,0,255,4,0,0,237,4,0,0,223,4,0,0,241,3,0,0,119,4,0,0,251,4,0,0,
    92,0,0,0,101,0,0,0,79,2,0,0,116,2,0,0,130,0,0,0,140,0,0,0,171,0,0,0,226,0,0,0,
    95,1,0,0,198,1,0,0,214,2,0,0,241,2,0,0,26,3,0,0,65,3,0,0,120,3,0,0,197,3,0,0,
    183,3,0,0);

  begin with Image do begin
    Name := 'pedEdit'; Path := Name+'.pas';
    Pool := 18; Procs := 23; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 9; SetLength(Imports,5);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 34;
    Imports[1].Target := 6;
    Imports[2].Target := 7;
    Imports[3].Target := 395;
    Imports[4].Target := 32;
  end end;

procedure Run379(var PC: Integer; const D: TDirectContext);
  procedure Routine6;
  label B92;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      92: goto B92;
    else D.Trap('invalid continuation') end;
  B92:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := v2 and (127);
    v4 := Ord(v3 < 32);
    D.ResultWord(v4);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B101, B110, B111, B116, B122, B123, B129;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      101: goto B101;
      110: goto B110;
      111: goto B111;
      116: goto B116;
      122: goto B122;
      123: goto B123;
      129: goto B129;
    else D.Trap('invalid continuation') end;
  B101:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(111); goto B111 end else begin D.Step(110); goto B110 end;
  B110:
    D.ReturnFrame();
    Exit;
  B111:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(123); goto B123 end else begin D.Step(116); goto B116 end;
  B116:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) - (v2));
    D.ResultWord(v3);
    PC := 122;
    D.Invoke(D.Target(3),20);
    Exit;
  B122:
    D.ReturnFrame();
    Exit;
  B123:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v1) - (v2));
    D.ResultWord(v3);
    PC := 129;
    D.Invoke(D.Target(3),22);
    Exit;
  B129:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B130, B139;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      130: goto B130;
      139: goto B139;
    else D.Trap('invalid continuation') end;
  B130:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+14)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+6)];
    if (v4<0) or (v4>v6) then D.Trap('range');
    v7 := D.Bytes[D.ByteIndex(v2,v4)];
    D.ResultWord(v7);
    PC := 139;
    D.Enter(6,D.Frame^);
    Exit;
  B139:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B140, B143, B145, B150, B156, B162, B166;
  var v1, v2: LongInt;
  begin
    case PC of
      140: goto B140;
      143: goto B143;
      145: goto B145;
      150: goto B150;
      156: goto B156;
      162: goto B162;
      166: goto B166;
    else D.Trap('invalid continuation') end;
  B140:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 143;
    D.Enter(6,D.Frame^);
    Exit;
  B143:
    v1 := D.Argument();
    if v1=0 then begin D.Step(162); goto B162 end else begin D.Step(145); goto B145 end;
  B145:
    D.ResultWord(94);
    PC := 150;
    D.Invoke(D.Target(3),1);
    Exit;
  B150:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Check(Int64(v1)+64);
    D.ResultWord(v2);
    PC := 156;
    D.Invoke(D.Target(3),1);
    Exit;
  B156:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (15));
    Inc(D.Words[D.Check(v2)],2);
    D.ReturnFrame();
    Exit;
  B162:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 166;
    D.Invoke(D.Target(3),1);
    Exit;
  B166:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (15));
    Inc(D.Words[D.Check(v2)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B171, B177, B195, B205, B214, B218, B222;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      171: goto B171;
      177: goto B177;
      195: goto B195;
      205: goto B205;
      214: goto B214;
      218: goto B218;
      222: goto B222;
    else D.Trap('invalid continuation') end;
  B171:
    D.Reserve(3);
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+15)];
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 177;
    D.Enter(7,D.Frame^);
    Exit;
  B177:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+15)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v3)+15)] := 0;
    D.Words[D.Check(D.Frame^+4)] := 0;
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+13)];
    v6 := LongInt(Int64(v5) - (1));
    D.Words[D.Check(D.Frame^+6)] := v6;
    v7 := Ord(v6 >= 0);
    if v7=0 then begin D.Step(214); goto B214 end else begin D.Step(195); goto B195 end;
  B195:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    if (v3<0) or (v3>v5) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v2,v3)];
    v7 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v6);
    PC := 205;
    D.Enter(11,v7);
    Exit;
  B205:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(195); goto B195 end else begin D.Step(214); goto B214 end;
  B214:
    D.ResultWord(0);
    PC := 218;
    D.Invoke(D.Target(3),13);
    Exit;
  B218:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+15)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 222;
    D.Enter(7,D.Frame^);
    Exit;
  B222:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+15)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B226, B236, B262, B273, B277, B287, B305, B310, B312, B316, B318, B322, B326, B329, B331, B338, B343, B347;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      226: goto B226;
      236: goto B236;
      262: goto B262;
      273: goto B273;
      277: goto B277;
      287: goto B287;
      305: goto B305;
      310: goto B310;
      312: goto B312;
      316: goto B316;
      318: goto B318;
      322: goto B322;
      326: goto B326;
      329: goto B329;
      331: goto B331;
      338: goto B338;
      343: goto B343;
      347: goto B347;
    else D.Trap('invalid continuation') end;
  B226:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+14)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+13)];
    v6 := Ord(v3 = v5);
    if v6=0 then begin D.Step(277); goto B277 end else begin D.Step(236); goto B236 end;
  B236:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    D.Words[D.Check(Int64(v2)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+6)];
    D.Words[D.Check(Int64(v2)+0)] := v6;
    v7 := D.Pool()+2;
    D.ResultWord(v7);
    D.ResultWord(2);
    D.SaveValues();
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v8)+0)] := v9;
    D.RestoreValues(v8);
    D.ResultWord(0);
    PC := 262;
    D.Invoke(D.Target(5),5);
    Exit;
  B262:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 273;
    D.Invoke(D.Target(5),1);
    Exit;
  B273:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+13)] := v2;
    begin D.Step(322); goto B322 end;
  B277:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+14)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(1);
    PC := 287;
    D.Invoke(D.Target(5),8);
    Exit;
  B287:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+14)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+6)];
    if (v4<0) or (v4>v6) then D.Trap('range');
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.Bytes[D.ByteIndex(v2,v4)] := Byte(v7);
    v8 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v8);
    D.SaveValues();
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := D.Words[D.Check(Int64(v9)+7)];
    v11 := D.Words[D.Check(D.Frame^)];
    v12 := D.Words[D.Check(Int64(v11)+6)];
    D.ResultWord(v10);
    D.ResultWord(v12);
    PC := 305;
    D.Invoke(D.Target(5),1);
    Exit;
  B305:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+13)] := v2;
    v4 := D.Words[D.Check(D.Frame^)];
    PC := 310;
    D.Enter(10,v4);
    Exit;
  B310:
    v1 := D.Argument();
    if v1=0 then begin D.Step(318); goto B318 end else begin D.Step(312); goto B312 end;
  B312:
    D.ResultWord(2);
    PC := 316;
    D.Invoke(D.Target(3),23);
    Exit;
  B316:
    begin D.Step(322); goto B322 end;
  B318:
    D.ResultWord(1);
    PC := 322;
    D.Invoke(D.Target(3),23);
    Exit;
  B322:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 326;
    D.Enter(11,v2);
    Exit;
  B326:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 329;
    D.Enter(10,v1);
    Exit;
  B329:
    v1 := D.Argument();
    if v1=0 then begin D.Step(338); goto B338 end else begin D.Step(331); goto B331 end;
  B331:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+15)];
    v3 := LongInt(Int64(v2) - (2));
    D.Words[D.Check(D.Frame^+5)] := v3;
    begin D.Step(343); goto B343 end;
  B338:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+15)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+5)] := v3;
    begin D.Step(343); goto B343 end;
  B343:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+15)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 347;
    D.Enter(7,D.Frame^);
    Exit;
  B347:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+15)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B351, B360, B361, B364, B374, B379, B382, B387, B394, B399, B403, B420, B430, B439, B444, B448, B449, B453;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      351: goto B351;
      360: goto B360;
      361: goto B361;
      364: goto B364;
      374: goto B374;
      379: goto B379;
      382: goto B382;
      387: goto B387;
      394: goto B394;
      399: goto B399;
      403: goto B403;
      420: goto B420;
      430: goto B430;
      439: goto B439;
      444: goto B444;
      448: goto B448;
      449: goto B449;
      453: goto B453;
    else D.Trap('invalid continuation') end;
  B351:
    D.Reserve(2);
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+14)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+13)];
    v5 := Ord(v2 = v4);
    if v5=0 then begin D.Step(361); goto B361 end else begin D.Step(360); goto B360 end;
  B360:
    D.ReturnFrame();
    Exit;
  B361:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 364;
    D.Enter(10,v1);
    Exit;
  B364:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+14)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+13)];
    v6 := LongInt(Int64(v5) - (1));
    v7 := Ord(v3 = v6);
    if v7=0 then begin D.Step(420); goto B420 end else begin D.Step(374); goto B374 end;
  B374:
    v1 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(32);
    PC := 379;
    D.Enter(11,v1);
    Exit;
  B379:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=0 then begin D.Step(394); goto B394 end else begin D.Step(382); goto B382 end;
  B382:
    v1 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(32);
    PC := 387;
    D.Enter(11,v1);
    Exit;
  B387:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+15)];
    v3 := LongInt(Int64(v2) - (2));
    D.Words[D.Check(D.Frame^+4)] := v3;
    begin D.Step(399); goto B399 end;
  B394:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+15)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+4)] := v3;
    begin D.Step(399); goto B399 end;
  B399:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+15)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 403;
    D.Enter(7,D.Frame^);
    Exit;
  B403:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+15)] := v2;
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := LongInt(Int64(v3) + (13));
    Dec(D.Words[D.Check(v4)],1);
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+13)];
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := D.Words[D.Check(Int64(v9)+6)];
    if (v8<0) or (v8>v10) then D.Trap('range');
    D.Bytes[D.ByteIndex(v6,v8)] := Byte(0);
    D.ReturnFrame();
    Exit;
  B420:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+14)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(1);
    PC := 430;
    D.Invoke(D.Target(5),7);
    Exit;
  B430:
    v1 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 439;
    D.Invoke(D.Target(5),1);
    Exit;
  B439:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+13)] := v2;
    v4 := D.Words[D.Check(D.Frame^+5)];
    if v4=0 then begin D.Step(449); goto B449 end else begin D.Step(444); goto B444 end;
  B444:
    D.ResultWord(2);
    PC := 448;
    D.Invoke(D.Target(3),25);
    Exit;
  B448:
    D.ReturnFrame();
    Exit;
  B449:
    D.ResultWord(1);
    PC := 453;
    D.Invoke(D.Target(3),25);
    Exit;
  B453:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B454, B466, B467, B471, B475, B478, B479, B486, B489, B492, B496, B499, B501, B504, B509, B511, B514, B518, B521, B522, B526, B533, B559, B570, B577;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      454: goto B454;
      466: goto B466;
      467: goto B467;
      471: goto B471;
      475: goto B475;
      478: goto B478;
      479: goto B479;
      486: goto B486;
      489: goto B489;
      492: goto B492;
      496: goto B496;
      499: goto B499;
      501: goto B501;
      504: goto B504;
      509: goto B509;
      511: goto B511;
      514: goto B514;
      518: goto B518;
      521: goto B521;
      522: goto B522;
      526: goto B526;
      533: goto B533;
      559: goto B559;
      570: goto B570;
      577: goto B577;
    else D.Trap('invalid continuation') end;
  B454:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+14)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := LongInt(Int64(v5) - (2));
    v7 := Ord(v3 >= v6);
    if v7=0 then begin D.Step(467); goto B467 end else begin D.Step(466); goto B466 end;
  B466:
    D.ReturnFrame();
    Exit;
  B467:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    if v2=0 then begin D.Step(479); goto B479 end else begin D.Step(471); goto B471 end;
  B471:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 475;
    D.Enter(13,v2);
    Exit;
  B475:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 478;
    D.Enter(9,v1);
    Exit;
  B478:
    D.ReturnFrame();
    Exit;
  B479:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+14)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+13)];
    v5 := Ord(v2 < v4);
    if v5=0 then begin D.Step(522); goto B522 end else begin D.Step(486); goto B486 end;
  B486:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 489;
    D.Enter(10,v1);
    Exit;
  B489:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 492;
    D.Enter(6,D.Frame^);
    Exit;
  B492:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := Ord(v3 <> v2);
    if v4=0 then begin D.Step(522); goto B522 end else begin D.Step(496); goto B496 end;
  B496:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 499;
    D.Enter(10,v1);
    Exit;
  B499:
    v1 := D.Argument();
    if v1=0 then begin D.Step(511); goto B511 end else begin D.Step(501); goto B501 end;
  B501:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 504;
    D.Enter(14,v1);
    Exit;
  B504:
    v1 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(32);
    PC := 509;
    D.Enter(13,v1);
    Exit;
  B509:
    begin D.Step(522); goto B522 end;
  B511:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 514;
    D.Enter(14,v1);
    Exit;
  B514:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 518;
    D.Enter(13,v2);
    Exit;
  B518:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 521;
    D.Enter(9,v1);
    Exit;
  B521:
    D.ReturnFrame();
    Exit;
  B522:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 526;
    D.Enter(11,v2);
    Exit;
  B526:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+14)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+13)];
    v5 := Ord(v2 = v4);
    if v5=0 then begin D.Step(577); goto B577 end else begin D.Step(533); goto B533 end;
  B533:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    D.Words[D.Check(Int64(v2)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+6)];
    D.Words[D.Check(Int64(v2)+0)] := v6;
    v7 := D.Pool()+3;
    D.ResultWord(v7);
    D.ResultWord(2);
    D.SaveValues();
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v8)+0)] := v9;
    D.RestoreValues(v8);
    D.ResultWord(0);
    PC := 559;
    D.Invoke(D.Target(5),5);
    Exit;
  B559:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 570;
    D.Invoke(D.Target(5),1);
    Exit;
  B570:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+13)] := v2;
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+13)];
    D.Words[D.Check(Int64(v4)+14)] := v6;
    D.ReturnFrame();
    Exit;
  B577:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+14)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+6)];
    if (v4<0) or (v4>v6) then D.Trap('range');
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.Bytes[D.ByteIndex(v2,v4)] := Byte(v7);
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := LongInt(Int64(v8) + (14));
    Inc(D.Words[D.Check(v9)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B591, B598, B599, B606, B608, B615, B620, B624;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      591: goto B591;
      598: goto B598;
      599: goto B599;
      606: goto B606;
      608: goto B608;
      615: goto B615;
      620: goto B620;
      624: goto B624;
    else D.Trap('invalid continuation') end;
  B591:
    D.Reserve(1);
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+14)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(599); goto B599 end else begin D.Step(598); goto B598 end;
  B598:
    D.ReturnFrame();
    Exit;
  B599:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (14));
    Dec(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Check(D.Frame^)];
    PC := 606;
    D.Enter(10,v3);
    Exit;
  B606:
    v1 := D.Argument();
    if v1=0 then begin D.Step(615); goto B615 end else begin D.Step(608); goto B608 end;
  B608:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+15)];
    v3 := LongInt(Int64(v2) - (2));
    D.Words[D.Check(D.Frame^+4)] := v3;
    begin D.Step(620); goto B620 end;
  B615:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+15)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+4)] := v3;
    begin D.Step(620); goto B620 end;
  B620:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+15)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 624;
    D.Enter(7,D.Frame^);
    Exit;
  B624:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+15)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B628, B639, B640, B647, B666, B678, B682, B687, B695, B696, B703, B714, B716, B721;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      628: goto B628;
      639: goto B639;
      640: goto B640;
      647: goto B647;
      666: goto B666;
      678: goto B678;
      682: goto B682;
      687: goto B687;
      695: goto B695;
      696: goto B696;
      703: goto B703;
      714: goto B714;
      716: goto B716;
      721: goto B721;
    else D.Trap('invalid continuation') end;
  B628:
    D.Reserve(1);
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+14)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := LongInt(Int64(v4) - (2));
    v6 := Ord(v2 >= v5);
    if v6=0 then begin D.Step(640); goto B640 end else begin D.Step(639); goto B639 end;
  B639:
    D.ReturnFrame();
    Exit;
  B640:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+14)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+13)];
    v5 := Ord(v2 = v4);
    if v5=0 then begin D.Step(696); goto B696 end else begin D.Step(647); goto B647 end;
  B647:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    D.Words[D.Check(Int64(v1)+0)] := v5;
    v6 := D.Pool()+4;
    v7 := -(1);
    D.ResultWord(v6);
    D.ResultWord(1);
    D.ResultWord(2147483520);
    D.ResultWord(v7);
    PC := 666;
    D.Invoke(D.Target(5),5);
    Exit;
  B666:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    D.ResultWord(v2);
    D.SaveValues();
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+6)];
    D.ResultWord(v4);
    D.ResultWord(v6);
    PC := 678;
    D.Invoke(D.Target(5),1);
    Exit;
  B678:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := Ord(v3 < v2);
    if v4=0 then begin D.Step(695); goto B695 end else begin D.Step(682); goto B682 end;
  B682:
    v1 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(32);
    PC := 687;
    D.Enter(11,v1);
    Exit;
  B687:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (13));
    Inc(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := LongInt(Int64(v3) + (14));
    Inc(D.Words[D.Check(v4)],1);
    begin D.Step(695); goto B695 end;
  B695:
    D.ReturnFrame();
    Exit;
  B696:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+14)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+13)];
    v5 := Ord(v2 < v4);
    if v5=0 then begin D.Step(716); goto B716 end else begin D.Step(703); goto B703 end;
  B703:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+14)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+6)];
    if (v4<0) or (v4>v6) then D.Trap('range');
    v7 := D.Bytes[D.ByteIndex(v2,v4)];
    v8 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v7);
    PC := 714;
    D.Enter(11,v8);
    Exit;
  B714:
    begin D.Step(721); goto B721 end;
  B716:
    v1 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(32);
    PC := 721;
    D.Enter(11,v1);
    Exit;
  B721:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (14));
    Inc(D.Words[D.Check(v2)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B726, B731, B732, B735, B740, B745, B748, B749, B752;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      726: goto B726;
      731: goto B731;
      732: goto B732;
      735: goto B735;
      740: goto B740;
      745: goto B745;
      748: goto B748;
      749: goto B749;
      752: goto B752;
    else D.Trap('invalid continuation') end;
  B726:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+14)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(732); goto B732 end else begin D.Step(731); goto B731 end;
  B731:
    D.ReturnFrame();
    Exit;
  B732:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 735;
    D.Enter(8,v1);
    Exit;
  B735:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(749); goto B749 end else begin D.Step(740); goto B740 end;
  B740:
    v1 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(32);
    PC := 745;
    D.Enter(15,v1);
    Exit;
  B745:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 748;
    D.Enter(8,v1);
    Exit;
  B748:
    D.ReturnFrame();
    Exit;
  B749:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 752;
    D.Enter(14,v1);
    Exit;
  B752:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B753, B757, B760, B762, B765, B771, B780, B783, B786, B788, B791, B793;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      753: goto B753;
      757: goto B757;
      760: goto B760;
      762: goto B762;
      765: goto B765;
      771: goto B771;
      780: goto B780;
      783: goto B783;
      786: goto B786;
      788: goto B788;
      791: goto B791;
      793: goto B793;
    else D.Trap('invalid continuation') end;
  B753:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=0 then begin D.Step(762); goto B762 end else begin D.Step(757); goto B757 end;
  B757:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 760;
    D.Enter(8,v1);
    Exit;
  B760:
    begin D.Step(765); goto B765 end;
  B762:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 765;
    D.Enter(9,v1);
    Exit;
  B765:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+14)];
    v3 := v2 and (7);
    if v3=0 then begin D.Step(793); goto B793 end else begin D.Step(771); goto B771 end;
  B771:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+14)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := LongInt(Int64(v4) - (2));
    v6 := Ord(v2 < v5);
    if v6=0 then begin D.Step(793); goto B793 end else begin D.Step(780); goto B780 end;
  B780:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(788); goto B788 end else begin D.Step(783); goto B783 end;
  B783:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 786;
    D.Enter(8,v1);
    Exit;
  B786:
    begin D.Step(765); goto B765 end;
  B788:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 791;
    D.Enter(9,v1);
    Exit;
  B791:
    begin D.Step(765); goto B765 end;
  B793:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B794, B809, B819, B828;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      794: goto B794;
      809: goto B809;
      819: goto B819;
      828: goto B828;
    else D.Trap('invalid continuation') end;
  B794:
    D.Reserve(2);
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+14)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+13)];
    v5 := LongInt(Int64(v4) - (1));
    D.Words[D.Check(D.Frame^+5)] := v5;
    v6 := Ord(v2 <= v5);
    if v6=0 then begin D.Step(828); goto B828 end else begin D.Step(809); goto B809 end;
  B809:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    if (v3<0) or (v3>v5) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v2,v3)];
    v7 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v6);
    PC := 819;
    D.Enter(11,v7);
    Exit;
  B819:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(809); goto B809 end else begin D.Step(828); goto B828 end;
  B828:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+13)];
    D.Words[D.Check(Int64(v1)+14)] := v3;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B833, B840, B841, B848, B861, B871, B873, B882, B887;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      833: goto B833;
      840: goto B840;
      841: goto B841;
      848: goto B848;
      861: goto B861;
      871: goto B871;
      873: goto B873;
      882: goto B882;
      887: goto B887;
    else D.Trap('invalid continuation') end;
  B833:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+14)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+13)];
    v5 := Ord(v2 = v4);
    if v5=0 then begin D.Step(841); goto B841 end else begin D.Step(840); goto B840 end;
  B840:
    D.ReturnFrame();
    Exit;
  B841:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+14)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+13)];
    v5 := Ord(v2 < v4);
    if v5=0 then begin D.Step(873); goto B873 end else begin D.Step(848); goto B848 end;
  B848:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+14)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+6)];
    if (v4<0) or (v4>v6) then D.Trap('range');
    v7 := D.Bytes[D.ByteIndex(v2,v4)];
    v8 := Ord(v7 = 32);
    if v8=0 then begin D.Step(873); goto B873 end else begin D.Step(861); goto B861 end;
  B861:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+14)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(1);
    PC := 871;
    D.Invoke(D.Target(5),7);
    Exit;
  B871:
    begin D.Step(841); goto B841 end;
  B873:
    v1 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 882;
    D.Invoke(D.Target(5),1);
    Exit;
  B882:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+13)] := v2;
    v4 := D.Words[D.Check(D.Frame^)];
    PC := 887;
    D.Enter(12,v4);
    Exit;
  B887:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B888, B892, B898, B910, B915, B923, B924, B936, B945, B950;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      888: goto B888;
      892: goto B892;
      898: goto B898;
      910: goto B910;
      915: goto B915;
      923: goto B923;
      924: goto B924;
      936: goto B936;
      945: goto B945;
      950: goto B950;
    else D.Trap('invalid continuation') end;
  B888:
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+4)] := 0;
    begin D.Step(892); goto B892 end;
  B892:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+14)];
    v4 := Ord(v1 < v3);
    if v4=0 then begin D.Step(915); goto B915 end else begin D.Step(898); goto B898 end;
  B898:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    if (v3<0) or (v3>v5) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v2,v3)];
    v7 := Ord(v6 = 32);
    if v7=0 then begin D.Step(915); goto B915 end else begin D.Step(910); goto B910 end;
  B910:
    v1 := D.Check(D.Frame^+4);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(892); goto B892 end;
  B915:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+14)];
    v4 := LongInt(Int64(v3) - (1));
    v5 := Ord(v1 >= v4);
    if v5=0 then begin D.Step(924); goto B924 end else begin D.Step(923); goto B923 end;
  B923:
    D.ReturnFrame();
    Exit;
  B924:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+14)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := LongInt(Int64(v7) - (v8));
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v9);
    PC := 936;
    D.Invoke(D.Target(5),8);
    Exit;
  B936:
    v1 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 945;
    D.Invoke(D.Target(5),1);
    Exit;
  B945:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+13)] := v2;
    v4 := D.Words[D.Check(D.Frame^)];
    PC := 950;
    D.Enter(12,v4);
    Exit;
  B950:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine22;
  label B951, B956, B960, B964;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      951: goto B951;
      956: goto B956;
      960: goto B960;
      964: goto B964;
    else D.Trap('invalid continuation') end;
  B951:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(v1)];
    v3 := D.Words[D.Check(Int64(v2)+10)];
    if v3=0 then begin D.Step(964); goto B964 end else begin D.Step(956); goto B956 end;
  B956:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(v1)];
    PC := 960;
    D.Enter(12,v2);
    Exit;
  B960:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(v1)];
    D.Words[D.Check(Int64(v2)+10)] := 0;
    begin D.Step(964); goto B964 end;
  B964:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B965, B981, B984, B987, B988, B991, B992, B995, B996, B997, B1000, B1003, B1008;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      965: goto B965;
      981: goto B981;
      984: goto B984;
      987: goto B987;
      988: goto B988;
      991: goto B991;
      992: goto B992;
      995: goto B995;
      996: goto B996;
      997: goto B997;
      1000: goto B1000;
      1003: goto B1003;
      1008: goto B1008;
    else D.Trap('invalid continuation') end;
  B965:
    D.Reserve(1);
    v1 := D.Pool()+5;
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+11)];
    v4 := LongInt(Int64(v3) - (130));
    v5 := Ord((v4>=0) and (v4<=6));
    D.ResultWord(v4);
    if v5=0 then begin D.Step(996); goto B996 end else begin D.Step(981); goto B981 end;
  B981:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B984:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 987;
    D.Enter(16,v1);
    Exit;
  B987:
    D.ReturnFrame();
    Exit;
  B988:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 991;
    D.Enter(8,v1);
    Exit;
  B991:
    D.ReturnFrame();
    Exit;
  B992:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 995;
    D.Enter(9,v1);
    Exit;
  B995:
    D.ReturnFrame();
    Exit;
  B996:
    v1 := D.Argument();
    begin D.Step(997); goto B997 end;
  B997:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    D.ResultWord(v2);
    PC := 1000;
    D.Enter(6,D.Frame^);
    Exit;
  B1000:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1008); goto B1008 end else begin D.Step(1003); goto B1003 end;
  B1003:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 1008;
    D.Enter(15,v3);
    Exit;
  B1008:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B1009, B1027, B1039, B1044, B1052, B1057, B1069, B1075, B1085, B1087, B1092, B1095, B1099, B1102, B1111, B1120, B1124, B1125, B1127, B1129, B1131, B1133, B1137, B1139, B1142;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1009: goto B1009;
      1027: goto B1027;
      1039: goto B1039;
      1044: goto B1044;
      1052: goto B1052;
      1057: goto B1057;
      1069: goto B1069;
      1075: goto B1075;
      1085: goto B1085;
      1087: goto B1087;
      1092: goto B1092;
      1095: goto B1095;
      1099: goto B1099;
      1102: goto B1102;
      1111: goto B1111;
      1120: goto B1120;
      1124: goto B1124;
      1125: goto B1125;
      1127: goto B1127;
      1129: goto B1129;
      1131: goto B1131;
      1133: goto B1133;
      1137: goto B1137;
      1139: goto B1139;
      1142: goto B1142;
    else D.Trap('invalid continuation') end;
  B1009:
    D.SaveValues();
    D.Reserve(9);
    v1 := D.Pool()+13;
    D.Words[D.Check(D.Frame^+17)] := v1;
    D.Words[D.Check(D.Frame^+9)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 = 1);
    D.Words[D.Check(D.Frame^+10)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(1039); goto B1039 end else begin D.Step(1027); goto B1027 end;
  B1027:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Pool()+12;
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (0<0) or (0>v3) then D.Trap('range');
    v4 := LongInt(Int64(0) + (4));
    v5 := SarLongInt(v4,2 and 31);
    D.ForwardWords(v1,v2,v5);
    begin D.Step(1039); goto B1039 end;
  B1039:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1044;
    D.Invoke(D.Target(5),1);
    Exit;
  B1044:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+13)] := v1;
    D.Words[D.Check(D.Frame^+15)] := 0;
    D.Words[D.Check(D.Frame^+14)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=0 then begin D.Step(1087); goto B1087 end else begin D.Step(1052); goto B1052 end;
  B1052:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <> 1);
    if v2=0 then begin D.Step(1087); goto B1087 end else begin D.Step(1057); goto B1057 end;
  B1057:
    D.Words[D.Check(D.Frame^+12)] := 0;
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+16)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(1085); goto B1085 end else begin D.Step(1069); goto B1069 end;
  B1069:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    D.ResultWord(v4);
    PC := 1075;
    D.Enter(11,D.Frame^);
    Exit;
  B1075:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1069); goto B1069 end else begin D.Step(1085); goto B1085 end;
  B1085:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.Words[D.Check(D.Frame^+14)] := v1;
    begin D.Step(1087); goto B1087 end;
  B1087:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 2);
    if v2=0 then begin D.Step(1099); goto B1099 end else begin D.Step(1092); goto B1092 end;
  B1092:
    v1 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 1095;
    D.Enter(7,D.Frame^);
    Exit;
  B1095:
    D.Words[D.Check(D.Frame^+15)] := 0;
    D.Words[D.Check(D.Frame^+14)] := 0;
    begin D.Step(1099); goto B1099 end;
  B1099:
    v1 := D.Words[D.Global(2)];
    D.Store(v1);
    PC := 1102;
    D.IndirectCall();
    Exit;
  B1102:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v2);
    v3 := D.Check(D.Frame^+11);
    v4 := D.Words[D.Check(D.Frame^+14)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 1111;
    D.IndirectCall();
    Exit;
  B1111:
    v1 := D.Argument();
    if (v1<0) or (v1>4) then D.Trap('range');
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := Ord((v1>=0) and (v1<=4));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(1139); goto B1139 end else begin D.Step(1120); goto B1120 end;
  B1120:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1124:
    D.ReturnFrame();
    Exit;
  B1125:
    PC := 1127;
    D.Enter(21,D.Frame^);
    Exit;
  B1127:
    begin D.Step(1099); goto B1099 end;
  B1129:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    PC := 1131;
    D.Enter(15,D.Frame^);
    Exit;
  B1131:
    begin D.Step(1099); goto B1099 end;
  B1133:
    D.ResultWord(7);
    PC := 1137;
    D.Invoke(D.Target(3),1);
    Exit;
  B1137:
    begin D.Step(1099); goto B1099 end;
  B1139:
    v1 := D.Argument();
    begin D.Step(1099); goto B1099 end;
  B1142:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B1143, B1152, B1158, B1163, B1165, B1172, B1176, B1189, B1199, B1204, B1213, B1220, B1230, B1234, B1243, B1245;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1143: goto B1143;
      1152: goto B1152;
      1158: goto B1158;
      1163: goto B1163;
      1165: goto B1165;
      1172: goto B1172;
      1176: goto B1176;
      1189: goto B1189;
      1199: goto B1199;
      1204: goto B1204;
      1213: goto B1213;
      1220: goto B1220;
      1230: goto B1230;
      1234: goto B1234;
      1243: goto B1243;
      1245: goto B1245;
    else D.Trap('invalid continuation') end;
  B1143:
    D.SaveValues();
    D.Reserve(1);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 13);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(1163); goto B1163 end end else begin D.Step(1152); goto B1152 end;
  B1152:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 10);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(1163); goto B1163 end end else begin D.Step(1158); goto B1158 end;
  B1158:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 139);
    D.ResultWord(v3);
    begin D.Step(1163); goto B1163 end;
  B1163:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1245); goto B1245 end else begin D.Step(1165); goto B1165 end;
  B1165:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1172;
    D.Invoke(D.Target(5),1);
    Exit;
  B1172:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := Ord(v3 < v2);
    if v4=0 then begin D.Step(1243); goto B1243 end else begin D.Step(1176); goto B1176 end;
  B1176:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    D.Words[D.Check(D.Frame^+8)] := 0;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1189;
    D.Invoke(D.Target(5),1);
    Exit;
  B1189:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := LongInt(Int64(v2) - (v1));
    v4 := LongInt(Int64(v3) - (1));
    D.Words[D.Check(D.Frame^+9)] := v4;
    v5 := Ord(v4 >= 0);
    if v5=0 then begin D.Step(1213); goto B1213 end else begin D.Step(1199); goto B1199 end;
  B1199:
    D.ResultWord(32);
    PC := 1204;
    D.Invoke(D.Target(3),1);
    Exit;
  B1204:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1199); goto B1199 end else begin D.Step(1213); goto B1213 end;
  B1213:
    D.Words[D.Check(D.Frame^+8)] := 0;
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1220;
    D.Invoke(D.Target(5),1);
    Exit;
  B1220:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := LongInt(Int64(v2) - (v1));
    v4 := LongInt(Int64(v3) - (1));
    D.Words[D.Check(D.Frame^+9)] := v4;
    v5 := Ord(v4 >= 0);
    if v5=0 then begin D.Step(1243); goto B1243 end else begin D.Step(1230); goto B1230 end;
  B1230:
    D.ResultWord(1);
    PC := 1234;
    D.Invoke(D.Target(3),20);
    Exit;
  B1234:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1230); goto B1230 end else begin D.Step(1243); goto B1243 end;
  B1243:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1245:
    D.ResultWord(2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B1247, B1253, B1260;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1247: goto B1247;
      1253: goto B1253;
      1260: goto B1260;
    else D.Trap('invalid continuation') end;
  B1247:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1253;
    D.Invoke(D.Target(3),2);
    Exit;
  B1253:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Token(0,4);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(3);
    PC := 1260;
    D.Enter(3,D.Frame^);
    Exit;
  B1260:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B1261, B1267, B1274;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1261: goto B1261;
      1267: goto B1267;
      1274: goto B1274;
    else D.Trap('invalid continuation') end;
  B1261:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1267;
    D.Invoke(D.Target(3),2);
    Exit;
  B1267:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Token(0,4);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 1274;
    D.Enter(3,D.Frame^);
    Exit;
  B1274:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B1275;
  var v1, v2: LongInt;
  begin
    case PC of
      1275: goto B1275;
    else D.Trap('invalid continuation') end;
  B1275:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(2)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B1279;
  var v1: LongInt;
  begin
    case PC of
      1279: goto B1279;
    else D.Trap('invalid continuation') end;
  B1279:
    v1 := D.Token(2,5);
    D.Words[D.Global(2)] := v1;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    92..92: Routine6;
    101..129: Routine7;
    130..139: Routine10;
    140..166: Routine11;
    171..222: Routine12;
    226..347: Routine13;
    351..453: Routine14;
    454..577: Routine15;
    591..624: Routine8;
    628..721: Routine9;
    726..752: Routine16;
    753..793: Routine17;
    794..828: Routine18;
    833..887: Routine19;
    888..950: Routine20;
    951..964: Routine22;
    965..1008: Routine21;
    1009..1142: Routine3;
    1143..1245: Routine4;
    1247..1260: Routine2;
    1261..1274: Routine1;
    1275..1275: Routine5;
    1279..1279: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

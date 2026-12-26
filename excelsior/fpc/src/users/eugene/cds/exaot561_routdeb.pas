unit ExAot561_RoutDeb;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from cds/RoutDeb.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init561(var Image: TCodeModule);
procedure Run561(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init561(var Image: TCodeModule);
  const DataBytes: array[0..115] of Byte = (
    82,111,117,116,68,101,98,0,32,32,108,97,121,111,117,116,32,112,114,111,99,101,115,32,102,111,114,32,115,105,103,110,
    97,108,32,37,115,0,0,0,42,42,42,42,42,0,0,0,57,2,0,0,62,2,0,0,67,2,0,0,72,2,0,0,
    77,2,0,0,82,2,0,0,87,2,0,0,92,2,0,0,97,2,0,0,102,2,0,0,13,10,0,0,203,2,0,0,
    113,0,0,0,246,1,0,0,137,2,0,0,24,0,0,0,70,0,0,0);

  begin with Image do begin
    Name := 'RoutDeb'; Path := Name+'.pas';
    Pool := 23; Procs := 6; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 12; SetLength(Imports,8);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 854;
    Imports[1].Target := 845;
    Imports[2].Target := 567;
    Imports[3].Target := 550;
    Imports[4].Target := 846;
    Imports[5].Target := 847;
    Imports[6].Target := 55;
    Imports[7].Target := 556;
  end end;

procedure Run561(var PC: Integer; const D: TDirectContext);
  procedure Routine4;
  label B24, B31, B36, B43, B69;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      24: goto B24;
      31: goto B31;
      36: goto B36;
      43: goto B43;
      69: goto B69;
    else D.Trap('invalid continuation') end;
  B24:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := v2 div 4+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+5)] := v4;
    D.CopyWords(v4,v1,v3);
    D.Words[D.Check(D.Frame^+8)] := 0;
    begin D.Step(31); goto B31 end;
  B31:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(69); goto B69 end else begin D.Step(36); goto B36 end;
  B36:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    if v4=0 then begin D.Step(69); goto B69 end else begin D.Step(43); goto B43 end;
  B43:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>71) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*31);
    v4 := D.Words[D.Check(D.Frame^+6)];
    if (v4<0) or (v4>123) then D.Trap('range');
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    if (v6<0) or (v6>v7) then D.Trap('range');
    v8 := D.Bytes[D.ByteIndex(v5,v6)];
    D.Bytes[D.ByteIndex(v3,v4)] := Byte(v8);
    v9 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v9)],1);
    v10 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v10)],1);
    begin D.Step(31); goto B31 end;
  B69:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B70, B77, B82, B101, B112;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      70: goto B70;
      77: goto B77;
      82: goto B82;
      101: goto B101;
      112: goto B112;
    else D.Trap('invalid continuation') end;
  B70:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := LongInt(Int64(v3) - (1));
    D.Words[D.Check(D.Frame^+8)] := v4;
    begin D.Step(77); goto B77 end;
  B77:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(101); goto B101 end else begin D.Step(82); goto B82 end;
  B82:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>71) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*31);
    v4 := D.Words[D.Check(D.Frame^+8)];
    if (v4<0) or (v4>123) then D.Trap('range');
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := KronosDivide(v5,10,kdMod);
    v7 := LongInt(Int64(48) + (v6));
    D.Bytes[D.ByteIndex(v3,v4)] := Byte(v7);
    begin D.Step(101); goto B101 end;
  B101:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := KronosDivide(v1,10,kdDiv);
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Check(D.Frame^+8);
    Dec(D.Words[D.Check(v3)],1);
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(77); goto B77 end else begin D.Step(112); goto B112 end;
  B112:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B113, B115, B125, B128, B129, B137, B142, B147, B171, B192, B200, B205, B229, B235, B240, B266, B271, B297, B304, B307, B316, B321, B331, B340, B368, B377, B390, B403, B409, B415, B419, B428, B430, B448, B472, B474, B483, B492, B501;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      113: goto B113;
      115: goto B115;
      125: goto B125;
      128: goto B128;
      129: goto B129;
      137: goto B137;
      142: goto B142;
      147: goto B147;
      171: goto B171;
      192: goto B192;
      200: goto B200;
      205: goto B205;
      229: goto B229;
      235: goto B235;
      240: goto B240;
      266: goto B266;
      271: goto B271;
      297: goto B297;
      304: goto B304;
      307: goto B307;
      316: goto B316;
      321: goto B321;
      331: goto B331;
      340: goto B340;
      368: goto B368;
      377: goto B377;
      390: goto B390;
      403: goto B403;
      409: goto B409;
      415: goto B415;
      419: goto B419;
      428: goto B428;
      430: goto B430;
      448: goto B448;
      472: goto B472;
      474: goto B474;
      483: goto B483;
      492: goto B492;
      501: goto B501;
    else D.Trap('invalid continuation') end;
  B113:
    D.Reserve(9);
    begin D.Step(115); goto B115 end;
  B115:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(31);
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.ResultWord(100);
    PC := 125;
    D.Invoke(D.Target(7),4);
    Exit;
  B125:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(129); goto B129 end else begin D.Step(128); goto B128 end;
  B128:
    D.ReturnFrame();
    Exit;
  B129:
    v1 := D.Global(2);
    D.ResultWord(v1);
    D.ResultWord(2232);
    PC := 137;
    D.Invoke(D.Target(8),1);
    Exit;
  B137:
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+10)] := 71;
    begin D.Step(142); goto B142 end;
  B142:
    D.Words[D.Check(D.Frame^+7)] := 0;
    D.Words[D.Check(D.Frame^+11)] := 122;
    begin D.Step(147); goto B147 end;
  B147:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>71) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*31);
    v4 := D.Words[D.Check(D.Frame^+7)];
    if (v4<0) or (v4>123) then D.Trap('range');
    D.Bytes[D.ByteIndex(v3,v4)] := Byte(32);
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := LongInt(Int64(v5) + (1));
    D.Words[D.Check(D.Frame^+7)] := v6;
    v7 := D.Words[D.Check(D.Frame^+11)];
    v8 := Ord(v6 > v7);
    if v8=0 then begin D.Step(147); goto B147 end else begin D.Step(171); goto B171 end;
  B171:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>71) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*31);
    D.Bytes[D.ByteIndex(v3,123)] := Byte(0);
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := Ord(v5 > v6);
    if v7=0 then begin D.Step(142); goto B142 end else begin D.Step(192); goto B192 end;
  B192:
    D.Words[D.Check(D.Frame^+8)] := 19;
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+10)] := 60;
    begin D.Step(200); goto B200 end;
  B200:
    D.Words[D.Check(D.Frame^+7)] := 0;
    D.Words[D.Check(D.Frame^+11)] := 122;
    begin D.Step(205); goto B205 end;
  B205:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>71) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*31);
    v4 := D.Words[D.Check(D.Frame^+7)];
    if (v4<0) or (v4>123) then D.Trap('range');
    D.Bytes[D.ByteIndex(v3,v4)] := Byte(45);
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := LongInt(Int64(v5) + (1));
    D.Words[D.Check(D.Frame^+7)] := v6;
    v7 := D.Words[D.Check(D.Frame^+11)];
    v8 := Ord(v6 > v7);
    if v8=0 then begin D.Step(205); goto B205 end else begin D.Step(229); goto B229 end;
  B229:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <> 60);
    if v2=0 then begin D.Step(307); goto B307 end else begin D.Step(235); goto B235 end;
  B235:
    D.Words[D.Check(D.Frame^+7)] := 2;
    D.Words[D.Check(D.Frame^+11)] := 122;
    begin D.Step(240); goto B240 end;
  B240:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v2) + (1));
    if (v3<0) or (v3>71) then D.Trap('range');
    v4 := D.Check(Int64(v1)+Int64(v3)*31);
    v5 := D.Words[D.Check(D.Frame^+7)];
    if (v5<0) or (v5>123) then D.Trap('range');
    D.Bytes[D.ByteIndex(v4,v5)] := Byte(124);
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := LongInt(Int64(v6) + (6));
    D.Words[D.Check(D.Frame^+7)] := v7;
    v8 := D.Words[D.Check(D.Frame^+11)];
    v9 := Ord(v7 > v8);
    if v9=0 then begin D.Step(240); goto B240 end else begin D.Step(266); goto B266 end;
  B266:
    D.Words[D.Check(D.Frame^+7)] := 2;
    D.Words[D.Check(D.Frame^+11)] := 122;
    begin D.Step(271); goto B271 end;
  B271:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v2) + (2));
    if (v3<0) or (v3>71) then D.Trap('range');
    v4 := D.Check(Int64(v1)+Int64(v3)*31);
    v5 := D.Words[D.Check(D.Frame^+7)];
    if (v5<0) or (v5>123) then D.Trap('range');
    D.Bytes[D.ByteIndex(v4,v5)] := Byte(124);
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := LongInt(Int64(v6) + (6));
    D.Words[D.Check(D.Frame^+7)] := v7;
    v8 := D.Words[D.Check(D.Frame^+11)];
    v9 := Ord(v7 > v8);
    if v9=0 then begin D.Step(271); goto B271 end else begin D.Step(297); goto B297 end;
  B297:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(2);
    D.ResultWord(v3);
    PC := 304;
    D.Enter(5,D.Frame^);
    Exit;
  B304:
    v1 := D.Check(D.Frame^+8);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(307); goto B307 end;
  B307:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (3));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(200); goto B200 end else begin D.Step(316); goto B316 end;
  B316:
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+10)] := 19;
    begin D.Step(321); goto B321 end;
  B321:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) * (6));
    v3 := LongInt(Int64(v2) + (6));
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(61);
    D.ResultWord(v3);
    D.ResultWord(2);
    D.ResultWord(v4);
    PC := 331;
    D.Enter(5,D.Frame^);
    Exit;
  B331:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(321); goto B321 end else begin D.Step(340); goto B340 end;
  B340:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 123;
    v4 := D.Pool()+2;
    D.ResultWord(v4);
    D.ResultWord(29);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := LongInt(Int64(v6) + (11));
    D.Words[D.Check(Int64(v5)+0)] := v7;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 368;
    D.Invoke(D.Target(4),1);
    Exit;
  B368:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(63);
    D.ResultWord(0);
    D.ResultWord(v1);
    D.ResultWord(123);
    PC := 377;
    D.Enter(4,D.Frame^);
    Exit;
  B377:
    D.Words[D.Check(D.Frame^+6)] := 0;
    v1 := D.ExternalWord(D.Target(5),5);
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(501); goto B501 end else begin D.Step(390); goto B390 end;
  B390:
    D.Words[D.Check(D.Frame^+7)] := 0;
    v1 := D.ExternalWord(D.Target(5),4);
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(492); goto B492 end else begin D.Step(403); goto B403 end;
  B403:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 < 20);
    if v2=0 then begin D.Step(483); goto B483 end else begin D.Step(409); goto B409 end;
  B409:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 < 20);
    if v2=0 then begin D.Step(483); goto B483 end else begin D.Step(415); goto B415 end;
  B415:
    D.Words[D.Check(D.Frame^+9)] := 0;
    D.Words[D.Check(D.Frame^+12)] := 1;
    begin D.Step(419); goto B419 end;
  B419:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.ExternalWord(D.Target(5),2);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 428;
    D.Invoke(D.Target(5),6);
    Exit;
  B428:
    v1 := D.Argument();
    if v1=0 then begin D.Step(474); goto B474 end else begin D.Step(430); goto B430 end;
  B430:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) * (3));
    v3 := LongInt(Int64(59) - (v2));
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := LongInt(Int64(v3) - (v4));
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := LongInt(Int64(v6) * (6));
    v8 := LongInt(Int64(3) + (v7));
    v9 := D.Pool()+10;
    D.ResultWord(v5);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(5);
    PC := 448;
    D.Enter(4,D.Frame^);
    Exit;
  B448:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) * (3));
    v3 := LongInt(Int64(59) - (v2));
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := LongInt(Int64(v3) - (v4));
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := LongInt(Int64(v6) * (6));
    v8 := LongInt(Int64(4) + (v7));
    D.ResultWord(v5);
    D.ResultWord(v8);
    D.ResultWord(2);
    D.SaveValues();
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := D.Words[D.Check(D.Frame^+9)];
    v12 := D.ExternalWord(D.Target(5),2);
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(v12);
    PC := 472;
    D.Invoke(D.Target(5),6);
    Exit;
  B472:
    v1 := D.Argument();
    D.RestoreValues(v1);
    PC := 474;
    D.Enter(5,D.Frame^);
    Exit;
  B474:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(419); goto B419 end else begin D.Step(483); goto B483 end;
  B483:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(403); goto B403 end else begin D.Step(492); goto B492 end;
  B492:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(390); goto B390 end else begin D.Step(501); goto B501 end;
  B501:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B502, B514, B515, B525, B530, B536, B542, B558, B566, B569, B574, B579, B584, B589, B594, B599, B604, B609, B614, B619, B623, B648;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      502: goto B502;
      514: goto B514;
      515: goto B515;
      525: goto B525;
      530: goto B530;
      536: goto B536;
      542: goto B542;
      558: goto B558;
      566: goto B566;
      569: goto B569;
      574: goto B574;
      579: goto B579;
      584: goto B584;
      589: goto B589;
      594: goto B594;
      599: goto B599;
      604: goto B604;
      609: goto B609;
      614: goto B614;
      619: goto B619;
      623: goto B623;
      648: goto B648;
    else D.Trap('invalid continuation') end;
  B502:
    D.SaveValues();
    D.Reserve(1);
    v1 := D.Pool()+12;
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Words[D.Global(2)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(515); goto B515 end else begin D.Step(514); goto B514 end;
  B514:
    D.ReturnFrame();
    Exit;
  B515:
    v1 := D.Check(D.Frame^+8);
    Dec(D.Words[D.Check(v1)],20);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(648); goto B648 end else begin D.Step(525); goto B525 end;
  B525:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(648); goto B648 end else begin D.Step(530); goto B530 end;
  B530:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 < 20);
    if v2=0 then begin D.Step(648); goto B648 end else begin D.Step(536); goto B536 end;
  B536:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 < 20);
    if v2=0 then begin D.Step(648); goto B648 end else begin D.Step(542); goto B542 end;
  B542:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) * (3));
    v3 := LongInt(Int64(59) - (v2));
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := LongInt(Int64(v3) - (v4));
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := LongInt(Int64(v6) * (6));
    v8 := LongInt(Int64(3) + (v7));
    v9 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v5);
    D.ResultWord(v8);
    D.ResultWord(4);
    D.ResultWord(v9);
    PC := 558;
    D.Enter(5,D.Frame^);
    Exit;
  B558:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (5));
    v3 := Ord((v2>=0) and (v2<=9));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(619); goto B619 end else begin D.Step(566); goto B566 end;
  B566:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B569:
    D.Words[D.Check(D.Frame^+9)] := 62;
    begin D.Step(623); goto B623 end;
  B574:
    D.Words[D.Check(D.Frame^+9)] := 175;
    begin D.Step(623); goto B623 end;
  B579:
    D.Words[D.Check(D.Frame^+9)] := 94;
    begin D.Step(623); goto B623 end;
  B584:
    D.Words[D.Check(D.Frame^+9)] := 161;
    begin D.Step(623); goto B623 end;
  B589:
    D.Words[D.Check(D.Frame^+9)] := 60;
    begin D.Step(623); goto B623 end;
  B594:
    D.Words[D.Check(D.Frame^+9)] := 76;
    begin D.Step(623); goto B623 end;
  B599:
    D.Words[D.Check(D.Frame^+9)] := 86;
    begin D.Step(623); goto B623 end;
  B604:
    D.Words[D.Check(D.Frame^+9)] := 74;
    begin D.Step(623); goto B623 end;
  B609:
    D.Words[D.Check(D.Frame^+9)] := 111;
    begin D.Step(623); goto B623 end;
  B614:
    D.Words[D.Check(D.Frame^+9)] := 42;
    begin D.Step(623); goto B623 end;
  B619:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := 32;
    begin D.Step(623); goto B623 end;
  B623:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v2) * (3));
    v4 := LongInt(Int64(59) - (v3));
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := LongInt(Int64(v4) - (v5));
    if (v6<0) or (v6>71) then D.Trap('range');
    v7 := D.Check(Int64(v1)+Int64(v6)*31);
    v8 := D.Words[D.Check(D.Frame^+8)];
    v9 := LongInt(Int64(v8) * (6));
    v10 := LongInt(Int64(7) + (v9));
    if (v10<0) or (v10>123) then D.Trap('range');
    v11 := D.Words[D.Check(D.Frame^+9)];
    D.Bytes[D.ByteIndex(v7,v10)] := Byte(v11);
    begin D.Step(648); goto B648 end;
  B648:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B649, B656, B659, B660, B668, B672, B676, B681, B694, B701, B710, B714;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      649: goto B649;
      656: goto B656;
      659: goto B659;
      660: goto B660;
      668: goto B668;
      672: goto B672;
      676: goto B676;
      681: goto B681;
      694: goto B694;
      701: goto B701;
      710: goto B710;
      714: goto B714;
    else D.Trap('invalid continuation') end;
  B649:
    D.Reserve(2);
    D.ResultWord(100);
    PC := 656;
    D.Invoke(D.Target(7),4);
    Exit;
  B656:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(660); goto B660 end else begin D.Step(659); goto B659 end;
  B659:
    D.ReturnFrame();
    Exit;
  B660:
    v1 := D.Global(2);
    D.ResultWord(v1);
    D.ResultWord(2232);
    PC := 668;
    D.Invoke(D.Target(8),3);
    Exit;
  B668:
    D.ResultWord(3);
    PC := 672;
    D.Invoke(D.Target(3),24);
    Exit;
  B672:
    D.ResultWord(1);
    PC := 676;
    D.Invoke(D.Target(3),25);
    Exit;
  B676:
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 71;
    begin D.Step(681); goto B681 end;
  B681:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>71) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*31);
    D.ResultWord(v3);
    D.ResultWord(123);
    PC := 694;
    D.Invoke(D.Target(3),4);
    Exit;
  B694:
    v1 := D.Pool()+22;
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 701;
    D.Invoke(D.Target(3),4);
    Exit;
  B701:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(681); goto B681 end else begin D.Step(710); goto B710 end;
  B710:
    D.ResultWord(0);
    PC := 714;
    D.Invoke(D.Target(3),24);
    Exit;
  B714:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B715;
  begin
    case PC of
      715: goto B715;
    else D.Trap('invalid continuation') end;
  B715:
    D.Words[D.Global(2)] := 2147483520;
    D.Words[D.Global(2)] := 2147483520;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    24..69: Routine4;
    70..112: Routine5;
    113..501: Routine1;
    502..648: Routine2;
    649..714: Routine3;
    715..715: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

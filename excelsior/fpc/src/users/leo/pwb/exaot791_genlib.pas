unit ExAot791_genlib;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from pwb/genlib.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init791(var Image: TCodeModule);
procedure Run791(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init791(var Image: TCodeModule);
  const DataBytes: array[0..339] of Byte = (
    103,101,110,108,105,98,0,0,37,100,0,0,37,115,46,112,107,103,0,0,114,0,0,0,37,37,115,0,37,115,92,110,
    0,0,0,0,37,100,0,0,37,115,46,112,107,103,0,0,114,0,0,0,37,37,115,0,37,115,92,110,0,0,0,0,
    37,100,0,0,37,115,46,112,107,103,0,0,114,0,0,0,37,37,115,0,37,115,92,110,0,0,0,0,37,100,0,0,
    37,115,46,112,107,103,0,0,114,0,0,0,37,37,115,0,37,115,92,110,0,0,0,0,37,100,0,0,37,115,46,112,
    107,103,0,0,114,0,0,0,37,37,115,0,37,115,92,110,0,0,0,0,83,73,80,56,0,0,0,0,83,78,80,53,
    57,0,0,0,68,73,80,56,0,0,0,0,68,73,80,49,52,0,0,0,68,73,80,49,54,0,0,0,68,73,80,49,
    56,0,0,0,68,73,80,50,48,0,0,0,68,73,80,50,52,0,0,0,68,73,80,50,56,0,0,0,68,73,80,52,
    48,0,0,0,83,73,80,49,48,0,0,0,80,76,78,52,50,0,0,0,80,76,78,52,56,0,0,0,77,76,84,49,
    50,53,0,0,83,84,82,51,0,0,0,0,80,73,78,0,82,72,0,0,83,84,82,51,50,0,0,0,68,73,80,54,
    52,0,0,0,67,79,78,54,0,0,0,0,68,73,80,49,56,87,0,0,85,5,0,0,24,0,0,0,49,1,0,0,
    41,2,0,0,66,3,0,0,51,4,0,0,5,0,0,0,8,0,0,0);

  begin with Image do begin
    Name := 'genlib'; Path := Name+'.pas';
    Pool := 77; Procs := 6; Code := Procs;
    Multi := 1; Extra := 8;
    Globals := 12; SetLength(Imports,5);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 36;
    Imports[1].Target := 34;
    Imports[2].Target := 38;
    Imports[3].Target := 272;
    Imports[4].Target := 7;
  end end;

procedure Run791(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B24, B39, B46, B62, B67, B78, B105, B119, B128, B139, B155, B184, B187, B190, B199, B204, B229, B243, B248, B253, B254, B261, B267, B288, B302, B304;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      24: goto B24;
      39: goto B39;
      46: goto B46;
      62: goto B62;
      67: goto B67;
      78: goto B78;
      105: goto B105;
      119: goto B119;
      128: goto B128;
      139: goto B139;
      155: goto B155;
      184: goto B184;
      187: goto B187;
      190: goto B190;
      199: goto B199;
      204: goto B204;
      229: goto B229;
      243: goto B243;
      248: goto B248;
      253: goto B253;
      254: goto B254;
      261: goto B261;
      267: goto B267;
      288: goto B288;
      302: goto B302;
      304: goto B304;
    else D.Trap('invalid continuation') end;
  B24:
    D.SaveValues();
    D.Reserve(4);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := v2 div 4+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+7)] := v4;
    D.CopyWords(v4,v1,v3);
    v5 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+9)] := v5;
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 39;
    D.Invoke(D.Target(1),4);
    Exit;
  B39:
    v1 := D.Global(3);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 46;
    D.Invoke(D.Target(2),1);
    Exit;
  B46:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := SarLongInt(v2,1 and 31);
    v4 := LongInt(Int64(v3) - (1));
    v5 := LongInt(Int64(v4) * (96));
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := LongInt(Int64(96) * (v6));
    D.ResultWord(v1);
    D.ResultWord(v5);
    D.ResultWord(v7);
    PC := 62;
    D.Invoke(D.Target(2),7);
    Exit;
  B62:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 67;
    D.Invoke(D.Target(2),10);
    Exit;
  B67:
    D.Words[D.Check(D.Frame^+8)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(199); goto B199 end else begin D.Step(78); goto B78 end;
  B78:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 31;
    v4 := D.Pool()+2;
    D.ResultWord(v4);
    D.ResultWord(2);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+12)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := LongInt(Int64(v6) + (1));
    D.Words[D.Check(Int64(v5)+0)] := v7;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 105;
    D.Invoke(D.Target(4),4);
    Exit;
  B105:
    D.Release(3);
    v1 := D.Global(4);
    D.Store(v1);
    v2 := D.Words[D.Global(3)];
    v3 := D.Words[D.Global(5)];
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(v3);
    D.ResultWord(31);
    PC := 119;
    D.Invoke(D.Target(2),23);
    Exit;
  B119:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := SarLongInt(v2,1 and 31);
    v4 := Ord(v1 < v3);
    if v4=0 then begin D.Step(139); goto B139 end else begin D.Step(128); goto B128 end;
  B128:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := LongInt(Int64(v2) * (96));
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v4)+1)] := 0;
    begin D.Step(155); goto B155 end;
  B139:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := LongInt(Int64(v2) - (v3));
    v5 := LongInt(Int64(v4) - (1));
    v6 := LongInt(Int64(v5) * (96));
    D.Words[D.Check(Int64(v1)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := LongInt(Int64(96) * (v8));
    D.Words[D.Check(Int64(v7)+1)] := v9;
    begin D.Step(155); goto B155 end;
  B155:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.Words[D.Check(Int64(v3)+3)] := v4;
    v5 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v5)+4)] := 25;
    v6 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v6)+5)] := 1;
    v7 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v7)+6)] := 3;
    v8 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v8)+7)] := 1;
    v9 := D.Words[D.Global(4)];
    v10 := D.Words[D.Check(D.Frame^+9)];
    v11 := D.Check(D.Frame^+10);
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(1);
    D.ResultWord(v11);
    PC := 184;
    D.Invoke(D.Target(2),65);
    Exit;
  B184:
    v1 := D.Words[D.Check(D.Frame^+10)];
    if v1=0 then begin D.Step(190); goto B190 end else begin D.Step(187); goto B187 end;
  B187:
    D.Trap('TRAP 72');
    Exit;
  B190:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(78); goto B78 end else begin D.Step(199); goto B199 end;
  B199:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 204;
    D.Invoke(D.Target(2),12);
    Exit;
  B204:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 31;
    v4 := D.Pool()+3;
    D.ResultWord(v4);
    D.ResultWord(6);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 229;
    D.Invoke(D.Target(4),4);
    Exit;
  B229:
    D.Release(3);
    v1 := D.Global(2);
    v2 := D.Words[D.Global(5)];
    v3 := D.Pool()+5;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(31);
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 243;
    D.Invoke(D.Target(5),1);
    Exit;
  B243:
    v1 := D.ExternalWord(D.Target(5),8);
    if v1=0 then begin D.Step(254); goto B254 end else begin D.Step(248); goto B248 end;
  B248:
    v1 := D.Global(2);
    D.ResultWord(v1);
    PC := 253;
    D.Invoke(D.Target(5),3);
    Exit;
  B253:
    D.ReturnFrame();
    Exit;
  B254:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(31);
    PC := 261;
    D.Invoke(D.Target(2),14);
    Exit;
  B261:
    v1 := D.ExternalWord(D.Target(2),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(304); goto B304 end else begin D.Step(267); goto B267 end;
  B267:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 31;
    v3 := D.ExternalWord(D.Target(2),3);
    v4 := D.Pool()+6;
    v5 := -(1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(3);
    D.ResultWord(2147483520);
    D.ResultWord(v5);
    PC := 288;
    D.Invoke(D.Target(3),6);
    Exit;
  B288:
    D.Release(2);
    v1 := D.Pool()+7;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(5)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 302;
    D.Invoke(D.Target(1),5);
    Exit;
  B302:
    D.Release(1);
    begin D.Step(304); goto B304 end;
  B304:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B305, B320, B327, B341, B346, B357, B384, B398, B438, B447, B452, B477, B491, B496, B501, B502, B509, B515, B536, B550, B552;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      305: goto B305;
      320: goto B320;
      327: goto B327;
      341: goto B341;
      346: goto B346;
      357: goto B357;
      384: goto B384;
      398: goto B398;
      438: goto B438;
      447: goto B447;
      452: goto B452;
      477: goto B477;
      491: goto B491;
      496: goto B496;
      501: goto B501;
      502: goto B502;
      509: goto B509;
      515: goto B515;
      536: goto B536;
      550: goto B550;
      552: goto B552;
    else D.Trap('invalid continuation') end;
  B305:
    D.SaveValues();
    D.Reserve(4);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := v2 div 4+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+7)] := v4;
    D.CopyWords(v4,v1,v3);
    v5 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+9)] := v5;
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 320;
    D.Invoke(D.Target(1),4);
    Exit;
  B320:
    v1 := D.Global(3);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 327;
    D.Invoke(D.Target(2),1);
    Exit;
  B327:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := LongInt(Int64(v3) * (96));
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := LongInt(Int64(96) * (v5));
    D.ResultWord(v1);
    D.ResultWord(v4);
    D.ResultWord(v6);
    PC := 341;
    D.Invoke(D.Target(2),7);
    Exit;
  B341:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 346;
    D.Invoke(D.Target(2),10);
    Exit;
  B346:
    D.Words[D.Check(D.Frame^+8)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(447); goto B447 end else begin D.Step(357); goto B357 end;
  B357:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 31;
    v4 := D.Pool()+9;
    D.ResultWord(v4);
    D.ResultWord(2);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+12)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := LongInt(Int64(v6) + (1));
    D.Words[D.Check(Int64(v5)+0)] := v7;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 384;
    D.Invoke(D.Target(4),4);
    Exit;
  B384:
    D.Release(3);
    v1 := D.Global(4);
    D.Store(v1);
    v2 := D.Words[D.Global(3)];
    v3 := D.Words[D.Global(5)];
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(v3);
    D.ResultWord(31);
    PC := 398;
    D.Invoke(D.Target(2),23);
    Exit;
  B398:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := LongInt(Int64(v2) * (96));
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v4)+1)] := 0;
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    D.Words[D.Check(Int64(v5)+2)] := v6;
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    D.Words[D.Check(Int64(v7)+3)] := v8;
    v9 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v9)+4)] := 25;
    v10 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v10)+5)] := 1;
    v11 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v11)+6)] := 3;
    v12 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v12)+7)] := 1;
    v13 := D.Words[D.Global(4)];
    v14 := D.Words[D.Check(D.Frame^+9)];
    v15 := D.Check(D.Frame^+10);
    D.ResultWord(v13);
    D.ResultWord(v14);
    D.ResultWord(1);
    D.ResultWord(v15);
    PC := 438;
    D.Invoke(D.Target(2),65);
    Exit;
  B438:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(357); goto B357 end else begin D.Step(447); goto B447 end;
  B447:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 452;
    D.Invoke(D.Target(2),12);
    Exit;
  B452:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 31;
    v4 := D.Pool()+10;
    D.ResultWord(v4);
    D.ResultWord(6);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 477;
    D.Invoke(D.Target(4),4);
    Exit;
  B477:
    D.Release(3);
    v1 := D.Global(2);
    v2 := D.Words[D.Global(5)];
    v3 := D.Pool()+12;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(31);
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 491;
    D.Invoke(D.Target(5),1);
    Exit;
  B491:
    v1 := D.ExternalWord(D.Target(5),8);
    if v1=0 then begin D.Step(502); goto B502 end else begin D.Step(496); goto B496 end;
  B496:
    v1 := D.Global(2);
    D.ResultWord(v1);
    PC := 501;
    D.Invoke(D.Target(5),3);
    Exit;
  B501:
    D.ReturnFrame();
    Exit;
  B502:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(31);
    PC := 509;
    D.Invoke(D.Target(2),14);
    Exit;
  B509:
    v1 := D.ExternalWord(D.Target(2),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(552); goto B552 end else begin D.Step(515); goto B515 end;
  B515:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 31;
    v3 := D.ExternalWord(D.Target(2),3);
    v4 := D.Pool()+13;
    v5 := -(1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(3);
    D.ResultWord(2147483520);
    D.ResultWord(v5);
    PC := 536;
    D.Invoke(D.Target(3),6);
    Exit;
  B536:
    D.Release(2);
    v1 := D.Pool()+14;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(5)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 550;
    D.Invoke(D.Target(1),5);
    Exit;
  B550:
    D.Release(1);
    begin D.Step(552); goto B552 end;
  B552:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B553, B568, B575, B591, B596, B607, B618, B649, B663, B710, B719, B728, B733, B758, B772, B777, B782, B783, B790, B796, B817, B831, B833;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20: LongInt;
  begin
    case PC of
      553: goto B553;
      568: goto B568;
      575: goto B575;
      591: goto B591;
      596: goto B596;
      607: goto B607;
      618: goto B618;
      649: goto B649;
      663: goto B663;
      710: goto B710;
      719: goto B719;
      728: goto B728;
      733: goto B733;
      758: goto B758;
      772: goto B772;
      777: goto B777;
      782: goto B782;
      783: goto B783;
      790: goto B790;
      796: goto B796;
      817: goto B817;
      831: goto B831;
      833: goto B833;
    else D.Trap('invalid continuation') end;
  B553:
    D.SaveValues();
    D.Reserve(6);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := v2 div 4+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+7)] := v4;
    D.CopyWords(v4,v1,v3);
    v5 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+10)] := v5;
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 568;
    D.Invoke(D.Target(1),4);
    Exit;
  B568:
    v1 := D.Global(3);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 575;
    D.Invoke(D.Target(2),1);
    Exit;
  B575:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := LongInt(Int64(v3) * (96));
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := LongInt(Int64(v5) - (1));
    v7 := LongInt(Int64(v6) * (96));
    D.ResultWord(v1);
    D.ResultWord(v4);
    D.ResultWord(v7);
    PC := 591;
    D.Invoke(D.Target(2),7);
    Exit;
  B591:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 596;
    D.Invoke(D.Target(2),10);
    Exit;
  B596:
    D.Words[D.Check(D.Frame^+8)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(728); goto B728 end else begin D.Step(607); goto B607 end;
  B607:
    D.Words[D.Check(D.Frame^+9)] := 0;
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+13)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(719); goto B719 end else begin D.Step(618); goto B618 end;
  B618:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+14)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 31;
    v4 := D.Pool()+16;
    D.ResultWord(v4);
    D.ResultWord(2);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+14)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := LongInt(Int64(v6) * (v7));
    v9 := D.Words[D.Check(D.Frame^+9)];
    v10 := LongInt(Int64(v8) + (v9));
    v11 := LongInt(Int64(v10) + (1));
    D.Words[D.Check(Int64(v5)+0)] := v11;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 649;
    D.Invoke(D.Target(4),4);
    Exit;
  B649:
    D.Release(3);
    v1 := D.Global(4);
    D.Store(v1);
    v2 := D.Words[D.Global(3)];
    v3 := D.Words[D.Global(5)];
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(v3);
    D.ResultWord(31);
    PC := 663;
    D.Invoke(D.Target(2),23);
    Exit;
  B663:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v2) * (96));
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := LongInt(Int64(v5) - (1));
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := LongInt(Int64(v6) - (v7));
    v9 := LongInt(Int64(v8) * (96));
    D.Words[D.Check(Int64(v4)+1)] := v9;
    v10 := D.Words[D.Check(D.Frame^+10)];
    v11 := D.Words[D.Check(Int64(v10)+0)];
    D.Words[D.Check(Int64(v10)+2)] := v11;
    v12 := D.Words[D.Check(D.Frame^+10)];
    v13 := D.Words[D.Check(Int64(v12)+1)];
    D.Words[D.Check(Int64(v12)+3)] := v13;
    v14 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v14)+4)] := 25;
    v15 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v15)+5)] := 1;
    v16 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v16)+6)] := 3;
    v17 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v17)+7)] := 1;
    v18 := D.Words[D.Global(4)];
    v19 := D.Words[D.Check(D.Frame^+10)];
    v20 := D.Check(D.Frame^+11);
    D.ResultWord(v18);
    D.ResultWord(v19);
    D.ResultWord(1);
    D.ResultWord(v20);
    PC := 710;
    D.Invoke(D.Target(2),65);
    Exit;
  B710:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(618); goto B618 end else begin D.Step(719); goto B719 end;
  B719:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(607); goto B607 end else begin D.Step(728); goto B728 end;
  B728:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 733;
    D.Invoke(D.Target(2),12);
    Exit;
  B733:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 31;
    v4 := D.Pool()+17;
    D.ResultWord(v4);
    D.ResultWord(6);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+12)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 758;
    D.Invoke(D.Target(4),4);
    Exit;
  B758:
    D.Release(3);
    v1 := D.Global(2);
    v2 := D.Words[D.Global(5)];
    v3 := D.Pool()+19;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(31);
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 772;
    D.Invoke(D.Target(5),1);
    Exit;
  B772:
    v1 := D.ExternalWord(D.Target(5),8);
    if v1=0 then begin D.Step(783); goto B783 end else begin D.Step(777); goto B777 end;
  B777:
    v1 := D.Global(2);
    D.ResultWord(v1);
    PC := 782;
    D.Invoke(D.Target(5),3);
    Exit;
  B782:
    D.ReturnFrame();
    Exit;
  B783:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(31);
    PC := 790;
    D.Invoke(D.Target(2),14);
    Exit;
  B790:
    v1 := D.ExternalWord(D.Target(2),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(833); goto B833 end else begin D.Step(796); goto B796 end;
  B796:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 31;
    v3 := D.ExternalWord(D.Target(2),3);
    v4 := D.Pool()+20;
    v5 := -(1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(3);
    D.ResultWord(2147483520);
    D.ResultWord(v5);
    PC := 817;
    D.Invoke(D.Target(3),6);
    Exit;
  B817:
    D.Release(2);
    v1 := D.Pool()+21;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(5)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 831;
    D.Invoke(D.Target(1),5);
    Exit;
  B831:
    D.Release(1);
    begin D.Step(833); goto B833 end;
  B833:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B834, B851, B858, B868, B873, B877, B904, B918, B960, B969, B974, B999, B1013, B1018, B1023, B1024, B1031, B1037, B1058, B1072, B1074;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      834: goto B834;
      851: goto B851;
      858: goto B858;
      868: goto B868;
      873: goto B873;
      877: goto B877;
      904: goto B904;
      918: goto B918;
      960: goto B960;
      969: goto B969;
      974: goto B974;
      999: goto B999;
      1013: goto B1013;
      1018: goto B1018;
      1023: goto B1023;
      1024: goto B1024;
      1031: goto B1031;
      1037: goto B1037;
      1058: goto B1058;
      1072: goto B1072;
      1074: goto B1074;
    else D.Trap('invalid continuation') end;
  B834:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := v5 div 4+1;
    v7 := D.Reserve(v6);
    D.Words[D.Check(D.Frame^+6)] := v7;
    D.CopyWords(v7,v4,v6);
    v8 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+8)] := v8;
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v9);
    D.ResultWord(v10);
    PC := 851;
    D.Invoke(D.Target(1),4);
    Exit;
  B851:
    v1 := D.Global(3);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 858;
    D.Invoke(D.Target(2),1);
    Exit;
  B858:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(96) * (v2));
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(96);
    PC := 868;
    D.Invoke(D.Target(2),7);
    Exit;
  B868:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 873;
    D.Invoke(D.Target(2),10);
    Exit;
  B873:
    D.Words[D.Check(D.Frame^+7)] := 0;
    D.Words[D.Check(D.Frame^+10)] := 1;
    begin D.Step(877); goto B877 end;
  B877:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 31;
    v4 := D.Pool()+23;
    D.ResultWord(v4);
    D.ResultWord(2);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := LongInt(Int64(v6) + (1));
    D.Words[D.Check(Int64(v5)+0)] := v7;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 904;
    D.Invoke(D.Target(4),4);
    Exit;
  B904:
    D.Release(3);
    v1 := D.Global(4);
    D.Store(v1);
    v2 := D.Words[D.Global(3)];
    v3 := D.Words[D.Global(5)];
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(v3);
    D.ResultWord(31);
    PC := 918;
    D.Invoke(D.Target(2),23);
    Exit;
  B918:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v2) * (v3));
    v5 := LongInt(Int64(v4) * (96));
    D.Words[D.Check(Int64(v1)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v6)+1)] := 0;
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    D.Words[D.Check(Int64(v7)+2)] := v8;
    v9 := D.Words[D.Check(D.Frame^+8)];
    v10 := D.Words[D.Check(Int64(v9)+1)];
    D.Words[D.Check(Int64(v9)+3)] := v10;
    v11 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v11)+4)] := 25;
    v12 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v12)+5)] := 1;
    v13 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v13)+6)] := 3;
    v14 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v14)+7)] := 1;
    v15 := D.Words[D.Global(4)];
    v16 := D.Words[D.Check(D.Frame^+8)];
    v17 := D.Check(D.Frame^+9);
    D.ResultWord(v15);
    D.ResultWord(v16);
    D.ResultWord(1);
    D.ResultWord(v17);
    PC := 960;
    D.Invoke(D.Target(2),65);
    Exit;
  B960:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(877); goto B877 end else begin D.Step(969); goto B969 end;
  B969:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 974;
    D.Invoke(D.Target(2),12);
    Exit;
  B974:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 31;
    v4 := D.Pool()+24;
    D.ResultWord(v4);
    D.ResultWord(6);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 999;
    D.Invoke(D.Target(4),4);
    Exit;
  B999:
    D.Release(3);
    v1 := D.Global(2);
    v2 := D.Words[D.Global(5)];
    v3 := D.Pool()+26;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(31);
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 1013;
    D.Invoke(D.Target(5),1);
    Exit;
  B1013:
    v1 := D.ExternalWord(D.Target(5),8);
    if v1=0 then begin D.Step(1024); goto B1024 end else begin D.Step(1018); goto B1018 end;
  B1018:
    v1 := D.Global(2);
    D.ResultWord(v1);
    PC := 1023;
    D.Invoke(D.Target(5),3);
    Exit;
  B1023:
    D.ReturnFrame();
    Exit;
  B1024:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(31);
    PC := 1031;
    D.Invoke(D.Target(2),14);
    Exit;
  B1031:
    v1 := D.ExternalWord(D.Target(2),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1074); goto B1074 end else begin D.Step(1037); goto B1037 end;
  B1037:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 31;
    v3 := D.ExternalWord(D.Target(2),3);
    v4 := D.Pool()+27;
    v5 := -(1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(3);
    D.ResultWord(2147483520);
    D.ResultWord(v5);
    PC := 1058;
    D.Invoke(D.Target(3),6);
    Exit;
  B1058:
    D.Release(2);
    v1 := D.Pool()+28;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(5)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1072;
    D.Invoke(D.Target(1),5);
    Exit;
  B1072:
    D.Release(1);
    begin D.Step(1074); goto B1074 end;
  B1074:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B1075, B1090, B1097, B1117, B1122, B1133, B1160, B1174, B1183, B1201, B1221, B1250, B1259, B1264, B1289, B1303, B1308, B1313, B1314, B1321, B1327, B1348, B1362, B1364;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      1075: goto B1075;
      1090: goto B1090;
      1097: goto B1097;
      1117: goto B1117;
      1122: goto B1122;
      1133: goto B1133;
      1160: goto B1160;
      1174: goto B1174;
      1183: goto B1183;
      1201: goto B1201;
      1221: goto B1221;
      1250: goto B1250;
      1259: goto B1259;
      1264: goto B1264;
      1289: goto B1289;
      1303: goto B1303;
      1308: goto B1308;
      1313: goto B1313;
      1314: goto B1314;
      1321: goto B1321;
      1327: goto B1327;
      1348: goto B1348;
      1362: goto B1362;
      1364: goto B1364;
    else D.Trap('invalid continuation') end;
  B1075:
    D.SaveValues();
    D.Reserve(4);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := v2 div 4+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+7)] := v4;
    D.CopyWords(v4,v1,v3);
    v5 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+9)] := v5;
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 1090;
    D.Invoke(D.Target(1),4);
    Exit;
  B1090:
    v1 := D.Global(3);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1097;
    D.Invoke(D.Target(2),1);
    Exit;
  B1097:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := SarLongInt(v2,1 and 31);
    v4 := LongInt(Int64(v3) + (1));
    v5 := SarLongInt(v4,1 and 31);
    v6 := LongInt(Int64(v5) - (1));
    v7 := LongInt(Int64(v6) * (96));
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := LongInt(Int64(96) * (v8));
    D.ResultWord(v1);
    D.ResultWord(v7);
    D.ResultWord(v9);
    PC := 1117;
    D.Invoke(D.Target(2),7);
    Exit;
  B1117:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 1122;
    D.Invoke(D.Target(2),10);
    Exit;
  B1122:
    D.Words[D.Check(D.Frame^+8)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(1259); goto B1259 end else begin D.Step(1133); goto B1133 end;
  B1133:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 31;
    v4 := D.Pool()+30;
    D.ResultWord(v4);
    D.ResultWord(2);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+12)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := LongInt(Int64(v6) + (1));
    D.Words[D.Check(Int64(v5)+0)] := v7;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 1160;
    D.Invoke(D.Target(4),4);
    Exit;
  B1160:
    D.Release(3);
    v1 := D.Global(4);
    D.Store(v1);
    v2 := D.Words[D.Global(3)];
    v3 := D.Words[D.Global(5)];
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(v3);
    D.ResultWord(31);
    PC := 1174;
    D.Invoke(D.Target(2),23);
    Exit;
  B1174:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := SarLongInt(v2,1 and 31);
    v4 := Ord(v1 < v3);
    if v4=0 then begin D.Step(1201); goto B1201 end else begin D.Step(1183); goto B1183 end;
  B1183:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := LongInt(Int64(v2) * (48));
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := LongInt(Int64(v5) + (1));
    v7 := v6 and (1);
    v8 := LongInt(Int64(v7) * (96));
    D.Words[D.Check(Int64(v4)+1)] := v8;
    begin D.Step(1221); goto B1221 end;
  B1201:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := LongInt(Int64(v2) - (v3));
    v5 := LongInt(Int64(v4) - (1));
    v6 := LongInt(Int64(v5) * (48));
    D.Words[D.Check(Int64(v1)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(D.Frame^+8)];
    v10 := v9 and (1);
    v11 := LongInt(Int64(v8) - (v10));
    v12 := LongInt(Int64(96) * (v11));
    D.Words[D.Check(Int64(v7)+1)] := v12;
    begin D.Step(1221); goto B1221 end;
  B1221:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.Words[D.Check(Int64(v3)+3)] := v4;
    v5 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v5)+4)] := 25;
    v6 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v6)+5)] := 1;
    v7 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v7)+6)] := 3;
    v8 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v8)+7)] := 1;
    v9 := D.Words[D.Global(4)];
    v10 := D.Words[D.Check(D.Frame^+9)];
    v11 := D.Check(D.Frame^+10);
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(1);
    D.ResultWord(v11);
    PC := 1250;
    D.Invoke(D.Target(2),65);
    Exit;
  B1250:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1133); goto B1133 end else begin D.Step(1259); goto B1259 end;
  B1259:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 1264;
    D.Invoke(D.Target(2),12);
    Exit;
  B1264:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 31;
    v4 := D.Pool()+31;
    D.ResultWord(v4);
    D.ResultWord(6);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 1289;
    D.Invoke(D.Target(4),4);
    Exit;
  B1289:
    D.Release(3);
    v1 := D.Global(2);
    v2 := D.Words[D.Global(5)];
    v3 := D.Pool()+33;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(31);
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 1303;
    D.Invoke(D.Target(5),1);
    Exit;
  B1303:
    v1 := D.ExternalWord(D.Target(5),8);
    if v1=0 then begin D.Step(1314); goto B1314 end else begin D.Step(1308); goto B1308 end;
  B1308:
    v1 := D.Global(2);
    D.ResultWord(v1);
    PC := 1313;
    D.Invoke(D.Target(5),3);
    Exit;
  B1313:
    D.ReturnFrame();
    Exit;
  B1314:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(31);
    PC := 1321;
    D.Invoke(D.Target(2),14);
    Exit;
  B1321:
    v1 := D.ExternalWord(D.Target(2),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1364); goto B1364 end else begin D.Step(1327); goto B1327 end;
  B1327:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 31;
    v3 := D.ExternalWord(D.Target(2),3);
    v4 := D.Pool()+34;
    v5 := -(1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(3);
    D.ResultWord(2147483520);
    D.ResultWord(v5);
    PC := 1348;
    D.Invoke(D.Target(3),6);
    Exit;
  B1348:
    D.Release(2);
    v1 := D.Pool()+35;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(5)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1362;
    D.Invoke(D.Target(1),5);
    Exit;
  B1362:
    D.Release(1);
    begin D.Step(1364); goto B1364 end;
  B1364:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B1365, B1378, B1386, B1393, B1400, B1408, B1416, B1424, B1432, B1440, B1448, B1455, B1463, B1471, B1478, B1485, B1492, B1498, B1506, B1514, B1521, B1529;
  var v1: LongInt;
  begin
    case PC of
      1365: goto B1365;
      1378: goto B1378;
      1386: goto B1386;
      1393: goto B1393;
      1400: goto B1400;
      1408: goto B1408;
      1416: goto B1416;
      1424: goto B1424;
      1432: goto B1432;
      1440: goto B1440;
      1448: goto B1448;
      1455: goto B1455;
      1463: goto B1463;
      1471: goto B1471;
      1478: goto B1478;
      1485: goto B1485;
      1492: goto B1492;
      1498: goto B1498;
      1506: goto B1506;
      1514: goto B1514;
      1521: goto B1521;
      1529: goto B1529;
    else D.Trap('invalid continuation') end;
  B1365:
    D.Words[D.Global(2)] := 2147483520;
    D.Words[D.Global(3)] := 2147483520;
    D.Words[D.Global(4)] := 2147483520;
    v1 := D.Pool()+37;
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(1);
    D.ResultWord(8);
    PC := 1378;
    D.Enter(2,D.Frame^);
    Exit;
  B1378:
    v1 := D.Pool()+39;
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(32);
    D.ResultWord(3);
    PC := 1386;
    D.Enter(3,D.Frame^);
    Exit;
  B1386:
    v1 := D.Pool()+41;
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(3);
    D.ResultWord(8);
    PC := 1393;
    D.Enter(1,D.Frame^);
    Exit;
  B1393:
    v1 := D.Pool()+43;
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(3);
    D.ResultWord(14);
    PC := 1400;
    D.Enter(1,D.Frame^);
    Exit;
  B1400:
    v1 := D.Pool()+45;
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(3);
    D.ResultWord(16);
    PC := 1408;
    D.Enter(1,D.Frame^);
    Exit;
  B1408:
    v1 := D.Pool()+47;
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(3);
    D.ResultWord(18);
    PC := 1416;
    D.Enter(1,D.Frame^);
    Exit;
  B1416:
    v1 := D.Pool()+49;
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(3);
    D.ResultWord(20);
    PC := 1424;
    D.Enter(1,D.Frame^);
    Exit;
  B1424:
    v1 := D.Pool()+51;
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(6);
    D.ResultWord(24);
    PC := 1432;
    D.Enter(1,D.Frame^);
    Exit;
  B1432:
    v1 := D.Pool()+53;
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(6);
    D.ResultWord(28);
    PC := 1440;
    D.Enter(1,D.Frame^);
    Exit;
  B1440:
    v1 := D.Pool()+55;
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(6);
    D.ResultWord(40);
    PC := 1448;
    D.Enter(1,D.Frame^);
    Exit;
  B1448:
    v1 := D.Pool()+57;
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(1);
    D.ResultWord(10);
    PC := 1455;
    D.Enter(2,D.Frame^);
    Exit;
  B1455:
    v1 := D.Pool()+59;
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(10);
    D.ResultWord(42);
    PC := 1463;
    D.Enter(5,D.Frame^);
    Exit;
  B1463:
    v1 := D.Pool()+61;
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(10);
    D.ResultWord(48);
    PC := 1471;
    D.Enter(5,D.Frame^);
    Exit;
  B1471:
    v1 := D.Pool()+63;
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(1);
    D.ResultWord(2);
    PC := 1478;
    D.Enter(2,D.Frame^);
    Exit;
  B1478:
    v1 := D.Pool()+65;
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(1);
    D.ResultWord(3);
    PC := 1485;
    D.Enter(2,D.Frame^);
    Exit;
  B1485:
    v1 := D.Pool()+67;
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(1);
    D.ResultWord(1);
    PC := 1492;
    D.Enter(2,D.Frame^);
    Exit;
  B1492:
    v1 := D.Pool()+68;
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(4);
    PC := 1498;
    D.Enter(4,D.Frame^);
    Exit;
  B1498:
    v1 := D.Pool()+69;
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(1);
    D.ResultWord(32);
    PC := 1506;
    D.Enter(2,D.Frame^);
    Exit;
  B1506:
    v1 := D.Pool()+71;
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(9);
    D.ResultWord(64);
    PC := 1514;
    D.Enter(1,D.Frame^);
    Exit;
  B1514:
    v1 := D.Pool()+73;
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(1);
    D.ResultWord(6);
    PC := 1521;
    D.Enter(1,D.Frame^);
    Exit;
  B1521:
    v1 := D.Pool()+75;
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(4);
    D.ResultWord(18);
    PC := 1529;
    D.Enter(1,D.Frame^);
    Exit;
  B1529:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    24..304: Routine1;
    305..552: Routine2;
    553..833: Routine3;
    834..1074: Routine4;
    1075..1364: Routine5;
    1365..1529: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

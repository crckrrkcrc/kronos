unit ExAot828_d31g;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from 3d3/d31g.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init828(var Image: TCodeModule);
procedure Run828(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init828(var Image: TCodeModule);
  const DataBytes: array[0..783] of Byte = (
    100,51,49,103,0,0,0,0,99,97,110,39,116,0,0,0,37,115,46,51,100,98,0,0,114,0,0,0,37,115,32,111,
    112,101,110,32,102,105,108,101,32,34,37,115,34,58,32,37,37,115,92,110,0,0,0,0,101,109,112,116,121,32,102,105,
    108,101,32,34,37,115,34,92,110,0,0,0,37,115,32,114,101,97,100,32,102,105,108,101,32,34,37,115,34,58,32,37,
    37,115,92,110,0,0,0,0,37,115,32,119,114,105,116,101,32,102,105,108,101,32,34,37,115,34,58,32,37,37,115,92,
    110,0,0,0,37,115,46,37,115,0,0,0,111,98,106,103,49,0,0,0,109,0,0,0,37,115,32,111,112,101,110,32,
    102,105,108,101,32,34,37,115,34,58,32,37,37,115,92,110,0,0,0,0,37,115,32,99,108,111,115,101,32,102,105,108,
    101,32,34,37,115,34,58,32,37,37,115,92,110,0,0,0,69,82,82,79,82,58,32,115,121,110,116,97,120,46,32,65,
    116,32,108,105,110,101,61,37,51,100,32,99,111,108,61,37,51,100,32,42,42,42,92,110,37,115,92,110,0,0,0,0,
    117,110,101,120,112,99,101,116,101,100,32,101,110,100,32,111,102,32,102,105,108,101,0,0,34,40,34,32,101,120,112,101,
    99,116,101,100,0,0,0,0,88,45,99,111,111,114,100,105,110,97,116,101,32,101,120,112,101,99,116,101,100,0,0,0,
    89,45,99,111,111,114,100,105,110,97,116,101,32,101,120,112,101,99,116,101,100,0,0,0,90,45,99,111,111,114,100,105,
    110,97,116,101,32,101,120,112,101,99,116,101,100,0,0,0,34,41,34,32,101,120,112,101,99,116,101,100,0,0,0,0,
    34,99,111,108,111,114,34,32,101,120,112,101,99,116,101,100,0,0,0,0,34,99,111,108,111,114,34,32,101,120,112,101,
    99,116,101,100,0,0,0,0,34,99,111,108,111,114,34,32,101,120,112,101,99,116,101,100,0,0,0,0,83,84,65,84,
    73,83,84,73,67,83,58,92,110,32,32,79,98,106,101,99,116,32,34,37,115,34,32,116,114,105,97,110,103,108,101,115,
    61,37,100,32,116,111,112,115,61,37,100,92,110,0,0,0,42,42,42,42,42,42,42,92,110,0,0,0,116,114,105,61,
    37,100,32,116,111,112,61,37,100,32,108,105,115,116,61,37,100,92,110,0,105,100,101,110,116,32,101,120,112,101,99,116,
    101,100,0,0,105,100,101,110,116,32,101,120,112,101,99,116,101,100,0,0,84,82,73,65,0,0,0,0,76,73,78,69,
    0,0,0,0,82,69,67,84,0,0,0,0,69,78,68,0,109,117,115,116,32,98,101,32,111,98,106,101,99,116,39,115,
    32,110,97,109,101,0,0,0,34,84,82,73,65,34,32,101,120,112,101,99,116,101,100,0,79,66,74,69,67,84,0,0,
    34,46,34,32,111,114,32,34,79,66,74,69,67,84,34,32,101,120,112,101,99,116,101,100,0,0,0,0,0,0,0,0,
    70,12,0,0,88,0,0,0,106,0,0,0,123,0,0,0,138,0,0,0,90,1,0,0,140,1,0,0,134,2,0,0,
    162,2,0,0,204,2,0,0,12,3,0,0,156,3,0,0,237,3,0,0,220,4,0,0,46,5,0,0,202,5,0,0,
    94,6,0,0,83,7,0,0,87,9,0,0,96,10,0,0,199,10,0,0,35,12,0,0,19,0,0,0,16,0,0,0,
    17,0,0,0,4,0,0,0,14,0,0,0,32,0,0,0);

  begin with Image do begin
    Name := 'd31g'; Path := Name+'.pas';
    Pool := 168; Procs := 22; Code := Procs;
    Multi := 3; Extra := 52;
    Globals := 33; SetLength(Imports,12);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 261;
    Imports[1].Target := 37;
    Imports[2].Target := 35;
    Imports[3].Target := 258;
    Imports[4].Target := 74;
    Imports[5].Target := 7;
    Imports[6].Target := 34;
    Imports[7].Target := 45;
    Imports[8].Target := 41;
    Imports[9].Target := 36;
    Imports[10].Target := 55;
    Imports[11].Target := 32;
  end end;

procedure Run828(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B88;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      88: goto B88;
    else D.Trap('invalid continuation') end;
  B88:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+(0))] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := LongInt(Int64(v6) + (1));
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := LongInt(Int64(v8) + (0));
    v10 := D.Words[D.Check(D.Frame^+5)];
    D.ForwardWords(v7,v9,v10);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B106;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      106: goto B106;
    else D.Trap('invalid continuation') end;
  B106:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+(0))] := 0;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v4) + (1));
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := LongInt(Int64(v6) + (0));
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.ForwardWords(v5,v7,v8);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B123;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      123: goto B123;
    else D.Trap('invalid continuation') end;
  B123:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    D.Words[D.Check(Int64(v5)+0)] := v7;
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v8)+0)] := v9;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B138, B173, B187, B193, B218, B224, B228, B234, B247, B253, B268, B289, B295, B320, B326, B331;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      138: goto B138;
      173: goto B173;
      187: goto B187;
      193: goto B193;
      218: goto B218;
      224: goto B224;
      228: goto B228;
      234: goto B234;
      247: goto B247;
      253: goto B253;
      268: goto B268;
      289: goto B289;
      295: goto B295;
      320: goto B320;
      326: goto B326;
      331: goto B331;
    else D.Trap('invalid continuation') end;
  B138:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(32);
    D.Words[D.Check(D.Frame^+7)] := v3;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v4 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+9)] := v4;
    v5 := D.Reserve(2);
    v6 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v5)+1)] := v6;
    D.Words[D.Check(Int64(v5)+0)] := 127;
    v7 := D.Pool()+4;
    D.ResultWord(v7);
    D.ResultWord(6);
    D.SaveValues();
    v8 := D.Words[D.Check(D.Frame^+9)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v8)+0)] := v9;
    D.RestoreValues(v8);
    D.ResultWord(0);
    PC := 173;
    D.Invoke(D.Target(6),4);
    Exit;
  B173:
    D.Release(3);
    v1 := D.Check(D.Frame^+8);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Pool()+6;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(127);
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 187;
    D.Invoke(D.Target(3),1);
    Exit;
  B187:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(224); goto B224 end else begin D.Step(193); goto B193 end;
  B193:
    v1 := D.ExternalWord(D.Target(3),9);
    v2 := D.Pool()+7;
    v3 := D.Reserve(2);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(24);
    D.SaveValues();
    D.Store(v3);
    v4 := D.Take();
    v5 := D.Pool()+2;
    D.Words[D.Check(Int64(v4)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v4)+1)] := v6;
    D.RestoreValues(v4);
    D.ResultWord(1);
    PC := 218;
    D.Invoke(D.Target(4),13);
    Exit;
  B218:
    D.Release(2);
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B224:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 228;
    D.Invoke(D.Target(3),18);
    Exit;
  B228:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(253); goto B253 end else begin D.Step(234); goto B234 end;
  B234:
    v1 := D.Pool()+14;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(17);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 247;
    D.Invoke(D.Target(4),12);
    Exit;
  B247:
    D.Release(1);
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B253:
    v1 := D.Global(3);
    v2 := D.Global(4);
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := LongInt(Int64(v4) + (2));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v5);
    D.ResultWord(1);
    PC := 268;
    D.Invoke(D.Target(11),3);
    Exit;
  B268:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Global(4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(30);
    v4 := D.Words[D.Global(3)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := LongInt(Int64(v5) + (1));
    v7 := D.Words[D.Global(4)];
    if (v6<0) or (v6>v7) then D.Trap('range');
    D.Bytes[D.ByteIndex(v4,v6)] := Byte(0);
    v8 := D.Words[D.Check(D.Frame^+8)];
    v9 := D.Words[D.Global(3)];
    v10 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    PC := 289;
    D.Invoke(D.Target(3),30);
    Exit;
  B289:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(326); goto B326 end else begin D.Step(295); goto B295 end;
  B295:
    v1 := D.ExternalWord(D.Target(3),9);
    v2 := D.Pool()+19;
    v3 := D.Reserve(2);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(24);
    D.SaveValues();
    D.Store(v3);
    v4 := D.Take();
    v5 := D.Pool()+2;
    D.Words[D.Check(Int64(v4)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v4)+1)] := v6;
    D.RestoreValues(v4);
    D.ResultWord(1);
    PC := 320;
    D.Invoke(D.Target(4),13);
    Exit;
  B320:
    D.Release(2);
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B326:
    v1 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    PC := 331;
    D.Invoke(D.Target(3),3);
    Exit;
  B331:
    D.Words[D.Global(5)] := 0;
    D.Words[D.Global(7)] := 0;
    D.Words[D.Global(6)] := 0;
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Global(4)];
    if (0<0) or (0>v2) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,0)];
    D.Words[D.Global(8)] := v3;
    D.Words[D.Global(11)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B346, B358, B364, B389, B395;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      346: goto B346;
      358: goto B358;
      364: goto B364;
      389: goto B389;
      395: goto B395;
    else D.Trap('invalid continuation') end;
  B346:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(13)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := LongInt(Cardinal(v5) shl (2 and 31));
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v6);
    PC := 358;
    D.Invoke(D.Target(3),31);
    Exit;
  B358:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(395); goto B395 end else begin D.Step(364); goto B364 end;
  B364:
    v1 := D.ExternalWord(D.Target(3),9);
    v2 := D.Pool()+26;
    v3 := D.Reserve(2);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(25);
    D.SaveValues();
    D.Store(v3);
    v4 := D.Take();
    v5 := D.Pool()+2;
    D.Words[D.Check(Int64(v4)+0)] := v5;
    v6 := D.Words[D.Global(14)];
    D.Words[D.Check(Int64(v4)+1)] := v6;
    D.RestoreValues(v4);
    D.ResultWord(1);
    PC := 389;
    D.Invoke(D.Target(4),13);
    Exit;
  B389:
    D.Release(2);
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B395:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B396, B434, B477, B485, B510, B516, B553, B562, B571, B581, B592, B603, B608, B614, B639, B645;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20: LongInt;
  begin
    case PC of
      396: goto B396;
      434: goto B434;
      477: goto B477;
      485: goto B485;
      510: goto B510;
      516: goto B516;
      553: goto B553;
      562: goto B562;
      571: goto B571;
      581: goto B581;
      592: goto B592;
      603: goto B603;
      608: goto B608;
      614: goto B614;
      639: goto B639;
      645: goto B645;
    else D.Trap('invalid continuation') end;
  B396:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(23);
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Reserve(2);
    v5 := D.Words[D.Global(14)];
    D.Words[D.Check(Int64(v4)+1)] := v5;
    D.Words[D.Check(Int64(v4)+0)] := 127;
    v6 := D.Pool()+33;
    D.ResultWord(v6);
    D.ResultWord(5);
    D.SaveValues();
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    D.Words[D.Check(Int64(v7)+0)] := v9;
    v10 := D.Pool()+35;
    D.Words[D.Check(Int64(v7)+1)] := v10;
    D.RestoreValues(v7);
    D.ResultWord(1);
    PC := 434;
    D.Invoke(D.Target(6),4);
    Exit;
  B434:
    D.Release(4);
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := LongInt(Int64(v2) + (4));
    v4 := SarLongInt(v3,2 and 31);
    v5 := LongInt(Int64(23) + (v4));
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+16)];
    v8 := LongInt(Int64(v7) + (1));
    v9 := LongInt(Cardinal(v8) shl (2 and 31));
    v10 := LongInt(Int64(v5) + (v9));
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := D.Words[D.Check(Int64(v11)+14)];
    v13 := LongInt(Int64(v12) + (1));
    v14 := LongInt(Int64(v13) * (14));
    v15 := LongInt(Int64(v10) + (v14));
    D.Words[D.Check(D.Frame^+5)] := v15;
    v16 := D.Global(13);
    D.Store(v16);
    v17 := D.Words[D.Global(14)];
    v18 := D.Pool()+37;
    v19 := D.Words[D.Check(D.Frame^+5)];
    v20 := LongInt(Cardinal(v19) shl (2 and 31));
    D.ResultWord(v17);
    D.ResultWord(127);
    D.ResultWord(v18);
    D.ResultWord(1);
    D.ResultWord(v20);
    PC := 477;
    D.Invoke(D.Target(3),2);
    Exit;
  B477:
    D.Release(1);
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(516); goto B516 end else begin D.Step(485); goto B485 end;
  B485:
    v1 := D.ExternalWord(D.Target(3),9);
    v2 := D.Pool()+38;
    v3 := D.Reserve(2);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(24);
    D.SaveValues();
    D.Store(v3);
    v4 := D.Take();
    v5 := D.Pool()+2;
    D.Words[D.Check(Int64(v4)+0)] := v5;
    v6 := D.Words[D.Global(14)];
    D.Words[D.Check(Int64(v4)+1)] := v6;
    D.RestoreValues(v4);
    D.ResultWord(1);
    PC := 510;
    D.Invoke(D.Target(4),13);
    Exit;
  B510:
    D.Release(2);
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B516:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ForwardWords(v1,v2,23);
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+7)] := v3;
    D.Words[D.Check(Int64(v3)+21)] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := -(1);
    D.Words[D.Check(Int64(v4)+22)] := v5;
    v6 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v6)+19)] := 2147483520;
    v7 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v7)+0)] := 2147483520;
    v8 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v8)+13)] := 2147483520;
    v9 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v9)+15)] := 2147483520;
    v10 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v10)+17)] := 2147483520;
    v11 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v11);
    D.ResultWord(23);
    PC := 553;
    D.Enter(5,D.Frame^);
    Exit;
  B553:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := LongInt(Int64(v4) + (4));
    v6 := SarLongInt(v5,2 and 31);
    D.ResultWord(v2);
    D.ResultWord(v6);
    PC := 562;
    D.Enter(5,D.Frame^);
    Exit;
  B562:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+14)];
    v5 := LongInt(Int64(v4) + (1));
    v6 := LongInt(Int64(v5) * (14));
    D.ResultWord(v2);
    D.ResultWord(v6);
    PC := 571;
    D.Enter(5,D.Frame^);
    Exit;
  B571:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+15)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+16)];
    v5 := LongInt(Int64(v4) + (1));
    v6 := LongInt(Cardinal(v5) shl (2 and 31));
    D.ResultWord(v2);
    D.ResultWord(v6);
    PC := 581;
    D.Enter(5,D.Frame^);
    Exit;
  B581:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+17)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+18)];
    v5 := LongInt(Int64(v4) + (1));
    v6 := LongInt(Int64(v5) + (v5));
    D.ResultWord(v2);
    D.ResultWord(v6);
    PC := 592;
    D.Enter(5,D.Frame^);
    Exit;
  B592:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+19)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+20)];
    v5 := LongInt(Int64(v4) + (1));
    v6 := LongInt(Int64(v5) * (3));
    D.ResultWord(v2);
    D.ResultWord(v6);
    PC := 603;
    D.Enter(5,D.Frame^);
    Exit;
  B603:
    v1 := D.Global(13);
    D.ResultWord(v1);
    PC := 608;
    D.Invoke(D.Target(3),3);
    Exit;
  B608:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(645); goto B645 end else begin D.Step(614); goto B614 end;
  B614:
    v1 := D.ExternalWord(D.Target(3),9);
    v2 := D.Pool()+45;
    v3 := D.Reserve(2);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(25);
    D.SaveValues();
    D.Store(v3);
    v4 := D.Take();
    v5 := D.Pool()+2;
    D.Words[D.Check(Int64(v4)+0)] := v5;
    v6 := D.Words[D.Global(14)];
    D.Words[D.Check(Int64(v4)+1)] := v6;
    D.RestoreValues(v4);
    D.ResultWord(1);
    PC := 639;
    D.Invoke(D.Target(4),13);
    Exit;
  B639:
    D.Release(2);
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B645:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B646, B667, B673;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      646: goto B646;
      667: goto B667;
      673: goto B673;
    else D.Trap('invalid continuation') end;
  B646:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+52;
    v4 := D.Reserve(0);
    v5 := D.Words[D.Global(7)];
    D.Store(v5);
    v6 := D.Words[D.Global(6)];
    D.Store(v6);
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v7);
    D.ResultWord(v3);
    D.ResultWord(44);
    D.ResultWord(v4);
    D.ResultWord(2);
    PC := 667;
    D.Invoke(D.Target(4),12);
    Exit;
  B667:
    D.Release(3);
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B673:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B674, B679, B685, B698, B704, B710, B715;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      674: goto B674;
      679: goto B679;
      685: goto B685;
      698: goto B698;
      704: goto B704;
      710: goto B710;
      715: goto B715;
    else D.Trap('invalid continuation') end;
  B674:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(4)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(685); goto B685 end else begin D.Step(679); goto B679 end;
  B679:
    v1 := D.Pool()+64;
    D.ResultWord(v1);
    D.ResultWord(22);
    PC := 685;
    D.Enter(7,D.Frame^);
    Exit;
  B685:
    v1 := D.Words[D.Global(8)];
    D.Words[D.Global(15)] := v1;
    v2 := D.Global(5);
    Inc(D.Words[D.Check(v2)],1);
    v3 := D.Global(6);
    Inc(D.Words[D.Check(v3)],1);
    v4 := D.Words[D.Global(5)];
    v5 := D.Words[D.Global(4)];
    v6 := Ord(v4 <= v5);
    if v6=0 then begin D.Step(704); goto B704 end else begin D.Step(698); goto B698 end;
  B698:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Global(5)];
    v3 := D.Words[D.Global(4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    D.Words[D.Global(8)] := v4;
    begin D.Step(704); goto B704 end;
  B704:
    v1 := D.Words[D.Global(15)];
    v2 := Ord(v1 = 30);
    if v2=0 then begin D.Step(715); goto B715 end else begin D.Step(710); goto B710 end;
  B710:
    D.Words[D.Global(6)] := 0;
    v1 := D.Global(7);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(715); goto B715 end;
  B715:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B716, B724, B733, B740, B742, B748, B752, B754, B759, B769, B770, B772;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      716: goto B716;
      724: goto B724;
      733: goto B733;
      740: goto B740;
      742: goto B742;
      748: goto B748;
      752: goto B752;
      754: goto B754;
      759: goto B759;
      769: goto B769;
      770: goto B770;
      772: goto B772;
    else D.Trap('invalid continuation') end;
  B716:
    D.Reserve(1);
    D.Words[D.Global(16)] := 73;
    D.Words[D.Check(D.Frame^+4)] := 0;
    begin D.Step(724); goto B724 end;
  B724:
    v1 := D.Words[D.Global(15)];
    v2 := v1 and not (32);
    v3 := Ord(65 <= v2);
    if v3=0 then begin D.ResultWord(0); begin D.Step(740); goto B740 end end else begin D.Step(733); goto B733 end;
  B733:
    v1 := D.Words[D.Global(15)];
    v2 := v1 and not (32);
    v3 := Ord(v2 <= 90);
    D.ResultWord(v3);
    begin D.Step(740); goto B740 end;
  B740:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(752); goto B752 end end else begin D.Step(742); goto B742 end;
  B742:
    v1 := D.Words[D.Global(15)];
    v2 := Ord(48 <= v1);
    if v2=0 then begin D.Step(772); goto B772 end else begin D.Step(748); goto B748 end;
  B748:
    v1 := D.Words[D.Global(15)];
    v2 := Ord(v1 <= 57);
    D.ResultWord(v2);
    begin D.Step(752); goto B752 end;
  B752:
    v1 := D.Argument();
    if v1=0 then begin D.Step(772); goto B772 end else begin D.Step(754); goto B754 end;
  B754:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 15);
    if v2=0 then begin D.Step(769); goto B769 end else begin D.Step(759); goto B759 end;
  B759:
    v1 := D.Words[D.Global(17)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := D.Words[D.Global(15)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v3);
    v4 := D.Check(D.Frame^+4);
    Inc(D.Words[D.Check(v4)],1);
    begin D.Step(769); goto B769 end;
  B769:
    PC := 770;
    D.Enter(8,D.Frame^);
    Exit;
  B770:
    begin D.Step(724); goto B724 end;
  B772:
    v1 := D.Words[D.Global(17)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>15) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B780, B794, B798, B800, B806, B809, B811, B813, B819, B825, B843, B845, B851, B858, B864, B870, B892, B894, B899, B912;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      780: goto B780;
      794: goto B794;
      798: goto B798;
      800: goto B800;
      806: goto B806;
      809: goto B809;
      811: goto B811;
      813: goto B813;
      819: goto B819;
      825: goto B825;
      843: goto B843;
      845: goto B845;
      851: goto B851;
      858: goto B858;
      864: goto B864;
      870: goto B870;
      892: goto B892;
      894: goto B894;
      899: goto B899;
      912: goto B912;
    else D.Trap('invalid continuation') end;
  B780:
    D.Reserve(4);
    D.Words[D.Global(16)] := 78;
    D.Words[D.Check(D.Frame^+4)] := 0;
    v1 := D.Words[D.Global(15)];
    v2 := Ord(v1 = 45);
    if v2=0 then begin D.Step(800); goto B800 end else begin D.Step(794); goto B794 end;
  B794:
    v1 := -(1);
    D.Words[D.Check(D.Frame^+7)] := v1;
    PC := 798;
    D.Enter(8,D.Frame^);
    Exit;
  B798:
    begin D.Step(813); goto B813 end;
  B800:
    v1 := D.Words[D.Global(15)];
    v2 := Ord(v1 = 43);
    if v2=0 then begin D.Step(811); goto B811 end else begin D.Step(806); goto B806 end;
  B806:
    D.Words[D.Check(D.Frame^+7)] := 1;
    PC := 809;
    D.Enter(8,D.Frame^);
    Exit;
  B809:
    begin D.Step(813); goto B813 end;
  B811:
    D.Words[D.Check(D.Frame^+7)] := 1;
    begin D.Step(813); goto B813 end;
  B813:
    v1 := D.Words[D.Global(15)];
    v2 := Ord(48 <= v1);
    if v2=0 then begin D.Step(845); goto B845 end else begin D.Step(819); goto B819 end;
  B819:
    v1 := D.Words[D.Global(15)];
    v2 := Ord(v1 <= 57);
    if v2=0 then begin D.Step(845); goto B845 end else begin D.Step(825); goto B825 end;
  B825:
    v1 := D.Words[D.Global(15)];
    v2 := LongInt(Int64(v1) - (48));
    v3 := RealBits(v2);
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := RealBits(RealValue(v4) * RealValue(1092616192));
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := RealBits(RealValue(v5) + RealValue(v6));
    D.Words[D.Check(D.Frame^+4)] := v7;
    PC := 843;
    D.Enter(8,D.Frame^);
    Exit;
  B843:
    begin D.Step(813); goto B813 end;
  B845:
    v1 := D.Words[D.Global(15)];
    v2 := Ord(v1 = 46);
    if v2=0 then begin D.Step(894); goto B894 end else begin D.Step(851); goto B851 end;
  B851:
    D.Words[D.Check(D.Frame^+6)] := 1036831949;
    PC := 858;
    D.Enter(8,D.Frame^);
    Exit;
  B858:
    v1 := D.Words[D.Global(15)];
    v2 := Ord(48 <= v1);
    if v2=0 then begin D.Step(894); goto B894 end else begin D.Step(864); goto B864 end;
  B864:
    v1 := D.Words[D.Global(15)];
    v2 := Ord(v1 <= 57);
    if v2=0 then begin D.Step(894); goto B894 end else begin D.Step(870); goto B870 end;
  B870:
    v1 := D.Words[D.Global(15)];
    v2 := LongInt(Int64(v1) - (48));
    v3 := RealBits(v2);
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := RealBits(RealValue(v5) * RealValue(v6));
    v8 := RealBits(RealValue(v4) + RealValue(v7));
    D.Words[D.Check(D.Frame^+4)] := v8;
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := RealBits(RealValue(v9) * RealValue(1036831949));
    D.Words[D.Check(D.Frame^+6)] := v10;
    PC := 892;
    D.Enter(8,D.Frame^);
    Exit;
  B892:
    begin D.Step(858); goto B858 end;
  B894:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(912); goto B912 end else begin D.Step(899); goto B899 end;
  B899:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := RealBits(RealValue(v1) * RealValue(1149239296));
    v3 := Trunc(RealValue(v2));
    v4 := -(v3);
    D.Words[D.Global(18)] := v4;
    D.ReturnFrame();
    Exit;
  B912:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := RealBits(RealValue(v1) * RealValue(1149239296));
    v3 := Trunc(RealValue(v2));
    D.Words[D.Global(18)] := v3;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B924, B930, B934, B936, B937, B939, B945, B951, B952, B958, B960, B969, B978, B979, B980, B986, B992, B996, B998, B999, B1000, B1004;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      924: goto B924;
      930: goto B930;
      934: goto B934;
      936: goto B936;
      937: goto B937;
      939: goto B939;
      945: goto B945;
      951: goto B951;
      952: goto B952;
      958: goto B958;
      960: goto B960;
      969: goto B969;
      978: goto B978;
      979: goto B979;
      980: goto B980;
      986: goto B986;
      992: goto B992;
      996: goto B996;
      998: goto B998;
      999: goto B999;
      1000: goto B1000;
      1004: goto B1004;
    else D.Trap('invalid continuation') end;
  B924:
    v1 := D.Words[D.Global(15)];
    v2 := Ord(v1 = 30);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(934); goto B934 end end else begin D.Step(930); goto B930 end;
  B930:
    v1 := D.Words[D.Global(15)];
    v2 := Ord(v1 = 32);
    D.ResultWord(v2);
    begin D.Step(934); goto B934 end;
  B934:
    v1 := D.Argument();
    if v1=0 then begin D.Step(939); goto B939 end else begin D.Step(936); goto B936 end;
  B936:
    PC := 937;
    D.Enter(8,D.Frame^);
    Exit;
  B937:
    begin D.Step(924); goto B924 end;
  B939:
    v1 := D.Words[D.Global(15)];
    v2 := Ord(v1 = 45);
    if v2=0 then begin D.Step(960); goto B960 end else begin D.Step(945); goto B945 end;
  B945:
    v1 := D.Words[D.Global(8)];
    v2 := Ord(v1 = 45);
    if v2=0 then begin D.Step(960); goto B960 end else begin D.Step(951); goto B951 end;
  B951:
    PC := 952;
    D.Enter(8,D.Frame^);
    Exit;
  B952:
    v1 := D.Words[D.Global(15)];
    v2 := Ord(v1 = 30);
    if v2=0 then begin D.Step(951); goto B951 end else begin D.Step(958); goto B958 end;
  B958:
    begin D.Step(924); goto B924 end;
  B960:
    v1 := D.Words[D.Global(15)];
    v2 := v1 and not (32);
    v3 := Ord(65 <= v2);
    if v3=0 then begin D.Step(980); goto B980 end else begin D.Step(969); goto B969 end;
  B969:
    v1 := D.Words[D.Global(15)];
    v2 := v1 and not (32);
    v3 := Ord(v2 <= 90);
    if v3=0 then begin D.Step(980); goto B980 end else begin D.Step(978); goto B978 end;
  B978:
    PC := 979;
    D.Enter(9,D.Frame^);
    Exit;
  B979:
    D.ReturnFrame();
    Exit;
  B980:
    v1 := D.Words[D.Global(15)];
    v2 := Ord(v1 = 45);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(996); goto B996 end end else begin D.Step(986); goto B986 end;
  B986:
    v1 := D.Words[D.Global(15)];
    v2 := Ord(48 <= v1);
    if v2=0 then begin D.Step(1000); goto B1000 end else begin D.Step(992); goto B992 end;
  B992:
    v1 := D.Words[D.Global(15)];
    v2 := Ord(v1 <= 57);
    D.ResultWord(v2);
    begin D.Step(996); goto B996 end;
  B996:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1000); goto B1000 end else begin D.Step(998); goto B998 end;
  B998:
    PC := 999;
    D.Enter(10,D.Frame^);
    Exit;
  B999:
    D.ReturnFrame();
    Exit;
  B1000:
    v1 := D.Words[D.Global(15)];
    D.Words[D.Global(16)] := v1;
    PC := 1004;
    D.Enter(8,D.Frame^);
    Exit;
  B1004:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B1005, B1022, B1027, B1028, B1035, B1041, B1046, B1053, B1059, B1064, B1071, B1077, B1082, B1089, B1094, B1095, B1110, B1125, B1139, B1146, B1149, B1164, B1179, B1192, B1197, B1200, B1241;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29: LongInt;
  begin
    case PC of
      1005: goto B1005;
      1022: goto B1022;
      1027: goto B1027;
      1028: goto B1028;
      1035: goto B1035;
      1041: goto B1041;
      1046: goto B1046;
      1053: goto B1053;
      1059: goto B1059;
      1064: goto B1064;
      1071: goto B1071;
      1077: goto B1077;
      1082: goto B1082;
      1089: goto B1089;
      1094: goto B1094;
      1095: goto B1095;
      1110: goto B1110;
      1125: goto B1125;
      1139: goto B1139;
      1146: goto B1146;
      1149: goto B1149;
      1164: goto B1164;
      1179: goto B1179;
      1192: goto B1192;
      1197: goto B1197;
      1200: goto B1200;
      1241: goto B1241;
    else D.Trap('invalid continuation') end;
  B1005:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+7)] := v3;
    D.Words[D.Check(Int64(v3)+3)] := 1;
    v4 := D.Words[D.Global(16)];
    v5 := Ord(v4 <> 40);
    if v5=0 then begin D.Step(1027); goto B1027 end else begin D.Step(1022); goto B1022 end;
  B1022:
    v1 := D.Pool()+70;
    D.ResultWord(v1);
    D.ResultWord(12);
    PC := 1027;
    D.Enter(7,D.Frame^);
    Exit;
  B1027:
    PC := 1028;
    D.Enter(11,D.Frame^);
    Exit;
  B1028:
    v1 := D.Words[D.Global(16)];
    v2 := Ord(v1 <> 78);
    if v2=0 then begin D.Step(1041); goto B1041 end else begin D.Step(1035); goto B1035 end;
  B1035:
    v1 := D.Pool()+74;
    D.ResultWord(v1);
    D.ResultWord(21);
    PC := 1041;
    D.Enter(7,D.Frame^);
    Exit;
  B1041:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Global(18)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    PC := 1046;
    D.Enter(11,D.Frame^);
    Exit;
  B1046:
    v1 := D.Words[D.Global(16)];
    v2 := Ord(v1 <> 78);
    if v2=0 then begin D.Step(1059); goto B1059 end else begin D.Step(1053); goto B1053 end;
  B1053:
    v1 := D.Pool()+80;
    D.ResultWord(v1);
    D.ResultWord(21);
    PC := 1059;
    D.Enter(7,D.Frame^);
    Exit;
  B1059:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Global(18)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    PC := 1064;
    D.Enter(11,D.Frame^);
    Exit;
  B1064:
    v1 := D.Words[D.Global(16)];
    v2 := Ord(v1 <> 78);
    if v2=0 then begin D.Step(1077); goto B1077 end else begin D.Step(1071); goto B1071 end;
  B1071:
    v1 := D.Pool()+86;
    D.ResultWord(v1);
    D.ResultWord(21);
    PC := 1077;
    D.Enter(7,D.Frame^);
    Exit;
  B1077:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Global(18)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    PC := 1082;
    D.Enter(11,D.Frame^);
    Exit;
  B1082:
    v1 := D.Words[D.Global(16)];
    v2 := Ord(v1 <> 41);
    if v2=0 then begin D.Step(1094); goto B1094 end else begin D.Step(1089); goto B1089 end;
  B1089:
    v1 := D.Pool()+92;
    D.ResultWord(v1);
    D.ResultWord(12);
    PC := 1094;
    D.Enter(7,D.Frame^);
    Exit;
  B1094:
    PC := 1095;
    D.Enter(11,D.Frame^);
    Exit;
  B1095:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.Words[D.Check(D.Frame^+6)] := 1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(Int64(v2)+12)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(Int64(v4)+16)];
    v6 := Ord(v3 > v5);
    if v6=0 then begin D.Step(1139); goto B1139 end else begin D.Step(1110); goto B1110 end;
  B1110:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (15));
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(Int64(v4)+12)];
    v6 := LongInt(Int64(v5) + (8));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v6);
    D.ResultWord(16);
    PC := 1125;
    D.Invoke(D.Target(11),3);
    Exit;
  B1125:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Check(Int64(v1)+17);
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(Int64(v4)+12)];
    v6 := LongInt(Int64(v5) + (8));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v6);
    D.ResultWord(8);
    PC := 1139;
    D.Invoke(D.Target(11),3);
    Exit;
  B1139:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+12)];
    v5 := Ord(v2 < v4);
    if v5=0 then begin D.Step(1197); goto B1197 end else begin D.Step(1146); goto B1146 end;
  B1146:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=0 then begin D.Step(1197); goto B1197 end else begin D.Step(1149); goto B1149 end;
  B1149:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := LongInt(Int64(v3) + (15));
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Check(v4);
    if (v6<0) or (v6>D.Words[D.Check(v7+1)]) then D.Trap('dynamic array range');
    v8 := D.Words[v7];
    v9 := LongInt(Cardinal(v6) shl (2 and 31));
    v10 := LongInt(Int64(v8) + (v9));
    v11 := D.Words[D.Check(Int64(v10)+0)];
    v12 := Ord(v2 <> v11);
    if v12<>0 then begin D.ResultWord(1); begin D.Step(1192); goto B1192 end end else begin D.Step(1164); goto B1164 end;
  B1164:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := LongInt(Int64(v3) + (15));
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Check(v4);
    if (v6<0) or (v6>D.Words[D.Check(v7+1)]) then D.Trap('dynamic array range');
    v8 := D.Words[v7];
    v9 := LongInt(Cardinal(v6) shl (2 and 31));
    v10 := LongInt(Int64(v8) + (v9));
    v11 := D.Words[D.Check(Int64(v10)+1)];
    v12 := Ord(v2 <> v11);
    if v12<>0 then begin D.ResultWord(1); begin D.Step(1192); goto B1192 end end else begin D.Step(1179); goto B1179 end;
  B1179:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := LongInt(Int64(v3) + (15));
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Check(v4);
    if (v6<0) or (v6>D.Words[D.Check(v7+1)]) then D.Trap('dynamic array range');
    v8 := D.Words[v7];
    v9 := LongInt(Cardinal(v6) shl (2 and 31));
    v10 := LongInt(Int64(v8) + (v9));
    v11 := D.Words[D.Check(Int64(v10)+2)];
    v12 := Ord(v2 <> v11);
    D.ResultWord(v12);
    begin D.Step(1192); goto B1192 end;
  B1192:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    Inc(D.Words[D.Check(v2)],1);
    begin D.Step(1139); goto B1139 end;
  B1197:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=0 then begin D.Step(1241); goto B1241 end else begin D.Step(1200); goto B1200 end;
  B1200:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (15));
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+12)];
    v5 := D.Check(v2);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := LongInt(Cardinal(v4) shl (2 and 31));
    v8 := LongInt(Int64(v6) + (v7));
    v9 := D.Words[D.Check(D.Frame^+7)];
    D.ForwardWords(v8,v9,4);
    v10 := D.Words[D.Check(D.Frame^+8)];
    v11 := D.Check(Int64(v10)+17);
    v12 := D.Words[D.Check(D.Frame^+8)];
    v13 := D.Words[D.Check(Int64(v12)+12)];
    v14 := D.Check(v11);
    if (v13<0) or (v13>D.Words[D.Check(v14+1)]) then D.Trap('dynamic array range');
    v15 := D.Words[v14];
    v16 := LongInt(Int64(v13) + (v13));
    v17 := LongInt(Int64(v15) + (v16));
    v18 := -(1);
    D.Words[D.Check(Int64(v17)+0)] := v18;
    v19 := D.Words[D.Check(D.Frame^+8)];
    v20 := D.Check(Int64(v19)+17);
    v21 := D.Words[D.Check(D.Frame^+8)];
    v22 := D.Words[D.Check(Int64(v21)+12)];
    v23 := D.Check(v20);
    if (v22<0) or (v22>D.Words[D.Check(v23+1)]) then D.Trap('dynamic array range');
    v24 := D.Words[v23];
    v25 := LongInt(Int64(v22) + (v22));
    v26 := LongInt(Int64(v24) + (v25));
    v27 := -(1);
    D.Words[D.Check(Int64(v26)+1)] := v27;
    v28 := D.Words[D.Check(D.Frame^+8)];
    v29 := LongInt(Int64(v28) + (12));
    Inc(D.Words[D.Check(v29)],1);
    D.ReturnFrame();
    Exit;
  B1241:
    v1 := D.Words[D.Check(D.Frame^+4)];
    Dec(D.Words[D.Check(v1)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B1244, B1262, B1277, B1283, B1307;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      1244: goto B1244;
      1262: goto B1262;
      1277: goto B1277;
      1283: goto B1283;
      1307: goto B1307;
    else D.Trap('invalid continuation') end;
  B1244:
    D.SaveValues();
    D.Reserve(2);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Check(Int64(v1)+17);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := LongInt(Int64(v3) + (v3));
    v7 := LongInt(Int64(v5) + (v6));
    v8 := D.Words[D.Check(Int64(v7)+1)];
    D.Words[D.Check(D.Frame^+8)] := v8;
    v9 := Ord(v8 < 0);
    if v9=0 then begin D.Step(1277); goto B1277 end else begin D.Step(1262); goto B1262 end;
  B1262:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Check(Int64(v1)+17);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := LongInt(Int64(v3) + (v3));
    v7 := LongInt(Int64(v5) + (v6));
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := LongInt(Cardinal(v8) shl (2 and 31));
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := LongInt(Int64(v9) + (v10));
    D.Words[D.Check(Int64(v7)+1)] := v11;
    D.ReturnFrame();
    Exit;
  B1277:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := -(1);
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(1307); goto B1307 end else begin D.Step(1283); goto B1283 end;
  B1283:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := SarLongInt(v1,2 and 31);
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := v3 and (3);
    D.Words[D.Check(D.Frame^+10)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := LongInt(Int64(v5) + (13));
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := D.Check(v6);
    if (v7<0) or (v7>D.Words[D.Check(v8+1)]) then D.Trap('dynamic array range');
    v9 := D.Words[v8];
    v10 := D.Check(Int64(v9)+Int64(v7)*14);
    v11 := LongInt(Int64(v10) + (8));
    v12 := D.Words[D.Check(D.Frame^+10)];
    if (v12<0) or (v12>2) then D.Trap('range');
    v13 := D.Words[D.Check(Int64(v11)+(v12))];
    D.Words[D.Check(D.Frame^+8)] := v13;
    begin D.Step(1277); goto B1277 end;
  B1307:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (13));
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Check(Int64(v5)+Int64(v3)*14);
    v7 := LongInt(Int64(v6) + (8));
    v8 := D.Words[D.Check(D.Frame^+10)];
    if (v8<0) or (v8>2) then D.Trap('range');
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := LongInt(Cardinal(v9) shl (2 and 31));
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := LongInt(Int64(v10) + (v11));
    D.Words[D.Check(Int64(v7)+(v8))] := v12;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B1326, B1330, B1339, B1354, B1361, B1367, B1391, B1395, B1413, B1425, B1434, B1457, B1468, B1477;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      1326: goto B1326;
      1330: goto B1330;
      1339: goto B1339;
      1354: goto B1354;
      1361: goto B1361;
      1367: goto B1367;
      1391: goto B1391;
      1395: goto B1395;
      1413: goto B1413;
      1425: goto B1425;
      1434: goto B1434;
      1457: goto B1457;
      1468: goto B1468;
      1477: goto B1477;
    else D.Trap('invalid continuation') end;
  B1326:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    PC := 1330;
    D.Enter(11,D.Frame^);
    Exit;
  B1330:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(Int64(v1)+11)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+14)];
    v5 := Ord(v2 > v4);
    if v5=0 then begin D.Step(1354); goto B1354 end else begin D.Step(1339); goto B1339 end;
  B1339:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (13));
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+11)];
    v6 := LongInt(Int64(v5) + (8));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v6);
    D.ResultWord(56);
    PC := 1354;
    D.Invoke(D.Target(11),3);
    Exit;
  B1354:
    v1 := D.Words[D.Global(16)];
    v2 := Ord(v1 <> 78);
    if v2=0 then begin D.Step(1367); goto B1367 end else begin D.Step(1361); goto B1361 end;
  B1361:
    v1 := D.Pool()+96;
    D.ResultWord(v1);
    D.ResultWord(16);
    PC := 1367;
    D.Enter(7,D.Frame^);
    Exit;
  B1367:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (13));
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+11)];
    v5 := D.Check(v2);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := D.Check(Int64(v6)+Int64(v4)*14);
    D.Words[D.Check(D.Frame^+7)] := v7;
    v8 := LongInt(Int64(v7) + (2));
    v9 := D.ExternalWord(D.Target(9),2);
    D.ForwardWords(v8,v9,3);
    v10 := D.Words[D.Check(D.Frame^+7)];
    v11 := D.Words[D.Global(18)];
    v12 := SarLongInt(v11,10 and 31);
    D.Words[D.Check(Int64(v10)+0)] := v12;
    PC := 1391;
    D.Enter(11,D.Frame^);
    Exit;
  B1391:
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+8)] := 2;
    begin D.Step(1395); goto B1395 end;
  B1395:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (8));
    v3 := D.Words[D.Check(D.Frame^+5)];
    if (v3<0) or (v3>2) then D.Trap('range');
    v4 := -(1);
    D.Words[D.Check(Int64(v2)+(v3))] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := LongInt(Int64(v6) + (5));
    v8 := D.Words[D.Check(D.Frame^+5)];
    if (v8<0) or (v8>2) then D.Trap('range');
    v9 := LongInt(Int64(v7) + (v8));
    D.ResultWord(v5);
    D.ResultWord(v9);
    PC := 1413;
    D.Enter(12,D.Frame^);
    Exit;
  B1413:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v2) + (5));
    v4 := D.Words[D.Check(D.Frame^+5)];
    if (v4<0) or (v4>2) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v3)+(v4))];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(Int64(v6)+11)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v5);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 1425;
    D.Enter(13,D.Frame^);
    Exit;
  B1425:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1395); goto B1395 end else begin D.Step(1434); goto B1434 end;
  B1434:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := -(1);
    D.Words[D.Check(Int64(v1)+12)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := -(1);
    D.Words[D.Check(Int64(v3)+11)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := -(1);
    D.Words[D.Check(Int64(v5)+13)] := v6;
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := LongInt(Int64(v7) + (5));
    v9 := D.Words[D.Check(Int64(v8)+0)];
    v10 := D.Words[D.Check(D.Frame^+7)];
    v11 := LongInt(Int64(v10) + (5));
    v12 := D.Words[D.Check(Int64(v11)+1)];
    v13 := Ord(v9 = v12);
    if v13=0 then begin D.Step(1477); goto B1477 end else begin D.Step(1457); goto B1457 end;
  B1457:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (5));
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := LongInt(Int64(v4) + (5));
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := Ord(v3 = v6);
    if v7=0 then begin D.Step(1477); goto B1477 end else begin D.Step(1468); goto B1468 end;
  B1468:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (2));
    D.Words[D.Check(Int64(v2)+2)] := 1065353216;
    begin D.Step(1477); goto B1477 end;
  B1477:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (11));
    Inc(D.Words[D.Check(v2)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B1482, B1486, B1495, B1510, B1517, B1523, B1547, B1551, B1569, B1581, B1590;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18: LongInt;
  begin
    case PC of
      1482: goto B1482;
      1486: goto B1486;
      1495: goto B1495;
      1510: goto B1510;
      1517: goto B1517;
      1523: goto B1523;
      1547: goto B1547;
      1551: goto B1551;
      1569: goto B1569;
      1581: goto B1581;
      1590: goto B1590;
    else D.Trap('invalid continuation') end;
  B1482:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    PC := 1486;
    D.Enter(11,D.Frame^);
    Exit;
  B1486:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(Int64(v1)+11)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+14)];
    v5 := Ord(v2 > v4);
    if v5=0 then begin D.Step(1510); goto B1510 end else begin D.Step(1495); goto B1495 end;
  B1495:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (13));
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(Int64(v4)+11)];
    v6 := LongInt(Int64(v5) + (8));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v6);
    D.ResultWord(56);
    PC := 1510;
    D.Invoke(D.Target(11),3);
    Exit;
  B1510:
    v1 := D.Words[D.Global(16)];
    v2 := Ord(v1 <> 78);
    if v2=0 then begin D.Step(1523); goto B1523 end else begin D.Step(1517); goto B1517 end;
  B1517:
    v1 := D.Pool()+101;
    D.ResultWord(v1);
    D.ResultWord(16);
    PC := 1523;
    D.Enter(7,D.Frame^);
    Exit;
  B1523:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (13));
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+11)];
    v5 := D.Check(v2);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := D.Check(Int64(v6)+Int64(v4)*14);
    D.Words[D.Check(D.Frame^+9)] := v7;
    v8 := LongInt(Int64(v7) + (2));
    v9 := D.ExternalWord(D.Target(9),2);
    D.ForwardWords(v8,v9,3);
    v10 := D.Words[D.Check(D.Frame^+9)];
    v11 := D.Words[D.Global(18)];
    v12 := SarLongInt(v11,10 and 31);
    D.Words[D.Check(Int64(v10)+0)] := v12;
    PC := 1547;
    D.Enter(11,D.Frame^);
    Exit;
  B1547:
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+10)] := 1;
    begin D.Step(1551); goto B1551 end;
  B1551:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (8));
    v3 := D.Words[D.Check(D.Frame^+5)];
    if (v3<0) or (v3>2) then D.Trap('range');
    v4 := -(1);
    D.Words[D.Check(Int64(v2)+(v3))] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := LongInt(Int64(v6) + (5));
    v8 := D.Words[D.Check(D.Frame^+5)];
    if (v8<0) or (v8>2) then D.Trap('range');
    v9 := LongInt(Int64(v7) + (v8));
    D.ResultWord(v5);
    D.ResultWord(v9);
    PC := 1569;
    D.Enter(12,D.Frame^);
    Exit;
  B1569:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v2) + (5));
    v4 := D.Words[D.Check(D.Frame^+5)];
    if (v4<0) or (v4>2) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v3)+(v4))];
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(Int64(v6)+11)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v5);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 1581;
    D.Enter(13,D.Frame^);
    Exit;
  B1581:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1551); goto B1551 end else begin D.Step(1590); goto B1590 end;
  B1590:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (8));
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+2)] := v3;
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := LongInt(Int64(v4) + (5));
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := LongInt(Int64(v6) + (5));
    v8 := D.Words[D.Check(Int64(v7)+1)];
    D.Words[D.Check(Int64(v5)+2)] := v8;
    v9 := D.Words[D.Check(D.Frame^+9)];
    v10 := -(1);
    D.Words[D.Check(Int64(v9)+12)] := v10;
    v11 := D.Words[D.Check(D.Frame^+9)];
    v12 := -(1);
    D.Words[D.Check(Int64(v11)+11)] := v12;
    v13 := D.Words[D.Check(D.Frame^+9)];
    v14 := -(1);
    D.Words[D.Check(Int64(v13)+13)] := v14;
    v15 := D.Words[D.Check(D.Frame^+9)];
    v16 := LongInt(Int64(v15) + (2));
    D.Words[D.Check(Int64(v16)+2)] := 1065353216;
    v17 := D.Words[D.Check(D.Frame^+8)];
    v18 := LongInt(Int64(v17) + (11));
    Inc(D.Words[D.Check(v18)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B1630, B1634, B1645, B1660, B1667, B1673, B1687, B1708, B1726, B1738, B1747, B1758, B1769, B1778, B1830, B1839, B1850, B1861, B1870;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34: LongInt;
  begin
    case PC of
      1630: goto B1630;
      1634: goto B1634;
      1645: goto B1645;
      1660: goto B1660;
      1667: goto B1667;
      1673: goto B1673;
      1687: goto B1687;
      1708: goto B1708;
      1726: goto B1726;
      1738: goto B1738;
      1747: goto B1747;
      1758: goto B1758;
      1769: goto B1769;
      1778: goto B1778;
      1830: goto B1830;
      1839: goto B1839;
      1850: goto B1850;
      1861: goto B1861;
      1870: goto B1870;
    else D.Trap('invalid continuation') end;
  B1630:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    PC := 1634;
    D.Enter(11,D.Frame^);
    Exit;
  B1634:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(Int64(v1)+11)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+14)];
    v6 := Ord(v3 > v5);
    if v6=0 then begin D.Step(1660); goto B1660 end else begin D.Step(1645); goto B1645 end;
  B1645:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (13));
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+11)];
    v6 := LongInt(Int64(v5) + (8));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v6);
    D.ResultWord(56);
    PC := 1660;
    D.Invoke(D.Target(11),3);
    Exit;
  B1660:
    v1 := D.Words[D.Global(16)];
    v2 := Ord(v1 <> 78);
    if v2=0 then begin D.Step(1673); goto B1673 end else begin D.Step(1667); goto B1667 end;
  B1667:
    v1 := D.Pool()+106;
    D.ResultWord(v1);
    D.ResultWord(16);
    PC := 1673;
    D.Enter(7,D.Frame^);
    Exit;
  B1673:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (13));
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+11)];
    v5 := D.Check(v2);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := D.Check(Int64(v6)+Int64(v4)*14);
    v8 := D.Words[D.Global(18)];
    v9 := SarLongInt(v8,10 and 31);
    D.Words[D.Check(Int64(v7)+0)] := v9;
    PC := 1687;
    D.Enter(11,D.Frame^);
    Exit;
  B1687:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (13));
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+11)];
    v5 := D.Check(v2);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := D.Check(Int64(v6)+Int64(v4)*14);
    D.Words[D.Check(D.Frame^+8)] := v7;
    v8 := LongInt(Int64(v7) + (2));
    v9 := D.ExternalWord(D.Target(9),2);
    D.ForwardWords(v8,v9,3);
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+9)] := 2;
    begin D.Step(1708); goto B1708 end;
  B1708:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (8));
    v3 := D.Words[D.Check(D.Frame^+5)];
    if (v3<0) or (v3>2) then D.Trap('range');
    v4 := -(1);
    D.Words[D.Check(Int64(v2)+(v3))] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := LongInt(Int64(v6) + (5));
    v8 := D.Words[D.Check(D.Frame^+5)];
    if (v8<0) or (v8>2) then D.Trap('range');
    v9 := LongInt(Int64(v7) + (v8));
    D.ResultWord(v5);
    D.ResultWord(v9);
    PC := 1726;
    D.Enter(12,D.Frame^);
    Exit;
  B1726:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := LongInt(Int64(v2) + (5));
    v4 := D.Words[D.Check(D.Frame^+5)];
    if (v4<0) or (v4>2) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v3)+(v4))];
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(Int64(v6)+11)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v5);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 1738;
    D.Enter(13,D.Frame^);
    Exit;
  B1738:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1708); goto B1708 end else begin D.Step(1747); goto B1747 end;
  B1747:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (5));
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := LongInt(Int64(v4) + (5));
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := Ord(v3 = v6);
    if v7=0 then begin D.Step(1778); goto B1778 end else begin D.Step(1758); goto B1758 end;
  B1758:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (5));
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := LongInt(Int64(v4) + (5));
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := Ord(v3 = v6);
    if v7=0 then begin D.Step(1778); goto B1778 end else begin D.Step(1769); goto B1769 end;
  B1769:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (2));
    D.Words[D.Check(Int64(v2)+2)] := 1065353216;
    begin D.Step(1778); goto B1778 end;
  B1778:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := -(1);
    D.Words[D.Check(Int64(v1)+12)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := -(1);
    D.Words[D.Check(Int64(v3)+11)] := v4;
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := -(1);
    D.Words[D.Check(Int64(v5)+13)] := v6;
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := LongInt(Int64(v7) + (11));
    Inc(D.Words[D.Check(v8)],1);
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := LongInt(Int64(v9) + (13));
    v11 := D.Words[D.Check(D.Frame^+7)];
    v12 := D.Words[D.Check(Int64(v11)+11)];
    v13 := D.Check(v10);
    if (v12<0) or (v12>D.Words[D.Check(v13+1)]) then D.Trap('dynamic array range');
    v14 := D.Words[v13];
    v15 := D.Check(Int64(v14)+Int64(v12)*14);
    v16 := D.Words[D.Check(D.Frame^+7)];
    v17 := LongInt(Int64(v16) + (13));
    v18 := D.Words[D.Check(D.Frame^+7)];
    v19 := D.Words[D.Check(Int64(v18)+11)];
    v20 := LongInt(Int64(v19) - (1));
    v21 := D.Check(v17);
    if (v20<0) or (v20>D.Words[D.Check(v21+1)]) then D.Trap('dynamic array range');
    v22 := D.Words[v21];
    v23 := D.Check(Int64(v22)+Int64(v20)*14);
    D.ForwardWords(v15,v23,14);
    v24 := D.Words[D.Check(D.Frame^+7)];
    v25 := LongInt(Int64(v24) + (13));
    v26 := D.Words[D.Check(D.Frame^+7)];
    v27 := D.Words[D.Check(Int64(v26)+11)];
    v28 := D.Check(v25);
    if (v27<0) or (v27>D.Words[D.Check(v28+1)]) then D.Trap('dynamic array range');
    v29 := D.Words[v28];
    v30 := D.Check(Int64(v29)+Int64(v27)*14);
    D.Words[D.Check(D.Frame^+8)] := v30;
    v31 := D.Words[D.Check(D.Frame^+4)];
    v32 := D.Words[D.Check(D.Frame^+8)];
    v33 := LongInt(Int64(v32) + (5));
    v34 := LongInt(Int64(v33) + (1));
    D.ResultWord(v31);
    D.ResultWord(v34);
    PC := 1830;
    D.Enter(12,D.Frame^);
    Exit;
  B1830:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := LongInt(Int64(v2) + (5));
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(Int64(v5)+11)];
    D.ResultWord(v1);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(1);
    PC := 1839;
    D.Enter(13,D.Frame^);
    Exit;
  B1839:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (5));
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := LongInt(Int64(v4) + (5));
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := Ord(v3 = v6);
    if v7=0 then begin D.Step(1870); goto B1870 end else begin D.Step(1850); goto B1850 end;
  B1850:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (5));
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := LongInt(Int64(v4) + (5));
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := Ord(v3 = v6);
    if v7=0 then begin D.Step(1870); goto B1870 end else begin D.Step(1861); goto B1861 end;
  B1861:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (2));
    D.Words[D.Check(Int64(v2)+2)] := 1065353216;
    begin D.Step(1870); goto B1870 end;
  B1870:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (11));
    Inc(D.Words[D.Check(v2)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B1875, B1908, B1923, B2011, B2021, B2023, B2028, B2031, B2036, B2039, B2045, B2051, B2060, B2062, B2067, B2069, B2074, B2103, B2105, B2110, B2112, B2117, B2146, B2148, B2170, B2181, B2195, B2225, B2255, B2259, B2264, B2277, B2306, B2317, B2339, B2344, B2380, B2390;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40, v41, v42, v43, v44, v45, v46, v47, v48, v49: LongInt;
  begin
    case PC of
      1875: goto B1875;
      1908: goto B1908;
      1923: goto B1923;
      2011: goto B2011;
      2021: goto B2021;
      2023: goto B2023;
      2028: goto B2028;
      2031: goto B2031;
      2036: goto B2036;
      2039: goto B2039;
      2045: goto B2045;
      2051: goto B2051;
      2060: goto B2060;
      2062: goto B2062;
      2067: goto B2067;
      2069: goto B2069;
      2074: goto B2074;
      2103: goto B2103;
      2105: goto B2105;
      2110: goto B2110;
      2112: goto B2112;
      2117: goto B2117;
      2146: goto B2146;
      2148: goto B2148;
      2170: goto B2170;
      2181: goto B2181;
      2195: goto B2195;
      2225: goto B2225;
      2255: goto B2255;
      2259: goto B2259;
      2264: goto B2264;
      2277: goto B2277;
      2306: goto B2306;
      2317: goto B2317;
      2339: goto B2339;
      2344: goto B2344;
      2380: goto B2380;
      2390: goto B2390;
    else D.Trap('invalid continuation') end;
  B1875:
    D.Reserve(16);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(3);
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Reserve(3);
    D.Words[D.Check(D.Frame^+10)] := v3;
    v4 := D.Reserve(3);
    D.Words[D.Check(D.Frame^+13)] := v4;
    v5 := D.Reserve(3);
    D.Words[D.Check(D.Frame^+14)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+16)] := v6;
    D.Words[D.Check(D.Frame^+5)] := 0;
    v7 := D.Words[D.Check(D.Frame^+16)];
    v8 := D.Words[D.Check(Int64(v7)+11)];
    v9 := LongInt(Int64(v8) - (1));
    D.Words[D.Check(D.Frame^+17)] := v9;
    v10 := Ord(v9 >= 0);
    if v10=0 then begin D.Step(2181); goto B2181 end else begin D.Step(1908); goto B1908 end;
  B1908:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := LongInt(Int64(v1) + (13));
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Check(Int64(v5)+Int64(v3)*14);
    D.Words[D.Check(D.Frame^+18)] := v6;
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+19)] := 2;
    begin D.Step(1923); goto B1923 end;
  B1923:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>2) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := LongInt(Int64(v3) + (15));
    v5 := D.Words[D.Check(D.Frame^+18)];
    v6 := LongInt(Int64(v5) + (5));
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := D.Check(v4);
    if (v7<0) or (v7>D.Words[D.Check(v8+1)]) then D.Trap('dynamic array range');
    v9 := D.Words[v8];
    v10 := LongInt(Cardinal(v7) shl (2 and 31));
    v11 := LongInt(Int64(v9) + (v10));
    v12 := D.Words[D.Check(D.Frame^+6)];
    if (v12<0) or (v12>3) then D.Trap('range');
    v13 := D.Words[D.Check(Int64(v11)+(v12))];
    v14 := SarLongInt(v13,10 and 31);
    v15 := RealBits(v14);
    D.Words[D.Check(Int64(v1)+(v2))] := v15;
    v16 := D.Words[D.Check(D.Frame^+13)];
    v17 := D.Words[D.Check(D.Frame^+6)];
    if (v17<0) or (v17>2) then D.Trap('range');
    v18 := D.Words[D.Check(D.Frame^+16)];
    v19 := LongInt(Int64(v18) + (15));
    v20 := D.Words[D.Check(D.Frame^+18)];
    v21 := LongInt(Int64(v20) + (5));
    v22 := D.Words[D.Check(Int64(v21)+1)];
    v23 := D.Check(v19);
    if (v22<0) or (v22>D.Words[D.Check(v23+1)]) then D.Trap('dynamic array range');
    v24 := D.Words[v23];
    v25 := LongInt(Cardinal(v22) shl (2 and 31));
    v26 := LongInt(Int64(v24) + (v25));
    v27 := D.Words[D.Check(D.Frame^+6)];
    if (v27<0) or (v27>3) then D.Trap('range');
    v28 := D.Words[D.Check(Int64(v26)+(v27))];
    v29 := SarLongInt(v28,10 and 31);
    v30 := RealBits(v29);
    D.Words[D.Check(Int64(v16)+(v17))] := v30;
    v31 := D.Words[D.Check(D.Frame^+14)];
    v32 := D.Words[D.Check(D.Frame^+6)];
    if (v32<0) or (v32>2) then D.Trap('range');
    v33 := D.Words[D.Check(D.Frame^+16)];
    v34 := LongInt(Int64(v33) + (15));
    v35 := D.Words[D.Check(D.Frame^+18)];
    v36 := LongInt(Int64(v35) + (5));
    v37 := D.Words[D.Check(Int64(v36)+2)];
    v38 := D.Check(v34);
    if (v37<0) or (v37>D.Words[D.Check(v38+1)]) then D.Trap('dynamic array range');
    v39 := D.Words[v38];
    v40 := LongInt(Cardinal(v37) shl (2 and 31));
    v41 := LongInt(Int64(v39) + (v40));
    v42 := D.Words[D.Check(D.Frame^+6)];
    if (v42<0) or (v42>3) then D.Trap('range');
    v43 := D.Words[D.Check(Int64(v41)+(v42))];
    v44 := SarLongInt(v43,10 and 31);
    v45 := RealBits(v44);
    D.Words[D.Check(Int64(v31)+(v32))] := v45;
    v46 := D.Words[D.Check(D.Frame^+6)];
    v47 := LongInt(Int64(v46) + (1));
    D.Words[D.Check(D.Frame^+6)] := v47;
    v48 := D.Words[D.Check(D.Frame^+19)];
    v49 := Ord(v47 > v48);
    if v49=0 then begin D.Step(1923); goto B1923 end else begin D.Step(2011); goto B2011 end;
  B2011:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.ExternalWord(D.Target(9),2);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2021;
    D.Invoke(D.Target(9),7);
    Exit;
  B2021:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2170); goto B2170 end else begin D.Step(2023); goto B2023 end;
  B2023:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2028;
    D.Invoke(D.Target(9),7);
    Exit;
  B2028:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2062); goto B2062 end else begin D.Step(2031); goto B2031 end;
  B2031:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2036;
    D.Invoke(D.Target(9),7);
    Exit;
  B2036:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2062); goto B2062 end else begin D.Step(2039); goto B2039 end;
  B2039:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2045;
    D.Invoke(D.Target(9),1);
    Exit;
  B2045:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2051;
    D.Invoke(D.Target(9),1);
    Exit;
  B2051:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2060;
    D.Invoke(D.Target(9),3);
    Exit;
  B2060:
    begin D.Step(2170); goto B2170 end;
  B2062:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2067;
    D.Invoke(D.Target(9),7);
    Exit;
  B2067:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2105); goto B2105 end else begin D.Step(2069); goto B2069 end;
  B2069:
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+19)] := 2;
    begin D.Step(2074); goto B2074 end;
  B2074:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v3<0) or (v3>2) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+14)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    if (v5<0) or (v5>2) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v4)+(v5))];
    v7 := D.Words[D.Check(D.Frame^+10)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    if (v8<0) or (v8>2) then D.Trap('range');
    v9 := D.Words[D.Check(Int64(v7)+(v8))];
    v10 := RealBits(RealValue(v6) - RealValue(v9));
    D.Words[D.Check(Int64(v2)+(v3))] := v10;
    v11 := D.Words[D.Check(D.Frame^+6)];
    v12 := LongInt(Int64(v11) + (1));
    D.Words[D.Check(D.Frame^+6)] := v12;
    v13 := D.Words[D.Check(D.Frame^+19)];
    v14 := Ord(v12 > v13);
    if v14=0 then begin D.Step(2074); goto B2074 end else begin D.Step(2103); goto B2103 end;
  B2103:
    begin D.Step(2170); goto B2170 end;
  B2105:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2110;
    D.Invoke(D.Target(9),7);
    Exit;
  B2110:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2148); goto B2148 end else begin D.Step(2112); goto B2112 end;
  B2112:
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+19)] := 2;
    begin D.Step(2117); goto B2117 end;
  B2117:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v3<0) or (v3>2) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+13)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    if (v5<0) or (v5>2) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v4)+(v5))];
    v7 := D.Words[D.Check(D.Frame^+10)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    if (v8<0) or (v8>2) then D.Trap('range');
    v9 := D.Words[D.Check(Int64(v7)+(v8))];
    v10 := RealBits(RealValue(v6) - RealValue(v9));
    D.Words[D.Check(Int64(v2)+(v3))] := v10;
    v11 := D.Words[D.Check(D.Frame^+6)];
    v12 := LongInt(Int64(v11) + (1));
    D.Words[D.Check(D.Frame^+6)] := v12;
    v13 := D.Words[D.Check(D.Frame^+19)];
    v14 := Ord(v12 > v13);
    if v14=0 then begin D.Step(2117); goto B2117 end else begin D.Step(2146); goto B2146 end;
  B2146:
    begin D.Step(2170); goto B2170 end;
  B2148:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := LongInt(Int64(v1) + (2));
    D.Words[D.Check(Int64(v2)+0)] := 0;
    v3 := D.Words[D.Check(D.Frame^+18)];
    v4 := LongInt(Int64(v3) + (2));
    D.Words[D.Check(Int64(v4)+1)] := 0;
    v5 := D.Words[D.Check(D.Frame^+18)];
    v6 := LongInt(Int64(v5) + (2));
    D.Words[D.Check(Int64(v6)+2)] := 1065353216;
    begin D.Step(2170); goto B2170 end;
  B2170:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+17)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1908); goto B1908 end else begin D.Step(2181); goto B2181 end;
  B2181:
    D.Words[D.Check(D.Frame^+7)] := 0;
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(Int64(v1)+12)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+17)] := v3;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(2390); goto B2390 end else begin D.Step(2195); goto B2195 end;
  B2195:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Check(Int64(v1)+17);
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := LongInt(Int64(v3) + (v3));
    v7 := LongInt(Int64(v5) + (v6));
    v8 := D.Words[D.Check(Int64(v7)+1)];
    D.Words[D.Check(D.Frame^+11)] := v8;
    D.Words[D.Check(D.Frame^+8)] := 0;
    D.Words[D.Check(D.Frame^+12)] := 0;
    D.Words[D.Check(D.Frame^+15)] := 0;
    v9 := D.Words[D.Check(D.Frame^+16)];
    v10 := D.Check(Int64(v9)+19);
    v11 := D.Words[D.Check(D.Frame^+7)];
    v12 := D.Check(v10);
    if (v11<0) or (v11>D.Words[D.Check(v12+1)]) then D.Trap('dynamic array range');
    v13 := D.Words[v12];
    v14 := D.Check(Int64(v13)+Int64(v11)*3);
    D.ResultWord(v14);
    D.ResultWord(2);
    D.ResultWord(0);
    PC := 2225;
    D.Invoke(D.Target(10),6);
    Exit;
  B2225:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := SarLongInt(v1,2 and 31);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := v3 and (3);
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Check(D.Frame^+16)];
    v7 := D.Check(Int64(v6)+19);
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := D.Check(v7);
    if (v8<0) or (v8>D.Words[D.Check(v9+1)]) then D.Trap('dynamic array range');
    v10 := D.Words[v9];
    v11 := D.Check(Int64(v10)+Int64(v8)*3);
    v12 := D.Words[D.Check(D.Frame^+16)];
    v13 := LongInt(Int64(v12) + (13));
    v14 := D.Words[D.Check(D.Frame^+5)];
    v15 := D.Check(v13);
    if (v14<0) or (v14>D.Words[D.Check(v15+1)]) then D.Trap('dynamic array range');
    v16 := D.Words[v15];
    v17 := D.Check(Int64(v16)+Int64(v14)*14);
    v18 := LongInt(Int64(v17) + (2));
    D.ResultWord(v5);
    D.ResultWord(v11);
    D.ResultWord(v18);
    PC := 2255;
    D.Invoke(D.Target(9),2);
    Exit;
  B2255:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 2259;
    D.Invoke(D.Target(9),5);
    Exit;
  B2259:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Argument();
    v3 := Ord(((v2 and $7fffffff)<=$7f800000) and ((v1 and $7fffffff)<=$7f800000) and (RealValue(v2)>RealValue(v1)));
    v4 := Ord(((v2 and $7fffffff)<=$7f800000) and ((v1 and $7fffffff)<=$7f800000) and (RealValue(v2)<RealValue(v1)));
    v5 := Ord(v3 >= v4);
    if v5=0 then begin D.Step(2277); goto B2277 end else begin D.Step(2264); goto B2264 end;
  B2264:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Check(Int64(v1)+19);
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Check(Int64(v5)+Int64(v3)*3);
    v7 := D.Words[D.Check(D.Frame^+9)];
    D.ForwardWords(v6,v7,3);
    begin D.Step(2306); goto B2306 end;
  B2277:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Check(Int64(v1)+19);
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Check(Int64(v5)+Int64(v3)*3);
    v7 := D.Words[D.Check(D.Frame^+16)];
    v8 := D.Check(Int64(v7)+19);
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := D.Check(v8);
    if (v9<0) or (v9>D.Words[D.Check(v10+1)]) then D.Trap('dynamic array range');
    v11 := D.Words[v10];
    v12 := D.Check(Int64(v11)+Int64(v9)*3);
    v13 := D.Words[D.Check(D.Frame^+16)];
    v14 := LongInt(Int64(v13) + (13));
    v15 := D.Words[D.Check(D.Frame^+5)];
    v16 := D.Check(v14);
    if (v15<0) or (v15>D.Words[D.Check(v16+1)]) then D.Trap('dynamic array range');
    v17 := D.Words[v16];
    v18 := D.Check(Int64(v17)+Int64(v15)*14);
    v19 := LongInt(Int64(v18) + (2));
    D.ResultWord(v6);
    D.ResultWord(v12);
    D.ResultWord(v19);
    PC := 2306;
    D.Invoke(D.Target(9),1);
    Exit;
  B2306:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Check(Int64(v1)+19);
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Check(Int64(v5)+Int64(v3)*3);
    D.ResultWord(v6);
    PC := 2317;
    D.Invoke(D.Target(9),5);
    Exit;
  B2317:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+15)] := v1;
    v2 := D.Words[D.Check(D.Frame^+16)];
    v3 := LongInt(Int64(v2) + (13));
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Check(v3);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := D.Check(Int64(v6)+Int64(v4)*14);
    v8 := LongInt(Int64(v7) + (8));
    v9 := D.Words[D.Check(D.Frame^+6)];
    if (v9<0) or (v9>2) then D.Trap('range');
    v10 := D.Words[D.Check(Int64(v8)+(v9))];
    D.Words[D.Check(D.Frame^+11)] := v10;
    v11 := -(1);
    v12 := Ord(v10 = v11);
    if v12=0 then begin D.Step(2225); goto B2225 end else begin D.Step(2339); goto B2339 end;
  B2339:
    D.Words[D.Check(D.Frame^+8)] := 0;
    D.Words[D.Check(D.Frame^+18)] := 2;
    begin D.Step(2344); goto B2344 end;
  B2344:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Check(Int64(v1)+19);
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Check(Int64(v5)+Int64(v3)*3);
    v7 := D.Words[D.Check(D.Frame^+8)];
    if (v7<0) or (v7>2) then D.Trap('range');
    v8 := D.Words[D.Check(D.Frame^+16)];
    v9 := D.Check(Int64(v8)+19);
    v10 := D.Words[D.Check(D.Frame^+7)];
    v11 := D.Check(v9);
    if (v10<0) or (v10>D.Words[D.Check(v11+1)]) then D.Trap('dynamic array range');
    v12 := D.Words[v11];
    v13 := D.Check(Int64(v12)+Int64(v10)*3);
    v14 := D.Words[D.Check(D.Frame^+8)];
    if (v14<0) or (v14>2) then D.Trap('range');
    v15 := D.Words[D.Check(Int64(v13)+(v14))];
    v16 := D.Words[D.Check(D.Frame^+15)];
    if RealValue(v16)=0 then D.Trap('real division by zero');
    v17 := RealBits(RealValue(v15) / RealValue(v16));
    D.Words[D.Check(Int64(v6)+(v7))] := v17;
    v18 := D.Words[D.Check(D.Frame^+8)];
    v19 := LongInt(Int64(v18) + (1));
    D.Words[D.Check(D.Frame^+8)] := v19;
    v20 := D.Words[D.Check(D.Frame^+18)];
    v21 := Ord(v19 > v20);
    if v21=0 then begin D.Step(2344); goto B2344 end else begin D.Step(2380); goto B2380 end;
  B2380:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+17)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2195); goto B2195 end else begin D.Step(2390); goto B2390 end;
  B2390:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B2391, B2408, B2412, B2434, B2453, B2475, B2494, B2503, B2512, B2516, B2540, B2552, B2556, B2595, B2604, B2608, B2633, B2653;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23: LongInt;
  begin
    case PC of
      2391: goto B2391;
      2408: goto B2408;
      2412: goto B2412;
      2434: goto B2434;
      2453: goto B2453;
      2475: goto B2475;
      2494: goto B2494;
      2503: goto B2503;
      2512: goto B2512;
      2516: goto B2516;
      2540: goto B2540;
      2552: goto B2552;
      2556: goto B2556;
      2595: goto B2595;
      2604: goto B2604;
      2608: goto B2608;
      2633: goto B2633;
      2653: goto B2653;
    else D.Trap('invalid continuation') end;
  B2391:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    D.Words[D.Check(D.Frame^+5)] := 0;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+12)];
    v5 := LongInt(Int64(v4) - (1));
    D.Words[D.Check(D.Frame^+8)] := v5;
    v6 := Ord(v5 >= 0);
    if v6=0 then begin D.Step(2512); goto B2512 end else begin D.Step(2408); goto B2408 end;
  B2408:
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+9)] := 2;
    begin D.Step(2412); goto B2412 end;
  B2412:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (15));
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := LongInt(Cardinal(v3) shl (2 and 31));
    v7 := LongInt(Int64(v5) + (v6));
    v8 := D.Words[D.Check(D.Frame^+6)];
    if (v8<0) or (v8>3) then D.Trap('range');
    v9 := D.Words[D.Check(Int64(v7)+(v8))];
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := LongInt(Int64(v10) + (7));
    v12 := D.Words[D.Check(D.Frame^+6)];
    if (v12<0) or (v12>3) then D.Trap('range');
    v13 := D.Words[D.Check(Int64(v11)+(v12))];
    v14 := Ord(v9 < v13);
    if v14=0 then begin D.Step(2453); goto B2453 end else begin D.Step(2434); goto B2434 end;
  B2434:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (7));
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v3<0) or (v3>3) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := LongInt(Int64(v4) + (15));
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Check(v5);
    if (v6<0) or (v6>D.Words[D.Check(v7+1)]) then D.Trap('dynamic array range');
    v8 := D.Words[v7];
    v9 := LongInt(Cardinal(v6) shl (2 and 31));
    v10 := LongInt(Int64(v8) + (v9));
    v11 := D.Words[D.Check(D.Frame^+6)];
    if (v11<0) or (v11>3) then D.Trap('range');
    v12 := D.Words[D.Check(Int64(v10)+(v11))];
    D.Words[D.Check(Int64(v2)+(v3))] := v12;
    begin D.Step(2453); goto B2453 end;
  B2453:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (15));
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := LongInt(Cardinal(v3) shl (2 and 31));
    v7 := LongInt(Int64(v5) + (v6));
    v8 := D.Words[D.Check(D.Frame^+6)];
    if (v8<0) or (v8>3) then D.Trap('range');
    v9 := D.Words[D.Check(Int64(v7)+(v8))];
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := LongInt(Int64(v10) + (3));
    v12 := D.Words[D.Check(D.Frame^+6)];
    if (v12<0) or (v12>3) then D.Trap('range');
    v13 := D.Words[D.Check(Int64(v11)+(v12))];
    v14 := Ord(v9 > v13);
    if v14=0 then begin D.Step(2494); goto B2494 end else begin D.Step(2475); goto B2475 end;
  B2475:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (3));
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v3<0) or (v3>3) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := LongInt(Int64(v4) + (15));
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Check(v5);
    if (v6<0) or (v6>D.Words[D.Check(v7+1)]) then D.Trap('dynamic array range');
    v8 := D.Words[v7];
    v9 := LongInt(Cardinal(v6) shl (2 and 31));
    v10 := LongInt(Int64(v8) + (v9));
    v11 := D.Words[D.Check(D.Frame^+6)];
    if (v11<0) or (v11>3) then D.Trap('range');
    v12 := D.Words[D.Check(Int64(v10)+(v11))];
    D.Words[D.Check(Int64(v2)+(v3))] := v12;
    begin D.Step(2494); goto B2494 end;
  B2494:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2412); goto B2412 end else begin D.Step(2503); goto B2503 end;
  B2503:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2408); goto B2408 end else begin D.Step(2512); goto B2512 end;
  B2512:
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+8)] := 2;
    begin D.Step(2516); goto B2516 end;
  B2516:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (3));
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v3<0) or (v3>3) then D.Trap('range');
    v4 := LongInt(Int64(v2) + (v3));
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := LongInt(Int64(v5) + (7));
    v7 := D.Words[D.Check(D.Frame^+6)];
    if (v7<0) or (v7>3) then D.Trap('range');
    v8 := D.Words[D.Check(Int64(v6)+(v7))];
    Dec(D.Words[D.Check(v4)],v8);
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := LongInt(Int64(v9) + (1));
    D.Words[D.Check(D.Frame^+6)] := v10;
    v11 := D.Words[D.Check(D.Frame^+8)];
    v12 := Ord(v10 > v11);
    if v12=0 then begin D.Step(2516); goto B2516 end else begin D.Step(2540); goto B2540 end;
  B2540:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+12)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(2604); goto B2604 end else begin D.Step(2552); goto B2552 end;
  B2552:
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+9)] := 2;
    begin D.Step(2556); goto B2556 end;
  B2556:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (15));
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := LongInt(Cardinal(v3) shl (2 and 31));
    v7 := LongInt(Int64(v5) + (v6));
    v8 := D.Words[D.Check(D.Frame^+6)];
    if (v8<0) or (v8>3) then D.Trap('range');
    v9 := LongInt(Int64(v7) + (v8));
    v10 := D.Words[D.Check(D.Frame^+7)];
    v11 := LongInt(Int64(v10) + (7));
    v12 := D.Words[D.Check(D.Frame^+6)];
    if (v12<0) or (v12>3) then D.Trap('range');
    v13 := D.Words[D.Check(Int64(v11)+(v12))];
    v14 := D.Words[D.Check(D.Frame^+7)];
    v15 := LongInt(Int64(v14) + (3));
    v16 := D.Words[D.Check(D.Frame^+6)];
    if (v16<0) or (v16>3) then D.Trap('range');
    v17 := D.Words[D.Check(Int64(v15)+(v16))];
    v18 := SarLongInt(v17,1 and 31);
    v19 := LongInt(Int64(v13) + (v18));
    Dec(D.Words[D.Check(v9)],v19);
    v20 := D.Words[D.Check(D.Frame^+6)];
    v21 := LongInt(Int64(v20) + (1));
    D.Words[D.Check(D.Frame^+6)] := v21;
    v22 := D.Words[D.Check(D.Frame^+9)];
    v23 := Ord(v21 > v22);
    if v23=0 then begin D.Step(2556); goto B2556 end else begin D.Step(2595); goto B2595 end;
  B2595:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2552); goto B2552 end else begin D.Step(2604); goto B2604 end;
  B2604:
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+8)] := 2;
    begin D.Step(2608); goto B2608 end;
  B2608:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (7));
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v3<0) or (v3>3) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := LongInt(Int64(v4) + (3));
    v6 := D.Words[D.Check(D.Frame^+6)];
    if (v6<0) or (v6>3) then D.Trap('range');
    v7 := D.Words[D.Check(Int64(v5)+(v6))];
    v8 := SarLongInt(v7,1 and 31);
    D.Words[D.Check(Int64(v2)+(v3))] := v8;
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := LongInt(Int64(v9) + (1));
    D.Words[D.Check(D.Frame^+6)] := v10;
    v11 := D.Words[D.Check(D.Frame^+8)];
    v12 := Ord(v10 > v11);
    if v12=0 then begin D.Step(2608); goto B2608 end else begin D.Step(2633); goto B2633 end;
  B2633:
    v1 := D.Pool()+111;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Store(v4);
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+11)];
    D.Store(v6);
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+12)];
    D.Store(v8);
    D.ResultWord(v1);
    D.ResultWord(49);
    D.ResultWord(v2);
    D.ResultWord(2);
    PC := 2653;
    D.Invoke(D.Target(7),5);
    Exit;
  B2653:
    D.Release(3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B2656, B2666, B2669, B2670, B2682, B2692, B2702, B2727, B2749, B2758;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      2656: goto B2656;
      2666: goto B2666;
      2669: goto B2669;
      2670: goto B2670;
      2682: goto B2682;
      2692: goto B2692;
      2702: goto B2702;
      2727: goto B2727;
      2749: goto B2749;
      2758: goto B2758;
    else D.Trap('invalid continuation') end;
  B2656:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.ResultWord(43);
    D.ResultWord(118);
    PC := 2666;
    D.Invoke(D.Target(5),3);
    Exit;
  B2666:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2670); goto B2670 end else begin D.Step(2669); goto B2669 end;
  B2669:
    D.ReturnFrame();
    Exit;
  B2670:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+12)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(2758); goto B2758 end else begin D.Step(2682); goto B2682 end;
  B2682:
    v1 := D.Pool()+124;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(9);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2692;
    D.Invoke(D.Target(7),5);
    Exit;
  B2692:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Check(Int64(v1)+17);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := LongInt(Int64(v3) + (v3));
    v7 := LongInt(Int64(v5) + (v6));
    v8 := D.Words[D.Check(Int64(v7)+1)];
    D.Words[D.Check(D.Frame^+6)] := v8;
    begin D.Step(2702); goto B2702 end;
  B2702:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := SarLongInt(v1,2 and 31);
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := v3 and (3);
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := D.Pool()+127;
    v6 := D.Reserve(0);
    v7 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v7);
    v8 := D.Words[D.Check(D.Frame^+8)];
    D.Store(v8);
    v9 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v9);
    D.ResultWord(v5);
    D.ResultWord(23);
    D.ResultWord(v6);
    D.ResultWord(2);
    PC := 2727;
    D.Invoke(D.Target(7),5);
    Exit;
  B2727:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (13));
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Check(Int64(v5)+Int64(v3)*14);
    v7 := LongInt(Int64(v6) + (8));
    v8 := D.Words[D.Check(D.Frame^+8)];
    if (v8<0) or (v8>2) then D.Trap('range');
    v9 := D.Words[D.Check(Int64(v7)+(v8))];
    D.Words[D.Check(D.Frame^+6)] := v9;
    v10 := -(1);
    v11 := Ord(v9 = v10);
    if v11=0 then begin D.Step(2702); goto B2702 end else begin D.Step(2749); goto B2749 end;
  B2749:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2682); goto B2682 end else begin D.Step(2758); goto B2758 end;
  B2758:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B2759, B2774, B2787, B2793, B2800, B2805, B2820, B2827, B2838, B2839, B2910, B2917, B2922, B2931, B2933, B2935, B2944, B2946, B2948, B2957, B2960, B2962, B2971, B2972, B2979, B2985, B2987, B2993, B2994, B2996, B3001, B3003, B3016, B3028, B3040, B3043, B3046, B3049, B3051, B3063, B3074, B3086, B3095, B3106;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22: LongInt;
  begin
    case PC of
      2759: goto B2759;
      2774: goto B2774;
      2787: goto B2787;
      2793: goto B2793;
      2800: goto B2800;
      2805: goto B2805;
      2820: goto B2820;
      2827: goto B2827;
      2838: goto B2838;
      2839: goto B2839;
      2910: goto B2910;
      2917: goto B2917;
      2922: goto B2922;
      2931: goto B2931;
      2933: goto B2933;
      2935: goto B2935;
      2944: goto B2944;
      2946: goto B2946;
      2948: goto B2948;
      2957: goto B2957;
      2960: goto B2960;
      2962: goto B2962;
      2971: goto B2971;
      2972: goto B2972;
      2979: goto B2979;
      2985: goto B2985;
      2987: goto B2987;
      2993: goto B2993;
      2994: goto B2994;
      2996: goto B2996;
      3001: goto B3001;
      3003: goto B3003;
      3016: goto B3016;
      3028: goto B3028;
      3040: goto B3040;
      3043: goto B3043;
      3046: goto B3046;
      3049: goto B3049;
      3051: goto B3051;
      3063: goto B3063;
      3074: goto B3074;
      3086: goto B3086;
      3095: goto B3095;
      3106: goto B3106;
    else D.Trap('invalid continuation') end;
  B2759:
    D.Reserve(1);
    v1 := D.Reserve(23);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := LongInt(Int64(v1) + (7));
    v3 := -(2);
    v4 := LongInt(RorDWord(Cardinal(v3),1 and 31));
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(v4);
    PC := 2774;
    D.Enter(1,D.Frame^);
    Exit;
  B2774:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (7));
    D.Words[D.Check(Int64(v2)+3)] := 1;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) + (3));
    v5 := LongInt(RorDWord(Cardinal(1),1 and 31));
    D.ResultWord(v4);
    D.ResultWord(3);
    D.ResultWord(v5);
    PC := 2787;
    D.Enter(1,D.Frame^);
    Exit;
  B2787:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (7));
    D.Words[D.Check(Int64(v2)+3)] := 1;
    PC := 2793;
    D.Enter(11,D.Frame^);
    Exit;
  B2793:
    v1 := D.Words[D.Global(16)];
    v2 := Ord(v1 <> 73);
    if v2=0 then begin D.Step(2805); goto B2805 end else begin D.Step(2800); goto B2800 end;
  B2800:
    v1 := D.Pool()+133;
    D.ResultWord(v1);
    D.ResultWord(14);
    PC := 2805;
    D.Enter(7,D.Frame^);
    Exit;
  B2805:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.SaveValues();
    v4 := D.Words[D.Global(17)];
    D.ResultWord(v4);
    D.ResultWord(15);
    PC := 2820;
    D.Invoke(D.Target(6),1);
    Exit;
  B2820:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 2827;
    D.Invoke(D.Target(11),3);
    Exit;
  B2827:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v1)+1)];
    v4 := D.Words[D.Global(17)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(15);
    PC := 2838;
    D.Invoke(D.Target(6),3);
    Exit;
  B2838:
    PC := 2839;
    D.Enter(11,D.Frame^);
    Exit;
  B2839:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (13));
    v3 := LongInt(Int64(v2) + (1));
    v4 := -(1);
    D.Words[D.Check(Int64(v3)+0)] := v4;
    D.Words[D.Check(Int64(v2)+0)] := 2147483520;
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v5)+11)] := 0;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := LongInt(Int64(v6) + (15));
    v8 := LongInt(Int64(v7) + (1));
    v9 := -(1);
    D.Words[D.Check(Int64(v8)+0)] := v9;
    D.Words[D.Check(Int64(v7)+0)] := 2147483520;
    v10 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v10)+12)] := 0;
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := D.Check(Int64(v11)+17);
    v13 := LongInt(Int64(v12) + (1));
    v14 := -(1);
    D.Words[D.Check(Int64(v13)+0)] := v14;
    D.Words[D.Check(Int64(v12)+0)] := 2147483520;
    v15 := D.Words[D.Check(D.Frame^+4)];
    v16 := D.Check(Int64(v15)+19);
    v17 := LongInt(Int64(v16) + (1));
    v18 := -(1);
    D.Words[D.Check(Int64(v17)+0)] := v18;
    D.Words[D.Check(Int64(v16)+0)] := 2147483520;
    v19 := D.Words[D.Check(D.Frame^+4)];
    v20 := D.Check(Int64(v19)+21);
    v21 := LongInt(Int64(v20) + (1));
    v22 := -(1);
    D.Words[D.Check(Int64(v21)+0)] := v22;
    D.Words[D.Check(Int64(v20)+0)] := 2147483520;
    begin D.Step(2910); goto B2910 end;
  B2910:
    v1 := D.Words[D.Global(16)];
    v2 := Ord(v1 <> 73);
    if v2=0 then begin D.Step(2922); goto B2922 end else begin D.Step(2917); goto B2917 end;
  B2917:
    v1 := D.Pool()+137;
    D.ResultWord(v1);
    D.ResultWord(14);
    PC := 2922;
    D.Enter(7,D.Frame^);
    Exit;
  B2922:
    v1 := D.Words[D.Global(17)];
    v2 := D.Pool()+141;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(2935); goto B2935 end else begin D.Step(2931); goto B2931 end;
  B2931:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2933;
    D.Enter(14,D.Frame^);
    Exit;
  B2933:
    begin D.Step(2910); goto B2910 end;
  B2935:
    v1 := D.Words[D.Global(17)];
    v2 := D.Pool()+143;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(2948); goto B2948 end else begin D.Step(2944); goto B2944 end;
  B2944:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2946;
    D.Enter(15,D.Frame^);
    Exit;
  B2946:
    begin D.Step(2910); goto B2910 end;
  B2948:
    v1 := D.Words[D.Global(17)];
    v2 := D.Pool()+145;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(2962); goto B2962 end else begin D.Step(2957); goto B2957 end;
  B2957:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2960;
    D.Enter(16,D.Frame^);
    Exit;
  B2960:
    begin D.Step(2910); goto B2910 end;
  B2962:
    v1 := D.Words[D.Global(17)];
    v2 := D.Pool()+147;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(2996); goto B2996 end else begin D.Step(2971); goto B2971 end;
  B2971:
    PC := 2972;
    D.Enter(11,D.Frame^);
    Exit;
  B2972:
    v1 := D.Words[D.Global(16)];
    v2 := Ord(v1 <> 73);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(2985); goto B2985 end end else begin D.Step(2979); goto B2979 end;
  B2979:
    v1 := D.Words[D.Global(17)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.CompareText(v1,v3,v4,v5);
    v6 := Ord(v4 <> v5);
    D.ResultWord(v6);
    begin D.Step(2985); goto B2985 end;
  B2985:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2993); goto B2993 end else begin D.Step(2987); goto B2987 end;
  B2987:
    v1 := D.Pool()+148;
    D.ResultWord(v1);
    D.ResultWord(21);
    PC := 2993;
    D.Enter(7,D.Frame^);
    Exit;
  B2993:
    PC := 2994;
    D.Enter(11,D.Frame^);
    Exit;
  B2994:
    begin D.Step(3003); goto B3003 end;
  B2996:
    v1 := D.Pool()+154;
    D.ResultWord(v1);
    D.ResultWord(15);
    PC := 3001;
    D.Enter(7,D.Frame^);
    Exit;
  B3001:
    begin D.Step(2910); goto B2910 end;
  B3003:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (15));
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+12)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(16);
    PC := 3016;
    D.Invoke(D.Target(11),3);
    Exit;
  B3016:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Check(Int64(v1)+17);
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+12)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(8);
    PC := 3028;
    D.Invoke(D.Target(11),3);
    Exit;
  B3028:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Check(Int64(v1)+19);
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+12)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(12);
    PC := 3040;
    D.Invoke(D.Target(11),3);
    Exit;
  B3040:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 3043;
    D.Enter(18,D.Frame^);
    Exit;
  B3043:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 3046;
    D.Enter(19,D.Frame^);
    Exit;
  B3046:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 3049;
    D.Enter(17,D.Frame^);
    Exit;
  B3049:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 3051;
    D.Enter(6,D.Frame^);
    Exit;
  B3051:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (15));
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    D.ResultWord(16);
    PC := 3063;
    D.Invoke(D.Target(11),3);
    Exit;
  B3063:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Check(Int64(v1)+17);
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    D.ResultWord(8);
    PC := 3074;
    D.Invoke(D.Target(11),3);
    Exit;
  B3074:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (13));
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    D.ResultWord(56);
    PC := 3086;
    D.Invoke(D.Target(11),3);
    Exit;
  B3086:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 3095;
    D.Invoke(D.Target(11),3);
    Exit;
  B3095:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Check(Int64(v1)+19);
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    D.ResultWord(12);
    PC := 3106;
    D.Invoke(D.Target(11),3);
    Exit;
  B3106:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B3107, B3108, B3115, B3124, B3126, B3128, B3135, B3141;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      3107: goto B3107;
      3108: goto B3108;
      3115: goto B3115;
      3124: goto B3124;
      3126: goto B3126;
      3128: goto B3128;
      3135: goto B3135;
      3141: goto B3141;
    else D.Trap('invalid continuation') end;
  B3107:
    PC := 3108;
    D.Enter(11,D.Frame^);
    Exit;
  B3108:
    v1 := D.Words[D.Global(16)];
    v2 := Ord(v1 = 73);
    if v2=0 then begin D.Step(3128); goto B3128 end else begin D.Step(3115); goto B3115 end;
  B3115:
    v1 := D.Words[D.Global(17)];
    v2 := D.Pool()+158;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(3128); goto B3128 end else begin D.Step(3124); goto B3124 end;
  B3124:
    PC := 3126;
    D.Enter(20,D.Frame^);
    Exit;
  B3126:
    begin D.Step(3108); goto B3108 end;
  B3128:
    v1 := D.Words[D.Global(16)];
    v2 := Ord(v1 <> 46);
    if v2=0 then begin D.Step(3141); goto B3141 end else begin D.Step(3135); goto B3135 end;
  B3135:
    v1 := D.Pool()+160;
    D.ResultWord(v1);
    D.ResultWord(24);
    PC := 3141;
    D.Enter(7,D.Frame^);
    Exit;
  B3141:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B3142, B3161, B3164, B3186, B3216, B3218;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      3142: goto B3142;
      3161: goto B3161;
      3164: goto B3164;
      3186: goto B3186;
      3216: goto B3216;
      3218: goto B3218;
    else D.Trap('invalid continuation') end;
  B3142:
    D.Words[D.Global(3)] := 2147483520;
    v1 := -(1);
    D.Words[D.Global(4)] := v1;
    D.Words[D.Global(9)] := 2147483520;
    v2 := -(1);
    D.Words[D.Global(10)] := v2;
    D.Words[D.Global(13)] := 2147483520;
    v3 := D.ExternalWord(D.Target(5),3);
    v4 := Ord(v3 < 0);
    if v4=0 then begin D.Step(3164); goto B3164 end else begin D.Step(3161); goto B3161 end;
  B3161:
    D.Finished^ := True;
    Exit;
  B3164:
    v1 := D.Words[D.Global(19)];
    v2 := D.ExternalWord(D.Target(5),2);
    v3 := D.ExternalWord(D.Target(5),3);
    if (0<0) or (0>v3) then D.Trap('range');
    v4 := LongInt(Int64(0) + (0));
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(Int64(v5)+1)];
    D.ResultWord(v1);
    D.ResultWord(63);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 3186;
    D.Invoke(D.Target(6),3);
    Exit;
  B3186:
    D.Words[D.Global(3)] := 2147483520;
    v1 := -(1);
    D.Words[D.Global(4)] := v1;
    D.Words[D.Global(9)] := 2147483520;
    v2 := -(1);
    D.Words[D.Global(10)] := v2;
    v3 := D.Words[D.Global(17)];
    v4 := D.Pool()+167;
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.Words[D.Check(Int64(v3)+0)] := v5;
    D.Words[D.Global(18)] := 0;
    D.Words[D.Global(15)] := 32;
    D.Words[D.Global(2)] := 0;
    v6 := D.Words[D.Global(19)];
    D.ResultWord(v6);
    D.ResultWord(63);
    PC := 3216;
    D.Enter(4,D.Frame^);
    Exit;
  B3216:
    PC := 3218;
    D.Enter(21,D.Frame^);
    Exit;
  B3218:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    88..88: Routine1;
    106..106: Routine2;
    123..123: Routine3;
    138..331: Routine4;
    346..395: Routine5;
    396..645: Routine6;
    646..673: Routine7;
    674..715: Routine8;
    716..772: Routine9;
    780..912: Routine10;
    924..1004: Routine11;
    1005..1241: Routine12;
    1244..1307: Routine13;
    1326..1477: Routine14;
    1482..1590: Routine15;
    1630..1870: Routine16;
    1875..2390: Routine17;
    2391..2653: Routine18;
    2656..2758: Routine19;
    2759..3106: Routine20;
    3107..3141: Routine21;
    3142..3218: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

unit ExAot308_inConst;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from m86o/inConst.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init308(var Image: TCodeModule);
procedure Run308(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init308(var Image: TCodeModule);
  const DataBytes: array[0..1667] of Byte = (
    105,110,67,111,110,115,116,0,101,114,114,111,114,32,105,110,32,99,111,109,112,105,108,101,114,0,0,0,109,117,115,116,
    32,98,101,32,99,111,110,115,116,97,110,116,0,0,0,0,108,111,99,97,108,32,118,97,114,105,97,98,108,101,32,119,
    105,116,104,32,115,105,122,101,32,62,32,48,70,70,70,70,104,32,105,115,32,110,111,116,32,97,108,108,111,119,101,100,
    0,0,0,0,109,117,115,116,32,98,101,32,99,111,110,115,116,97,110,116,0,0,0,0,28,4,0,0,28,4,0,0,
    3,4,0,0,72,73,71,72,58,32,105,108,108,101,103,97,108,32,116,121,112,101,0,0,226,8,0,0,245,8,0,0,
    245,8,0,0,245,8,0,0,245,8,0,0,235,8,0,0,33,9,0,0,52,9,0,0,52,9,0,0,52,9,0,0,
    52,9,0,0,42,9,0,0,72,73,71,72,58,32,105,108,108,101,103,97,108,32,116,121,112,101,0,0,99,9,0,0,
    132,9,0,0,132,9,0,0,132,9,0,0,132,9,0,0,115,9,0,0,185,9,0,0,193,9,0,0,238,9,0,0,
    247,9,0,0,38,10,0,0,48,10,0,0,117,10,0,0,117,10,0,0,12,11,0,0,202,10,0,0,215,10,0,0,
    226,10,0,0,6,11,0,0,237,10,0,0,6,11,0,0,249,10,0,0,130,10,0,0,141,10,0,0,152,10,0,0,
    163,10,0,0,174,10,0,0,185,10,0,0,189,12,0,0,189,12,0,0,167,14,0,0,175,13,0,0,29,14,0,0,
    42,14,0,0,66,14,0,0,90,14,0,0,114,14,0,0,161,14,0,0,161,14,0,0,161,14,0,0,138,14,0,0,
    149,14,0,0,188,13,0,0,199,13,0,0,210,13,0,0,221,13,0,0,24,14,0,0,24,14,0,0,24,14,0,0,
    232,13,0,0,255,13,0,0,202,12,0,0,227,12,0,0,252,12,0,0,21,13,0,0,46,13,0,0,71,13,0,0,
    96,13,0,0,121,13,0,0,145,13,0,0,180,11,0,0,180,11,0,0,118,12,0,0,250,11,0,0,31,12,0,0,
    131,12,0,0,44,12,0,0,51,12,0,0,113,12,0,0,113,12,0,0,113,12,0,0,113,12,0,0,113,12,0,0,
    113,12,0,0,113,12,0,0,113,12,0,0,113,12,0,0,113,12,0,0,113,12,0,0,90,12,0,0,7,12,0,0,
    14,12,0,0,193,11,0,0,200,11,0,0,245,11,0,0,245,11,0,0,245,11,0,0,245,11,0,0,245,11,0,0,
    245,11,0,0,245,11,0,0,245,11,0,0,245,11,0,0,245,11,0,0,222,11,0,0,105,110,100,101,120,32,99,104,
    101,99,107,32,101,114,114,111,114,0,0,0,105,110,100,101,120,32,99,104,101,99,107,32,101,114,114,111,114,0,0,0,
    105,110,100,101,120,32,99,104,101,99,107,32,101,114,114,111,114,0,0,0,109,117,115,116,32,98,101,32,99,111,110,115,
    116,97,110,116,0,0,0,0,171,17,0,0,225,17,0,0,206,17,0,0,205,17,0,0,225,17,0,0,188,17,0,0,
    207,17,0,0,252,16,0,0,109,17,0,0,12,17,0,0,109,17,0,0,28,17,0,0,44,17,0,0,60,17,0,0,
    76,17,0,0,92,17,0,0,114,97,110,103,101,32,99,104,101,99,107,32,101,114,114,111,114,0,0,0,64,19,0,0,
    77,20,0,0,77,20,0,0,59,20,0,0,66,20,0,0,66,20,0,0,66,20,0,0,66,20,0,0,66,20,0,0,
    66,20,0,0,66,20,0,0,66,20,0,0,66,20,0,0,66,20,0,0,66,20,0,0,66,20,0,0,66,20,0,0,
    66,20,0,0,66,20,0,0,66,20,0,0,66,20,0,0,66,20,0,0,66,20,0,0,66,20,0,0,66,20,0,0,
    66,20,0,0,66,20,0,0,66,20,0,0,66,20,0,0,29,19,0,0,44,19,0,0,54,19,0,0,49,19,0,0,
    73,19,0,0,78,19,0,0,83,19,0,0,59,19,0,0,88,19,0,0,103,19,0,0,118,19,0,0,124,19,0,0,
    129,19,0,0,134,19,0,0,139,19,0,0,144,19,0,0,149,19,0,0,154,19,0,0,159,19,0,0,164,19,0,0,
    169,19,0,0,174,19,0,0,179,19,0,0,184,19,0,0,189,19,0,0,194,19,0,0,199,19,0,0,204,19,0,0,
    209,19,0,0,214,19,0,0,219,19,0,0,224,19,0,0,239,19,0,0,244,19,0,0,255,19,0,0,229,19,0,0,
    234,19,0,0,5,20,0,0,10,20,0,0,16,20,0,0,66,20,0,0,66,20,0,0,66,20,0,0,66,20,0,0,
    66,20,0,0,21,20,0,0,109,117,115,116,32,98,101,32,118,97,114,105,97,98,108,101,0,0,0,0,105,108,108,101,
    103,97,108,32,116,121,112,101,0,0,0,0,115,111,109,101,116,104,105,110,103,32,119,114,111,110,103,0,186,23,0,0,
    250,23,0,0,190,23,0,0,194,23,0,0,198,23,0,0,250,23,0,0,250,23,0,0,203,23,0,0,208,23,0,0,
    250,23,0,0,250,23,0,0,213,23,0,0,218,23,0,0,250,23,0,0,239,23,0,0,239,23,0,0,222,23,0,0,
    226,23,0,0,250,23,0,0,239,23,0,0,230,23,0,0,250,23,0,0,234,23,0,0,239,23,0,0,239,23,0,0,
    239,23,0,0,239,23,0,0,239,23,0,0,239,23,0,0,239,23,0,0,239,23,0,0,239,23,0,0,239,23,0,0,
    239,23,0,0,239,23,0,0,239,23,0,0,239,23,0,0,239,23,0,0,239,23,0,0,239,23,0,0,239,23,0,0,
    239,23,0,0,239,23,0,0,239,23,0,0,239,23,0,0,239,23,0,0,239,23,0,0,239,23,0,0,239,23,0,0,
    239,23,0,0,239,23,0,0,239,23,0,0,239,23,0,0,239,23,0,0,239,23,0,0,239,23,0,0,239,23,0,0,
    239,23,0,0,239,23,0,0,239,23,0,0,239,23,0,0,239,23,0,0,239,23,0,0,239,23,0,0,239,23,0,0,
    197,21,0,0,216,21,0,0,1,22,0,0,6,22,0,0,25,22,0,0,36,22,0,0,239,23,0,0,75,22,0,0,
    180,22,0,0,185,22,0,0,250,23,0,0,190,22,0,0,207,22,0,0,218,22,0,0,250,23,0,0,250,23,0,0,
    229,22,0,0,248,22,0,0,10,23,0,0,57,23,0,0,75,23,0,0,88,23,0,0,127,23,0,0,154,23,0,0,
    47,24,0,0,251,23,0,0,196,0,0,0,224,0,0,0,242,0,0,0,200,1,0,0,3,19,0,0,50,2,0,0,
    56,3,0,0,137,3,0,0,212,4,0,0,216,3,0,0,120,4,0,0,68,4,0,0,226,4,0,0,18,6,0,0,
    78,6,0,0,203,6,0,0,101,6,0,0,81,7,0,0,21,7,0,0,211,7,0,0,51,8,0,0,88,8,0,0,
    120,8,0,0,157,8,0,0,188,8,0,0,6,9,0,0,61,9,0,0,153,9,0,0,206,9,0,0,6,10,0,0,
    64,10,0,0,17,11,0,0,110,11,0,0,172,14,0,0,210,14,0,0,232,14,0,0,218,15,0,0,129,16,0,0,
    189,16,0,0,129,18,0,0,152,18,0,0,217,18,0,0,238,18,0,0,169,21,0,0,78,20,0,0,205,20,0,0,
    79,21,0,0);

  begin with Image do begin
    Name := 'inConst'; Path := Name+'.pas';
    Pool := 368; Procs := 49; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 12; SetLength(Imports,6);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 333;
    Imports[1].Target := 316;
    Imports[2].Target := 334;
    Imports[3].Target := 331;
    Imports[4].Target := 327;
    Imports[5].Target := 328;
  end end;

procedure Run308(var PC: Integer; const D: TDirectContext);
  procedure Routine2;
  label B196, B206, B209, B221;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      196: goto B196;
      206: goto B206;
      209: goto B209;
      221: goto B221;
    else D.Trap('invalid continuation') end;
  B196:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := v2 div 4+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+7)] := v4;
    D.CopyWords(v4,v1,v3);
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := Ord(v5 <> 2147483520);
    if v6=0 then begin D.Step(209); goto B209 end else begin D.Step(206); goto B206 end;
  B206:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Global(2)] := v2;
    begin D.Step(209); goto B209 end;
  B209:
    v1 := D.Words[D.Global(2)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.ExternalWord(D.Target(1),10);
    D.Store(v6);
    D.ResultWord(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 221;
    D.IndirectCall();
    Exit;
  B221:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B224, B231, B241;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      224: goto B224;
      231: goto B231;
      241: goto B241;
    else D.Trap('invalid continuation') end;
  B224:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 <> 1);
    if v4=0 then begin D.Step(241); goto B241 end else begin D.Step(231); goto B231 end;
  B231:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+7;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(16);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 241;
    D.Enter(2,D.Frame^);
    Exit;
  B241:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B242, B251, B254, B257, B262, B265, B294, B298, B327, B331, B334, B395, B454;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27: LongInt;
  begin
    case PC of
      242: goto B242;
      251: goto B251;
      254: goto B254;
      257: goto B257;
      262: goto B262;
      265: goto B265;
      294: goto B294;
      298: goto B298;
      327: goto B327;
      331: goto B331;
      334: goto B334;
      395: goto B395;
      454: goto B454;
    else D.Trap('invalid continuation') end;
  B242:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v3 <= 0);
    if v4=0 then begin D.Step(254); goto B254 end else begin D.Step(251); goto B251 end;
  B251:
    D.Trap('TRAP 72');
    Exit;
  B254:
    PC := 257;
    D.Invoke(D.Target(5),1);
    Exit;
  B257:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Global(4)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(331); goto B331 end else begin D.Step(262); goto B262 end;
  B262:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(298); goto B298 end else begin D.Step(265); goto B265 end;
  B265:
    v1 := D.ExternalWord(D.Target(5),9);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.ExternalWord(D.Target(5),10);
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := LongInt(Cardinal(v2) shl (2 and 31));
    v5 := LongInt(Int64(v1) + (v4));
    D.Words[D.Check(Int64(v5)+0)] := 10;
    v6 := D.ExternalWord(D.Target(5),9);
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.ExternalWord(D.Target(5),10);
    if (v7<0) or (v7>v8) then D.Trap('range');
    v9 := LongInt(Cardinal(v7) shl (2 and 31));
    v10 := LongInt(Int64(v6) + (v9));
    D.ResultWord(v10);
    D.SaveValues();
    v11 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v11);
    PC := 294;
    D.Invoke(D.Target(5),4);
    Exit;
  B294:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+1)] := v2;
    begin D.Step(454); goto B454 end;
  B298:
    v1 := D.ExternalWord(D.Target(5),9);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.ExternalWord(D.Target(5),10);
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := LongInt(Cardinal(v2) shl (2 and 31));
    v5 := LongInt(Int64(v1) + (v4));
    D.Words[D.Check(Int64(v5)+0)] := 5;
    v6 := D.ExternalWord(D.Target(5),9);
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.ExternalWord(D.Target(5),10);
    if (v7<0) or (v7>v8) then D.Trap('range');
    v9 := LongInt(Cardinal(v7) shl (2 and 31));
    v10 := LongInt(Int64(v6) + (v9));
    D.ResultWord(v10);
    D.SaveValues();
    v11 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v11);
    PC := 327;
    D.Invoke(D.Target(5),4);
    Exit;
  B327:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+2)] := v2;
    begin D.Step(454); goto B454 end;
  B331:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(395); goto B395 end else begin D.Step(334); goto B334 end;
  B334:
    v1 := D.ExternalWord(D.Target(5),9);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.ExternalWord(D.Target(5),10);
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := LongInt(Cardinal(v2) shl (2 and 31));
    v5 := LongInt(Int64(v1) + (v4));
    v6 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v5)+3)] := v6;
    v7 := D.ExternalWord(D.Target(5),9);
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.ExternalWord(D.Target(5),10);
    if (v8<0) or (v8>v9) then D.Trap('range');
    v10 := LongInt(Cardinal(v8) shl (2 and 31));
    v11 := LongInt(Int64(v7) + (v10));
    D.Words[D.Check(Int64(v11)+0)] := 11;
    v12 := D.ExternalWord(D.Target(5),11);
    v13 := D.Words[D.Global(3)];
    v14 := D.Words[D.Check(Int64(v13)+5)];
    v15 := D.Words[D.Check(Int64(v14)+7)];
    v16 := D.ExternalWord(D.Target(5),12);
    if (v15<0) or (v15>v16) then D.Trap('range');
    v17 := D.Check(Int64(v12)+Int64(v15)*7);
    D.Words[D.Check(D.Frame^+7)] := v17;
    v18 := LongInt(Int64(v17) + (4));
    v19 := D.Words[D.Check(D.Frame^+5)];
    Inc(D.Words[D.Check(v18)],v19);
    v20 := D.ExternalWord(D.Target(5),9);
    v21 := D.Words[D.Check(D.Frame^+6)];
    v22 := D.ExternalWord(D.Target(5),10);
    if (v21<0) or (v21>v22) then D.Trap('range');
    v23 := LongInt(Cardinal(v21) shl (2 and 31));
    v24 := LongInt(Int64(v20) + (v23));
    v25 := D.Words[D.Check(D.Frame^+7)];
    v26 := D.Words[D.Check(Int64(v25)+4)];
    v27 := -(v26);
    D.Words[D.Check(Int64(v24)+1)] := v27;
    begin D.Step(454); goto B454 end;
  B395:
    v1 := D.ExternalWord(D.Target(5),9);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.ExternalWord(D.Target(5),10);
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := LongInt(Cardinal(v2) shl (2 and 31));
    v5 := LongInt(Int64(v1) + (v4));
    v6 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v5)+3)] := v6;
    v7 := D.ExternalWord(D.Target(5),9);
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.ExternalWord(D.Target(5),10);
    if (v8<0) or (v8>v9) then D.Trap('range');
    v10 := LongInt(Cardinal(v8) shl (2 and 31));
    v11 := LongInt(Int64(v7) + (v10));
    D.Words[D.Check(Int64(v11)+0)] := 7;
    v12 := D.ExternalWord(D.Target(5),11);
    v13 := D.Words[D.Global(3)];
    v14 := D.Words[D.Check(Int64(v13)+5)];
    v15 := D.Words[D.Check(Int64(v14)+7)];
    v16 := D.ExternalWord(D.Target(5),12);
    if (v15<0) or (v15>v16) then D.Trap('range');
    v17 := D.Check(Int64(v12)+Int64(v15)*7);
    D.Words[D.Check(D.Frame^+7)] := v17;
    v18 := LongInt(Int64(v17) + (4));
    v19 := D.Words[D.Check(D.Frame^+5)];
    Inc(D.Words[D.Check(v18)],v19);
    v20 := D.ExternalWord(D.Target(5),9);
    v21 := D.Words[D.Check(D.Frame^+6)];
    v22 := D.ExternalWord(D.Target(5),10);
    if (v21<0) or (v21>v22) then D.Trap('range');
    v23 := LongInt(Cardinal(v21) shl (2 and 31));
    v24 := LongInt(Int64(v20) + (v23));
    v25 := D.Words[D.Check(D.Frame^+7)];
    v26 := D.Words[D.Check(Int64(v25)+4)];
    v27 := -(v26);
    D.Words[D.Check(Int64(v24)+2)] := v27;
    begin D.Step(454); goto B454 end;
  B454:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B456, B466, B469, B473, B475, B482, B492, B497, B500, B505, B511;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23: LongInt;
  begin
    case PC of
      456: goto B456;
      466: goto B466;
      469: goto B469;
      473: goto B473;
      475: goto B475;
      482: goto B482;
      492: goto B492;
      497: goto B497;
      500: goto B500;
      505: goto B505;
      511: goto B511;
    else D.Trap('invalid continuation') end;
  B456:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Check(D.Frame^+5);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 466;
    D.Invoke(D.Target(5),18);
    Exit;
  B466:
    v1 := D.Words[D.Global(4)];
    if v1<>0 then begin D.ResultWord(1); begin D.Step(473); goto B473 end end else begin D.Step(469); goto B469 end;
  B469:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <= 16);
    D.ResultWord(v2);
    begin D.Step(473); goto B473 end;
  B473:
    v1 := D.Argument();
    if v1=0 then begin D.Step(500); goto B500 end else begin D.Step(475); goto B475 end;
  B475:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 > 65535);
    if v2=0 then begin D.Step(492); goto B492 end else begin D.Step(482); goto B482 end;
  B482:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+12;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(48);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 492;
    D.Enter(2,D.Frame^);
    Exit;
  B492:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 497;
    D.Enter(4,D.Frame^);
    Exit;
  B497:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+7)] := v2;
    D.ReturnFrame();
    Exit;
  B500:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.SaveValues();
    D.ResultWord(4);
    D.ResultWord(1);
    PC := 505;
    D.Enter(4,D.Frame^);
    Exit;
  B505:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+7)] := v2;
    D.ResultWord(1);
    PC := 511;
    D.Invoke(D.Target(5),5);
    Exit;
  B511:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.ExternalWord(D.Target(5),3);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.ExternalWord(D.Target(5),4);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Check(Int64(v2)+Int64(v3)*3);
    v6 := D.ExternalWord(D.Target(5),9);
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+7)];
    v9 := D.ExternalWord(D.Target(5),10);
    if (v8<0) or (v8>v9) then D.Trap('range');
    v10 := LongInt(Cardinal(v8) shl (2 and 31));
    v11 := LongInt(Int64(v6) + (v10));
    v12 := D.Words[D.Check(Int64(v11)+1)];
    D.Words[D.Check(Int64(v5)+0)] := v12;
    v13 := D.ExternalWord(D.Target(5),3);
    v14 := D.Words[D.Check(D.Frame^+6)];
    v15 := D.ExternalWord(D.Target(5),4);
    if (v14<0) or (v14>v15) then D.Trap('range');
    v16 := D.Check(Int64(v13)+Int64(v14)*3);
    v17 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v16)+1)] := v17;
    v18 := D.ExternalWord(D.Target(5),3);
    v19 := D.Words[D.Check(D.Frame^+6)];
    v20 := D.ExternalWord(D.Target(5),4);
    if (v19<0) or (v19>v20) then D.Trap('range');
    v21 := D.Check(Int64(v18)+Int64(v19)*3);
    v22 := D.Words[D.Check(D.Frame^+4)];
    v23 := D.Words[D.Check(Int64(v22)+0)];
    D.Words[D.Check(Int64(v21)+2)] := v23;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B562, B569, B576, B584, B596, B623, B628, B670, B677, B678, B685, B690, B729, B730, B737, B745, B750, B809, B812, B813, B823;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30: LongInt;
  begin
    case PC of
      562: goto B562;
      569: goto B569;
      576: goto B576;
      584: goto B584;
      596: goto B596;
      623: goto B623;
      628: goto B628;
      670: goto B670;
      677: goto B677;
      678: goto B678;
      685: goto B685;
      690: goto B690;
      729: goto B729;
      730: goto B730;
      737: goto B737;
      745: goto B745;
      750: goto B750;
      809: goto B809;
      812: goto B812;
      813: goto B813;
      823: goto B823;
    else D.Trap('invalid continuation') end;
  B562:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (4));
    D.ResultWord(v3);
    PC := 569;
    D.Enter(6,D.Frame^);
    Exit;
  B569:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 = 2);
    if v4=0 then begin D.Step(678); goto B678 end else begin D.Step(576); goto B576 end;
  B576:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := LongInt(Int64(v3) + (1));
    D.ResultWord(v4);
    PC := 584;
    D.Invoke(D.Target(5),4);
    Exit;
  B584:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    D.Words[D.Check(D.Frame^+7)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := Ord(v4 >= 0);
    if v5=0 then begin D.Step(623); goto B623 end else begin D.Step(596); goto B596 end;
  B596:
    v1 := D.ExternalWord(D.Target(5),6);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := D.ExternalWord(D.Target(5),7);
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+4)];
    v8 := LongInt(Int64(v7) + (7));
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := D.Check(v8);
    if (v9<0) or (v9>D.Words[D.Check(v10+1)]) then D.Trap('dynamic array range');
    v11 := D.Words[v10];
    v12 := D.Bytes[D.ByteIndex(v11,v9)];
    D.Bytes[D.ByteIndex(v1,v4)] := Byte(v12);
    v13 := D.Words[D.Check(D.Frame^+7)];
    v14 := LongInt(Int64(v13) + (1));
    D.Words[D.Check(D.Frame^+7)] := v14;
    v15 := D.Words[D.Check(D.Frame^+8)];
    v16 := Ord(v14 > v15);
    if v16=0 then begin D.Step(596); goto B596 end else begin D.Step(623); goto B623 end;
  B623:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.SaveValues();
    PC := 628;
    D.Invoke(D.Target(5),1);
    Exit;
  B628:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+7)] := v2;
    v4 := D.ExternalWord(D.Target(5),9);
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := D.ExternalWord(D.Target(5),10);
    if (v6<0) or (v6>v7) then D.Trap('range');
    v8 := LongInt(Cardinal(v6) shl (2 and 31));
    v9 := LongInt(Int64(v4) + (v8));
    D.Words[D.Check(Int64(v9)+0)] := 6;
    v10 := D.ExternalWord(D.Target(5),9);
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := D.Words[D.Check(Int64(v11)+7)];
    v13 := D.ExternalWord(D.Target(5),10);
    if (v12<0) or (v12>v13) then D.Trap('range');
    v14 := LongInt(Cardinal(v12) shl (2 and 31));
    v15 := LongInt(Int64(v10) + (v14));
    v16 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v15)+2)] := v16;
    v17 := D.Words[D.Check(D.Frame^+4)];
    v18 := D.Words[D.Check(Int64(v17)+4)];
    v19 := LongInt(Int64(v18) + (7));
    v20 := LongInt(Int64(v19) + (1));
    D.ResultWord(v19);
    D.ResultWord(v20);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 670;
    D.Invoke(D.Target(2),10);
    Exit;
  B670:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (4));
    D.ResultWord(v2);
    D.ResultWord(9);
    PC := 677;
    D.Invoke(D.Target(2),9);
    Exit;
  B677:
    D.ReturnFrame();
    Exit;
  B678:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 = 1);
    if v4=0 then begin D.Step(730); goto B730 end else begin D.Step(685); goto B685 end;
  B685:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.SaveValues();
    PC := 690;
    D.Invoke(D.Target(5),1);
    Exit;
  B690:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+7)] := v2;
    v4 := D.ExternalWord(D.Target(5),9);
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := D.ExternalWord(D.Target(5),10);
    if (v6<0) or (v6>v7) then D.Trap('range');
    v8 := LongInt(Cardinal(v6) shl (2 and 31));
    v9 := LongInt(Int64(v4) + (v8));
    D.Words[D.Check(Int64(v9)+0)] := 3;
    v10 := D.ExternalWord(D.Target(5),9);
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := D.Words[D.Check(Int64(v11)+7)];
    v13 := D.ExternalWord(D.Target(5),10);
    if (v12<0) or (v12>v13) then D.Trap('range');
    v14 := LongInt(Cardinal(v12) shl (2 and 31));
    v15 := LongInt(Int64(v10) + (v14));
    v16 := D.Words[D.Check(D.Frame^+4)];
    v17 := D.Words[D.Check(Int64(v16)+4)];
    v18 := D.Words[D.Check(Int64(v17)+7)];
    D.Words[D.Check(Int64(v15)+1)] := v18;
    v19 := D.Words[D.Check(D.Frame^+4)];
    v20 := LongInt(Int64(v19) + (4));
    D.ResultWord(v20);
    D.ResultWord(9);
    PC := 729;
    D.Invoke(D.Target(2),9);
    Exit;
  B729:
    D.ReturnFrame();
    Exit;
  B730:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 = 3);
    if v4=0 then begin D.Step(813); goto B813 end else begin D.Step(737); goto B737 end;
  B737:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := Ord(v4 = 4);
    if v5=0 then begin D.Step(813); goto B813 end else begin D.Step(745); goto B745 end;
  B745:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.SaveValues();
    PC := 750;
    D.Invoke(D.Target(5),1);
    Exit;
  B750:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+7)] := v2;
    v4 := D.ExternalWord(D.Target(5),9);
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := D.ExternalWord(D.Target(5),10);
    if (v6<0) or (v6>v7) then D.Trap('range');
    v8 := LongInt(Cardinal(v6) shl (2 and 31));
    v9 := LongInt(Int64(v4) + (v8));
    D.Words[D.Check(Int64(v9)+0)] := 5;
    v10 := D.ExternalWord(D.Target(5),9);
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := D.Words[D.Check(Int64(v11)+7)];
    v13 := D.ExternalWord(D.Target(5),10);
    if (v12<0) or (v12>v13) then D.Trap('range');
    v14 := LongInt(Cardinal(v12) shl (2 and 31));
    v15 := LongInt(Int64(v10) + (v14));
    v16 := D.ExternalWord(D.Target(5),11);
    v17 := D.Words[D.Check(D.Frame^+4)];
    v18 := D.Words[D.Check(Int64(v17)+4)];
    v19 := D.Words[D.Check(Int64(v18)+6)];
    v20 := D.Words[D.Check(Int64(v19)+7)];
    v21 := D.ExternalWord(D.Target(5),12);
    if (v20<0) or (v20>v21) then D.Trap('range');
    v22 := D.Check(Int64(v16)+Int64(v20)*7);
    v23 := D.Words[D.Check(Int64(v22)+1)];
    D.Words[D.Check(Int64(v15)+2)] := v23;
    v24 := D.ExternalWord(D.Target(5),11);
    v25 := D.Words[D.Check(D.Frame^+4)];
    v26 := D.Words[D.Check(Int64(v25)+7)];
    v27 := D.ExternalWord(D.Target(5),12);
    if (v26<0) or (v26>v27) then D.Trap('range');
    v28 := D.Check(Int64(v24)+Int64(v26)*7);
    v29 := D.Words[D.Check(Int64(v28)+1)];
    v30 := Ord(v29 < 0);
    if v30=0 then begin D.Step(823); goto B823 end else begin D.Step(809); goto B809 end;
  B809:
    D.Trap('TRAP 72');
    Exit;
  B812:
    D.ReturnFrame();
    Exit;
  B813:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+25;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(16);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 823;
    D.Enter(2,D.Frame^);
    Exit;
  B823:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B824, B830;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30: LongInt;
  begin
    case PC of
      824: goto B824;
      830: goto B830;
    else D.Trap('invalid continuation') end;
  B824:
    D.SaveValues();
    D.Reserve(1);
    PC := 830;
    D.Invoke(D.Target(5),6);
    Exit;
  B830:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.ExternalWord(D.Target(5),19);
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.ExternalWord(D.Target(5),20);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Check(Int64(v2)+Int64(v3)*10);
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v5)+8)] := v6;
    v7 := D.ExternalWord(D.Target(5),19);
    v8 := D.Words[D.Check(D.Frame^+9)];
    v9 := D.ExternalWord(D.Target(5),20);
    if (v8<0) or (v8>v9) then D.Trap('range');
    v10 := D.Check(Int64(v7)+Int64(v8)*10);
    v11 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v10)+9)] := v11;
    v12 := D.ExternalWord(D.Target(5),19);
    v13 := D.Words[D.Check(D.Frame^+9)];
    v14 := D.ExternalWord(D.Target(5),20);
    if (v13<0) or (v13>v14) then D.Trap('range');
    v15 := D.Check(Int64(v12)+Int64(v13)*10);
    D.Words[D.Check(Int64(v15)+0)] := 3;
    v16 := D.ExternalWord(D.Target(5),19);
    v17 := D.Words[D.Check(D.Frame^+9)];
    v18 := D.ExternalWord(D.Target(5),20);
    if (v17<0) or (v17>v18) then D.Trap('range');
    v19 := D.Check(Int64(v16)+Int64(v17)*10);
    v20 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v19)+1)] := v20;
    v21 := D.ExternalWord(D.Target(5),19);
    v22 := D.Words[D.Check(D.Frame^+9)];
    v23 := D.ExternalWord(D.Target(5),20);
    if (v22<0) or (v22>v23) then D.Trap('range');
    v24 := D.Check(Int64(v21)+Int64(v22)*10);
    D.Words[D.Check(Int64(v24)+4)] := 3;
    v25 := D.ExternalWord(D.Target(5),19);
    v26 := D.Words[D.Check(D.Frame^+9)];
    v27 := D.ExternalWord(D.Target(5),20);
    if (v26<0) or (v26>v27) then D.Trap('range');
    v28 := D.Check(Int64(v25)+Int64(v26)*10);
    v29 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v28)+5)] := v29;
    v30 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v30);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B905, B915, B921, B928, B934, B941, B947, B954, B961, B968, B979, B981;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      905: goto B905;
      915: goto B915;
      921: goto B921;
      928: goto B928;
      934: goto B934;
      941: goto B941;
      947: goto B947;
      954: goto B954;
      961: goto B961;
      968: goto B968;
      979: goto B979;
      981: goto B981;
    else D.Trap('invalid continuation') end;
  B905:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := Ord(v4 = 11);
    if v5=0 then begin D.Step(921); goto B921 end else begin D.Step(915); goto B915 end;
  B915:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    D.Words[D.Check(Int64(v1)+7)] := v3;
    D.ReturnFrame();
    Exit;
  B921:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 = 12);
    if v4=0 then begin D.Step(934); goto B934 end else begin D.Step(928); goto B928 end;
  B928:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    D.Words[D.Check(Int64(v1)+7)] := v3;
    D.ReturnFrame();
    Exit;
  B934:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 = 8);
    if v4=0 then begin D.Step(947); goto B947 end else begin D.Step(941); goto B941 end;
  B941:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    D.Words[D.Check(Int64(v1)+7)] := v3;
    D.ReturnFrame();
    Exit;
  B947:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Check(D.Frame^+5);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 954;
    D.Invoke(D.Target(5),16);
    Exit;
  B954:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Check(D.Frame^+6);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 961;
    D.Invoke(D.Target(5),17);
    Exit;
  B961:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Check(D.Frame^+7);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 968;
    D.Invoke(D.Target(5),18);
    Exit;
  B968:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    D.ResultWord(v6);
    PC := 979;
    D.Invoke(D.Target(5),14);
    Exit;
  B979:
    v1 := D.Argument();
    D.RestoreValues(v1);
    PC := 981;
    D.Enter(8,D.Frame^);
    Exit;
  B981:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+7)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B984, B998, B1001, B1008, B1013, B1016, B1022, B1025, B1027, B1040, B1052, B1057;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19: LongInt;
  begin
    case PC of
      984: goto B984;
      998: goto B998;
      1001: goto B1001;
      1008: goto B1008;
      1013: goto B1013;
      1016: goto B1016;
      1022: goto B1022;
      1025: goto B1025;
      1027: goto B1027;
      1040: goto B1040;
      1052: goto B1052;
      1057: goto B1057;
    else D.Trap('invalid continuation') end;
  B984:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+30;
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := Ord(v5 <> 6);
    if v6=0 then begin D.Step(1001); goto B1001 end else begin D.Step(998); goto B998 end;
  B998:
    D.Trap('TRAP 72');
    Exit;
  B1001:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Check(D.Frame^+6);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1008;
    D.Invoke(D.Target(5),18);
    Exit;
  B1008:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(1016); goto B1016 end else begin D.Step(1013); goto B1013 end;
  B1013:
    D.Trap('TRAP 72');
    Exit;
  B1016:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord((v1>=0) and (v1<=2));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(1040); goto B1040 end else begin D.Step(1022); goto B1022 end;
  B1022:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1025:
    begin D.Step(1052); goto B1052 end;
  B1027:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(2) - (v4));
    v6 := v5 and (1);
    v7 := LongInt(Int64(v2) + (v6));
    D.Words[D.Check(Int64(v1)+0)] := v7;
    begin D.Step(1052); goto B1052 end;
  B1040:
    v1 := D.Argument();
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := LongInt(Int64(4) - (v5));
    v7 := v6 and (3);
    v8 := LongInt(Int64(v3) + (v7));
    D.Words[D.Check(Int64(v2)+0)] := v8;
    begin D.Step(1052); goto B1052 end;
  B1052:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.SaveValues();
    PC := 1057;
    D.Invoke(D.Target(5),1);
    Exit;
  B1057:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+7)] := v2;
    v4 := D.ExternalWord(D.Target(5),9);
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := D.ExternalWord(D.Target(5),10);
    if (v6<0) or (v6>v7) then D.Trap('range');
    v8 := LongInt(Cardinal(v6) shl (2 and 31));
    v9 := LongInt(Int64(v4) + (v8));
    D.Words[D.Check(Int64(v9)+0)] := 4;
    v10 := D.ExternalWord(D.Target(5),9);
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Words[D.Check(Int64(v11)+7)];
    v13 := D.ExternalWord(D.Target(5),10);
    if (v12<0) or (v12>v13) then D.Trap('range');
    v14 := LongInt(Cardinal(v12) shl (2 and 31));
    v15 := LongInt(Int64(v10) + (v14));
    v16 := D.Words[D.Check(D.Frame^+4)];
    v17 := D.Words[D.Check(Int64(v16)+0)];
    D.Words[D.Check(Int64(v15)+2)] := v17;
    v18 := D.Words[D.Check(D.Frame^+4)];
    v19 := D.Words[D.Check(D.Frame^+6)];
    Inc(D.Words[D.Check(v18)],v19);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B1092, B1096, B1101, B1107, B1112, B1114, B1121, B1126, B1128, B1138, B1143;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1092: goto B1092;
      1096: goto B1096;
      1101: goto B1101;
      1107: goto B1107;
      1112: goto B1112;
      1114: goto B1114;
      1121: goto B1121;
      1126: goto B1126;
      1128: goto B1128;
      1138: goto B1138;
      1143: goto B1143;
    else D.Trap('invalid continuation') end;
  B1092:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(1096); goto B1096 end;
  B1096:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1143); goto B1143 end else begin D.Step(1101); goto B1101 end;
  B1101:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 6);
    if v3=0 then begin D.Step(1114); goto B1114 end else begin D.Step(1107); goto B1107 end;
  B1107:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1112;
    D.Enter(11,v3);
    Exit;
  B1112:
    begin D.Step(1138); goto B1138 end;
  B1114:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 77);
    if v3=0 then begin D.Step(1128); goto B1128 end else begin D.Step(1121); goto B1121 end;
  B1121:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1126;
    D.Enter(12,v3);
    Exit;
  B1126:
    begin D.Step(1138); goto B1138 end;
  B1128:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 1138;
    D.Enter(2,D.Frame^);
    Exit;
  B1138:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(1096); goto B1096 end;
  B1143:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B1144, B1158, B1164, B1173, B1178, B1185, B1191, B1193, B1203, B1209, B1212, B1220, B1226, B1232, B1235;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1144: goto B1144;
      1158: goto B1158;
      1164: goto B1164;
      1173: goto B1173;
      1178: goto B1178;
      1185: goto B1185;
      1191: goto B1191;
      1193: goto B1193;
      1203: goto B1203;
      1209: goto B1209;
      1212: goto B1212;
      1220: goto B1220;
      1226: goto B1226;
      1232: goto B1232;
      1235: goto B1235;
    else D.Trap('invalid continuation') end;
  B1144:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := Ord(v4 <> 2147483520);
    if v5=0 then begin D.Step(1164); goto B1164 end else begin D.Step(1158); goto B1158 end;
  B1158:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1164;
    D.Enter(11,v4);
    Exit;
  B1164:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    D.Words[D.Check(D.Frame^+7)] := v6;
    begin D.Step(1173); goto B1173 end;
  B1173:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1220); goto B1220 end else begin D.Step(1178); goto B1178 end;
  B1178:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 75);
    if v3=0 then begin D.Step(1193); goto B1193 end else begin D.Step(1185); goto B1185 end;
  B1185:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1191;
    D.Enter(13,v4);
    Exit;
  B1191:
    begin D.Step(1203); goto B1203 end;
  B1193:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 1203;
    D.Enter(2,D.Frame^);
    Exit;
  B1203:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1212); goto B1212 end else begin D.Step(1209); goto B1209 end;
  B1209:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(1212); goto B1212 end;
  B1212:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    D.Words[D.Check(D.Frame^+8)] := v4;
    begin D.Step(1173); goto B1173 end;
  B1220:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1226;
    D.Enter(13,v4);
    Exit;
  B1226:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 < v3);
    if v4=0 then begin D.Step(1235); goto B1235 end else begin D.Step(1232); goto B1232 end;
  B1232:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    begin D.Step(1235); goto B1235 end;
  B1235:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B1236, B1246;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1236: goto B1236;
      1246: goto B1246;
    else D.Trap('invalid continuation') end;
  B1236:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Check(D.Frame^+5);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1246;
    D.Enter(13,D.Frame^);
    Exit;
  B1246:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+7)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B1250, B1264, B1269, B1275, B1280, B1285, B1287, B1293, B1298, B1305, B1311, B1318, B1325, B1332, B1337, B1341, B1343, B1377, B1380, B1414, B1421, B1426, B1431, B1465, B1499, B1531, B1553;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      1250: goto B1250;
      1264: goto B1264;
      1269: goto B1269;
      1275: goto B1275;
      1280: goto B1280;
      1285: goto B1285;
      1287: goto B1287;
      1293: goto B1293;
      1298: goto B1298;
      1305: goto B1305;
      1311: goto B1311;
      1318: goto B1318;
      1325: goto B1325;
      1332: goto B1332;
      1337: goto B1337;
      1341: goto B1341;
      1343: goto B1343;
      1377: goto B1377;
      1380: goto B1380;
      1414: goto B1414;
      1421: goto B1421;
      1426: goto B1426;
      1431: goto B1431;
      1465: goto B1465;
      1499: goto B1499;
      1531: goto B1531;
      1553: goto B1553;
    else D.Trap('invalid continuation') end;
  B1250:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    begin D.Step(1264); goto B1264 end;
  B1264:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1285); goto B1285 end else begin D.Step(1269); goto B1269 end;
  B1269:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 6);
    if v3=0 then begin D.Step(1280); goto B1280 end else begin D.Step(1275); goto B1275 end;
  B1275:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    begin D.Step(1280); goto B1280 end;
  B1280:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(1264); goto B1264 end;
  B1285:
    D.Words[D.Check(D.Frame^+8)] := 0;
    begin D.Step(1287); goto B1287 end;
  B1287:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1553); goto B1553 end else begin D.Step(1293); goto B1293 end;
  B1293:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.SaveValues();
    PC := 1298;
    D.Invoke(D.Target(5),1);
    Exit;
  B1298:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+7)] := v2;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    D.Words[D.Check(D.Frame^+7)] := v5;
    D.Words[D.Check(D.Frame^+10)] := 0;
    begin D.Step(1305); goto B1305 end;
  B1305:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 2147483520);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1337); goto B1337 end else begin D.Step(1311); goto B1311 end;
  B1311:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 28);
    if v3=0 then begin D.Step(1325); goto B1325 end else begin D.Step(1318); goto B1318 end;
  B1318:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    D.Words[D.Check(D.Frame^+10)] := 1;
    begin D.Step(1305); goto B1305 end;
  B1325:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 27);
    if v3=0 then begin D.Step(1337); goto B1337 end else begin D.Step(1332); goto B1332 end;
  B1332:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(1305); goto B1305 end;
  B1337:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 1341;
    D.Invoke(D.Target(5),11);
    Exit;
  B1341:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1377); goto B1377 end else begin D.Step(1343); goto B1343 end;
  B1343:
    v1 := D.ExternalWord(D.Target(5),9);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(5),10);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (2 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    D.Words[D.Check(Int64(v6)+0)] := 14;
    v7 := D.ExternalWord(D.Target(5),9);
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(Int64(v8)+7)];
    v10 := D.ExternalWord(D.Target(5),10);
    if (v9<0) or (v9>v10) then D.Trap('range');
    v11 := LongInt(Cardinal(v9) shl (2 and 31));
    v12 := LongInt(Int64(v7) + (v11));
    v13 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v12)+2)] := v13;
    v14 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v14)],8);
    begin D.Step(1531); goto B1531 end;
  B1377:
    v1 := D.Words[D.Check(D.Frame^+10)];
    if v1=0 then begin D.Step(1414); goto B1414 end else begin D.Step(1380); goto B1380 end;
  B1380:
    v1 := D.ExternalWord(D.Target(5),9);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(5),10);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (2 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    D.Words[D.Check(Int64(v6)+0)] := 15;
    v7 := D.ExternalWord(D.Target(5),9);
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(Int64(v8)+7)];
    v10 := D.ExternalWord(D.Target(5),10);
    if (v9<0) or (v9>v10) then D.Trap('range');
    v11 := LongInt(Cardinal(v9) shl (2 and 31));
    v12 := LongInt(Int64(v7) + (v11));
    v13 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v12)+1)] := v13;
    v14 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v14)],4);
    begin D.Step(1531); goto B1531 end;
  B1414:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Check(D.Frame^+9);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1421;
    D.Invoke(D.Target(5),18);
    Exit;
  B1421:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 <= 4);
    if v2=0 then begin D.Step(1499); goto B1499 end else begin D.Step(1426); goto B1426 end;
  B1426:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 <= 2);
    if v2=0 then begin D.Step(1465); goto B1465 end else begin D.Step(1431); goto B1431 end;
  B1431:
    v1 := D.ExternalWord(D.Target(5),9);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(5),10);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (2 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    D.Words[D.Check(Int64(v6)+0)] := 12;
    v7 := D.ExternalWord(D.Target(5),9);
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(Int64(v8)+7)];
    v10 := D.ExternalWord(D.Target(5),10);
    if (v9<0) or (v9>v10) then D.Trap('range');
    v11 := LongInt(Cardinal(v9) shl (2 and 31));
    v12 := LongInt(Int64(v7) + (v11));
    v13 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v12)+2)] := v13;
    v14 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v14)],2);
    begin D.Step(1531); goto B1531 end;
  B1465:
    v1 := D.ExternalWord(D.Target(5),9);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(5),10);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (2 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    D.Words[D.Check(Int64(v6)+0)] := 13;
    v7 := D.ExternalWord(D.Target(5),9);
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(Int64(v8)+7)];
    v10 := D.ExternalWord(D.Target(5),10);
    if (v9<0) or (v9>v10) then D.Trap('range');
    v11 := LongInt(Cardinal(v9) shl (2 and 31));
    v12 := LongInt(Int64(v7) + (v11));
    v13 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v12)+2)] := v13;
    v14 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v14)],4);
    begin D.Step(1531); goto B1531 end;
  B1499:
    v1 := D.ExternalWord(D.Target(5),9);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(5),10);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (2 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    D.Words[D.Check(Int64(v6)+0)] := 15;
    v7 := D.ExternalWord(D.Target(5),9);
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(Int64(v8)+7)];
    v10 := D.ExternalWord(D.Target(5),10);
    if (v9<0) or (v9>v10) then D.Trap('range');
    v11 := LongInt(Cardinal(v9) shl (2 and 31));
    v12 := LongInt(Int64(v7) + (v11));
    v13 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v12)+1)] := v13;
    v14 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v14)],4);
    begin D.Step(1531); goto B1531 end;
  B1531:
    v1 := D.ExternalWord(D.Target(5),9);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(5),10);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (2 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    v7 := D.Words[D.Global(4)];
    v8 := LongInt(Int64(v7) + (1));
    D.Words[D.Check(Int64(v6)+3)] := v8;
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(Int64(v9)+6)];
    D.Words[D.Check(D.Frame^+5)] := v10;
    begin D.Step(1287); goto B1287 end;
  B1553:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B1554, B1566;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23: LongInt;
  begin
    case PC of
      1554: goto B1554;
      1566: goto B1566;
    else D.Trap('invalid continuation') end;
  B1554:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Global(3)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    D.Words[D.Check(Int64(v2)+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v5);
    D.SaveValues();
    PC := 1566;
    D.Invoke(D.Target(5),2);
    Exit;
  B1566:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+7)] := v2;
    v4 := D.ExternalWord(D.Target(5),11);
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := D.ExternalWord(D.Target(5),12);
    if (v6<0) or (v6>v7) then D.Trap('range');
    v8 := D.Check(Int64(v4)+Int64(v6)*7);
    D.Words[D.Check(D.Frame^+5)] := v8;
    D.Words[D.Check(Int64(v8)+0)] := 0;
    v9 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v9)+4)] := 0;
    v10 := D.ExternalWord(D.Target(5),2);
    D.Words[D.Check(D.Frame^+6)] := v10;
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Words[D.Check(D.Frame^+6)];
    v13 := D.Words[D.Check(Int64(v12)+0)];
    D.Words[D.Check(Int64(v11)+3)] := v13;
    v14 := D.Words[D.Check(D.Frame^+6)];
    Inc(D.Words[D.Check(v14)],1);
    v15 := D.Words[D.Check(D.Frame^+5)];
    v16 := D.Words[D.Global(4)];
    v17 := LongInt(Int64(v16) + (1));
    D.Words[D.Check(Int64(v15)+2)] := v17;
    v18 := D.ExternalWord(D.Target(5),13);
    v19 := D.Words[D.Check(D.Frame^+4)];
    v20 := D.Words[D.Check(Int64(v19)+7)];
    v21 := D.ExternalWord(D.Target(5),14);
    if (v20<0) or (v20>v21) then D.Trap('range');
    v22 := D.Words[D.Check(D.Frame^+4)];
    v23 := D.Words[D.Check(Int64(v22)+0)];
    D.Words[D.Check(Int64(v18)+(v20))] := v23;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B1614, B1622, B1632;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1614: goto B1614;
      1622: goto B1622;
      1632: goto B1632;
    else D.Trap('invalid continuation') end;
  B1614:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := Ord(v4 <> 2);
    if v5=0 then begin D.Step(1632); goto B1632 end else begin D.Step(1622); goto B1622 end;
  B1622:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 1632;
    D.Enter(2,D.Frame^);
    Exit;
  B1632:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+4)] := v3;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B1637, B1646, B1653, B1660, B1666, B1673, B1678, B1684, B1691, B1699, B1706, B1713, B1718, B1725, B1732;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1637: goto B1637;
      1646: goto B1646;
      1653: goto B1653;
      1660: goto B1660;
      1666: goto B1666;
      1673: goto B1673;
      1678: goto B1678;
      1684: goto B1684;
      1691: goto B1691;
      1699: goto B1699;
      1706: goto B1706;
      1713: goto B1713;
      1718: goto B1718;
      1725: goto B1725;
      1732: goto B1732;
    else D.Trap('invalid continuation') end;
  B1637:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v3 > v4);
    if v5=0 then begin D.Step(1653); goto B1653 end else begin D.Step(1646); goto B1646 end;
  B1646:
    v1 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v1)+6)] := 1;
    v2 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v2)+5)] := 1;
    D.ReturnFrame();
    Exit;
  B1653:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := -(128);
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(1673); goto B1673 end else begin D.Step(1660); goto B1660 end;
  B1660:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 127);
    if v2=0 then begin D.Step(1673); goto B1673 end else begin D.Step(1666); goto B1666 end;
  B1666:
    v1 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v1)+6)] := 1;
    v2 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v2)+5)] := 1;
    D.ReturnFrame();
    Exit;
  B1673:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(1691); goto B1691 end else begin D.Step(1678); goto B1678 end;
  B1678:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 255);
    if v2=0 then begin D.Step(1691); goto B1691 end else begin D.Step(1684); goto B1684 end;
  B1684:
    v1 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v1)+6)] := 1;
    v2 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v2)+5)] := 0;
    D.ReturnFrame();
    Exit;
  B1691:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := -(32768);
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(1713); goto B1713 end else begin D.Step(1699); goto B1699 end;
  B1699:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 32767);
    if v2=0 then begin D.Step(1713); goto B1713 end else begin D.Step(1706); goto B1706 end;
  B1706:
    v1 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v1)+6)] := 2;
    v2 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v2)+5)] := 1;
    D.ReturnFrame();
    Exit;
  B1713:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(1732); goto B1732 end else begin D.Step(1718); goto B1718 end;
  B1718:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 65535);
    if v2=0 then begin D.Step(1732); goto B1732 end else begin D.Step(1725); goto B1725 end;
  B1725:
    v1 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v1)+6)] := 2;
    v2 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v2)+5)] := 0;
    D.ReturnFrame();
    Exit;
  B1732:
    v1 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v1)+6)] := 4;
    v2 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v2)+5)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B1739, B1746, B1750, B1753, B1756, B1771, B1778, B1784, B1788, B1790, B1795, B1803, B1810;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      1739: goto B1739;
      1746: goto B1746;
      1750: goto B1750;
      1753: goto B1753;
      1756: goto B1756;
      1771: goto B1771;
      1778: goto B1778;
      1784: goto B1784;
      1788: goto B1788;
      1790: goto B1790;
      1795: goto B1795;
      1803: goto B1803;
      1810: goto B1810;
    else D.Trap('invalid continuation') end;
  B1739:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (5));
    D.ResultWord(v3);
    PC := 1746;
    D.Enter(6,D.Frame^);
    Exit;
  B1746:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (6));
    D.ResultWord(v2);
    PC := 1750;
    D.Enter(6,D.Frame^);
    Exit;
  B1750:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    PC := 1753;
    D.Enter(3,D.Frame^);
    Exit;
  B1753:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.ResultWord(v2);
    PC := 1756;
    D.Enter(3,D.Frame^);
    Exit;
  B1756:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    D.Words[D.Check(D.Frame^+8)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := LongInt(Int64(v7) + (5));
    D.ResultWord(v8);
    D.ResultWord(9);
    PC := 1771;
    D.Invoke(D.Target(2),9);
    Exit;
  B1771:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (6));
    D.ResultWord(v2);
    D.ResultWord(9);
    PC := 1778;
    D.Invoke(D.Target(2),9);
    Exit;
  B1778:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 11);
    if v3=0 then begin D.Step(1790); goto B1790 end else begin D.Step(1784); goto B1784 end;
  B1784:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1788;
    D.Enter(18,D.Frame^);
    Exit;
  B1788:
    begin D.Step(1803); goto B1803 end;
  B1790:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 1795;
    D.Invoke(D.Target(5),14);
    Exit;
  B1795:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Check(D.Frame^+6);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1803;
    D.Invoke(D.Target(5),18);
    Exit;
  B1803:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1810;
    D.Enter(8,D.Frame^);
    Exit;
  B1810:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+7)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B1813, B1821, B1824, B1829, B1872;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23: LongInt;
  begin
    case PC of
      1813: goto B1813;
      1821: goto B1821;
      1824: goto B1824;
      1829: goto B1829;
      1872: goto B1872;
    else D.Trap('invalid continuation') end;
  B1813:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v3) + (4));
    D.ResultWord(v4);
    PC := 1821;
    D.Enter(6,D.Frame^);
    Exit;
  B1821:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 1824;
    D.Enter(3,D.Frame^);
    Exit;
  B1824:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.SaveValues();
    PC := 1829;
    D.Invoke(D.Target(5),1);
    Exit;
  B1829:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+7)] := v2;
    v4 := D.ExternalWord(D.Target(5),9);
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := D.ExternalWord(D.Target(5),10);
    if (v6<0) or (v6>v7) then D.Trap('range');
    v8 := LongInt(Cardinal(v6) shl (2 and 31));
    v9 := LongInt(Int64(v4) + (v8));
    D.Words[D.Check(Int64(v9)+0)] := 3;
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Words[D.Check(Int64(v11)+4)];
    v13 := D.Words[D.Check(Int64(v12)+7)];
    D.Words[D.Check(Int64(v10)+0)] := v13;
    v14 := D.ExternalWord(D.Target(5),9);
    v15 := D.Words[D.Check(D.Frame^+5)];
    v16 := D.Words[D.Check(Int64(v15)+7)];
    v17 := D.ExternalWord(D.Target(5),10);
    if (v16<0) or (v16>v17) then D.Trap('range');
    v18 := LongInt(Cardinal(v16) shl (2 and 31));
    v19 := LongInt(Int64(v14) + (v18));
    v20 := D.Words[D.Check(D.Frame^+4)];
    v21 := D.Words[D.Check(Int64(v20)+0)];
    D.Words[D.Check(Int64(v19)+1)] := v21;
    v22 := D.Words[D.Check(D.Frame^+5)];
    v23 := LongInt(Int64(v22) + (4));
    D.ResultWord(v23);
    D.ResultWord(9);
    PC := 1872;
    D.Invoke(D.Target(2),9);
    Exit;
  B1872:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B1873, B1890, B1895, B1901, B1905, B1907, B1917, B1922, B1927, B1929, B1934, B1936, B1941, B1946, B1955, B1962, B1968, B1972, B1980, B1987, B1991, B1993, B2000;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1873: goto B1873;
      1890: goto B1890;
      1895: goto B1895;
      1901: goto B1901;
      1905: goto B1905;
      1907: goto B1907;
      1917: goto B1917;
      1922: goto B1922;
      1927: goto B1927;
      1929: goto B1929;
      1934: goto B1934;
      1936: goto B1936;
      1941: goto B1941;
      1946: goto B1946;
      1955: goto B1955;
      1962: goto B1962;
      1968: goto B1968;
      1972: goto B1972;
      1980: goto B1980;
      1987: goto B1987;
      1991: goto B1991;
      1993: goto B1993;
      2000: goto B2000;
    else D.Trap('invalid continuation') end;
  B1873:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := LongInt(RorDWord(Cardinal(1),1 and 31));
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := -(2);
    v6 := LongInt(RorDWord(Cardinal(v5),1 and 31));
    D.Words[D.Check(D.Frame^+5)] := v6;
    begin D.Step(1890); goto B1890 end;
  B1890:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1941); goto B1941 end else begin D.Step(1895); goto B1895 end;
  B1895:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 <> 7);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(1905); goto B1905 end end else begin D.Step(1901); goto B1901 end;
  B1901:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(1905); goto B1905 end;
  B1905:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1917); goto B1917 end else begin D.Step(1907); goto B1907 end;
  B1907:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 1917;
    D.Enter(2,D.Frame^);
    Exit;
  B1917:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1922;
    D.Enter(20,D.Frame^);
    Exit;
  B1922:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(1929); goto B1929 end else begin D.Step(1927); goto B1927 end;
  B1927:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    begin D.Step(1929); goto B1929 end;
  B1929:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(1936); goto B1936 end else begin D.Step(1934); goto B1934 end;
  B1934:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin D.Step(1936); goto B1936 end;
  B1936:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    begin D.Step(1890); goto B1890 end;
  B1941:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(1955); goto B1955 end else begin D.Step(1946); goto B1946 end;
  B1946:
    D.Words[D.Check(D.Frame^+8)] := 1;
    v1 := -(1);
    D.Words[D.Check(D.Frame^+6)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 0;
    begin D.Step(1993); goto B1993 end;
  B1955:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := -(128);
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(1972); goto B1972 end else begin D.Step(1962); goto B1962 end;
  B1962:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <= 127);
    if v2=0 then begin D.Step(1972); goto B1972 end else begin D.Step(1968); goto B1968 end;
  B1968:
    D.Words[D.Check(D.Frame^+8)] := 1;
    begin D.Step(1993); goto B1993 end;
  B1972:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := -(32768);
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(1991); goto B1991 end else begin D.Step(1980); goto B1980 end;
  B1980:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <= 32767);
    if v2=0 then begin D.Step(1991); goto B1991 end else begin D.Step(1987); goto B1987 end;
  B1987:
    D.Words[D.Check(D.Frame^+8)] := 2;
    begin D.Step(1993); goto B1993 end;
  B1991:
    D.Words[D.Check(D.Frame^+8)] := 4;
    begin D.Step(1993); goto B1993 end;
  B1993:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(1);
    PC := 2000;
    D.Enter(8,D.Frame^);
    Exit;
  B2000:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+7)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B2003, B2012, B2022, B2023, B2030, B2036, B2043, B2049, B2056, B2062, B2069, B2076, B2081, B2089, B2096;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      2003: goto B2003;
      2012: goto B2012;
      2022: goto B2022;
      2023: goto B2023;
      2030: goto B2030;
      2036: goto B2036;
      2043: goto B2043;
      2049: goto B2049;
      2056: goto B2056;
      2062: goto B2062;
      2069: goto B2069;
      2076: goto B2076;
      2081: goto B2081;
      2089: goto B2089;
      2096: goto B2096;
    else D.Trap('invalid continuation') end;
  B2003:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(2023); goto B2023 end else begin D.Step(2012); goto B2012 end;
  B2012:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 2022;
    D.Enter(2,D.Frame^);
    Exit;
  B2022:
    D.ReturnFrame();
    Exit;
  B2023:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 = 11);
    if v4=0 then begin D.Step(2036); goto B2036 end else begin D.Step(2030); goto B2030 end;
  B2030:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    D.Words[D.Check(Int64(v1)+7)] := v3;
    D.ReturnFrame();
    Exit;
  B2036:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 = 12);
    if v4=0 then begin D.Step(2049); goto B2049 end else begin D.Step(2043); goto B2043 end;
  B2043:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    D.Words[D.Check(Int64(v1)+7)] := v3;
    D.ReturnFrame();
    Exit;
  B2049:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 = 8);
    if v4=0 then begin D.Step(2062); goto B2062 end else begin D.Step(2056); goto B2056 end;
  B2056:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    D.Words[D.Check(Int64(v1)+7)] := v3;
    D.ReturnFrame();
    Exit;
  B2062:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Check(D.Frame^+5);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2069;
    D.Invoke(D.Target(5),16);
    Exit;
  B2069:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Check(D.Frame^+6);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2076;
    D.Invoke(D.Target(5),17);
    Exit;
  B2076:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    PC := 2081;
    D.Invoke(D.Target(5),14);
    Exit;
  B2081:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Check(D.Frame^+8);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2089;
    D.Invoke(D.Target(5),18);
    Exit;
  B2089:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2096;
    D.Enter(8,D.Frame^);
    Exit;
  B2096:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+7)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine22;
  label B2099, B2106, B2112, B2117, B2124, B2131, B2134;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      2099: goto B2099;
      2106: goto B2106;
      2112: goto B2112;
      2117: goto B2117;
      2124: goto B2124;
      2131: goto B2131;
      2134: goto B2134;
    else D.Trap('invalid continuation') end;
  B2099:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(2117); goto B2117 end else begin D.Step(2106); goto B2106 end;
  B2106:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 <= 3);
    if v3=0 then begin D.Step(2117); goto B2117 end else begin D.Step(2112); goto B2112 end;
  B2112:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    begin D.Step(2134); goto B2134 end;
  B2117:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 >= 29);
    if v3=0 then begin D.Step(2134); goto B2134 end else begin D.Step(2124); goto B2124 end;
  B2124:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 <= 68);
    if v3=0 then begin D.Step(2134); goto B2134 end else begin D.Step(2131); goto B2131 end;
  B2131:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    begin D.Step(2134); goto B2134 end;
  B2134:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine23;
  label B2136, B2140, B2148, B2155, B2162, B2167;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      2136: goto B2136;
      2140: goto B2140;
      2148: goto B2148;
      2155: goto B2155;
      2162: goto B2162;
      2167: goto B2167;
    else D.Trap('invalid continuation') end;
  B2136:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 2140;
    D.Enter(22,D.Frame^);
    Exit;
  B2140:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 22);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(2167); goto B2167 end end else begin D.Step(2148); goto B2148 end;
  B2148:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 17);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(2167); goto B2167 end end else begin D.Step(2155); goto B2155 end;
  B2155:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 23);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(2167); goto B2167 end end else begin D.Step(2162); goto B2162 end;
  B2162:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 19);
    D.ResultWord(v3);
    begin D.Step(2167); goto B2167 end;
  B2167:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine24;
  label B2168, B2175, B2177, B2181, B2182, B2189, B2196;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      2168: goto B2168;
      2175: goto B2175;
      2177: goto B2177;
      2181: goto B2181;
      2182: goto B2182;
      2189: goto B2189;
      2196: goto B2196;
    else D.Trap('invalid continuation') end;
  B2168:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    D.ResultWord(v3);
    PC := 2175;
    D.Enter(23,D.Frame^);
    Exit;
  B2175:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2182); goto B2182 end else begin D.Step(2177); goto B2177 end;
  B2177:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (6));
    D.ResultWord(v2);
    PC := 2181;
    D.Enter(6,D.Frame^);
    Exit;
  B2181:
    D.ReturnFrame();
    Exit;
  B2182:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Check(D.Frame^+5);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2189;
    D.Invoke(D.Target(5),18);
    Exit;
  B2189:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (6));
    D.ResultWord(v2);
    D.ResultWord(9);
    PC := 2196;
    D.Invoke(D.Target(2),9);
    Exit;
  B2196:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := 1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Cardinal(v3) shl (3 and 31));
    D.Words[D.Check(Int64(v2)+7)] := v4;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine25;
  label B2205, B2210, B2212, B2216, B2217, B2225, B2232;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      2205: goto B2205;
      2210: goto B2210;
      2212: goto B2212;
      2216: goto B2216;
      2217: goto B2217;
      2225: goto B2225;
      2232: goto B2232;
    else D.Trap('invalid continuation') end;
  B2205:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    D.ResultWord(v3);
    PC := 2210;
    D.Enter(23,D.Frame^);
    Exit;
  B2210:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2217); goto B2217 end else begin D.Step(2212); goto B2212 end;
  B2212:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (6));
    D.ResultWord(v2);
    PC := 2216;
    D.Enter(6,D.Frame^);
    Exit;
  B2216:
    D.ReturnFrame();
    Exit;
  B2217:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) + (7));
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 2225;
    D.Invoke(D.Target(5),18);
    Exit;
  B2225:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (6));
    D.ResultWord(v2);
    D.ResultWord(9);
    PC := 2232;
    D.Invoke(D.Target(2),9);
    Exit;
  B2232:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine26;
  label B2236, B2249, B2251, B2255, B2256, B2260, B2271, B2274, B2281, B2283, B2290, B2292, B2293, B2303;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      2236: goto B2236;
      2249: goto B2249;
      2251: goto B2251;
      2255: goto B2255;
      2256: goto B2256;
      2260: goto B2260;
      2271: goto B2271;
      2274: goto B2274;
      2281: goto B2281;
      2283: goto B2283;
      2290: goto B2290;
      2292: goto B2292;
      2293: goto B2293;
      2303: goto B2303;
    else D.Trap('invalid continuation') end;
  B2236:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+38;
    D.Words[D.Check(D.Frame^+7)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    D.ResultWord(v4);
    PC := 2249;
    D.Enter(23,D.Frame^);
    Exit;
  B2249:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2256); goto B2256 end else begin D.Step(2251); goto B2251 end;
  B2251:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (6));
    D.ResultWord(v2);
    PC := 2255;
    D.Enter(6,D.Frame^);
    Exit;
  B2255:
    D.ReturnFrame();
    Exit;
  B2256:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.ResultWord(v2);
    PC := 2260;
    D.Enter(22,D.Frame^);
    Exit;
  B2260:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(v2) - (16));
    v4 := Ord((v3>=0) and (v3<=5));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(2292); goto B2292 end else begin D.Step(2271); goto B2271 end;
  B2271:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B2274:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Check(D.Frame^+5);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2281;
    D.Invoke(D.Target(5),17);
    Exit;
  B2281:
    begin D.Step(2303); goto B2303 end;
  B2283:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Check(D.Frame^+5);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2290;
    D.Invoke(D.Target(5),17);
    Exit;
  B2290:
    begin D.Step(2303); goto B2303 end;
  B2292:
    v1 := D.Argument();
    begin D.Step(2293); goto B2293 end;
  B2293:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+33;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(18);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 2303;
    D.Enter(2,D.Frame^);
    Exit;
  B2303:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := 1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+7)] := v3;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine27;
  label B2310, B2323, B2334, B2337, B2344, B2346, B2353, B2355, B2356, B2358;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      2310: goto B2310;
      2323: goto B2323;
      2334: goto B2334;
      2337: goto B2337;
      2344: goto B2344;
      2346: goto B2346;
      2353: goto B2353;
      2355: goto B2355;
      2356: goto B2356;
      2358: goto B2358;
    else D.Trap('invalid continuation') end;
  B2310:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+44;
    D.Words[D.Check(D.Frame^+7)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    D.ResultWord(v4);
    PC := 2323;
    D.Enter(22,D.Frame^);
    Exit;
  B2323:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(v2) - (16));
    v4 := Ord((v3>=0) and (v3<=5));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(2355); goto B2355 end else begin D.Step(2334); goto B2334 end;
  B2334:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B2337:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Check(D.Frame^+5);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2344;
    D.Invoke(D.Target(5),16);
    Exit;
  B2344:
    begin D.Step(2358); goto B2358 end;
  B2346:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Check(D.Frame^+5);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2353;
    D.Invoke(D.Target(5),16);
    Exit;
  B2353:
    begin D.Step(2358); goto B2358 end;
  B2355:
    v1 := D.Argument();
    begin D.Step(2356); goto B2356 end;
  B2356:
    D.Words[D.Check(D.Frame^+5)] := 0;
    begin D.Step(2358); goto B2358 end;
  B2358:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := 1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+7)] := v3;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine28;
  label B2365, B2378, B2380, B2384, B2385, B2389, B2400, B2403, B2410, B2417, B2419, B2426, B2433, B2435, B2436, B2446;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      2365: goto B2365;
      2378: goto B2378;
      2380: goto B2380;
      2384: goto B2384;
      2385: goto B2385;
      2389: goto B2389;
      2400: goto B2400;
      2403: goto B2403;
      2410: goto B2410;
      2417: goto B2417;
      2419: goto B2419;
      2426: goto B2426;
      2433: goto B2433;
      2435: goto B2435;
      2436: goto B2436;
      2446: goto B2446;
    else D.Trap('invalid continuation') end;
  B2365:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+55;
    D.Words[D.Check(D.Frame^+8)] := v2;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    D.ResultWord(v4);
    PC := 2378;
    D.Enter(23,D.Frame^);
    Exit;
  B2378:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2385); goto B2385 end else begin D.Step(2380); goto B2380 end;
  B2380:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (6));
    D.ResultWord(v2);
    PC := 2384;
    D.Enter(6,D.Frame^);
    Exit;
  B2384:
    D.ReturnFrame();
    Exit;
  B2385:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.ResultWord(v2);
    PC := 2389;
    D.Enter(22,D.Frame^);
    Exit;
  B2389:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(v2) - (16));
    v4 := Ord((v3>=0) and (v3<=5));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(2435); goto B2435 end else begin D.Step(2400); goto B2400 end;
  B2400:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B2403:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Check(D.Frame^+5);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2410;
    D.Invoke(D.Target(5),17);
    Exit;
  B2410:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Check(D.Frame^+6);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2417;
    D.Invoke(D.Target(5),16);
    Exit;
  B2417:
    begin D.Step(2446); goto B2446 end;
  B2419:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Check(D.Frame^+5);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2426;
    D.Invoke(D.Target(5),17);
    Exit;
  B2426:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Check(D.Frame^+6);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2433;
    D.Invoke(D.Target(5),16);
    Exit;
  B2433:
    begin D.Step(2446); goto B2446 end;
  B2435:
    v1 := D.Argument();
    begin D.Step(2436); goto B2436 end;
  B2436:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+50;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(18);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 2446;
    D.Enter(2,D.Frame^);
    Exit;
  B2446:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := 1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := LongInt(Int64(v3) - (v4));
    v6 := LongInt(Int64(v5) + (1));
    D.Words[D.Check(Int64(v2)+7)] := v6;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine29;
  label B2457, B2468, B2475, B2476, B2481, B2486, B2489, B2497, B2504, B2506;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      2457: goto B2457;
      2468: goto B2468;
      2475: goto B2475;
      2476: goto B2476;
      2481: goto B2481;
      2486: goto B2486;
      2489: goto B2489;
      2497: goto B2497;
      2504: goto B2504;
      2506: goto B2506;
    else D.Trap('invalid continuation') end;
  B2457:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+61;
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) + (6));
    D.ResultWord(v4);
    PC := 2468;
    D.Enter(6,D.Frame^);
    Exit;
  B2468:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 <> 1);
    if v4=0 then begin D.Step(2476); goto B2476 end else begin D.Step(2475); goto B2475 end;
  B2475:
    D.ReturnFrame();
    Exit;
  B2476:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 2481;
    D.Invoke(D.Target(5),15);
    Exit;
  B2481:
    v1 := D.Argument();
    v2 := Ord((v1>=0) and (v1<=1));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(2504); goto B2504 end else begin D.Step(2486); goto B2486 end;
  B2486:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B2489:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := Abs(v3);
    D.Words[D.Check(Int64(v1)+7)] := v4;
    begin D.Step(2506); goto B2506 end;
  B2497:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    D.Words[D.Check(Int64(v1)+7)] := v3;
    begin D.Step(2506); goto B2506 end;
  B2504:
    v1 := D.Argument();
    D.ReturnFrame();
    Exit;
  B2506:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine30;
  label B2510, B2521, B2528, B2529, B2534, B2539, B2542, B2551, B2560, B2562;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      2510: goto B2510;
      2521: goto B2521;
      2528: goto B2528;
      2529: goto B2529;
      2534: goto B2534;
      2539: goto B2539;
      2542: goto B2542;
      2551: goto B2551;
      2560: goto B2560;
      2562: goto B2562;
    else D.Trap('invalid continuation') end;
  B2510:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+63;
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) + (6));
    D.ResultWord(v4);
    PC := 2521;
    D.Enter(6,D.Frame^);
    Exit;
  B2521:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 <> 1);
    if v4=0 then begin D.Step(2529); goto B2529 end else begin D.Step(2528); goto B2528 end;
  B2528:
    D.ReturnFrame();
    Exit;
  B2529:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 2534;
    D.Invoke(D.Target(5),15);
    Exit;
  B2534:
    v1 := D.Argument();
    v2 := Ord((v1>=0) and (v1<=1));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(2560); goto B2560 end else begin D.Step(2539); goto B2539 end;
  B2539:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B2542:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := v3 and (1);
    D.Words[D.Check(Int64(v1)+7)] := v4;
    begin D.Step(2562); goto B2562 end;
  B2551:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := v3 and (1);
    D.Words[D.Check(Int64(v1)+7)] := v4;
    begin D.Step(2562); goto B2562 end;
  B2560:
    v1 := D.Argument();
    D.ReturnFrame();
    Exit;
  B2562:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine31;
  label B2566, B2577, B2584, B2585, B2590, B2595, B2598, B2608, B2618, B2620;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      2566: goto B2566;
      2577: goto B2577;
      2584: goto B2584;
      2585: goto B2585;
      2590: goto B2590;
      2595: goto B2595;
      2598: goto B2598;
      2608: goto B2608;
      2618: goto B2618;
      2620: goto B2620;
    else D.Trap('invalid continuation') end;
  B2566:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+65;
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) + (6));
    D.ResultWord(v4);
    PC := 2577;
    D.Enter(6,D.Frame^);
    Exit;
  B2577:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 <> 1);
    if v4=0 then begin D.Step(2585); goto B2585 end else begin D.Step(2584); goto B2584 end;
  B2584:
    D.ReturnFrame();
    Exit;
  B2585:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 2590;
    D.Invoke(D.Target(5),15);
    Exit;
  B2590:
    v1 := D.Argument();
    v2 := Ord((v1>=0) and (v1<=1));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(2618); goto B2618 end else begin D.Step(2595); goto B2595 end;
  B2595:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B2598:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := v3 and not (32);
    D.Words[D.Check(Int64(v1)+7)] := v4;
    begin D.Step(2620); goto B2620 end;
  B2608:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := v3 and not (32);
    D.Words[D.Check(Int64(v1)+7)] := v4;
    begin D.Step(2620); goto B2620 end;
  B2618:
    v1 := D.Argument();
    D.ReturnFrame();
    Exit;
  B2620:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine32;
  label B2624, B2643, B2647, B2654, B2655, B2662, B2663, B2669, B2674, B2677, B2687, B2690, B2701, B2712, B2723, B2734, B2745, B2756, B2760, B2762, B2772, B2775, B2786, B2797, B2809, B2821, B2822, B2825, B2827, B2828, B2829;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      2624: goto B2624;
      2643: goto B2643;
      2647: goto B2647;
      2654: goto B2654;
      2655: goto B2655;
      2662: goto B2662;
      2663: goto B2663;
      2669: goto B2669;
      2674: goto B2674;
      2677: goto B2677;
      2687: goto B2687;
      2690: goto B2690;
      2701: goto B2701;
      2712: goto B2712;
      2723: goto B2723;
      2734: goto B2734;
      2745: goto B2745;
      2756: goto B2756;
      2760: goto B2760;
      2762: goto B2762;
      2772: goto B2772;
      2775: goto B2775;
      2786: goto B2786;
      2797: goto B2797;
      2809: goto B2809;
      2821: goto B2821;
      2822: goto B2822;
      2825: goto B2825;
      2827: goto B2827;
      2828: goto B2828;
      2829: goto B2829;
    else D.Trap('invalid continuation') end;
  B2624:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+67;
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+71;
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Pool()+77;
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := LongInt(Int64(v5) + (5));
    D.ResultWord(v6);
    PC := 2643;
    D.Enter(6,D.Frame^);
    Exit;
  B2643:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (6));
    D.ResultWord(v2);
    PC := 2647;
    D.Enter(6,D.Frame^);
    Exit;
  B2647:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 <> 1);
    if v4=0 then begin D.Step(2655); goto B2655 end else begin D.Step(2654); goto B2654 end;
  B2654:
    D.ReturnFrame();
    Exit;
  B2655:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 <> 1);
    if v4=0 then begin D.Step(2663); goto B2663 end else begin D.Step(2662); goto B2662 end;
  B2662:
    D.ReturnFrame();
    Exit;
  B2663:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.ResultWord(v3);
    PC := 2669;
    D.Invoke(D.Target(5),15);
    Exit;
  B2669:
    v1 := D.Argument();
    v2 := Ord((v1>=0) and (v1<=3));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(2827); goto B2827 end else begin D.Step(2674); goto B2674 end;
  B2674:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B2677:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(v2) - (45));
    v4 := Ord((v3>=0) and (v3<=5));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(2756); goto B2756 end else begin D.Step(2687); goto B2687 end;
  B2687:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B2690:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := Ord(v3 = v6);
    D.Words[D.Check(Int64(v1)+7)] := v7;
    begin D.Step(2829); goto B2829 end;
  B2701:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := Ord(v3 <> v6);
    D.Words[D.Check(Int64(v1)+7)] := v7;
    begin D.Step(2829); goto B2829 end;
  B2712:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := Ord(v3 < v6);
    D.Words[D.Check(Int64(v1)+7)] := v7;
    begin D.Step(2829); goto B2829 end;
  B2723:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := Ord(v3 <= v6);
    D.Words[D.Check(Int64(v1)+7)] := v7;
    begin D.Step(2829); goto B2829 end;
  B2734:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := Ord(v3 > v6);
    D.Words[D.Check(Int64(v1)+7)] := v7;
    begin D.Step(2829); goto B2829 end;
  B2745:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := Ord(v3 >= v6);
    D.Words[D.Check(Int64(v1)+7)] := v7;
    begin D.Step(2829); goto B2829 end;
  B2756:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B2760:
    begin D.Step(2829); goto B2829 end;
  B2762:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(v2) - (45));
    v4 := Ord((v3>=0) and (v3<=5));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(2821); goto B2821 end else begin D.Step(2772); goto B2772 end;
  B2772:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B2775:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := Ord(v3 = v6);
    D.Words[D.Check(Int64(v1)+7)] := v7;
    begin D.Step(2829); goto B2829 end;
  B2786:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := Ord(v3 <> v6);
    D.Words[D.Check(Int64(v1)+7)] := v7;
    begin D.Step(2829); goto B2829 end;
  B2797:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := v3 and not (v6);
    v8 := Ord(v7=0);
    D.Words[D.Check(Int64(v1)+7)] := v8;
    begin D.Step(2829); goto B2829 end;
  B2809:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := v3 and not (v6);
    v8 := Ord(v7=0);
    D.Words[D.Check(Int64(v1)+7)] := v8;
    begin D.Step(2829); goto B2829 end;
  B2821:
    v1 := D.Argument();
    begin D.Step(2822); goto B2822 end;
  B2822:
    D.Trap('TRAP 69');
    Exit;
  B2825:
    begin D.Step(2829); goto B2829 end;
  B2827:
    v1 := D.Argument();
    begin D.Step(2828); goto B2828 end;
  B2828:
    D.ReturnFrame();
    Exit;
  B2829:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine33;
  label B2833, B2843, B2850, B2855, B2858, B2863, B2880, B2892, B2911, B2925;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      2833: goto B2833;
      2843: goto B2843;
      2850: goto B2850;
      2855: goto B2855;
      2858: goto B2858;
      2863: goto B2863;
      2880: goto B2880;
      2892: goto B2892;
      2911: goto B2911;
      2925: goto B2925;
    else D.Trap('invalid continuation') end;
  B2833:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v4 = 4);
    if v5=0 then begin D.Step(2850); goto B2850 end else begin D.Step(2843); goto B2843 end;
  B2843:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(RolDWord(Cardinal(v2),v3 and 31));
    D.Words[D.Check(Int64(v1)+0)] := v4;
    D.ReturnFrame();
    Exit;
  B2850:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := v1 and (63);
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(2855); goto B2855 end;
  B2855:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=0 then begin D.Step(2925); goto B2925 end else begin D.Step(2858); goto B2858 end;
  B2858:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(2892); goto B2892 end else begin D.Step(2863); goto B2863 end;
  B2863:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := -(256);
    v4 := v2 and not (v3);
    v5 := LongInt(RolDWord(Cardinal(v4),1 and 31));
    D.Words[D.Check(Int64(v1)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := Ord((Cardinal(8)<32) and Odd(Cardinal(v7) shr (8 and 31)));
    if v8=0 then begin D.Step(2855); goto B2855 end else begin D.Step(2880); goto B2880 end;
  B2880:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := v2 or (1);
    v4 := v3 and not (256);
    D.Words[D.Check(Int64(v1)+0)] := v4;
    begin D.Step(2855); goto B2855 end;
  B2892:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := v2 and not (-65536);
    v4 := LongInt(RolDWord(Cardinal(v3),1 and 31));
    D.Words[D.Check(Int64(v1)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := Ord((Cardinal(16)<32) and Odd(Cardinal(v6) shr (16 and 31)));
    if v7=0 then begin D.Step(2855); goto B2855 end else begin D.Step(2911); goto B2911 end;
  B2911:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := v2 or (1);
    v4 := v3 and not (65536);
    D.Words[D.Check(Int64(v1)+0)] := v4;
    begin D.Step(2855); goto B2855 end;
  B2925:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine34;
  label B2926, B2971, B2975, B2982, B2983, B2988, B2993, B2996, B3006, B3009, B3016, B3034, B3038, B3056, B3060, B3061, B3064, B3066, B3076, B3079, B3086, B3097, B3101, B3103, B3113, B3116, B3123, B3138, B3158, B3162, B3180, B3184, B3185, B3188, B3190, B3200, B3203, B3211, B3215, B3217, B3219, B3223, B3227, B3231, B3238, B3239, B3246, B3247, B3252, B3258, B3261, B3271, B3274, B3294, B3299, B3319, B3324, B3344, B3349, B3369, B3374, B3394, B3399, B3419, B3424, B3444, B3449, B3456, B3470, B3473, B3480, B3495, B3497, B3501, B3503, B3513, B3516, B3527, B3538, B3549, B3560, B3567, B3581, B3583, B3590, B3605, B3607, B3608, B3611, B3613, B3623, B3626, B3646, B3650, B3670, B3674;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      2926: goto B2926;
      2971: goto B2971;
      2975: goto B2975;
      2982: goto B2982;
      2983: goto B2983;
      2988: goto B2988;
      2993: goto B2993;
      2996: goto B2996;
      3006: goto B3006;
      3009: goto B3009;
      3016: goto B3016;
      3034: goto B3034;
      3038: goto B3038;
      3056: goto B3056;
      3060: goto B3060;
      3061: goto B3061;
      3064: goto B3064;
      3066: goto B3066;
      3076: goto B3076;
      3079: goto B3079;
      3086: goto B3086;
      3097: goto B3097;
      3101: goto B3101;
      3103: goto B3103;
      3113: goto B3113;
      3116: goto B3116;
      3123: goto B3123;
      3138: goto B3138;
      3158: goto B3158;
      3162: goto B3162;
      3180: goto B3180;
      3184: goto B3184;
      3185: goto B3185;
      3188: goto B3188;
      3190: goto B3190;
      3200: goto B3200;
      3203: goto B3203;
      3211: goto B3211;
      3215: goto B3215;
      3217: goto B3217;
      3219: goto B3219;
      3223: goto B3223;
      3227: goto B3227;
      3231: goto B3231;
      3238: goto B3238;
      3239: goto B3239;
      3246: goto B3246;
      3247: goto B3247;
      3252: goto B3252;
      3258: goto B3258;
      3261: goto B3261;
      3271: goto B3271;
      3274: goto B3274;
      3294: goto B3294;
      3299: goto B3299;
      3319: goto B3319;
      3324: goto B3324;
      3344: goto B3344;
      3349: goto B3349;
      3369: goto B3369;
      3374: goto B3374;
      3394: goto B3394;
      3399: goto B3399;
      3419: goto B3419;
      3424: goto B3424;
      3444: goto B3444;
      3449: goto B3449;
      3456: goto B3456;
      3470: goto B3470;
      3473: goto B3473;
      3480: goto B3480;
      3495: goto B3495;
      3497: goto B3497;
      3501: goto B3501;
      3503: goto B3503;
      3513: goto B3513;
      3516: goto B3516;
      3527: goto B3527;
      3538: goto B3538;
      3549: goto B3549;
      3560: goto B3560;
      3567: goto B3567;
      3581: goto B3581;
      3583: goto B3583;
      3590: goto B3590;
      3605: goto B3605;
      3607: goto B3607;
      3608: goto B3608;
      3611: goto B3611;
      3613: goto B3613;
      3623: goto B3623;
      3626: goto B3626;
      3646: goto B3646;
      3650: goto B3650;
      3670: goto B3670;
      3674: goto B3674;
    else D.Trap('invalid continuation') end;
  B2926:
    D.Reserve(12);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+83;
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := D.Pool()+88;
    D.Words[D.Check(D.Frame^+15)] := v3;
    v4 := D.Pool()+97;
    D.Words[D.Check(D.Frame^+14)] := v4;
    v5 := D.Pool()+106;
    D.Words[D.Check(D.Frame^+13)] := v5;
    v6 := D.Pool()+115;
    D.Words[D.Check(D.Frame^+7)] := v6;
    v7 := D.Pool()+120;
    D.Words[D.Check(D.Frame^+11)] := v7;
    v8 := D.Pool()+121;
    D.Words[D.Check(D.Frame^+10)] := v8;
    v9 := D.Pool()+135;
    D.Words[D.Check(D.Frame^+9)] := v9;
    v10 := D.Pool()+137;
    D.Words[D.Check(D.Frame^+8)] := v10;
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := D.Words[D.Check(Int64(v11)+5)];
    v13 := Ord(v12 = 2147483520);
    if v13=0 then begin D.Step(3223); goto B3223 end else begin D.Step(2971); goto B2971 end;
  B2971:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (6));
    D.ResultWord(v2);
    PC := 2975;
    D.Enter(6,D.Frame^);
    Exit;
  B2975:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 <> 1);
    if v4=0 then begin D.Step(2983); goto B2983 end else begin D.Step(2982); goto B2982 end;
  B2982:
    D.ReturnFrame();
    Exit;
  B2983:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 2988;
    D.Invoke(D.Target(5),15);
    Exit;
  B2988:
    v1 := D.Argument();
    v2 := Ord((v1>=0) and (v1<=4));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(3217); goto B3217 end else begin D.Step(2993); goto B2993 end;
  B2993:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B2996:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(v2) - (52));
    v4 := Ord((v3>=0) and (v3<=12));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(3060); goto B3060 end else begin D.Step(3006); goto B3006 end;
  B3006:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B3009:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    D.Words[D.Check(Int64(v1)+7)] := v3;
    begin D.Step(3219); goto B3219 end;
  B3016:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(Int64(v4)+7)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := LongInt(Int64(v6) + (7));
    v8 := D.ExternalWord(D.Target(1),7);
    D.Store(v8);
    D.ResultWord(53);
    D.ResultWord(13);
    D.ResultWord(0);
    D.ResultWord(v5);
    D.ResultWord(v7);
    PC := 3034;
    D.IndirectCall();
    Exit;
  B3034:
    D.Release(1);
    begin D.Step(3219); goto B3219 end;
  B3038:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(Int64(v4)+7)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := LongInt(Int64(v6) + (7));
    v8 := D.ExternalWord(D.Target(1),7);
    D.Store(v8);
    D.ResultWord(64);
    D.ResultWord(14);
    D.ResultWord(v5);
    D.ResultWord(0);
    D.ResultWord(v7);
    PC := 3056;
    D.IndirectCall();
    Exit;
  B3056:
    D.Release(1);
    begin D.Step(3219); goto B3219 end;
  B3060:
    v1 := D.Argument();
    begin D.Step(3061); goto B3061 end;
  B3061:
    D.Trap('TRAP 69');
    Exit;
  B3064:
    begin D.Step(3219); goto B3219 end;
  B3066:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(v2) - (52));
    v4 := Ord((v3>=0) and (v3<=1));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(3097); goto B3097 end else begin D.Step(3076); goto B3076 end;
  B3076:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B3079:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    D.Words[D.Check(Int64(v1)+7)] := v3;
    begin D.Step(3219); goto B3219 end;
  B3086:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := -(1);
    v5 := v4 and not (v3);
    D.Words[D.Check(Int64(v1)+7)] := v5;
    begin D.Step(3219); goto B3219 end;
  B3097:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B3101:
    begin D.Step(3219); goto B3219 end;
  B3103:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(v2) - (52));
    v4 := Ord((v3>=0) and (v3<=13));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(3184); goto B3184 end else begin D.Step(3113); goto B3113 end;
  B3113:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B3116:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    D.Words[D.Check(Int64(v1)+7)] := v3;
    begin D.Step(3219); goto B3219 end;
  B3123:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Store(v2);
    v3 := D.Check(D.Frame^+5);
    v4 := D.ExternalWord(D.Target(1),7);
    D.Store(v4);
    D.ResultWord(65);
    D.ResultWord(14);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(v3);
    PC := 3138;
    D.IndirectCall();
    Exit;
  B3138:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := LongInt(Int64(v7) + (7));
    v9 := D.ExternalWord(D.Target(1),7);
    D.Store(v9);
    D.ResultWord(53);
    D.ResultWord(14);
    D.ResultWord(v3);
    D.ResultWord(v6);
    D.ResultWord(v8);
    PC := 3158;
    D.IndirectCall();
    Exit;
  B3158:
    D.Release(1);
    begin D.Step(3219); goto B3219 end;
  B3162:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(Int64(v4)+7)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := LongInt(Int64(v6) + (7));
    v8 := D.ExternalWord(D.Target(1),7);
    D.Store(v8);
    D.ResultWord(65);
    D.ResultWord(14);
    D.ResultWord(v5);
    D.ResultWord(0);
    D.ResultWord(v7);
    PC := 3180;
    D.IndirectCall();
    Exit;
  B3180:
    D.Release(1);
    begin D.Step(3219); goto B3219 end;
  B3184:
    v1 := D.Argument();
    begin D.Step(3185); goto B3185 end;
  B3185:
    D.Trap('TRAP 69');
    Exit;
  B3188:
    begin D.Step(3219); goto B3219 end;
  B3190:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(v2) - (61));
    v4 := Ord((v3>=0) and (v3<=0));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(3211); goto B3211 end else begin D.Step(3200); goto B3200 end;
  B3200:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B3203:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := Ord(v3=0);
    D.Words[D.Check(Int64(v1)+7)] := v4;
    begin D.Step(3219); goto B3219 end;
  B3211:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B3215:
    begin D.Step(3219); goto B3219 end;
  B3217:
    v1 := D.Argument();
    D.ReturnFrame();
    Exit;
  B3219:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := 1;
    D.ReturnFrame();
    Exit;
  B3223:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (5));
    D.ResultWord(v2);
    PC := 3227;
    D.Enter(6,D.Frame^);
    Exit;
  B3227:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (6));
    D.ResultWord(v2);
    PC := 3231;
    D.Enter(6,D.Frame^);
    Exit;
  B3231:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 <> 1);
    if v4=0 then begin D.Step(3239); goto B3239 end else begin D.Step(3238); goto B3238 end;
  B3238:
    D.ReturnFrame();
    Exit;
  B3239:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 <> 1);
    if v4=0 then begin D.Step(3247); goto B3247 end else begin D.Step(3246); goto B3246 end;
  B3246:
    D.ReturnFrame();
    Exit;
  B3247:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 3252;
    D.Invoke(D.Target(5),15);
    Exit;
  B3252:
    v1 := D.Argument();
    v2 := Ord((v1>=0) and (v1<=4));
    D.ResultWord(v1);
    if v2=0 then begin PC := 3750; Exit end else begin D.Step(3258); goto B3258 end;
  B3258:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B3261:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(v2) - (52));
    v4 := Ord((v3>=0) and (v3<=8));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(3497); goto B3497 end else begin D.Step(3271); goto B3271 end;
  B3271:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B3274:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := D.Words[D.Check(Int64(v6)+7)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(Int64(v8)+6)];
    v10 := D.Words[D.Check(Int64(v9)+7)];
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := LongInt(Int64(v11) + (7));
    v13 := D.ExternalWord(D.Target(1),7);
    D.Store(v13);
    D.ResultWord(v4);
    D.ResultWord(13);
    D.ResultWord(v7);
    D.ResultWord(v10);
    D.ResultWord(v12);
    PC := 3294;
    D.IndirectCall();
    Exit;
  B3294:
    D.Release(1);
    begin PC := 3752; Exit end;
  B3299:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := D.Words[D.Check(Int64(v6)+7)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(Int64(v8)+6)];
    v10 := D.Words[D.Check(Int64(v9)+7)];
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := LongInt(Int64(v11) + (7));
    v13 := D.ExternalWord(D.Target(1),7);
    D.Store(v13);
    D.ResultWord(v4);
    D.ResultWord(13);
    D.ResultWord(v7);
    D.ResultWord(v10);
    D.ResultWord(v12);
    PC := 3319;
    D.IndirectCall();
    Exit;
  B3319:
    D.Release(1);
    begin PC := 3752; Exit end;
  B3324:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := D.Words[D.Check(Int64(v6)+7)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(Int64(v8)+6)];
    v10 := D.Words[D.Check(Int64(v9)+7)];
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := LongInt(Int64(v11) + (7));
    v13 := D.ExternalWord(D.Target(1),7);
    D.Store(v13);
    D.ResultWord(v4);
    D.ResultWord(13);
    D.ResultWord(v7);
    D.ResultWord(v10);
    D.ResultWord(v12);
    PC := 3344;
    D.IndirectCall();
    Exit;
  B3344:
    D.Release(1);
    begin PC := 3752; Exit end;
  B3349:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := D.Words[D.Check(Int64(v6)+7)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(Int64(v8)+6)];
    v10 := D.Words[D.Check(Int64(v9)+7)];
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := LongInt(Int64(v11) + (7));
    v13 := D.ExternalWord(D.Target(1),7);
    D.Store(v13);
    D.ResultWord(v4);
    D.ResultWord(13);
    D.ResultWord(v7);
    D.ResultWord(v10);
    D.ResultWord(v12);
    PC := 3369;
    D.IndirectCall();
    Exit;
  B3369:
    D.Release(1);
    begin PC := 3752; Exit end;
  B3374:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := D.Words[D.Check(Int64(v6)+7)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(Int64(v8)+6)];
    v10 := D.Words[D.Check(Int64(v9)+7)];
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := LongInt(Int64(v11) + (7));
    v13 := D.ExternalWord(D.Target(1),7);
    D.Store(v13);
    D.ResultWord(v4);
    D.ResultWord(13);
    D.ResultWord(v7);
    D.ResultWord(v10);
    D.ResultWord(v12);
    PC := 3394;
    D.IndirectCall();
    Exit;
  B3394:
    D.Release(1);
    begin PC := 3752; Exit end;
  B3399:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := D.Words[D.Check(Int64(v6)+7)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(Int64(v8)+6)];
    v10 := D.Words[D.Check(Int64(v9)+7)];
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := LongInt(Int64(v11) + (7));
    v13 := D.ExternalWord(D.Target(1),7);
    D.Store(v13);
    D.ResultWord(v4);
    D.ResultWord(13);
    D.ResultWord(v7);
    D.ResultWord(v10);
    D.ResultWord(v12);
    PC := 3419;
    D.IndirectCall();
    Exit;
  B3419:
    D.Release(1);
    begin PC := 3752; Exit end;
  B3424:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := D.Words[D.Check(Int64(v6)+7)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(Int64(v8)+6)];
    v10 := D.Words[D.Check(Int64(v9)+7)];
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := LongInt(Int64(v11) + (7));
    v13 := D.ExternalWord(D.Target(1),7);
    D.Store(v13);
    D.ResultWord(v4);
    D.ResultWord(13);
    D.ResultWord(v7);
    D.ResultWord(v10);
    D.ResultWord(v12);
    PC := 3444;
    D.IndirectCall();
    Exit;
  B3444:
    D.Release(1);
    begin PC := 3752; Exit end;
  B3449:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Check(D.Frame^+6);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3456;
    D.Invoke(D.Target(5),18);
    Exit;
  B3456:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    D.Words[D.Check(Int64(v1)+7)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v4) + (7));
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+6)];
    v8 := D.Words[D.Check(Int64(v7)+7)];
    v9 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v5);
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 3470;
    D.Enter(33,D.Frame^);
    Exit;
  B3470:
    begin PC := 3752; Exit end;
  B3473:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Check(D.Frame^+6);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3480;
    D.Invoke(D.Target(5),18);
    Exit;
  B3480:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    D.Words[D.Check(Int64(v1)+7)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v4) + (7));
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+6)];
    v8 := D.Words[D.Check(Int64(v7)+7)];
    v9 := -(v8);
    v10 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v5);
    D.ResultWord(v9);
    D.ResultWord(v10);
    PC := 3495;
    D.Enter(33,D.Frame^);
    Exit;
  B3495:
    begin PC := 3752; Exit end;
  B3497:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B3501:
    begin PC := 3752; Exit end;
  B3503:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(v2) - (52));
    v4 := Ord((v3>=0) and (v3<=8));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(3607); goto B3607 end else begin D.Step(3513); goto B3513 end;
  B3513:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B3516:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := v3 or (v6);
    D.Words[D.Check(Int64(v1)+7)] := v7;
    begin PC := 3752; Exit end;
  B3527:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := v3 and not (v6);
    D.Words[D.Check(Int64(v1)+7)] := v7;
    begin PC := 3752; Exit end;
  B3538:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := v3 and (v6);
    D.Words[D.Check(Int64(v1)+7)] := v7;
    begin PC := 3752; Exit end;
  B3549:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := v3 xor (v6);
    D.Words[D.Check(Int64(v1)+7)] := v7;
    begin PC := 3752; Exit end;
  B3560:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Check(D.Frame^+6);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3567;
    D.Invoke(D.Target(5),18);
    Exit;
  B3567:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    D.Words[D.Check(Int64(v1)+7)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v4) + (7));
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+6)];
    v8 := D.Words[D.Check(Int64(v7)+7)];
    v9 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v5);
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 3581;
    D.Enter(33,D.Frame^);
    Exit;
  B3581:
    begin PC := 3752; Exit end;
  B3583:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Check(D.Frame^+6);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3590;
    D.Invoke(D.Target(5),18);
    Exit;
  B3590:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    D.Words[D.Check(Int64(v1)+7)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v4) + (7));
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+6)];
    v8 := D.Words[D.Check(Int64(v7)+7)];
    v9 := -(v8);
    v10 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v5);
    D.ResultWord(v9);
    D.ResultWord(v10);
    PC := 3605;
    D.Enter(33,D.Frame^);
    Exit;
  B3605:
    begin PC := 3752; Exit end;
  B3607:
    v1 := D.Argument();
    begin D.Step(3608); goto B3608 end;
  B3608:
    D.Trap('TRAP 69');
    Exit;
  B3611:
    begin PC := 3752; Exit end;
  B3613:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(v2) - (52));
    v4 := Ord((v3>=0) and (v3<=8));
    D.ResultWord(v3);
    if v4=0 then begin PC := 3744; Exit end else begin D.Step(3623); goto B3623 end;
  B3623:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B3626:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := D.Words[D.Check(Int64(v6)+7)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(Int64(v8)+6)];
    v10 := D.Words[D.Check(Int64(v9)+7)];
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := LongInt(Int64(v11) + (7));
    v13 := D.ExternalWord(D.Target(1),7);
    D.Store(v13);
    D.ResultWord(v4);
    D.ResultWord(14);
    D.ResultWord(v7);
    D.ResultWord(v10);
    D.ResultWord(v12);
    PC := 3646;
    D.IndirectCall();
    Exit;
  B3646:
    D.Release(1);
    begin PC := 3752; Exit end;
  B3650:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := D.Words[D.Check(Int64(v6)+7)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(Int64(v8)+6)];
    v10 := D.Words[D.Check(Int64(v9)+7)];
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := LongInt(Int64(v11) + (7));
    v13 := D.ExternalWord(D.Target(1),7);
    D.Store(v13);
    D.ResultWord(v4);
    D.ResultWord(14);
    D.ResultWord(v7);
    D.ResultWord(v10);
    D.ResultWord(v12);
    PC := 3670;
    D.IndirectCall();
    Exit;
  B3670:
    D.Release(1);
    begin PC := 3752; Exit end;
  B3674:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := D.Words[D.Check(Int64(v6)+7)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(Int64(v8)+6)];
    v10 := D.Words[D.Check(Int64(v9)+7)];
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := LongInt(Int64(v11) + (7));
    v13 := D.ExternalWord(D.Target(1),7);
    D.Store(v13);
    D.ResultWord(v4);
    D.ResultWord(14);
    D.ResultWord(v7);
    D.ResultWord(v10);
    D.ResultWord(v12);
    PC := 3694;
    D.IndirectCall();
    Exit;
  end;
  procedure Routine34_1;
  label B3694, B3698, B3718, B3722, B3733, B3744, B3745, B3748, B3750, B3751, B3752;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      3694: goto B3694;
      3698: goto B3698;
      3718: goto B3718;
      3722: goto B3722;
      3733: goto B3733;
      3744: goto B3744;
      3745: goto B3745;
      3748: goto B3748;
      3750: goto B3750;
      3751: goto B3751;
      3752: goto B3752;
    else D.Trap('invalid continuation') end;
  B3694:
    D.Release(1);
    begin D.Step(3752); goto B3752 end;
  B3698:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := D.Words[D.Check(Int64(v6)+7)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(Int64(v8)+6)];
    v10 := D.Words[D.Check(Int64(v9)+7)];
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := LongInt(Int64(v11) + (7));
    v13 := D.ExternalWord(D.Target(1),7);
    D.Store(v13);
    D.ResultWord(v4);
    D.ResultWord(14);
    D.ResultWord(v7);
    D.ResultWord(v10);
    D.ResultWord(v12);
    PC := 3718;
    D.IndirectCall();
    Exit;
  B3718:
    D.Release(1);
    begin D.Step(3752); goto B3752 end;
  B3722:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := LongInt(RolDWord(Cardinal(v3),v6 and 31));
    D.Words[D.Check(Int64(v1)+7)] := v7;
    begin D.Step(3752); goto B3752 end;
  B3733:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := LongInt(RorDWord(Cardinal(v3),v6 and 31));
    D.Words[D.Check(Int64(v1)+7)] := v7;
    begin D.Step(3752); goto B3752 end;
  B3744:
    v1 := D.Argument();
    begin D.Step(3745); goto B3745 end;
  B3745:
    D.Trap('TRAP 69');
    Exit;
  B3748:
    begin D.Step(3752); goto B3752 end;
  B3750:
    v1 := D.Argument();
    begin D.Step(3751); goto B3751 end;
  B3751:
    D.ReturnFrame();
    Exit;
  B3752:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine35;
  label B3756, B3761, B3765, B3772, B3773, B3780, B3781;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      3756: goto B3756;
      3761: goto B3761;
      3765: goto B3765;
      3772: goto B3772;
      3773: goto B3773;
      3780: goto B3780;
      3781: goto B3781;
    else D.Trap('invalid continuation') end;
  B3756:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (5));
    D.ResultWord(v3);
    PC := 3761;
    D.Enter(6,D.Frame^);
    Exit;
  B3761:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (6));
    D.ResultWord(v2);
    PC := 3765;
    D.Enter(6,D.Frame^);
    Exit;
  B3765:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 <> 1);
    if v4=0 then begin D.Step(3773); goto B3773 end else begin D.Step(3772); goto B3772 end;
  B3772:
    D.ReturnFrame();
    Exit;
  B3773:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 <> 1);
    if v4=0 then begin D.Step(3781); goto B3781 end else begin D.Step(3780); goto B3780 end;
  B3780:
    D.ReturnFrame();
    Exit;
  B3781:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := Ord((Cardinal(v3)<32) and Odd(Cardinal(v6) shr (v3 and 31)));
    D.Words[D.Check(Int64(v1)+7)] := v7;
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v8)+2)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine36;
  label B3794, B3799, B3806, B3807;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      3794: goto B3794;
      3799: goto B3799;
      3806: goto B3806;
      3807: goto B3807;
    else D.Trap('invalid continuation') end;
  B3794:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (6));
    D.ResultWord(v3);
    PC := 3799;
    D.Enter(6,D.Frame^);
    Exit;
  B3799:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 <> 1);
    if v4=0 then begin D.Step(3807); goto B3807 end else begin D.Step(3806); goto B3806 end;
  B3806:
    D.ReturnFrame();
    Exit;
  B3807:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    D.Words[D.Check(Int64(v1)+7)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+2)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine37;
  label B3816, B3827, B3837, B3845, B3853, B3858, B3863, B3869, B3873, B3877, B3879, B3882, B3887, B3890, B3895, B3901, B3908, B3909, B3916, B3917, B3930, B3933, B3935, B3945, B3947, B3952, B3955, B3957, B3967, B3969, B3974, B4007, B4013, B4014, B4022, B4025, B4027, B4037, B4039, B4046, B4051;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      3816: goto B3816;
      3827: goto B3827;
      3837: goto B3837;
      3845: goto B3845;
      3853: goto B3853;
      3858: goto B3858;
      3863: goto B3863;
      3869: goto B3869;
      3873: goto B3873;
      3877: goto B3877;
      3879: goto B3879;
      3882: goto B3882;
      3887: goto B3887;
      3890: goto B3890;
      3895: goto B3895;
      3901: goto B3901;
      3908: goto B3908;
      3909: goto B3909;
      3916: goto B3916;
      3917: goto B3917;
      3930: goto B3930;
      3933: goto B3933;
      3935: goto B3935;
      3945: goto B3945;
      3947: goto B3947;
      3952: goto B3952;
      3955: goto B3955;
      3957: goto B3957;
      3967: goto B3967;
      3969: goto B3969;
      3974: goto B3974;
      4007: goto B4007;
      4013: goto B4013;
      4014: goto B4014;
      4022: goto B4022;
      4025: goto B4025;
      4027: goto B4027;
      4037: goto B4037;
      4039: goto B4039;
      4046: goto B4046;
      4051: goto B4051;
    else D.Trap('invalid continuation') end;
  B3816:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+11)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v3 > 4);
    if v4=0 then begin D.Step(3837); goto B3837 end else begin D.Step(3827); goto B3827 end;
  B3827:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 3837;
    D.Enter(2,D.Frame^);
    Exit;
  B3837:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Check(D.Frame^+7);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 3845;
    D.Invoke(D.Target(5),16);
    Exit;
  B3845:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Check(D.Frame^+8);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 3853;
    D.Invoke(D.Target(5),17);
    Exit;
  B3853:
    D.Words[D.Check(D.Frame^+6)] := 0;
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.Words[D.Check(D.Frame^+11)] := v2;
    begin D.Step(3858); goto B3858 end;
  B3858:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(3887); goto B3887 end else begin D.Step(3863); goto B3863 end;
  B3863:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 11);
    if v3=0 then begin D.Step(3879); goto B3879 end else begin D.Step(3869); goto B3869 end;
  B3869:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := LongInt(Int64(v1) + (5));
    D.ResultWord(v2);
    PC := 3873;
    D.Enter(6,D.Frame^);
    Exit;
  B3873:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := LongInt(Int64(v1) + (6));
    D.ResultWord(v2);
    PC := 3877;
    D.Enter(6,D.Frame^);
    Exit;
  B3877:
    begin D.Step(3882); goto B3882 end;
  B3879:
    v1 := D.Check(D.Frame^+11);
    D.ResultWord(v1);
    PC := 3882;
    D.Enter(6,D.Frame^);
    Exit;
  B3882:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+11)] := v2;
    begin D.Step(3858); goto B3858 end;
  B3887:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.Words[D.Check(D.Frame^+11)] := v2;
    begin D.Step(3890); goto B3890 end;
  B3890:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(4051); goto B4051 end else begin D.Step(3895); goto B3895 end;
  B3895:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 11);
    if v3=0 then begin D.Step(4007); goto B4007 end else begin D.Step(3901); goto B3901 end;
  B3901:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 <> 1);
    if v4=0 then begin D.Step(3909); goto B3909 end else begin D.Step(3908); goto B3908 end;
  B3908:
    D.ReturnFrame();
    Exit;
  B3909:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 <> 1);
    if v4=0 then begin D.Step(3917); goto B3917 end else begin D.Step(3916); goto B3916 end;
  B3916:
    D.ReturnFrame();
    Exit;
  B3917:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    D.Words[D.Check(D.Frame^+10)] := v6;
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := Ord(v7 < v8);
    if v9<>0 then begin D.ResultWord(1); begin D.Step(3933); goto B3933 end end else begin D.Step(3930); goto B3930 end;
  B3930:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := Ord(v1 > v2);
    D.ResultWord(v3);
    begin D.Step(3933); goto B3933 end;
  B3933:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3947); goto B3947 end else begin D.Step(3935); goto B3935 end;
  B3935:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Pool()+150;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 3945;
    D.Enter(2,D.Frame^);
    Exit;
  B3945:
    begin D.Step(4046); goto B4046 end;
  B3947:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord(v1 < v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(3955); goto B3955 end end else begin D.Step(3952); goto B3952 end;
  B3952:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := Ord(v1 > v2);
    D.ResultWord(v3);
    begin D.Step(3955); goto B3955 end;
  B3955:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3969); goto B3969 end else begin D.Step(3957); goto B3957 end;
  B3957:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Pool()+155;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 3967;
    D.Enter(2,D.Frame^);
    Exit;
  B3967:
    begin D.Step(4046); goto B4046 end;
  B3969:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(4046); goto B4046 end else begin D.Step(3974); goto B3974 end;
  B3974:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Int64(v2) - (v3));
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := LongInt(Int64(v5) - (v6));
    if (v7<0) or (v7>31) then D.Trap('range');
    D.Store(v7);
    if (v4<0) or (v4>31) then D.Trap('range');
    v8 := LongInt(Int64(v7) - (v4));
    v9 := Ord(v8 >= 0);
    v10 := LongInt(RorDWord(Cardinal(v9),1 and 31));
    v11 := SarLongInt(v10,v8 and 31);
    v12 := D.Take();
    v13 := LongInt(Int64(31) - (v12));
    v14 := LongInt(RorDWord(Cardinal(v11),v13 and 31));
    v15 := v1 or (v14);
    D.Words[D.Check(D.Frame^+6)] := v15;
    begin D.Step(4046); goto B4046 end;
  B4007:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 <> 1);
    if v3=0 then begin D.Step(4014); goto B4014 end else begin D.Step(4013); goto B4013 end;
  B4013:
    D.ReturnFrame();
    Exit;
  B4014:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 < v3);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(4025); goto B4025 end end else begin D.Step(4022); goto B4022 end;
  B4022:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := Ord(v1 > v2);
    D.ResultWord(v3);
    begin D.Step(4025); goto B4025 end;
  B4025:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4039); goto B4039 end else begin D.Step(4027); goto B4027 end;
  B4027:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Pool()+160;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 4037;
    D.Enter(2,D.Frame^);
    Exit;
  B4037:
    begin D.Step(4046); goto B4046 end;
  B4039:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Int64(v2) - (v3));
    if Cardinal(v4)>31 then D.Trap('set element');
    v5 := LongInt(Cardinal(1) shl v4);
    v6 := v1 or (v5);
    D.Words[D.Check(D.Frame^+6)] := v6;
    begin D.Step(4046); goto B4046 end;
  B4046:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+11)] := v2;
    begin D.Step(3890); goto B3890 end;
  B4051:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+2)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine38;
  label B4058, B4069, B4074, B4077, B4083, B4089, B4091, B4096, B4100, B4101, B4116, B4129, B4134, B4140, B4151, B4176, B4178, B4189, B4212, B4221;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      4058: goto B4058;
      4069: goto B4069;
      4074: goto B4074;
      4077: goto B4077;
      4083: goto B4083;
      4089: goto B4089;
      4091: goto B4091;
      4096: goto B4096;
      4100: goto B4100;
      4101: goto B4101;
      4116: goto B4116;
      4129: goto B4129;
      4134: goto B4134;
      4140: goto B4140;
      4151: goto B4151;
      4176: goto B4176;
      4178: goto B4178;
      4189: goto B4189;
      4212: goto B4212;
      4221: goto B4221;
    else D.Trap('invalid continuation') end;
  B4058:
    D.Reserve(9);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    D.Words[D.Check(D.Frame^+10)] := v4;
    D.Words[D.Check(D.Frame^+6)] := 1;
    begin D.Step(4069); goto B4069 end;
  B4069:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(4096); goto B4096 end else begin D.Step(4074); goto B4074 end;
  B4074:
    v1 := D.Check(D.Frame^+10);
    D.ResultWord(v1);
    PC := 4077;
    D.Enter(6,D.Frame^);
    Exit;
  B4077:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 <> 1);
    if v3=0 then begin D.Step(4091); goto B4091 end else begin D.Step(4083); goto B4083 end;
  B4083:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 <> 2);
    if v3=0 then begin D.Step(4091); goto B4091 end else begin D.Step(4089); goto B4089 end;
  B4089:
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(4091); goto B4091 end;
  B4091:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+10)] := v2;
    begin D.Step(4069); goto B4069 end;
  B4096:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4101); goto B4101 end else begin D.Step(4100); goto B4100 end;
  B4100:
    D.ReturnFrame();
    Exit;
  B4101:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (7));
    v3 := LongInt(Int64(v2) + (1));
    v4 := -(1);
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(1);
    PC := 4116;
    D.Invoke(D.Target(2),10);
    Exit;
  B4116:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.Words[D.Check(D.Frame^+10)] := v2;
    D.Words[D.Check(D.Frame^+9)] := 0;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := D.Check(D.Frame^+8);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 4129;
    D.Invoke(D.Target(5),18);
    Exit;
  B4129:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(4221); goto B4221 end else begin D.Step(4134); goto B4134 end;
  B4134:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(4178); goto B4178 end else begin D.Step(4140); goto B4140 end;
  B4140:
    D.Words[D.Check(D.Frame^+7)] := 0;
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(4212); goto B4212 end else begin D.Step(4151); goto B4151 end;
  B4151:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (7));
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := LongInt(Int64(v3) + (v4));
    v6 := D.Check(v2);
    if (v5<0) or (v5>D.Words[D.Check(v6+1)]) then D.Trap('dynamic array range');
    v7 := D.Words[v6];
    v8 := D.Words[D.Check(D.Frame^+10)];
    v9 := D.Words[D.Check(Int64(v8)+7)];
    D.Bytes[D.ByteIndex(v7,v5)] := Byte(v9);
    v10 := D.Words[D.Check(D.Frame^+10)];
    v11 := D.Words[D.Check(Int64(v10)+7)];
    v12 := LongInt(RorDWord(Cardinal(v11),8 and 31));
    D.Words[D.Check(Int64(v10)+7)] := v12;
    v13 := D.Words[D.Check(D.Frame^+7)];
    v14 := LongInt(Int64(v13) + (1));
    D.Words[D.Check(D.Frame^+7)] := v14;
    v15 := D.Words[D.Check(D.Frame^+12)];
    v16 := Ord(v14 > v15);
    if v16=0 then begin D.Step(4151); goto B4151 end else begin D.Step(4176); goto B4176 end;
  B4176:
    begin D.Step(4212); goto B4212 end;
  B4178:
    D.Words[D.Check(D.Frame^+7)] := 0;
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(4212); goto B4212 end else begin D.Step(4189); goto B4189 end;
  B4189:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (7));
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := LongInt(Int64(v3) + (v4));
    v6 := D.Check(v2);
    if (v5<0) or (v5>D.Words[D.Check(v6+1)]) then D.Trap('dynamic array range');
    v7 := D.Words[v6];
    v8 := D.Words[D.Check(D.Frame^+10)];
    v9 := LongInt(Int64(v8) + (7));
    v10 := D.Words[D.Check(D.Frame^+7)];
    v11 := D.Check(v9);
    if (v10<0) or (v10>D.Words[D.Check(v11+1)]) then D.Trap('dynamic array range');
    v12 := D.Words[v11];
    v13 := D.Bytes[D.ByteIndex(v12,v10)];
    D.Bytes[D.ByteIndex(v7,v5)] := Byte(v13);
    v14 := D.Words[D.Check(D.Frame^+7)];
    v15 := LongInt(Int64(v14) + (1));
    D.Words[D.Check(D.Frame^+7)] := v15;
    v16 := D.Words[D.Check(D.Frame^+12)];
    v17 := Ord(v15 > v16);
    if v17=0 then begin D.Step(4189); goto B4189 end else begin D.Step(4212); goto B4212 end;
  B4212:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Check(D.Frame^+9);
    v4 := D.Words[D.Check(D.Frame^+8)];
    Inc(D.Words[D.Check(v3)],v4);
    begin D.Step(4129); goto B4129 end;
  B4221:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+2)] := 2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine39;
  label B4225, B4235, B4240, B4241, B4248, B4252, B4253, B4261, B4267, B4269, B4273, B4274, B4284;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      4225: goto B4225;
      4235: goto B4235;
      4240: goto B4240;
      4241: goto B4241;
      4248: goto B4248;
      4252: goto B4252;
      4253: goto B4253;
      4261: goto B4261;
      4267: goto B4267;
      4269: goto B4269;
      4273: goto B4273;
      4274: goto B4274;
      4284: goto B4284;
    else D.Trap('invalid continuation') end;
  B4225:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Check(D.Frame^+5);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 4235;
    D.Invoke(D.Target(5),18);
    Exit;
  B4235:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(4241); goto B4241 end else begin D.Step(4240); goto B4240 end;
  B4240:
    D.ReturnFrame();
    Exit;
  B4241:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 = 15);
    if v4=0 then begin D.Step(4253); goto B4253 end else begin D.Step(4248); goto B4248 end;
  B4248:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4252;
    D.Enter(37,D.Frame^);
    Exit;
  B4252:
    D.ReturnFrame();
    Exit;
  B4253:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 = 16);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(4267); goto B4267 end end else begin D.Step(4261); goto B4261 end;
  B4261:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 = 21);
    D.ResultWord(v4);
    begin D.Step(4267); goto B4267 end;
  B4267:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4274); goto B4274 end else begin D.Step(4269); goto B4269 end;
  B4269:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4273;
    D.Enter(38,D.Frame^);
    Exit;
  B4273:
    D.ReturnFrame();
    Exit;
  B4274:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 4284;
    D.Enter(2,D.Frame^);
    Exit;
  B4284:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine40;
  label B4285, B4307, B4317, B4323, B4345, B4348, B4364, B4380, B4396, B4412, B4428, B4444, B4460, B4461, B4465, B4471, B4490, B4493, B4494, B4500, B4520, B4523, B4540, B4557, B4558, B4559, B4576, B4577, B4587, B4588, B4592, B4598, B4601, B4616, B4621, B4637, B4652, B4668, B4678, B4679, B4695, B4716, B4719, B4725, B4726, B4736;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      4285: goto B4285;
      4307: goto B4307;
      4317: goto B4317;
      4323: goto B4323;
      4345: goto B4345;
      4348: goto B4348;
      4364: goto B4364;
      4380: goto B4380;
      4396: goto B4396;
      4412: goto B4412;
      4428: goto B4428;
      4444: goto B4444;
      4460: goto B4460;
      4461: goto B4461;
      4465: goto B4465;
      4471: goto B4471;
      4490: goto B4490;
      4493: goto B4493;
      4494: goto B4494;
      4500: goto B4500;
      4520: goto B4520;
      4523: goto B4523;
      4540: goto B4540;
      4557: goto B4557;
      4558: goto B4558;
      4559: goto B4559;
      4576: goto B4576;
      4577: goto B4577;
      4587: goto B4587;
      4588: goto B4588;
      4592: goto B4592;
      4598: goto B4598;
      4601: goto B4601;
      4616: goto B4616;
      4621: goto B4621;
      4637: goto B4637;
      4652: goto B4652;
      4668: goto B4668;
      4678: goto B4678;
      4679: goto B4679;
      4695: goto B4695;
      4716: goto B4716;
      4719: goto B4719;
      4725: goto B4725;
      4726: goto B4726;
      4736: goto B4736;
    else D.Trap('invalid continuation') end;
  B4285:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+170;
    D.Words[D.Check(D.Frame^+10)] := v3;
    v4 := D.Pool()+177;
    D.Words[D.Check(D.Frame^+9)] := v4;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+6)];
    D.Words[D.Check(D.Frame^+6)] := v6;
    v7 := Ord(v6 = 2147483520);
    if v7=0 then begin D.Step(4317); goto B4317 end else begin D.Step(4307); goto B4307 end;
  B4307:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 4317;
    D.Enter(2,D.Frame^);
    Exit;
  B4317:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 6);
    if v3=0 then begin D.Step(4494); goto B4494 end else begin D.Step(4323); goto B4323 end;
  B4323:
    D.Words[D.Check(D.Frame^+7)] := 0;
    v1 := D.ExternalWord(D.Target(5),9);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(5),10);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (2 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := LongInt(Int64(v7) - (7));
    v9 := Ord((v8>=0) and (v8<=8));
    D.ResultWord(v8);
    if v9=0 then begin D.Step(4460); goto B4460 end else begin D.Step(4345); goto B4345 end;
  B4345:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B4348:
    v1 := D.ExternalWord(D.Target(5),9);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(5),10);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (2 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+3)];
    D.Words[D.Check(D.Frame^+7)] := v7;
    begin D.Step(4461); goto B4461 end;
  B4364:
    v1 := D.ExternalWord(D.Target(5),9);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(5),10);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (2 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+3)];
    D.Words[D.Check(D.Frame^+7)] := v7;
    begin D.Step(4461); goto B4461 end;
  B4380:
    v1 := D.ExternalWord(D.Target(5),9);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(5),10);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (2 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+3)];
    D.Words[D.Check(D.Frame^+7)] := v7;
    begin D.Step(4461); goto B4461 end;
  B4396:
    v1 := D.ExternalWord(D.Target(5),9);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(5),10);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (2 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+3)];
    D.Words[D.Check(D.Frame^+7)] := v7;
    begin D.Step(4461); goto B4461 end;
  B4412:
    v1 := D.ExternalWord(D.Target(5),9);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(5),10);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (2 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+3)];
    D.Words[D.Check(D.Frame^+7)] := v7;
    begin D.Step(4461); goto B4461 end;
  B4428:
    v1 := D.ExternalWord(D.Target(5),9);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(5),10);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (2 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+3)];
    D.Words[D.Check(D.Frame^+7)] := v7;
    begin D.Step(4461); goto B4461 end;
  B4444:
    v1 := D.ExternalWord(D.Target(5),9);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(5),10);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (2 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+3)];
    D.Words[D.Check(D.Frame^+7)] := v7;
    begin D.Step(4461); goto B4461 end;
  B4460:
    v1 := D.Argument();
    begin D.Step(4461); goto B4461 end;
  B4461:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=0 then begin D.Step(4736); goto B4736 end else begin D.Step(4465); goto B4465 end;
  B4465:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Global(4)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(4736); goto B4736 end else begin D.Step(4471); goto B4471 end;
  B4471:
    v1 := D.ExternalWord(D.Target(5),11);
    v2 := D.Words[D.Global(3)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.ExternalWord(D.Target(5),12);
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Check(Int64(v1)+Int64(v4)*7);
    D.Words[D.Check(Int64(v6)+6)] := 1;
    v7 := D.Words[D.Global(4)];
    v8 := Ord(v7 <= 1);
    if v8=0 then begin D.Step(4736); goto B4736 end else begin D.Step(4490); goto B4490 end;
  B4490:
    D.Trap('TRAP 72');
    Exit;
  B4493:
    D.ReturnFrame();
    Exit;
  B4494:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 7);
    if v3=0 then begin D.Step(4592); goto B4592 end else begin D.Step(4500); goto B4500 end;
  B4500:
    v1 := D.ExternalWord(D.Target(5),9);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(5),10);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (2 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := LongInt(Int64(v7) - (3));
    v9 := Ord((v8>=0) and (v8<=6));
    D.ResultWord(v8);
    if v9=0 then begin D.Step(4576); goto B4576 end else begin D.Step(4520); goto B4520 end;
  B4520:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B4523:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.ExternalWord(D.Target(5),9);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.ExternalWord(D.Target(5),10);
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := LongInt(Cardinal(v4) shl (2 and 31));
    v7 := LongInt(Int64(v2) + (v6));
    v8 := D.Words[D.Check(Int64(v7)+1)];
    D.Words[D.Check(Int64(v1)+7)] := v8;
    begin D.Step(4588); goto B4588 end;
  B4540:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.ExternalWord(D.Target(5),9);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.ExternalWord(D.Target(5),10);
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := LongInt(Cardinal(v4) shl (2 and 31));
    v7 := LongInt(Int64(v2) + (v6));
    v8 := D.Words[D.Check(Int64(v7)+1)];
    D.Words[D.Check(Int64(v1)+7)] := v8;
    begin D.Step(4588); goto B4588 end;
  B4557:
    D.ReturnFrame();
    Exit;
  B4558:
    D.ReturnFrame();
    Exit;
  B4559:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.ExternalWord(D.Target(5),9);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.ExternalWord(D.Target(5),10);
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := LongInt(Cardinal(v4) shl (2 and 31));
    v7 := LongInt(Int64(v2) + (v6));
    v8 := D.Words[D.Check(Int64(v7)+1)];
    D.Words[D.Check(Int64(v1)+7)] := v8;
    begin D.Step(4588); goto B4588 end;
  B4576:
    v1 := D.Argument();
    begin D.Step(4577); goto B4577 end;
  B4577:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Pool()+165;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(16);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 4587;
    D.Enter(2,D.Frame^);
    Exit;
  B4587:
    D.ReturnFrame();
    Exit;
  B4588:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+2)] := 1;
    D.ReturnFrame();
    Exit;
  B4592:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 4);
    if v3=0 then begin D.Step(4719); goto B4719 end else begin D.Step(4598); goto B4598 end;
  B4598:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(4652); goto B4652 end else begin D.Step(4601); goto B4601 end;
  B4601:
    v1 := D.ExternalWord(D.Target(5),11);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(5),12);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Check(Int64(v1)+Int64(v3)*7);
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := Ord(v6=0);
    if v7=0 then begin D.Step(4652); goto B4652 end else begin D.Step(4616); goto B4616 end;
  B4616:
    v1 := D.Words[D.Global(4)];
    v2 := Ord(v1 > 1);
    if v2=0 then begin D.Step(4736); goto B4736 end else begin D.Step(4621); goto B4621 end;
  B4621:
    v1 := D.ExternalWord(D.Target(5),11);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(5),12);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Check(Int64(v1)+Int64(v3)*7);
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := Ord(v6 > 1);
    if v7=0 then begin D.Step(4736); goto B4736 end else begin D.Step(4637); goto B4637 end;
  B4637:
    v1 := D.ExternalWord(D.Target(5),11);
    v2 := D.Words[D.Global(3)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.ExternalWord(D.Target(5),12);
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Check(Int64(v1)+Int64(v4)*7);
    D.Words[D.Check(Int64(v6)+6)] := 1;
    D.ReturnFrame();
    Exit;
  B4652:
    v1 := D.ExternalWord(D.Target(5),11);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(5),12);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Check(Int64(v1)+Int64(v3)*7);
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := Ord(v6 <> 1);
    if v7=0 then begin D.Step(4679); goto B4679 end else begin D.Step(4668); goto B4668 end;
  B4668:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 4678;
    D.Enter(2,D.Frame^);
    Exit;
  B4678:
    D.ReturnFrame();
    Exit;
  B4679:
    v1 := D.ExternalWord(D.Target(5),11);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(5),12);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Check(Int64(v1)+Int64(v3)*7);
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := Ord(v6 < 0);
    if v7=0 then begin D.Step(4736); goto B4736 end else begin D.Step(4695); goto B4695 end;
  B4695:
    v1 := D.ExternalWord(D.Target(5),11);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(5),12);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Check(Int64(v1)+Int64(v3)*7);
    D.Words[D.Check(D.Frame^+11)] := v5;
    D.Words[D.Check(Int64(v5)+5)] := 1;
    v6 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v6);
    D.SaveValues();
    D.ResultWord(4);
    PC := 4716;
    D.Invoke(D.Target(5),4);
    Exit;
  B4716:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+1)] := v2;
    D.ReturnFrame();
    Exit;
  B4719:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 5);
    if v3=0 then begin D.Step(4726); goto B4726 end else begin D.Step(4725); goto B4725 end;
  B4725:
    D.ReturnFrame();
    Exit;
  B4726:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 4736;
    D.Enter(2,D.Frame^);
    Exit;
  B4736:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine41;
  label B4737, B4745, B4755, B4759;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      4737: goto B4737;
      4745: goto B4745;
      4755: goto B4755;
      4759: goto B4759;
    else D.Trap('invalid continuation') end;
  B4737:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 <> 73);
    if v4=0 then begin D.Step(4755); goto B4755 end else begin D.Step(4745); goto B4745 end;
  B4745:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 4755;
    D.Enter(2,D.Frame^);
    Exit;
  B4755:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (6));
    D.ResultWord(v2);
    PC := 4759;
    D.Enter(6,D.Frame^);
    Exit;
  B4759:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine42;
  label B4760, B4767, B4774, B4781, B4788, B4795, B4800, B4802, B4812, B4816, B4824;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      4760: goto B4760;
      4767: goto B4767;
      4774: goto B4774;
      4781: goto B4781;
      4788: goto B4788;
      4795: goto B4795;
      4800: goto B4800;
      4802: goto B4802;
      4812: goto B4812;
      4816: goto B4816;
      4824: goto B4824;
    else D.Trap('invalid continuation') end;
  B4760:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (6));
    D.ResultWord(v3);
    PC := 4767;
    D.Enter(6,D.Frame^);
    Exit;
  B4767:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 = 1);
    if v4=0 then begin D.Step(4824); goto B4824 end else begin D.Step(4774); goto B4774 end;
  B4774:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Check(D.Frame^+5);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 4781;
    D.Invoke(D.Target(5),16);
    Exit;
  B4781:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Check(D.Frame^+6);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 4788;
    D.Invoke(D.Target(5),17);
    Exit;
  B4788:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := Ord(v3 < v4);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(4800); goto B4800 end end else begin D.Step(4795); goto B4795 end;
  B4795:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := Ord(v3 > v4);
    D.ResultWord(v5);
    begin D.Step(4800); goto B4800 end;
  B4800:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4816); goto B4816 end else begin D.Step(4802); goto B4802 end;
  B4802:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+186;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 4812;
    D.Enter(2,D.Frame^);
    Exit;
  B4812:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+7)] := v3;
    begin D.Step(4816); goto B4816 end;
  B4816:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := 1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    D.Words[D.Check(Int64(v2)+7)] := v4;
    begin D.Step(4824); goto B4824 end;
  B4824:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine43;
  label B4825, B4830, B4837, B4845;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      4825: goto B4825;
      4830: goto B4830;
      4837: goto B4837;
      4845: goto B4845;
    else D.Trap('invalid continuation') end;
  B4825:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (6));
    D.ResultWord(v3);
    PC := 4830;
    D.Enter(6,D.Frame^);
    Exit;
  B4830:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 = 1);
    if v4=0 then begin D.Step(4845); goto B4845 end else begin D.Step(4837); goto B4837 end;
  B4837:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := 1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    D.Words[D.Check(Int64(v2)+7)] := v4;
    begin D.Step(4845); goto B4845 end;
  B4845:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine44;
  label B4846, B4851, B4858, B4866;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      4846: goto B4846;
      4851: goto B4851;
      4858: goto B4858;
      4866: goto B4866;
    else D.Trap('invalid continuation') end;
  B4846:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (6));
    D.ResultWord(v3);
    PC := 4851;
    D.Enter(6,D.Frame^);
    Exit;
  B4851:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 = 1);
    if v4=0 then begin D.Step(4866); goto B4866 end else begin D.Step(4858); goto B4858 end;
  B4858:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := 1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    D.Words[D.Check(Int64(v2)+7)] := v4;
    begin D.Step(4866); goto B4866 end;
  B4866:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B4867, B4890, B4893, B4898, B4902, B4908, B4912, B4913, B4917, B4918, B4922, B4923, B4927, B4928, B4937, B4941, B4942, B4946, B4947, B4951, B4952, B4962, B4967, B4977, B4982, B4987, B4988, B4992, B4993, B4997, B4998, B5002, B5003, B5007, B5008, B5012, B5013, B5017, B5018, B5022, B5023, B5027, B5028, B5032, B5033, B5037, B5038, B5042, B5043, B5047, B5048, B5052, B5053, B5057, B5058, B5062, B5063, B5067, B5068, B5072, B5073, B5077, B5078, B5082, B5083, B5087, B5088, B5092, B5093, B5097, B5098, B5102, B5103, B5107, B5108, B5113, B5118, B5119, B5124, B5125, B5129, B5130, B5135, B5136, B5140, B5141, B5149, B5155, B5157, B5162, B5166, B5171, B5174, B5179, B5184, B5185;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      4867: goto B4867;
      4890: goto B4890;
      4893: goto B4893;
      4898: goto B4898;
      4902: goto B4902;
      4908: goto B4908;
      4912: goto B4912;
      4913: goto B4913;
      4917: goto B4917;
      4918: goto B4918;
      4922: goto B4922;
      4923: goto B4923;
      4927: goto B4927;
      4928: goto B4928;
      4937: goto B4937;
      4941: goto B4941;
      4942: goto B4942;
      4946: goto B4946;
      4947: goto B4947;
      4951: goto B4951;
      4952: goto B4952;
      4962: goto B4962;
      4967: goto B4967;
      4977: goto B4977;
      4982: goto B4982;
      4987: goto B4987;
      4988: goto B4988;
      4992: goto B4992;
      4993: goto B4993;
      4997: goto B4997;
      4998: goto B4998;
      5002: goto B5002;
      5003: goto B5003;
      5007: goto B5007;
      5008: goto B5008;
      5012: goto B5012;
      5013: goto B5013;
      5017: goto B5017;
      5018: goto B5018;
      5022: goto B5022;
      5023: goto B5023;
      5027: goto B5027;
      5028: goto B5028;
      5032: goto B5032;
      5033: goto B5033;
      5037: goto B5037;
      5038: goto B5038;
      5042: goto B5042;
      5043: goto B5043;
      5047: goto B5047;
      5048: goto B5048;
      5052: goto B5052;
      5053: goto B5053;
      5057: goto B5057;
      5058: goto B5058;
      5062: goto B5062;
      5063: goto B5063;
      5067: goto B5067;
      5068: goto B5068;
      5072: goto B5072;
      5073: goto B5073;
      5077: goto B5077;
      5078: goto B5078;
      5082: goto B5082;
      5083: goto B5083;
      5087: goto B5087;
      5088: goto B5088;
      5092: goto B5092;
      5093: goto B5093;
      5097: goto B5097;
      5098: goto B5098;
      5102: goto B5102;
      5103: goto B5103;
      5107: goto B5107;
      5108: goto B5108;
      5113: goto B5113;
      5118: goto B5118;
      5119: goto B5119;
      5124: goto B5124;
      5125: goto B5125;
      5129: goto B5129;
      5130: goto B5130;
      5135: goto B5135;
      5136: goto B5136;
      5140: goto B5140;
      5141: goto B5141;
      5149: goto B5149;
      5155: goto B5155;
      5157: goto B5157;
      5162: goto B5162;
      5166: goto B5166;
      5171: goto B5171;
      5174: goto B5174;
      5179: goto B5179;
      5184: goto B5184;
      5185: goto B5185;
    else D.Trap('invalid continuation') end;
  B4867:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+191;
    D.Words[D.Check(D.Frame^+6)] := v2;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    D.Words[D.Global(2)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := D.Words[D.Check(Int64(v7)+2)];
    v9 := Ord((v8>=0) and (v8<=74));
    D.ResultWord(v8);
    if v9=0 then begin D.Step(5185); goto B5185 end else begin D.Step(4890); goto B4890 end;
  B4890:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B4893:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (6));
    D.ResultWord(v3);
    PC := 4898;
    D.Enter(6,D.Frame^);
    Exit;
  B4898:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    D.ResultWord(v3);
    PC := 4902;
    D.Enter(3,D.Frame^);
    Exit;
  B4902:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.ReturnFrame();
    Exit;
  B4908:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 4912;
    D.Enter(43,D.Frame^);
    Exit;
  B4912:
    D.ReturnFrame();
    Exit;
  B4913:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 4917;
    D.Enter(44,D.Frame^);
    Exit;
  B4917:
    D.ReturnFrame();
    Exit;
  B4918:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 4922;
    D.Enter(42,D.Frame^);
    Exit;
  B4922:
    D.ReturnFrame();
    Exit;
  B4923:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 4927;
    D.Enter(24,D.Frame^);
    Exit;
  B4927:
    D.ReturnFrame();
    Exit;
  B4928:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(Int64(v2)+2)] := 1;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(Int64(v4)+7)] := 0;
    D.ReturnFrame();
    Exit;
  B4937:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 4941;
    D.Enter(26,D.Frame^);
    Exit;
  B4941:
    D.ReturnFrame();
    Exit;
  B4942:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 4946;
    D.Enter(27,D.Frame^);
    Exit;
  B4946:
    D.ReturnFrame();
    Exit;
  B4947:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 4951;
    D.Enter(28,D.Frame^);
    Exit;
  B4951:
    D.ReturnFrame();
    Exit;
  B4952:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := LongInt(Int64(v5) + (7));
    D.ResultWord(v3);
    D.ResultWord(v6);
    PC := 4962;
    D.Invoke(D.Target(5),16);
    Exit;
  B4962:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(Int64(v2)+2)] := 1;
    D.ReturnFrame();
    Exit;
  B4967:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := LongInt(Int64(v5) + (7));
    D.ResultWord(v3);
    D.ResultWord(v6);
    PC := 4977;
    D.Invoke(D.Target(5),17);
    Exit;
  B4977:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(Int64(v2)+2)] := 1;
    D.ReturnFrame();
    Exit;
  B4982:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (6));
    D.ResultWord(v3);
    PC := 4987;
    D.Enter(6,D.Frame^);
    Exit;
  B4987:
    D.ReturnFrame();
    Exit;
  B4988:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 4992;
    D.Enter(25,D.Frame^);
    Exit;
  B4992:
    D.ReturnFrame();
    Exit;
  B4993:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 4997;
    D.Enter(25,D.Frame^);
    Exit;
  B4997:
    D.ReturnFrame();
    Exit;
  B4998:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 5002;
    D.Enter(29,D.Frame^);
    Exit;
  B5002:
    D.ReturnFrame();
    Exit;
  B5003:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 5007;
    D.Enter(30,D.Frame^);
    Exit;
  B5007:
    D.ReturnFrame();
    Exit;
  B5008:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 5012;
    D.Enter(31,D.Frame^);
    Exit;
  B5012:
    D.ReturnFrame();
    Exit;
  B5013:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 5017;
    D.Enter(32,D.Frame^);
    Exit;
  B5017:
    D.ReturnFrame();
    Exit;
  B5018:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 5022;
    D.Enter(32,D.Frame^);
    Exit;
  B5022:
    D.ReturnFrame();
    Exit;
  B5023:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 5027;
    D.Enter(32,D.Frame^);
    Exit;
  B5027:
    D.ReturnFrame();
    Exit;
  B5028:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 5032;
    D.Enter(32,D.Frame^);
    Exit;
  B5032:
    D.ReturnFrame();
    Exit;
  B5033:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 5037;
    D.Enter(32,D.Frame^);
    Exit;
  B5037:
    D.ReturnFrame();
    Exit;
  B5038:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 5042;
    D.Enter(32,D.Frame^);
    Exit;
  B5042:
    D.ReturnFrame();
    Exit;
  B5043:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 5047;
    D.Enter(35,D.Frame^);
    Exit;
  B5047:
    D.ReturnFrame();
    Exit;
  B5048:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 5052;
    D.Enter(34,D.Frame^);
    Exit;
  B5052:
    D.ReturnFrame();
    Exit;
  B5053:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 5057;
    D.Enter(34,D.Frame^);
    Exit;
  B5057:
    D.ReturnFrame();
    Exit;
  B5058:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 5062;
    D.Enter(34,D.Frame^);
    Exit;
  B5062:
    D.ReturnFrame();
    Exit;
  B5063:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 5067;
    D.Enter(34,D.Frame^);
    Exit;
  B5067:
    D.ReturnFrame();
    Exit;
  B5068:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 5072;
    D.Enter(34,D.Frame^);
    Exit;
  B5072:
    D.ReturnFrame();
    Exit;
  B5073:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 5077;
    D.Enter(34,D.Frame^);
    Exit;
  B5077:
    D.ReturnFrame();
    Exit;
  B5078:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 5082;
    D.Enter(34,D.Frame^);
    Exit;
  B5082:
    D.ReturnFrame();
    Exit;
  B5083:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 5087;
    D.Enter(34,D.Frame^);
    Exit;
  B5087:
    D.ReturnFrame();
    Exit;
  B5088:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 5092;
    D.Enter(34,D.Frame^);
    Exit;
  B5092:
    D.ReturnFrame();
    Exit;
  B5093:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 5097;
    D.Enter(34,D.Frame^);
    Exit;
  B5097:
    D.ReturnFrame();
    Exit;
  B5098:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 5102;
    D.Enter(34,D.Frame^);
    Exit;
  B5102:
    D.ReturnFrame();
    Exit;
  B5103:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 5107;
    D.Enter(34,D.Frame^);
    Exit;
  B5107:
    D.ReturnFrame();
    Exit;
  B5108:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (5));
    D.ResultWord(v3);
    PC := 5113;
    D.Enter(6,D.Frame^);
    Exit;
  B5113:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (6));
    D.ResultWord(v3);
    PC := 5118;
    D.Enter(6,D.Frame^);
    Exit;
  B5118:
    D.ReturnFrame();
    Exit;
  B5119:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (5));
    D.ResultWord(v3);
    PC := 5124;
    D.Enter(6,D.Frame^);
    Exit;
  B5124:
    D.ReturnFrame();
    Exit;
  B5125:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 5129;
    D.Enter(36,D.Frame^);
    Exit;
  B5129:
    D.ReturnFrame();
    Exit;
  B5130:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (5));
    D.ResultWord(v3);
    PC := 5135;
    D.Enter(6,D.Frame^);
    Exit;
  B5135:
    D.ReturnFrame();
    Exit;
  B5136:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 5140;
    D.Enter(39,D.Frame^);
    Exit;
  B5140:
    D.ReturnFrame();
    Exit;
  B5141:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := Ord(v4 = 3);
    if v5=0 then begin D.Step(5157); goto B5157 end else begin D.Step(5149); goto B5149 end;
  B5149:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 5155;
    D.Enter(40,D.Frame^);
    Exit;
  B5155:
    begin D.Step(5162); goto B5162 end;
  B5157:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (5));
    D.ResultWord(v3);
    PC := 5162;
    D.Enter(6,D.Frame^);
    Exit;
  B5162:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    begin D.Step(5166); goto B5166 end;
  B5166:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin PC := 5197; Exit end else begin D.Step(5171); goto B5171 end;
  B5171:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 5174;
    D.Enter(41,D.Frame^);
    Exit;
  B5174:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(5166); goto B5166 end;
  B5179:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 5184;
    D.Enter(40,D.Frame^);
    Exit;
  B5184:
    D.ReturnFrame();
    Exit;
  B5185:
    v1 := D.Argument();
    begin PC := 5186; Exit end;
  end;
  procedure Routine6_1;
  label B5186, B5197;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      5186: goto B5186;
      5197: goto B5197;
    else D.Trap('invalid continuation') end;
  B5186:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Pool()+2;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 5197;
    D.Enter(2,D.Frame^);
    Exit;
  B5197:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine46;
  label B5198, B5211, B5214, B5219, B5226, B5236, B5239, B5244, B5250, B5260, B5264, B5267, B5273, B5277, B5280, B5285, B5288, B5293, B5297, B5302, B5307, B5310, B5315, B5319, B5324;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      5198: goto B5198;
      5211: goto B5211;
      5214: goto B5214;
      5219: goto B5219;
      5226: goto B5226;
      5236: goto B5236;
      5239: goto B5239;
      5244: goto B5244;
      5250: goto B5250;
      5260: goto B5260;
      5264: goto B5264;
      5267: goto B5267;
      5273: goto B5273;
      5277: goto B5277;
      5280: goto B5280;
      5285: goto B5285;
      5288: goto B5288;
      5293: goto B5293;
      5297: goto B5297;
      5302: goto B5302;
      5307: goto B5307;
      5310: goto B5310;
      5315: goto B5315;
      5319: goto B5319;
      5324: goto B5324;
    else D.Trap('invalid continuation') end;
  B5198:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (4));
    D.ResultWord(v3);
    PC := 5211;
    D.Enter(6,D.Frame^);
    Exit;
  B5211:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(5214); goto B5214 end;
  B5214:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(5307); goto B5307 end else begin D.Step(5219); goto B5219 end;
  B5219:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 <> 75);
    if v3=0 then begin D.Step(5236); goto B5236 end else begin D.Step(5226); goto B5226 end;
  B5226:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 5236;
    D.Enter(2,D.Frame^);
    Exit;
  B5236:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(5239); goto B5239 end;
  B5239:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(5285); goto B5285 end else begin D.Step(5244); goto B5244 end;
  B5244:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 <> 11);
    if v3=0 then begin D.Step(5260); goto B5260 end else begin D.Step(5250); goto B5250 end;
  B5250:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 5260;
    D.Enter(2,D.Frame^);
    Exit;
  B5260:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (5));
    D.ResultWord(v2);
    PC := 5264;
    D.Enter(6,D.Frame^);
    Exit;
  B5264:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    PC := 5267;
    D.Enter(3,D.Frame^);
    Exit;
  B5267:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(5280); goto B5280 end else begin D.Step(5273); goto B5273 end;
  B5273:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (6));
    D.ResultWord(v2);
    PC := 5277;
    D.Enter(6,D.Frame^);
    Exit;
  B5277:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.ResultWord(v2);
    PC := 5280;
    D.Enter(3,D.Frame^);
    Exit;
  B5280:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(5239); goto B5239 end;
  B5285:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(5288); goto B5288 end;
  B5288:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(5302); goto B5302 end else begin D.Step(5293); goto B5293 end;
  B5293:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 5297;
    D.Enter(45,D.Frame^);
    Exit;
  B5297:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(5288); goto B5288 end;
  B5302:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(5214); goto B5214 end;
  B5307:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(5310); goto B5310 end;
  B5310:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(5324); goto B5324 end else begin D.Step(5315); goto B5315 end;
  B5315:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 5319;
    D.Enter(45,D.Frame^);
    Exit;
  B5319:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(5310); goto B5310 end;
  B5324:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine47;
  label B5325, B5338, B5350, B5357, B5363, B5368, B5377, B5382, B5387, B5391, B5396, B5403, B5407, B5409, B5416, B5420, B5422, B5432, B5437, B5440, B5445, B5449, B5454;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      5325: goto B5325;
      5338: goto B5338;
      5350: goto B5350;
      5357: goto B5357;
      5363: goto B5363;
      5368: goto B5368;
      5377: goto B5377;
      5382: goto B5382;
      5387: goto B5387;
      5391: goto B5391;
      5396: goto B5396;
      5403: goto B5403;
      5407: goto B5407;
      5409: goto B5409;
      5416: goto B5416;
      5420: goto B5420;
      5422: goto B5422;
      5432: goto B5432;
      5437: goto B5437;
      5440: goto B5440;
      5445: goto B5445;
      5449: goto B5449;
      5454: goto B5454;
    else D.Trap('invalid continuation') end;
  B5325:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := Ord(v5 <> 3);
    if v6=0 then begin D.Step(5350); goto B5350 end else begin D.Step(5338); goto B5338 end;
  B5338:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Pool()+266;
    v5 := -(1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(16);
    D.ResultWord(2147483520);
    D.ResultWord(v5);
    PC := 5350;
    D.Enter(2,D.Frame^);
    Exit;
  B5350:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.ResultWord(v4);
    PC := 5357;
    D.Invoke(D.Target(5),15);
    Exit;
  B5357:
    v1 := D.Argument();
    if (v1<0) or (v1>7) then D.Trap('range');
    D.Words[D.Check(D.Frame^+5)] := v1;
    if v1=0 then begin D.Step(5377); goto B5377 end else begin D.Step(5363); goto B5363 end;
  B5363:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 1);
    if v2=0 then begin D.Step(5377); goto B5377 end else begin D.Step(5368); goto B5368 end;
  B5368:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+271;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(12);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 5377;
    D.Enter(2,D.Frame^);
    Exit;
  B5377:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := LongInt(Int64(v2) + (5));
    D.ResultWord(v3);
    PC := 5382;
    D.Enter(6,D.Frame^);
    Exit;
  B5382:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := LongInt(Int64(v2) + (6));
    D.ResultWord(v3);
    PC := 5387;
    D.Enter(6,D.Frame^);
    Exit;
  B5387:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    begin D.Step(5391); goto B5391 end;
  B5391:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(5437); goto B5437 end else begin D.Step(5396); goto B5396 end;
  B5396:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 79);
    if v3=0 then begin D.Step(5409); goto B5409 end else begin D.Step(5403); goto B5403 end;
  B5403:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (4));
    D.ResultWord(v2);
    PC := 5407;
    D.Enter(6,D.Frame^);
    Exit;
  B5407:
    begin D.Step(5432); goto B5432 end;
  B5409:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 52);
    if v3=0 then begin D.Step(5422); goto B5422 end else begin D.Step(5416); goto B5416 end;
  B5416:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (6));
    D.ResultWord(v2);
    PC := 5420;
    D.Enter(6,D.Frame^);
    Exit;
  B5420:
    begin D.Step(5432); goto B5432 end;
  B5422:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 5432;
    D.Enter(2,D.Frame^);
    Exit;
  B5432:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(5391); goto B5391 end;
  B5437:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(5440); goto B5440 end;
  B5440:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(5454); goto B5454 end else begin D.Step(5445); goto B5445 end;
  B5445:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    PC := 5449;
    D.Enter(45,D.Frame^);
    Exit;
  B5449:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(5440); goto B5440 end;
  B5454:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine48;
  label B5455, B5466, B5474, B5477, B5478, B5482, B5485, B5490, B5494, B5499, B5505, B5508, B5513, B5517, B5522, B5526, B5527, B5530, B5535, B5539, B5544;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      5455: goto B5455;
      5466: goto B5466;
      5474: goto B5474;
      5477: goto B5477;
      5478: goto B5478;
      5482: goto B5482;
      5485: goto B5485;
      5490: goto B5490;
      5494: goto B5494;
      5499: goto B5499;
      5505: goto B5505;
      5508: goto B5508;
      5513: goto B5513;
      5517: goto B5517;
      5522: goto B5522;
      5526: goto B5526;
      5527: goto B5527;
      5530: goto B5530;
      5535: goto B5535;
      5539: goto B5539;
      5544: goto B5544;
    else D.Trap('invalid continuation') end;
  B5455:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v3 <> 2147483520);
    if v4=0 then begin D.Step(5499); goto B5499 end else begin D.Step(5466); goto B5466 end;
  B5466:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 = 73);
    if v4=0 then begin D.Step(5478); goto B5478 end else begin D.Step(5474); goto B5474 end;
  B5474:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 5477;
    D.Enter(47,D.Frame^);
    Exit;
  B5477:
    D.ReturnFrame();
    Exit;
  B5478:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (5));
    D.ResultWord(v2);
    PC := 5482;
    D.Enter(6,D.Frame^);
    Exit;
  B5482:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(5485); goto B5485 end;
  B5485:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(5544); goto B5544 end else begin D.Step(5490); goto B5490 end;
  B5490:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 5494;
    D.Enter(45,D.Frame^);
    Exit;
  B5494:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(5485); goto B5485 end;
  B5499:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(5527); goto B5527 end else begin D.Step(5505); goto B5505 end;
  B5505:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(5508); goto B5508 end;
  B5508:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(5522); goto B5522 end else begin D.Step(5513); goto B5513 end;
  B5513:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 5517;
    D.Enter(45,D.Frame^);
    Exit;
  B5517:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(5508); goto B5508 end;
  B5522:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (6));
    D.ResultWord(v2);
    PC := 5526;
    D.Enter(6,D.Frame^);
    Exit;
  B5526:
    D.ReturnFrame();
    Exit;
  B5527:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(5530); goto B5530 end;
  B5530:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(5544); goto B5544 end else begin D.Step(5535); goto B5535 end;
  B5535:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 5539;
    D.Enter(45,D.Frame^);
    Exit;
  B5539:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(5530); goto B5530 end;
  B5544:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine45;
  label B5545, B5570, B5573, B5577, B5583, B5587, B5592, B5611, B5616, B5620, B5625, B5633, B5637, B5638, B5642, B5648, B5652, B5657, B5662, B5667, B5668, B5676, B5682, B5684, B5689, B5693, B5699, B5702, B5707, B5712, B5720, B5733, B5742, B5750, B5756, B5760, B5766, B5770, B5775, B5779, B5784, B5788, B5793, B5797, B5803, B5807, B5812, B5816, B5817, B5821, B5822, B5829, B5834, B5839, B5844, B5849, B5850, B5855, B5860, B5861, B5866, B5874, B5879, B5880, B5885, B5892, B5897, B5898, B5903, B5911, B5922, B5929, B5939, B5945, B5950, B5957, B5962, B5963, B5970, B5975, B5976, B5984, B5990, B5992, B5997, B6002, B6009, B6014, B6015, B6023, B6029, B6031, B6036, B6041, B6042, B6050;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      5545: goto B5545;
      5570: goto B5570;
      5573: goto B5573;
      5577: goto B5577;
      5583: goto B5583;
      5587: goto B5587;
      5592: goto B5592;
      5611: goto B5611;
      5616: goto B5616;
      5620: goto B5620;
      5625: goto B5625;
      5633: goto B5633;
      5637: goto B5637;
      5638: goto B5638;
      5642: goto B5642;
      5648: goto B5648;
      5652: goto B5652;
      5657: goto B5657;
      5662: goto B5662;
      5667: goto B5667;
      5668: goto B5668;
      5676: goto B5676;
      5682: goto B5682;
      5684: goto B5684;
      5689: goto B5689;
      5693: goto B5693;
      5699: goto B5699;
      5702: goto B5702;
      5707: goto B5707;
      5712: goto B5712;
      5720: goto B5720;
      5733: goto B5733;
      5742: goto B5742;
      5750: goto B5750;
      5756: goto B5756;
      5760: goto B5760;
      5766: goto B5766;
      5770: goto B5770;
      5775: goto B5775;
      5779: goto B5779;
      5784: goto B5784;
      5788: goto B5788;
      5793: goto B5793;
      5797: goto B5797;
      5803: goto B5803;
      5807: goto B5807;
      5812: goto B5812;
      5816: goto B5816;
      5817: goto B5817;
      5821: goto B5821;
      5822: goto B5822;
      5829: goto B5829;
      5834: goto B5834;
      5839: goto B5839;
      5844: goto B5844;
      5849: goto B5849;
      5850: goto B5850;
      5855: goto B5855;
      5860: goto B5860;
      5861: goto B5861;
      5866: goto B5866;
      5874: goto B5874;
      5879: goto B5879;
      5880: goto B5880;
      5885: goto B5885;
      5892: goto B5892;
      5897: goto B5897;
      5898: goto B5898;
      5903: goto B5903;
      5911: goto B5911;
      5922: goto B5922;
      5929: goto B5929;
      5939: goto B5939;
      5945: goto B5945;
      5950: goto B5950;
      5957: goto B5957;
      5962: goto B5962;
      5963: goto B5963;
      5970: goto B5970;
      5975: goto B5975;
      5976: goto B5976;
      5984: goto B5984;
      5990: goto B5990;
      5992: goto B5992;
      5997: goto B5997;
      6002: goto B6002;
      6009: goto B6009;
      6014: goto B6014;
      6015: goto B6015;
      6023: goto B6023;
      6029: goto B6029;
      6031: goto B6031;
      6036: goto B6036;
      6041: goto B6041;
      6042: goto B6042;
      6050: goto B6050;
    else D.Trap('invalid continuation') end;
  B5545:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+279;
    D.Words[D.Check(D.Frame^+7)] := v2;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    D.Words[D.Global(2)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := D.Words[D.Check(Int64(v7)+2)];
    v9 := LongInt(Int64(v8) - (4));
    v10 := Ord((v9>=0) and (v9<=88));
    D.ResultWord(v9);
    if v10=0 then begin PC := 6126; Exit end else begin D.Step(5570); goto B5570 end;
  B5570:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B5573:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    begin D.Step(5577); goto B5577 end;
  B5577:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin PC := 6138; Exit end else begin D.Step(5583); goto B5583 end;
  B5583:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 5587;
    D.Enter(45,D.Frame^);
    Exit;
  B5587:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(5577); goto B5577 end;
  B5592:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v2)+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.Words[D.Global(3)] := v5;
    v6 := D.Global(4);
    Inc(D.Words[D.Check(v6)],1);
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := -(1);
    D.Words[D.Check(Int64(v8)+7)] := v9;
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.Words[D.Check(Int64(v10)+0)];
    v12 := D.Words[D.Check(Int64(v11)+4)];
    D.Words[D.Check(D.Frame^+5)] := v12;
    begin D.Step(5611); goto B5611 end;
  B5611:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(5625); goto B5625 end else begin D.Step(5616); goto B5616 end;
  B5616:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 5620;
    D.Enter(45,D.Frame^);
    Exit;
  B5620:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(5611); goto B5611 end;
  B5625:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    D.Words[D.Global(3)] := v3;
    v4 := D.Global(4);
    Dec(D.Words[D.Check(v4)],1);
    D.ReturnFrame();
    Exit;
  B5633:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 5637;
    D.Enter(16,D.Frame^);
    Exit;
  B5637:
    D.ReturnFrame();
    Exit;
  B5638:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    begin D.Step(5642); goto B5642 end;
  B5642:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin PC := 6138; Exit end else begin D.Step(5648); goto B5648 end;
  B5648:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 5652;
    D.Enter(45,D.Frame^);
    Exit;
  B5652:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(5642); goto B5642 end;
  B5657:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (5));
    D.ResultWord(v3);
    PC := 5662;
    D.Enter(6,D.Frame^);
    Exit;
  B5662:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (6));
    D.ResultWord(v3);
    PC := 5667;
    D.Enter(6,D.Frame^);
    Exit;
  B5667:
    D.ReturnFrame();
    Exit;
  B5668:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := Ord(v4 = 3);
    if v5=0 then begin D.Step(5684); goto B5684 end else begin D.Step(5676); goto B5676 end;
  B5676:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 5682;
    D.Enter(40,D.Frame^);
    Exit;
  B5682:
    begin D.Step(5689); goto B5689 end;
  B5684:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (5));
    D.ResultWord(v3);
    PC := 5689;
    D.Enter(6,D.Frame^);
    Exit;
  B5689:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    begin D.Step(5693); goto B5693 end;
  B5693:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin PC := 6138; Exit end else begin D.Step(5699); goto B5699 end;
  B5699:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 5702;
    D.Enter(41,D.Frame^);
    Exit;
  B5702:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(5693); goto B5693 end;
  B5707:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (4));
    D.ResultWord(v3);
    PC := 5712;
    D.Enter(6,D.Frame^);
    Exit;
  B5712:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := Ord(v4 = 1);
    if v5=0 then begin D.Step(5775); goto B5775 end else begin D.Step(5720); goto B5720 end;
  B5720:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := LongInt(Int64(v6) + (4));
    D.ResultWord(v7);
    D.ResultWord(9);
    PC := 5733;
    D.Invoke(D.Target(2),9);
    Exit;
  B5733:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(Int64(v2)+2)] := 72;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(5750); goto B5750 end else begin D.Step(5742); goto B5742 end;
  B5742:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    D.Words[D.Check(Int64(v2)+4)] := v5;
    begin D.Step(5756); goto B5756 end;
  B5750:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    D.Words[D.Check(Int64(v2)+4)] := v5;
    begin D.Step(5756); goto B5756 end;
  B5756:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    begin D.Step(5760); goto B5760 end;
  B5760:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin PC := 6138; Exit end else begin D.Step(5766); goto B5766 end;
  B5766:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 5770;
    D.Enter(45,D.Frame^);
    Exit;
  B5770:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(5760); goto B5760 end;
  B5775:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    begin D.Step(5779); goto B5779 end;
  B5779:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(5793); goto B5793 end else begin D.Step(5784); goto B5784 end;
  B5784:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 5788;
    D.Enter(45,D.Frame^);
    Exit;
  B5788:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(5779); goto B5779 end;
  B5793:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    begin D.Step(5797); goto B5797 end;
  B5797:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin PC := 6138; Exit end else begin D.Step(5803); goto B5803 end;
  B5803:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 5807;
    D.Enter(45,D.Frame^);
    Exit;
  B5807:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(5797); goto B5797 end;
  B5812:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 5816;
    D.Enter(46,D.Frame^);
    Exit;
  B5816:
    D.ReturnFrame();
    Exit;
  B5817:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 5821;
    D.Enter(48,D.Frame^);
    Exit;
  B5821:
    D.ReturnFrame();
    Exit;
  B5822:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := Ord(v3 <> 2147483520);
    if v4=0 then begin D.Step(5834); goto B5834 end else begin D.Step(5829); goto B5829 end;
  B5829:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (4));
    D.ResultWord(v3);
    PC := 5834;
    D.Enter(6,D.Frame^);
    Exit;
  B5834:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(Int64(v2)+3)] := 2147483520;
    D.ReturnFrame();
    Exit;
  B5839:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (5));
    D.ResultWord(v3);
    PC := 5844;
    D.Enter(6,D.Frame^);
    Exit;
  B5844:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (6));
    D.ResultWord(v3);
    PC := 5849;
    D.Enter(6,D.Frame^);
    Exit;
  B5849:
    D.ReturnFrame();
    Exit;
  B5850:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (5));
    D.ResultWord(v3);
    PC := 5855;
    D.Enter(6,D.Frame^);
    Exit;
  B5855:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (6));
    D.ResultWord(v3);
    PC := 5860;
    D.Enter(6,D.Frame^);
    Exit;
  B5860:
    D.ReturnFrame();
    Exit;
  B5861:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (5));
    D.ResultWord(v3);
    PC := 5866;
    D.Enter(6,D.Frame^);
    Exit;
  B5866:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := Ord(v3 <> 2147483520);
    if v4=0 then begin PC := 6138; Exit end else begin D.Step(5874); goto B5874 end;
  B5874:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (6));
    D.ResultWord(v3);
    PC := 5879;
    D.Enter(6,D.Frame^);
    Exit;
  B5879:
    D.ReturnFrame();
    Exit;
  B5880:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (5));
    D.ResultWord(v3);
    PC := 5885;
    D.Enter(6,D.Frame^);
    Exit;
  B5885:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := Ord(v3 <> 2147483520);
    if v4=0 then begin PC := 6138; Exit end else begin D.Step(5892); goto B5892 end;
  B5892:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (6));
    D.ResultWord(v3);
    PC := 5897;
    D.Enter(6,D.Frame^);
    Exit;
  B5897:
    D.ReturnFrame();
    Exit;
  B5898:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (5));
    D.ResultWord(v3);
    PC := 5903;
    D.Enter(6,D.Frame^);
    Exit;
  B5903:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := Ord(v4 <> 1);
    if v5=0 then begin D.Step(5922); goto B5922 end else begin D.Step(5911); goto B5911 end;
  B5911:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Pool()+2;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 5922;
    D.Enter(2,D.Frame^);
    Exit;
  B5922:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(5939); goto B5939 end else begin D.Step(5929); goto B5929 end;
  B5929:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Pool()+275;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(15);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 5939;
    D.Enter(2,D.Frame^);
    Exit;
  B5939:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(Int64(v2)+2)] := 84;
    D.ReturnFrame();
    Exit;
  B5945:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (5));
    D.ResultWord(v3);
    PC := 5950;
    D.Enter(6,D.Frame^);
    Exit;
  B5950:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := Ord(v3 <> 2147483520);
    if v4=0 then begin PC := 6138; Exit end else begin D.Step(5957); goto B5957 end;
  B5957:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (6));
    D.ResultWord(v3);
    PC := 5962;
    D.Enter(6,D.Frame^);
    Exit;
  B5962:
    D.ReturnFrame();
    Exit;
  B5963:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := Ord(v3 <> 2147483520);
    if v4=0 then begin PC := 6138; Exit end else begin D.Step(5970); goto B5970 end;
  B5970:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (6));
    D.ResultWord(v3);
    PC := 5975;
    D.Enter(6,D.Frame^);
    Exit;
  B5975:
    D.ReturnFrame();
    Exit;
  B5976:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := Ord(v4 = 3);
    if v5=0 then begin D.Step(5992); goto B5992 end else begin D.Step(5984); goto B5984 end;
  B5984:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 5990;
    D.Enter(40,D.Frame^);
    Exit;
  B5990:
    begin D.Step(5997); goto B5997 end;
  B5992:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (4));
    D.ResultWord(v3);
    PC := 5997;
    D.Enter(6,D.Frame^);
    Exit;
  B5997:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (5));
    D.ResultWord(v3);
    PC := 6002;
    D.Enter(6,D.Frame^);
    Exit;
  B6002:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := Ord(v3 <> 2147483520);
    if v4=0 then begin PC := 6138; Exit end else begin D.Step(6009); goto B6009 end;
  B6009:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (6));
    D.ResultWord(v3);
    PC := 6014;
    D.Enter(6,D.Frame^);
    Exit;
  B6014:
    D.ReturnFrame();
    Exit;
  B6015:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := Ord(v4 = 3);
    if v5=0 then begin D.Step(6031); goto B6031 end else begin D.Step(6023); goto B6023 end;
  B6023:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 6029;
    D.Enter(40,D.Frame^);
    Exit;
  B6029:
    begin D.Step(6036); goto B6036 end;
  B6031:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (4));
    D.ResultWord(v3);
    PC := 6036;
    D.Enter(6,D.Frame^);
    Exit;
  B6036:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (5));
    D.ResultWord(v3);
    PC := 6041;
    D.Enter(6,D.Frame^);
    Exit;
  B6041:
    D.ReturnFrame();
    Exit;
  B6042:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := Ord(v4 = 3);
    if v5=0 then begin PC := 6058; Exit end else begin D.Step(6050); goto B6050 end;
  B6050:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 6056;
    D.Enter(40,D.Frame^);
    Exit;
  end;
  procedure Routine45_1;
  label B6056, B6058, B6063, B6068, B6073, B6074, B6077, B6078, B6081, B6082, B6085, B6086, B6090, B6091, B6095, B6096, B6100, B6101, B6105, B6106, B6109, B6110, B6113, B6114, B6117, B6118, B6121, B6122, B6125, B6126, B6127, B6138;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      6056: goto B6056;
      6058: goto B6058;
      6063: goto B6063;
      6068: goto B6068;
      6073: goto B6073;
      6074: goto B6074;
      6077: goto B6077;
      6078: goto B6078;
      6081: goto B6081;
      6082: goto B6082;
      6085: goto B6085;
      6086: goto B6086;
      6090: goto B6090;
      6091: goto B6091;
      6095: goto B6095;
      6096: goto B6096;
      6100: goto B6100;
      6101: goto B6101;
      6105: goto B6105;
      6106: goto B6106;
      6109: goto B6109;
      6110: goto B6110;
      6113: goto B6113;
      6114: goto B6114;
      6117: goto B6117;
      6118: goto B6118;
      6121: goto B6121;
      6122: goto B6122;
      6125: goto B6125;
      6126: goto B6126;
      6127: goto B6127;
      6138: goto B6138;
    else D.Trap('invalid continuation') end;
  B6056:
    begin D.Step(6063); goto B6063 end;
  B6058:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (4));
    D.ResultWord(v3);
    PC := 6063;
    D.Enter(6,D.Frame^);
    Exit;
  B6063:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (5));
    D.ResultWord(v3);
    PC := 6068;
    D.Enter(6,D.Frame^);
    Exit;
  B6068:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (6));
    D.ResultWord(v3);
    PC := 6073;
    D.Enter(6,D.Frame^);
    Exit;
  B6073:
    D.ReturnFrame();
    Exit;
  B6074:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 6077;
    D.Enter(15,D.Frame^);
    Exit;
  B6077:
    D.ReturnFrame();
    Exit;
  B6078:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 6081;
    D.Enter(5,D.Frame^);
    Exit;
  B6081:
    D.ReturnFrame();
    Exit;
  B6082:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 6085;
    D.Enter(7,D.Frame^);
    Exit;
  B6085:
    D.ReturnFrame();
    Exit;
  B6086:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 6090;
    D.Enter(19,D.Frame^);
    Exit;
  B6090:
    D.ReturnFrame();
    Exit;
  B6091:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 6095;
    D.Enter(17,D.Frame^);
    Exit;
  B6095:
    D.ReturnFrame();
    Exit;
  B6096:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 6100;
    D.Enter(17,D.Frame^);
    Exit;
  B6100:
    D.ReturnFrame();
    Exit;
  B6101:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 6105;
    D.Enter(21,D.Frame^);
    Exit;
  B6105:
    D.ReturnFrame();
    Exit;
  B6106:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 6109;
    D.Enter(9,D.Frame^);
    Exit;
  B6109:
    D.ReturnFrame();
    Exit;
  B6110:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 6113;
    D.Enter(10,D.Frame^);
    Exit;
  B6113:
    D.ReturnFrame();
    Exit;
  B6114:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 6117;
    D.Enter(9,D.Frame^);
    Exit;
  B6117:
    D.ReturnFrame();
    Exit;
  B6118:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 6121;
    D.Enter(10,D.Frame^);
    Exit;
  B6121:
    D.ReturnFrame();
    Exit;
  B6122:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 6125;
    D.Enter(14,D.Frame^);
    Exit;
  B6125:
    D.ReturnFrame();
    Exit;
  B6126:
    v1 := D.Argument();
    begin D.Step(6127); goto B6127 end;
  B6127:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Pool()+2;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 6138;
    D.Enter(2,D.Frame^);
    Exit;
  B6138:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B6139, B6151, B6154, B6170, B6175, B6179, B6184;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      6139: goto B6139;
      6151: goto B6151;
      6154: goto B6154;
      6170: goto B6170;
      6175: goto B6175;
      6179: goto B6179;
      6184: goto B6184;
    else D.Trap('invalid continuation') end;
  B6139:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 <> 70);
    if v4=0 then begin D.Step(6154); goto B6154 end else begin D.Step(6151); goto B6151 end;
  B6151:
    D.Trap('TRAP 72');
    Exit;
  B6154:
    D.Words[D.Global(3)] := 2147483520;
    v1 := -(1);
    D.Words[D.Global(4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v2)+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(3)] := v4;
    v5 := D.Global(4);
    Inc(D.Words[D.Check(v5)],1);
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+4)];
    D.Words[D.Check(D.Frame^+5)] := v7;
    begin D.Step(6170); goto B6170 end;
  B6170:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(6184); goto B6184 end else begin D.Step(6175); goto B6175 end;
  B6175:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 6179;
    D.Enter(45,D.Frame^);
    Exit;
  B6179:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(6170); goto B6170 end;
  B6184:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.Words[D.Global(3)] := v2;
    v3 := D.Global(4);
    Dec(D.Words[D.Check(v3)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B6191;
  begin
    case PC of
      6191: goto B6191;
    else D.Trap('invalid continuation') end;
  B6191:
    D.Words[D.Global(3)] := 2147483520;
    D.Words[D.Global(2)] := 0;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    196..221: Routine2;
    224..241: Routine3;
    242..454: Routine4;
    456..511: Routine5;
    562..823: Routine7;
    824..830: Routine8;
    905..981: Routine9;
    984..1057: Routine11;
    1092..1143: Routine13;
    1144..1235: Routine12;
    1236..1246: Routine10;
    1250..1553: Routine14;
    1554..1566: Routine15;
    1614..1632: Routine16;
    1637..1732: Routine18;
    1739..1810: Routine17;
    1813..1872: Routine20;
    1873..2000: Routine19;
    2003..2096: Routine21;
    2099..2134: Routine22;
    2136..2167: Routine23;
    2168..2196: Routine24;
    2205..2232: Routine25;
    2236..2303: Routine26;
    2310..2358: Routine27;
    2365..2446: Routine28;
    2457..2506: Routine29;
    2510..2562: Routine30;
    2566..2620: Routine31;
    2624..2829: Routine32;
    2833..2925: Routine33;
    2926..3674: Routine34;
    3694..3752: Routine34_1;
    3756..3781: Routine35;
    3794..3807: Routine36;
    3816..4051: Routine37;
    4058..4221: Routine38;
    4225..4284: Routine39;
    4285..4736: Routine40;
    4737..4759: Routine41;
    4760..4824: Routine42;
    4825..4845: Routine43;
    4846..4866: Routine44;
    4867..5185: Routine6;
    5186..5197: Routine6_1;
    5198..5324: Routine46;
    5325..5454: Routine47;
    5455..5544: Routine48;
    5545..6050: Routine45;
    6056..6138: Routine45_1;
    6139..6184: Routine1;
    6191..6191: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

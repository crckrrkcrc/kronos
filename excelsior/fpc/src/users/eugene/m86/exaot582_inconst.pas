unit ExAot582_inConst;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from m86/inConst.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init582(var Image: TCodeModule);
procedure Run582(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init582(var Image: TCodeModule);
  const DataBytes: array[0..2471] of Byte = (
    105,110,67,111,110,115,116,0,101,114,114,111,114,32,105,110,32,99,111,109,112,105,108,101,114,0,0,0,109,117,115,116,
    32,98,101,32,99,111,110,115,116,97,110,116,0,0,0,0,77,73,78,58,32,105,108,108,101,103,97,108,32,116,121,112,
    101,0,0,0,54,2,0,0,139,2,0,0,139,2,0,0,139,2,0,0,139,2,0,0,119,2,0,0,79,2,0,0,
    134,2,0,0,89,2,0,0,104,2,0,0,83,2,0,0,139,2,0,0,139,2,0,0,139,2,0,0,139,2,0,0,
    139,2,0,0,139,2,0,0,139,2,0,0,139,2,0,0,139,2,0,0,139,2,0,0,139,2,0,0,139,2,0,0,
    139,2,0,0,139,2,0,0,139,2,0,0,139,2,0,0,139,2,0,0,139,2,0,0,139,2,0,0,139,2,0,0,
    139,2,0,0,139,2,0,0,139,2,0,0,139,2,0,0,139,2,0,0,139,2,0,0,139,2,0,0,139,2,0,0,
    139,2,0,0,139,2,0,0,139,2,0,0,139,2,0,0,139,2,0,0,139,2,0,0,139,2,0,0,139,2,0,0,
    139,2,0,0,139,2,0,0,139,2,0,0,139,2,0,0,139,2,0,0,139,2,0,0,139,2,0,0,139,2,0,0,
    139,2,0,0,139,2,0,0,139,2,0,0,139,2,0,0,59,2,0,0,64,2,0,0,139,2,0,0,139,2,0,0,
    139,2,0,0,69,2,0,0,74,2,0,0,77,65,88,58,32,105,108,108,101,103,97,108,32,116,121,112,101,0,0,0,
    186,2,0,0,17,3,0,0,17,3,0,0,17,3,0,0,17,3,0,0,222,2,0,0,211,2,0,0,11,3,0,0,
    237,2,0,0,252,2,0,0,215,2,0,0,17,3,0,0,17,3,0,0,17,3,0,0,17,3,0,0,17,3,0,0,
    17,3,0,0,17,3,0,0,17,3,0,0,17,3,0,0,17,3,0,0,17,3,0,0,17,3,0,0,17,3,0,0,
    17,3,0,0,17,3,0,0,17,3,0,0,17,3,0,0,17,3,0,0,17,3,0,0,17,3,0,0,17,3,0,0,
    17,3,0,0,17,3,0,0,17,3,0,0,17,3,0,0,17,3,0,0,17,3,0,0,17,3,0,0,17,3,0,0,
    17,3,0,0,17,3,0,0,17,3,0,0,17,3,0,0,17,3,0,0,17,3,0,0,17,3,0,0,17,3,0,0,
    17,3,0,0,17,3,0,0,17,3,0,0,17,3,0,0,17,3,0,0,17,3,0,0,17,3,0,0,17,3,0,0,
    17,3,0,0,17,3,0,0,17,3,0,0,191,2,0,0,196,2,0,0,17,3,0,0,17,3,0,0,17,3,0,0,
    201,2,0,0,206,2,0,0,157,4,0,0,207,4,0,0,147,4,0,0,207,4,0,0,207,4,0,0,207,4,0,0,
    207,4,0,0,58,4,0,0,103,4,0,0,107,4,0,0,73,4,0,0,88,4,0,0,111,4,0,0,119,4,0,0,
    178,4,0,0,170,4,0,0,127,4,0,0,135,4,0,0,139,4,0,0,162,4,0,0,174,4,0,0,131,4,0,0,
    143,4,0,0,166,4,0,0,115,4,0,0,123,4,0,0,207,4,0,0,207,4,0,0,207,4,0,0,207,4,0,0,
    207,4,0,0,207,4,0,0,197,4,0,0,207,4,0,0,207,4,0,0,207,4,0,0,207,4,0,0,207,4,0,0,
    202,4,0,0,207,4,0,0,207,4,0,0,207,4,0,0,207,4,0,0,207,4,0,0,207,4,0,0,207,4,0,0,
    207,4,0,0,207,4,0,0,207,4,0,0,207,4,0,0,207,4,0,0,207,4,0,0,207,4,0,0,207,4,0,0,
    207,4,0,0,207,4,0,0,207,4,0,0,207,4,0,0,207,4,0,0,207,4,0,0,207,4,0,0,187,4,0,0,
    182,4,0,0,207,4,0,0,207,4,0,0,207,4,0,0,192,4,0,0,152,4,0,0,109,117,115,116,32,98,101,32,
    99,111,110,115,116,97,110,116,0,0,0,0,72,73,71,72,58,32,105,108,108,101,103,97,108,32,116,121,112,101,0,0,
    72,11,0,0,87,11,0,0,87,11,0,0,87,11,0,0,87,11,0,0,79,11,0,0,131,11,0,0,146,11,0,0,
    146,11,0,0,146,11,0,0,146,11,0,0,138,11,0,0,72,73,71,72,58,32,105,108,108,101,103,97,108,32,116,121,
    112,101,0,0,193,11,0,0,218,11,0,0,218,11,0,0,218,11,0,0,218,11,0,0,205,11,0,0,15,12,0,0,
    23,12,0,0,68,12,0,0,77,12,0,0,124,12,0,0,134,12,0,0,203,12,0,0,203,12,0,0,98,13,0,0,
    32,13,0,0,45,13,0,0,56,13,0,0,92,13,0,0,67,13,0,0,92,13,0,0,79,13,0,0,216,12,0,0,
    227,12,0,0,238,12,0,0,249,12,0,0,4,13,0,0,15,13,0,0,157,14,0,0,157,14,0,0,237,15,0,0,
    26,15,0,0,111,15,0,0,124,15,0,0,145,15,0,0,166,15,0,0,187,15,0,0,231,15,0,0,231,15,0,0,
    231,15,0,0,208,15,0,0,219,15,0,0,39,15,0,0,50,15,0,0,61,15,0,0,72,15,0,0,106,15,0,0,
    106,15,0,0,106,15,0,0,83,15,0,0,94,15,0,0,170,14,0,0,182,14,0,0,194,14,0,0,206,14,0,0,
    219,14,0,0,231,14,0,0,242,14,0,0,254,14,0,0,9,15,0,0,173,13,0,0,173,13,0,0,86,14,0,0,
    227,13,0,0,8,14,0,0,99,14,0,0,21,14,0,0,28,14,0,0,81,14,0,0,81,14,0,0,81,14,0,0,
    81,14,0,0,81,14,0,0,81,14,0,0,81,14,0,0,81,14,0,0,81,14,0,0,81,14,0,0,81,14,0,0,
    61,14,0,0,240,13,0,0,247,13,0,0,186,13,0,0,193,13,0,0,222,13,0,0,222,13,0,0,222,13,0,0,
    222,13,0,0,222,13,0,0,222,13,0,0,222,13,0,0,222,13,0,0,222,13,0,0,222,13,0,0,201,13,0,0,
    105,110,100,101,120,32,99,104,101,99,107,32,101,114,114,111,114,0,0,0,105,110,100,101,120,32,99,104,101,99,107,32,
    101,114,114,111,114,0,0,0,105,110,100,101,120,32,99,104,101,99,107,32,101,114,114,111,114,0,0,0,109,117,115,116,
    32,98,101,32,99,111,110,115,116,97,110,116,0,0,0,0,235,18,0,0,32,19,0,0,32,19,0,0,13,19,0,0,
    32,19,0,0,252,18,0,0,14,19,0,0,58,18,0,0,171,18,0,0,74,18,0,0,171,18,0,0,90,18,0,0,
    106,18,0,0,122,18,0,0,138,18,0,0,154,18,0,0,114,97,110,103,101,32,99,104,101,99,107,32,101,114,114,111,
    114,0,0,0,159,20,0,0,168,21,0,0,168,21,0,0,150,21,0,0,157,21,0,0,157,21,0,0,157,21,0,0,
    157,21,0,0,157,21,0,0,157,21,0,0,157,21,0,0,157,21,0,0,157,21,0,0,157,21,0,0,157,21,0,0,
    157,21,0,0,157,21,0,0,157,21,0,0,157,21,0,0,157,21,0,0,157,21,0,0,157,21,0,0,157,21,0,0,
    157,21,0,0,157,21,0,0,157,21,0,0,157,21,0,0,157,21,0,0,157,21,0,0,129,20,0,0,144,20,0,0,
    149,20,0,0,157,21,0,0,168,20,0,0,173,20,0,0,178,20,0,0,154,20,0,0,183,20,0,0,196,20,0,0,
    209,20,0,0,215,20,0,0,220,20,0,0,225,20,0,0,230,20,0,0,235,20,0,0,240,20,0,0,245,20,0,0,
    250,20,0,0,255,20,0,0,4,21,0,0,9,21,0,0,14,21,0,0,19,21,0,0,24,21,0,0,29,21,0,0,
    34,21,0,0,39,21,0,0,44,21,0,0,49,21,0,0,54,21,0,0,59,21,0,0,74,21,0,0,79,21,0,0,
    90,21,0,0,64,21,0,0,69,21,0,0,96,21,0,0,101,21,0,0,107,21,0,0,157,21,0,0,157,21,0,0,
    157,21,0,0,157,21,0,0,157,21,0,0,112,21,0,0,109,117,115,116,32,98,101,32,118,97,114,105,97,98,108,101,
    0,0,0,0,105,108,108,101,103,97,108,32,116,121,112,101,0,0,0,0,115,111,109,101,116,104,105,110,103,32,119,114,
    111,110,103,0,21,25,0,0,92,25,0,0,26,25,0,0,30,25,0,0,35,25,0,0,92,25,0,0,92,25,0,0,
    40,25,0,0,45,25,0,0,92,25,0,0,92,25,0,0,50,25,0,0,55,25,0,0,92,25,0,0,81,25,0,0,
    81,25,0,0,60,25,0,0,65,25,0,0,92,25,0,0,81,25,0,0,70,25,0,0,92,25,0,0,75,25,0,0,
    81,25,0,0,81,25,0,0,81,25,0,0,81,25,0,0,81,25,0,0,81,25,0,0,81,25,0,0,81,25,0,0,
    81,25,0,0,81,25,0,0,81,25,0,0,81,25,0,0,81,25,0,0,81,25,0,0,81,25,0,0,81,25,0,0,
    81,25,0,0,81,25,0,0,81,25,0,0,81,25,0,0,81,25,0,0,81,25,0,0,81,25,0,0,81,25,0,0,
    81,25,0,0,81,25,0,0,81,25,0,0,81,25,0,0,81,25,0,0,81,25,0,0,81,25,0,0,81,25,0,0,
    81,25,0,0,81,25,0,0,81,25,0,0,81,25,0,0,81,25,0,0,81,25,0,0,81,25,0,0,81,25,0,0,
    81,25,0,0,81,25,0,0,32,23,0,0,51,23,0,0,92,23,0,0,97,23,0,0,116,23,0,0,127,23,0,0,
    81,25,0,0,166,23,0,0,15,24,0,0,20,24,0,0,92,25,0,0,25,24,0,0,42,24,0,0,53,24,0,0,
    92,25,0,0,92,25,0,0,64,24,0,0,83,24,0,0,101,24,0,0,148,24,0,0,166,24,0,0,179,24,0,0,
    218,24,0,0,245,24,0,0,145,25,0,0,93,25,0,0,224,0,0,0,40,1,0,0,58,1,0,0,22,4,0,0,
    18,2,0,0,150,2,0,0,170,3,0,0,28,3,0,0,90,3,0,0,50,3,0,0,182,3,0,0,227,3,0,0,
    212,4,0,0,107,20,0,0,44,5,0,0,223,5,0,0,48,6,0,0,82,7,0,0,122,6,0,0,246,6,0,0,
    194,6,0,0,94,7,0,0,140,8,0,0,189,8,0,0,58,9,0,0,212,8,0,0,191,9,0,0,131,9,0,0,
    66,10,0,0,157,10,0,0,194,10,0,0,226,10,0,0,5,11,0,0,34,11,0,0,104,11,0,0,155,11,0,0,
    239,11,0,0,36,12,0,0,92,12,0,0,150,12,0,0,103,13,0,0,242,15,0,0,24,16,0,0,46,16,0,0,
    28,17,0,0,193,17,0,0,251,17,0,0,2,20,0,0,25,20,0,0,86,20,0,0,4,23,0,0,169,21,0,0,
    40,22,0,0,170,22,0,0);

  begin with Image do begin
    Name := 'inConst'; Path := Name+'.pas';
    Pool := 562; Procs := 56; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 14; SetLength(Imports,8);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 862;
    Imports[1].Target := 591;
    Imports[2].Target := 7;
    Imports[3].Target := 225;
    Imports[4].Target := 234;
    Imports[5].Target := 231;
    Imports[6].Target := 226;
    Imports[7].Target := 227;
  end end;

procedure Run582(var PC: Integer; const D: TDirectContext);
  procedure Routine2;
  label B224, B234, B240, B244, B246, B264, B268, B288, B290, B295;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      224: goto B224;
      234: goto B234;
      240: goto B240;
      244: goto B244;
      246: goto B246;
      264: goto B264;
      268: goto B268;
      288: goto B288;
      290: goto B290;
      295: goto B295;
    else D.Trap('invalid continuation') end;
  B224:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := v2 div 4+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+7)] := v4;
    D.CopyWords(v4,v1,v3);
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := Ord(v5 = 2147483520);
    if v6<>0 then begin D.ResultWord(1); begin D.Step(244); goto B244 end end else begin D.Step(234); goto B234 end;
  B234:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 4);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(244); goto B244 end end else begin D.Step(240); goto B240 end;
  B240:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 1);
    D.ResultWord(v3);
    begin D.Step(244); goto B244 end;
  B244:
    v1 := D.Argument();
    if v1=0 then begin D.Step(268); goto B268 end else begin D.Step(246); goto B246 end;
  B246:
    v1 := D.Words[D.Global(2)];
    v2 := SarLongInt(v1,12 and 31);
    D.Store(v2);
    v3 := D.Words[D.Global(2)];
    v4 := v3 and (4095);
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.ExternalWord(D.Target(1),10);
    D.Store(v9);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 264;
    D.IndirectCall();
    Exit;
  B264:
    D.Release(1);
    begin D.Step(290); goto B290 end;
  B268:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := SarLongInt(v2,12 and 31);
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := v5 and (4095);
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.ExternalWord(D.Target(1),10);
    D.Store(v11);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    PC := 288;
    D.IndirectCall();
    Exit;
  B288:
    D.Release(1);
    begin D.Step(290); goto B290 end;
  B290:
    D.ResultWord(80);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B295:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B296, B303, B313;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      296: goto B296;
      303: goto B303;
      313: goto B313;
    else D.Trap('invalid continuation') end;
  B296:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 <> 1);
    if v4=0 then begin D.Step(313); goto B313 end else begin D.Step(303); goto B303 end;
  B303:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+7;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(16);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 313;
    D.Enter(2,D.Frame^);
    Exit;
  B313:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B314, B323, B326, B329, B334, B337, B366, B370, B399, B403, B406, B468, B528;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28: LongInt;
  begin
    case PC of
      314: goto B314;
      323: goto B323;
      326: goto B326;
      329: goto B329;
      334: goto B334;
      337: goto B337;
      366: goto B366;
      370: goto B370;
      399: goto B399;
      403: goto B403;
      406: goto B406;
      468: goto B468;
      528: goto B528;
    else D.Trap('invalid continuation') end;
  B314:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v3 <= 0);
    if v4=0 then begin D.Step(326); goto B326 end else begin D.Step(323); goto B323 end;
  B323:
    D.Trap('TRAP 72');
    Exit;
  B326:
    PC := 329;
    D.Invoke(D.Target(7),1);
    Exit;
  B329:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Global(4)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(403); goto B403 end else begin D.Step(334); goto B334 end;
  B334:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(370); goto B370 end else begin D.Step(337); goto B337 end;
  B337:
    v1 := D.ExternalWord(D.Target(7),9);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.ExternalWord(D.Target(7),10);
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := LongInt(Cardinal(v2) shl (2 and 31));
    v5 := LongInt(Int64(v1) + (v4));
    D.Words[D.Check(Int64(v5)+0)] := 10;
    v6 := D.ExternalWord(D.Target(7),9);
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.ExternalWord(D.Target(7),10);
    if (v7<0) or (v7>v8) then D.Trap('range');
    v9 := LongInt(Cardinal(v7) shl (2 and 31));
    v10 := LongInt(Int64(v6) + (v9));
    D.ResultWord(v10);
    D.SaveValues();
    v11 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v11);
    PC := 366;
    D.Invoke(D.Target(7),4);
    Exit;
  B366:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+1)] := v2;
    begin D.Step(528); goto B528 end;
  B370:
    v1 := D.ExternalWord(D.Target(7),9);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.ExternalWord(D.Target(7),10);
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := LongInt(Cardinal(v2) shl (2 and 31));
    v5 := LongInt(Int64(v1) + (v4));
    D.Words[D.Check(Int64(v5)+0)] := 5;
    v6 := D.ExternalWord(D.Target(7),9);
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.ExternalWord(D.Target(7),10);
    if (v7<0) or (v7>v8) then D.Trap('range');
    v9 := LongInt(Cardinal(v7) shl (2 and 31));
    v10 := LongInt(Int64(v6) + (v9));
    D.ResultWord(v10);
    D.SaveValues();
    v11 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v11);
    PC := 399;
    D.Invoke(D.Target(7),4);
    Exit;
  B399:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+2)] := v2;
    begin D.Step(528); goto B528 end;
  B403:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(468); goto B468 end else begin D.Step(406); goto B406 end;
  B406:
    v1 := D.ExternalWord(D.Target(7),9);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.ExternalWord(D.Target(7),10);
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := LongInt(Cardinal(v2) shl (2 and 31));
    v5 := LongInt(Int64(v1) + (v4));
    v6 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v5)+3)] := v6;
    v7 := D.ExternalWord(D.Target(7),9);
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.ExternalWord(D.Target(7),10);
    if (v8<0) or (v8>v9) then D.Trap('range');
    v10 := LongInt(Cardinal(v8) shl (2 and 31));
    v11 := LongInt(Int64(v7) + (v10));
    D.Words[D.Check(Int64(v11)+0)] := 11;
    v12 := D.ExternalWord(D.Target(7),11);
    v13 := D.Words[D.Global(3)];
    v14 := D.Words[D.Check(Int64(v13)+5)];
    v15 := D.Words[D.Check(Int64(v14)+7)];
    v16 := D.ExternalWord(D.Target(7),12);
    if (v15<0) or (v15>v16) then D.Trap('range');
    v17 := LongInt(Cardinal(v15) shl (3 and 31));
    v18 := LongInt(Int64(v12) + (v17));
    D.Words[D.Check(D.Frame^+7)] := v18;
    v19 := LongInt(Int64(v18) + (4));
    v20 := D.Words[D.Check(D.Frame^+5)];
    Inc(D.Words[D.Check(v19)],v20);
    v21 := D.ExternalWord(D.Target(7),9);
    v22 := D.Words[D.Check(D.Frame^+6)];
    v23 := D.ExternalWord(D.Target(7),10);
    if (v22<0) or (v22>v23) then D.Trap('range');
    v24 := LongInt(Cardinal(v22) shl (2 and 31));
    v25 := LongInt(Int64(v21) + (v24));
    v26 := D.Words[D.Check(D.Frame^+7)];
    v27 := D.Words[D.Check(Int64(v26)+4)];
    v28 := -(v27);
    D.Words[D.Check(Int64(v25)+1)] := v28;
    begin D.Step(528); goto B528 end;
  B468:
    v1 := D.ExternalWord(D.Target(7),9);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.ExternalWord(D.Target(7),10);
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := LongInt(Cardinal(v2) shl (2 and 31));
    v5 := LongInt(Int64(v1) + (v4));
    v6 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v5)+3)] := v6;
    v7 := D.ExternalWord(D.Target(7),9);
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.ExternalWord(D.Target(7),10);
    if (v8<0) or (v8>v9) then D.Trap('range');
    v10 := LongInt(Cardinal(v8) shl (2 and 31));
    v11 := LongInt(Int64(v7) + (v10));
    D.Words[D.Check(Int64(v11)+0)] := 7;
    v12 := D.ExternalWord(D.Target(7),11);
    v13 := D.Words[D.Global(3)];
    v14 := D.Words[D.Check(Int64(v13)+5)];
    v15 := D.Words[D.Check(Int64(v14)+7)];
    v16 := D.ExternalWord(D.Target(7),12);
    if (v15<0) or (v15>v16) then D.Trap('range');
    v17 := LongInt(Cardinal(v15) shl (3 and 31));
    v18 := LongInt(Int64(v12) + (v17));
    D.Words[D.Check(D.Frame^+7)] := v18;
    v19 := LongInt(Int64(v18) + (4));
    v20 := D.Words[D.Check(D.Frame^+5)];
    Inc(D.Words[D.Check(v19)],v20);
    v21 := D.ExternalWord(D.Target(7),9);
    v22 := D.Words[D.Check(D.Frame^+6)];
    v23 := D.ExternalWord(D.Target(7),10);
    if (v22<0) or (v22>v23) then D.Trap('range');
    v24 := LongInt(Cardinal(v22) shl (2 and 31));
    v25 := LongInt(Int64(v21) + (v24));
    v26 := D.Words[D.Check(D.Frame^+7)];
    v27 := D.Words[D.Check(Int64(v26)+4)];
    v28 := -(v27);
    D.Words[D.Check(Int64(v25)+2)] := v28;
    begin D.Step(528); goto B528 end;
  B528:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B530, B543, B553, B563, B566, B570, B571, B575, B576, B580, B581, B585, B586, B590, B591, B595, B601, B616, B631, B646, B650, B651, B661;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      530: goto B530;
      543: goto B543;
      553: goto B553;
      563: goto B563;
      566: goto B566;
      570: goto B570;
      571: goto B571;
      575: goto B575;
      576: goto B576;
      580: goto B580;
      581: goto B581;
      585: goto B585;
      586: goto B586;
      590: goto B590;
      591: goto B591;
      595: goto B595;
      601: goto B601;
      616: goto B616;
      631: goto B631;
      646: goto B646;
      650: goto B650;
      651: goto B651;
      661: goto B661;
    else D.Trap('invalid continuation') end;
  B530:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+17;
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := Ord(v4 = 2147483520);
    if v5=0 then begin D.Step(553); goto B553 end else begin D.Step(543); goto B543 end;
  B543:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 553;
    D.Enter(2,D.Frame^);
    Exit;
  B553:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(v2) - (3));
    v4 := Ord((v3>=0) and (v3<=65));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(650); goto B650 end else begin D.Step(563); goto B563 end;
  B563:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B566:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 570;
    D.Enter(6,D.Frame^);
    Exit;
  B570:
    D.ReturnFrame();
    Exit;
  B571:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 575;
    D.Enter(6,D.Frame^);
    Exit;
  B575:
    D.ReturnFrame();
    Exit;
  B576:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 580;
    D.Enter(6,D.Frame^);
    Exit;
  B580:
    D.ReturnFrame();
    Exit;
  B581:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 585;
    D.Enter(6,D.Frame^);
    Exit;
  B585:
    D.ReturnFrame();
    Exit;
  B586:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 590;
    D.Enter(6,D.Frame^);
    Exit;
  B590:
    D.ReturnFrame();
    Exit;
  B591:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B595:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(RorDWord(Cardinal(1),1 and 31));
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ReturnFrame();
    Exit;
  B601:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(7),17);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.ExternalWord(D.Target(7),18);
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Check(Int64(v2)+Int64(v4)*10);
    v7 := D.Words[D.Check(Int64(v6)+1)];
    D.Words[D.Check(Int64(v1)+0)] := v7;
    D.ReturnFrame();
    Exit;
  B616:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(7),17);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.ExternalWord(D.Target(7),18);
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Check(Int64(v2)+Int64(v4)*10);
    v7 := D.Words[D.Check(Int64(v6)+1)];
    D.Words[D.Check(Int64(v1)+0)] := v7;
    D.ReturnFrame();
    Exit;
  B631:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(7),17);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.ExternalWord(D.Target(7),18);
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Check(Int64(v2)+Int64(v4)*10);
    v7 := D.Words[D.Check(Int64(v6)+1)];
    D.Words[D.Check(Int64(v1)+0)] := v7;
    D.ReturnFrame();
    Exit;
  B646:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B650:
    v1 := D.Argument();
    begin D.Step(651); goto B651 end;
  B651:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+12;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 661;
    D.Enter(2,D.Frame^);
    Exit;
  B661:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B662, B675, B685, B695, B698, B702, B703, B707, B708, B712, B713, B717, B718, B722, B723, B727, B734, B749, B764, B779, B784, B785, B795;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      662: goto B662;
      675: goto B675;
      685: goto B685;
      695: goto B695;
      698: goto B698;
      702: goto B702;
      703: goto B703;
      707: goto B707;
      708: goto B708;
      712: goto B712;
      713: goto B713;
      717: goto B717;
      718: goto B718;
      722: goto B722;
      723: goto B723;
      727: goto B727;
      734: goto B734;
      749: goto B749;
      764: goto B764;
      779: goto B779;
      784: goto B784;
      785: goto B785;
      795: goto B795;
    else D.Trap('invalid continuation') end;
  B662:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+88;
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := Ord(v4 = 2147483520);
    if v5=0 then begin D.Step(685); goto B685 end else begin D.Step(675); goto B675 end;
  B675:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 685;
    D.Enter(2,D.Frame^);
    Exit;
  B685:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(v2) - (3));
    v4 := Ord((v3>=0) and (v3<=65));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(784); goto B784 end else begin D.Step(695); goto B695 end;
  B695:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B698:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 702;
    D.Enter(7,D.Frame^);
    Exit;
  B702:
    D.ReturnFrame();
    Exit;
  B703:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 707;
    D.Enter(7,D.Frame^);
    Exit;
  B707:
    D.ReturnFrame();
    Exit;
  B708:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 712;
    D.Enter(7,D.Frame^);
    Exit;
  B712:
    D.ReturnFrame();
    Exit;
  B713:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 717;
    D.Enter(7,D.Frame^);
    Exit;
  B717:
    D.ReturnFrame();
    Exit;
  B718:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 722;
    D.Enter(7,D.Frame^);
    Exit;
  B722:
    D.ReturnFrame();
    Exit;
  B723:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    D.ReturnFrame();
    Exit;
  B727:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := -(2);
    v3 := LongInt(RorDWord(Cardinal(v2),1 and 31));
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.ReturnFrame();
    Exit;
  B734:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(7),17);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.ExternalWord(D.Target(7),18);
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Check(Int64(v2)+Int64(v4)*10);
    v7 := D.Words[D.Check(Int64(v6)+5)];
    D.Words[D.Check(Int64(v1)+0)] := v7;
    D.ReturnFrame();
    Exit;
  B749:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(7),17);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.ExternalWord(D.Target(7),18);
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Check(Int64(v2)+Int64(v4)*10);
    v7 := D.Words[D.Check(Int64(v6)+5)];
    D.Words[D.Check(Int64(v1)+0)] := v7;
    D.ReturnFrame();
    Exit;
  B764:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(7),17);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.ExternalWord(D.Target(7),18);
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Check(Int64(v2)+Int64(v4)*10);
    v7 := D.Words[D.Check(Int64(v6)+5)];
    D.Words[D.Check(Int64(v1)+0)] := v7;
    D.ReturnFrame();
    Exit;
  B779:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 255;
    D.ReturnFrame();
    Exit;
  B784:
    v1 := D.Argument();
    begin D.Step(785); goto B785 end;
  B785:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+83;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 795;
    D.Enter(2,D.Frame^);
    Exit;
  B795:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B796, B806, B809, B814;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      796: goto B796;
      806: goto B806;
      809: goto B809;
      814: goto B814;
    else D.Trap('invalid continuation') end;
  B796:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := Ord(v4 <> 6);
    if v5=0 then begin D.Step(809); goto B809 end else begin D.Step(806); goto B806 end;
  B806:
    D.Trap('TRAP 72');
    Exit;
  B809:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Check(D.Frame^+6);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 814;
    D.Enter(5,D.Frame^);
    Exit;
  B814:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    Inc(D.Words[D.Check(v1)],v2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B818, B822, B827, B833, B838, B840, B847, B852, B857;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      818: goto B818;
      822: goto B822;
      827: goto B827;
      833: goto B833;
      838: goto B838;
      840: goto B840;
      847: goto B847;
      852: goto B852;
      857: goto B857;
    else D.Trap('invalid continuation') end;
  B818:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(822); goto B822 end;
  B822:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(857); goto B857 end else begin D.Step(827); goto B827 end;
  B827:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 6);
    if v3=0 then begin D.Step(840); goto B840 end else begin D.Step(833); goto B833 end;
  B833:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 838;
    D.Enter(9,v3);
    Exit;
  B838:
    begin D.Step(852); goto B852 end;
  B840:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 77);
    if v3=0 then begin D.Step(852); goto B852 end else begin D.Step(847); goto B847 end;
  B847:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 852;
    D.Enter(10,v3);
    Exit;
  B852:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(822); goto B822 end;
  B857:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B858, B872, B878, B887, B892, B899, B905, B911, B914, B922, B928, B934, B937;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      858: goto B858;
      872: goto B872;
      878: goto B878;
      887: goto B887;
      892: goto B892;
      899: goto B899;
      905: goto B905;
      911: goto B911;
      914: goto B914;
      922: goto B922;
      928: goto B928;
      934: goto B934;
      937: goto B937;
    else D.Trap('invalid continuation') end;
  B858:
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
    if v5=0 then begin D.Step(878); goto B878 end else begin D.Step(872); goto B872 end;
  B872:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 878;
    D.Enter(9,v4);
    Exit;
  B878:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    D.Words[D.Check(D.Frame^+7)] := v6;
    begin D.Step(887); goto B887 end;
  B887:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(922); goto B922 end else begin D.Step(892); goto B892 end;
  B892:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 75);
    if v3=0 then begin D.Step(905); goto B905 end else begin D.Step(899); goto B899 end;
  B899:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 905;
    D.Enter(11,v4);
    Exit;
  B905:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(914); goto B914 end else begin D.Step(911); goto B911 end;
  B911:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(914); goto B914 end;
  B914:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    D.Words[D.Check(D.Frame^+8)] := v4;
    begin D.Step(887); goto B887 end;
  B922:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 928;
    D.Enter(11,v4);
    Exit;
  B928:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 < v3);
    if v4=0 then begin D.Step(937); goto B937 end else begin D.Step(934); goto B934 end;
  B934:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    begin D.Step(937); goto B937 end;
  B937:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B938, B949;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      938: goto B938;
      949: goto B949;
    else D.Trap('invalid continuation') end;
  B938:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+0)] := 0;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 949;
    D.Enter(11,D.Frame^);
    Exit;
  B949:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B950, B988;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20: LongInt;
  begin
    case PC of
      950: goto B950;
      988: goto B988;
    else D.Trap('invalid continuation') end;
  B950:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.ExternalWord(D.Target(7),17);
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := D.ExternalWord(D.Target(7),18);
    if (v6<0) or (v6>v7) then D.Trap('range');
    v8 := D.Check(Int64(v4)+Int64(v6)*10);
    v9 := D.Words[D.Check(Int64(v8)+5)];
    v10 := D.ExternalWord(D.Target(7),17);
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Words[D.Check(Int64(v11)+7)];
    v13 := D.ExternalWord(D.Target(7),18);
    if (v12<0) or (v12>v13) then D.Trap('range');
    v14 := D.Check(Int64(v10)+Int64(v12)*10);
    v15 := D.Words[D.Check(Int64(v14)+1)];
    v16 := LongInt(Int64(v9) - (v15));
    v17 := LongInt(Int64(v16) + (1));
    D.Words[D.Check(Int64(v3)+0)] := v17;
    v18 := D.Words[D.Check(D.Frame^+5)];
    v19 := D.Words[D.Check(Int64(v18)+6)];
    v20 := D.Check(D.Frame^+6);
    D.ResultWord(v19);
    D.ResultWord(v20);
    PC := 988;
    D.Enter(5,D.Frame^);
    Exit;
  B988:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v2) * (v3));
    D.Words[D.Check(Int64(v1)+0)] := v4;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B995, B1042, B1045;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24: LongInt;
  begin
    case PC of
      995: goto B995;
      1042: goto B1042;
      1045: goto B1045;
    else D.Trap('invalid continuation') end;
  B995:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.ExternalWord(D.Target(7),17);
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := D.ExternalWord(D.Target(7),18);
    if (v6<0) or (v6>v7) then D.Trap('range');
    v8 := D.Check(Int64(v4)+Int64(v6)*10);
    v9 := D.Words[D.Check(Int64(v8)+5)];
    v10 := D.ExternalWord(D.Target(7),17);
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Words[D.Check(Int64(v11)+7)];
    v13 := D.ExternalWord(D.Target(7),18);
    if (v12<0) or (v12>v13) then D.Trap('range');
    v14 := D.Check(Int64(v10)+Int64(v12)*10);
    v15 := D.Words[D.Check(Int64(v14)+1)];
    v16 := LongInt(Int64(v9) - (v15));
    v17 := LongInt(Int64(v16) + (1));
    D.Words[D.Check(Int64(v3)+0)] := v17;
    v18 := D.Words[D.Check(D.Frame^+4)];
    v19 := D.Words[D.Check(Int64(v18)+0)];
    v20 := LongInt(Int64(v19) + (7));
    v21 := SarLongInt(v20,3 and 31);
    D.Words[D.Check(Int64(v18)+0)] := v21;
    v22 := D.Words[D.Check(D.Frame^+4)];
    v23 := D.Words[D.Check(Int64(v22)+0)];
    v24 := Ord(v23 = 3);
    if v24=0 then begin D.Step(1045); goto B1045 end else begin D.Step(1042); goto B1042 end;
  B1042:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 4;
    begin D.Step(1045); goto B1045 end;
  B1045:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B1046, B1059, B1069, B1079, B1082, B1097, B1112, B1127, B1131, B1135, B1139, B1143, B1147, B1151, B1155, B1159, B1163, B1167, B1171, B1175, B1176, B1180, B1181, B1185, B1186, B1189, B1190, B1193, B1194, B1197, B1198, B1201, B1202, B1205, B1206, B1210, B1211, B1215, B1216, B1220, B1221, B1225, B1226, B1230, B1231, B1235;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1046: goto B1046;
      1059: goto B1059;
      1069: goto B1069;
      1079: goto B1079;
      1082: goto B1082;
      1097: goto B1097;
      1112: goto B1112;
      1127: goto B1127;
      1131: goto B1131;
      1135: goto B1135;
      1139: goto B1139;
      1143: goto B1143;
      1147: goto B1147;
      1151: goto B1151;
      1155: goto B1155;
      1159: goto B1159;
      1163: goto B1163;
      1167: goto B1167;
      1171: goto B1171;
      1175: goto B1175;
      1176: goto B1176;
      1180: goto B1180;
      1181: goto B1181;
      1185: goto B1185;
      1186: goto B1186;
      1189: goto B1189;
      1190: goto B1190;
      1193: goto B1193;
      1194: goto B1194;
      1197: goto B1197;
      1198: goto B1198;
      1201: goto B1201;
      1202: goto B1202;
      1205: goto B1205;
      1206: goto B1206;
      1210: goto B1210;
      1211: goto B1211;
      1215: goto B1215;
      1216: goto B1216;
      1220: goto B1220;
      1221: goto B1221;
      1225: goto B1225;
      1226: goto B1226;
      1230: goto B1230;
      1231: goto B1231;
      1235: goto B1235;
    else D.Trap('invalid continuation') end;
  B1046:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+154;
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := Ord(v4 = 2147483520);
    if v5=0 then begin D.Step(1069); goto B1069 end else begin D.Step(1059); goto B1059 end;
  B1059:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 1069;
    D.Enter(2,D.Frame^);
    Exit;
  B1069:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := Ord((v3>=0) and (v3<=67));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(1230); goto B1230 end else begin D.Step(1079); goto B1079 end;
  B1079:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1082:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(7),17);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.ExternalWord(D.Target(7),18);
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Check(Int64(v2)+Int64(v4)*10);
    v7 := D.Words[D.Check(Int64(v6)+9)];
    D.Words[D.Check(Int64(v1)+0)] := v7;
    D.ReturnFrame();
    Exit;
  B1097:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(7),17);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.ExternalWord(D.Target(7),18);
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Check(Int64(v2)+Int64(v4)*10);
    v7 := D.Words[D.Check(Int64(v6)+9)];
    D.Words[D.Check(Int64(v1)+0)] := v7;
    D.ReturnFrame();
    Exit;
  B1112:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(7),17);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.ExternalWord(D.Target(7),18);
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Check(Int64(v2)+Int64(v4)*10);
    v7 := D.Words[D.Check(Int64(v6)+9)];
    D.Words[D.Check(Int64(v1)+0)] := v7;
    D.ReturnFrame();
    Exit;
  B1127:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    D.ReturnFrame();
    Exit;
  B1131:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    D.ReturnFrame();
    Exit;
  B1135:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 4;
    D.ReturnFrame();
    Exit;
  B1139:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 4;
    D.ReturnFrame();
    Exit;
  B1143:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 4;
    D.ReturnFrame();
    Exit;
  B1147:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 4;
    D.ReturnFrame();
    Exit;
  B1151:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 8;
    D.ReturnFrame();
    Exit;
  B1155:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 8;
    D.ReturnFrame();
    Exit;
  B1159:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 8;
    D.ReturnFrame();
    Exit;
  B1163:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 8;
    D.ReturnFrame();
    Exit;
  B1167:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 8;
    D.ReturnFrame();
    Exit;
  B1171:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1175;
    D.Enter(5,D.Frame^);
    Exit;
  B1175:
    D.ReturnFrame();
    Exit;
  B1176:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1180;
    D.Enter(5,D.Frame^);
    Exit;
  B1180:
    D.ReturnFrame();
    Exit;
  B1181:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1185;
    D.Enter(5,D.Frame^);
    Exit;
  B1185:
    D.ReturnFrame();
    Exit;
  B1186:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1189;
    D.Enter(8,D.Frame^);
    Exit;
  B1189:
    D.ReturnFrame();
    Exit;
  B1190:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1193;
    D.Enter(8,D.Frame^);
    Exit;
  B1193:
    D.ReturnFrame();
    Exit;
  B1194:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1197;
    D.Enter(12,D.Frame^);
    Exit;
  B1197:
    D.ReturnFrame();
    Exit;
  B1198:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1201;
    D.Enter(12,D.Frame^);
    Exit;
  B1201:
    D.ReturnFrame();
    Exit;
  B1202:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1205;
    D.Enter(13,D.Frame^);
    Exit;
  B1205:
    D.ReturnFrame();
    Exit;
  B1206:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1210;
    D.Enter(5,D.Frame^);
    Exit;
  B1210:
    D.ReturnFrame();
    Exit;
  B1211:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1215;
    D.Enter(5,D.Frame^);
    Exit;
  B1215:
    D.ReturnFrame();
    Exit;
  B1216:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1220;
    D.Enter(5,D.Frame^);
    Exit;
  B1220:
    D.ReturnFrame();
    Exit;
  B1221:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1225;
    D.Enter(5,D.Frame^);
    Exit;
  B1225:
    D.ReturnFrame();
    Exit;
  B1226:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 4;
    D.ReturnFrame();
    Exit;
  B1230:
    v1 := D.Argument();
    begin D.Step(1231); goto B1231 end;
  B1231:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1235;
    D.Enter(5,D.Frame^);
    Exit;
  B1235:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B1236, B1244, B1250, B1251, B1253, B1258, B1261, B1265, B1270, B1276, B1316, B1321;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19: LongInt;
  begin
    case PC of
      1236: goto B1236;
      1244: goto B1244;
      1250: goto B1250;
      1251: goto B1251;
      1253: goto B1253;
      1258: goto B1258;
      1261: goto B1261;
      1265: goto B1265;
      1270: goto B1270;
      1276: goto B1276;
      1316: goto B1316;
      1321: goto B1321;
    else D.Trap('invalid continuation') end;
  B1236:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Check(D.Frame^+5);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1244;
    D.Enter(5,D.Frame^);
    Exit;
  B1244:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <= 16);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1251); goto B1251 end end else begin D.Step(1250); goto B1250 end;
  B1250:
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    begin D.Step(1251); goto B1251 end;
  B1251:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1261); goto B1261 end else begin D.Step(1253); goto B1253 end;
  B1253:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1258;
    D.Enter(4,D.Frame^);
    Exit;
  B1258:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+7)] := v2;
    D.ReturnFrame();
    Exit;
  B1261:
    v1 := D.Words[D.Global(4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1316); goto B1316 end else begin D.Step(1265); goto B1265 end;
  B1265:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.SaveValues();
    D.ResultWord(4);
    D.ResultWord(1);
    PC := 1270;
    D.Enter(4,D.Frame^);
    Exit;
  B1270:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+7)] := v2;
    D.ResultWord(1);
    PC := 1276;
    D.Invoke(D.Target(7),5);
    Exit;
  B1276:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.ExternalWord(D.Target(7),3);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.ExternalWord(D.Target(7),4);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Int64(v3) + (v3));
    v6 := LongInt(Int64(v2) + (v5));
    v7 := D.ExternalWord(D.Target(7),9);
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(Int64(v8)+7)];
    v10 := D.ExternalWord(D.Target(7),10);
    if (v9<0) or (v9>v10) then D.Trap('range');
    v11 := LongInt(Cardinal(v9) shl (2 and 31));
    v12 := LongInt(Int64(v7) + (v11));
    v13 := D.Words[D.Check(Int64(v12)+1)];
    D.Words[D.Check(Int64(v6)+0)] := v13;
    v14 := D.ExternalWord(D.Target(7),3);
    v15 := D.Words[D.Check(D.Frame^+6)];
    v16 := D.ExternalWord(D.Target(7),4);
    if (v15<0) or (v15>v16) then D.Trap('range');
    v17 := LongInt(Int64(v15) + (v15));
    v18 := LongInt(Int64(v14) + (v17));
    v19 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v18)+1)] := v19;
    D.ReturnFrame();
    Exit;
  B1316:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.SaveValues();
    D.ResultWord(4);
    D.ResultWord(1);
    PC := 1321;
    D.Enter(4,D.Frame^);
    Exit;
  B1321:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+7)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B1324, B1331, B1338, B1346, B1358, B1385, B1390, B1432, B1439, B1440, B1447, B1452, B1491, B1492, B1502;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20: LongInt;
  begin
    case PC of
      1324: goto B1324;
      1331: goto B1331;
      1338: goto B1338;
      1346: goto B1346;
      1358: goto B1358;
      1385: goto B1385;
      1390: goto B1390;
      1432: goto B1432;
      1439: goto B1439;
      1440: goto B1440;
      1447: goto B1447;
      1452: goto B1452;
      1491: goto B1491;
      1492: goto B1492;
      1502: goto B1502;
    else D.Trap('invalid continuation') end;
  B1324:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (4));
    D.ResultWord(v3);
    PC := 1331;
    D.Enter(15,D.Frame^);
    Exit;
  B1331:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 = 2);
    if v4=0 then begin D.Step(1440); goto B1440 end else begin D.Step(1338); goto B1338 end;
  B1338:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := LongInt(Int64(v3) + (1));
    D.ResultWord(v4);
    PC := 1346;
    D.Invoke(D.Target(7),4);
    Exit;
  B1346:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    D.Words[D.Check(D.Frame^+6)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := Ord(v4 >= 0);
    if v5=0 then begin D.Step(1385); goto B1385 end else begin D.Step(1358); goto B1358 end;
  B1358:
    v1 := D.ExternalWord(D.Target(7),6);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := D.ExternalWord(D.Target(7),7);
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+4)];
    v8 := LongInt(Int64(v7) + (7));
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Check(v8);
    if (v9<0) or (v9>D.Words[D.Check(v10+1)]) then D.Trap('dynamic array range');
    v11 := D.Words[v10];
    v12 := D.Bytes[D.ByteIndex(v11,v9)];
    D.Bytes[D.ByteIndex(v1,v4)] := Byte(v12);
    v13 := D.Words[D.Check(D.Frame^+6)];
    v14 := LongInt(Int64(v13) + (1));
    D.Words[D.Check(D.Frame^+6)] := v14;
    v15 := D.Words[D.Check(D.Frame^+7)];
    v16 := Ord(v14 > v15);
    if v16=0 then begin D.Step(1358); goto B1358 end else begin D.Step(1385); goto B1385 end;
  B1385:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.SaveValues();
    PC := 1390;
    D.Invoke(D.Target(7),1);
    Exit;
  B1390:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+7)] := v2;
    v4 := D.ExternalWord(D.Target(7),9);
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := D.ExternalWord(D.Target(7),10);
    if (v6<0) or (v6>v7) then D.Trap('range');
    v8 := LongInt(Cardinal(v6) shl (2 and 31));
    v9 := LongInt(Int64(v4) + (v8));
    D.Words[D.Check(Int64(v9)+0)] := 6;
    v10 := D.ExternalWord(D.Target(7),9);
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := D.Words[D.Check(Int64(v11)+7)];
    v13 := D.ExternalWord(D.Target(7),10);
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
    PC := 1432;
    D.Invoke(D.Target(2),10);
    Exit;
  B1432:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (4));
    D.ResultWord(v2);
    D.ResultWord(9);
    PC := 1439;
    D.Invoke(D.Target(2),9);
    Exit;
  B1439:
    D.ReturnFrame();
    Exit;
  B1440:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 = 1);
    if v4=0 then begin D.Step(1492); goto B1492 end else begin D.Step(1447); goto B1447 end;
  B1447:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.SaveValues();
    PC := 1452;
    D.Invoke(D.Target(7),1);
    Exit;
  B1452:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+7)] := v2;
    v4 := D.ExternalWord(D.Target(7),9);
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := D.ExternalWord(D.Target(7),10);
    if (v6<0) or (v6>v7) then D.Trap('range');
    v8 := LongInt(Cardinal(v6) shl (2 and 31));
    v9 := LongInt(Int64(v4) + (v8));
    D.Words[D.Check(Int64(v9)+0)] := 3;
    v10 := D.ExternalWord(D.Target(7),9);
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := D.Words[D.Check(Int64(v11)+7)];
    v13 := D.ExternalWord(D.Target(7),10);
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
    PC := 1491;
    D.Invoke(D.Target(2),9);
    Exit;
  B1491:
    D.ReturnFrame();
    Exit;
  B1492:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+222;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(16);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 1502;
    D.Enter(2,D.Frame^);
    Exit;
  B1502:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B1503, B1509;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30: LongInt;
  begin
    case PC of
      1503: goto B1503;
      1509: goto B1509;
    else D.Trap('invalid continuation') end;
  B1503:
    D.SaveValues();
    D.Reserve(1);
    PC := 1509;
    D.Invoke(D.Target(7),6);
    Exit;
  B1509:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.ExternalWord(D.Target(7),17);
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.ExternalWord(D.Target(7),18);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Check(Int64(v2)+Int64(v3)*10);
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v5)+8)] := v6;
    v7 := D.ExternalWord(D.Target(7),17);
    v8 := D.Words[D.Check(D.Frame^+9)];
    v9 := D.ExternalWord(D.Target(7),18);
    if (v8<0) or (v8>v9) then D.Trap('range');
    v10 := D.Check(Int64(v7)+Int64(v8)*10);
    v11 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v10)+9)] := v11;
    v12 := D.ExternalWord(D.Target(7),17);
    v13 := D.Words[D.Check(D.Frame^+9)];
    v14 := D.ExternalWord(D.Target(7),18);
    if (v13<0) or (v13>v14) then D.Trap('range');
    v15 := D.Check(Int64(v12)+Int64(v13)*10);
    D.Words[D.Check(Int64(v15)+0)] := 3;
    v16 := D.ExternalWord(D.Target(7),17);
    v17 := D.Words[D.Check(D.Frame^+9)];
    v18 := D.ExternalWord(D.Target(7),18);
    if (v17<0) or (v17>v18) then D.Trap('range');
    v19 := D.Check(Int64(v16)+Int64(v17)*10);
    v20 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v19)+1)] := v20;
    v21 := D.ExternalWord(D.Target(7),17);
    v22 := D.Words[D.Check(D.Frame^+9)];
    v23 := D.ExternalWord(D.Target(7),18);
    if (v22<0) or (v22>v23) then D.Trap('range');
    v24 := D.Check(Int64(v21)+Int64(v22)*10);
    D.Words[D.Check(Int64(v24)+4)] := 3;
    v25 := D.ExternalWord(D.Target(7),17);
    v26 := D.Words[D.Check(D.Frame^+9)];
    v27 := D.ExternalWord(D.Target(7),18);
    if (v26<0) or (v26>v27) then D.Trap('range');
    v28 := D.Check(Int64(v25)+Int64(v26)*10);
    v29 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v28)+5)] := v29;
    v30 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v30);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B1584, B1594, B1600, B1607, B1613, B1620, B1626, B1631, B1636, B1641, B1652, B1655;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1584: goto B1584;
      1594: goto B1594;
      1600: goto B1600;
      1607: goto B1607;
      1613: goto B1613;
      1620: goto B1620;
      1626: goto B1626;
      1631: goto B1631;
      1636: goto B1636;
      1641: goto B1641;
      1652: goto B1652;
      1655: goto B1655;
    else D.Trap('invalid continuation') end;
  B1584:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := Ord(v4 = 11);
    if v5=0 then begin D.Step(1600); goto B1600 end else begin D.Step(1594); goto B1594 end;
  B1594:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    D.Words[D.Check(Int64(v1)+7)] := v3;
    D.ReturnFrame();
    Exit;
  B1600:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 = 12);
    if v4=0 then begin D.Step(1613); goto B1613 end else begin D.Step(1607); goto B1607 end;
  B1607:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    D.Words[D.Check(Int64(v1)+7)] := v3;
    D.ReturnFrame();
    Exit;
  B1613:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 = 8);
    if v4=0 then begin D.Step(1626); goto B1626 end else begin D.Step(1620); goto B1620 end;
  B1620:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    D.Words[D.Check(Int64(v1)+7)] := v3;
    D.ReturnFrame();
    Exit;
  B1626:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Check(D.Frame^+5);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1631;
    D.Enter(6,D.Frame^);
    Exit;
  B1631:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Check(D.Frame^+6);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1636;
    D.Enter(7,D.Frame^);
    Exit;
  B1636:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Check(D.Frame^+7);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1641;
    D.Enter(5,D.Frame^);
    Exit;
  B1641:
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
    PC := 1652;
    D.Invoke(D.Target(7),13);
    Exit;
  B1652:
    v1 := D.Argument();
    D.RestoreValues(v1);
    PC := 1655;
    D.Enter(17,D.Frame^);
    Exit;
  B1655:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+7)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B1658, B1668, B1671, B1676, B1726;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26: LongInt;
  begin
    case PC of
      1658: goto B1658;
      1668: goto B1668;
      1671: goto B1671;
      1676: goto B1676;
      1726: goto B1726;
    else D.Trap('invalid continuation') end;
  B1658:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := Ord(v4 <> 6);
    if v5=0 then begin D.Step(1671); goto B1671 end else begin D.Step(1668); goto B1668 end;
  B1668:
    D.Trap('TRAP 72');
    Exit;
  B1671:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.SaveValues();
    PC := 1676;
    D.Invoke(D.Target(7),1);
    Exit;
  B1676:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+7)] := v2;
    v4 := D.ExternalWord(D.Target(7),9);
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := D.ExternalWord(D.Target(7),10);
    if (v6<0) or (v6>v7) then D.Trap('range');
    v8 := LongInt(Cardinal(v6) shl (2 and 31));
    v9 := LongInt(Int64(v4) + (v8));
    D.Words[D.Check(Int64(v9)+0)] := 4;
    v10 := D.ExternalWord(D.Target(7),9);
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Words[D.Check(Int64(v11)+7)];
    v13 := D.ExternalWord(D.Target(7),10);
    if (v12<0) or (v12>v13) then D.Trap('range');
    v14 := LongInt(Cardinal(v12) shl (2 and 31));
    v15 := LongInt(Int64(v10) + (v14));
    v16 := D.Words[D.Check(D.Frame^+4)];
    v17 := D.Words[D.Check(Int64(v16)+0)];
    D.Words[D.Check(Int64(v15)+2)] := v17;
    v18 := D.ExternalWord(D.Target(7),9);
    v19 := D.Words[D.Check(D.Frame^+5)];
    v20 := D.Words[D.Check(Int64(v19)+7)];
    v21 := D.ExternalWord(D.Target(7),10);
    if (v20<0) or (v20>v21) then D.Trap('range');
    v22 := LongInt(Cardinal(v20) shl (2 and 31));
    v23 := LongInt(Int64(v18) + (v22));
    D.Words[D.Check(Int64(v23)+1)] := 0;
    v24 := D.Words[D.Check(D.Frame^+5)];
    v25 := D.Words[D.Check(Int64(v24)+5)];
    v26 := D.Check(D.Frame^+6);
    D.ResultWord(v25);
    D.ResultWord(v26);
    PC := 1726;
    D.Enter(5,D.Frame^);
    Exit;
  B1726:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    Inc(D.Words[D.Check(v1)],v2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine22;
  label B1730, B1734, B1739, B1745, B1750, B1752, B1759, B1764, B1766, B1776, B1781;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1730: goto B1730;
      1734: goto B1734;
      1739: goto B1739;
      1745: goto B1745;
      1750: goto B1750;
      1752: goto B1752;
      1759: goto B1759;
      1764: goto B1764;
      1766: goto B1766;
      1776: goto B1776;
      1781: goto B1781;
    else D.Trap('invalid continuation') end;
  B1730:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(1734); goto B1734 end;
  B1734:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1781); goto B1781 end else begin D.Step(1739); goto B1739 end;
  B1739:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 6);
    if v3=0 then begin D.Step(1752); goto B1752 end else begin D.Step(1745); goto B1745 end;
  B1745:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1750;
    D.Enter(20,v3);
    Exit;
  B1750:
    begin D.Step(1776); goto B1776 end;
  B1752:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 77);
    if v3=0 then begin D.Step(1766); goto B1766 end else begin D.Step(1759); goto B1759 end;
  B1759:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1764;
    D.Enter(21,v3);
    Exit;
  B1764:
    begin D.Step(1776); goto B1776 end;
  B1766:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 1776;
    D.Enter(2,D.Frame^);
    Exit;
  B1776:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(1734); goto B1734 end;
  B1781:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B1782, B1796, B1802, B1811, B1816, B1823, B1829, B1831, B1841, B1847, B1850, B1858, B1864, B1870, B1873;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1782: goto B1782;
      1796: goto B1796;
      1802: goto B1802;
      1811: goto B1811;
      1816: goto B1816;
      1823: goto B1823;
      1829: goto B1829;
      1831: goto B1831;
      1841: goto B1841;
      1847: goto B1847;
      1850: goto B1850;
      1858: goto B1858;
      1864: goto B1864;
      1870: goto B1870;
      1873: goto B1873;
    else D.Trap('invalid continuation') end;
  B1782:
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
    if v5=0 then begin D.Step(1802); goto B1802 end else begin D.Step(1796); goto B1796 end;
  B1796:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1802;
    D.Enter(20,v4);
    Exit;
  B1802:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    D.Words[D.Check(D.Frame^+7)] := v6;
    begin D.Step(1811); goto B1811 end;
  B1811:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1858); goto B1858 end else begin D.Step(1816); goto B1816 end;
  B1816:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 75);
    if v3=0 then begin D.Step(1831); goto B1831 end else begin D.Step(1823); goto B1823 end;
  B1823:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1829;
    D.Enter(22,v4);
    Exit;
  B1829:
    begin D.Step(1841); goto B1841 end;
  B1831:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 1841;
    D.Enter(2,D.Frame^);
    Exit;
  B1841:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1850); goto B1850 end else begin D.Step(1847); goto B1847 end;
  B1847:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(1850); goto B1850 end;
  B1850:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    D.Words[D.Check(D.Frame^+8)] := v4;
    begin D.Step(1811); goto B1811 end;
  B1858:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1864;
    D.Enter(22,v4);
    Exit;
  B1864:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 < v3);
    if v4=0 then begin D.Step(1873); goto B1873 end else begin D.Step(1870); goto B1870 end;
  B1870:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    begin D.Step(1873); goto B1873 end;
  B1873:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B1874, B1885;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1874: goto B1874;
      1885: goto B1885;
    else D.Trap('invalid continuation') end;
  B1874:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Check(D.Frame^+5);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1885;
    D.Enter(22,D.Frame^);
    Exit;
  B1885:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine23;
  label B1886, B1900, B1905, B1911, B1916, B1921, B1923, B1929, B1934, B1941, B1947, B1954, B1961, B1968, B1973, B1977, B1979, B2013, B2016, B2050, B2055, B2060, B2065, B2099, B2133, B2165, B2187;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      1886: goto B1886;
      1900: goto B1900;
      1905: goto B1905;
      1911: goto B1911;
      1916: goto B1916;
      1921: goto B1921;
      1923: goto B1923;
      1929: goto B1929;
      1934: goto B1934;
      1941: goto B1941;
      1947: goto B1947;
      1954: goto B1954;
      1961: goto B1961;
      1968: goto B1968;
      1973: goto B1973;
      1977: goto B1977;
      1979: goto B1979;
      2013: goto B2013;
      2016: goto B2016;
      2050: goto B2050;
      2055: goto B2055;
      2060: goto B2060;
      2065: goto B2065;
      2099: goto B2099;
      2133: goto B2133;
      2165: goto B2165;
      2187: goto B2187;
    else D.Trap('invalid continuation') end;
  B1886:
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
    begin D.Step(1900); goto B1900 end;
  B1900:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1921); goto B1921 end else begin D.Step(1905); goto B1905 end;
  B1905:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 6);
    if v3=0 then begin D.Step(1916); goto B1916 end else begin D.Step(1911); goto B1911 end;
  B1911:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    begin D.Step(1916); goto B1916 end;
  B1916:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(1900); goto B1900 end;
  B1921:
    D.Words[D.Check(D.Frame^+8)] := 0;
    begin D.Step(1923); goto B1923 end;
  B1923:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(2187); goto B2187 end else begin D.Step(1929); goto B1929 end;
  B1929:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.SaveValues();
    PC := 1934;
    D.Invoke(D.Target(7),1);
    Exit;
  B1934:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+7)] := v2;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    D.Words[D.Check(D.Frame^+7)] := v5;
    D.Words[D.Check(D.Frame^+10)] := 0;
    begin D.Step(1941); goto B1941 end;
  B1941:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 2147483520);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1973); goto B1973 end else begin D.Step(1947); goto B1947 end;
  B1947:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 28);
    if v3=0 then begin D.Step(1961); goto B1961 end else begin D.Step(1954); goto B1954 end;
  B1954:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    D.Words[D.Check(D.Frame^+10)] := 1;
    begin D.Step(1941); goto B1941 end;
  B1961:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 27);
    if v3=0 then begin D.Step(1973); goto B1973 end else begin D.Step(1968); goto B1968 end;
  B1968:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(1941); goto B1941 end;
  B1973:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 1977;
    D.Invoke(D.Target(7),10);
    Exit;
  B1977:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2013); goto B2013 end else begin D.Step(1979); goto B1979 end;
  B1979:
    v1 := D.ExternalWord(D.Target(7),9);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(7),10);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (2 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    D.Words[D.Check(Int64(v6)+0)] := 14;
    v7 := D.ExternalWord(D.Target(7),9);
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(Int64(v8)+7)];
    v10 := D.ExternalWord(D.Target(7),10);
    if (v9<0) or (v9>v10) then D.Trap('range');
    v11 := LongInt(Cardinal(v9) shl (2 and 31));
    v12 := LongInt(Int64(v7) + (v11));
    v13 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v12)+2)] := v13;
    v14 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v14)],8);
    begin D.Step(2165); goto B2165 end;
  B2013:
    v1 := D.Words[D.Check(D.Frame^+10)];
    if v1=0 then begin D.Step(2050); goto B2050 end else begin D.Step(2016); goto B2016 end;
  B2016:
    v1 := D.ExternalWord(D.Target(7),9);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(7),10);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (2 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    D.Words[D.Check(Int64(v6)+0)] := 15;
    v7 := D.ExternalWord(D.Target(7),9);
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(Int64(v8)+7)];
    v10 := D.ExternalWord(D.Target(7),10);
    if (v9<0) or (v9>v10) then D.Trap('range');
    v11 := LongInt(Cardinal(v9) shl (2 and 31));
    v12 := LongInt(Int64(v7) + (v11));
    v13 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v12)+1)] := v13;
    v14 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v14)],4);
    begin D.Step(2165); goto B2165 end;
  B2050:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Check(D.Frame^+9);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2055;
    D.Enter(5,D.Frame^);
    Exit;
  B2055:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 <= 4);
    if v2=0 then begin D.Step(2133); goto B2133 end else begin D.Step(2060); goto B2060 end;
  B2060:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 <= 2);
    if v2=0 then begin D.Step(2099); goto B2099 end else begin D.Step(2065); goto B2065 end;
  B2065:
    v1 := D.ExternalWord(D.Target(7),9);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(7),10);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (2 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    D.Words[D.Check(Int64(v6)+0)] := 12;
    v7 := D.ExternalWord(D.Target(7),9);
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(Int64(v8)+7)];
    v10 := D.ExternalWord(D.Target(7),10);
    if (v9<0) or (v9>v10) then D.Trap('range');
    v11 := LongInt(Cardinal(v9) shl (2 and 31));
    v12 := LongInt(Int64(v7) + (v11));
    v13 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v12)+2)] := v13;
    v14 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v14)],2);
    begin D.Step(2165); goto B2165 end;
  B2099:
    v1 := D.ExternalWord(D.Target(7),9);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(7),10);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (2 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    D.Words[D.Check(Int64(v6)+0)] := 13;
    v7 := D.ExternalWord(D.Target(7),9);
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(Int64(v8)+7)];
    v10 := D.ExternalWord(D.Target(7),10);
    if (v9<0) or (v9>v10) then D.Trap('range');
    v11 := LongInt(Cardinal(v9) shl (2 and 31));
    v12 := LongInt(Int64(v7) + (v11));
    v13 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v12)+2)] := v13;
    v14 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v14)],4);
    begin D.Step(2165); goto B2165 end;
  B2133:
    v1 := D.ExternalWord(D.Target(7),9);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(7),10);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (2 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    D.Words[D.Check(Int64(v6)+0)] := 15;
    v7 := D.ExternalWord(D.Target(7),9);
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(Int64(v8)+7)];
    v10 := D.ExternalWord(D.Target(7),10);
    if (v9<0) or (v9>v10) then D.Trap('range');
    v11 := LongInt(Cardinal(v9) shl (2 and 31));
    v12 := LongInt(Int64(v7) + (v11));
    v13 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v12)+1)] := v13;
    v14 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v14)],4);
    begin D.Step(2165); goto B2165 end;
  B2165:
    v1 := D.ExternalWord(D.Target(7),9);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(7),10);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (2 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    v7 := D.Words[D.Global(4)];
    v8 := LongInt(Int64(v7) + (1));
    D.Words[D.Check(Int64(v6)+3)] := v8;
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(Int64(v9)+6)];
    D.Words[D.Check(D.Frame^+5)] := v10;
    begin D.Step(1923); goto B1923 end;
  B2187:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine24;
  label B2188, B2200;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18: LongInt;
  begin
    case PC of
      2188: goto B2188;
      2200: goto B2200;
    else D.Trap('invalid continuation') end;
  B2188:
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
    PC := 2200;
    D.Invoke(D.Target(7),2);
    Exit;
  B2200:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+7)] := v2;
    v4 := D.ExternalWord(D.Target(7),11);
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := D.ExternalWord(D.Target(7),12);
    if (v6<0) or (v6>v7) then D.Trap('range');
    v8 := LongInt(Cardinal(v6) shl (3 and 31));
    v9 := LongInt(Int64(v4) + (v8));
    D.Words[D.Check(D.Frame^+5)] := v9;
    D.Words[D.Check(Int64(v9)+0)] := 0;
    v10 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v10)+4)] := 0;
    v11 := D.ExternalWord(D.Target(7),2);
    D.Words[D.Check(D.Frame^+6)] := v11;
    v12 := D.Words[D.Check(D.Frame^+5)];
    v13 := D.Words[D.Check(D.Frame^+6)];
    v14 := D.Words[D.Check(Int64(v13)+0)];
    D.Words[D.Check(Int64(v12)+3)] := v14;
    v15 := D.Words[D.Check(D.Frame^+6)];
    Inc(D.Words[D.Check(v15)],1);
    v16 := D.Words[D.Check(D.Frame^+5)];
    v17 := D.Words[D.Global(4)];
    v18 := LongInt(Int64(v17) + (1));
    D.Words[D.Check(Int64(v16)+2)] := v18;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine25;
  label B2237, B2245, B2255;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      2237: goto B2237;
      2245: goto B2245;
      2255: goto B2255;
    else D.Trap('invalid continuation') end;
  B2237:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := Ord(v4 <> 2);
    if v5=0 then begin D.Step(2255); goto B2255 end else begin D.Step(2245); goto B2245 end;
  B2245:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 2255;
    D.Enter(2,D.Frame^);
    Exit;
  B2255:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+4)] := v3;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine27;
  label B2260, B2269, B2276, B2283, B2289, B2296, B2301, B2307, B2314, B2322, B2329, B2336, B2341, B2348, B2355;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      2260: goto B2260;
      2269: goto B2269;
      2276: goto B2276;
      2283: goto B2283;
      2289: goto B2289;
      2296: goto B2296;
      2301: goto B2301;
      2307: goto B2307;
      2314: goto B2314;
      2322: goto B2322;
      2329: goto B2329;
      2336: goto B2336;
      2341: goto B2341;
      2348: goto B2348;
      2355: goto B2355;
    else D.Trap('invalid continuation') end;
  B2260:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v3 > v4);
    if v5=0 then begin D.Step(2276); goto B2276 end else begin D.Step(2269); goto B2269 end;
  B2269:
    v1 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v1)+6)] := 1;
    v2 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v2)+5)] := 1;
    D.ReturnFrame();
    Exit;
  B2276:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := -(128);
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(2296); goto B2296 end else begin D.Step(2283); goto B2283 end;
  B2283:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 127);
    if v2=0 then begin D.Step(2296); goto B2296 end else begin D.Step(2289); goto B2289 end;
  B2289:
    v1 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v1)+6)] := 1;
    v2 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v2)+5)] := 1;
    D.ReturnFrame();
    Exit;
  B2296:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(2314); goto B2314 end else begin D.Step(2301); goto B2301 end;
  B2301:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 255);
    if v2=0 then begin D.Step(2314); goto B2314 end else begin D.Step(2307); goto B2307 end;
  B2307:
    v1 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v1)+6)] := 1;
    v2 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v2)+5)] := 0;
    D.ReturnFrame();
    Exit;
  B2314:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := -(32768);
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(2336); goto B2336 end else begin D.Step(2322); goto B2322 end;
  B2322:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 32767);
    if v2=0 then begin D.Step(2336); goto B2336 end else begin D.Step(2329); goto B2329 end;
  B2329:
    v1 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v1)+6)] := 2;
    v2 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v2)+5)] := 1;
    D.ReturnFrame();
    Exit;
  B2336:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(2355); goto B2355 end else begin D.Step(2341); goto B2341 end;
  B2341:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 65535);
    if v2=0 then begin D.Step(2355); goto B2355 end else begin D.Step(2348); goto B2348 end;
  B2348:
    v1 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v1)+6)] := 2;
    v2 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v2)+5)] := 0;
    D.ReturnFrame();
    Exit;
  B2355:
    v1 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v1)+6)] := 4;
    v2 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v2)+5)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine26;
  label B2362, B2369, B2373, B2376, B2379, B2394, B2401, B2407, B2411, B2413, B2418, B2424, B2432;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      2362: goto B2362;
      2369: goto B2369;
      2373: goto B2373;
      2376: goto B2376;
      2379: goto B2379;
      2394: goto B2394;
      2401: goto B2401;
      2407: goto B2407;
      2411: goto B2411;
      2413: goto B2413;
      2418: goto B2418;
      2424: goto B2424;
      2432: goto B2432;
    else D.Trap('invalid continuation') end;
  B2362:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (5));
    D.ResultWord(v3);
    PC := 2369;
    D.Enter(15,D.Frame^);
    Exit;
  B2369:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (6));
    D.ResultWord(v2);
    PC := 2373;
    D.Enter(15,D.Frame^);
    Exit;
  B2373:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    PC := 2376;
    D.Enter(3,D.Frame^);
    Exit;
  B2376:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.ResultWord(v2);
    PC := 2379;
    D.Enter(3,D.Frame^);
    Exit;
  B2379:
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
    PC := 2394;
    D.Invoke(D.Target(2),9);
    Exit;
  B2394:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (6));
    D.ResultWord(v2);
    D.ResultWord(9);
    PC := 2401;
    D.Invoke(D.Target(2),9);
    Exit;
  B2401:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 11);
    if v3=0 then begin D.Step(2413); goto B2413 end else begin D.Step(2407); goto B2407 end;
  B2407:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2411;
    D.Enter(27,D.Frame^);
    Exit;
  B2411:
    begin D.Step(2424); goto B2424 end;
  B2413:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 2418;
    D.Invoke(D.Target(7),13);
    Exit;
  B2418:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Check(D.Frame^+6);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2424;
    D.Enter(5,D.Frame^);
    Exit;
  B2424:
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
    PC := 2432;
    D.Enter(17,D.Frame^);
    Exit;
  B2432:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+7)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine29;
  label B2435, B2443, B2446, B2451, B2494;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23: LongInt;
  begin
    case PC of
      2435: goto B2435;
      2443: goto B2443;
      2446: goto B2446;
      2451: goto B2451;
      2494: goto B2494;
    else D.Trap('invalid continuation') end;
  B2435:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v3) + (4));
    D.ResultWord(v4);
    PC := 2443;
    D.Enter(15,D.Frame^);
    Exit;
  B2443:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 2446;
    D.Enter(3,D.Frame^);
    Exit;
  B2446:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.SaveValues();
    PC := 2451;
    D.Invoke(D.Target(7),1);
    Exit;
  B2451:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+7)] := v2;
    v4 := D.ExternalWord(D.Target(7),9);
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := D.ExternalWord(D.Target(7),10);
    if (v6<0) or (v6>v7) then D.Trap('range');
    v8 := LongInt(Cardinal(v6) shl (2 and 31));
    v9 := LongInt(Int64(v4) + (v8));
    D.Words[D.Check(Int64(v9)+0)] := 3;
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Words[D.Check(Int64(v11)+4)];
    v13 := D.Words[D.Check(Int64(v12)+7)];
    D.Words[D.Check(Int64(v10)+0)] := v13;
    v14 := D.ExternalWord(D.Target(7),9);
    v15 := D.Words[D.Check(D.Frame^+5)];
    v16 := D.Words[D.Check(Int64(v15)+7)];
    v17 := D.ExternalWord(D.Target(7),10);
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
    PC := 2494;
    D.Invoke(D.Target(2),9);
    Exit;
  B2494:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine28;
  label B2495, B2512, B2517, B2523, B2527, B2529, B2539, B2544, B2549, B2551, B2556, B2558, B2563, B2568, B2577, B2584, B2590, B2594, B2602, B2609, B2613, B2615, B2623;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      2495: goto B2495;
      2512: goto B2512;
      2517: goto B2517;
      2523: goto B2523;
      2527: goto B2527;
      2529: goto B2529;
      2539: goto B2539;
      2544: goto B2544;
      2549: goto B2549;
      2551: goto B2551;
      2556: goto B2556;
      2558: goto B2558;
      2563: goto B2563;
      2568: goto B2568;
      2577: goto B2577;
      2584: goto B2584;
      2590: goto B2590;
      2594: goto B2594;
      2602: goto B2602;
      2609: goto B2609;
      2613: goto B2613;
      2615: goto B2615;
      2623: goto B2623;
    else D.Trap('invalid continuation') end;
  B2495:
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
    begin D.Step(2512); goto B2512 end;
  B2512:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(2563); goto B2563 end else begin D.Step(2517); goto B2517 end;
  B2517:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 <> 7);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(2527); goto B2527 end end else begin D.Step(2523); goto B2523 end;
  B2523:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(2527); goto B2527 end;
  B2527:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2539); goto B2539 end else begin D.Step(2529); goto B2529 end;
  B2529:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 2539;
    D.Enter(2,D.Frame^);
    Exit;
  B2539:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2544;
    D.Enter(29,D.Frame^);
    Exit;
  B2544:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(2551); goto B2551 end else begin D.Step(2549); goto B2549 end;
  B2549:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    begin D.Step(2551); goto B2551 end;
  B2551:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(2558); goto B2558 end else begin D.Step(2556); goto B2556 end;
  B2556:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin D.Step(2558); goto B2558 end;
  B2558:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    begin D.Step(2512); goto B2512 end;
  B2563:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(2577); goto B2577 end else begin D.Step(2568); goto B2568 end;
  B2568:
    D.Words[D.Check(D.Frame^+8)] := 1;
    v1 := -(1);
    D.Words[D.Check(D.Frame^+6)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 0;
    begin D.Step(2615); goto B2615 end;
  B2577:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := -(128);
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(2594); goto B2594 end else begin D.Step(2584); goto B2584 end;
  B2584:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <= 127);
    if v2=0 then begin D.Step(2594); goto B2594 end else begin D.Step(2590); goto B2590 end;
  B2590:
    D.Words[D.Check(D.Frame^+8)] := 1;
    begin D.Step(2615); goto B2615 end;
  B2594:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := -(32768);
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(2613); goto B2613 end else begin D.Step(2602); goto B2602 end;
  B2602:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <= 32767);
    if v2=0 then begin D.Step(2613); goto B2613 end else begin D.Step(2609); goto B2609 end;
  B2609:
    D.Words[D.Check(D.Frame^+8)] := 2;
    begin D.Step(2615); goto B2615 end;
  B2613:
    D.Words[D.Check(D.Frame^+8)] := 4;
    begin D.Step(2615); goto B2615 end;
  B2615:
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
    PC := 2623;
    D.Enter(17,D.Frame^);
    Exit;
  B2623:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+7)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine30;
  label B2626, B2635, B2645, B2646, B2653, B2659, B2666, B2672, B2679, B2685, B2690, B2695, B2700, B2706, B2714;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      2626: goto B2626;
      2635: goto B2635;
      2645: goto B2645;
      2646: goto B2646;
      2653: goto B2653;
      2659: goto B2659;
      2666: goto B2666;
      2672: goto B2672;
      2679: goto B2679;
      2685: goto B2685;
      2690: goto B2690;
      2695: goto B2695;
      2700: goto B2700;
      2706: goto B2706;
      2714: goto B2714;
    else D.Trap('invalid continuation') end;
  B2626:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(2646); goto B2646 end else begin D.Step(2635); goto B2635 end;
  B2635:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 2645;
    D.Enter(2,D.Frame^);
    Exit;
  B2645:
    D.ReturnFrame();
    Exit;
  B2646:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 = 11);
    if v4=0 then begin D.Step(2659); goto B2659 end else begin D.Step(2653); goto B2653 end;
  B2653:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    D.Words[D.Check(Int64(v1)+7)] := v3;
    D.ReturnFrame();
    Exit;
  B2659:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 = 12);
    if v4=0 then begin D.Step(2672); goto B2672 end else begin D.Step(2666); goto B2666 end;
  B2666:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    D.Words[D.Check(Int64(v1)+7)] := v3;
    D.ReturnFrame();
    Exit;
  B2672:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 = 8);
    if v4=0 then begin D.Step(2685); goto B2685 end else begin D.Step(2679); goto B2679 end;
  B2679:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    D.Words[D.Check(Int64(v1)+7)] := v3;
    D.ReturnFrame();
    Exit;
  B2685:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Check(D.Frame^+5);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2690;
    D.Enter(6,D.Frame^);
    Exit;
  B2690:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Check(D.Frame^+6);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2695;
    D.Enter(7,D.Frame^);
    Exit;
  B2695:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    PC := 2700;
    D.Invoke(D.Target(7),13);
    Exit;
  B2700:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Check(D.Frame^+8);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2706;
    D.Enter(5,D.Frame^);
    Exit;
  B2706:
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
    PC := 2714;
    D.Enter(17,D.Frame^);
    Exit;
  B2714:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+7)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine31;
  label B2717, B2724, B2730, B2735, B2742, B2749, B2752;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      2717: goto B2717;
      2724: goto B2724;
      2730: goto B2730;
      2735: goto B2735;
      2742: goto B2742;
      2749: goto B2749;
      2752: goto B2752;
    else D.Trap('invalid continuation') end;
  B2717:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(2735); goto B2735 end else begin D.Step(2724); goto B2724 end;
  B2724:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 <= 3);
    if v3=0 then begin D.Step(2735); goto B2735 end else begin D.Step(2730); goto B2730 end;
  B2730:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    begin D.Step(2752); goto B2752 end;
  B2735:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 >= 29);
    if v3=0 then begin D.Step(2752); goto B2752 end else begin D.Step(2742); goto B2742 end;
  B2742:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 <= 68);
    if v3=0 then begin D.Step(2752); goto B2752 end else begin D.Step(2749); goto B2749 end;
  B2749:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    begin D.Step(2752); goto B2752 end;
  B2752:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine32;
  label B2754, B2758, B2766, B2773, B2780, B2785;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      2754: goto B2754;
      2758: goto B2758;
      2766: goto B2766;
      2773: goto B2773;
      2780: goto B2780;
      2785: goto B2785;
    else D.Trap('invalid continuation') end;
  B2754:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 2758;
    D.Enter(31,D.Frame^);
    Exit;
  B2758:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 22);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(2785); goto B2785 end end else begin D.Step(2766); goto B2766 end;
  B2766:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 17);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(2785); goto B2785 end end else begin D.Step(2773); goto B2773 end;
  B2773:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 23);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(2785); goto B2785 end end else begin D.Step(2780); goto B2780 end;
  B2780:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 19);
    D.ResultWord(v3);
    begin D.Step(2785); goto B2785 end;
  B2785:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine33;
  label B2786, B2793, B2795, B2799, B2800, B2805, B2812;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      2786: goto B2786;
      2793: goto B2793;
      2795: goto B2795;
      2799: goto B2799;
      2800: goto B2800;
      2805: goto B2805;
      2812: goto B2812;
    else D.Trap('invalid continuation') end;
  B2786:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    D.ResultWord(v3);
    PC := 2793;
    D.Enter(32,D.Frame^);
    Exit;
  B2793:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2800); goto B2800 end else begin D.Step(2795); goto B2795 end;
  B2795:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (6));
    D.ResultWord(v2);
    PC := 2799;
    D.Enter(15,D.Frame^);
    Exit;
  B2799:
    D.ReturnFrame();
    Exit;
  B2800:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Check(D.Frame^+5);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2805;
    D.Enter(5,D.Frame^);
    Exit;
  B2805:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (6));
    D.ResultWord(v2);
    D.ResultWord(9);
    PC := 2812;
    D.Invoke(D.Target(2),9);
    Exit;
  B2812:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := 1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Cardinal(v3) shl (3 and 31));
    D.Words[D.Check(Int64(v2)+7)] := v4;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine34;
  label B2821, B2826, B2828, B2832, B2833, B2839, B2846;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      2821: goto B2821;
      2826: goto B2826;
      2828: goto B2828;
      2832: goto B2832;
      2833: goto B2833;
      2839: goto B2839;
      2846: goto B2846;
    else D.Trap('invalid continuation') end;
  B2821:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    D.ResultWord(v3);
    PC := 2826;
    D.Enter(32,D.Frame^);
    Exit;
  B2826:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2833); goto B2833 end else begin D.Step(2828); goto B2828 end;
  B2828:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (6));
    D.ResultWord(v2);
    PC := 2832;
    D.Enter(15,D.Frame^);
    Exit;
  B2832:
    D.ReturnFrame();
    Exit;
  B2833:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) + (7));
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 2839;
    D.Enter(5,D.Frame^);
    Exit;
  B2839:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (6));
    D.ResultWord(v2);
    D.ResultWord(9);
    PC := 2846;
    D.Invoke(D.Target(2),9);
    Exit;
  B2846:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine35;
  label B2850, B2863, B2865, B2869, B2870, B2874, B2885, B2888, B2893, B2895, B2900, B2902, B2903, B2913;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      2850: goto B2850;
      2863: goto B2863;
      2865: goto B2865;
      2869: goto B2869;
      2870: goto B2870;
      2874: goto B2874;
      2885: goto B2885;
      2888: goto B2888;
      2893: goto B2893;
      2895: goto B2895;
      2900: goto B2900;
      2902: goto B2902;
      2903: goto B2903;
      2913: goto B2913;
    else D.Trap('invalid continuation') end;
  B2850:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+232;
    D.Words[D.Check(D.Frame^+7)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    D.ResultWord(v4);
    PC := 2863;
    D.Enter(32,D.Frame^);
    Exit;
  B2863:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2870); goto B2870 end else begin D.Step(2865); goto B2865 end;
  B2865:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (6));
    D.ResultWord(v2);
    PC := 2869;
    D.Enter(15,D.Frame^);
    Exit;
  B2869:
    D.ReturnFrame();
    Exit;
  B2870:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.ResultWord(v2);
    PC := 2874;
    D.Enter(31,D.Frame^);
    Exit;
  B2874:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(v2) - (16));
    v4 := Ord((v3>=0) and (v3<=5));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(2902); goto B2902 end else begin D.Step(2885); goto B2885 end;
  B2885:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B2888:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Check(D.Frame^+5);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2893;
    D.Enter(7,D.Frame^);
    Exit;
  B2893:
    begin D.Step(2913); goto B2913 end;
  B2895:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Check(D.Frame^+5);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2900;
    D.Enter(7,D.Frame^);
    Exit;
  B2900:
    begin D.Step(2913); goto B2913 end;
  B2902:
    v1 := D.Argument();
    begin D.Step(2903); goto B2903 end;
  B2903:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+227;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(18);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 2913;
    D.Enter(2,D.Frame^);
    Exit;
  B2913:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := 1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+7)] := v3;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine36;
  label B2920, B2933, B2944, B2947, B2952, B2954, B2959, B2961, B2962, B2964;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      2920: goto B2920;
      2933: goto B2933;
      2944: goto B2944;
      2947: goto B2947;
      2952: goto B2952;
      2954: goto B2954;
      2959: goto B2959;
      2961: goto B2961;
      2962: goto B2962;
      2964: goto B2964;
    else D.Trap('invalid continuation') end;
  B2920:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+238;
    D.Words[D.Check(D.Frame^+7)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    D.ResultWord(v4);
    PC := 2933;
    D.Enter(31,D.Frame^);
    Exit;
  B2933:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(v2) - (16));
    v4 := Ord((v3>=0) and (v3<=5));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(2961); goto B2961 end else begin D.Step(2944); goto B2944 end;
  B2944:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B2947:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Check(D.Frame^+5);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2952;
    D.Enter(6,D.Frame^);
    Exit;
  B2952:
    begin D.Step(2964); goto B2964 end;
  B2954:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Check(D.Frame^+5);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2959;
    D.Enter(6,D.Frame^);
    Exit;
  B2959:
    begin D.Step(2964); goto B2964 end;
  B2961:
    v1 := D.Argument();
    begin D.Step(2962); goto B2962 end;
  B2962:
    D.Words[D.Check(D.Frame^+5)] := 0;
    begin D.Step(2964); goto B2964 end;
  B2964:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := 1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+7)] := v3;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine37;
  label B2971, B2984, B2986, B2990, B2991, B2995, B3006, B3009, B3014, B3019, B3021, B3026, B3031, B3033, B3034, B3044;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      2971: goto B2971;
      2984: goto B2984;
      2986: goto B2986;
      2990: goto B2990;
      2991: goto B2991;
      2995: goto B2995;
      3006: goto B3006;
      3009: goto B3009;
      3014: goto B3014;
      3019: goto B3019;
      3021: goto B3021;
      3026: goto B3026;
      3031: goto B3031;
      3033: goto B3033;
      3034: goto B3034;
      3044: goto B3044;
    else D.Trap('invalid continuation') end;
  B2971:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+249;
    D.Words[D.Check(D.Frame^+8)] := v2;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    D.ResultWord(v4);
    PC := 2984;
    D.Enter(32,D.Frame^);
    Exit;
  B2984:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2991); goto B2991 end else begin D.Step(2986); goto B2986 end;
  B2986:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (6));
    D.ResultWord(v2);
    PC := 2990;
    D.Enter(15,D.Frame^);
    Exit;
  B2990:
    D.ReturnFrame();
    Exit;
  B2991:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.ResultWord(v2);
    PC := 2995;
    D.Enter(31,D.Frame^);
    Exit;
  B2995:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(v2) - (16));
    v4 := Ord((v3>=0) and (v3<=5));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(3033); goto B3033 end else begin D.Step(3006); goto B3006 end;
  B3006:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B3009:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Check(D.Frame^+5);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3014;
    D.Enter(7,D.Frame^);
    Exit;
  B3014:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Check(D.Frame^+6);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3019;
    D.Enter(6,D.Frame^);
    Exit;
  B3019:
    begin D.Step(3044); goto B3044 end;
  B3021:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Check(D.Frame^+5);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3026;
    D.Enter(7,D.Frame^);
    Exit;
  B3026:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Check(D.Frame^+6);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3031;
    D.Enter(6,D.Frame^);
    Exit;
  B3031:
    begin D.Step(3044); goto B3044 end;
  B3033:
    v1 := D.Argument();
    begin D.Step(3034); goto B3034 end;
  B3034:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+244;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(18);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 3044;
    D.Enter(2,D.Frame^);
    Exit;
  B3044:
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
  procedure Routine38;
  label B3055, B3066, B3073, B3074, B3079, B3084, B3087, B3095, B3102, B3104;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      3055: goto B3055;
      3066: goto B3066;
      3073: goto B3073;
      3074: goto B3074;
      3079: goto B3079;
      3084: goto B3084;
      3087: goto B3087;
      3095: goto B3095;
      3102: goto B3102;
      3104: goto B3104;
    else D.Trap('invalid continuation') end;
  B3055:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+255;
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) + (6));
    D.ResultWord(v4);
    PC := 3066;
    D.Enter(15,D.Frame^);
    Exit;
  B3066:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 <> 1);
    if v4=0 then begin D.Step(3074); goto B3074 end else begin D.Step(3073); goto B3073 end;
  B3073:
    D.ReturnFrame();
    Exit;
  B3074:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 3079;
    D.Invoke(D.Target(7),14);
    Exit;
  B3079:
    v1 := D.Argument();
    v2 := Ord((v1>=0) and (v1<=1));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(3102); goto B3102 end else begin D.Step(3084); goto B3084 end;
  B3084:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B3087:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := Abs(v3);
    D.Words[D.Check(Int64(v1)+7)] := v4;
    begin D.Step(3104); goto B3104 end;
  B3095:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    D.Words[D.Check(Int64(v1)+7)] := v3;
    begin D.Step(3104); goto B3104 end;
  B3102:
    v1 := D.Argument();
    D.ReturnFrame();
    Exit;
  B3104:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine39;
  label B3108, B3119, B3126, B3127, B3132, B3137, B3140, B3149, B3158, B3160;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      3108: goto B3108;
      3119: goto B3119;
      3126: goto B3126;
      3127: goto B3127;
      3132: goto B3132;
      3137: goto B3137;
      3140: goto B3140;
      3149: goto B3149;
      3158: goto B3158;
      3160: goto B3160;
    else D.Trap('invalid continuation') end;
  B3108:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+257;
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) + (6));
    D.ResultWord(v4);
    PC := 3119;
    D.Enter(15,D.Frame^);
    Exit;
  B3119:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 <> 1);
    if v4=0 then begin D.Step(3127); goto B3127 end else begin D.Step(3126); goto B3126 end;
  B3126:
    D.ReturnFrame();
    Exit;
  B3127:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 3132;
    D.Invoke(D.Target(7),14);
    Exit;
  B3132:
    v1 := D.Argument();
    v2 := Ord((v1>=0) and (v1<=1));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(3158); goto B3158 end else begin D.Step(3137); goto B3137 end;
  B3137:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B3140:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := v3 and (1);
    D.Words[D.Check(Int64(v1)+7)] := v4;
    begin D.Step(3160); goto B3160 end;
  B3149:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := v3 and (1);
    D.Words[D.Check(Int64(v1)+7)] := v4;
    begin D.Step(3160); goto B3160 end;
  B3158:
    v1 := D.Argument();
    D.ReturnFrame();
    Exit;
  B3160:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine40;
  label B3164, B3175, B3182, B3183, B3188, B3193, B3196, B3206, B3216, B3218;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      3164: goto B3164;
      3175: goto B3175;
      3182: goto B3182;
      3183: goto B3183;
      3188: goto B3188;
      3193: goto B3193;
      3196: goto B3196;
      3206: goto B3206;
      3216: goto B3216;
      3218: goto B3218;
    else D.Trap('invalid continuation') end;
  B3164:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+259;
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) + (6));
    D.ResultWord(v4);
    PC := 3175;
    D.Enter(15,D.Frame^);
    Exit;
  B3175:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 <> 1);
    if v4=0 then begin D.Step(3183); goto B3183 end else begin D.Step(3182); goto B3182 end;
  B3182:
    D.ReturnFrame();
    Exit;
  B3183:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 3188;
    D.Invoke(D.Target(7),14);
    Exit;
  B3188:
    v1 := D.Argument();
    v2 := Ord((v1>=0) and (v1<=1));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(3216); goto B3216 end else begin D.Step(3193); goto B3193 end;
  B3193:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B3196:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := v3 and not (32);
    D.Words[D.Check(Int64(v1)+7)] := v4;
    begin D.Step(3218); goto B3218 end;
  B3206:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := v3 and not (32);
    D.Words[D.Check(Int64(v1)+7)] := v4;
    begin D.Step(3218); goto B3218 end;
  B3216:
    v1 := D.Argument();
    D.ReturnFrame();
    Exit;
  B3218:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine41;
  label B3222, B3241, B3245, B3252, B3253, B3260, B3261, B3267, B3272, B3275, B3285, B3288, B3299, B3310, B3321, B3332, B3343, B3354, B3358, B3360, B3370, B3373, B3384, B3395, B3407, B3419, B3420, B3423, B3425, B3426, B3427;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      3222: goto B3222;
      3241: goto B3241;
      3245: goto B3245;
      3252: goto B3252;
      3253: goto B3253;
      3260: goto B3260;
      3261: goto B3261;
      3267: goto B3267;
      3272: goto B3272;
      3275: goto B3275;
      3285: goto B3285;
      3288: goto B3288;
      3299: goto B3299;
      3310: goto B3310;
      3321: goto B3321;
      3332: goto B3332;
      3343: goto B3343;
      3354: goto B3354;
      3358: goto B3358;
      3360: goto B3360;
      3370: goto B3370;
      3373: goto B3373;
      3384: goto B3384;
      3395: goto B3395;
      3407: goto B3407;
      3419: goto B3419;
      3420: goto B3420;
      3423: goto B3423;
      3425: goto B3425;
      3426: goto B3426;
      3427: goto B3427;
    else D.Trap('invalid continuation') end;
  B3222:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+261;
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+265;
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Pool()+271;
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := LongInt(Int64(v5) + (5));
    D.ResultWord(v6);
    PC := 3241;
    D.Enter(15,D.Frame^);
    Exit;
  B3241:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (6));
    D.ResultWord(v2);
    PC := 3245;
    D.Enter(15,D.Frame^);
    Exit;
  B3245:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 <> 1);
    if v4=0 then begin D.Step(3253); goto B3253 end else begin D.Step(3252); goto B3252 end;
  B3252:
    D.ReturnFrame();
    Exit;
  B3253:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 <> 1);
    if v4=0 then begin D.Step(3261); goto B3261 end else begin D.Step(3260); goto B3260 end;
  B3260:
    D.ReturnFrame();
    Exit;
  B3261:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.ResultWord(v3);
    PC := 3267;
    D.Invoke(D.Target(7),14);
    Exit;
  B3267:
    v1 := D.Argument();
    v2 := Ord((v1>=0) and (v1<=3));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(3425); goto B3425 end else begin D.Step(3272); goto B3272 end;
  B3272:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B3275:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(v2) - (45));
    v4 := Ord((v3>=0) and (v3<=5));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(3354); goto B3354 end else begin D.Step(3285); goto B3285 end;
  B3285:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B3288:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := Ord(v3 = v6);
    D.Words[D.Check(Int64(v1)+7)] := v7;
    begin D.Step(3427); goto B3427 end;
  B3299:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := Ord(v3 <> v6);
    D.Words[D.Check(Int64(v1)+7)] := v7;
    begin D.Step(3427); goto B3427 end;
  B3310:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := Ord(v3 < v6);
    D.Words[D.Check(Int64(v1)+7)] := v7;
    begin D.Step(3427); goto B3427 end;
  B3321:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := Ord(v3 <= v6);
    D.Words[D.Check(Int64(v1)+7)] := v7;
    begin D.Step(3427); goto B3427 end;
  B3332:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := Ord(v3 > v6);
    D.Words[D.Check(Int64(v1)+7)] := v7;
    begin D.Step(3427); goto B3427 end;
  B3343:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := Ord(v3 >= v6);
    D.Words[D.Check(Int64(v1)+7)] := v7;
    begin D.Step(3427); goto B3427 end;
  B3354:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B3358:
    begin D.Step(3427); goto B3427 end;
  B3360:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(v2) - (45));
    v4 := Ord((v3>=0) and (v3<=5));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(3419); goto B3419 end else begin D.Step(3370); goto B3370 end;
  B3370:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B3373:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := Ord(v3 = v6);
    D.Words[D.Check(Int64(v1)+7)] := v7;
    begin D.Step(3427); goto B3427 end;
  B3384:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := Ord(v3 <> v6);
    D.Words[D.Check(Int64(v1)+7)] := v7;
    begin D.Step(3427); goto B3427 end;
  B3395:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := v3 and not (v6);
    v8 := Ord(v7=0);
    D.Words[D.Check(Int64(v1)+7)] := v8;
    begin D.Step(3427); goto B3427 end;
  B3407:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := v3 and not (v6);
    v8 := Ord(v7=0);
    D.Words[D.Check(Int64(v1)+7)] := v8;
    begin D.Step(3427); goto B3427 end;
  B3419:
    v1 := D.Argument();
    begin D.Step(3420); goto B3420 end;
  B3420:
    D.Trap('TRAP 69');
    Exit;
  B3423:
    begin D.Step(3427); goto B3427 end;
  B3425:
    v1 := D.Argument();
    begin D.Step(3426); goto B3426 end;
  B3426:
    D.ReturnFrame();
    Exit;
  B3427:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine42;
  label B3431, B3476, B3480, B3487, B3488, B3493, B3498, B3501, B3511, B3514, B3521, B3529, B3547, B3549, B3550, B3553, B3555, B3565, B3568, B3575, B3586, B3590, B3592, B3602, B3605, B3612, B3626, B3643, B3645, B3662, B3664, B3665, B3668, B3670, B3680, B3683, B3691, B3695, B3697, B3699, B3703, B3707, B3711, B3718, B3719, B3726, B3727, B3732, B3738, B3741, B3751, B3754, B3766, B3778, B3790, B3803, B3815, B3826, B3838, B3849, B3860, B3864, B3866, B3876, B3879, B3890, B3901, B3912, B3923, B3934, B3945, B3946, B3949, B3951, B3961, B3964, B3983, B3985, B4004, B4006, B4025, B4027, B4046, B4048, B4059, B4070, B4071, B4074, B4076, B4077, B4078;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      3431: goto B3431;
      3476: goto B3476;
      3480: goto B3480;
      3487: goto B3487;
      3488: goto B3488;
      3493: goto B3493;
      3498: goto B3498;
      3501: goto B3501;
      3511: goto B3511;
      3514: goto B3514;
      3521: goto B3521;
      3529: goto B3529;
      3547: goto B3547;
      3549: goto B3549;
      3550: goto B3550;
      3553: goto B3553;
      3555: goto B3555;
      3565: goto B3565;
      3568: goto B3568;
      3575: goto B3575;
      3586: goto B3586;
      3590: goto B3590;
      3592: goto B3592;
      3602: goto B3602;
      3605: goto B3605;
      3612: goto B3612;
      3626: goto B3626;
      3643: goto B3643;
      3645: goto B3645;
      3662: goto B3662;
      3664: goto B3664;
      3665: goto B3665;
      3668: goto B3668;
      3670: goto B3670;
      3680: goto B3680;
      3683: goto B3683;
      3691: goto B3691;
      3695: goto B3695;
      3697: goto B3697;
      3699: goto B3699;
      3703: goto B3703;
      3707: goto B3707;
      3711: goto B3711;
      3718: goto B3718;
      3719: goto B3719;
      3726: goto B3726;
      3727: goto B3727;
      3732: goto B3732;
      3738: goto B3738;
      3741: goto B3741;
      3751: goto B3751;
      3754: goto B3754;
      3766: goto B3766;
      3778: goto B3778;
      3790: goto B3790;
      3803: goto B3803;
      3815: goto B3815;
      3826: goto B3826;
      3838: goto B3838;
      3849: goto B3849;
      3860: goto B3860;
      3864: goto B3864;
      3866: goto B3866;
      3876: goto B3876;
      3879: goto B3879;
      3890: goto B3890;
      3901: goto B3901;
      3912: goto B3912;
      3923: goto B3923;
      3934: goto B3934;
      3945: goto B3945;
      3946: goto B3946;
      3949: goto B3949;
      3951: goto B3951;
      3961: goto B3961;
      3964: goto B3964;
      3983: goto B3983;
      3985: goto B3985;
      4004: goto B4004;
      4006: goto B4006;
      4025: goto B4025;
      4027: goto B4027;
      4046: goto B4046;
      4048: goto B4048;
      4059: goto B4059;
      4070: goto B4070;
      4071: goto B4071;
      4074: goto B4074;
      4076: goto B4076;
      4077: goto B4077;
      4078: goto B4078;
    else D.Trap('invalid continuation') end;
  B3431:
    D.Reserve(11);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+277;
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := D.Pool()+282;
    D.Words[D.Check(D.Frame^+14)] := v3;
    v4 := D.Pool()+291;
    D.Words[D.Check(D.Frame^+13)] := v4;
    v5 := D.Pool()+300;
    D.Words[D.Check(D.Frame^+12)] := v5;
    v6 := D.Pool()+309;
    D.Words[D.Check(D.Frame^+6)] := v6;
    v7 := D.Pool()+314;
    D.Words[D.Check(D.Frame^+10)] := v7;
    v8 := D.Pool()+315;
    D.Words[D.Check(D.Frame^+9)] := v8;
    v9 := D.Pool()+329;
    D.Words[D.Check(D.Frame^+8)] := v9;
    v10 := D.Pool()+331;
    D.Words[D.Check(D.Frame^+7)] := v10;
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := D.Words[D.Check(Int64(v11)+5)];
    v13 := Ord(v12 = 2147483520);
    if v13=0 then begin D.Step(3703); goto B3703 end else begin D.Step(3476); goto B3476 end;
  B3476:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (6));
    D.ResultWord(v2);
    PC := 3480;
    D.Enter(15,D.Frame^);
    Exit;
  B3480:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 <> 1);
    if v4=0 then begin D.Step(3488); goto B3488 end else begin D.Step(3487); goto B3487 end;
  B3487:
    D.ReturnFrame();
    Exit;
  B3488:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 3493;
    D.Invoke(D.Target(7),14);
    Exit;
  B3493:
    v1 := D.Argument();
    v2 := Ord((v1>=0) and (v1<=4));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(3697); goto B3697 end else begin D.Step(3498); goto B3498 end;
  B3498:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B3501:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(v2) - (52));
    v4 := Ord((v3>=0) and (v3<=12));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(3549); goto B3549 end else begin D.Step(3511); goto B3511 end;
  B3511:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B3514:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    D.Words[D.Check(Int64(v1)+7)] := v3;
    begin D.Step(3699); goto B3699 end;
  B3521:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := -(v3);
    D.Words[D.Check(Int64(v1)+7)] := v4;
    begin D.Step(3699); goto B3699 end;
  B3529:
    v1 := D.ExternalWord(D.Target(1),7);
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    v7 := D.Words[D.Check(Int64(v6)+2)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(Int64(v8)+6)];
    v10 := D.Words[D.Check(Int64(v9)+7)];
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := LongInt(Int64(v11) + (7));
    D.ResultWord(v3);
    D.ResultWord(v7);
    D.ResultWord(v10);
    D.ResultWord(0);
    D.ResultWord(v12);
    PC := 3547;
    D.IndirectCall();
    Exit;
  B3547:
    begin D.Step(3699); goto B3699 end;
  B3549:
    v1 := D.Argument();
    begin D.Step(3550); goto B3550 end;
  B3550:
    D.Trap('TRAP 69');
    Exit;
  B3553:
    begin D.Step(3699); goto B3699 end;
  B3555:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(v2) - (52));
    v4 := Ord((v3>=0) and (v3<=1));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(3586); goto B3586 end else begin D.Step(3565); goto B3565 end;
  B3565:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B3568:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    D.Words[D.Check(Int64(v1)+7)] := v3;
    begin D.Step(3699); goto B3699 end;
  B3575:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := -(1);
    v5 := v4 and not (v3);
    D.Words[D.Check(Int64(v1)+7)] := v5;
    begin D.Step(3699); goto B3699 end;
  B3586:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B3590:
    begin D.Step(3699); goto B3699 end;
  B3592:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(v2) - (52));
    v4 := Ord((v3>=0) and (v3<=13));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(3664); goto B3664 end else begin D.Step(3602); goto B3602 end;
  B3602:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B3605:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    D.Words[D.Check(Int64(v1)+7)] := v3;
    begin D.Step(3699); goto B3699 end;
  B3612:
    v1 := D.ExternalWord(D.Target(1),7);
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := D.Check(D.Frame^+5);
    D.ResultWord(65);
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(v5);
    PC := 3626;
    D.IndirectCall();
    Exit;
  B3626:
    v1 := D.ExternalWord(D.Target(1),7);
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+6)];
    v8 := D.Words[D.Check(Int64(v7)+7)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := LongInt(Int64(v9) + (7));
    D.ResultWord(53);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v8);
    D.ResultWord(v10);
    PC := 3643;
    D.IndirectCall();
    Exit;
  B3643:
    begin D.Step(3699); goto B3699 end;
  B3645:
    v1 := D.ExternalWord(D.Target(1),7);
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+6)];
    v7 := D.Words[D.Check(Int64(v6)+7)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := LongInt(Int64(v8) + (7));
    D.ResultWord(65);
    D.ResultWord(v4);
    D.ResultWord(v7);
    D.ResultWord(0);
    D.ResultWord(v9);
    PC := 3662;
    D.IndirectCall();
    Exit;
  B3662:
    begin D.Step(3699); goto B3699 end;
  B3664:
    v1 := D.Argument();
    begin D.Step(3665); goto B3665 end;
  B3665:
    D.Trap('TRAP 69');
    Exit;
  B3668:
    begin D.Step(3699); goto B3699 end;
  B3670:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(v2) - (61));
    v4 := Ord((v3>=0) and (v3<=0));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(3691); goto B3691 end else begin D.Step(3680); goto B3680 end;
  B3680:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B3683:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := Ord(v3=0);
    D.Words[D.Check(Int64(v1)+7)] := v4;
    begin D.Step(3699); goto B3699 end;
  B3691:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B3695:
    begin D.Step(3699); goto B3699 end;
  B3697:
    v1 := D.Argument();
    D.ReturnFrame();
    Exit;
  B3699:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := 1;
    D.ReturnFrame();
    Exit;
  B3703:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (5));
    D.ResultWord(v2);
    PC := 3707;
    D.Enter(15,D.Frame^);
    Exit;
  B3707:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (6));
    D.ResultWord(v2);
    PC := 3711;
    D.Enter(15,D.Frame^);
    Exit;
  B3711:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 <> 1);
    if v4=0 then begin D.Step(3719); goto B3719 end else begin D.Step(3718); goto B3718 end;
  B3718:
    D.ReturnFrame();
    Exit;
  B3719:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 <> 1);
    if v4=0 then begin D.Step(3727); goto B3727 end else begin D.Step(3726); goto B3726 end;
  B3726:
    D.ReturnFrame();
    Exit;
  B3727:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 3732;
    D.Invoke(D.Target(7),14);
    Exit;
  B3732:
    v1 := D.Argument();
    v2 := Ord((v1>=0) and (v1<=4));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(4076); goto B4076 end else begin D.Step(3738); goto B3738 end;
  B3738:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B3741:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(v2) - (52));
    v4 := Ord((v3>=0) and (v3<=8));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(3860); goto B3860 end else begin D.Step(3751); goto B3751 end;
  B3751:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B3754:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := LongInt(Int64(v3) + (v6));
    D.Words[D.Check(Int64(v1)+7)] := v7;
    begin D.Step(4078); goto B4078 end;
  B3766:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := LongInt(Int64(v3) - (v6));
    D.Words[D.Check(Int64(v1)+7)] := v7;
    begin D.Step(4078); goto B4078 end;
  B3778:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := LongInt(Int64(v3) * (v6));
    D.Words[D.Check(Int64(v1)+7)] := v7;
    begin D.Step(4078); goto B4078 end;
  B3790:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    if v6=0 then D.Trap('division by zero');
    v7 := KronosDivide(v3,v6,kdQuot);
    D.Words[D.Check(Int64(v1)+7)] := v7;
    begin D.Step(4078); goto B4078 end;
  B3803:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    if v6=0 then D.Trap('division by zero');
    v7 := KronosDivide(v3,v6,kdDiv);
    D.Words[D.Check(Int64(v1)+7)] := v7;
    begin D.Step(4078); goto B4078 end;
  B3815:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    if v6=0 then D.Trap('division by zero');
    v7 := KronosDivide(v3,v6,kdMod);
    D.Words[D.Check(Int64(v1)+7)] := v7;
    begin D.Step(4078); goto B4078 end;
  B3826:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    if v6=0 then D.Trap('division by zero');
    v7 := KronosDivide(v3,v6,kdRem);
    D.Words[D.Check(Int64(v1)+7)] := v7;
    begin D.Step(4078); goto B4078 end;
  B3838:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := LongInt(RolDWord(Cardinal(v3),v6 and 31));
    D.Words[D.Check(Int64(v1)+7)] := v7;
    begin D.Step(4078); goto B4078 end;
  B3849:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := LongInt(RorDWord(Cardinal(v3),v6 and 31));
    D.Words[D.Check(Int64(v1)+7)] := v7;
    begin D.Step(4078); goto B4078 end;
  B3860:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B3864:
    begin D.Step(4078); goto B4078 end;
  B3866:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(v2) - (52));
    v4 := Ord((v3>=0) and (v3<=8));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(3945); goto B3945 end else begin D.Step(3876); goto B3876 end;
  B3876:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B3879:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := v3 or (v6);
    D.Words[D.Check(Int64(v1)+7)] := v7;
    begin D.Step(4078); goto B4078 end;
  B3890:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := v3 and not (v6);
    D.Words[D.Check(Int64(v1)+7)] := v7;
    begin D.Step(4078); goto B4078 end;
  B3901:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := v3 and (v6);
    D.Words[D.Check(Int64(v1)+7)] := v7;
    begin D.Step(4078); goto B4078 end;
  B3912:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := v3 xor (v6);
    D.Words[D.Check(Int64(v1)+7)] := v7;
    begin D.Step(4078); goto B4078 end;
  B3923:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := LongInt(RolDWord(Cardinal(v3),v6 and 31));
    D.Words[D.Check(Int64(v1)+7)] := v7;
    begin D.Step(4078); goto B4078 end;
  B3934:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := LongInt(RorDWord(Cardinal(v3),v6 and 31));
    D.Words[D.Check(Int64(v1)+7)] := v7;
    begin D.Step(4078); goto B4078 end;
  B3945:
    v1 := D.Argument();
    begin D.Step(3946); goto B3946 end;
  B3946:
    D.Trap('TRAP 69');
    Exit;
  B3949:
    begin D.Step(4078); goto B4078 end;
  B3951:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(v2) - (52));
    v4 := Ord((v3>=0) and (v3<=8));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(4070); goto B4070 end else begin D.Step(3961); goto B3961 end;
  B3961:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B3964:
    v1 := D.ExternalWord(D.Target(1),7);
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+5)];
    v9 := D.Words[D.Check(Int64(v8)+7)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.Words[D.Check(Int64(v10)+6)];
    v12 := D.Words[D.Check(Int64(v11)+7)];
    v13 := D.Words[D.Check(D.Frame^+4)];
    v14 := LongInt(Int64(v13) + (7));
    D.ResultWord(v3);
    D.ResultWord(v6);
    D.ResultWord(v9);
    D.ResultWord(v12);
    D.ResultWord(v14);
    PC := 3983;
    D.IndirectCall();
    Exit;
  B3983:
    begin D.Step(4078); goto B4078 end;
  B3985:
    v1 := D.ExternalWord(D.Target(1),7);
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+5)];
    v9 := D.Words[D.Check(Int64(v8)+7)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.Words[D.Check(Int64(v10)+6)];
    v12 := D.Words[D.Check(Int64(v11)+7)];
    v13 := D.Words[D.Check(D.Frame^+4)];
    v14 := LongInt(Int64(v13) + (7));
    D.ResultWord(v3);
    D.ResultWord(v6);
    D.ResultWord(v9);
    D.ResultWord(v12);
    D.ResultWord(v14);
    PC := 4004;
    D.IndirectCall();
    Exit;
  B4004:
    begin D.Step(4078); goto B4078 end;
  B4006:
    v1 := D.ExternalWord(D.Target(1),7);
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+5)];
    v9 := D.Words[D.Check(Int64(v8)+7)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.Words[D.Check(Int64(v10)+6)];
    v12 := D.Words[D.Check(Int64(v11)+7)];
    v13 := D.Words[D.Check(D.Frame^+4)];
    v14 := LongInt(Int64(v13) + (7));
    D.ResultWord(v3);
    D.ResultWord(v6);
    D.ResultWord(v9);
    D.ResultWord(v12);
    D.ResultWord(v14);
    PC := 4025;
    D.IndirectCall();
    Exit;
  B4025:
    begin D.Step(4078); goto B4078 end;
  B4027:
    v1 := D.ExternalWord(D.Target(1),7);
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+5)];
    v9 := D.Words[D.Check(Int64(v8)+7)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.Words[D.Check(Int64(v10)+6)];
    v12 := D.Words[D.Check(Int64(v11)+7)];
    v13 := D.Words[D.Check(D.Frame^+4)];
    v14 := LongInt(Int64(v13) + (7));
    D.ResultWord(v3);
    D.ResultWord(v6);
    D.ResultWord(v9);
    D.ResultWord(v12);
    D.ResultWord(v14);
    PC := 4046;
    D.IndirectCall();
    Exit;
  B4046:
    begin D.Step(4078); goto B4078 end;
  B4048:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := LongInt(RolDWord(Cardinal(v3),v6 and 31));
    D.Words[D.Check(Int64(v1)+7)] := v7;
    begin D.Step(4078); goto B4078 end;
  B4059:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := LongInt(RorDWord(Cardinal(v3),v6 and 31));
    D.Words[D.Check(Int64(v1)+7)] := v7;
    begin D.Step(4078); goto B4078 end;
  B4070:
    v1 := D.Argument();
    begin D.Step(4071); goto B4071 end;
  B4071:
    D.Trap('TRAP 69');
    Exit;
  B4074:
    begin D.Step(4078); goto B4078 end;
  B4076:
    v1 := D.Argument();
    begin D.Step(4077); goto B4077 end;
  B4077:
    D.ReturnFrame();
    Exit;
  B4078:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine43;
  label B4082, B4087, B4091, B4098, B4099, B4106, B4107;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      4082: goto B4082;
      4087: goto B4087;
      4091: goto B4091;
      4098: goto B4098;
      4099: goto B4099;
      4106: goto B4106;
      4107: goto B4107;
    else D.Trap('invalid continuation') end;
  B4082:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (5));
    D.ResultWord(v3);
    PC := 4087;
    D.Enter(15,D.Frame^);
    Exit;
  B4087:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (6));
    D.ResultWord(v2);
    PC := 4091;
    D.Enter(15,D.Frame^);
    Exit;
  B4091:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 <> 1);
    if v4=0 then begin D.Step(4099); goto B4099 end else begin D.Step(4098); goto B4098 end;
  B4098:
    D.ReturnFrame();
    Exit;
  B4099:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 <> 1);
    if v4=0 then begin D.Step(4107); goto B4107 end else begin D.Step(4106); goto B4106 end;
  B4106:
    D.ReturnFrame();
    Exit;
  B4107:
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
  procedure Routine44;
  label B4120, B4125, B4132, B4133;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      4120: goto B4120;
      4125: goto B4125;
      4132: goto B4132;
      4133: goto B4133;
    else D.Trap('invalid continuation') end;
  B4120:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (6));
    D.ResultWord(v3);
    PC := 4125;
    D.Enter(15,D.Frame^);
    Exit;
  B4125:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 <> 1);
    if v4=0 then begin D.Step(4133); goto B4133 end else begin D.Step(4132); goto B4132 end;
  B4132:
    D.ReturnFrame();
    Exit;
  B4133:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    D.Words[D.Check(Int64(v1)+7)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+2)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine45;
  label B4142, B4153, B4163, B4169, B4175, B4180, B4185, B4191, B4195, B4199, B4201, B4204, B4209, B4212, B4217, B4223, B4230, B4231, B4238, B4239, B4252, B4255, B4257, B4267, B4269, B4274, B4277, B4279, B4289, B4291, B4296, B4329, B4335, B4336, B4344, B4347, B4349, B4359, B4361, B4368, B4373;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      4142: goto B4142;
      4153: goto B4153;
      4163: goto B4163;
      4169: goto B4169;
      4175: goto B4175;
      4180: goto B4180;
      4185: goto B4185;
      4191: goto B4191;
      4195: goto B4195;
      4199: goto B4199;
      4201: goto B4201;
      4204: goto B4204;
      4209: goto B4209;
      4212: goto B4212;
      4217: goto B4217;
      4223: goto B4223;
      4230: goto B4230;
      4231: goto B4231;
      4238: goto B4238;
      4239: goto B4239;
      4252: goto B4252;
      4255: goto B4255;
      4257: goto B4257;
      4267: goto B4267;
      4269: goto B4269;
      4274: goto B4274;
      4277: goto B4277;
      4279: goto B4279;
      4289: goto B4289;
      4291: goto B4291;
      4296: goto B4296;
      4329: goto B4329;
      4335: goto B4335;
      4336: goto B4336;
      4344: goto B4344;
      4347: goto B4347;
      4349: goto B4349;
      4359: goto B4359;
      4361: goto B4361;
      4368: goto B4368;
      4373: goto B4373;
    else D.Trap('invalid continuation') end;
  B4142:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+11)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v3 > 4);
    if v4=0 then begin D.Step(4163); goto B4163 end else begin D.Step(4153); goto B4153 end;
  B4153:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 4163;
    D.Enter(2,D.Frame^);
    Exit;
  B4163:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Check(D.Frame^+7);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 4169;
    D.Enter(6,D.Frame^);
    Exit;
  B4169:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Check(D.Frame^+8);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 4175;
    D.Enter(7,D.Frame^);
    Exit;
  B4175:
    D.Words[D.Check(D.Frame^+6)] := 0;
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.Words[D.Check(D.Frame^+11)] := v2;
    begin D.Step(4180); goto B4180 end;
  B4180:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(4209); goto B4209 end else begin D.Step(4185); goto B4185 end;
  B4185:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 11);
    if v3=0 then begin D.Step(4201); goto B4201 end else begin D.Step(4191); goto B4191 end;
  B4191:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := LongInt(Int64(v1) + (5));
    D.ResultWord(v2);
    PC := 4195;
    D.Enter(15,D.Frame^);
    Exit;
  B4195:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := LongInt(Int64(v1) + (6));
    D.ResultWord(v2);
    PC := 4199;
    D.Enter(15,D.Frame^);
    Exit;
  B4199:
    begin D.Step(4204); goto B4204 end;
  B4201:
    v1 := D.Check(D.Frame^+11);
    D.ResultWord(v1);
    PC := 4204;
    D.Enter(15,D.Frame^);
    Exit;
  B4204:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+11)] := v2;
    begin D.Step(4180); goto B4180 end;
  B4209:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.Words[D.Check(D.Frame^+11)] := v2;
    begin D.Step(4212); goto B4212 end;
  B4212:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(4373); goto B4373 end else begin D.Step(4217); goto B4217 end;
  B4217:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 11);
    if v3=0 then begin D.Step(4329); goto B4329 end else begin D.Step(4223); goto B4223 end;
  B4223:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 <> 1);
    if v4=0 then begin D.Step(4231); goto B4231 end else begin D.Step(4230); goto B4230 end;
  B4230:
    D.ReturnFrame();
    Exit;
  B4231:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 <> 1);
    if v4=0 then begin D.Step(4239); goto B4239 end else begin D.Step(4238); goto B4238 end;
  B4238:
    D.ReturnFrame();
    Exit;
  B4239:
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
    if v9<>0 then begin D.ResultWord(1); begin D.Step(4255); goto B4255 end end else begin D.Step(4252); goto B4252 end;
  B4252:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := Ord(v1 > v2);
    D.ResultWord(v3);
    begin D.Step(4255); goto B4255 end;
  B4255:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4269); goto B4269 end else begin D.Step(4257); goto B4257 end;
  B4257:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Pool()+344;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 4267;
    D.Enter(2,D.Frame^);
    Exit;
  B4267:
    begin D.Step(4368); goto B4368 end;
  B4269:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord(v1 < v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(4277); goto B4277 end end else begin D.Step(4274); goto B4274 end;
  B4274:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := Ord(v1 > v2);
    D.ResultWord(v3);
    begin D.Step(4277); goto B4277 end;
  B4277:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4291); goto B4291 end else begin D.Step(4279); goto B4279 end;
  B4279:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Pool()+349;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 4289;
    D.Enter(2,D.Frame^);
    Exit;
  B4289:
    begin D.Step(4368); goto B4368 end;
  B4291:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(4368); goto B4368 end else begin D.Step(4296); goto B4296 end;
  B4296:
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
    begin D.Step(4368); goto B4368 end;
  B4329:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 <> 1);
    if v3=0 then begin D.Step(4336); goto B4336 end else begin D.Step(4335); goto B4335 end;
  B4335:
    D.ReturnFrame();
    Exit;
  B4336:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 < v3);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(4347); goto B4347 end end else begin D.Step(4344); goto B4344 end;
  B4344:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := Ord(v1 > v2);
    D.ResultWord(v3);
    begin D.Step(4347); goto B4347 end;
  B4347:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4361); goto B4361 end else begin D.Step(4349); goto B4349 end;
  B4349:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Pool()+354;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 4359;
    D.Enter(2,D.Frame^);
    Exit;
  B4359:
    begin D.Step(4368); goto B4368 end;
  B4361:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Int64(v2) - (v3));
    if Cardinal(v4)>31 then D.Trap('set element');
    v5 := LongInt(Cardinal(1) shl v4);
    v6 := v1 or (v5);
    D.Words[D.Check(D.Frame^+6)] := v6;
    begin D.Step(4368); goto B4368 end;
  B4368:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+11)] := v2;
    begin D.Step(4212); goto B4212 end;
  B4373:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+2)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine46;
  label B4380, B4391, B4396, B4399, B4405, B4411, B4413, B4418, B4422, B4423, B4438, B4449, B4454, B4460, B4471, B4496, B4498, B4509, B4532, B4541;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      4380: goto B4380;
      4391: goto B4391;
      4396: goto B4396;
      4399: goto B4399;
      4405: goto B4405;
      4411: goto B4411;
      4413: goto B4413;
      4418: goto B4418;
      4422: goto B4422;
      4423: goto B4423;
      4438: goto B4438;
      4449: goto B4449;
      4454: goto B4454;
      4460: goto B4460;
      4471: goto B4471;
      4496: goto B4496;
      4498: goto B4498;
      4509: goto B4509;
      4532: goto B4532;
      4541: goto B4541;
    else D.Trap('invalid continuation') end;
  B4380:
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
    begin D.Step(4391); goto B4391 end;
  B4391:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(4418); goto B4418 end else begin D.Step(4396); goto B4396 end;
  B4396:
    v1 := D.Check(D.Frame^+10);
    D.ResultWord(v1);
    PC := 4399;
    D.Enter(15,D.Frame^);
    Exit;
  B4399:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 <> 1);
    if v3=0 then begin D.Step(4413); goto B4413 end else begin D.Step(4405); goto B4405 end;
  B4405:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 <> 2);
    if v3=0 then begin D.Step(4413); goto B4413 end else begin D.Step(4411); goto B4411 end;
  B4411:
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(4413); goto B4413 end;
  B4413:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+10)] := v2;
    begin D.Step(4391); goto B4391 end;
  B4418:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4423); goto B4423 end else begin D.Step(4422); goto B4422 end;
  B4422:
    D.ReturnFrame();
    Exit;
  B4423:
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
    PC := 4438;
    D.Invoke(D.Target(2),10);
    Exit;
  B4438:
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
    PC := 4449;
    D.Enter(5,D.Frame^);
    Exit;
  B4449:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(4541); goto B4541 end else begin D.Step(4454); goto B4454 end;
  B4454:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(4498); goto B4498 end else begin D.Step(4460); goto B4460 end;
  B4460:
    D.Words[D.Check(D.Frame^+7)] := 0;
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(4532); goto B4532 end else begin D.Step(4471); goto B4471 end;
  B4471:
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
    if v16=0 then begin D.Step(4471); goto B4471 end else begin D.Step(4496); goto B4496 end;
  B4496:
    begin D.Step(4532); goto B4532 end;
  B4498:
    D.Words[D.Check(D.Frame^+7)] := 0;
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(4532); goto B4532 end else begin D.Step(4509); goto B4509 end;
  B4509:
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
    if v17=0 then begin D.Step(4509); goto B4509 end else begin D.Step(4532); goto B4532 end;
  B4532:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Check(D.Frame^+9);
    v4 := D.Words[D.Check(D.Frame^+8)];
    Inc(D.Words[D.Check(v3)],v4);
    begin D.Step(4449); goto B4449 end;
  B4541:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+2)] := 2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine47;
  label B4545, B4553, B4558, B4559, B4566, B4570, B4571, B4579, B4585, B4587, B4591, B4592, B4602;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      4545: goto B4545;
      4553: goto B4553;
      4558: goto B4558;
      4559: goto B4559;
      4566: goto B4566;
      4570: goto B4570;
      4571: goto B4571;
      4579: goto B4579;
      4585: goto B4585;
      4587: goto B4587;
      4591: goto B4591;
      4592: goto B4592;
      4602: goto B4602;
    else D.Trap('invalid continuation') end;
  B4545:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Check(D.Frame^+5);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 4553;
    D.Enter(5,D.Frame^);
    Exit;
  B4553:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(4559); goto B4559 end else begin D.Step(4558); goto B4558 end;
  B4558:
    D.ReturnFrame();
    Exit;
  B4559:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 = 15);
    if v4=0 then begin D.Step(4571); goto B4571 end else begin D.Step(4566); goto B4566 end;
  B4566:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4570;
    D.Enter(45,D.Frame^);
    Exit;
  B4570:
    D.ReturnFrame();
    Exit;
  B4571:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 = 16);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(4585); goto B4585 end end else begin D.Step(4579); goto B4579 end;
  B4579:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 = 21);
    D.ResultWord(v4);
    begin D.Step(4585); goto B4585 end;
  B4585:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4592); goto B4592 end else begin D.Step(4587); goto B4587 end;
  B4587:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4591;
    D.Enter(46,D.Frame^);
    Exit;
  B4591:
    D.ReturnFrame();
    Exit;
  B4592:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 4602;
    D.Enter(2,D.Frame^);
    Exit;
  B4602:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine48;
  label B4603, B4625, B4635, B4641, B4663, B4666, B4682, B4698, B4714, B4730, B4746, B4762, B4778, B4779, B4783, B4789, B4810, B4813, B4814, B4820, B4840, B4843, B4860, B4877, B4878, B4895, B4896, B4906, B4907, B4911, B4917, B4920, B4936, B4941, B4958, B4974, B4991, B5001, B5002, B5018, B5043, B5104, B5110, B5111, B5121;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32: LongInt;
  begin
    case PC of
      4603: goto B4603;
      4625: goto B4625;
      4635: goto B4635;
      4641: goto B4641;
      4663: goto B4663;
      4666: goto B4666;
      4682: goto B4682;
      4698: goto B4698;
      4714: goto B4714;
      4730: goto B4730;
      4746: goto B4746;
      4762: goto B4762;
      4778: goto B4778;
      4779: goto B4779;
      4783: goto B4783;
      4789: goto B4789;
      4810: goto B4810;
      4813: goto B4813;
      4814: goto B4814;
      4820: goto B4820;
      4840: goto B4840;
      4843: goto B4843;
      4860: goto B4860;
      4877: goto B4877;
      4878: goto B4878;
      4895: goto B4895;
      4896: goto B4896;
      4906: goto B4906;
      4907: goto B4907;
      4911: goto B4911;
      4917: goto B4917;
      4920: goto B4920;
      4936: goto B4936;
      4941: goto B4941;
      4958: goto B4958;
      4974: goto B4974;
      4991: goto B4991;
      5001: goto B5001;
      5002: goto B5002;
      5018: goto B5018;
      5043: goto B5043;
      5104: goto B5104;
      5110: goto B5110;
      5111: goto B5111;
      5121: goto B5121;
    else D.Trap('invalid continuation') end;
  B4603:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+364;
    D.Words[D.Check(D.Frame^+10)] := v3;
    v4 := D.Pool()+371;
    D.Words[D.Check(D.Frame^+9)] := v4;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+6)];
    D.Words[D.Check(D.Frame^+6)] := v6;
    v7 := Ord(v6 = 2147483520);
    if v7=0 then begin D.Step(4635); goto B4635 end else begin D.Step(4625); goto B4625 end;
  B4625:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 4635;
    D.Enter(2,D.Frame^);
    Exit;
  B4635:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 6);
    if v3=0 then begin D.Step(4814); goto B4814 end else begin D.Step(4641); goto B4641 end;
  B4641:
    D.Words[D.Check(D.Frame^+7)] := 0;
    v1 := D.ExternalWord(D.Target(7),9);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(7),10);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (2 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := LongInt(Int64(v7) - (7));
    v9 := Ord((v8>=0) and (v8<=8));
    D.ResultWord(v8);
    if v9=0 then begin D.Step(4778); goto B4778 end else begin D.Step(4663); goto B4663 end;
  B4663:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B4666:
    v1 := D.ExternalWord(D.Target(7),9);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(7),10);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (2 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+3)];
    D.Words[D.Check(D.Frame^+7)] := v7;
    begin D.Step(4779); goto B4779 end;
  B4682:
    v1 := D.ExternalWord(D.Target(7),9);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(7),10);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (2 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+3)];
    D.Words[D.Check(D.Frame^+7)] := v7;
    begin D.Step(4779); goto B4779 end;
  B4698:
    v1 := D.ExternalWord(D.Target(7),9);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(7),10);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (2 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+3)];
    D.Words[D.Check(D.Frame^+7)] := v7;
    begin D.Step(4779); goto B4779 end;
  B4714:
    v1 := D.ExternalWord(D.Target(7),9);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(7),10);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (2 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+3)];
    D.Words[D.Check(D.Frame^+7)] := v7;
    begin D.Step(4779); goto B4779 end;
  B4730:
    v1 := D.ExternalWord(D.Target(7),9);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(7),10);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (2 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+3)];
    D.Words[D.Check(D.Frame^+7)] := v7;
    begin D.Step(4779); goto B4779 end;
  B4746:
    v1 := D.ExternalWord(D.Target(7),9);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(7),10);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (2 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+3)];
    D.Words[D.Check(D.Frame^+7)] := v7;
    begin D.Step(4779); goto B4779 end;
  B4762:
    v1 := D.ExternalWord(D.Target(7),9);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(7),10);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (2 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+3)];
    D.Words[D.Check(D.Frame^+7)] := v7;
    begin D.Step(4779); goto B4779 end;
  B4778:
    v1 := D.Argument();
    begin D.Step(4779); goto B4779 end;
  B4779:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=0 then begin D.Step(5121); goto B5121 end else begin D.Step(4783); goto B4783 end;
  B4783:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Global(4)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(5121); goto B5121 end else begin D.Step(4789); goto B4789 end;
  B4789:
    v1 := D.ExternalWord(D.Target(7),11);
    v2 := D.Words[D.Global(3)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.ExternalWord(D.Target(7),12);
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := LongInt(Cardinal(v4) shl (3 and 31));
    v7 := LongInt(Int64(v1) + (v6));
    D.Words[D.Check(Int64(v7)+6)] := 1;
    v8 := D.Words[D.Global(4)];
    v9 := Ord(v8 <= 1);
    if v9=0 then begin D.Step(5121); goto B5121 end else begin D.Step(4810); goto B4810 end;
  B4810:
    D.Trap('TRAP 72');
    Exit;
  B4813:
    D.ReturnFrame();
    Exit;
  B4814:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 7);
    if v3=0 then begin D.Step(4911); goto B4911 end else begin D.Step(4820); goto B4820 end;
  B4820:
    v1 := D.ExternalWord(D.Target(7),9);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(7),10);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (2 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := LongInt(Int64(v7) - (3));
    v9 := Ord((v8>=0) and (v8<=6));
    D.ResultWord(v8);
    if v9=0 then begin D.Step(4895); goto B4895 end else begin D.Step(4840); goto B4840 end;
  B4840:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B4843:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.ExternalWord(D.Target(7),9);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.ExternalWord(D.Target(7),10);
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := LongInt(Cardinal(v4) shl (2 and 31));
    v7 := LongInt(Int64(v2) + (v6));
    v8 := D.Words[D.Check(Int64(v7)+1)];
    D.Words[D.Check(Int64(v1)+7)] := v8;
    begin D.Step(4907); goto B4907 end;
  B4860:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.ExternalWord(D.Target(7),9);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.ExternalWord(D.Target(7),10);
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := LongInt(Cardinal(v4) shl (2 and 31));
    v7 := LongInt(Int64(v2) + (v6));
    v8 := D.Words[D.Check(Int64(v7)+1)];
    D.Words[D.Check(Int64(v1)+7)] := v8;
    begin D.Step(4907); goto B4907 end;
  B4877:
    D.ReturnFrame();
    Exit;
  B4878:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.ExternalWord(D.Target(7),9);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.ExternalWord(D.Target(7),10);
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := LongInt(Cardinal(v4) shl (2 and 31));
    v7 := LongInt(Int64(v2) + (v6));
    v8 := D.Words[D.Check(Int64(v7)+1)];
    D.Words[D.Check(Int64(v1)+7)] := v8;
    begin D.Step(4907); goto B4907 end;
  B4895:
    v1 := D.Argument();
    begin D.Step(4896); goto B4896 end;
  B4896:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Pool()+359;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(16);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 4906;
    D.Enter(2,D.Frame^);
    Exit;
  B4906:
    D.ReturnFrame();
    Exit;
  B4907:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+2)] := 1;
    D.ReturnFrame();
    Exit;
  B4911:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 4);
    if v3=0 then begin D.Step(5104); goto B5104 end else begin D.Step(4917); goto B4917 end;
  B4917:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(4974); goto B4974 end else begin D.Step(4920); goto B4920 end;
  B4920:
    v1 := D.ExternalWord(D.Target(7),11);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(7),12);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (3 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := Ord(v7=0);
    if v8=0 then begin D.Step(4974); goto B4974 end else begin D.Step(4936); goto B4936 end;
  B4936:
    v1 := D.Words[D.Global(4)];
    v2 := Ord(v1 > 1);
    if v2=0 then begin D.Step(5121); goto B5121 end else begin D.Step(4941); goto B4941 end;
  B4941:
    v1 := D.ExternalWord(D.Target(7),11);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(7),12);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (3 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+2)];
    v8 := Ord(v7 > 1);
    if v8=0 then begin D.Step(5121); goto B5121 end else begin D.Step(4958); goto B4958 end;
  B4958:
    v1 := D.ExternalWord(D.Target(7),11);
    v2 := D.Words[D.Global(3)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.ExternalWord(D.Target(7),12);
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := LongInt(Cardinal(v4) shl (3 and 31));
    v7 := LongInt(Int64(v1) + (v6));
    D.Words[D.Check(Int64(v7)+6)] := 1;
    D.ReturnFrame();
    Exit;
  B4974:
    v1 := D.ExternalWord(D.Target(7),11);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(7),12);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (3 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+2)];
    v8 := Ord(v7 <> 1);
    if v8=0 then begin D.Step(5002); goto B5002 end else begin D.Step(4991); goto B4991 end;
  B4991:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 5001;
    D.Enter(2,D.Frame^);
    Exit;
  B5001:
    D.ReturnFrame();
    Exit;
  B5002:
    v1 := D.ExternalWord(D.Target(7),11);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(7),12);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (3 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+7)];
    v8 := Ord(v7=0);
    if v8=0 then begin D.Step(5121); goto B5121 end else begin D.Step(5018); goto B5018 end;
  B5018:
    v1 := D.ExternalWord(D.Target(7),11);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(7),12);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (3 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    D.Words[D.Check(D.Frame^+11)] := v6;
    D.Words[D.Check(Int64(v6)+7)] := 1;
    v7 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v7)+5)] := 1;
    v8 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v8);
    D.SaveValues();
    D.ResultWord(4);
    PC := 5043;
    D.Invoke(D.Target(7),4);
    Exit;
  B5043:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+1)] := v2;
    v4 := D.ExternalWord(D.Target(7),6);
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := D.ExternalWord(D.Target(7),7);
    if (v6<0) or (v6>v7) then D.Trap('range');
    v8 := D.Words[D.Check(D.Frame^+11)];
    v9 := D.Words[D.Check(Int64(v8)+3)];
    D.Bytes[D.ByteIndex(v4,v6)] := Byte(v9);
    v10 := D.ExternalWord(D.Target(7),6);
    v11 := D.Words[D.Check(D.Frame^+11)];
    v12 := D.Words[D.Check(Int64(v11)+1)];
    v13 := LongInt(Int64(v12) + (1));
    v14 := D.ExternalWord(D.Target(7),7);
    if (v13<0) or (v13>v14) then D.Trap('range');
    v15 := D.Words[D.Check(D.Frame^+11)];
    v16 := D.Words[D.Check(Int64(v15)+3)];
    v17 := LongInt(RorDWord(Cardinal(v16),8 and 31));
    D.Bytes[D.ByteIndex(v10,v13)] := Byte(v17);
    v18 := D.ExternalWord(D.Target(7),6);
    v19 := D.Words[D.Check(D.Frame^+11)];
    v20 := D.Words[D.Check(Int64(v19)+1)];
    v21 := LongInt(Int64(v20) + (2));
    v22 := D.ExternalWord(D.Target(7),7);
    if (v21<0) or (v21>v22) then D.Trap('range');
    v23 := D.Words[D.Check(D.Frame^+11)];
    v24 := D.Words[D.Check(Int64(v23)+0)];
    D.Bytes[D.ByteIndex(v18,v21)] := Byte(v24);
    v25 := D.ExternalWord(D.Target(7),6);
    v26 := D.Words[D.Check(D.Frame^+11)];
    v27 := D.Words[D.Check(Int64(v26)+1)];
    v28 := LongInt(Int64(v27) + (3));
    v29 := D.ExternalWord(D.Target(7),7);
    if (v28<0) or (v28>v29) then D.Trap('range');
    v30 := D.Words[D.Check(D.Frame^+11)];
    v31 := D.Words[D.Check(Int64(v30)+0)];
    v32 := LongInt(RorDWord(Cardinal(v31),8 and 31));
    D.Bytes[D.ByteIndex(v25,v28)] := Byte(v32);
    D.ReturnFrame();
    Exit;
  B5104:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 5);
    if v3=0 then begin D.Step(5111); goto B5111 end else begin D.Step(5110); goto B5110 end;
  B5110:
    D.ReturnFrame();
    Exit;
  B5111:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 5121;
    D.Enter(2,D.Frame^);
    Exit;
  B5121:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine49;
  label B5122, B5130, B5140, B5144;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      5122: goto B5122;
      5130: goto B5130;
      5140: goto B5140;
      5144: goto B5144;
    else D.Trap('invalid continuation') end;
  B5122:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 <> 73);
    if v4=0 then begin D.Step(5140); goto B5140 end else begin D.Step(5130); goto B5130 end;
  B5130:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 5140;
    D.Enter(2,D.Frame^);
    Exit;
  B5140:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (6));
    D.ResultWord(v2);
    PC := 5144;
    D.Enter(15,D.Frame^);
    Exit;
  B5144:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine50;
  label B5145, B5152, B5159, B5164, B5169, B5176, B5181, B5183, B5193, B5197, B5205;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      5145: goto B5145;
      5152: goto B5152;
      5159: goto B5159;
      5164: goto B5164;
      5169: goto B5169;
      5176: goto B5176;
      5181: goto B5181;
      5183: goto B5183;
      5193: goto B5193;
      5197: goto B5197;
      5205: goto B5205;
    else D.Trap('invalid continuation') end;
  B5145:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (6));
    D.ResultWord(v3);
    PC := 5152;
    D.Enter(15,D.Frame^);
    Exit;
  B5152:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 = 1);
    if v4=0 then begin D.Step(5205); goto B5205 end else begin D.Step(5159); goto B5159 end;
  B5159:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Check(D.Frame^+5);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5164;
    D.Enter(6,D.Frame^);
    Exit;
  B5164:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Check(D.Frame^+6);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5169;
    D.Enter(7,D.Frame^);
    Exit;
  B5169:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := Ord(v3 < v4);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(5181); goto B5181 end end else begin D.Step(5176); goto B5176 end;
  B5176:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := Ord(v3 > v4);
    D.ResultWord(v5);
    begin D.Step(5181); goto B5181 end;
  B5181:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5197); goto B5197 end else begin D.Step(5183); goto B5183 end;
  B5183:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+380;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 5193;
    D.Enter(2,D.Frame^);
    Exit;
  B5193:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+7)] := v3;
    begin D.Step(5197); goto B5197 end;
  B5197:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := 1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    D.Words[D.Check(Int64(v2)+7)] := v4;
    begin D.Step(5205); goto B5205 end;
  B5205:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine51;
  label B5206, B5211, B5218, B5226;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      5206: goto B5206;
      5211: goto B5211;
      5218: goto B5218;
      5226: goto B5226;
    else D.Trap('invalid continuation') end;
  B5206:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (6));
    D.ResultWord(v3);
    PC := 5211;
    D.Enter(15,D.Frame^);
    Exit;
  B5211:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 = 1);
    if v4=0 then begin D.Step(5226); goto B5226 end else begin D.Step(5218); goto B5218 end;
  B5218:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := 1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    D.Words[D.Check(Int64(v2)+7)] := v4;
    begin D.Step(5226); goto B5226 end;
  B5226:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B5227, B5246, B5249, B5254, B5258, B5264, B5268, B5269, B5273, B5274, B5278, B5279, B5288, B5292, B5293, B5297, B5298, B5302, B5303, B5311, B5316, B5324, B5329, B5334, B5335, B5339, B5340, B5344, B5345, B5349, B5350, B5354, B5355, B5359, B5360, B5364, B5365, B5369, B5370, B5374, B5375, B5379, B5380, B5384, B5385, B5389, B5390, B5394, B5395, B5399, B5400, B5404, B5405, B5409, B5410, B5414, B5415, B5419, B5420, B5424, B5425, B5429, B5430, B5434, B5435, B5439, B5440, B5444, B5445, B5449, B5450, B5454, B5455, B5460, B5465, B5466, B5471, B5472, B5476, B5477, B5482, B5483, B5487, B5488, B5496, B5502, B5504, B5509, B5513, B5518, B5521, B5526, B5531, B5532, B5533, B5544;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      5227: goto B5227;
      5246: goto B5246;
      5249: goto B5249;
      5254: goto B5254;
      5258: goto B5258;
      5264: goto B5264;
      5268: goto B5268;
      5269: goto B5269;
      5273: goto B5273;
      5274: goto B5274;
      5278: goto B5278;
      5279: goto B5279;
      5288: goto B5288;
      5292: goto B5292;
      5293: goto B5293;
      5297: goto B5297;
      5298: goto B5298;
      5302: goto B5302;
      5303: goto B5303;
      5311: goto B5311;
      5316: goto B5316;
      5324: goto B5324;
      5329: goto B5329;
      5334: goto B5334;
      5335: goto B5335;
      5339: goto B5339;
      5340: goto B5340;
      5344: goto B5344;
      5345: goto B5345;
      5349: goto B5349;
      5350: goto B5350;
      5354: goto B5354;
      5355: goto B5355;
      5359: goto B5359;
      5360: goto B5360;
      5364: goto B5364;
      5365: goto B5365;
      5369: goto B5369;
      5370: goto B5370;
      5374: goto B5374;
      5375: goto B5375;
      5379: goto B5379;
      5380: goto B5380;
      5384: goto B5384;
      5385: goto B5385;
      5389: goto B5389;
      5390: goto B5390;
      5394: goto B5394;
      5395: goto B5395;
      5399: goto B5399;
      5400: goto B5400;
      5404: goto B5404;
      5405: goto B5405;
      5409: goto B5409;
      5410: goto B5410;
      5414: goto B5414;
      5415: goto B5415;
      5419: goto B5419;
      5420: goto B5420;
      5424: goto B5424;
      5425: goto B5425;
      5429: goto B5429;
      5430: goto B5430;
      5434: goto B5434;
      5435: goto B5435;
      5439: goto B5439;
      5440: goto B5440;
      5444: goto B5444;
      5445: goto B5445;
      5449: goto B5449;
      5450: goto B5450;
      5454: goto B5454;
      5455: goto B5455;
      5460: goto B5460;
      5465: goto B5465;
      5466: goto B5466;
      5471: goto B5471;
      5472: goto B5472;
      5476: goto B5476;
      5477: goto B5477;
      5482: goto B5482;
      5483: goto B5483;
      5487: goto B5487;
      5488: goto B5488;
      5496: goto B5496;
      5502: goto B5502;
      5504: goto B5504;
      5509: goto B5509;
      5513: goto B5513;
      5518: goto B5518;
      5521: goto B5521;
      5526: goto B5526;
      5531: goto B5531;
      5532: goto B5532;
      5533: goto B5533;
      5544: goto B5544;
    else D.Trap('invalid continuation') end;
  B5227:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+385;
    D.Words[D.Check(D.Frame^+6)] := v2;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := Ord((v5>=0) and (v5<=74));
    D.ResultWord(v5);
    if v6=0 then begin D.Step(5532); goto B5532 end else begin D.Step(5246); goto B5246 end;
  B5246:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B5249:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (6));
    D.ResultWord(v3);
    PC := 5254;
    D.Enter(15,D.Frame^);
    Exit;
  B5254:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    D.ResultWord(v3);
    PC := 5258;
    D.Enter(3,D.Frame^);
    Exit;
  B5258:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.ReturnFrame();
    Exit;
  B5264:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 5268;
    D.Enter(51,D.Frame^);
    Exit;
  B5268:
    D.ReturnFrame();
    Exit;
  B5269:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 5273;
    D.Enter(50,D.Frame^);
    Exit;
  B5273:
    D.ReturnFrame();
    Exit;
  B5274:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 5278;
    D.Enter(33,D.Frame^);
    Exit;
  B5278:
    D.ReturnFrame();
    Exit;
  B5279:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(Int64(v2)+2)] := 1;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(Int64(v4)+7)] := 0;
    D.ReturnFrame();
    Exit;
  B5288:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 5292;
    D.Enter(35,D.Frame^);
    Exit;
  B5292:
    D.ReturnFrame();
    Exit;
  B5293:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 5297;
    D.Enter(36,D.Frame^);
    Exit;
  B5297:
    D.ReturnFrame();
    Exit;
  B5298:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 5302;
    D.Enter(37,D.Frame^);
    Exit;
  B5302:
    D.ReturnFrame();
    Exit;
  B5303:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := LongInt(Int64(v5) + (7));
    D.ResultWord(v3);
    D.ResultWord(v6);
    PC := 5311;
    D.Enter(6,D.Frame^);
    Exit;
  B5311:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(Int64(v2)+2)] := 1;
    D.ReturnFrame();
    Exit;
  B5316:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := LongInt(Int64(v5) + (7));
    D.ResultWord(v3);
    D.ResultWord(v6);
    PC := 5324;
    D.Enter(7,D.Frame^);
    Exit;
  B5324:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(Int64(v2)+2)] := 1;
    D.ReturnFrame();
    Exit;
  B5329:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (6));
    D.ResultWord(v3);
    PC := 5334;
    D.Enter(15,D.Frame^);
    Exit;
  B5334:
    D.ReturnFrame();
    Exit;
  B5335:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 5339;
    D.Enter(34,D.Frame^);
    Exit;
  B5339:
    D.ReturnFrame();
    Exit;
  B5340:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 5344;
    D.Enter(34,D.Frame^);
    Exit;
  B5344:
    D.ReturnFrame();
    Exit;
  B5345:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 5349;
    D.Enter(38,D.Frame^);
    Exit;
  B5349:
    D.ReturnFrame();
    Exit;
  B5350:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 5354;
    D.Enter(39,D.Frame^);
    Exit;
  B5354:
    D.ReturnFrame();
    Exit;
  B5355:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 5359;
    D.Enter(40,D.Frame^);
    Exit;
  B5359:
    D.ReturnFrame();
    Exit;
  B5360:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 5364;
    D.Enter(41,D.Frame^);
    Exit;
  B5364:
    D.ReturnFrame();
    Exit;
  B5365:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 5369;
    D.Enter(41,D.Frame^);
    Exit;
  B5369:
    D.ReturnFrame();
    Exit;
  B5370:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 5374;
    D.Enter(41,D.Frame^);
    Exit;
  B5374:
    D.ReturnFrame();
    Exit;
  B5375:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 5379;
    D.Enter(41,D.Frame^);
    Exit;
  B5379:
    D.ReturnFrame();
    Exit;
  B5380:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 5384;
    D.Enter(41,D.Frame^);
    Exit;
  B5384:
    D.ReturnFrame();
    Exit;
  B5385:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 5389;
    D.Enter(41,D.Frame^);
    Exit;
  B5389:
    D.ReturnFrame();
    Exit;
  B5390:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 5394;
    D.Enter(43,D.Frame^);
    Exit;
  B5394:
    D.ReturnFrame();
    Exit;
  B5395:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 5399;
    D.Enter(42,D.Frame^);
    Exit;
  B5399:
    D.ReturnFrame();
    Exit;
  B5400:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 5404;
    D.Enter(42,D.Frame^);
    Exit;
  B5404:
    D.ReturnFrame();
    Exit;
  B5405:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 5409;
    D.Enter(42,D.Frame^);
    Exit;
  B5409:
    D.ReturnFrame();
    Exit;
  B5410:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 5414;
    D.Enter(42,D.Frame^);
    Exit;
  B5414:
    D.ReturnFrame();
    Exit;
  B5415:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 5419;
    D.Enter(42,D.Frame^);
    Exit;
  B5419:
    D.ReturnFrame();
    Exit;
  B5420:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 5424;
    D.Enter(42,D.Frame^);
    Exit;
  B5424:
    D.ReturnFrame();
    Exit;
  B5425:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 5429;
    D.Enter(42,D.Frame^);
    Exit;
  B5429:
    D.ReturnFrame();
    Exit;
  B5430:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 5434;
    D.Enter(42,D.Frame^);
    Exit;
  B5434:
    D.ReturnFrame();
    Exit;
  B5435:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 5439;
    D.Enter(42,D.Frame^);
    Exit;
  B5439:
    D.ReturnFrame();
    Exit;
  B5440:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 5444;
    D.Enter(42,D.Frame^);
    Exit;
  B5444:
    D.ReturnFrame();
    Exit;
  B5445:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 5449;
    D.Enter(42,D.Frame^);
    Exit;
  B5449:
    D.ReturnFrame();
    Exit;
  B5450:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 5454;
    D.Enter(42,D.Frame^);
    Exit;
  B5454:
    D.ReturnFrame();
    Exit;
  B5455:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (5));
    D.ResultWord(v3);
    PC := 5460;
    D.Enter(15,D.Frame^);
    Exit;
  B5460:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (6));
    D.ResultWord(v3);
    PC := 5465;
    D.Enter(15,D.Frame^);
    Exit;
  B5465:
    D.ReturnFrame();
    Exit;
  B5466:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (5));
    D.ResultWord(v3);
    PC := 5471;
    D.Enter(15,D.Frame^);
    Exit;
  B5471:
    D.ReturnFrame();
    Exit;
  B5472:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 5476;
    D.Enter(44,D.Frame^);
    Exit;
  B5476:
    D.ReturnFrame();
    Exit;
  B5477:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (5));
    D.ResultWord(v3);
    PC := 5482;
    D.Enter(15,D.Frame^);
    Exit;
  B5482:
    D.ReturnFrame();
    Exit;
  B5483:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 5487;
    D.Enter(47,D.Frame^);
    Exit;
  B5487:
    D.ReturnFrame();
    Exit;
  B5488:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := Ord(v4 = 3);
    if v5=0 then begin D.Step(5504); goto B5504 end else begin D.Step(5496); goto B5496 end;
  B5496:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 5502;
    D.Enter(48,D.Frame^);
    Exit;
  B5502:
    begin D.Step(5509); goto B5509 end;
  B5504:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (5));
    D.ResultWord(v3);
    PC := 5509;
    D.Enter(15,D.Frame^);
    Exit;
  B5509:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    begin D.Step(5513); goto B5513 end;
  B5513:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(5544); goto B5544 end else begin D.Step(5518); goto B5518 end;
  B5518:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 5521;
    D.Enter(49,D.Frame^);
    Exit;
  B5521:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(5513); goto B5513 end;
  B5526:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 5531;
    D.Enter(48,D.Frame^);
    Exit;
  B5531:
    D.ReturnFrame();
    Exit;
  B5532:
    v1 := D.Argument();
    begin D.Step(5533); goto B5533 end;
  B5533:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Pool()+2;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 5544;
    D.Enter(2,D.Frame^);
    Exit;
  B5544:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine53;
  label B5545, B5558, B5561, B5566, B5573, B5583, B5586, B5591, B5597, B5607, B5611, B5614, B5620, B5624, B5627, B5632, B5635, B5640, B5644, B5649, B5654, B5657, B5662, B5666, B5671;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      5545: goto B5545;
      5558: goto B5558;
      5561: goto B5561;
      5566: goto B5566;
      5573: goto B5573;
      5583: goto B5583;
      5586: goto B5586;
      5591: goto B5591;
      5597: goto B5597;
      5607: goto B5607;
      5611: goto B5611;
      5614: goto B5614;
      5620: goto B5620;
      5624: goto B5624;
      5627: goto B5627;
      5632: goto B5632;
      5635: goto B5635;
      5640: goto B5640;
      5644: goto B5644;
      5649: goto B5649;
      5654: goto B5654;
      5657: goto B5657;
      5662: goto B5662;
      5666: goto B5666;
      5671: goto B5671;
    else D.Trap('invalid continuation') end;
  B5545:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (4));
    D.ResultWord(v3);
    PC := 5558;
    D.Enter(15,D.Frame^);
    Exit;
  B5558:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(5561); goto B5561 end;
  B5561:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(5654); goto B5654 end else begin D.Step(5566); goto B5566 end;
  B5566:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 <> 75);
    if v3=0 then begin D.Step(5583); goto B5583 end else begin D.Step(5573); goto B5573 end;
  B5573:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 5583;
    D.Enter(2,D.Frame^);
    Exit;
  B5583:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(5586); goto B5586 end;
  B5586:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(5632); goto B5632 end else begin D.Step(5591); goto B5591 end;
  B5591:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 <> 11);
    if v3=0 then begin D.Step(5607); goto B5607 end else begin D.Step(5597); goto B5597 end;
  B5597:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 5607;
    D.Enter(2,D.Frame^);
    Exit;
  B5607:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (5));
    D.ResultWord(v2);
    PC := 5611;
    D.Enter(15,D.Frame^);
    Exit;
  B5611:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    PC := 5614;
    D.Enter(3,D.Frame^);
    Exit;
  B5614:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(5627); goto B5627 end else begin D.Step(5620); goto B5620 end;
  B5620:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (6));
    D.ResultWord(v2);
    PC := 5624;
    D.Enter(15,D.Frame^);
    Exit;
  B5624:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.ResultWord(v2);
    PC := 5627;
    D.Enter(3,D.Frame^);
    Exit;
  B5627:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(5586); goto B5586 end;
  B5632:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(5635); goto B5635 end;
  B5635:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(5649); goto B5649 end else begin D.Step(5640); goto B5640 end;
  B5640:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 5644;
    D.Enter(52,D.Frame^);
    Exit;
  B5644:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(5635); goto B5635 end;
  B5649:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(5561); goto B5561 end;
  B5654:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(5657); goto B5657 end;
  B5657:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(5671); goto B5671 end else begin D.Step(5662); goto B5662 end;
  B5662:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 5666;
    D.Enter(52,D.Frame^);
    Exit;
  B5666:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(5657); goto B5657 end;
  B5671:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine54;
  label B5672, B5685, B5697, B5704, B5710, B5715, B5724, B5729, B5734, B5738, B5743, B5750, B5754, B5756, B5763, B5767, B5769, B5779, B5784, B5787, B5792, B5796, B5801;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      5672: goto B5672;
      5685: goto B5685;
      5697: goto B5697;
      5704: goto B5704;
      5710: goto B5710;
      5715: goto B5715;
      5724: goto B5724;
      5729: goto B5729;
      5734: goto B5734;
      5738: goto B5738;
      5743: goto B5743;
      5750: goto B5750;
      5754: goto B5754;
      5756: goto B5756;
      5763: goto B5763;
      5767: goto B5767;
      5769: goto B5769;
      5779: goto B5779;
      5784: goto B5784;
      5787: goto B5787;
      5792: goto B5792;
      5796: goto B5796;
      5801: goto B5801;
    else D.Trap('invalid continuation') end;
  B5672:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := Ord(v5 <> 3);
    if v6=0 then begin D.Step(5697); goto B5697 end else begin D.Step(5685); goto B5685 end;
  B5685:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Pool()+460;
    v5 := -(1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(16);
    D.ResultWord(2147483520);
    D.ResultWord(v5);
    PC := 5697;
    D.Enter(2,D.Frame^);
    Exit;
  B5697:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.ResultWord(v4);
    PC := 5704;
    D.Invoke(D.Target(7),14);
    Exit;
  B5704:
    v1 := D.Argument();
    if (v1<0) or (v1>7) then D.Trap('range');
    D.Words[D.Check(D.Frame^+5)] := v1;
    if v1=0 then begin D.Step(5724); goto B5724 end else begin D.Step(5710); goto B5710 end;
  B5710:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 1);
    if v2=0 then begin D.Step(5724); goto B5724 end else begin D.Step(5715); goto B5715 end;
  B5715:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+465;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(12);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 5724;
    D.Enter(2,D.Frame^);
    Exit;
  B5724:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := LongInt(Int64(v2) + (5));
    D.ResultWord(v3);
    PC := 5729;
    D.Enter(15,D.Frame^);
    Exit;
  B5729:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := LongInt(Int64(v2) + (6));
    D.ResultWord(v3);
    PC := 5734;
    D.Enter(15,D.Frame^);
    Exit;
  B5734:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    begin D.Step(5738); goto B5738 end;
  B5738:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(5784); goto B5784 end else begin D.Step(5743); goto B5743 end;
  B5743:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 79);
    if v3=0 then begin D.Step(5756); goto B5756 end else begin D.Step(5750); goto B5750 end;
  B5750:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (4));
    D.ResultWord(v2);
    PC := 5754;
    D.Enter(15,D.Frame^);
    Exit;
  B5754:
    begin D.Step(5779); goto B5779 end;
  B5756:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 52);
    if v3=0 then begin D.Step(5769); goto B5769 end else begin D.Step(5763); goto B5763 end;
  B5763:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (6));
    D.ResultWord(v2);
    PC := 5767;
    D.Enter(15,D.Frame^);
    Exit;
  B5767:
    begin D.Step(5779); goto B5779 end;
  B5769:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 5779;
    D.Enter(2,D.Frame^);
    Exit;
  B5779:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(5738); goto B5738 end;
  B5784:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(5787); goto B5787 end;
  B5787:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(5801); goto B5801 end else begin D.Step(5792); goto B5792 end;
  B5792:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    PC := 5796;
    D.Enter(52,D.Frame^);
    Exit;
  B5796:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(5787); goto B5787 end;
  B5801:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine55;
  label B5802, B5813, B5821, B5824, B5825, B5829, B5832, B5837, B5841, B5846, B5852, B5855, B5860, B5864, B5869, B5873, B5874, B5877, B5882, B5886, B5891;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      5802: goto B5802;
      5813: goto B5813;
      5821: goto B5821;
      5824: goto B5824;
      5825: goto B5825;
      5829: goto B5829;
      5832: goto B5832;
      5837: goto B5837;
      5841: goto B5841;
      5846: goto B5846;
      5852: goto B5852;
      5855: goto B5855;
      5860: goto B5860;
      5864: goto B5864;
      5869: goto B5869;
      5873: goto B5873;
      5874: goto B5874;
      5877: goto B5877;
      5882: goto B5882;
      5886: goto B5886;
      5891: goto B5891;
    else D.Trap('invalid continuation') end;
  B5802:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v3 <> 2147483520);
    if v4=0 then begin D.Step(5846); goto B5846 end else begin D.Step(5813); goto B5813 end;
  B5813:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 = 73);
    if v4=0 then begin D.Step(5825); goto B5825 end else begin D.Step(5821); goto B5821 end;
  B5821:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 5824;
    D.Enter(54,D.Frame^);
    Exit;
  B5824:
    D.ReturnFrame();
    Exit;
  B5825:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (5));
    D.ResultWord(v2);
    PC := 5829;
    D.Enter(15,D.Frame^);
    Exit;
  B5829:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(5832); goto B5832 end;
  B5832:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(5891); goto B5891 end else begin D.Step(5837); goto B5837 end;
  B5837:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 5841;
    D.Enter(52,D.Frame^);
    Exit;
  B5841:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(5832); goto B5832 end;
  B5846:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(5874); goto B5874 end else begin D.Step(5852); goto B5852 end;
  B5852:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(5855); goto B5855 end;
  B5855:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(5869); goto B5869 end else begin D.Step(5860); goto B5860 end;
  B5860:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 5864;
    D.Enter(52,D.Frame^);
    Exit;
  B5864:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(5855); goto B5855 end;
  B5869:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (6));
    D.ResultWord(v2);
    PC := 5873;
    D.Enter(15,D.Frame^);
    Exit;
  B5873:
    D.ReturnFrame();
    Exit;
  B5874:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(5877); goto B5877 end;
  B5877:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(5891); goto B5891 end else begin D.Step(5882); goto B5882 end;
  B5882:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 5886;
    D.Enter(52,D.Frame^);
    Exit;
  B5886:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(5877); goto B5877 end;
  B5891:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine52;
  label B5892, B5917, B5920, B5924, B5930, B5934, B5939, B5958, B5963, B5967, B5972, B5980, B5984, B5985, B5989, B5995, B5999, B6004, B6009, B6014, B6015, B6023, B6029, B6031, B6036, B6040, B6046, B6049, B6054, B6059, B6067, B6080, B6089, B6097, B6103, B6107, B6113, B6117, B6122, B6126, B6131, B6135, B6140, B6144, B6150, B6154, B6159, B6163, B6164, B6168, B6169, B6176, B6181, B6186, B6191, B6196, B6197, B6202, B6207, B6208, B6213, B6221, B6226, B6227, B6232, B6239, B6244, B6245, B6250, B6258, B6269, B6276, B6286, B6292, B6297, B6304, B6309, B6310, B6317, B6322, B6323, B6331, B6337, B6339, B6344, B6349, B6356, B6361, B6362, B6370, B6376, B6378, B6383, B6388, B6389, B6397;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      5892: goto B5892;
      5917: goto B5917;
      5920: goto B5920;
      5924: goto B5924;
      5930: goto B5930;
      5934: goto B5934;
      5939: goto B5939;
      5958: goto B5958;
      5963: goto B5963;
      5967: goto B5967;
      5972: goto B5972;
      5980: goto B5980;
      5984: goto B5984;
      5985: goto B5985;
      5989: goto B5989;
      5995: goto B5995;
      5999: goto B5999;
      6004: goto B6004;
      6009: goto B6009;
      6014: goto B6014;
      6015: goto B6015;
      6023: goto B6023;
      6029: goto B6029;
      6031: goto B6031;
      6036: goto B6036;
      6040: goto B6040;
      6046: goto B6046;
      6049: goto B6049;
      6054: goto B6054;
      6059: goto B6059;
      6067: goto B6067;
      6080: goto B6080;
      6089: goto B6089;
      6097: goto B6097;
      6103: goto B6103;
      6107: goto B6107;
      6113: goto B6113;
      6117: goto B6117;
      6122: goto B6122;
      6126: goto B6126;
      6131: goto B6131;
      6135: goto B6135;
      6140: goto B6140;
      6144: goto B6144;
      6150: goto B6150;
      6154: goto B6154;
      6159: goto B6159;
      6163: goto B6163;
      6164: goto B6164;
      6168: goto B6168;
      6169: goto B6169;
      6176: goto B6176;
      6181: goto B6181;
      6186: goto B6186;
      6191: goto B6191;
      6196: goto B6196;
      6197: goto B6197;
      6202: goto B6202;
      6207: goto B6207;
      6208: goto B6208;
      6213: goto B6213;
      6221: goto B6221;
      6226: goto B6226;
      6227: goto B6227;
      6232: goto B6232;
      6239: goto B6239;
      6244: goto B6244;
      6245: goto B6245;
      6250: goto B6250;
      6258: goto B6258;
      6269: goto B6269;
      6276: goto B6276;
      6286: goto B6286;
      6292: goto B6292;
      6297: goto B6297;
      6304: goto B6304;
      6309: goto B6309;
      6310: goto B6310;
      6317: goto B6317;
      6322: goto B6322;
      6323: goto B6323;
      6331: goto B6331;
      6337: goto B6337;
      6339: goto B6339;
      6344: goto B6344;
      6349: goto B6349;
      6356: goto B6356;
      6361: goto B6361;
      6362: goto B6362;
      6370: goto B6370;
      6376: goto B6376;
      6378: goto B6378;
      6383: goto B6383;
      6388: goto B6388;
      6389: goto B6389;
      6397: goto B6397;
    else D.Trap('invalid continuation') end;
  B5892:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+473;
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
    if v10=0 then begin PC := 6480; Exit end else begin D.Step(5917); goto B5917 end;
  B5917:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B5920:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    begin D.Step(5924); goto B5924 end;
  B5924:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin PC := 6492; Exit end else begin D.Step(5930); goto B5930 end;
  B5930:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 5934;
    D.Enter(52,D.Frame^);
    Exit;
  B5934:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(5924); goto B5924 end;
  B5939:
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
    begin D.Step(5958); goto B5958 end;
  B5958:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(5972); goto B5972 end else begin D.Step(5963); goto B5963 end;
  B5963:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 5967;
    D.Enter(52,D.Frame^);
    Exit;
  B5967:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(5958); goto B5958 end;
  B5972:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    D.Words[D.Global(3)] := v3;
    v4 := D.Global(4);
    Dec(D.Words[D.Check(v4)],1);
    D.ReturnFrame();
    Exit;
  B5980:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 5984;
    D.Enter(25,D.Frame^);
    Exit;
  B5984:
    D.ReturnFrame();
    Exit;
  B5985:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    begin D.Step(5989); goto B5989 end;
  B5989:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin PC := 6492; Exit end else begin D.Step(5995); goto B5995 end;
  B5995:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 5999;
    D.Enter(52,D.Frame^);
    Exit;
  B5999:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(5989); goto B5989 end;
  B6004:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (5));
    D.ResultWord(v3);
    PC := 6009;
    D.Enter(15,D.Frame^);
    Exit;
  B6009:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (6));
    D.ResultWord(v3);
    PC := 6014;
    D.Enter(15,D.Frame^);
    Exit;
  B6014:
    D.ReturnFrame();
    Exit;
  B6015:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := Ord(v4 = 3);
    if v5=0 then begin D.Step(6031); goto B6031 end else begin D.Step(6023); goto B6023 end;
  B6023:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 6029;
    D.Enter(48,D.Frame^);
    Exit;
  B6029:
    begin D.Step(6036); goto B6036 end;
  B6031:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (5));
    D.ResultWord(v3);
    PC := 6036;
    D.Enter(15,D.Frame^);
    Exit;
  B6036:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    begin D.Step(6040); goto B6040 end;
  B6040:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin PC := 6492; Exit end else begin D.Step(6046); goto B6046 end;
  B6046:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 6049;
    D.Enter(49,D.Frame^);
    Exit;
  B6049:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(6040); goto B6040 end;
  B6054:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (4));
    D.ResultWord(v3);
    PC := 6059;
    D.Enter(15,D.Frame^);
    Exit;
  B6059:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := Ord(v4 = 1);
    if v5=0 then begin D.Step(6122); goto B6122 end else begin D.Step(6067); goto B6067 end;
  B6067:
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
    PC := 6080;
    D.Invoke(D.Target(2),9);
    Exit;
  B6080:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(Int64(v2)+2)] := 72;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(6097); goto B6097 end else begin D.Step(6089); goto B6089 end;
  B6089:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    D.Words[D.Check(Int64(v2)+4)] := v5;
    begin D.Step(6103); goto B6103 end;
  B6097:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    D.Words[D.Check(Int64(v2)+4)] := v5;
    begin D.Step(6103); goto B6103 end;
  B6103:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    begin D.Step(6107); goto B6107 end;
  B6107:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin PC := 6492; Exit end else begin D.Step(6113); goto B6113 end;
  B6113:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 6117;
    D.Enter(52,D.Frame^);
    Exit;
  B6117:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(6107); goto B6107 end;
  B6122:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    begin D.Step(6126); goto B6126 end;
  B6126:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(6140); goto B6140 end else begin D.Step(6131); goto B6131 end;
  B6131:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 6135;
    D.Enter(52,D.Frame^);
    Exit;
  B6135:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(6126); goto B6126 end;
  B6140:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    begin D.Step(6144); goto B6144 end;
  B6144:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin PC := 6492; Exit end else begin D.Step(6150); goto B6150 end;
  B6150:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 6154;
    D.Enter(52,D.Frame^);
    Exit;
  B6154:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(6144); goto B6144 end;
  B6159:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 6163;
    D.Enter(53,D.Frame^);
    Exit;
  B6163:
    D.ReturnFrame();
    Exit;
  B6164:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 6168;
    D.Enter(55,D.Frame^);
    Exit;
  B6168:
    D.ReturnFrame();
    Exit;
  B6169:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := Ord(v3 <> 2147483520);
    if v4=0 then begin D.Step(6181); goto B6181 end else begin D.Step(6176); goto B6176 end;
  B6176:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (4));
    D.ResultWord(v3);
    PC := 6181;
    D.Enter(15,D.Frame^);
    Exit;
  B6181:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(Int64(v2)+3)] := 2147483520;
    D.ReturnFrame();
    Exit;
  B6186:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (5));
    D.ResultWord(v3);
    PC := 6191;
    D.Enter(15,D.Frame^);
    Exit;
  B6191:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (6));
    D.ResultWord(v3);
    PC := 6196;
    D.Enter(15,D.Frame^);
    Exit;
  B6196:
    D.ReturnFrame();
    Exit;
  B6197:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (5));
    D.ResultWord(v3);
    PC := 6202;
    D.Enter(15,D.Frame^);
    Exit;
  B6202:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (6));
    D.ResultWord(v3);
    PC := 6207;
    D.Enter(15,D.Frame^);
    Exit;
  B6207:
    D.ReturnFrame();
    Exit;
  B6208:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (5));
    D.ResultWord(v3);
    PC := 6213;
    D.Enter(15,D.Frame^);
    Exit;
  B6213:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := Ord(v3 <> 2147483520);
    if v4=0 then begin PC := 6492; Exit end else begin D.Step(6221); goto B6221 end;
  B6221:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (6));
    D.ResultWord(v3);
    PC := 6226;
    D.Enter(15,D.Frame^);
    Exit;
  B6226:
    D.ReturnFrame();
    Exit;
  B6227:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (5));
    D.ResultWord(v3);
    PC := 6232;
    D.Enter(15,D.Frame^);
    Exit;
  B6232:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := Ord(v3 <> 2147483520);
    if v4=0 then begin PC := 6492; Exit end else begin D.Step(6239); goto B6239 end;
  B6239:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (6));
    D.ResultWord(v3);
    PC := 6244;
    D.Enter(15,D.Frame^);
    Exit;
  B6244:
    D.ReturnFrame();
    Exit;
  B6245:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (5));
    D.ResultWord(v3);
    PC := 6250;
    D.Enter(15,D.Frame^);
    Exit;
  B6250:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := Ord(v4 <> 1);
    if v5=0 then begin D.Step(6269); goto B6269 end else begin D.Step(6258); goto B6258 end;
  B6258:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Pool()+2;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 6269;
    D.Enter(2,D.Frame^);
    Exit;
  B6269:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(6286); goto B6286 end else begin D.Step(6276); goto B6276 end;
  B6276:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Pool()+469;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(15);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 6286;
    D.Enter(2,D.Frame^);
    Exit;
  B6286:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(Int64(v2)+2)] := 84;
    D.ReturnFrame();
    Exit;
  B6292:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (5));
    D.ResultWord(v3);
    PC := 6297;
    D.Enter(15,D.Frame^);
    Exit;
  B6297:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := Ord(v3 <> 2147483520);
    if v4=0 then begin PC := 6492; Exit end else begin D.Step(6304); goto B6304 end;
  B6304:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (6));
    D.ResultWord(v3);
    PC := 6309;
    D.Enter(15,D.Frame^);
    Exit;
  B6309:
    D.ReturnFrame();
    Exit;
  B6310:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := Ord(v3 <> 2147483520);
    if v4=0 then begin PC := 6492; Exit end else begin D.Step(6317); goto B6317 end;
  B6317:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (6));
    D.ResultWord(v3);
    PC := 6322;
    D.Enter(15,D.Frame^);
    Exit;
  B6322:
    D.ReturnFrame();
    Exit;
  B6323:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := Ord(v4 = 3);
    if v5=0 then begin D.Step(6339); goto B6339 end else begin D.Step(6331); goto B6331 end;
  B6331:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 6337;
    D.Enter(48,D.Frame^);
    Exit;
  B6337:
    begin D.Step(6344); goto B6344 end;
  B6339:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (4));
    D.ResultWord(v3);
    PC := 6344;
    D.Enter(15,D.Frame^);
    Exit;
  B6344:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (5));
    D.ResultWord(v3);
    PC := 6349;
    D.Enter(15,D.Frame^);
    Exit;
  B6349:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := Ord(v3 <> 2147483520);
    if v4=0 then begin PC := 6492; Exit end else begin D.Step(6356); goto B6356 end;
  B6356:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (6));
    D.ResultWord(v3);
    PC := 6361;
    D.Enter(15,D.Frame^);
    Exit;
  B6361:
    D.ReturnFrame();
    Exit;
  B6362:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := Ord(v4 = 3);
    if v5=0 then begin D.Step(6378); goto B6378 end else begin D.Step(6370); goto B6370 end;
  B6370:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 6376;
    D.Enter(48,D.Frame^);
    Exit;
  B6376:
    begin D.Step(6383); goto B6383 end;
  B6378:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (4));
    D.ResultWord(v3);
    PC := 6383;
    D.Enter(15,D.Frame^);
    Exit;
  B6383:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (5));
    D.ResultWord(v3);
    PC := 6388;
    D.Enter(15,D.Frame^);
    Exit;
  B6388:
    D.ReturnFrame();
    Exit;
  B6389:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := Ord(v4 = 3);
    if v5=0 then begin PC := 6405; Exit end else begin D.Step(6397); goto B6397 end;
  B6397:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 6403;
    D.Enter(48,D.Frame^);
    Exit;
  end;
  procedure Routine52_1;
  label B6403, B6405, B6410, B6415, B6420, B6421, B6425, B6426, B6429, B6430, B6434, B6435, B6439, B6440, B6444, B6445, B6449, B6450, B6454, B6455, B6459, B6460, B6464, B6465, B6469, B6470, B6474, B6475, B6479, B6480, B6481, B6492;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      6403: goto B6403;
      6405: goto B6405;
      6410: goto B6410;
      6415: goto B6415;
      6420: goto B6420;
      6421: goto B6421;
      6425: goto B6425;
      6426: goto B6426;
      6429: goto B6429;
      6430: goto B6430;
      6434: goto B6434;
      6435: goto B6435;
      6439: goto B6439;
      6440: goto B6440;
      6444: goto B6444;
      6445: goto B6445;
      6449: goto B6449;
      6450: goto B6450;
      6454: goto B6454;
      6455: goto B6455;
      6459: goto B6459;
      6460: goto B6460;
      6464: goto B6464;
      6465: goto B6465;
      6469: goto B6469;
      6470: goto B6470;
      6474: goto B6474;
      6475: goto B6475;
      6479: goto B6479;
      6480: goto B6480;
      6481: goto B6481;
      6492: goto B6492;
    else D.Trap('invalid continuation') end;
  B6403:
    begin D.Step(6410); goto B6410 end;
  B6405:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (4));
    D.ResultWord(v3);
    PC := 6410;
    D.Enter(15,D.Frame^);
    Exit;
  B6410:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (5));
    D.ResultWord(v3);
    PC := 6415;
    D.Enter(15,D.Frame^);
    Exit;
  B6415:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (6));
    D.ResultWord(v3);
    PC := 6420;
    D.Enter(15,D.Frame^);
    Exit;
  B6420:
    D.ReturnFrame();
    Exit;
  B6421:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 6425;
    D.Enter(24,D.Frame^);
    Exit;
  B6425:
    D.ReturnFrame();
    Exit;
  B6426:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 6429;
    D.Enter(14,D.Frame^);
    Exit;
  B6429:
    D.ReturnFrame();
    Exit;
  B6430:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 6434;
    D.Enter(16,D.Frame^);
    Exit;
  B6434:
    D.ReturnFrame();
    Exit;
  B6435:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 6439;
    D.Enter(28,D.Frame^);
    Exit;
  B6439:
    D.ReturnFrame();
    Exit;
  B6440:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 6444;
    D.Enter(26,D.Frame^);
    Exit;
  B6444:
    D.ReturnFrame();
    Exit;
  B6445:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 6449;
    D.Enter(26,D.Frame^);
    Exit;
  B6449:
    D.ReturnFrame();
    Exit;
  B6450:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 6454;
    D.Enter(30,D.Frame^);
    Exit;
  B6454:
    D.ReturnFrame();
    Exit;
  B6455:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 6459;
    D.Enter(18,D.Frame^);
    Exit;
  B6459:
    D.ReturnFrame();
    Exit;
  B6460:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 6464;
    D.Enter(19,D.Frame^);
    Exit;
  B6464:
    D.ReturnFrame();
    Exit;
  B6465:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 6469;
    D.Enter(18,D.Frame^);
    Exit;
  B6469:
    D.ReturnFrame();
    Exit;
  B6470:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 6474;
    D.Enter(19,D.Frame^);
    Exit;
  B6474:
    D.ReturnFrame();
    Exit;
  B6475:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 6479;
    D.Enter(23,D.Frame^);
    Exit;
  B6479:
    D.ReturnFrame();
    Exit;
  B6480:
    v1 := D.Argument();
    begin D.Step(6481); goto B6481 end;
  B6481:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Pool()+2;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 6492;
    D.Enter(2,D.Frame^);
    Exit;
  B6492:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B6493, B6505, B6508, B6524, B6529, B6533, B6538;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      6493: goto B6493;
      6505: goto B6505;
      6508: goto B6508;
      6524: goto B6524;
      6529: goto B6529;
      6533: goto B6533;
      6538: goto B6538;
    else D.Trap('invalid continuation') end;
  B6493:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 <> 70);
    if v4=0 then begin D.Step(6508); goto B6508 end else begin D.Step(6505); goto B6505 end;
  B6505:
    D.Trap('TRAP 72');
    Exit;
  B6508:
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
    begin D.Step(6524); goto B6524 end;
  B6524:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(6538); goto B6538 end else begin D.Step(6529); goto B6529 end;
  B6529:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 6533;
    D.Enter(52,D.Frame^);
    Exit;
  B6533:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(6524); goto B6524 end;
  B6538:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.Words[D.Global(3)] := v2;
    v3 := D.Global(4);
    Dec(D.Words[D.Check(v3)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B6545;
  begin
    case PC of
      6545: goto B6545;
    else D.Trap('invalid continuation') end;
  B6545:
    D.Words[D.Global(3)] := 2147483520;
    D.Words[D.Global(2)] := 0;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    224..295: Routine2;
    296..313: Routine3;
    314..528: Routine4;
    530..661: Routine6;
    662..795: Routine7;
    796..814: Routine9;
    818..857: Routine11;
    858..937: Routine10;
    938..949: Routine8;
    950..988: Routine12;
    995..1045: Routine13;
    1046..1235: Routine5;
    1236..1321: Routine14;
    1324..1502: Routine16;
    1503..1509: Routine17;
    1584..1655: Routine18;
    1658..1726: Routine20;
    1730..1781: Routine22;
    1782..1873: Routine21;
    1874..1885: Routine19;
    1886..2187: Routine23;
    2188..2200: Routine24;
    2237..2255: Routine25;
    2260..2355: Routine27;
    2362..2432: Routine26;
    2435..2494: Routine29;
    2495..2623: Routine28;
    2626..2714: Routine30;
    2717..2752: Routine31;
    2754..2785: Routine32;
    2786..2812: Routine33;
    2821..2846: Routine34;
    2850..2913: Routine35;
    2920..2964: Routine36;
    2971..3044: Routine37;
    3055..3104: Routine38;
    3108..3160: Routine39;
    3164..3218: Routine40;
    3222..3427: Routine41;
    3431..4078: Routine42;
    4082..4107: Routine43;
    4120..4133: Routine44;
    4142..4373: Routine45;
    4380..4541: Routine46;
    4545..4602: Routine47;
    4603..5121: Routine48;
    5122..5144: Routine49;
    5145..5205: Routine50;
    5206..5226: Routine51;
    5227..5544: Routine15;
    5545..5671: Routine53;
    5672..5801: Routine54;
    5802..5891: Routine55;
    5892..6397: Routine52;
    6403..6492: Routine52_1;
    6493..6538: Routine1;
    6545..6545: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

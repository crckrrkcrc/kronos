unit ExAot195_pf;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from bCad/pf.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init195(var Image: TCodeModule);
procedure Run195(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init195(var Image: TCodeModule);
  const DataBytes: array[0..1695] of Byte = (
    112,102,0,0,3,1,0,0,8,1,0,0,19,1,0,0,13,1,0,0,32,32,80,108,111,116,116,101,114,32,70,111,
    110,116,32,69,100,105,116,111,114,32,86,49,46,52,49,32,32,37,99,32,75,82,79,78,79,83,32,49,57,57,49,32,
    0,0,0,0,32,32,32,85,83,83,82,44,32,78,111,118,111,115,105,98,105,114,115,107,32,0,0,0,32,32,32,112,
    46,32,76,97,118,114,101,110,116,106,101,118,97,32,54,0,32,32,32,32,32,32,32,73,110,115,116,105,116,117,116,32,
    111,102,32,0,32,73,110,102,111,114,109,97,116,105,99,115,32,83,121,115,116,101,109,44,0,0,0,0,75,114,111,110,
    111,115,32,82,101,115,101,97,114,99,104,32,71,114,111,117,112,44,0,0,32,116,101,108,46,32,51,53,53,48,54,55,
    44,32,98,111,120,32,53,48,51,44,0,0,32,32,87,46,32,77,97,108,117,107,104,32,32,34,66,101,97,114,100,34,
    0,0,0,0,99,104,97,114,61,32,48,48,48,99,32,91,253,93,0,0,37,115,32,32,119,61,37,100,32,32,104,61,
    37,100,0,0,120,61,37,36,51,100,32,121,61,37,36,51,100,32,32,0,99,104,97,114,61,37,36,51,111,99,91,37,
    99,93,32,0,193,11,0,0,178,11,0,0,174,11,0,0,41,12,0,0,41,12,0,0,41,12,0,0,41,12,0,0,
    41,12,0,0,41,12,0,0,41,12,0,0,41,12,0,0,41,12,0,0,182,11,0,0,41,12,0,0,41,12,0,0,
    41,12,0,0,41,12,0,0,41,12,0,0,41,12,0,0,41,12,0,0,41,12,0,0,41,12,0,0,41,12,0,0,
    41,12,0,0,41,12,0,0,41,12,0,0,22,12,0,0,41,12,0,0,41,12,0,0,41,12,0,0,41,12,0,0,
    193,11,0,0,41,12,0,0,41,12,0,0,41,12,0,0,41,12,0,0,41,12,0,0,41,12,0,0,41,12,0,0,
    41,12,0,0,41,12,0,0,41,12,0,0,214,11,0,0,41,12,0,0,218,11,0,0,41,12,0,0,41,12,0,0,
    41,12,0,0,41,12,0,0,41,12,0,0,41,12,0,0,41,12,0,0,41,12,0,0,41,12,0,0,41,12,0,0,
    41,12,0,0,41,12,0,0,41,12,0,0,41,12,0,0,41,12,0,0,41,12,0,0,41,12,0,0,41,12,0,0,
    41,12,0,0,41,12,0,0,41,12,0,0,41,12,0,0,41,12,0,0,66,12,0,0,41,12,0,0,41,12,0,0,
    36,12,0,0,41,12,0,0,41,12,0,0,41,12,0,0,41,12,0,0,41,12,0,0,41,12,0,0,41,12,0,0,
    41,12,0,0,22,12,0,0,210,11,0,0,41,12,0,0,41,12,0,0,41,12,0,0,41,12,0,0,222,11,0,0,
    41,12,0,0,41,12,0,0,41,12,0,0,41,12,0,0,41,12,0,0,41,12,0,0,41,12,0,0,41,12,0,0,
    41,12,0,0,41,12,0,0,41,12,0,0,41,12,0,0,41,12,0,0,66,12,0,0,41,12,0,0,41,12,0,0,
    36,12,0,0,41,12,0,0,41,12,0,0,41,12,0,0,41,12,0,0,41,12,0,0,41,12,0,0,41,12,0,0,
    41,12,0,0,22,12,0,0,210,11,0,0,41,12,0,0,41,12,0,0,41,12,0,0,41,12,0,0,222,11,0,0,
    41,12,0,0,41,12,0,0,41,12,0,0,41,12,0,0,41,12,0,0,41,12,0,0,41,12,0,0,41,12,0,0,
    62,11,0,0,74,11,0,0,50,11,0,0,38,11,0,0,130,11,0,0,152,11,0,0,108,11,0,0,86,11,0,0,
    174,11,0,0,178,11,0,0,81,117,105,116,32,119,105,116,104,111,117,116,32,119,114,105,116,116,105,110,103,63,0,0,
    89,101,115,0,78,111,0,0,46,112,108,102,0,0,0,0,101,114,114,111,114,32,105,110,32,102,105,108,101,32,34,37,
    115,34,92,110,0,0,0,0,0,0,0,0,114,119,0,0,119,0,0,0,80,76,70,32,115,97,118,101,100,32,37,115,
    92,110,0,0,0,0,0,0,114,0,0,0,70,105,108,101,115,32,97,114,101,32,110,111,116,32,102,111,117,110,100,58,
    32,37,115,32,92,110,0,0,37,115,0,0,37,115,0,0,0,0,0,0,0,0,0,0,32,87,32,103,114,105,100,58,
    0,0,0,0,32,72,32,103,114,105,100,58,0,0,0,0,0,0,0,0,37,115,0,0,83,111,117,114,99,101,61,32,
    37,36,51,111,99,32,91,37,99,93,32,0,67,111,112,121,32,37,36,51,111,115,91,37,99,93,32,105,110,32,37,36,
    51,111,115,91,37,99,93,32,63,0,0,0,89,101,115,0,78,111,0,0,240,21,0,0,247,21,0,0,0,22,0,0,
    9,22,0,0,17,22,0,0,25,22,0,0,33,22,0,0,32,32,37,115,32,32,119,61,37,100,32,32,104,61,37,100,
    32,0,0,0,32,32,32,67,111,110,116,114,111,108,0,0,32,87,114,105,116,101,0,0,32,76,111,97,100,32,0,0,
    32,67,114,101,97,116,101,0,32,79,112,116,105,109,105,122,101,0,0,0,32,83,111,117,114,99,101,0,32,68,117,112,
    108,105,99,97,116,101,0,0,32,81,117,105,116,0,0,0,101,47,69,0,101,115,99,47,113,47,81,32,0,0,0,0,
    115,112,97,99,101,47,32,49,32,109,111,117,32,98,117,116,116,111,110,32,0,0,0,0,105,110,115,47,32,50,32,109,
    111,117,32,98,117,116,116,111,110,32,0,0,100,101,108,47,32,51,32,109,111,117,32,98,117,116,116,111,110,32,0,0,
    43,0,0,0,45,0,0,0,114,47,82,0,119,47,87,0,72,69,76,80,0,0,0,0,101,120,105,116,32,38,32,115,
    97,118,101,32,99,104,97,114,32,0,0,0,101,120,105,116,32,119,105,116,104,111,117,116,32,115,97,118,101,32,0,0,
    118,101,114,116,101,120,32,105,110,32,100,114,97,119,110,105,110,103,0,0,98,101,103,105,110,32,100,114,97,119,110,105,
    110,103,0,0,101,110,100,32,100,114,97,119,110,105,110,103,0,0,0,0,105,110,99,114,101,97,115,101,32,112,114,111,
    112,32,87,105,100,116,104,0,100,101,99,114,101,97,115,101,32,112,114,111,112,32,87,105,100,116,104,0,114,101,102,114,
    101,115,104,32,0,0,0,0,119,114,105,116,101,32,99,104,97,114,32,0,80,114,101,115,115,32,97,110,121,32,107,101,
    121,32,116,111,32,99,111,110,116,105,110,117,101,0,0,0,0,0,0,0,0,0,0,0,46,0,0,0,42,46,112,108,
    102,0,0,0,0,0,0,0,236,26,0,0,160,0,0,0,194,0,0,0,23,1,0,0,68,1,0,0,106,1,0,0,
    181,1,0,0,234,1,0,0,16,2,0,0,163,3,0,0,205,4,0,0,55,5,0,0,107,13,0,0,179,10,0,0,
    75,5,0,0,156,5,0,0,85,6,0,0,4,6,0,0,4,8,0,0,30,8,0,0,133,9,0,0,184,9,0,0,
    54,10,0,0,124,12,0,0,183,12,0,0,235,12,0,0,24,13,0,0,66,13,0,0,143,14,0,0,86,16,0,0,
    254,15,0,0,172,17,0,0,213,16,0,0,223,19,0,0,29,20,0,0,245,20,0,0,197,21,0,0,44,22,0,0,
    177,22,0,0,21,24,0,0,7,0,0,0,64,0,0,0,6,0,0,0,8,0,0,0,4,0,0,0,3,3,0,0);

  begin with Image do begin
    Name := 'pf'; Path := Name+'.pas';
    Pool := 378; Procs := 40; Code := Procs;
    Multi := 3; Extra := 843;
    Globals := 32; SetLength(Imports,11);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 7;
    Imports[1].Target := 37;
    Imports[2].Target := 189;
    Imports[3].Target := 67;
    Imports[4].Target := 68;
    Imports[5].Target := 134;
    Imports[6].Target := 34;
    Imports[7].Target := 36;
    Imports[8].Target := 72;
    Imports[9].Target := 6;
    Imports[10].Target := 45;
  end end;

procedure Run195(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B160, B167, B175, B184, B193;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      160: goto B160;
      167: goto B167;
      175: goto B175;
      184: goto B184;
      193: goto B193;
    else D.Trap('invalid continuation') end;
  B160:
    D.Reserve(5);
    D.Words[D.Check(D.Frame^+4)] := 0;
    PC := 167;
    D.Invoke(D.Target(3),2);
    Exit;
  B167:
    v1 := D.Argument();
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(193); goto B193 end else begin D.Step(175); goto B175 end;
  B175:
    v1 := D.Check(D.Frame^+5);
    v2 := D.Check(D.Frame^+6);
    v3 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 184;
    D.Invoke(D.Target(3),1);
    Exit;
  B184:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(175); goto B175 end else begin D.Step(193); goto B193 end;
  B193:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B194, B203, B206, B210, B214, B221, B224, B228, B235, B240, B244, B256, B259, B263, B264, B268, B269, B273, B274, B275;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      194: goto B194;
      203: goto B203;
      206: goto B206;
      210: goto B210;
      214: goto B214;
      221: goto B221;
      224: goto B224;
      228: goto B228;
      235: goto B235;
      240: goto B240;
      244: goto B244;
      256: goto B256;
      259: goto B259;
      263: goto B263;
      264: goto B264;
      268: goto B268;
      269: goto B269;
      273: goto B273;
      274: goto B274;
      275: goto B275;
    else D.Trap('invalid continuation') end;
  B194:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Pool()+1;
    D.Words[D.Check(D.Frame^+9)] := v4;
    begin D.Step(203); goto B203 end;
  B203:
    PC := 206;
    D.Invoke(D.Target(2),5);
    Exit;
  B206:
    v1 := D.Argument();
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(221); goto B221 end else begin D.Step(210); goto B210 end;
  B210:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 214;
    D.Invoke(D.Target(2),1);
    Exit;
  B214:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B221:
    PC := 224;
    D.Invoke(D.Target(3),2);
    Exit;
  B224:
    v1 := D.Argument();
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(203); goto B203 end else begin D.Step(228); goto B228 end;
  B228:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 235;
    D.Invoke(D.Target(3),1);
    Exit;
  B235:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Global(14)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(244); goto B244 end else begin D.Step(240); goto B240 end;
  B240:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B244:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Global(14)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := LongInt(Int64(v2) - (1));
    v4 := Ord((v3>=0) and (v3<=3));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(274); goto B274 end else begin D.Step(256); goto B256 end;
  B256:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B259:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    PC := 263;
    D.Enter(1,D.Frame^);
    Exit;
  B263:
    D.ReturnFrame();
    Exit;
  B264:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := 2;
    PC := 268;
    D.Enter(1,D.Frame^);
    Exit;
  B268:
    D.ReturnFrame();
    Exit;
  B269:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := 3;
    PC := 273;
    D.Enter(1,D.Frame^);
    Exit;
  B273:
    D.ReturnFrame();
    Exit;
  B274:
    v1 := D.Argument();
    begin D.Step(275); goto B275 end;
  B275:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B279;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      279: goto B279;
    else D.Trap('invalid continuation') end;
  B279:
    D.SaveValues();
    D.Words[D.Check(D.Frame^+8)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := v1 and (255);
    v3 := 0 or (v2);
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := LongInt(RolDWord(Cardinal(v3),8 and 31));
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := v5 and (255);
    v7 := v4 or (v6);
    D.Words[D.Check(D.Frame^+8)] := v7;
    v8 := LongInt(RolDWord(Cardinal(v7),8 and 31));
    D.Words[D.Check(D.Frame^+8)] := v8;
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := v9 and (255);
    v11 := v8 or (v10);
    D.Words[D.Check(D.Frame^+8)] := v11;
    v12 := LongInt(RolDWord(Cardinal(v11),8 and 31));
    D.Words[D.Check(D.Frame^+8)] := v12;
    v13 := D.Words[D.Check(D.Frame^+7)];
    v14 := v13 and (255);
    v15 := v12 or (v14);
    D.Words[D.Check(D.Frame^+8)] := v15;
    D.ResultWord(v15);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B324;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18: LongInt;
  begin
    case PC of
      324: goto B324;
    else D.Trap('invalid continuation') end;
  B324:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := v2 and (255);
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := LongInt(RorDWord(Cardinal(v4),8 and 31));
    D.Words[D.Check(D.Frame^+8)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := v7 and (255);
    D.Words[D.Check(Int64(v6)+0)] := v8;
    v9 := D.Words[D.Check(D.Frame^+8)];
    v10 := LongInt(RorDWord(Cardinal(v9),8 and 31));
    D.Words[D.Check(D.Frame^+8)] := v10;
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Words[D.Check(D.Frame^+8)];
    v13 := v12 and (255);
    D.Words[D.Check(Int64(v11)+0)] := v13;
    v14 := D.Words[D.Check(D.Frame^+8)];
    v15 := LongInt(RorDWord(Cardinal(v14),8 and 31));
    D.Words[D.Check(D.Frame^+8)] := v15;
    v16 := D.Words[D.Check(D.Frame^+4)];
    v17 := D.Words[D.Check(D.Frame^+8)];
    v18 := v17 and (255);
    D.Words[D.Check(Int64(v16)+0)] := v18;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B362, B375, B376, B388, B394, B400, B412, B431;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      362: goto B362;
      375: goto B375;
      376: goto B376;
      388: goto B388;
      394: goto B394;
      400: goto B400;
      412: goto B412;
      431: goto B431;
    else D.Trap('invalid continuation') end;
  B362:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := LongInt(Int64(v6) + (1));
    v8 := Ord(v4 > v7);
    if v8=0 then begin D.Step(376); goto B376 end else begin D.Step(375); goto B375 end;
  B375:
    D.ReturnFrame();
    Exit;
  B376:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := LongInt(Int64(v4) + (2));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v5);
    D.ResultWord(4);
    PC := 388;
    D.Invoke(D.Target(10),6);
    Exit;
  B388:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := Ord(v1 = v3);
    if v4=0 then begin D.Step(400); goto B400 end else begin D.Step(394); goto B394 end;
  B394:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Check(v1);
    if (v2<0) or (v2>D.Words[D.Check(v3+1)]) then D.Trap('dynamic array range');
    v4 := D.Words[v3];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+(v2))] := v5;
    D.ReturnFrame();
    Exit;
  B400:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := Ord(v3 >= v4);
    if v5=0 then begin D.Step(431); goto B431 end else begin D.Step(412); goto B412 end;
  B412:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Check(v1);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Check(v6);
    if (v7<0) or (v7>D.Words[D.Check(v8+1)]) then D.Trap('dynamic array range');
    v9 := D.Words[v8];
    v10 := D.Words[D.Check(Int64(v9)+(v7))];
    D.Words[D.Check(Int64(v5)+(v3))] := v10;
    v11 := D.Words[D.Check(D.Frame^+7)];
    v12 := LongInt(Int64(v11) - (1));
    D.Words[D.Check(D.Frame^+7)] := v12;
    v13 := D.Words[D.Check(D.Frame^+8)];
    v14 := Ord(v12 < v13);
    if v14=0 then begin D.Step(412); goto B412 end else begin D.Step(431); goto B431 end;
  B431:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Check(v1);
    if (v2<0) or (v2>D.Words[D.Check(v3+1)]) then D.Trap('dynamic array range');
    v4 := D.Words[v3];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+(v2))] := v5;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B437, B447, B448, B460, B479, B489;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      437: goto B437;
      447: goto B447;
      448: goto B448;
      460: goto B460;
      479: goto B479;
      489: goto B489;
    else D.Trap('invalid continuation') end;
  B437:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := Ord(v3 > v5);
    if v6=0 then begin D.Step(448); goto B448 end else begin D.Step(447); goto B447 end;
  B447:
    D.ReturnFrame();
    Exit;
  B448:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := LongInt(Int64(v3) - (1));
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := Ord(v1 <= v4);
    if v5=0 then begin D.Step(479); goto B479 end else begin D.Step(460); goto B460 end;
  B460:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Check(v1);
    if (v2<0) or (v2>D.Words[D.Check(v3+1)]) then D.Trap('dynamic array range');
    v4 := D.Words[v3];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := LongInt(Int64(v6) + (1));
    v8 := D.Check(v5);
    if (v7<0) or (v7>D.Words[D.Check(v8+1)]) then D.Trap('dynamic array range');
    v9 := D.Words[v8];
    v10 := D.Words[D.Check(Int64(v9)+(v7))];
    D.Words[D.Check(Int64(v4)+(v2))] := v10;
    v11 := D.Words[D.Check(D.Frame^+6)];
    v12 := LongInt(Int64(v11) + (1));
    D.Words[D.Check(D.Frame^+6)] := v12;
    v13 := D.Words[D.Check(D.Frame^+7)];
    v14 := Ord(v12 > v13);
    if v14=0 then begin D.Step(460); goto B460 end else begin D.Step(479); goto B479 end;
  B479:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(4);
    PC := 489;
    D.Invoke(D.Target(10),6);
    Exit;
  B489:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B490, B525;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26: LongInt;
  begin
    case PC of
      490: goto B490;
      525: goto B525;
    else D.Trap('invalid continuation') end;
  B490:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := 9+1;
    v6 := D.Reserve(v5);
    D.Words[D.Check(D.Frame^+5)] := v6;
    D.CopyWords(v6,v4,v5);
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := 3+1;
    v9 := D.Reserve(v8);
    D.Words[D.Check(D.Frame^+4)] := v9;
    D.CopyWords(v9,v7,v8);
    v10 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+7)] := v10;
    v11 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v11);
    v12 := D.Words[D.Check(D.Frame^+5)];
    v13 := D.Words[D.Check(D.Frame^+7)];
    v14 := D.Words[D.Check(Int64(v13)+0)];
    v15 := D.Words[D.Check(D.Frame^+7)];
    v16 := D.Words[D.Check(Int64(v15)+1)];
    v17 := D.Words[D.Check(D.Frame^+7)];
    v18 := D.Words[D.Check(Int64(v17)+0)];
    v19 := D.Words[D.Check(D.Frame^+7)];
    v20 := D.Words[D.Check(Int64(v19)+2)];
    v21 := LongInt(Int64(v18) + (v20));
    v22 := D.Words[D.Check(D.Frame^+7)];
    v23 := D.Words[D.Check(Int64(v22)+1)];
    v24 := D.Words[D.Check(D.Frame^+7)];
    v25 := D.Words[D.Check(Int64(v24)+3)];
    v26 := LongInt(Int64(v23) + (v25));
    D.ResultWord(v12);
    D.ResultWord(v14);
    D.ResultWord(v16);
    D.ResultWord(v21);
    D.ResultWord(v26);
    PC := 525;
    D.Invoke(D.Target(6),38);
    Exit;
  B525:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B528, B546, B600, B609, B639, B691, B736, B768, B800, B832, B864, B896, B928;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      528: goto B528;
      546: goto B546;
      600: goto B600;
      609: goto B609;
      639: goto B639;
      691: goto B691;
      736: goto B736;
      768: goto B768;
      800: goto B800;
      832: goto B832;
      864: goto B864;
      896: goto B896;
      928: goto B928;
    else D.Trap('invalid continuation') end;
  B528:
    D.Reserve(3);
    v1 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(10);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(13)];
    D.ResultWord(v3);
    D.ResultWord(480);
    D.ResultWord(360);
    PC := 546;
    D.Invoke(D.Target(6),6);
    Exit;
  B546:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(13)];
    v3 := LongInt(Int64(v2) + (15));
    D.ForwardWords(v1,v3,10);
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v4) + (4));
    D.Words[D.Check(D.Frame^+6)] := v5;
    D.Words[D.Check(Int64(v5)+0)] := 0;
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v6)+1)] := 0;
    v7 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v7)+3)] := 358;
    v8 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v8)+2)] := 478;
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+6)] := v9;
    D.Words[D.Check(Int64(v9)+0)] := 3;
    v10 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v10)+1)] := 3;
    v11 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v11)+3)] := 334;
    v12 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v12)+2)] := 472;
    v13 := D.Words[D.Global(13)];
    v14 := D.Words[D.Check(D.Frame^+5)];
    v15 := LongInt(Int64(v14) + (4));
    v16 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v13);
    D.ResultWord(v15);
    D.ResultWord(v16);
    D.ResultWord(1);
    D.ResultWord(0);
    PC := 600;
    D.Invoke(D.Target(9),3);
    Exit;
  B600:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.ExternalWord(D.Target(9),9);
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Words[D.Global(13)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 609;
    D.Enter(7,D.Frame^);
    Exit;
  B609:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    D.Words[D.Check(Int64(v1)+0)] := 3;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.ExternalWord(D.Target(9),17);
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := LongInt(Int64(v4) + (6));
    D.Words[D.Check(Int64(v2)+3)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v6)+1)] := 337;
    v7 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v7)+2)] := 472;
    v8 := D.Words[D.Global(13)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(1);
    D.ResultWord(0);
    PC := 639;
    D.Invoke(D.Target(9),1);
    Exit;
  B639:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.ExternalWord(D.Target(9),10);
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+3)] := 0;
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v4)+0)] := 3;
    v5 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := D.Reserve(4);
    v7 := D.Words[D.Global(13)];
    D.Words[D.Check(Int64(v6)+0)] := v7;
    v8 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v6)+1)] := v8;
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    v11 := LongInt(Int64(v10) + (15));
    D.Words[D.Check(Int64(v6)+2)] := v11;
    v12 := D.Words[D.Check(D.Frame^+4)];
    v13 := D.Words[D.Check(Int64(v12)+1)];
    v14 := LongInt(Int64(v13) + (4));
    D.Words[D.Check(Int64(v6)+3)] := v14;
    v15 := D.ExternalWord(D.Target(9),17);
    v16 := D.Pool()+5;
    D.ResultWord(v15);
    D.ResultWord(v16);
    D.ResultWord(44);
    D.SaveValues();
    v17 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v17)+0)] := 176;
    D.RestoreValues(v17);
    D.ResultWord(0);
    PC := 691;
    D.Invoke(D.Target(6),47);
    Exit;
  B691:
    D.Release(5);
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.ExternalWord(D.Target(9),8);
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.ExternalWord(D.Target(9),9);
    D.Words[D.Check(Int64(v3)+3)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v5)+0)] := 0;
    v6 := D.Reserve(4);
    v7 := D.Words[D.Global(13)];
    D.Words[D.Check(Int64(v6)+0)] := v7;
    v8 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v6)+1)] := v8;
    D.Words[D.Check(Int64(v6)+2)] := 325;
    D.Words[D.Check(Int64(v6)+3)] := 130;
    v9 := D.ExternalWord(D.Target(9),17);
    v10 := D.Pool()+17;
    v11 := -(1);
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(21);
    D.ResultWord(2147483520);
    D.ResultWord(v11);
    PC := 736;
    D.Invoke(D.Target(6),47);
    Exit;
  B736:
    D.Release(4);
    v1 := D.Reserve(4);
    v2 := D.Words[D.Global(13)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    D.Words[D.Check(Int64(v1)+2)] := 325;
    D.Words[D.Check(Int64(v1)+3)] := 115;
    v4 := D.ExternalWord(D.Target(9),17);
    v5 := D.Pool()+23;
    v6 := -(1);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(19);
    D.ResultWord(2147483520);
    D.ResultWord(v6);
    PC := 768;
    D.Invoke(D.Target(6),47);
    Exit;
  B768:
    D.Release(4);
    v1 := D.Reserve(4);
    v2 := D.Words[D.Global(13)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    D.Words[D.Check(Int64(v1)+2)] := 325;
    D.Words[D.Check(Int64(v1)+3)] := 100;
    v4 := D.ExternalWord(D.Target(9),17);
    v5 := D.Pool()+28;
    v6 := -(1);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(19);
    D.ResultWord(2147483520);
    D.ResultWord(v6);
    PC := 800;
    D.Invoke(D.Target(6),47);
    Exit;
  B800:
    D.Release(4);
    v1 := D.Reserve(4);
    v2 := D.Words[D.Global(13)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    D.Words[D.Check(Int64(v1)+2)] := 325;
    D.Words[D.Check(Int64(v1)+3)] := 85;
    v4 := D.ExternalWord(D.Target(9),17);
    v5 := D.Pool()+33;
    v6 := -(1);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(20);
    D.ResultWord(2147483520);
    D.ResultWord(v6);
    PC := 832;
    D.Invoke(D.Target(6),47);
    Exit;
  B832:
    D.Release(4);
    v1 := D.Reserve(4);
    v2 := D.Words[D.Global(13)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    D.Words[D.Check(Int64(v1)+2)] := 322;
    D.Words[D.Check(Int64(v1)+3)] := 70;
    v4 := D.ExternalWord(D.Target(9),17);
    v5 := D.Pool()+39;
    v6 := -(1);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(22);
    D.ResultWord(2147483520);
    D.ResultWord(v6);
    PC := 864;
    D.Invoke(D.Target(6),47);
    Exit;
  B864:
    D.Release(4);
    v1 := D.Reserve(4);
    v2 := D.Words[D.Global(13)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    D.Words[D.Check(Int64(v1)+2)] := 325;
    D.Words[D.Check(Int64(v1)+3)] := 55;
    v4 := D.ExternalWord(D.Target(9),17);
    v5 := D.Pool()+45;
    v6 := -(1);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(22);
    D.ResultWord(2147483520);
    D.ResultWord(v6);
    PC := 896;
    D.Invoke(D.Target(6),47);
    Exit;
  B896:
    D.Release(4);
    v1 := D.Reserve(4);
    v2 := D.Words[D.Global(13)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    D.Words[D.Check(Int64(v1)+2)] := 325;
    D.Words[D.Check(Int64(v1)+3)] := 40;
    v4 := D.ExternalWord(D.Target(9),17);
    v5 := D.Pool()+51;
    v6 := -(1);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(20);
    D.ResultWord(2147483520);
    D.ResultWord(v6);
    PC := 928;
    D.Invoke(D.Target(6),47);
    Exit;
  B928:
    D.Release(4);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B931, B958, B968, B974, B989, B1010, B1012, B1037, B1085, B1103, B1179, B1212, B1228;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40, v41, v42, v43, v44, v45, v46: LongInt;
  begin
    case PC of
      931: goto B931;
      958: goto B958;
      968: goto B968;
      974: goto B974;
      989: goto B989;
      1010: goto B1010;
      1012: goto B1012;
      1037: goto B1037;
      1085: goto B1085;
      1103: goto B1103;
      1179: goto B1179;
      1212: goto B1212;
      1228: goto B1228;
    else D.Trap('invalid continuation') end;
  B931:
    D.Reserve(12);
    v1 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(10);
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Reserve(10);
    D.Words[D.Check(D.Frame^+8)] := v5;
    v6 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+13)] := v6;
    v7 := D.Reserve(10);
    D.Words[D.Check(D.Frame^+14)] := v7;
    v8 := D.Words[D.Global(12)];
    D.ResultWord(v8);
    PC := 958;
    D.Invoke(D.Target(6),4);
    Exit;
  B958:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Global(12)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := D.Words[D.Global(12)];
    v5 := D.Words[D.Check(Int64(v4)+3)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 968;
    D.Invoke(D.Target(6),8);
    Exit;
  B968:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 < 12);
    if v3=0 then begin D.Step(1012); goto B1012 end else begin D.Step(974); goto B974 end;
  B974:
    v1 := D.Words[D.Global(12)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.ExternalWord(D.Target(9),17);
    v3 := D.Pool()+57;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(14);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 989;
    D.Invoke(D.Target(6),52);
    Exit;
  B989:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := LongInt(Int64(v2) + (12));
    v4 := D.Words[D.Global(4)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := LongInt(Int64(v5) + (1));
    v7 := D.Words[D.Global(9)];
    v8 := LongInt(Int64(v6) * (v7));
    v9 := D.ExternalWord(D.Target(9),17);
    v10 := D.Words[D.Check(Int64(v9)+1)];
    v11 := LongInt(Int64(v10) + (v10));
    v12 := LongInt(Int64(v8) + (v11));
    v13 := D.Check(Int64(v12)+36);
    D.ResultWord(v3);
    D.ResultWord(v13);
    PC := 1010;
    D.Invoke(D.Target(6),6);
    Exit;
  B1010:
    begin D.Step(1037); goto B1037 end;
  B1012:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Global(4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Global(9)];
    v5 := LongInt(Int64(v3) * (v4));
    v6 := D.Check(Int64(v5)+36);
    v7 := D.Words[D.Global(4)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    v9 := LongInt(Int64(v8) + (1));
    v10 := D.Words[D.Global(9)];
    v11 := LongInt(Int64(v9) * (v10));
    v12 := D.ExternalWord(D.Target(9),17);
    v13 := D.Words[D.Check(Int64(v12)+1)];
    v14 := LongInt(Int64(v13) + (v13));
    v15 := LongInt(Int64(v11) + (v14));
    v16 := D.Check(Int64(v15)+36);
    D.ResultWord(v1);
    D.ResultWord(v6);
    D.ResultWord(v16);
    PC := 1037;
    D.Invoke(D.Target(6),6);
    Exit;
  B1037:
    D.Words[D.Check(D.Frame^+9)] := 22;
    v1 := D.ExternalWord(D.Target(9),17);
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Check(Int64(v2)+24);
    D.Words[D.Check(D.Frame^+10)] := v3;
    v4 := D.Words[D.Global(12)];
    v5 := D.Check(Int64(v4)+29);
    D.Words[D.Check(D.Frame^+15)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(D.Frame^+15)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := LongInt(Int64(v8) + (3));
    D.Words[D.Check(Int64(v6)+0)] := v9;
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.Words[D.Check(D.Frame^+15)];
    v12 := D.Words[D.Check(Int64(v11)+2)];
    v13 := LongInt(Int64(v12) - (6));
    D.Words[D.Check(Int64(v10)+2)] := v13;
    v14 := D.Words[D.Check(D.Frame^+4)];
    v15 := D.Words[D.Check(D.Frame^+15)];
    v16 := D.Words[D.Check(Int64(v15)+0)];
    v17 := LongInt(Int64(v16) + (3));
    D.Words[D.Check(Int64(v14)+1)] := v17;
    v18 := D.Words[D.Check(D.Frame^+4)];
    v19 := D.Words[D.Check(D.Frame^+15)];
    v20 := D.Words[D.Check(Int64(v19)+3)];
    v21 := LongInt(Int64(v20) - (6));
    D.Words[D.Check(Int64(v18)+3)] := v21;
    v22 := D.Words[D.Global(12)];
    v23 := D.Check(Int64(v22)+19);
    v24 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v22);
    D.ResultWord(v23);
    D.ResultWord(v24);
    D.ResultWord(1);
    D.ResultWord(0);
    PC := 1085;
    D.Invoke(D.Target(9),3);
    Exit;
  B1085:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Global(13)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := D.Words[D.Global(12)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := LongInt(Int64(v3) - (v5));
    v7 := SarLongInt(v6,1 and 31);
    v8 := D.Words[D.Global(13)];
    v9 := D.Words[D.Check(Int64(v8)+3)];
    v10 := D.Words[D.Global(12)];
    v11 := D.Words[D.Check(Int64(v10)+3)];
    v12 := LongInt(Int64(v9) - (v11));
    v13 := SarLongInt(v12,1 and 31);
    D.ResultWord(v1);
    D.ResultWord(v7);
    D.ResultWord(v13);
    PC := 1103;
    D.Invoke(D.Target(6),5);
    Exit;
  B1103:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Global(12)];
    v3 := D.Check(Int64(v2)+25);
    D.ForwardWords(v1,v3,10);
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+15)] := v4;
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Global(9)];
    v7 := LongInt(Int64(v5) - (v6));
    v8 := LongInt(Int64(v7) - (3));
    D.Words[D.Check(Int64(v4)+0)] := v8;
    v9 := D.Words[D.Check(D.Frame^+15)];
    v10 := D.Words[D.Check(D.Frame^+10)];
    v11 := D.Words[D.Global(9)];
    v12 := LongInt(Int64(v10) - (v11));
    v13 := LongInt(Int64(v12) - (3));
    D.Words[D.Check(Int64(v9)+1)] := v13;
    v14 := D.Words[D.Check(D.Frame^+15)];
    v15 := D.Words[D.Global(4)];
    v16 := D.Words[D.Check(Int64(v15)+0)];
    v17 := LongInt(Int64(v16) + (1));
    v18 := D.Words[D.Global(9)];
    v19 := LongInt(Int64(v17) * (v18));
    v20 := LongInt(Int64(v19) + (6));
    D.Words[D.Check(Int64(v14)+2)] := v20;
    v21 := D.Words[D.Check(D.Frame^+15)];
    v22 := D.Words[D.Global(4)];
    v23 := D.Words[D.Check(Int64(v22)+1)];
    v24 := LongInt(Int64(v23) + (1));
    v25 := D.Words[D.Global(9)];
    v26 := LongInt(Int64(v24) * (v25));
    v27 := LongInt(Int64(v26) + (6));
    D.Words[D.Check(Int64(v21)+3)] := v27;
    v28 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+15)] := v28;
    v29 := D.Words[D.Check(D.Frame^+6)];
    v30 := D.Words[D.Check(Int64(v29)+0)];
    v31 := LongInt(Int64(v30) - (4));
    D.Words[D.Check(Int64(v28)+0)] := v31;
    v32 := D.Words[D.Check(D.Frame^+15)];
    v33 := D.Words[D.Check(D.Frame^+6)];
    v34 := D.Words[D.Check(Int64(v33)+1)];
    v35 := LongInt(Int64(v34) - (4));
    D.Words[D.Check(Int64(v32)+1)] := v35;
    v36 := D.Words[D.Check(D.Frame^+15)];
    v37 := D.Words[D.Check(D.Frame^+6)];
    v38 := D.Words[D.Check(Int64(v37)+2)];
    v39 := LongInt(Int64(v38) + (8));
    D.Words[D.Check(Int64(v36)+2)] := v39;
    v40 := D.Words[D.Check(D.Frame^+15)];
    v41 := D.Words[D.Check(D.Frame^+6)];
    v42 := D.Words[D.Check(Int64(v41)+3)];
    v43 := LongInt(Int64(v42) + (8));
    D.Words[D.Check(Int64(v40)+3)] := v43;
    v44 := D.Words[D.Global(12)];
    v45 := D.Words[D.Check(D.Frame^+5)];
    v46 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v44);
    D.ResultWord(v45);
    D.ResultWord(v46);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 1179;
    D.Invoke(D.Target(9),3);
    Exit;
  B1179:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.ExternalWord(D.Target(9),10);
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(Int64(v3)+3)] := 0;
    v4 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(Int64(v4)+0)] := 3;
    v5 := D.Words[D.Global(12)];
    D.Store(v5);
    v6 := D.Words[D.Check(D.Frame^+14)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := LongInt(Int64(v8) - (1));
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := D.Words[D.Check(Int64(v10)+1)];
    v12 := D.Words[D.Check(D.Frame^+6)];
    v13 := D.Words[D.Check(Int64(v12)+0)];
    v14 := D.Words[D.Check(D.Frame^+6)];
    v15 := D.Words[D.Check(Int64(v14)+2)];
    v16 := LongInt(Int64(v13) + (v15));
    v17 := D.Words[D.Check(D.Frame^+6)];
    v18 := D.Words[D.Check(Int64(v17)+1)];
    v19 := D.Words[D.Check(D.Frame^+6)];
    v20 := D.Words[D.Check(Int64(v19)+3)];
    v21 := LongInt(Int64(v18) + (v20));
    D.ResultWord(v6);
    D.ResultWord(v9);
    D.ResultWord(v11);
    D.ResultWord(v16);
    D.ResultWord(v21);
    PC := 1212;
    D.Invoke(D.Target(6),38);
    Exit;
  B1212:
    D.Release(1);
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Global(9)];
    v5 := D.Words[D.Global(4)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := LongInt(Int64(v4) * (v6));
    v8 := D.Words[D.Global(9)];
    v9 := D.Words[D.Global(4)];
    v10 := D.Words[D.Check(Int64(v9)+1)];
    v11 := LongInt(Int64(v8) * (v10));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v7);
    D.ResultWord(v11);
    PC := 1228;
    D.Invoke(D.Target(6),8);
    Exit;
  B1228:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B1229, B1245, B1250, B1274, B1332;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22: LongInt;
  begin
    case PC of
      1229: goto B1229;
      1245: goto B1245;
      1250: goto B1250;
      1274: goto B1274;
      1332: goto B1332;
    else D.Trap('invalid continuation') end;
  B1229:
    D.Reserve(4);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    v1 := D.Reserve(10);
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Global(10)];
    v4 := D.Check(D.Frame^+4);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1245;
    D.Invoke(D.Target(9),63);
    Exit;
  B1245:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1250;
    D.Invoke(D.Target(9),65);
    Exit;
  B1250:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (15));
    D.ForwardWords(v1,v3,10);
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v4)+0)] := 0;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := LongInt(Int64(v5) + (4));
    v7 := D.Words[D.Check(D.Frame^+6)];
    D.ForwardWords(v6,v7,4);
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.ExternalWord(D.Target(9),10);
    D.Words[D.Check(Int64(v8)+2)] := v9;
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(v12);
    PC := 1274;
    D.Enter(7,D.Frame^);
    Exit;
  B1274:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 3;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.ExternalWord(D.Target(9),10);
    D.Words[D.Check(Int64(v2)+2)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v4)+3)] := 0;
    v5 := D.Reserve(3);
    D.Words[D.Check(D.Frame^+7)] := v5;
    v6 := D.Reserve(4);
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v6)+0)] := v7;
    v8 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v6)+1)] := v8;
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    v11 := LongInt(Int64(v10) + (4));
    D.Words[D.Check(Int64(v6)+2)] := v11;
    v12 := D.Words[D.Check(D.Frame^+6)];
    v13 := D.Words[D.Check(Int64(v12)+1)];
    v14 := LongInt(Int64(v13) + (1));
    D.Words[D.Check(Int64(v6)+3)] := v14;
    v15 := D.ExternalWord(D.Target(9),17);
    v16 := D.Pool()+61;
    D.ResultWord(v15);
    D.ResultWord(v16);
    D.ResultWord(14);
    D.SaveValues();
    v17 := D.Words[D.Check(D.Frame^+7)];
    v18 := D.Words[D.Global(6)];
    D.Words[D.Check(Int64(v17)+0)] := v18;
    v19 := D.Words[D.Global(4)];
    v20 := D.Words[D.Check(Int64(v19)+0)];
    D.Words[D.Check(Int64(v17)+1)] := v20;
    v21 := D.Words[D.Global(4)];
    v22 := D.Words[D.Check(Int64(v21)+1)];
    D.Words[D.Check(Int64(v17)+2)] := v22;
    D.RestoreValues(v17);
    D.ResultWord(2);
    PC := 1332;
    D.Invoke(D.Target(6),47);
    Exit;
  B1332:
    D.Release(7);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B1335, B1341, B1345, B1350, B1354;
  var v1: LongInt;
  begin
    case PC of
      1335: goto B1335;
      1341: goto B1341;
      1345: goto B1345;
      1350: goto B1350;
      1354: goto B1354;
    else D.Trap('invalid continuation') end;
  B1335:
    D.Reserve(1);
    v1 := D.Words[D.Global(15)];
    D.ResultWord(v1);
    PC := 1341;
    D.Invoke(D.Target(6),10);
    Exit;
  B1341:
    v1 := D.Words[D.Global(15)];
    D.ResultWord(v1);
    PC := 1345;
    D.Invoke(D.Target(6),3);
    Exit;
  B1345:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 1350;
    D.Invoke(D.Target(2),1);
    Exit;
  B1350:
    v1 := D.Words[D.Global(15)];
    D.ResultWord(v1);
    PC := 1354;
    D.Invoke(D.Target(6),4);
    Exit;
  B1354:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B1355, B1390, B1428, B1435;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      1355: goto B1355;
      1390: goto B1390;
      1428: goto B1428;
      1435: goto B1435;
    else D.Trap('invalid continuation') end;
  B1355:
    D.Reserve(4);
    v1 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(10);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Global(12)];
    v5 := D.Check(Int64(v4)+25);
    D.ForwardWords(v3,v5,10);
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.ExternalWord(D.Target(9),8);
    D.Words[D.Check(Int64(v6)+2)] := v7;
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.ExternalWord(D.Target(9),10);
    D.Words[D.Check(Int64(v8)+3)] := v9;
    v10 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v10)+0)] := 0;
    v11 := D.Words[D.Global(12)];
    D.ResultWord(v11);
    D.ResultWord(1);
    PC := 1390;
    D.Invoke(D.Target(6),27);
    Exit;
  B1390:
    v1 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Reserve(4);
    v3 := D.Words[D.Global(12)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+1)] := v4;
    D.Words[D.Check(Int64(v2)+2)] := 10;
    D.Words[D.Check(Int64(v2)+3)] := 8;
    v5 := D.ExternalWord(D.Target(9),17);
    v6 := D.Pool()+65;
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(15);
    D.SaveValues();
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := D.Words[D.Check(Int64(v8)+7)];
    D.Words[D.Check(Int64(v7)+0)] := v9;
    v10 := D.Words[D.Check(D.Frame^)];
    v11 := D.Words[D.Check(Int64(v10)+8)];
    D.Words[D.Check(Int64(v7)+1)] := v11;
    D.RestoreValues(v7);
    D.ResultWord(1);
    PC := 1428;
    D.Invoke(D.Target(6),47);
    Exit;
  B1428:
    D.Release(6);
    v1 := D.Words[D.Global(12)];
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 1435;
    D.Invoke(D.Target(6),27);
    Exit;
  B1435:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B1436, B1443, B1448, B1453, B1456, B1458, B1463, B1466, B1467, B1472, B1477, B1483, B1486, B1488, B1493, B1497, B1498, B1526, B1534, B1539;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19: LongInt;
  begin
    case PC of
      1436: goto B1436;
      1443: goto B1443;
      1448: goto B1448;
      1453: goto B1453;
      1456: goto B1456;
      1458: goto B1458;
      1463: goto B1463;
      1466: goto B1466;
      1467: goto B1467;
      1472: goto B1472;
      1477: goto B1477;
      1483: goto B1483;
      1486: goto B1486;
      1488: goto B1488;
      1493: goto B1493;
      1497: goto B1497;
      1498: goto B1498;
      1526: goto B1526;
      1534: goto B1534;
      1539: goto B1539;
    else D.Trap('invalid continuation') end;
  B1436:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(1467); goto B1467 end else begin D.Step(1443); goto B1443 end;
  B1443:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.ResultWord(0); begin D.Step(1466); goto B1466 end end else begin D.Step(1448); goto B1448 end;
  B1448:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.ResultWord(0); begin D.Step(1456); goto B1456 end end else begin D.Step(1453); goto B1453 end;
  B1453:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 <= v2);
    D.ResultWord(v3);
    begin D.Step(1456); goto B1456 end;
  B1456:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(1466); goto B1466 end end else begin D.Step(1458); goto B1458 end;
  B1458:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.ResultWord(0); begin D.Step(1466); goto B1466 end end else begin D.Step(1463); goto B1463 end;
  B1463:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := Ord(v1 <= v2);
    D.ResultWord(v3);
    begin D.Step(1466); goto B1466 end;
  B1466:
    D.ReturnFrame();
    Exit;
  B1467:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(1498); goto B1498 end else begin D.Step(1472); goto B1472 end;
  B1472:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.ResultWord(0); begin D.Step(1497); goto B1497 end end else begin D.Step(1477); goto B1477 end;
  B1477:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.ResultWord(0); begin D.Step(1486); goto B1486 end end else begin D.Step(1483); goto B1483 end;
  B1483:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord(v1 <= v2);
    D.ResultWord(v3);
    begin D.Step(1486); goto B1486 end;
  B1486:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(1497); goto B1497 end end else begin D.Step(1488); goto B1488 end;
  B1488:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.ResultWord(0); begin D.Step(1497); goto B1497 end end else begin D.Step(1493); goto B1493 end;
  B1493:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^-1)];
    v3 := Ord(v1 <= v2);
    D.ResultWord(v3);
    begin D.Step(1497); goto B1497 end;
  B1497:
    D.ReturnFrame();
    Exit;
  B1498:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v1) - (v2));
    D.Words[D.Check(D.Frame^-1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := LongInt(Int64(v4) - (v5));
    D.Words[D.Check(D.Frame^+8)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := LongInt(Int64(v7) - (v8));
    D.Words[D.Check(D.Frame^+5)] := v9;
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.Words[D.Check(D.Frame^+6)];
    v12 := LongInt(Int64(v10) - (v11));
    D.Words[D.Check(D.Frame^+4)] := v12;
    v13 := D.Words[D.Check(D.Frame^+5)];
    v14 := D.Words[D.Check(D.Frame^+8)];
    v15 := LongInt(Int64(v13) * (v14));
    v16 := D.Words[D.Check(D.Frame^+4)];
    v17 := D.Words[D.Check(D.Frame^-1)];
    v18 := LongInt(Int64(v16) * (v17));
    v19 := Ord(v15 = v18);
    if v19=0 then begin D.ResultWord(0); begin D.Step(1539); goto B1539 end end else begin D.Step(1526); goto B1526 end;
  B1526:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Abs(v1);
    v3 := D.Words[D.Check(D.Frame^-1)];
    v4 := Abs(v3);
    v5 := Ord(v2 <= v4);
    if v5=0 then begin D.ResultWord(0); begin D.Step(1539); goto B1539 end end else begin D.Step(1534); goto B1534 end;
  B1534:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Abs(v1);
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Abs(v3);
    v5 := Ord(v2 <= v4);
    D.ResultWord(v5);
    begin D.Step(1539); goto B1539 end;
  B1539:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B1540, B1547, B1552, B1566, B1570, B1577, B1587, B1589, B1591, B1607, B1619;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      1540: goto B1540;
      1547: goto B1547;
      1552: goto B1552;
      1566: goto B1566;
      1570: goto B1570;
      1577: goto B1577;
      1587: goto B1587;
      1589: goto B1589;
      1591: goto B1591;
      1607: goto B1607;
      1619: goto B1619;
    else D.Trap('invalid continuation') end;
  B1540:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(1591); goto B1591 end else begin D.Step(1547); goto B1547 end;
  B1547:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(1591); goto B1591 end else begin D.Step(1552); goto B1552 end;
  B1552:
    v1 := D.Words[D.Check(D.Frame^-3)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^-2)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^-1)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(v7)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 1566;
    D.Enter(15,v8);
    Exit;
  B1566:
    D.Release(1);
    v1 := D.Argument();
    if v1=0 then begin D.Step(1589); goto B1589 end else begin D.Step(1570); goto B1570 end;
  B1570:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(v1)];
    v3 := LongInt(Int64(v2) + (11));
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+8)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 1577;
    D.Enter(6,D.Frame^);
    Exit;
  B1577:
    v1 := D.Words[D.Check(D.Frame^-3)];
    v2 := D.Words[D.Check(D.Frame^-2)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(v5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1587;
    D.Enter(16,v6);
    Exit;
  B1587:
    begin D.Step(1619); goto B1619 end;
  B1589:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1591:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(v1)];
    v3 := D.Words[D.Check(Int64(v2)+11)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+8)];
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(v6)];
    v8 := D.Words[D.Check(Int64(v7)+12)];
    if (v5<0) or (v5>v8) then D.Trap('range');
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.SaveValues();
    v9 := D.Words[D.Check(D.Frame^-1)];
    v10 := D.Words[D.Check(D.Frame^+8)];
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(v12);
    PC := 1607;
    D.Enter(3,D.Frame^);
    Exit;
  B1607:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := D.Argument();
    D.Words[D.Check(Int64(v4)+(v3))] := v2;
    v5 := D.Words[D.Check(D.Frame^-3)];
    v6 := D.Words[D.Check(D.Frame^-2)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := D.Words[D.Check(v9)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 1619;
    D.Enter(16,v10);
    Exit;
  B1619:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B1621, B1626, B1633, B1649, B1659, B1673, B1687, B1701, B1709, B1713, B1723, B1727, B1739, B1743, B1747, B1752, B1753, B1757, B1769, B1772, B1776, B1788, B1791, B1803, B1818, B1820, B1821, B1825, B1829, B1834, B1844, B1848, B1860, B1864, B1868, B1871, B1875, B1882, B1883, B1887, B1894, B1895, B1902, B1909, B1910, B1914, B1918, B1935, B1939, B1940, B1944, B1948, B1965, B1969, B1970, B1974, B1978, B1995, B1999, B2000, B2004, B2008, B2025, B2029, B2030, B2036, B2049, B2051;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      1621: goto B1621;
      1626: goto B1626;
      1633: goto B1633;
      1649: goto B1649;
      1659: goto B1659;
      1673: goto B1673;
      1687: goto B1687;
      1701: goto B1701;
      1709: goto B1709;
      1713: goto B1713;
      1723: goto B1723;
      1727: goto B1727;
      1739: goto B1739;
      1743: goto B1743;
      1747: goto B1747;
      1752: goto B1752;
      1753: goto B1753;
      1757: goto B1757;
      1769: goto B1769;
      1772: goto B1772;
      1776: goto B1776;
      1788: goto B1788;
      1791: goto B1791;
      1803: goto B1803;
      1818: goto B1818;
      1820: goto B1820;
      1821: goto B1821;
      1825: goto B1825;
      1829: goto B1829;
      1834: goto B1834;
      1844: goto B1844;
      1848: goto B1848;
      1860: goto B1860;
      1864: goto B1864;
      1868: goto B1868;
      1871: goto B1871;
      1875: goto B1875;
      1882: goto B1882;
      1883: goto B1883;
      1887: goto B1887;
      1894: goto B1894;
      1895: goto B1895;
      1902: goto B1902;
      1909: goto B1909;
      1910: goto B1910;
      1914: goto B1914;
      1918: goto B1918;
      1935: goto B1935;
      1939: goto B1939;
      1940: goto B1940;
      1944: goto B1944;
      1948: goto B1948;
      1965: goto B1965;
      1969: goto B1969;
      1970: goto B1970;
      1974: goto B1974;
      1978: goto B1978;
      1995: goto B1995;
      1999: goto B1999;
      2000: goto B2000;
      2004: goto B2004;
      2008: goto B2008;
      2025: goto B2025;
      2029: goto B2029;
      2030: goto B2030;
      2036: goto B2036;
      2049: goto B2049;
      2051: goto B2051;
    else D.Trap('invalid continuation') end;
  B1621:
    D.SaveValues();
    D.Reserve(11);
    D.Words[D.Check(D.Frame^+8)] := 0;
    begin D.Step(1626); goto B1626 end;
  B1626:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+12)];
    v4 := Ord(v1 <= v3);
    if v4=0 then begin D.Step(2036); goto B2036 end else begin D.Step(1633); goto B1633 end;
  B1633:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+12)];
    if (v3<0) or (v3>v5) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v2)+(v3))];
    v7 := D.Check(D.Frame^+9);
    v8 := D.Check(D.Frame^+10);
    v9 := D.Check(D.Frame^+11);
    v10 := D.Check(D.Frame^+12);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    PC := 1649;
    D.Enter(4,D.Frame^);
    Exit;
  B1649:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 1659;
    D.Enter(15,v7);
    Exit;
  B1659:
    D.Release(1);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+16)] := v1;
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := D.Words[D.Check(D.Frame^+12)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 1673;
    D.Enter(15,v8);
    Exit;
  B1673:
    D.Release(1);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+17)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := D.Words[D.Check(D.Frame^+10)];
    v8 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 1687;
    D.Enter(15,v8);
    Exit;
  B1687:
    D.Release(1);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+18)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(D.Frame^+11)];
    v7 := D.Words[D.Check(D.Frame^+12)];
    v8 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 1701;
    D.Enter(15,v8);
    Exit;
  B1701:
    D.Release(1);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+19)] := v1;
    v2 := D.Words[D.Check(D.Frame^+16)];
    if v2=0 then begin D.Step(1821); goto B1821 end else begin D.Step(1709); goto B1709 end;
  B1709:
    v1 := D.Words[D.Check(D.Frame^+17)];
    if v1=0 then begin D.Step(1821); goto B1821 end else begin D.Step(1713); goto B1713 end;
  B1713:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 1723;
    D.Enter(15,v7);
    Exit;
  B1723:
    D.Release(1);
    v1 := D.Argument();
    if v1=0 then begin D.Step(1739); goto B1739 end else begin D.Step(1727); goto B1727 end;
  B1727:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+13)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+13)];
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+14)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+4)] := v5;
    v6 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(D.Frame^+6)] := v6;
    begin D.Step(1739); goto B1739 end;
  B1739:
    v1 := D.Words[D.Check(D.Frame^+18)];
    if v1=0 then begin D.Step(1753); goto B1753 end else begin D.Step(1743); goto B1743 end;
  B1743:
    v1 := D.Words[D.Check(D.Frame^+19)];
    if v1=0 then begin D.Step(1753); goto B1753 end else begin D.Step(1747); goto B1747 end;
  B1747:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (11));
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1752;
    D.Enter(6,D.Frame^);
    Exit;
  B1752:
    D.ReturnFrame();
    Exit;
  B1753:
    v1 := D.Words[D.Check(D.Frame^+18)];
    if v1=0 then begin D.Step(1772); goto B1772 end else begin D.Step(1757); goto B1757 end;
  B1757:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+12)];
    if (v3<0) or (v3>v5) then D.Trap('range');
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(D.Frame^+11)];
    v9 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 1769;
    D.Enter(3,D.Frame^);
    Exit;
  B1769:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := D.Argument();
    D.Words[D.Check(Int64(v4)+(v3))] := v2;
    D.ReturnFrame();
    Exit;
  B1772:
    v1 := D.Words[D.Check(D.Frame^+19)];
    if v1=0 then begin D.Step(1791); goto B1791 end else begin D.Step(1776); goto B1776 end;
  B1776:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+12)];
    if (v3<0) or (v3>v5) then D.Trap('range');
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(D.Frame^+9)];
    v9 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 1788;
    D.Enter(3,D.Frame^);
    Exit;
  B1788:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := D.Argument();
    D.Words[D.Check(Int64(v4)+(v3))] := v2;
    D.ReturnFrame();
    Exit;
  B1791:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+12)];
    if (v3<0) or (v3>v5) then D.Trap('range');
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := D.Words[D.Check(D.Frame^+10)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 1803;
    D.Enter(3,D.Frame^);
    Exit;
  B1803:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := D.Argument();
    D.Words[D.Check(Int64(v4)+(v3))] := v2;
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := LongInt(Int64(v5) + (11));
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+12)];
    v9 := LongInt(Int64(v8) + (1));
    D.ResultWord(v6);
    D.ResultWord(v9);
    D.SaveValues();
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := D.Words[D.Check(D.Frame^+11)];
    v13 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(v12);
    D.ResultWord(v13);
    PC := 1818;
    D.Enter(3,D.Frame^);
    Exit;
  B1818:
    v1 := D.Argument();
    D.RestoreValues(v1);
    PC := 1820;
    D.Enter(5,D.Frame^);
    Exit;
  B1820:
    D.ReturnFrame();
    Exit;
  B1821:
    v1 := D.Words[D.Check(D.Frame^+18)];
    if v1=0 then begin D.Step(1910); goto B1910 end else begin D.Step(1825); goto B1825 end;
  B1825:
    v1 := D.Words[D.Check(D.Frame^+19)];
    if v1=0 then begin D.Step(1910); goto B1910 end else begin D.Step(1829); goto B1829 end;
  B1829:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (11));
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1834;
    D.Enter(6,D.Frame^);
    Exit;
  B1834:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := D.Words[D.Check(D.Frame^+12)];
    v7 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 1844;
    D.Enter(15,v7);
    Exit;
  B1844:
    D.Release(1);
    v1 := D.Argument();
    if v1=0 then begin D.Step(1860); goto B1860 end else begin D.Step(1848); goto B1848 end;
  B1848:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(D.Frame^+13)] := v1;
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := D.Words[D.Check(D.Frame^+13)];
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(D.Frame^+14)] := v4;
    v5 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(D.Frame^+12)] := v5;
    v6 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(D.Frame^+10)] := v6;
    begin D.Step(1860); goto B1860 end;
  B1860:
    v1 := D.Words[D.Check(D.Frame^+16)];
    if v1=0 then begin D.Step(1871); goto B1871 end else begin D.Step(1864); goto B1864 end;
  B1864:
    v1 := D.Words[D.Check(D.Frame^+17)];
    if v1=0 then begin D.Step(1871); goto B1871 end else begin D.Step(1868); goto B1868 end;
  B1868:
    D.Trap('TRAP 72');
    Exit;
  B1871:
    v1 := D.Words[D.Check(D.Frame^+16)];
    if v1=0 then begin D.Step(1883); goto B1883 end else begin D.Step(1875); goto B1875 end;
  B1875:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1882;
    D.Enter(16,v5);
    Exit;
  B1882:
    D.ReturnFrame();
    Exit;
  B1883:
    v1 := D.Words[D.Check(D.Frame^+17)];
    if v1=0 then begin D.Step(1895); goto B1895 end else begin D.Step(1887); goto B1887 end;
  B1887:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1894;
    D.Enter(16,v5);
    Exit;
  B1894:
    D.ReturnFrame();
    Exit;
  B1895:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1902;
    D.Enter(16,v5);
    Exit;
  B1902:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1909;
    D.Enter(16,v5);
    Exit;
  B1909:
    D.ReturnFrame();
    Exit;
  B1910:
    v1 := D.Words[D.Check(D.Frame^+16)];
    if v1=0 then begin D.Step(1940); goto B1940 end else begin D.Step(1914); goto B1914 end;
  B1914:
    v1 := D.Words[D.Check(D.Frame^+18)];
    if v1=0 then begin D.Step(1940); goto B1940 end else begin D.Step(1918); goto B1918 end;
  B1918:
    v1 := D.Reserve(3);
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+2)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := D.Words[D.Check(D.Frame^+10)];
    v8 := D.Words[D.Check(D.Frame^+11)];
    v9 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 1935;
    D.Enter(17,D.Frame^);
    Exit;
  B1935:
    D.Release(3);
    v1 := D.Argument();
    if v1=0 then begin D.Step(1940); goto B1940 end else begin D.Step(1939); goto B1939 end;
  B1939:
    D.ReturnFrame();
    Exit;
  B1940:
    v1 := D.Words[D.Check(D.Frame^+17)];
    if v1=0 then begin D.Step(1970); goto B1970 end else begin D.Step(1944); goto B1944 end;
  B1944:
    v1 := D.Words[D.Check(D.Frame^+19)];
    if v1=0 then begin D.Step(1970); goto B1970 end else begin D.Step(1948); goto B1948 end;
  B1948:
    v1 := D.Reserve(3);
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+2)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(D.Frame^+11)];
    v7 := D.Words[D.Check(D.Frame^+12)];
    v8 := D.Words[D.Check(D.Frame^+9)];
    v9 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 1965;
    D.Enter(17,D.Frame^);
    Exit;
  B1965:
    D.Release(3);
    v1 := D.Argument();
    if v1=0 then begin D.Step(1970); goto B1970 end else begin D.Step(1969); goto B1969 end;
  B1969:
    D.ReturnFrame();
    Exit;
  B1970:
    v1 := D.Words[D.Check(D.Frame^+16)];
    if v1=0 then begin D.Step(2000); goto B2000 end else begin D.Step(1974); goto B1974 end;
  B1974:
    v1 := D.Words[D.Check(D.Frame^+19)];
    if v1=0 then begin D.Step(2000); goto B2000 end else begin D.Step(1978); goto B1978 end;
  B1978:
    v1 := D.Reserve(3);
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+2)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+11)];
    v7 := D.Words[D.Check(D.Frame^+12)];
    v8 := D.Words[D.Check(D.Frame^+9)];
    v9 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 1995;
    D.Enter(17,D.Frame^);
    Exit;
  B1995:
    D.Release(3);
    v1 := D.Argument();
    if v1=0 then begin D.Step(2000); goto B2000 end else begin D.Step(1999); goto B1999 end;
  B1999:
    D.ReturnFrame();
    Exit;
  B2000:
    v1 := D.Words[D.Check(D.Frame^+17)];
    if v1=0 then begin D.Step(2030); goto B2030 end else begin D.Step(2004); goto B2004 end;
  B2004:
    v1 := D.Words[D.Check(D.Frame^+18)];
    if v1=0 then begin D.Step(2030); goto B2030 end else begin D.Step(2008); goto B2008 end;
  B2008:
    v1 := D.Reserve(3);
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+2)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := D.Words[D.Check(D.Frame^+10)];
    v8 := D.Words[D.Check(D.Frame^+11)];
    v9 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 2025;
    D.Enter(17,D.Frame^);
    Exit;
  B2025:
    D.Release(3);
    v1 := D.Argument();
    if v1=0 then begin D.Step(2030); goto B2030 end else begin D.Step(2029); goto B2029 end;
  B2029:
    D.ReturnFrame();
    Exit;
  B2030:
    v1 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(1626); goto B1626 end;
  B2036:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (11));
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+12)];
    v5 := LongInt(Int64(v4) + (1));
    D.ResultWord(v2);
    D.ResultWord(v5);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 2049;
    D.Enter(3,D.Frame^);
    Exit;
  B2049:
    v1 := D.Argument();
    D.RestoreValues(v1);
    PC := 2051;
    D.Enter(5,D.Frame^);
    Exit;
  B2051:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B2052, B2075;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19: LongInt;
  begin
    case PC of
      2052: goto B2052;
      2075: goto B2075;
    else D.Trap('invalid continuation') end;
  B2052:
    v1 := D.Words[D.Global(12)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+7)];
    v6 := D.Words[D.Global(9)];
    v7 := LongInt(Int64(v5) * (v6));
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := D.Words[D.Check(Int64(v8)+8)];
    v10 := D.Words[D.Global(9)];
    v11 := LongInt(Int64(v9) * (v10));
    v12 := D.Words[D.Check(D.Frame^)];
    v13 := D.Words[D.Check(Int64(v12)+5)];
    v14 := D.Words[D.Global(9)];
    v15 := LongInt(Int64(v13) * (v14));
    v16 := D.Words[D.Check(D.Frame^)];
    v17 := D.Words[D.Check(Int64(v16)+6)];
    v18 := D.Words[D.Global(9)];
    v19 := LongInt(Int64(v17) * (v18));
    D.ResultWord(v3);
    D.ResultWord(v7);
    D.ResultWord(v11);
    D.ResultWord(v15);
    D.ResultWord(v19);
    PC := 2075;
    D.Invoke(D.Target(6),34);
    Exit;
  B2075:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B2078, B2151, B2196, B2219, B2244, B2271, B2282, B2294, B2321, B2332, B2348, B2368, B2371, B2380, B2428;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29: LongInt;
  begin
    case PC of
      2078: goto B2078;
      2151: goto B2151;
      2196: goto B2196;
      2219: goto B2219;
      2244: goto B2244;
      2271: goto B2271;
      2282: goto B2282;
      2294: goto B2294;
      2321: goto B2321;
      2332: goto B2332;
      2348: goto B2348;
      2368: goto B2368;
      2371: goto B2371;
      2380: goto B2380;
      2428: goto B2428;
    else D.Trap('invalid continuation') end;
  B2078:
    D.Reserve(6);
    v1 := D.Reserve(10);
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Global(12)];
    v5 := D.Check(Int64(v4)+25);
    D.ForwardWords(v3,v5,10);
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.ExternalWord(D.Target(9),8);
    D.Words[D.Check(Int64(v6)+2)] := v7;
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.ExternalWord(D.Target(9),10);
    D.Words[D.Check(Int64(v8)+3)] := v9;
    v10 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v10)+0)] := 0;
    v11 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+9)] := v11;
    v12 := D.Reserve(4);
    v13 := D.Words[D.Global(12)];
    D.Words[D.Check(Int64(v12)+0)] := v13;
    v14 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v12)+1)] := v14;
    D.Words[D.Check(Int64(v12)+2)] := 12;
    v15 := D.Words[D.Global(12)];
    v16 := D.Words[D.Check(Int64(v15)+3)];
    v17 := D.ExternalWord(D.Target(9),17);
    v18 := D.Words[D.Check(Int64(v17)+1)];
    v19 := LongInt(Int64(v16) - (v18));
    v20 := LongInt(Int64(v19) - (8));
    D.Words[D.Check(Int64(v12)+3)] := v20;
    v21 := D.ExternalWord(D.Target(9),17);
    v22 := D.Pool()+69;
    D.ResultWord(v21);
    D.ResultWord(v22);
    D.ResultWord(15);
    D.SaveValues();
    v23 := D.Words[D.Check(D.Frame^+9)];
    v24 := D.Words[D.Check(D.Frame^)];
    v25 := D.Words[D.Check(Int64(v24)+4)];
    D.Words[D.Check(Int64(v23)+0)] := v25;
    v26 := D.Words[D.Check(D.Frame^)];
    v27 := D.Words[D.Check(Int64(v26)+4)];
    D.Words[D.Check(Int64(v23)+1)] := v27;
    D.RestoreValues(v23);
    D.ResultWord(1);
    PC := 2151;
    D.Invoke(D.Target(6),47);
    Exit;
  B2151:
    D.Release(6);
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Global(12)];
    v4 := LongInt(Int64(v3) + (15));
    D.ForwardWords(v2,v4,10);
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+9)];
    D.Words[D.Check(Int64(v6)+0)] := 0;
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+9)];
    v9 := D.ExternalWord(D.Target(9),8);
    D.Words[D.Check(Int64(v8)+2)] := v9;
    v10 := D.Words[D.Check(D.Frame^)];
    v11 := D.Words[D.Check(Int64(v10)+9)];
    v12 := LongInt(Int64(v11) + (4));
    D.Words[D.Check(D.Frame^+9)] := v12;
    v13 := D.Words[D.Global(12)];
    D.Store(v13);
    v14 := D.Words[D.Check(D.Frame^)];
    v15 := D.Words[D.Check(Int64(v14)+9)];
    v16 := D.Words[D.Check(D.Frame^+9)];
    v17 := D.Words[D.Check(Int64(v16)+0)];
    v18 := D.Words[D.Check(D.Frame^+9)];
    v19 := D.Words[D.Check(Int64(v18)+1)];
    v20 := D.Words[D.Check(D.Frame^+9)];
    v21 := D.Words[D.Check(Int64(v20)+0)];
    v22 := D.Words[D.Check(D.Frame^+9)];
    v23 := D.Words[D.Check(Int64(v22)+2)];
    v24 := LongInt(Int64(v21) + (v23));
    v25 := D.Words[D.Check(D.Frame^+9)];
    v26 := D.Words[D.Check(Int64(v25)+1)];
    v27 := D.Words[D.Check(D.Frame^+9)];
    v28 := D.Words[D.Check(Int64(v27)+3)];
    v29 := LongInt(Int64(v26) + (v28));
    D.ResultWord(v15);
    D.ResultWord(v17);
    D.ResultWord(v19);
    D.ResultWord(v24);
    D.ResultWord(v29);
    PC := 2196;
    D.Invoke(D.Target(6),38);
    Exit;
  B2196:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    D.Words[D.Check(Int64(v2)+0)] := 0;
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+9)];
    v5 := D.ExternalWord(D.Target(9),9);
    D.Words[D.Check(Int64(v4)+2)] := v5;
    v6 := D.Words[D.Global(12)];
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+9)];
    v9 := LongInt(Int64(v8) + (4));
    v10 := D.Words[D.Global(9)];
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(v10);
    PC := 2219;
    D.Invoke(D.Target(6),32);
    Exit;
  B2219:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Check(Int64(v1)+23)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Global(12)];
    v4 := D.Words[D.Check(Int64(v3)+24)];
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.ExternalWord(D.Target(9),9);
    D.Words[D.Check(Int64(v5)+2)] := v6;
    D.Words[D.Check(D.Frame^+4)] := 0;
    v7 := D.Words[D.Global(4)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := LongInt(Int64(v8) - (1));
    D.Words[D.Check(D.Frame^+9)] := v9;
    v10 := Ord(v9 >= 0);
    if v10=0 then begin D.Step(2282); goto B2282 end else begin D.Step(2244); goto B2244 end;
  B2244:
    v1 := D.Words[D.Global(12)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Global(9)];
    v6 := LongInt(Int64(v4) * (v5));
    v7 := LongInt(Int64(v3) + (v6));
    v8 := D.Words[D.Check(D.Frame^+8)];
    v9 := LongInt(Int64(v8) - (5));
    v10 := D.Words[D.Check(D.Frame^+7)];
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := D.Words[D.Global(9)];
    v13 := LongInt(Int64(v11) * (v12));
    v14 := LongInt(Int64(v10) + (v13));
    v15 := D.Words[D.Check(D.Frame^+8)];
    v16 := D.Words[D.Global(4)];
    v17 := D.Words[D.Check(Int64(v16)+1)];
    v18 := D.Words[D.Global(9)];
    v19 := LongInt(Int64(v17) * (v18));
    v20 := LongInt(Int64(v15) + (v19));
    v21 := LongInt(Int64(v20) - (1));
    D.ResultWord(v2);
    D.ResultWord(v7);
    D.ResultWord(v9);
    D.ResultWord(v14);
    D.ResultWord(v21);
    PC := 2271;
    D.Invoke(D.Target(6),34);
    Exit;
  B2271:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (5));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2244); goto B2244 end else begin D.Step(2282); goto B2282 end;
  B2282:
    D.Words[D.Check(D.Frame^+4)] := 0;
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(2332); goto B2332 end else begin D.Step(2294); goto B2294 end;
  B2294:
    v1 := D.Words[D.Global(12)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Int64(v3) - (5));
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Global(9)];
    v8 := LongInt(Int64(v6) * (v7));
    v9 := LongInt(Int64(v5) + (v8));
    v10 := D.Words[D.Check(D.Frame^+7)];
    v11 := D.Words[D.Global(4)];
    v12 := D.Words[D.Check(Int64(v11)+0)];
    v13 := D.Words[D.Global(9)];
    v14 := LongInt(Int64(v12) * (v13));
    v15 := LongInt(Int64(v10) + (v14));
    v16 := LongInt(Int64(v15) - (1));
    v17 := D.Words[D.Check(D.Frame^+8)];
    v18 := D.Words[D.Check(D.Frame^+4)];
    v19 := D.Words[D.Global(9)];
    v20 := LongInt(Int64(v18) * (v19));
    v21 := LongInt(Int64(v17) + (v20));
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v9);
    D.ResultWord(v16);
    D.ResultWord(v21);
    PC := 2321;
    D.Invoke(D.Target(6),34);
    Exit;
  B2321:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (5));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2294); goto B2294 end else begin D.Step(2332); goto B2332 end;
  B2332:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.ExternalWord(D.Target(9),10);
    D.Words[D.Check(Int64(v2)+2)] := v3;
    D.Words[D.Check(D.Frame^+4)] := 0;
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+12)];
    D.Words[D.Check(D.Frame^+9)] := v5;
    v6 := Ord(v5 >= 0);
    if v6=0 then begin D.Step(2380); goto B2380 end else begin D.Step(2348); goto B2348 end;
  B2348:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+12)];
    if (v3<0) or (v3>v5) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v2)+(v3))];
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := LongInt(Int64(v7) + (7));
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := LongInt(Int64(v9) + (8));
    v11 := D.Words[D.Check(D.Frame^)];
    v12 := LongInt(Int64(v11) + (5));
    v13 := D.Words[D.Check(D.Frame^)];
    v14 := LongInt(Int64(v13) + (6));
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(v10);
    D.ResultWord(v12);
    D.ResultWord(v14);
    PC := 2368;
    D.Enter(4,D.Frame^);
    Exit;
  B2368:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 2371;
    D.Enter(18,v1);
    Exit;
  B2371:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2348); goto B2348 end else begin D.Step(2380); goto B2380 end;
  B2380:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    D.Words[D.Check(Int64(v2)+0)] := 2;
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+9)];
    D.Words[D.Check(Int64(v4)+2)] := 1;
    v5 := D.Words[D.Global(4)];
    D.Words[D.Check(D.Frame^+9)] := v5;
    v6 := D.Words[D.Global(12)];
    D.Store(v6);
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+9)];
    v9 := D.Words[D.Check(D.Frame^+9)];
    v10 := LongInt(Int64(v9) + (514));
    v11 := D.Words[D.Check(D.Frame^)];
    v12 := D.Words[D.Check(Int64(v11)+4)];
    if (v12<0) or (v12>255) then D.Trap('range');
    v13 := D.Words[D.Check(Int64(v10)+(v12))];
    v14 := D.Words[D.Global(9)];
    v15 := LongInt(Int64(v13) * (v14));
    v16 := D.Words[D.Check(D.Frame^+9)];
    v17 := LongInt(Int64(v16) + (514));
    v18 := D.Words[D.Check(D.Frame^)];
    v19 := D.Words[D.Check(Int64(v18)+4)];
    if (v19<0) or (v19>255) then D.Trap('range');
    v20 := D.Words[D.Check(Int64(v17)+(v19))];
    v21 := D.Words[D.Global(9)];
    v22 := LongInt(Int64(v20) * (v21));
    v23 := D.Words[D.Check(D.Frame^+9)];
    v24 := D.Words[D.Check(Int64(v23)+1)];
    v25 := D.Words[D.Global(9)];
    v26 := LongInt(Int64(v24) * (v25));
    D.ResultWord(v8);
    D.ResultWord(v15);
    D.ResultWord(0);
    D.ResultWord(v22);
    D.ResultWord(v26);
    PC := 2428;
    D.Invoke(D.Target(6),34);
    Exit;
  B2428:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.ExternalWord(D.Target(9),10);
    D.Words[D.Check(Int64(v2)+2)] := v3;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B2437, B2443, B2446, B2448, B2456, B2485;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19: LongInt;
  begin
    case PC of
      2437: goto B2437;
      2443: goto B2443;
      2446: goto B2446;
      2448: goto B2448;
      2456: goto B2456;
      2485: goto B2485;
    else D.Trap('invalid continuation') end;
  B2437:
    D.Reserve(2);
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    if v2=0 then begin D.Step(2448); goto B2448 end else begin D.Step(2443); goto B2443 end;
  B2443:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 2446;
    D.Enter(18,v1);
    Exit;
  B2446:
    begin D.Step(2456); goto B2456 end;
  B2448:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    D.Words[D.Check(Int64(v1)+5)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+8)];
    D.Words[D.Check(Int64(v4)+6)] := v6;
    begin D.Step(2456); goto B2456 end;
  B2456:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Global(9)];
    v4 := LongInt(Int64(v2) * (v3));
    D.Words[D.Check(D.Frame^+4)] := v4;
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := D.Words[D.Global(9)];
    v8 := LongInt(Int64(v6) * (v7));
    D.Words[D.Check(D.Frame^+5)] := v8;
    v9 := D.Words[D.Global(12)];
    D.Store(v9);
    v10 := D.Words[D.Check(D.Frame^)];
    v11 := D.Words[D.Check(Int64(v10)+9)];
    v12 := D.Words[D.Check(D.Frame^+5)];
    v13 := LongInt(Int64(v12) - (2));
    v14 := D.Words[D.Check(D.Frame^+4)];
    v15 := LongInt(Int64(v14) - (2));
    v16 := D.Words[D.Check(D.Frame^+5)];
    v17 := LongInt(Int64(v16) + (2));
    v18 := D.Words[D.Check(D.Frame^+4)];
    v19 := LongInt(Int64(v18) + (2));
    D.ResultWord(v11);
    D.ResultWord(v13);
    D.ResultWord(v15);
    D.ResultWord(v17);
    D.ResultWord(v19);
    PC := 2485;
    D.Invoke(D.Target(6),39);
    Exit;
  B2485:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B2488, B2523, B2560, B2611, B2613;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25: LongInt;
  begin
    case PC of
      2488: goto B2488;
      2523: goto B2523;
      2560: goto B2560;
      2611: goto B2611;
      2613: goto B2613;
    else D.Trap('invalid continuation') end;
  B2488:
    D.Reserve(2);
    v1 := D.Reserve(10);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(12)];
    v3 := LongInt(Int64(v2) + (15));
    D.ForwardWords(v1,v3,10);
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+2)] := 1;
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v5)+0)] := 2;
    v6 := D.Words[D.Global(4)];
    D.Words[D.Check(D.Frame^+5)] := v6;
    v7 := LongInt(Int64(v6) + (514));
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := D.Words[D.Check(Int64(v8)+4)];
    if (v9<0) or (v9>255) then D.Trap('range');
    v10 := D.Words[D.Check(Int64(v7)+(v9))];
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Words[D.Check(Int64(v11)+0)];
    v13 := Ord(v10 < v12);
    if v13=0 then begin D.Step(2613); goto B2613 end else begin D.Step(2523); goto B2523 end;
  B2523:
    v1 := D.Words[D.Global(12)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v3) + (514));
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    if (v6<0) or (v6>255) then D.Trap('range');
    v7 := D.Words[D.Check(Int64(v4)+(v6))];
    v8 := D.Words[D.Global(9)];
    v9 := LongInt(Int64(v7) * (v8));
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := LongInt(Int64(v10) + (514));
    v12 := D.Words[D.Check(D.Frame^)];
    v13 := D.Words[D.Check(Int64(v12)+4)];
    if (v13<0) or (v13>255) then D.Trap('range');
    v14 := D.Words[D.Check(Int64(v11)+(v13))];
    v15 := D.Words[D.Global(9)];
    v16 := LongInt(Int64(v14) * (v15));
    v17 := D.Words[D.Check(D.Frame^+5)];
    v18 := D.Words[D.Check(Int64(v17)+1)];
    v19 := D.Words[D.Global(9)];
    v20 := LongInt(Int64(v18) * (v19));
    D.ResultWord(v2);
    D.ResultWord(v9);
    D.ResultWord(0);
    D.ResultWord(v16);
    D.ResultWord(v20);
    PC := 2560;
    D.Invoke(D.Target(6),34);
    Exit;
  B2560:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (514));
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    if (v4<0) or (v4>255) then D.Trap('range');
    v5 := LongInt(Int64(v2) + (v4));
    Inc(D.Words[D.Check(v5)],1);
    v6 := D.Words[D.Global(12)];
    D.Store(v6);
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := LongInt(Int64(v8) + (514));
    v10 := D.Words[D.Check(D.Frame^)];
    v11 := D.Words[D.Check(Int64(v10)+4)];
    if (v11<0) or (v11>255) then D.Trap('range');
    v12 := D.Words[D.Check(Int64(v9)+(v11))];
    v13 := D.Words[D.Global(9)];
    v14 := LongInt(Int64(v12) * (v13));
    v15 := D.Words[D.Check(D.Frame^+5)];
    v16 := LongInt(Int64(v15) + (514));
    v17 := D.Words[D.Check(D.Frame^)];
    v18 := D.Words[D.Check(Int64(v17)+4)];
    if (v18<0) or (v18>255) then D.Trap('range');
    v19 := D.Words[D.Check(Int64(v16)+(v18))];
    v20 := D.Words[D.Global(9)];
    v21 := LongInt(Int64(v19) * (v20));
    v22 := D.Words[D.Check(D.Frame^+5)];
    v23 := D.Words[D.Check(Int64(v22)+1)];
    v24 := D.Words[D.Global(9)];
    v25 := LongInt(Int64(v23) * (v24));
    D.ResultWord(v7);
    D.ResultWord(v14);
    D.ResultWord(0);
    D.ResultWord(v21);
    D.ResultWord(v25);
    PC := 2611;
    D.Invoke(D.Target(6),34);
    Exit;
  B2611:
    D.Release(1);
    begin D.Step(2613); goto B2613 end;
  B2613:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine22;
  label B2614, B2648, B2685, B2736, B2738;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25: LongInt;
  begin
    case PC of
      2614: goto B2614;
      2648: goto B2648;
      2685: goto B2685;
      2736: goto B2736;
      2738: goto B2738;
    else D.Trap('invalid continuation') end;
  B2614:
    D.Reserve(2);
    v1 := D.Reserve(10);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(12)];
    v3 := LongInt(Int64(v2) + (15));
    D.ForwardWords(v1,v3,10);
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+2)] := 1;
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v5)+0)] := 2;
    v6 := D.Words[D.Global(4)];
    D.Words[D.Check(D.Frame^+5)] := v6;
    v7 := LongInt(Int64(v6) + (514));
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := D.Words[D.Check(Int64(v8)+4)];
    if (v9<0) or (v9>255) then D.Trap('range');
    v10 := D.Words[D.Check(Int64(v7)+(v9))];
    v11 := Ord(v10 > 0);
    if v11=0 then begin D.Step(2738); goto B2738 end else begin D.Step(2648); goto B2648 end;
  B2648:
    v1 := D.Words[D.Global(12)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v3) + (514));
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    if (v6<0) or (v6>255) then D.Trap('range');
    v7 := D.Words[D.Check(Int64(v4)+(v6))];
    v8 := D.Words[D.Global(9)];
    v9 := LongInt(Int64(v7) * (v8));
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := LongInt(Int64(v10) + (514));
    v12 := D.Words[D.Check(D.Frame^)];
    v13 := D.Words[D.Check(Int64(v12)+4)];
    if (v13<0) or (v13>255) then D.Trap('range');
    v14 := D.Words[D.Check(Int64(v11)+(v13))];
    v15 := D.Words[D.Global(9)];
    v16 := LongInt(Int64(v14) * (v15));
    v17 := D.Words[D.Check(D.Frame^+5)];
    v18 := D.Words[D.Check(Int64(v17)+1)];
    v19 := D.Words[D.Global(9)];
    v20 := LongInt(Int64(v18) * (v19));
    D.ResultWord(v2);
    D.ResultWord(v9);
    D.ResultWord(0);
    D.ResultWord(v16);
    D.ResultWord(v20);
    PC := 2685;
    D.Invoke(D.Target(6),34);
    Exit;
  B2685:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (514));
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    if (v4<0) or (v4>255) then D.Trap('range');
    v5 := LongInt(Int64(v2) + (v4));
    Dec(D.Words[D.Check(v5)],1);
    v6 := D.Words[D.Global(12)];
    D.Store(v6);
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := LongInt(Int64(v8) + (514));
    v10 := D.Words[D.Check(D.Frame^)];
    v11 := D.Words[D.Check(Int64(v10)+4)];
    if (v11<0) or (v11>255) then D.Trap('range');
    v12 := D.Words[D.Check(Int64(v9)+(v11))];
    v13 := D.Words[D.Global(9)];
    v14 := LongInt(Int64(v12) * (v13));
    v15 := D.Words[D.Check(D.Frame^+5)];
    v16 := LongInt(Int64(v15) + (514));
    v17 := D.Words[D.Check(D.Frame^)];
    v18 := D.Words[D.Check(Int64(v17)+4)];
    if (v18<0) or (v18>255) then D.Trap('range');
    v19 := D.Words[D.Check(Int64(v16)+(v18))];
    v20 := D.Words[D.Global(9)];
    v21 := LongInt(Int64(v19) * (v20));
    v22 := D.Words[D.Check(D.Frame^+5)];
    v23 := D.Words[D.Check(Int64(v22)+1)];
    v24 := D.Words[D.Global(9)];
    v25 := LongInt(Int64(v23) * (v24));
    D.ResultWord(v7);
    D.ResultWord(v14);
    D.ResultWord(0);
    D.ResultWord(v21);
    D.ResultWord(v25);
    PC := 2736;
    D.Invoke(D.Target(6),34);
    Exit;
  B2736:
    D.Release(1);
    begin D.Step(2738); goto B2738 end;
  B2738:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B2739, B2759, B2784, B2810, B2814, B2828, B2829, B2831, B2838, B2840, B2850, B2854, B2866, B2878, B2890, B2902, B2924, B2946, B2968, B2990, B2994, B2998, B3001, B3005, B3009, B3012, B3014, B3020, B3026, B3028, B3030, B3032, B3034, B3036, B3038, B3058, B3090, B3091, B3094, B3098, B3107, B3108, B3109, B3112, B3113, B3138, B3158, B3186, B3195;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      2739: goto B2739;
      2759: goto B2759;
      2784: goto B2784;
      2810: goto B2810;
      2814: goto B2814;
      2828: goto B2828;
      2829: goto B2829;
      2831: goto B2831;
      2838: goto B2838;
      2840: goto B2840;
      2850: goto B2850;
      2854: goto B2854;
      2866: goto B2866;
      2878: goto B2878;
      2890: goto B2890;
      2902: goto B2902;
      2924: goto B2924;
      2946: goto B2946;
      2968: goto B2968;
      2990: goto B2990;
      2994: goto B2994;
      2998: goto B2998;
      3001: goto B3001;
      3005: goto B3005;
      3009: goto B3009;
      3012: goto B3012;
      3014: goto B3014;
      3020: goto B3020;
      3026: goto B3026;
      3028: goto B3028;
      3030: goto B3030;
      3032: goto B3032;
      3034: goto B3034;
      3036: goto B3036;
      3038: goto B3038;
      3058: goto B3058;
      3090: goto B3090;
      3091: goto B3091;
      3094: goto B3094;
      3098: goto B3098;
      3107: goto B3107;
      3108: goto B3108;
      3109: goto B3109;
      3112: goto B3112;
      3113: goto B3113;
      3138: goto B3138;
      3158: goto B3158;
      3186: goto B3186;
      3195: goto B3195;
    else D.Trap('invalid continuation') end;
  B2739:
    D.Reserve(13);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+73;
    D.Words[D.Check(D.Frame^+16)] := v2;
    v3 := D.Reserve(10);
    D.Words[D.Check(D.Frame^+9)] := v3;
    D.Words[D.Check(D.Frame^+11)] := 2147483520;
    v4 := -(1);
    D.Words[D.Check(D.Frame^+12)] := v4;
    v5 := D.Words[D.Global(12)];
    D.ResultWord(v5);
    PC := 2759;
    D.Invoke(D.Target(6),10);
    Exit;
  B2759:
    v1 := D.Check(D.Frame^+11);
    v2 := D.Check(D.Frame^+12);
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Global(4)];
    v5 := LongInt(Int64(v4) + (2));
    v6 := D.Words[D.Check(D.Frame^+4)];
    if (v6<0) or (v6>255) then D.Trap('range');
    v7 := LongInt(Int64(v6) + (v6));
    v8 := LongInt(Int64(v5) + (v7));
    v9 := D.Words[D.Check(Int64(v8)+1)];
    v10 := LongInt(Int64(v9) + (1));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v10);
    D.ResultWord(4);
    PC := 2784;
    D.Invoke(D.Target(10),6);
    Exit;
  B2784:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Words[D.Global(4)];
    v4 := LongInt(Int64(v3) + (2));
    v5 := D.Words[D.Check(D.Frame^+4)];
    if (v5<0) or (v5>255) then D.Trap('range');
    v6 := LongInt(Int64(v5) + (v5));
    v7 := LongInt(Int64(v4) + (v6));
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := D.Words[D.Check(Int64(v7)+1)];
    D.Store(v9);
    v10 := D.Take();
    if (v2<v10) or (v2>v10) then D.Trap('range');
    v11 := LongInt(Int64(v2) + (1));
    D.ForwardWords(v1,v8,v11);
    PC := 2810;
    D.Enter(19,D.Frame^);
    Exit;
  B2810:
    v1 := D.Words[D.Global(12)];
    D.ResultWord(v1);
    PC := 2814;
    D.Invoke(D.Target(6),3);
    Exit;
  B2814:
    D.Words[D.Check(D.Frame^+7)] := 0;
    D.Words[D.Check(D.Frame^+8)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+10)] := 0;
    D.Words[D.Check(D.Frame^+13)] := 0;
    D.Words[D.Check(D.Frame^+14)] := 0;
    begin D.Step(2828); goto B2828 end;
  B2828:
    PC := 2829;
    D.Enter(14,D.Frame^);
    Exit;
  B2829:
    PC := 2831;
    D.Enter(20,D.Frame^);
    Exit;
  B2831:
    v1 := D.Check(D.Frame^+15);
    v2 := D.Check(D.Frame^+13);
    v3 := D.Check(D.Frame^+14);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2838;
    D.Enter(2,D.Frame^);
    Exit;
  B2838:
    PC := 2840;
    D.Enter(20,D.Frame^);
    Exit;
  B2840:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := LongInt(Int64(v1) - (1));
    v3 := Ord((v2>=0) and (v2<=136));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(3112); goto B3112 end else begin D.Step(2850); goto B2850 end;
  B2850:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B2854:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) - (1));
    v3 := D.Words[D.Global(4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Global(4)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    if v7=0 then D.Trap('division by zero');
    v8 := KronosDivide(v5,v7,kdMod);
    D.Words[D.Check(D.Frame^+7)] := v8;
    begin D.Step(2828); goto B2828 end;
  B2866:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Global(4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Global(4)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    if v7=0 then D.Trap('division by zero');
    v8 := KronosDivide(v5,v7,kdMod);
    D.Words[D.Check(D.Frame^+7)] := v8;
    begin D.Step(2828); goto B2828 end;
  B2878:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Global(4)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Global(4)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    if v7=0 then D.Trap('division by zero');
    v8 := KronosDivide(v5,v7,kdMod);
    D.Words[D.Check(D.Frame^+8)] := v8;
    begin D.Step(2828); goto B2828 end;
  B2890:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) - (1));
    v3 := D.Words[D.Global(4)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Global(4)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    if v7=0 then D.Trap('division by zero');
    v8 := KronosDivide(v5,v7,kdMod);
    D.Words[D.Check(D.Frame^+8)] := v8;
    begin D.Step(2828); goto B2828 end;
  B2902:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) - (1));
    v3 := D.Words[D.Global(4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Global(4)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    if v7=0 then D.Trap('division by zero');
    v8 := KronosDivide(v5,v7,kdMod);
    D.Words[D.Check(D.Frame^+7)] := v8;
    v9 := D.Words[D.Check(D.Frame^+8)];
    v10 := LongInt(Int64(v9) - (1));
    v11 := D.Words[D.Global(4)];
    v12 := D.Words[D.Check(Int64(v11)+1)];
    v13 := LongInt(Int64(v10) + (v12));
    v14 := D.Words[D.Global(4)];
    v15 := D.Words[D.Check(Int64(v14)+1)];
    if v15=0 then D.Trap('division by zero');
    v16 := KronosDivide(v13,v15,kdMod);
    D.Words[D.Check(D.Frame^+8)] := v16;
    begin D.Step(2828); goto B2828 end;
  B2924:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Global(4)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Global(4)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    if v7=0 then D.Trap('division by zero');
    v8 := KronosDivide(v5,v7,kdMod);
    D.Words[D.Check(D.Frame^+8)] := v8;
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := LongInt(Int64(v9) - (1));
    v11 := D.Words[D.Global(4)];
    v12 := D.Words[D.Check(Int64(v11)+0)];
    v13 := LongInt(Int64(v10) + (v12));
    v14 := D.Words[D.Global(4)];
    v15 := D.Words[D.Check(Int64(v14)+0)];
    if v15=0 then D.Trap('division by zero');
    v16 := KronosDivide(v13,v15,kdMod);
    D.Words[D.Check(D.Frame^+7)] := v16;
    begin D.Step(2828); goto B2828 end;
  B2946:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Global(4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Global(4)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    if v7=0 then D.Trap('division by zero');
    v8 := KronosDivide(v5,v7,kdMod);
    D.Words[D.Check(D.Frame^+7)] := v8;
    v9 := D.Words[D.Check(D.Frame^+8)];
    v10 := LongInt(Int64(v9) + (1));
    v11 := D.Words[D.Global(4)];
    v12 := D.Words[D.Check(Int64(v11)+1)];
    v13 := LongInt(Int64(v10) + (v12));
    v14 := D.Words[D.Global(4)];
    v15 := D.Words[D.Check(Int64(v14)+1)];
    if v15=0 then D.Trap('division by zero');
    v16 := KronosDivide(v13,v15,kdMod);
    D.Words[D.Check(D.Frame^+8)] := v16;
    begin D.Step(2828); goto B2828 end;
  B2968:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Global(4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Global(4)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    if v7=0 then D.Trap('division by zero');
    v8 := KronosDivide(v5,v7,kdMod);
    D.Words[D.Check(D.Frame^+7)] := v8;
    v9 := D.Words[D.Check(D.Frame^+8)];
    v10 := LongInt(Int64(v9) - (1));
    v11 := D.Words[D.Global(4)];
    v12 := D.Words[D.Check(Int64(v11)+1)];
    v13 := LongInt(Int64(v10) + (v12));
    v14 := D.Words[D.Global(4)];
    v15 := D.Words[D.Check(Int64(v14)+1)];
    if v15=0 then D.Trap('division by zero');
    v16 := KronosDivide(v13,v15,kdMod);
    D.Words[D.Check(D.Frame^+8)] := v16;
    begin D.Step(2828); goto B2828 end;
  B2990:
    D.Words[D.Check(D.Frame^+10)] := 0;
    begin D.Step(2828); goto B2828 end;
  B2994:
    D.Words[D.Check(D.Frame^+10)] := 1;
    begin D.Step(2828); goto B2828 end;
  B2998:
    v1 := D.Words[D.Check(D.Frame^+10)];
    if v1=0 then begin D.Step(3005); goto B3005 end else begin D.Step(3001); goto B3001 end;
  B3001:
    D.Words[D.Check(D.Frame^+10)] := 0;
    begin D.Step(2828); goto B2828 end;
  B3005:
    D.Words[D.Check(D.Frame^+10)] := 1;
    begin D.Step(2828); goto B2828 end;
  B3009:
    v1 := D.Words[D.Check(D.Frame^+10)];
    if v1=0 then begin D.Step(3020); goto B3020 end else begin D.Step(3012); goto B3012 end;
  B3012:
    PC := 3014;
    D.Enter(18,D.Frame^);
    Exit;
  B3014:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 3020;
    D.Enter(16,D.Frame^);
    Exit;
  B3020:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(2828); goto B2828 end;
  B3026:
    PC := 3028;
    D.Enter(19,D.Frame^);
    Exit;
  B3028:
    begin D.Step(2828); goto B2828 end;
  B3030:
    PC := 3032;
    D.Enter(21,D.Frame^);
    Exit;
  B3032:
    begin D.Step(2828); goto B2828 end;
  B3034:
    PC := 3036;
    D.Enter(22,D.Frame^);
    Exit;
  B3036:
    begin D.Step(2828); goto B2828 end;
  B3038:
    v1 := D.Words[D.Global(4)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := LongInt(Int64(v3) + (v3));
    v5 := LongInt(Int64(v2) + (v4));
    v6 := LongInt(Int64(v5) + (1));
    v7 := D.Words[D.Check(D.Frame^+12)];
    v8 := LongInt(Int64(v7) + (1));
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(4);
    PC := 3058;
    D.Invoke(D.Target(10),6);
    Exit;
  B3058:
    v1 := D.Words[D.Global(4)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := LongInt(Int64(v3) + (v3));
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(Int64(v5)+1)];
    v8 := D.Words[D.Check(D.Frame^+11)];
    v9 := D.Words[D.Check(D.Frame^+12)];
    D.Store(v9);
    v10 := D.Take();
    if (v7<v10) or (v7>v10) then D.Trap('range');
    v11 := LongInt(Int64(v7) + (1));
    D.ForwardWords(v6,v8,v11);
    v12 := D.ExternalWord(D.Target(1),3);
    v13 := Ord(v12 >= 0);
    if v13=0 then begin D.Step(2828); goto B2828 end else begin D.Step(3090); goto B3090 end;
  B3090:
    PC := 3091;
    D.Enter(12,D.Frame^);
    Exit;
  B3091:
    begin D.Step(2828); goto B2828 end;
  B3094:
    v1 := D.Words[D.Global(12)];
    D.ResultWord(v1);
    PC := 3098;
    D.Invoke(D.Target(6),4);
    Exit;
  B3098:
    v1 := D.Check(D.Frame^+11);
    v2 := D.Check(D.Frame^+12);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(4);
    PC := 3107;
    D.Invoke(D.Target(10),6);
    Exit;
  B3107:
    D.ReturnFrame();
    Exit;
  B3108:
    PC := 3109;
    D.Enter(11,D.Frame^);
    Exit;
  B3109:
    begin D.Step(2828); goto B2828 end;
  B3112:
    v1 := D.Argument();
    begin D.Step(3113); goto B3113 end;
  B3113:
    v1 := D.Check(D.Frame^+7);
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := SarLongInt(v2,1 and 31);
    Inc(D.Words[D.Check(v1)],v3);
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Global(4)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    if v6=0 then D.Trap('division by zero');
    v7 := KronosDivide(v4,v6,kdMod);
    D.Words[D.Check(D.Frame^+7)] := v7;
    v8 := D.Check(D.Frame^+8);
    v9 := D.Words[D.Check(D.Frame^+14)];
    v10 := SarLongInt(v9,1 and 31);
    Inc(D.Words[D.Check(v8)],v10);
    v11 := D.Words[D.Check(D.Frame^+8)];
    v12 := D.Words[D.Global(4)];
    v13 := D.Words[D.Check(Int64(v12)+1)];
    if v13=0 then D.Trap('division by zero');
    v14 := KronosDivide(v11,v13,kdMod);
    D.Words[D.Check(D.Frame^+8)] := v14;
    begin D.Step(2828); goto B2828 end;
  B3138:
    v1 := D.Words[D.Global(4)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := LongInt(Int64(v3) + (v3));
    v5 := LongInt(Int64(v2) + (v4));
    v6 := LongInt(Int64(v5) + (1));
    v7 := D.Words[D.Check(D.Frame^+12)];
    v8 := LongInt(Int64(v7) + (1));
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(4);
    PC := 3158;
    D.Invoke(D.Target(10),6);
    Exit;
  B3158:
    v1 := D.Words[D.Global(4)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := LongInt(Int64(v3) + (v3));
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(Int64(v5)+1)];
    v8 := D.Words[D.Check(D.Frame^+11)];
    v9 := D.Words[D.Check(D.Frame^+12)];
    D.Store(v9);
    v10 := D.Take();
    if (v7<v10) or (v7>v10) then D.Trap('range');
    v11 := LongInt(Int64(v7) + (1));
    D.ForwardWords(v6,v8,v11);
    v12 := D.Words[D.Global(12)];
    D.ResultWord(v12);
    PC := 3186;
    D.Invoke(D.Target(6),4);
    Exit;
  B3186:
    v1 := D.Check(D.Frame^+11);
    v2 := D.Check(D.Frame^+12);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(4);
    PC := 3195;
    D.Invoke(D.Target(10),6);
    Exit;
  B3195:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine23;
  label B3196, B3210, B3215, B3221, B3232, B3234, B3242, B3244, B3253;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      3196: goto B3196;
      3210: goto B3210;
      3215: goto B3215;
      3221: goto B3221;
      3232: goto B3232;
      3234: goto B3234;
      3242: goto B3242;
      3244: goto B3244;
      3253: goto B3253;
    else D.Trap('invalid continuation') end;
  B3196:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Global(10)];
    v4 := D.Check(D.Frame^+5);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 3210;
    D.Invoke(D.Target(9),63);
    Exit;
  B3210:
    D.Words[D.Check(D.Frame^+7)] := 0;
    D.Words[D.Check(D.Frame^+8)] := 255;
    begin D.Step(3215); goto B3215 end;
  B3215:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3221;
    D.Invoke(D.Target(9),64);
    Exit;
  B3221:
    v1 := D.ExternalWord(D.Target(9),14);
    v2 := D.ExternalWord(D.Target(9),15);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 3232;
    D.Invoke(D.Target(9),5);
    Exit;
  B3232:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3244); goto B3244 end else begin D.Step(3234); goto B3234 end;
  B3234:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Global(10)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 3242;
    D.Invoke(D.Target(9),54);
    Exit;
  B3242:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B3244:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(3215); goto B3215 end else begin D.Step(3253); goto B3253 end;
  B3253:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine24;
  label B3255, B3299, B3303, B3306;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      3255: goto B3255;
      3299: goto B3299;
      3303: goto B3303;
      3306: goto B3306;
    else D.Trap('invalid continuation') end;
  B3255:
    v1 := D.Reserve(8);
    D.Words[D.Check(Int64(v1)+0)] := 340;
    D.Words[D.Check(Int64(v1)+1)] := 180;
    v2 := D.Pool()+210;
    D.Words[D.Check(Int64(v1)+3)] := v2;
    D.Words[D.Check(Int64(v1)+2)] := 22;
    v3 := D.Pool()+216;
    D.Words[D.Check(Int64(v1)+5)] := v3;
    D.Words[D.Check(Int64(v1)+4)] := 3;
    v4 := D.Pool()+217;
    D.Words[D.Check(Int64(v1)+7)] := v4;
    D.Words[D.Check(Int64(v1)+6)] := 2;
    D.ResultWord(121);
    D.ResultWord(110);
    D.ResultWord(1);
    D.ResultWord(0);
    PC := 3299;
    D.Invoke(D.Target(9),87);
    Exit;
  B3299:
    D.Release(8);
    v1 := D.Argument();
    if v1=0 then begin D.Step(3306); goto B3306 end else begin D.Step(3303); goto B3303 end;
  B3303:
    D.Finished^ := True;
    Exit;
  B3306:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine25;
  label B3307, B3320, B3328, B3330, B3348;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      3307: goto B3307;
      3320: goto B3320;
      3328: goto B3328;
      3330: goto B3330;
      3348: goto B3348;
    else D.Trap('invalid continuation') end;
  B3307:
    D.Reserve(4);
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
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 3320;
    D.Invoke(D.Target(5),1);
    Exit;
  B3320:
    v1 := D.Argument();
    v2 := LongInt(Int64(v1) - (4));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(3330); goto B3330 end else begin D.Step(3328); goto B3328 end;
  B3328:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B3330:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Check(D.Frame^+6);
    v5 := D.Pool()+218;
    v6 := D.Check(D.Frame^+7);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(4);
    D.ResultWord(v6);
    PC := 3348;
    D.Invoke(D.Target(5),14);
    Exit;
  B3348:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine26;
  label B3352, B3358, B3363, B3368, B3370, B3377, B3384, B3389, B3393;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      3352: goto B3352;
      3358: goto B3358;
      3363: goto B3363;
      3368: goto B3368;
      3370: goto B3370;
      3377: goto B3377;
      3384: goto B3384;
      3389: goto B3389;
      3393: goto B3393;
    else D.Trap('invalid continuation') end;
  B3352:
    D.SaveValues();
    v1 := D.Words[D.Global(16)];
    D.ResultWord(v1);
    PC := 3358;
    D.Invoke(D.Target(9),34);
    Exit;
  B3358:
    v1 := D.Words[D.Global(16)];
    D.ResultWord(v1);
    PC := 3363;
    D.Invoke(D.Target(9),37);
    Exit;
  B3363:
    v1 := D.Words[D.Global(16)];
    D.ResultWord(v1);
    PC := 3368;
    D.Invoke(D.Target(9),38);
    Exit;
  B3368:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3384); goto B3384 end else begin D.Step(3370); goto B3370 end;
  B3370:
    v1 := D.Words[D.Global(16)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3377;
    D.Invoke(D.Target(9),40);
    Exit;
  B3377:
    v1 := D.Words[D.Global(16)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3384;
    D.Invoke(D.Target(9),39);
    Exit;
  B3384:
    v1 := D.Words[D.Global(16)];
    D.ResultWord(v1);
    PC := 3389;
    D.Invoke(D.Target(9),35);
    Exit;
  B3389:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3393;
    D.Enter(25,D.Frame^);
    Exit;
  B3393:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine27;
  label B3394, B3402, B3432, B3434;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      3394: goto B3394;
      3402: goto B3402;
      3432: goto B3432;
      3434: goto B3434;
    else D.Trap('invalid continuation') end;
  B3394:
    D.Reserve(1);
    v1 := D.ExternalWord(D.Target(4),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3434); goto B3434 end else begin D.Step(3402); goto B3402 end;
  B3402:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(2);
    v3 := D.ExternalWord(D.Target(4),9);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.Words[D.Check(Int64(v2)+1)] := 240;
    v4 := D.Pool()+220;
    D.ResultWord(180);
    D.ResultWord(v4);
    D.ResultWord(20);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Global(7)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 3432;
    D.Invoke(D.Target(9),16);
    Exit;
  B3432:
    D.Release(3);
    begin D.Step(3434); goto B3434 end;
  B3434:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B3435, B3454, B3460, B3462, B3470, B3473, B3474, B3481, B3506, B3519, B3544, B3582, B3612, B3621, B3626, B3653, B3665, B3671, B3685, B3687, B3689, B3696, B3698, B3703, B3705, B3710, B3712, B3724;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      3435: goto B3435;
      3454: goto B3454;
      3460: goto B3460;
      3462: goto B3462;
      3470: goto B3470;
      3473: goto B3473;
      3474: goto B3474;
      3481: goto B3481;
      3506: goto B3506;
      3519: goto B3519;
      3544: goto B3544;
      3582: goto B3582;
      3612: goto B3612;
      3621: goto B3621;
      3626: goto B3626;
      3653: goto B3653;
      3665: goto B3665;
      3671: goto B3671;
      3685: goto B3685;
      3687: goto B3687;
      3689: goto B3689;
      3696: goto B3696;
      3698: goto B3698;
      3703: goto B3703;
      3705: goto B3705;
      3710: goto B3710;
      3712: goto B3712;
      3724: goto B3724;
    else D.Trap('invalid continuation') end;
  B3435:
    D.Reserve(9);
    v1 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v3 := D.ExternalWord(D.Target(1),3);
    v4 := Ord(v3 < 0);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(3460); goto B3460 end end else begin D.Step(3454); goto B3454 end;
  B3454:
    v1 := D.Words[D.Global(7)];
    v2 := D.Pool()+226;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    D.ResultWord(v5);
    begin D.Step(3460); goto B3460 end;
  B3460:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3474); goto B3474 end else begin D.Step(3462); goto B3462 end;
  B3462:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    D.ResultWord(255);
    D.ResultWord(v2);
    D.ResultWord(31);
    PC := 3470;
    D.Enter(26,D.Frame^);
    Exit;
  B3470:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3474); goto B3474 end else begin D.Step(3473); goto B3473 end;
  B3473:
    D.ReturnFrame();
    Exit;
  B3474:
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+10)] := 0;
    D.Words[D.Check(D.Frame^+11)] := 255;
    begin D.Step(3481); goto B3481 end;
  B3481:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) + (2));
    v4 := D.Words[D.Check(D.Frame^+10)];
    if (v4<0) or (v4>255) then D.Trap('range');
    v5 := LongInt(Int64(v4) + (v4));
    v6 := LongInt(Int64(v3) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := LongInt(Int64(v1) + (v7));
    v9 := LongInt(Int64(v8) + (3));
    D.Words[D.Check(D.Frame^+6)] := v9;
    v10 := D.Words[D.Check(D.Frame^+10)];
    v11 := LongInt(Int64(v10) + (1));
    D.Words[D.Check(D.Frame^+10)] := v11;
    v12 := D.Words[D.Check(D.Frame^+11)];
    v13 := Ord(v11 > v12);
    if v13=0 then begin D.Step(3481); goto B3481 end else begin D.Step(3506); goto B3506 end;
  B3506:
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],2);
    v2 := D.Global(2);
    v3 := D.Global(3);
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(4);
    PC := 3519;
    D.Invoke(D.Target(10),6);
    Exit;
  B3519:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Cardinal(v1) shl (2 and 31));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Global(2)];
    v4 := D.Words[D.Global(3)];
    if (0<0) or (0>v4) then D.Trap('range');
    v5 := D.Words[D.Global(4)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    D.Words[D.Check(Int64(v3)+(0))] := v6;
    v7 := D.Words[D.Global(2)];
    v8 := D.Words[D.Global(3)];
    if (1<0) or (1>v8) then D.Trap('range');
    v9 := D.Words[D.Global(4)];
    v10 := D.Words[D.Check(Int64(v9)+1)];
    D.Words[D.Check(Int64(v7)+(1))] := v10;
    D.Words[D.Check(D.Frame^+7)] := 2;
    D.Words[D.Check(D.Frame^+10)] := 0;
    D.Words[D.Check(D.Frame^+11)] := 255;
    begin D.Step(3544); goto B3544 end;
  B3544:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Global(3)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Global(4)];
    v5 := LongInt(Int64(v4) + (2));
    v6 := D.Words[D.Check(D.Frame^+10)];
    if (v6<0) or (v6>255) then D.Trap('range');
    v7 := LongInt(Int64(v6) + (v6));
    v8 := LongInt(Int64(v5) + (v7));
    v9 := D.Words[D.Check(Int64(v8)+1)];
    D.Words[D.Check(Int64(v1)+(v2))] := v9;
    v10 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v10)],1);
    D.Words[D.Check(D.Frame^+8)] := 0;
    v11 := D.Words[D.Global(4)];
    v12 := LongInt(Int64(v11) + (2));
    v13 := D.Words[D.Check(D.Frame^+10)];
    if (v13<0) or (v13>255) then D.Trap('range');
    v14 := LongInt(Int64(v13) + (v13));
    v15 := LongInt(Int64(v12) + (v14));
    v16 := D.Words[D.Check(Int64(v15)+1)];
    D.Words[D.Check(D.Frame^+12)] := v16;
    v17 := Ord(v16 >= 0);
    if v17=0 then begin D.Step(3612); goto B3612 end else begin D.Step(3582); goto B3582 end;
  B3582:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Global(3)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Global(4)];
    v5 := LongInt(Int64(v4) + (2));
    v6 := D.Words[D.Check(D.Frame^+10)];
    if (v6<0) or (v6>255) then D.Trap('range');
    v7 := LongInt(Int64(v6) + (v6));
    v8 := LongInt(Int64(v5) + (v7));
    v9 := D.Words[D.Check(D.Frame^+8)];
    v10 := D.Check(v8);
    if (v9<0) or (v9>D.Words[D.Check(v10+1)]) then D.Trap('dynamic array range');
    v11 := D.Words[v10];
    v12 := D.Words[D.Check(Int64(v11)+(v9))];
    D.Words[D.Check(Int64(v1)+(v2))] := v12;
    v13 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v13)],1);
    v14 := D.Words[D.Check(D.Frame^+8)];
    v15 := LongInt(Int64(v14) + (1));
    D.Words[D.Check(D.Frame^+8)] := v15;
    v16 := D.Words[D.Check(D.Frame^+12)];
    v17 := Ord(v15 > v16);
    if v17=0 then begin D.Step(3582); goto B3582 end else begin D.Step(3612); goto B3612 end;
  B3612:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(3544); goto B3544 end else begin D.Step(3621); goto B3621 end;
  B3621:
    D.Words[D.Check(D.Frame^+10)] := 0;
    D.Words[D.Check(D.Frame^+11)] := 255;
    begin D.Step(3626); goto B3626 end;
  B3626:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Global(3)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Global(4)];
    v5 := LongInt(Int64(v4) + (514));
    v6 := D.Words[D.Check(D.Frame^+10)];
    if (v6<0) or (v6>255) then D.Trap('range');
    v7 := D.Words[D.Check(Int64(v5)+(v6))];
    D.Words[D.Check(Int64(v1)+(v2))] := v7;
    v8 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v8)],1);
    v9 := D.Words[D.Check(D.Frame^+10)];
    v10 := LongInt(Int64(v9) + (1));
    D.Words[D.Check(D.Frame^+10)] := v10;
    v11 := D.Words[D.Check(D.Frame^+11)];
    v12 := Ord(v10 > v11);
    if v12=0 then begin D.Step(3626); goto B3626 end else begin D.Step(3653); goto B3653 end;
  B3653:
    v1 := D.Check(D.Frame^+9);
    v2 := D.Words[D.Global(7)];
    v3 := D.Pool()+227;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(255);
    D.ResultWord(v3);
    D.ResultWord(2);
    PC := 3665;
    D.Invoke(D.Target(4),1);
    Exit;
  B3665:
    v1 := D.ExternalWord(D.Target(4),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3687); goto B3687 end else begin D.Step(3671); goto B3671 end;
  B3671:
    v1 := D.Check(D.Frame^+9);
    D.Store(v1);
    v2 := D.Words[D.Global(7)];
    v3 := D.Pool()+228;
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(255);
    D.ResultWord(v3);
    D.ResultWord(1);
    D.ResultWord(v4);
    PC := 3685;
    D.Invoke(D.Target(4),2);
    Exit;
  B3685:
    D.Release(1);
    begin D.Step(3687); goto B3687 end;
  B3687:
    PC := 3689;
    D.Enter(27,D.Frame^);
    Exit;
  B3689:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Global(2)];
    v3 := D.Words[D.Global(3)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 3696;
    D.Invoke(D.Target(4),35);
    Exit;
  B3696:
    PC := 3698;
    D.Enter(27,D.Frame^);
    Exit;
  B3698:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3703;
    D.Invoke(D.Target(4),20);
    Exit;
  B3703:
    PC := 3705;
    D.Enter(27,D.Frame^);
    Exit;
  B3705:
    v1 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    PC := 3710;
    D.Invoke(D.Target(4),3);
    Exit;
  B3710:
    PC := 3712;
    D.Enter(27,D.Frame^);
    Exit;
  B3712:
    v1 := D.Pool()+229;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(7)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(14);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 3724;
    D.Invoke(D.Target(11),5);
    Exit;
  B3724:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine28;
  label B3727, B3744, B3752, B3773, B3782, B3784, B3792, B3795, B3796, B3808, B3814, B3837, B3840, B3865, B3892, B3898, B3918, B3925, B3927, B3932, B3953, B3958, B3960, B3964, B3966, B3967, B3976, B4000, B4022, B4052, B4061, B4066, B4093;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      3727: goto B3727;
      3744: goto B3744;
      3752: goto B3752;
      3773: goto B3773;
      3782: goto B3782;
      3784: goto B3784;
      3792: goto B3792;
      3795: goto B3795;
      3796: goto B3796;
      3808: goto B3808;
      3814: goto B3814;
      3837: goto B3837;
      3840: goto B3840;
      3865: goto B3865;
      3892: goto B3892;
      3898: goto B3898;
      3918: goto B3918;
      3925: goto B3925;
      3927: goto B3927;
      3932: goto B3932;
      3953: goto B3953;
      3958: goto B3958;
      3960: goto B3960;
      3964: goto B3964;
      3966: goto B3966;
      3967: goto B3967;
      3976: goto B3976;
      4000: goto B4000;
      4022: goto B4022;
      4052: goto B4052;
      4061: goto B4061;
      4066: goto B4066;
      4093: goto B4093;
    else D.Trap('invalid continuation') end;
  B3727:
    D.Reserve(11);
    v1 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v3 := D.ExternalWord(D.Target(1),3);
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(3784); goto B3784 end else begin D.Step(3744); goto B3744 end;
  B3744:
    v1 := D.Words[D.Global(7)];
    v2 := D.Pool()+233;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(3784); goto B3784 end else begin D.Step(3752); goto B3752 end;
  B3752:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(1),2);
    v3 := D.ExternalWord(D.Target(1),3);
    if (0<0) or (0>v3) then D.Trap('range');
    v4 := LongInt(Int64(0) + (0));
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(Int64(v5)+1)];
    D.ResultWord(v1);
    D.ResultWord(31);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 3773;
    D.Invoke(D.Target(5),3);
    Exit;
  B3773:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(31);
    D.ResultWord(v2);
    D.ResultWord(31);
    PC := 3782;
    D.Invoke(D.Target(5),3);
    Exit;
  B3782:
    begin D.Step(3796); goto B3796 end;
  B3784:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(31);
    D.ResultWord(v2);
    D.ResultWord(31);
    PC := 3792;
    D.Enter(26,D.Frame^);
    Exit;
  B3792:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3796); goto B3796 end else begin D.Step(3795); goto B3795 end;
  B3795:
    D.ReturnFrame();
    Exit;
  B3796:
    v1 := D.Check(D.Frame^+7);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Pool()+234;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(31);
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 3808;
    D.Invoke(D.Target(4),1);
    Exit;
  B3808:
    v1 := D.ExternalWord(D.Target(4),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3840); goto B3840 end else begin D.Step(3814); goto B3814 end;
  B3814:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+12)] := v1;
    D.Store(240);
    v2 := D.Pool()+235;
    D.ResultWord(180);
    D.ResultWord(v2);
    D.ResultWord(26);
    D.SaveValues();
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    D.RestoreValues(v3);
    D.ResultWord(0);
    PC := 3837;
    D.Invoke(D.Target(9),15);
    Exit;
  B3837:
    D.Release(2);
    D.ReturnFrame();
    Exit;
  B3840:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Global(7)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 255;
    v4 := D.Pool()+242;
    D.ResultWord(v4);
    D.ResultWord(2);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+12)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 3865;
    D.Invoke(D.Target(5),4);
    Exit;
  B3865:
    D.Release(3);
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Global(6)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 31;
    v4 := D.Pool()+243;
    D.ResultWord(v4);
    D.ResultWord(2);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+12)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 3892;
    D.Invoke(D.Target(5),4);
    Exit;
  B3892:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 3898;
    D.Invoke(D.Target(4),18);
    Exit;
  B3898:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Global(2);
    v3 := D.Global(3);
    v4 := -(1);
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := LongInt(Int64(v5) + (3));
    v7 := SarLongInt(v6,2 and 31);
    v8 := LongInt(Int64(v7) + (1));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v8);
    D.ResultWord(4);
    PC := 3918;
    D.Invoke(D.Target(10),6);
    Exit;
  B3918:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Global(2)];
    v3 := D.Words[D.Global(3)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 3925;
    D.Invoke(D.Target(4),34);
    Exit;
  B3925:
    PC := 3927;
    D.Enter(27,D.Frame^);
    Exit;
  B3927:
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    PC := 3932;
    D.Invoke(D.Target(4),3);
    Exit;
  B3932:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Global(2)];
    v3 := D.Words[D.Global(3)];
    if (0<0) or (0>v3) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(0))];
    D.Words[D.Check(Int64(v1)+0)] := v4;
    v5 := D.Words[D.Global(4)];
    v6 := D.Words[D.Global(2)];
    v7 := D.Words[D.Global(3)];
    if (1<0) or (1>v7) then D.Trap('range');
    v8 := D.Words[D.Check(Int64(v6)+(1))];
    D.Words[D.Check(Int64(v5)+1)] := v8;
    v9 := D.Words[D.Global(4)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    v11 := Ord(v10 > 72);
    if v11<>0 then begin D.ResultWord(1); begin D.Step(3958); goto B3958 end end else begin D.Step(3953); goto B3953 end;
  B3953:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 > 48);
    D.ResultWord(v3);
    begin D.Step(3958); goto B3958 end;
  B3958:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3964); goto B3964 end else begin D.Step(3960); goto B3960 end;
  B3960:
    D.Words[D.Global(9)] := 4;
    begin D.Step(3966); goto B3966 end;
  B3964:
    D.Words[D.Global(9)] := 6;
    begin D.Step(3966); goto B3966 end;
  B3966:
    PC := 3967;
    D.Enter(10,D.Frame^);
    Exit;
  B3967:
    D.Words[D.Check(D.Frame^+9)] := 2;
    v1 := D.Words[D.Global(4)];
    D.Words[D.Check(D.Frame^+12)] := v1;
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+13)] := 255;
    begin D.Step(3976); goto B3976 end;
  B3976:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := LongInt(Int64(v3) + (v3));
    v5 := LongInt(Int64(v2) + (v4));
    v6 := LongInt(Int64(v5) + (1));
    v7 := D.Words[D.Global(2)];
    v8 := D.Words[D.Check(D.Frame^+9)];
    v9 := D.Words[D.Global(3)];
    if (v8<0) or (v8>v9) then D.Trap('range');
    v10 := D.Words[D.Check(Int64(v7)+(v8))];
    v11 := LongInt(Int64(v10) + (1));
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v11);
    D.ResultWord(4);
    PC := 4000;
    D.Invoke(D.Target(10),6);
    Exit;
  B4000:
    v1 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v1)],1);
    D.Words[D.Check(D.Frame^+10)] := 0;
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := LongInt(Int64(v2) + (2));
    v4 := D.Words[D.Check(D.Frame^+6)];
    if (v4<0) or (v4>255) then D.Trap('range');
    v5 := LongInt(Int64(v4) + (v4));
    v6 := LongInt(Int64(v3) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+1)];
    D.Words[D.Check(D.Frame^+14)] := v7;
    v8 := Ord(v7 >= 0);
    if v8=0 then begin D.Step(4052); goto B4052 end else begin D.Step(4022); goto B4022 end;
  B4022:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := LongInt(Int64(v3) + (v3));
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := D.Check(v5);
    if (v6<0) or (v6>D.Words[D.Check(v7+1)]) then D.Trap('dynamic array range');
    v8 := D.Words[v7];
    v9 := D.Words[D.Global(2)];
    v10 := D.Words[D.Check(D.Frame^+9)];
    v11 := D.Words[D.Global(3)];
    if (v10<0) or (v10>v11) then D.Trap('range');
    v12 := D.Words[D.Check(Int64(v9)+(v10))];
    D.Words[D.Check(Int64(v8)+(v6))] := v12;
    v13 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v13)],1);
    v14 := D.Words[D.Check(D.Frame^+10)];
    v15 := LongInt(Int64(v14) + (1));
    D.Words[D.Check(D.Frame^+10)] := v15;
    v16 := D.Words[D.Check(D.Frame^+14)];
    v17 := Ord(v15 > v16);
    if v17=0 then begin D.Step(4022); goto B4022 end else begin D.Step(4052); goto B4052 end;
  B4052:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(3976); goto B3976 end else begin D.Step(4061); goto B4061 end;
  B4061:
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+13)] := 255;
    begin D.Step(4066); goto B4066 end;
  B4066:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := LongInt(Int64(v1) + (514));
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := D.Words[D.Global(2)];
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Global(3)];
    if (v5<0) or (v5>v6) then D.Trap('range');
    v7 := D.Words[D.Check(Int64(v4)+(v5))];
    D.Words[D.Check(Int64(v2)+(v3))] := v7;
    v8 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v8)],1);
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := LongInt(Int64(v9) + (1));
    D.Words[D.Check(D.Frame^+6)] := v10;
    v11 := D.Words[D.Check(D.Frame^+13)];
    v12 := Ord(v10 > v11);
    if v12=0 then begin D.Step(4066); goto B4066 end else begin D.Step(4093); goto B4093 end;
  B4093:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine30;
  label B4094, B4143, B4153, B4155, B4166, B4172, B4175, B4178, B4180;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      4094: goto B4094;
      4143: goto B4143;
      4153: goto B4153;
      4155: goto B4155;
      4166: goto B4166;
      4172: goto B4172;
      4175: goto B4175;
      4178: goto B4178;
      4180: goto B4180;
    else D.Trap('invalid continuation') end;
  B4094:
    D.Reserve(6);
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
    D.Words[D.Check(D.Frame^+7)] := v8;
    D.Words[D.Check(D.Frame^+8)] := 0;
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := D.Pool()+244;
    v11 := D.Words[D.Check(Int64(v10)+0)];
    D.Words[D.Check(Int64(v9)+0)] := v11;
    D.Words[D.Check(D.Frame^+9)] := 1;
    v12 := D.Reserve(5);
    D.Words[D.Check(Int64(v12)+0)] := 245;
    D.Words[D.Check(Int64(v12)+1)] := 12;
    D.Words[D.Check(Int64(v12)+2)] := 70;
    v13 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v12)+4)] := v13;
    D.Words[D.Check(Int64(v12)+3)] := 31;
    v14 := D.Words[D.Check(D.Frame^+6)];
    v15 := D.Words[D.Check(D.Frame^+5)];
    v16 := -(1);
    D.ResultWord(v14);
    D.ResultWord(v15);
    D.ResultWord(2147483520);
    D.ResultWord(v16);
    PC := 4143;
    D.Invoke(D.Target(9),17);
    Exit;
  B4143:
    D.Release(5);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Pool()+245;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(4155); goto B4155 end else begin D.Step(4153); goto B4153 end;
  B4153:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B4155:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Check(D.Frame^+8);
    v4 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(31);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 4166;
    D.Invoke(D.Target(5),15);
    Exit;
  B4166:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 < 1);
    if v3=0 then begin D.Step(4175); goto B4175 end else begin D.Step(4172); goto B4172 end;
  B4172:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    begin D.Step(4175); goto B4175 end;
  B4175:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=0 then begin D.Step(4180); goto B4180 end else begin D.Step(4178); goto B4178 end;
  B4178:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B4180:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine29;
  label B4182, B4191, B4194, B4195, B4204, B4207, B4208, B4239, B4248, B4253, B4255, B4259, B4261, B4266, B4307, B4308;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      4182: goto B4182;
      4191: goto B4191;
      4194: goto B4194;
      4195: goto B4195;
      4204: goto B4204;
      4207: goto B4207;
      4208: goto B4208;
      4239: goto B4239;
      4248: goto B4248;
      4253: goto B4253;
      4255: goto B4255;
      4259: goto B4259;
      4261: goto B4261;
      4266: goto B4266;
      4307: goto B4307;
      4308: goto B4308;
    else D.Trap('invalid continuation') end;
  B4182:
    D.Reserve(2);
    v1 := D.Pool()+246;
    v2 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(v2);
    PC := 4191;
    D.Enter(30,D.Frame^);
    Exit;
  B4191:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4195); goto B4195 end else begin D.Step(4194); goto B4194 end;
  B4194:
    D.ReturnFrame();
    Exit;
  B4195:
    v1 := D.Pool()+249;
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(v3);
    PC := 4204;
    D.Enter(30,D.Frame^);
    Exit;
  B4204:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4208); goto B4208 end else begin D.Step(4207); goto B4207 end;
  B4207:
    D.ReturnFrame();
    Exit;
  B4208:
    v1 := D.Words[D.Global(7)];
    v2 := D.Pool()+252;
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := D.Reserve(2);
    v6 := D.Words[D.Global(6)];
    D.Words[D.Check(Int64(v5)+1)] := v6;
    D.Words[D.Check(Int64(v5)+0)] := 31;
    v7 := D.Pool()+253;
    D.ResultWord(v7);
    D.ResultWord(2);
    D.SaveValues();
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Global(7)];
    D.Words[D.Check(Int64(v8)+0)] := v9;
    D.RestoreValues(v8);
    D.ResultWord(0);
    PC := 4239;
    D.Invoke(D.Target(5),4);
    Exit;
  B4239:
    D.Release(3);
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 > 72);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(4253); goto B4253 end end else begin D.Step(4248); goto B4248 end;
  B4248:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 > 48);
    D.ResultWord(v3);
    begin D.Step(4253); goto B4253 end;
  B4253:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4259); goto B4259 end else begin D.Step(4255); goto B4255 end;
  B4255:
    D.Words[D.Global(9)] := 4;
    begin D.Step(4261); goto B4261 end;
  B4259:
    D.Words[D.Global(9)] := 6;
    begin D.Step(4261); goto B4261 end;
  B4261:
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 255;
    begin D.Step(4266); goto B4266 end;
  B4266:
    v1 := D.Words[D.Global(4)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := LongInt(Int64(v3) + (v3));
    v5 := LongInt(Int64(v2) + (v4));
    v6 := LongInt(Int64(v5) + (1));
    v7 := -(1);
    D.Words[D.Check(Int64(v6)+0)] := v7;
    D.Words[D.Check(Int64(v5)+0)] := 2147483520;
    v8 := D.Words[D.Global(4)];
    v9 := LongInt(Int64(v8) + (514));
    v10 := D.Words[D.Check(D.Frame^+4)];
    if (v10<0) or (v10>255) then D.Trap('range');
    v11 := D.Words[D.Global(4)];
    v12 := D.Words[D.Check(Int64(v11)+0)];
    D.Words[D.Check(Int64(v9)+(v10))] := v12;
    v13 := D.Words[D.Check(D.Frame^+4)];
    v14 := LongInt(Int64(v13) + (1));
    D.Words[D.Check(D.Frame^+4)] := v14;
    v15 := D.Words[D.Check(D.Frame^+5)];
    v16 := Ord(v14 > v15);
    if v16=0 then begin D.Step(4266); goto B4266 end else begin D.Step(4307); goto B4307 end;
  B4307:
    PC := 4308;
    D.Enter(10,D.Frame^);
    Exit;
  B4308:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine32;
  label B4309, B4318, B4321, B4331, B4347, B4352, B4356, B4362, B4383, B4388, B4393, B4403, B4405, B4410, B4416, B4421, B4426, B4436, B4438, B4443, B4449, B4454, B4459, B4469, B4471, B4476, B4482, B4487, B4492, B4502, B4504, B4509, B4515, B4520, B4523;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      4309: goto B4309;
      4318: goto B4318;
      4321: goto B4321;
      4331: goto B4331;
      4347: goto B4347;
      4352: goto B4352;
      4356: goto B4356;
      4362: goto B4362;
      4383: goto B4383;
      4388: goto B4388;
      4393: goto B4393;
      4403: goto B4403;
      4405: goto B4405;
      4410: goto B4410;
      4416: goto B4416;
      4421: goto B4421;
      4426: goto B4426;
      4436: goto B4436;
      4438: goto B4438;
      4443: goto B4443;
      4449: goto B4449;
      4454: goto B4454;
      4459: goto B4459;
      4469: goto B4469;
      4471: goto B4471;
      4476: goto B4476;
      4482: goto B4482;
      4487: goto B4487;
      4492: goto B4492;
      4502: goto B4502;
      4504: goto B4504;
      4509: goto B4509;
      4515: goto B4515;
      4520: goto B4520;
      4523: goto B4523;
    else D.Trap('invalid continuation') end;
  B4309:
    D.Reserve(12);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := Ord(v3 < 0);
    if v4=0 then begin D.Step(4321); goto B4321 end else begin D.Step(4318); goto B4318 end;
  B4318:
    D.Trap('TRAP 72');
    Exit;
  B4321:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    if (0<0) or (0>v5) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v3)+(0))];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(v6);
    PC := 4331;
    D.Enter(5,D.Frame^);
    Exit;
  B4331:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    if (0<0) or (0>v4) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v2)+(0))];
    v6 := D.Check(D.Frame^+5);
    v7 := D.Check(D.Frame^+6);
    v8 := D.Check(D.Frame^+7);
    v9 := D.Check(D.Frame^+8);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 4347;
    D.Enter(4,D.Frame^);
    Exit;
  B4347:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (5));
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 4352;
    D.Enter(6,D.Frame^);
    Exit;
  B4352:
    D.Words[D.Check(D.Frame^+13)] := 0;
    D.Words[D.Check(D.Frame^+15)] := 1;
    begin D.Step(4356); goto B4356 end;
  B4356:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := Ord(v1 <= v3);
    if v4=0 then begin D.Step(4520); goto B4520 end else begin D.Step(4362); goto B4362 end;
  B4362:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := LongInt(Int64(v2) + (1));
    D.Words[D.Check(D.Frame^+14)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := D.Words[D.Check(D.Frame^+13)];
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+6)];
    if (v6<0) or (v6>v8) then D.Trap('range');
    v9 := D.Words[D.Check(Int64(v5)+(v6))];
    v10 := D.Check(D.Frame^+9);
    v11 := D.Check(D.Frame^+10);
    v12 := D.Check(D.Frame^+11);
    v13 := D.Check(D.Frame^+12);
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(v12);
    D.ResultWord(v13);
    PC := 4383;
    D.Enter(4,D.Frame^);
    Exit;
  B4383:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(4416); goto B4416 end else begin D.Step(4388); goto B4388 end;
  B4388:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(4416); goto B4416 end else begin D.Step(4393); goto B4393 end;
  B4393:
    D.Words[D.Check(D.Frame^+15)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 4403;
    D.Enter(3,D.Frame^);
    Exit;
  B4403:
    v1 := D.Argument();
    D.RestoreValues(v1);
    PC := 4405;
    D.Enter(5,D.Frame^);
    Exit;
  B4405:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (5));
    v3 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 4410;
    D.Enter(6,D.Frame^);
    Exit;
  B4410:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(4356); goto B4356 end;
  B4416:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(4449); goto B4449 end else begin D.Step(4421); goto B4421 end;
  B4421:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(4449); goto B4449 end else begin D.Step(4426); goto B4426 end;
  B4426:
    D.Words[D.Check(D.Frame^+15)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.SaveValues();
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 4436;
    D.Enter(3,D.Frame^);
    Exit;
  B4436:
    v1 := D.Argument();
    D.RestoreValues(v1);
    PC := 4438;
    D.Enter(5,D.Frame^);
    Exit;
  B4438:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (5));
    v3 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 4443;
    D.Enter(6,D.Frame^);
    Exit;
  B4443:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    begin D.Step(4356); goto B4356 end;
  B4449:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(4482); goto B4482 end else begin D.Step(4454); goto B4454 end;
  B4454:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(4482); goto B4482 end else begin D.Step(4459); goto B4459 end;
  B4459:
    D.Words[D.Check(D.Frame^+15)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 4469;
    D.Enter(3,D.Frame^);
    Exit;
  B4469:
    v1 := D.Argument();
    D.RestoreValues(v1);
    PC := 4471;
    D.Enter(5,D.Frame^);
    Exit;
  B4471:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (5));
    v3 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 4476;
    D.Enter(6,D.Frame^);
    Exit;
  B4476:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(4356); goto B4356 end;
  B4482:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(4515); goto B4515 end else begin D.Step(4487); goto B4487 end;
  B4487:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(4515); goto B4515 end else begin D.Step(4492); goto B4492 end;
  B4492:
    D.Words[D.Check(D.Frame^+15)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.SaveValues();
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 4502;
    D.Enter(3,D.Frame^);
    Exit;
  B4502:
    v1 := D.Argument();
    D.RestoreValues(v1);
    PC := 4504;
    D.Enter(5,D.Frame^);
    Exit;
  B4504:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (5));
    v3 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 4509;
    D.Enter(6,D.Frame^);
    Exit;
  B4509:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    begin D.Step(4356); goto B4356 end;
  B4515:
    v1 := D.Check(D.Frame^+13);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(4356); goto B4356 end;
  B4520:
    v1 := D.Words[D.Check(D.Frame^+15)];
    if v1=0 then begin D.Step(4352); goto B4352 end else begin D.Step(4523); goto B4523 end;
  B4523:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine31;
  label B4524, B4563, B4564, B4567, B4573, B4588, B4593, B4598, B4618, B4620, B4625, B4647, B4652, B4664, B4694, B4696, B4700, B4712, B4719, B4741, B4789, B4812, B4822, B4829, B4840, B4845, B4862, B4874, B4894, B4906, B4920, B4922, B4934, B4960, B4972, B4986, B5004, B5019, B5055, B5065, B5072;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33: LongInt;
  begin
    case PC of
      4524: goto B4524;
      4563: goto B4563;
      4564: goto B4564;
      4567: goto B4567;
      4573: goto B4573;
      4588: goto B4588;
      4593: goto B4593;
      4598: goto B4598;
      4618: goto B4618;
      4620: goto B4620;
      4625: goto B4625;
      4647: goto B4647;
      4652: goto B4652;
      4664: goto B4664;
      4694: goto B4694;
      4696: goto B4696;
      4700: goto B4700;
      4712: goto B4712;
      4719: goto B4719;
      4741: goto B4741;
      4789: goto B4789;
      4812: goto B4812;
      4822: goto B4822;
      4829: goto B4829;
      4840: goto B4840;
      4845: goto B4845;
      4862: goto B4862;
      4874: goto B4874;
      4894: goto B4894;
      4906: goto B4906;
      4920: goto B4920;
      4922: goto B4922;
      4934: goto B4934;
      4960: goto B4960;
      4972: goto B4972;
      4986: goto B4986;
      5004: goto B5004;
      5019: goto B5019;
      5055: goto B5055;
      5065: goto B5065;
      5072: goto B5072;
    else D.Trap('invalid continuation') end;
  B4524:
    D.Reserve(21);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := -(1);
    D.Words[D.Check(D.Frame^+6)] := v2;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v3 := -(1);
    D.Words[D.Check(D.Frame^+8)] := v3;
    D.Words[D.Check(D.Frame^+20)] := 2147483520;
    v4 := -(1);
    D.Words[D.Check(D.Frame^+21)] := v4;
    v5 := D.Check(D.Frame^+5);
    v6 := D.Words[D.Global(4)];
    v7 := LongInt(Int64(v6) + (2));
    v8 := D.Words[D.Check(D.Frame^+4)];
    if (v8<0) or (v8>255) then D.Trap('range');
    v9 := LongInt(Int64(v8) + (v8));
    v10 := LongInt(Int64(v7) + (v9));
    D.ForwardWords(v5,v10,2);
    v11 := D.Words[D.Check(D.Frame^+6)];
    v12 := Ord(v11 < 0);
    if v12=0 then begin D.Step(4564); goto B4564 end else begin D.Step(4563); goto B4563 end;
  B4563:
    D.ReturnFrame();
    Exit;
  B4564:
    D.Words[D.Check(D.Frame^+22)] := 0;
    begin D.Step(4567); goto B4567 end;
  B4567:
    v1 := D.Words[D.Check(D.Frame^+22)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(4625); goto B4625 end else begin D.Step(4573); goto B4573 end;
  B4573:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+22)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v2))];
    v5 := D.Check(D.Frame^+11);
    v6 := D.Check(D.Frame^+12);
    v7 := D.Check(D.Frame^+13);
    v8 := D.Check(D.Frame^+14);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 4588;
    D.Enter(4,D.Frame^);
    Exit;
  B4588:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(4620); goto B4620 end else begin D.Step(4593); goto B4593 end;
  B4593:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(4620); goto B4620 end else begin D.Step(4598); goto B4598 end;
  B4598:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+22)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    if (v5<0) or (v5>v5) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v4)+(v5))];
    D.Words[D.Check(Int64(v1)+(v2))] := v6;
    v7 := D.Check(D.Frame^+5);
    v8 := D.Check(D.Frame^+6);
    v9 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(4);
    PC := 4618;
    D.Invoke(D.Target(10),6);
    Exit;
  B4618:
    begin D.Step(4567); goto B4567 end;
  B4620:
    v1 := D.Check(D.Frame^+22);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(4567); goto B4567 end;
  B4625:
    v1 := D.Check(D.Frame^+7);
    v2 := D.Check(D.Frame^+8);
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    v4 := D.Check(D.Frame^+20);
    v5 := D.Check(D.Frame^+21);
    v6 := -(1);
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.Words[D.Check(Int64(v4)+0)] := 2147483520;
    begin D.Step(4647); goto B4647 end;
  B4647:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(4696); goto B4696 end else begin D.Step(4652); goto B4652 end;
  B4652:
    v1 := D.Check(D.Frame^+20);
    v2 := D.Check(D.Frame^+21);
    v3 := D.Words[D.Check(D.Frame^+21)];
    v4 := LongInt(Int64(v3) + (2));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(8);
    PC := 4664;
    D.Invoke(D.Target(10),6);
    Exit;
  B4664:
    v1 := D.Words[D.Check(D.Frame^+20)];
    v2 := D.Words[D.Check(D.Frame^+21)];
    if (v2<0) or (v2>v2) then D.Trap('range');
    v3 := LongInt(Int64(v2) + (v2));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := LongInt(Int64(v4) + (1));
    v6 := -(1);
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.Words[D.Check(Int64(v4)+0)] := 2147483520;
    v7 := D.Words[D.Check(D.Frame^+20)];
    v8 := D.Words[D.Check(D.Frame^+21)];
    if (v8<0) or (v8>v8) then D.Trap('range');
    v9 := LongInt(Int64(v8) + (v8));
    v10 := LongInt(Int64(v7) + (v9));
    D.ResultWord(v10);
    PC := 4694;
    D.Enter(32,D.Frame^);
    Exit;
  B4694:
    begin D.Step(4647); goto B4647 end;
  B4696:
    D.Words[D.Check(D.Frame^+9)] := 0;
    D.Words[D.Check(D.Frame^+10)] := 0;
    begin D.Step(4700); goto B4700 end;
  B4700:
    D.Words[D.Check(D.Frame^+17)] := 0;
    D.Words[D.Check(D.Frame^+18)] := 0;
    v1 := -(2);
    v2 := LongInt(RorDWord(Cardinal(v1),1 and 31));
    D.Words[D.Check(D.Frame^+19)] := v2;
    begin D.Step(4712); goto B4712 end;
  B4712:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Words[D.Check(D.Frame^+21)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(4845); goto B4845 end else begin D.Step(4719); goto B4719 end;
  B4719:
    v1 := D.Words[D.Check(D.Frame^+20)];
    v2 := D.Words[D.Check(D.Frame^+17)];
    v3 := D.Words[D.Check(D.Frame^+21)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := LongInt(Int64(v2) + (v2));
    v5 := LongInt(Int64(v1) + (v4));
    v6 := D.Check(v5);
    if (0<0) or (0>D.Words[D.Check(v6+1)]) then D.Trap('dynamic array range');
    v7 := D.Words[v6];
    v8 := D.Words[D.Check(Int64(v7)+(0))];
    v9 := D.Check(D.Frame^+11);
    v10 := D.Check(D.Frame^+12);
    v11 := D.Check(D.Frame^+13);
    v12 := D.Check(D.Frame^+14);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(v12);
    PC := 4741;
    D.Enter(4,D.Frame^);
    Exit;
  B4741:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := LongInt(Int64(v4) - (v5));
    v7 := LongInt(Int64(v3) * (v6));
    v8 := D.Words[D.Check(D.Frame^+12)];
    v9 := D.Words[D.Check(D.Frame^+10)];
    v10 := LongInt(Int64(v8) - (v9));
    v11 := D.Words[D.Check(D.Frame^+12)];
    v12 := D.Words[D.Check(D.Frame^+10)];
    v13 := LongInt(Int64(v11) - (v12));
    v14 := LongInt(Int64(v10) * (v13));
    v15 := LongInt(Int64(v7) + (v14));
    D.Words[D.Check(D.Frame^+15)] := v15;
    v16 := D.Words[D.Check(D.Frame^+20)];
    v17 := D.Words[D.Check(D.Frame^+17)];
    v18 := D.Words[D.Check(D.Frame^+21)];
    if (v17<0) or (v17>v18) then D.Trap('range');
    v19 := LongInt(Int64(v17) + (v17));
    v20 := LongInt(Int64(v16) + (v19));
    v21 := D.Words[D.Check(D.Frame^+20)];
    v22 := D.Words[D.Check(D.Frame^+17)];
    v23 := D.Words[D.Check(D.Frame^+21)];
    if (v22<0) or (v22>v23) then D.Trap('range');
    v24 := LongInt(Int64(v22) + (v22));
    v25 := LongInt(Int64(v21) + (v24));
    v26 := D.Words[D.Check(Int64(v25)+1)];
    v27 := D.Check(v20);
    if (v26<0) or (v26>D.Words[D.Check(v27+1)]) then D.Trap('dynamic array range');
    v28 := D.Words[v27];
    v29 := D.Words[D.Check(Int64(v28)+(v26))];
    v30 := D.Check(D.Frame^+11);
    v31 := D.Check(D.Frame^+12);
    v32 := D.Check(D.Frame^+13);
    v33 := D.Check(D.Frame^+14);
    D.ResultWord(v29);
    D.ResultWord(v30);
    D.ResultWord(v31);
    D.ResultWord(v32);
    D.ResultWord(v33);
    PC := 4789;
    D.Enter(4,D.Frame^);
    Exit;
  B4789:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := D.Words[D.Check(D.Frame^+13)];
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := LongInt(Int64(v4) - (v5));
    v7 := LongInt(Int64(v3) * (v6));
    v8 := D.Words[D.Check(D.Frame^+14)];
    v9 := D.Words[D.Check(D.Frame^+10)];
    v10 := LongInt(Int64(v8) - (v9));
    v11 := D.Words[D.Check(D.Frame^+14)];
    v12 := D.Words[D.Check(D.Frame^+10)];
    v13 := LongInt(Int64(v11) - (v12));
    v14 := LongInt(Int64(v10) * (v13));
    v15 := LongInt(Int64(v7) + (v14));
    D.Words[D.Check(D.Frame^+16)] := v15;
    v16 := D.Words[D.Check(D.Frame^+15)];
    v17 := D.Words[D.Check(D.Frame^+19)];
    v18 := Ord(v16 < v17);
    if v18=0 then begin D.Step(4822); goto B4822 end else begin D.Step(4812); goto B4812 end;
  B4812:
    D.Words[D.Check(D.Frame^+23)] := 1;
    v1 := D.Words[D.Check(D.Frame^+15)];
    D.Words[D.Check(D.Frame^+19)] := v1;
    v2 := D.Words[D.Check(D.Frame^+17)];
    D.Words[D.Check(D.Frame^+18)] := v2;
    begin D.Step(4822); goto B4822 end;
  B4822:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(D.Frame^+19)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(4840); goto B4840 end else begin D.Step(4829); goto B4829 end;
  B4829:
    D.Words[D.Check(D.Frame^+23)] := 0;
    v1 := D.Words[D.Check(D.Frame^+16)];
    D.Words[D.Check(D.Frame^+19)] := v1;
    v2 := D.Words[D.Check(D.Frame^+17)];
    D.Words[D.Check(D.Frame^+18)] := v2;
    begin D.Step(4840); goto B4840 end;
  B4840:
    v1 := D.Check(D.Frame^+17);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(4712); goto B4712 end;
  B4845:
    v1 := D.Words[D.Check(D.Frame^+20)];
    v2 := D.Words[D.Check(D.Frame^+18)];
    v3 := D.Words[D.Check(D.Frame^+21)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := LongInt(Int64(v2) + (v2));
    v5 := LongInt(Int64(v1) + (v4));
    v6 := D.Words[D.Check(Int64(v5)+1)];
    D.Words[D.Check(D.Frame^+22)] := v6;
    v7 := D.Words[D.Check(D.Frame^+23)];
    if v7=0 then begin D.Step(4922); goto B4922 end else begin D.Step(4862); goto B4862 end;
  B4862:
    D.Words[D.Check(D.Frame^+17)] := 0;
    v1 := D.Words[D.Check(D.Frame^+22)];
    D.Words[D.Check(D.Frame^+24)] := v1;
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(4906); goto B4906 end else begin D.Step(4874); goto B4874 end;
  B4874:
    v1 := D.Check(D.Frame^+7);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Check(D.Frame^+20)];
    v5 := D.Words[D.Check(D.Frame^+18)];
    v6 := D.Words[D.Check(D.Frame^+21)];
    if (v5<0) or (v5>v6) then D.Trap('range');
    v7 := LongInt(Int64(v5) + (v5));
    v8 := LongInt(Int64(v4) + (v7));
    v9 := D.Words[D.Check(D.Frame^+17)];
    v10 := D.Check(v8);
    if (v9<0) or (v9>D.Words[D.Check(v10+1)]) then D.Trap('dynamic array range');
    v11 := D.Words[v10];
    v12 := D.Words[D.Check(Int64(v11)+(v9))];
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v12);
    PC := 4894;
    D.Enter(5,D.Frame^);
    Exit;
  B4894:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+17)] := v2;
    v3 := D.Words[D.Check(D.Frame^+24)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(4874); goto B4874 end else begin D.Step(4906); goto B4906 end;
  B4906:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>v2) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := D.Check(D.Frame^+11);
    v5 := D.Check(D.Frame^+12);
    v6 := D.Check(D.Frame^+9);
    v7 := D.Check(D.Frame^+10);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 4920;
    D.Enter(4,D.Frame^);
    Exit;
  B4920:
    begin D.Step(4986); goto B4986 end;
  B4922:
    D.Words[D.Check(D.Frame^+17)] := 0;
    v1 := D.Words[D.Check(D.Frame^+22)];
    D.Words[D.Check(D.Frame^+24)] := v1;
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(4972); goto B4972 end else begin D.Step(4934); goto B4934 end;
  B4934:
    v1 := D.Check(D.Frame^+7);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Check(D.Frame^+20)];
    v5 := D.Words[D.Check(D.Frame^+18)];
    v6 := D.Words[D.Check(D.Frame^+21)];
    if (v5<0) or (v5>v6) then D.Trap('range');
    v7 := LongInt(Int64(v5) + (v5));
    v8 := LongInt(Int64(v4) + (v7));
    v9 := D.Words[D.Check(D.Frame^+22)];
    v10 := D.Words[D.Check(D.Frame^+17)];
    v11 := LongInt(Int64(v9) - (v10));
    v12 := D.Check(v8);
    if (v11<0) or (v11>D.Words[D.Check(v12+1)]) then D.Trap('dynamic array range');
    v13 := D.Words[v12];
    v14 := D.Words[D.Check(Int64(v13)+(v11))];
    v15 := LongInt(RorDWord(Cardinal(v14),16 and 31));
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v15);
    PC := 4960;
    D.Enter(5,D.Frame^);
    Exit;
  B4960:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+17)] := v2;
    v3 := D.Words[D.Check(D.Frame^+24)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(4934); goto B4934 end else begin D.Step(4972); goto B4972 end;
  B4972:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>v2) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := D.Check(D.Frame^+11);
    v5 := D.Check(D.Frame^+12);
    v6 := D.Check(D.Frame^+9);
    v7 := D.Check(D.Frame^+10);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 4986;
    D.Enter(4,D.Frame^);
    Exit;
  B4986:
    v1 := D.Words[D.Check(D.Frame^+20)];
    v2 := D.Words[D.Check(D.Frame^+18)];
    v3 := D.Words[D.Check(D.Frame^+21)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := LongInt(Int64(v2) + (v2));
    v5 := LongInt(Int64(v1) + (v4));
    v6 := LongInt(Int64(v5) + (1));
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(0);
    D.ResultWord(4);
    PC := 5004;
    D.Invoke(D.Target(10),6);
    Exit;
  B5004:
    v1 := D.Words[D.Check(D.Frame^+18)];
    D.Words[D.Check(D.Frame^+17)] := v1;
    v2 := D.Words[D.Check(D.Frame^+21)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+24)] := v3;
    v4 := Ord(v1 <= v3);
    if v4=0 then begin D.Step(5055); goto B5055 end else begin D.Step(5019); goto B5019 end;
  B5019:
    v1 := D.Words[D.Check(D.Frame^+20)];
    v2 := D.Words[D.Check(D.Frame^+17)];
    v3 := D.Words[D.Check(D.Frame^+21)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := LongInt(Int64(v2) + (v2));
    v5 := LongInt(Int64(v1) + (v4));
    v6 := D.Words[D.Check(D.Frame^+20)];
    v7 := D.Words[D.Check(D.Frame^+17)];
    v8 := LongInt(Int64(v7) + (1));
    v9 := D.Words[D.Check(D.Frame^+21)];
    if (v8<0) or (v8>v9) then D.Trap('range');
    v10 := LongInt(Int64(v8) + (v8));
    v11 := LongInt(Int64(v6) + (v10));
    D.ForwardWords(v5,v11,2);
    v12 := D.Words[D.Check(D.Frame^+17)];
    v13 := LongInt(Int64(v12) + (1));
    D.Words[D.Check(D.Frame^+17)] := v13;
    v14 := D.Words[D.Check(D.Frame^+24)];
    v15 := Ord(v13 > v14);
    if v15=0 then begin D.Step(5019); goto B5019 end else begin D.Step(5055); goto B5055 end;
  B5055:
    v1 := D.Check(D.Frame^+20);
    v2 := D.Check(D.Frame^+21);
    v3 := D.Words[D.Check(D.Frame^+21)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(8);
    PC := 5065;
    D.Invoke(D.Target(10),6);
    Exit;
  B5065:
    v1 := D.Words[D.Check(D.Frame^+21)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(4700); goto B4700 end else begin D.Step(5072); goto B5072 end;
  B5072:
    v1 := D.Words[D.Global(4)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := LongInt(Int64(v3) + (v3));
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Check(D.Frame^+7);
    D.ForwardWords(v5,v6,2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine33;
  label B5087, B5103, B5122, B5128, B5132, B5135, B5139, B5148;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      5087: goto B5087;
      5103: goto B5103;
      5122: goto B5122;
      5128: goto B5128;
      5132: goto B5132;
      5135: goto B5135;
      5139: goto B5139;
      5148: goto B5148;
    else D.Trap('invalid continuation') end;
  B5087:
    D.Reserve(5);
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v1 := D.Reserve(10);
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Global(10)];
    v4 := D.Check(D.Frame^+5);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 5103;
    D.Invoke(D.Target(9),63);
    Exit;
  B5103:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v2) + (15));
    D.ForwardWords(v1,v3,10);
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v4)+0)] := 2;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.ExternalWord(D.Target(9),9);
    D.Words[D.Check(Int64(v5)+2)] := v6;
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+8)] := 255;
    begin D.Step(5122); goto B5122 end;
  B5122:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5128;
    D.Invoke(D.Target(9),64);
    Exit;
  B5128:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5132;
    D.Enter(7,D.Frame^);
    Exit;
  B5132:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 5135;
    D.Enter(31,D.Frame^);
    Exit;
  B5135:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5139;
    D.Enter(7,D.Frame^);
    Exit;
  B5139:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(5122); goto B5122 end else begin D.Step(5148); goto B5148 end;
  B5148:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine34;
  label B5149, B5163, B5167, B5170, B5176, B5178, B5180, B5181, B5187, B5207, B5213, B5241, B5243, B5247, B5254, B5282, B5290, B5296, B5358, B5364;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23: LongInt;
  begin
    case PC of
      5149: goto B5149;
      5163: goto B5163;
      5167: goto B5167;
      5170: goto B5170;
      5176: goto B5176;
      5178: goto B5178;
      5180: goto B5180;
      5181: goto B5181;
      5187: goto B5187;
      5207: goto B5207;
      5213: goto B5213;
      5241: goto B5241;
      5243: goto B5243;
      5247: goto B5247;
      5254: goto B5254;
      5282: goto B5282;
      5290: goto B5290;
      5296: goto B5296;
      5358: goto B5358;
      5364: goto B5364;
    else D.Trap('invalid continuation') end;
  B5149:
    D.Reserve(4);
    v1 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Reserve(10);
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Global(10)];
    D.ResultWord(v3);
    PC := 5163;
    D.Invoke(D.Target(9),51);
    Exit;
  B5163:
    v1 := D.Words[D.Global(10)];
    D.ResultWord(v1);
    PC := 5167;
    D.Invoke(D.Target(9),52);
    Exit;
  B5167:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(5178); goto B5178 end end else begin D.Step(5170); goto B5170 end;
  B5170:
    v1 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Global(10)];
    D.ResultWord(v2);
    PC := 5176;
    D.Invoke(D.Target(9),56);
    Exit;
  B5176:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := Ord(v3 = v2);
    D.ResultWord(v4);
    begin D.Step(5178); goto B5178 end;
  B5178:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5181); goto B5181 end else begin D.Step(5180); goto B5180 end;
  B5180:
    D.ReturnFrame();
    Exit;
  B5181:
    v1 := D.Words[D.Global(10)];
    v2 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5187;
    D.Invoke(D.Target(9),63);
    Exit;
  B5187:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Check(Int64(v2)+25);
    D.ForwardWords(v1,v3,10);
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.ExternalWord(D.Target(9),11);
    D.Words[D.Check(Int64(v4)+2)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v6)+0)] := 2;
    v7 := D.Words[D.Global(5)];
    v8 := -(1);
    v9 := Ord(v7 <> v8);
    if v9=0 then begin D.Step(5243); goto B5243 end else begin D.Step(5207); goto B5207 end;
  B5207:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Global(5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5213;
    D.Invoke(D.Target(9),64);
    Exit;
  B5213:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v4) + (1));
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := LongInt(Int64(v7) + (1));
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := D.Words[D.Check(Int64(v11)+2)];
    v13 := LongInt(Int64(v10) + (v12));
    v14 := LongInt(Int64(v13) - (1));
    v15 := D.Words[D.Check(D.Frame^+4)];
    v16 := D.Words[D.Check(Int64(v15)+1)];
    v17 := D.Words[D.Check(D.Frame^+4)];
    v18 := D.Words[D.Check(Int64(v17)+3)];
    v19 := LongInt(Int64(v16) + (v18));
    v20 := LongInt(Int64(v19) - (1));
    D.ResultWord(v2);
    D.ResultWord(v5);
    D.ResultWord(v8);
    D.ResultWord(v14);
    D.ResultWord(v20);
    PC := 5241;
    D.Invoke(D.Target(6),38);
    Exit;
  B5241:
    D.Release(1);
    begin D.Step(5243); goto B5243 end;
  B5243:
    v1 := D.Words[D.Global(10)];
    D.ResultWord(v1);
    PC := 5247;
    D.Invoke(D.Target(9),56);
    Exit;
  B5247:
    v1 := D.Argument();
    D.Words[D.Global(5)] := v1;
    v2 := D.Words[D.Global(10)];
    v3 := D.Words[D.Global(5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 5254;
    D.Invoke(D.Target(9),64);
    Exit;
  B5254:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v4) + (1));
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := LongInt(Int64(v7) + (1));
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := D.Words[D.Check(Int64(v11)+2)];
    v13 := LongInt(Int64(v10) + (v12));
    v14 := LongInt(Int64(v13) - (1));
    v15 := D.Words[D.Check(D.Frame^+4)];
    v16 := D.Words[D.Check(Int64(v15)+1)];
    v17 := D.Words[D.Check(D.Frame^+4)];
    v18 := D.Words[D.Check(Int64(v17)+3)];
    v19 := LongInt(Int64(v16) + (v18));
    v20 := LongInt(Int64(v19) - (1));
    D.ResultWord(v2);
    D.ResultWord(v5);
    D.ResultWord(v8);
    D.ResultWord(v14);
    D.ResultWord(v20);
    PC := 5282;
    D.Invoke(D.Target(6),38);
    Exit;
  B5282:
    D.Release(1);
    v1 := D.Words[D.Global(11)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    PC := 5290;
    D.Invoke(D.Target(9),64);
    Exit;
  B5290:
    v1 := D.Words[D.Global(11)];
    v2 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5296;
    D.Invoke(D.Target(9),63);
    Exit;
  B5296:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Check(Int64(v2)+25);
    D.ForwardWords(v1,v3,10);
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.ExternalWord(D.Target(9),8);
    D.Words[D.Check(Int64(v4)+2)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.ExternalWord(D.Target(9),10);
    D.Words[D.Check(Int64(v6)+3)] := v7;
    v8 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v8)+0)] := 0;
    v9 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+7)] := v9;
    v10 := D.Reserve(4);
    v11 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v10)+0)] := v11;
    v12 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v10)+1)] := v12;
    v13 := D.Words[D.Check(D.Frame^+4)];
    v14 := D.Words[D.Check(Int64(v13)+0)];
    v15 := LongInt(Int64(v14) + (3));
    D.Words[D.Check(Int64(v10)+2)] := v15;
    v16 := D.Words[D.Check(D.Frame^+4)];
    v17 := D.Words[D.Check(Int64(v16)+1)];
    v18 := LongInt(Int64(v17) + (2));
    D.Words[D.Check(Int64(v10)+3)] := v18;
    v19 := D.ExternalWord(D.Target(9),17);
    v20 := D.Pool()+254;
    D.ResultWord(v19);
    D.ResultWord(v20);
    D.ResultWord(19);
    D.SaveValues();
    v21 := D.Words[D.Check(D.Frame^+7)];
    v22 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v21)+0)] := v22;
    v23 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v21)+1)] := v23;
    D.RestoreValues(v21);
    D.ResultWord(1);
    PC := 5358;
    D.Invoke(D.Target(6),47);
    Exit;
  B5358:
    D.Release(6);
    v1 := D.Words[D.Global(10)];
    D.ResultWord(v1);
    PC := 5364;
    D.Invoke(D.Target(9),55);
    Exit;
  B5364:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine35;
  label B5365, B5377, B5378, B5382, B5386, B5389, B5390, B5396, B5432, B5476, B5480, B5512, B5568, B5572;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23: LongInt;
  begin
    case PC of
      5365: goto B5365;
      5377: goto B5377;
      5378: goto B5378;
      5382: goto B5382;
      5386: goto B5386;
      5389: goto B5389;
      5390: goto B5390;
      5396: goto B5396;
      5432: goto B5432;
      5476: goto B5476;
      5480: goto B5480;
      5512: goto B5512;
      5568: goto B5568;
      5572: goto B5572;
    else D.Trap('invalid continuation') end;
  B5365:
    D.Reserve(4);
    v1 := D.Reserve(16);
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Global(5)];
    v3 := -(1);
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(5378); goto B5378 end else begin D.Step(5377); goto B5377 end;
  B5377:
    D.ReturnFrame();
    Exit;
  B5378:
    v1 := D.Words[D.Global(10)];
    D.ResultWord(v1);
    PC := 5382;
    D.Invoke(D.Target(9),51);
    Exit;
  B5382:
    v1 := D.Words[D.Global(10)];
    D.ResultWord(v1);
    PC := 5386;
    D.Invoke(D.Target(9),52);
    Exit;
  B5386:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5390); goto B5390 end else begin D.Step(5389); goto B5389 end;
  B5389:
    D.ReturnFrame();
    Exit;
  B5390:
    v1 := D.Words[D.Global(5)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(10)];
    D.ResultWord(v2);
    PC := 5396;
    D.Invoke(D.Target(9),56);
    Exit;
  B5396:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Reserve(2);
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v3)+1)] := v4;
    D.Words[D.Check(Int64(v3)+0)] := 63;
    v5 := D.Pool()+259;
    D.ResultWord(v5);
    D.ResultWord(29);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v6)+0)] := v7;
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v6)+1)] := v8;
    v9 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v6)+2)] := v9;
    v10 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v6)+3)] := v10;
    D.RestoreValues(v6);
    D.ResultWord(3);
    PC := 5432;
    D.Invoke(D.Target(5),4);
    Exit;
  B5432:
    D.Release(6);
    v1 := D.Reserve(8);
    D.Words[D.Check(Int64(v1)+0)] := 320;
    D.Words[D.Check(Int64(v1)+1)] := 200;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+3)] := v2;
    D.Words[D.Check(Int64(v1)+2)] := 63;
    v3 := D.Pool()+267;
    D.Words[D.Check(Int64(v1)+5)] := v3;
    D.Words[D.Check(Int64(v1)+4)] := 3;
    v4 := D.Pool()+268;
    D.Words[D.Check(Int64(v1)+7)] := v4;
    D.Words[D.Check(Int64(v1)+6)] := 2;
    D.ResultWord(121);
    D.ResultWord(110);
    D.ResultWord(1);
    D.ResultWord(0);
    PC := 5476;
    D.Invoke(D.Target(9),87);
    Exit;
  B5476:
    D.Release(8);
    v1 := D.Argument();
    if v1=0 then begin D.Step(5568); goto B5568 end else begin D.Step(5480); goto B5480 end;
  B5480:
    v1 := D.Words[D.Global(4)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+5)];
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := LongInt(Int64(v3) + (v3));
    v5 := LongInt(Int64(v2) + (v4));
    v6 := LongInt(Int64(v5) + (1));
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := LongInt(Int64(v7) + (2));
    v9 := D.Words[D.Check(D.Frame^+4)];
    if (v9<0) or (v9>255) then D.Trap('range');
    v10 := LongInt(Int64(v9) + (v9));
    v11 := LongInt(Int64(v8) + (v10));
    v12 := D.Words[D.Check(Int64(v11)+1)];
    v13 := LongInt(Int64(v12) + (1));
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v13);
    D.ResultWord(4);
    PC := 5512;
    D.Invoke(D.Target(10),6);
    Exit;
  B5512:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (514));
    v3 := D.Words[D.Check(D.Frame^+5)];
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := LongInt(Int64(v4) + (514));
    v6 := D.Words[D.Check(D.Frame^+4)];
    if (v6<0) or (v6>255) then D.Trap('range');
    v7 := D.Words[D.Check(Int64(v5)+(v6))];
    D.Words[D.Check(Int64(v2)+(v3))] := v7;
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := LongInt(Int64(v8) + (2));
    v10 := D.Words[D.Check(D.Frame^+5)];
    if (v10<0) or (v10>255) then D.Trap('range');
    v11 := LongInt(Int64(v10) + (v10));
    v12 := LongInt(Int64(v9) + (v11));
    v13 := D.Words[D.Check(Int64(v12)+0)];
    v14 := D.Words[D.Check(Int64(v12)+1)];
    v15 := D.Words[D.Check(D.Frame^+7)];
    v16 := LongInt(Int64(v15) + (2));
    v17 := D.Words[D.Check(D.Frame^+4)];
    if (v17<0) or (v17>255) then D.Trap('range');
    v18 := LongInt(Int64(v17) + (v17));
    v19 := LongInt(Int64(v16) + (v18));
    v20 := D.Words[D.Check(Int64(v19)+0)];
    v21 := D.Words[D.Check(Int64(v19)+1)];
    D.Store(v21);
    v22 := D.Take();
    if (v14<v22) or (v14>v22) then D.Trap('range');
    v23 := LongInt(Int64(v14) + (1));
    D.ForwardWords(v13,v20,v23);
    begin D.Step(5568); goto B5568 end;
  B5568:
    v1 := D.Words[D.Global(10)];
    D.ResultWord(v1);
    PC := 5572;
    D.Invoke(D.Target(9),55);
    Exit;
  B5572:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine36;
  label B5573, B5579, B5583, B5587, B5590, B5594, B5596, B5598, B5602, B5604, B5608, B5613, B5616, B5617, B5621, B5623, B5625, B5629, B5630, B5632, B5634, B5638, B5639, B5641, B5643, B5647, B5649, B5651, B5655, B5657, B5659, B5663, B5665, B5667, B5671, B5673;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      5573: goto B5573;
      5579: goto B5579;
      5583: goto B5583;
      5587: goto B5587;
      5590: goto B5590;
      5594: goto B5594;
      5596: goto B5596;
      5598: goto B5598;
      5602: goto B5602;
      5604: goto B5604;
      5608: goto B5608;
      5613: goto B5613;
      5616: goto B5616;
      5617: goto B5617;
      5621: goto B5621;
      5623: goto B5623;
      5625: goto B5625;
      5629: goto B5629;
      5630: goto B5630;
      5632: goto B5632;
      5634: goto B5634;
      5638: goto B5638;
      5639: goto B5639;
      5641: goto B5641;
      5643: goto B5643;
      5647: goto B5647;
      5649: goto B5649;
      5651: goto B5651;
      5655: goto B5655;
      5657: goto B5657;
      5659: goto B5659;
      5663: goto B5663;
      5665: goto B5665;
      5667: goto B5667;
      5671: goto B5671;
      5673: goto B5673;
    else D.Trap('invalid continuation') end;
  B5573:
    D.Reserve(2);
    v1 := D.Pool()+269;
    D.Words[D.Check(D.Frame^+5)] := v1;
    begin D.Step(5579); goto B5579 end;
  B5579:
    v1 := D.Words[D.Global(11)];
    D.ResultWord(v1);
    PC := 5583;
    D.Invoke(D.Target(9),51);
    Exit;
  B5583:
    v1 := D.Words[D.Global(11)];
    D.ResultWord(v1);
    PC := 5587;
    D.Invoke(D.Target(9),52);
    Exit;
  B5587:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5604); goto B5604 end else begin D.Step(5590); goto B5590 end;
  B5590:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 5594;
    D.Enter(23,D.Frame^);
    Exit;
  B5594:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5579); goto B5579 end else begin D.Step(5596); goto B5596 end;
  B5596:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 5598;
    D.Enter(13,D.Frame^);
    Exit;
  B5598:
    v1 := D.Words[D.Global(10)];
    D.ResultWord(v1);
    PC := 5602;
    D.Invoke(D.Target(9),55);
    Exit;
  B5602:
    begin D.Step(5579); goto B5579 end;
  B5604:
    v1 := D.Words[D.Global(11)];
    D.ResultWord(v1);
    PC := 5608;
    D.Invoke(D.Target(9),56);
    Exit;
  B5608:
    v1 := D.Argument();
    v2 := Ord((v1>=0) and (v1<=6));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(5673); goto B5673 end else begin D.Step(5613); goto B5613 end;
  B5613:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B5616:
    PC := 5617;
    D.Enter(12,D.Frame^);
    Exit;
  B5617:
    v1 := D.Words[D.Global(11)];
    D.ResultWord(v1);
    PC := 5621;
    D.Invoke(D.Target(9),55);
    Exit;
  B5621:
    begin D.Step(5579); goto B5579 end;
  B5623:
    PC := 5625;
    D.Enter(28,D.Frame^);
    Exit;
  B5625:
    v1 := D.Words[D.Global(11)];
    D.ResultWord(v1);
    PC := 5629;
    D.Invoke(D.Target(9),55);
    Exit;
  B5629:
    PC := 5630;
    D.Enter(9,D.Frame^);
    Exit;
  B5630:
    begin D.Step(5579); goto B5579 end;
  B5632:
    PC := 5634;
    D.Enter(29,D.Frame^);
    Exit;
  B5634:
    v1 := D.Words[D.Global(11)];
    D.ResultWord(v1);
    PC := 5638;
    D.Invoke(D.Target(9),55);
    Exit;
  B5638:
    PC := 5639;
    D.Enter(9,D.Frame^);
    Exit;
  B5639:
    begin D.Step(5579); goto B5579 end;
  B5641:
    PC := 5643;
    D.Enter(33,D.Frame^);
    Exit;
  B5643:
    v1 := D.Words[D.Global(11)];
    D.ResultWord(v1);
    PC := 5647;
    D.Invoke(D.Target(9),55);
    Exit;
  B5647:
    begin D.Step(5579); goto B5579 end;
  B5649:
    PC := 5651;
    D.Enter(34,D.Frame^);
    Exit;
  B5651:
    v1 := D.Words[D.Global(11)];
    D.ResultWord(v1);
    PC := 5655;
    D.Invoke(D.Target(9),55);
    Exit;
  B5655:
    begin D.Step(5579); goto B5579 end;
  B5657:
    PC := 5659;
    D.Enter(35,D.Frame^);
    Exit;
  B5659:
    v1 := D.Words[D.Global(11)];
    D.ResultWord(v1);
    PC := 5663;
    D.Invoke(D.Target(9),55);
    Exit;
  B5663:
    begin D.Step(5579); goto B5579 end;
  B5665:
    PC := 5667;
    D.Enter(24,D.Frame^);
    Exit;
  B5667:
    v1 := D.Words[D.Global(11)];
    D.ResultWord(v1);
    PC := 5671;
    D.Invoke(D.Target(9),55);
    Exit;
  B5671:
    begin D.Step(5579); goto B5579 end;
  B5673:
    v1 := D.Argument();
    begin D.Step(5579); goto B5579 end;
  end;
  procedure Routine37;
  label B5676, B5743, B5751, B5773, B5779, B5797, B5808;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      5676: goto B5676;
      5743: goto B5743;
      5751: goto B5751;
      5773: goto B5773;
      5779: goto B5779;
      5797: goto B5797;
      5808: goto B5808;
    else D.Trap('invalid continuation') end;
  B5676:
    D.Reserve(5);
    v1 := D.Reserve(10);
    D.Words[D.Check(D.Frame^+5)] := v1;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v2 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Reserve(3);
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Reserve(7);
    v5 := D.Global(10);
    D.Words[D.Check(Int64(v4)+0)] := v5;
    D.Words[D.Check(Int64(v4)+1)] := 16;
    D.Words[D.Check(Int64(v4)+2)] := 16;
    D.Words[D.Check(Int64(v4)+3)] := 20;
    D.Words[D.Check(Int64(v4)+4)] := 20;
    D.Words[D.Check(Int64(v4)+5)] := 18;
    D.Words[D.Check(Int64(v4)+6)] := 18;
    v6 := D.Pool()+276;
    D.ResultWord(16);
    D.ResultWord(v6);
    D.ResultWord(17);
    D.SaveValues();
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Global(7)];
    D.Words[D.Check(Int64(v7)+0)] := v8;
    v9 := D.Words[D.Global(4)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    D.Words[D.Check(Int64(v7)+1)] := v10;
    v11 := D.Words[D.Global(4)];
    v12 := D.Words[D.Check(Int64(v11)+1)];
    D.Words[D.Check(Int64(v7)+2)] := v12;
    D.RestoreValues(v7);
    D.ResultWord(2);
    PC := 5743;
    D.Invoke(D.Target(9),45);
    Exit;
  B5743:
    D.Release(10);
    v1 := D.Words[D.Global(10)];
    v2 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5751;
    D.Invoke(D.Target(9),63);
    Exit;
  B5751:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v2) + (15));
    D.ForwardWords(v1,v3,10);
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.ExternalWord(D.Target(9),10);
    D.Words[D.Check(Int64(v4)+2)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v6)+3)] := 0;
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v7)+0)] := 3;
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+8)] := 255;
    begin D.Step(5773); goto B5773 end;
  B5773:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5779;
    D.Invoke(D.Target(9),64);
    Exit;
  B5779:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v4) + (3));
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := LongInt(Int64(v7) + (2));
    v9 := D.ExternalWord(D.Target(9),17);
    v10 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v5);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    PC := 5797;
    D.Invoke(D.Target(6),51);
    Exit;
  B5797:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(5773); goto B5773 end else begin D.Step(5808); goto B5808 end;
  B5808:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine38;
  label B5809, B5859, B5867, B5890, B5922, B5930, B5962, B5970, B6002, B6010, B6042, B6050, B6082, B6090, B6122, B6130, B6162;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      5809: goto B5809;
      5859: goto B5859;
      5867: goto B5867;
      5890: goto B5890;
      5922: goto B5922;
      5930: goto B5930;
      5962: goto B5962;
      5970: goto B5970;
      6002: goto B6002;
      6010: goto B6010;
      6042: goto B6042;
      6050: goto B6050;
      6082: goto B6082;
      6090: goto B6090;
      6122: goto B6122;
      6130: goto B6130;
      6162: goto B6162;
    else D.Trap('invalid continuation') end;
  B5809:
    D.Reserve(4);
    v1 := D.Reserve(10);
    D.Words[D.Check(D.Frame^+5)] := v1;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v2 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Reserve(7);
    v4 := D.Global(11);
    D.Words[D.Check(Int64(v3)+0)] := v4;
    D.Words[D.Check(Int64(v3)+1)] := 1;
    D.Words[D.Check(Int64(v3)+2)] := 7;
    D.Words[D.Check(Int64(v3)+3)] := 330;
    D.Words[D.Check(Int64(v3)+4)] := 182;
    D.Words[D.Check(Int64(v3)+5)] := 120;
    D.Words[D.Check(Int64(v3)+6)] := 18;
    v5 := D.Pool()+281;
    v6 := -(1);
    D.ResultWord(20);
    D.ResultWord(v5);
    D.ResultWord(10);
    D.ResultWord(2147483520);
    D.ResultWord(v6);
    PC := 5859;
    D.Invoke(D.Target(9),45);
    Exit;
  B5859:
    D.Release(7);
    v1 := D.Words[D.Global(11)];
    v2 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5867;
    D.Invoke(D.Target(9),63);
    Exit;
  B5867:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v2) + (15));
    D.ForwardWords(v1,v3,10);
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.ExternalWord(D.Target(9),10);
    D.Words[D.Check(Int64(v4)+2)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v6)+3)] := 0;
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v7)+0)] := 3;
    v8 := D.Words[D.Global(11)];
    v9 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v8);
    D.ResultWord(0);
    D.ResultWord(v9);
    PC := 5890;
    D.Invoke(D.Target(9),64);
    Exit;
  B5890:
    v1 := D.Reserve(4);
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := LongInt(Int64(v5) + (3));
    D.Words[D.Check(Int64(v1)+2)] := v6;
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    v9 := LongInt(Int64(v8) + (2));
    D.Words[D.Check(Int64(v1)+3)] := v9;
    v10 := D.ExternalWord(D.Target(9),17);
    v11 := D.Pool()+284;
    v12 := -(1);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(6);
    D.ResultWord(2147483520);
    D.ResultWord(v12);
    PC := 5922;
    D.Invoke(D.Target(6),47);
    Exit;
  B5922:
    D.Release(4);
    v1 := D.Words[D.Global(11)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(v2);
    PC := 5930;
    D.Invoke(D.Target(9),64);
    Exit;
  B5930:
    v1 := D.Reserve(4);
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := LongInt(Int64(v5) + (3));
    D.Words[D.Check(Int64(v1)+2)] := v6;
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    v9 := LongInt(Int64(v8) + (2));
    D.Words[D.Check(Int64(v1)+3)] := v9;
    v10 := D.ExternalWord(D.Target(9),17);
    v11 := D.Pool()+286;
    v12 := -(1);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(6);
    D.ResultWord(2147483520);
    D.ResultWord(v12);
    PC := 5962;
    D.Invoke(D.Target(6),47);
    Exit;
  B5962:
    D.Release(4);
    v1 := D.Words[D.Global(11)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(v2);
    PC := 5970;
    D.Invoke(D.Target(9),64);
    Exit;
  B5970:
    v1 := D.Reserve(4);
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := LongInt(Int64(v5) + (3));
    D.Words[D.Check(Int64(v1)+2)] := v6;
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    v9 := LongInt(Int64(v8) + (2));
    D.Words[D.Check(Int64(v1)+3)] := v9;
    v10 := D.ExternalWord(D.Target(9),17);
    v11 := D.Pool()+288;
    v12 := -(1);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(7);
    D.ResultWord(2147483520);
    D.ResultWord(v12);
    PC := 6002;
    D.Invoke(D.Target(6),47);
    Exit;
  B6002:
    D.Release(4);
    v1 := D.Words[D.Global(11)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(v2);
    PC := 6010;
    D.Invoke(D.Target(9),64);
    Exit;
  B6010:
    v1 := D.Reserve(4);
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := LongInt(Int64(v5) + (3));
    D.Words[D.Check(Int64(v1)+2)] := v6;
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    v9 := LongInt(Int64(v8) + (2));
    D.Words[D.Check(Int64(v1)+3)] := v9;
    v10 := D.ExternalWord(D.Target(9),17);
    v11 := D.Pool()+290;
    v12 := -(1);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(9);
    D.ResultWord(2147483520);
    D.ResultWord(v12);
    PC := 6042;
    D.Invoke(D.Target(6),47);
    Exit;
  B6042:
    D.Release(4);
    v1 := D.Words[D.Global(11)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    PC := 6050;
    D.Invoke(D.Target(9),64);
    Exit;
  B6050:
    v1 := D.Reserve(4);
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := LongInt(Int64(v5) + (3));
    D.Words[D.Check(Int64(v1)+2)] := v6;
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    v9 := LongInt(Int64(v8) + (2));
    D.Words[D.Check(Int64(v1)+3)] := v9;
    v10 := D.ExternalWord(D.Target(9),17);
    v11 := D.Pool()+293;
    v12 := -(1);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(7);
    D.ResultWord(2147483520);
    D.ResultWord(v12);
    PC := 6082;
    D.Invoke(D.Target(6),47);
    Exit;
  B6082:
    D.Release(4);
    v1 := D.Words[D.Global(11)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(v2);
    PC := 6090;
    D.Invoke(D.Target(9),64);
    Exit;
  B6090:
    v1 := D.Reserve(4);
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := LongInt(Int64(v5) + (3));
    D.Words[D.Check(Int64(v1)+2)] := v6;
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    v9 := LongInt(Int64(v8) + (2));
    D.Words[D.Check(Int64(v1)+3)] := v9;
    v10 := D.ExternalWord(D.Target(9),17);
    v11 := D.Pool()+295;
    v12 := -(1);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(10);
    D.ResultWord(2147483520);
    D.ResultWord(v12);
    PC := 6122;
    D.Invoke(D.Target(6),47);
    Exit;
  B6122:
    D.Release(4);
    v1 := D.Words[D.Global(11)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(v2);
    PC := 6130;
    D.Invoke(D.Target(9),64);
    Exit;
  B6130:
    v1 := D.Reserve(4);
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := LongInt(Int64(v5) + (3));
    D.Words[D.Check(Int64(v1)+2)] := v6;
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    v9 := LongInt(Int64(v8) + (2));
    D.Words[D.Check(Int64(v1)+3)] := v9;
    v10 := D.ExternalWord(D.Target(9),17);
    v11 := D.Pool()+298;
    v12 := -(1);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(5);
    D.ResultWord(2147483520);
    D.ResultWord(v12);
    PC := 6162;
    D.Invoke(D.Target(6),47);
    Exit;
  B6162:
    D.Release(4);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine39;
  label B6165, B6178, B6184, B6187, B6196, B6202, B6205, B6215, B6223, B6261, B6314, B6343, B6373, B6403, B6433, B6462, B6491, B6520, B6549, B6584, B6615, B6646, B6677, B6707, B6737, B6768, B6799, B6829, B6859, B6889;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19: LongInt;
  begin
    case PC of
      6165: goto B6165;
      6178: goto B6178;
      6184: goto B6184;
      6187: goto B6187;
      6196: goto B6196;
      6202: goto B6202;
      6205: goto B6205;
      6215: goto B6215;
      6223: goto B6223;
      6261: goto B6261;
      6314: goto B6314;
      6343: goto B6343;
      6373: goto B6373;
      6403: goto B6403;
      6433: goto B6433;
      6462: goto B6462;
      6491: goto B6491;
      6520: goto B6520;
      6549: goto B6549;
      6584: goto B6584;
      6615: goto B6615;
      6646: goto B6646;
      6677: goto B6677;
      6707: goto B6707;
      6737: goto B6737;
      6768: goto B6768;
      6799: goto B6799;
      6829: goto B6829;
      6859: goto B6859;
      6889: goto B6889;
    else D.Trap('invalid continuation') end;
  B6165:
    D.Reserve(2);
    v1 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(10);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Global(15);
    D.ResultWord(v3);
    PC := 6178;
    D.Invoke(D.Target(6),1);
    Exit;
  B6178:
    v1 := D.ExternalWord(D.Target(6),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6187); goto B6187 end else begin D.Step(6184); goto B6184 end;
  B6184:
    D.Trap('TRAP 72');
    Exit;
  B6187:
    v1 := D.Words[D.Global(15)];
    D.ResultWord(v1);
    D.ResultWord(320);
    D.ResultWord(180);
    PC := 6196;
    D.Invoke(D.Target(6),6);
    Exit;
  B6196:
    v1 := D.ExternalWord(D.Target(6),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6205); goto B6205 end else begin D.Step(6202); goto B6202 end;
  B6202:
    D.Trap('TRAP 72');
    Exit;
  B6205:
    v1 := D.Words[D.Global(15)];
    v2 := D.Words[D.Global(15)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := D.Words[D.Global(15)];
    v5 := D.Words[D.Check(Int64(v4)+3)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 6215;
    D.Invoke(D.Target(6),8);
    Exit;
  B6215:
    v1 := D.Words[D.Global(15)];
    D.ResultWord(v1);
    D.ResultWord(80);
    D.ResultWord(100);
    PC := 6223;
    D.Invoke(D.Target(6),5);
    Exit;
  B6223:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(15)];
    v3 := D.Words[D.Check(Int64(v2)+19)];
    v4 := LongInt(Int64(v3) + (2));
    D.Words[D.Check(Int64(v1)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Global(15)];
    v7 := D.Words[D.Check(Int64(v6)+20)];
    v8 := LongInt(Int64(v7) + (2));
    D.Words[D.Check(Int64(v5)+1)] := v8;
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Global(15)];
    v11 := D.Words[D.Check(Int64(v10)+21)];
    v12 := LongInt(Int64(v11) - (4));
    D.Words[D.Check(Int64(v9)+2)] := v12;
    v13 := D.Words[D.Check(D.Frame^+4)];
    v14 := D.Words[D.Global(15)];
    v15 := D.Words[D.Check(Int64(v14)+22)];
    v16 := LongInt(Int64(v15) - (4));
    D.Words[D.Check(Int64(v13)+3)] := v16;
    v17 := D.Words[D.Global(15)];
    v18 := D.Check(Int64(v17)+19);
    v19 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v17);
    D.ResultWord(v18);
    D.ResultWord(v19);
    D.ResultWord(1);
    D.ResultWord(0);
    PC := 6261;
    D.Invoke(D.Target(9),3);
    Exit;
  B6261:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(15)];
    v3 := LongInt(Int64(v2) + (15));
    D.ForwardWords(v1,v3,10);
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v4) + (4));
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ForwardWords(v5,v6,4);
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v7)+0)] := 0;
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.ExternalWord(D.Target(9),10);
    D.Words[D.Check(Int64(v8)+3)] := v9;
    v10 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v10)+1)] := 15;
    v11 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v11)+2)] := 4;
    v12 := D.Reserve(4);
    v13 := D.Words[D.Global(15)];
    D.Words[D.Check(Int64(v12)+0)] := v13;
    v14 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v12)+1)] := v14;
    D.Words[D.Check(Int64(v12)+2)] := 10;
    D.Words[D.Check(Int64(v12)+3)] := 145;
    v15 := D.ExternalWord(D.Target(9),17);
    v16 := D.Pool()+300;
    v17 := -(1);
    D.ResultWord(v15);
    D.ResultWord(v16);
    D.ResultWord(3);
    D.ResultWord(2147483520);
    D.ResultWord(v17);
    PC := 6314;
    D.Invoke(D.Target(6),47);
    Exit;
  B6314:
    D.Release(4);
    v1 := D.Reserve(4);
    v2 := D.Words[D.Global(15)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    D.Words[D.Check(Int64(v1)+2)] := 10;
    D.Words[D.Check(Int64(v1)+3)] := 130;
    v4 := D.ExternalWord(D.Target(9),17);
    v5 := D.Pool()+301;
    v6 := -(1);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(8);
    D.ResultWord(2147483520);
    D.ResultWord(v6);
    PC := 6343;
    D.Invoke(D.Target(6),47);
    Exit;
  B6343:
    D.Release(4);
    v1 := D.Reserve(4);
    v2 := D.Words[D.Global(15)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    D.Words[D.Check(Int64(v1)+2)] := 10;
    D.Words[D.Check(Int64(v1)+3)] := 115;
    v4 := D.ExternalWord(D.Target(9),17);
    v5 := D.Pool()+304;
    v6 := -(1);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(20);
    D.ResultWord(2147483520);
    D.ResultWord(v6);
    PC := 6373;
    D.Invoke(D.Target(6),47);
    Exit;
  B6373:
    D.Release(4);
    v1 := D.Reserve(4);
    v2 := D.Words[D.Global(15)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    D.Words[D.Check(Int64(v1)+2)] := 10;
    D.Words[D.Check(Int64(v1)+3)] := 100;
    v4 := D.ExternalWord(D.Target(9),17);
    v5 := D.Pool()+310;
    v6 := -(1);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(18);
    D.ResultWord(2147483520);
    D.ResultWord(v6);
    PC := 6403;
    D.Invoke(D.Target(6),47);
    Exit;
  B6403:
    D.Release(4);
    v1 := D.Reserve(4);
    v2 := D.Words[D.Global(15)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    D.Words[D.Check(Int64(v1)+2)] := 10;
    D.Words[D.Check(Int64(v1)+3)] := 85;
    v4 := D.ExternalWord(D.Target(9),17);
    v5 := D.Pool()+315;
    v6 := -(1);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(18);
    D.ResultWord(2147483520);
    D.ResultWord(v6);
    PC := 6433;
    D.Invoke(D.Target(6),47);
    Exit;
  B6433:
    D.Release(4);
    v1 := D.Reserve(4);
    v2 := D.Words[D.Global(15)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    D.Words[D.Check(Int64(v1)+2)] := 10;
    D.Words[D.Check(Int64(v1)+3)] := 70;
    v4 := D.ExternalWord(D.Target(9),17);
    v5 := D.Pool()+320;
    v6 := -(1);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(1);
    D.ResultWord(2147483520);
    D.ResultWord(v6);
    PC := 6462;
    D.Invoke(D.Target(6),47);
    Exit;
  B6462:
    D.Release(4);
    v1 := D.Reserve(4);
    v2 := D.Words[D.Global(15)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    D.Words[D.Check(Int64(v1)+2)] := 10;
    D.Words[D.Check(Int64(v1)+3)] := 55;
    v4 := D.ExternalWord(D.Target(9),17);
    v5 := D.Pool()+321;
    v6 := -(1);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(1);
    D.ResultWord(2147483520);
    D.ResultWord(v6);
    PC := 6491;
    D.Invoke(D.Target(6),47);
    Exit;
  B6491:
    D.Release(4);
    v1 := D.Reserve(4);
    v2 := D.Words[D.Global(15)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    D.Words[D.Check(Int64(v1)+2)] := 10;
    D.Words[D.Check(Int64(v1)+3)] := 40;
    v4 := D.ExternalWord(D.Target(9),17);
    v5 := D.Pool()+322;
    v6 := -(1);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(3);
    D.ResultWord(2147483520);
    D.ResultWord(v6);
    PC := 6520;
    D.Invoke(D.Target(6),47);
    Exit;
  B6520:
    D.Release(4);
    v1 := D.Reserve(4);
    v2 := D.Words[D.Global(15)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    D.Words[D.Check(Int64(v1)+2)] := 10;
    D.Words[D.Check(Int64(v1)+3)] := 25;
    v4 := D.ExternalWord(D.Target(9),17);
    v5 := D.Pool()+323;
    v6 := -(1);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(3);
    D.ResultWord(2147483520);
    D.ResultWord(v6);
    PC := 6549;
    D.Invoke(D.Target(6),47);
    Exit;
  B6549:
    D.Release(4);
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.ExternalWord(D.Target(9),8);
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Reserve(4);
    v4 := D.Words[D.Global(15)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+1)] := v5;
    D.Words[D.Check(Int64(v3)+2)] := 150;
    D.Words[D.Check(Int64(v3)+3)] := 160;
    v6 := D.ExternalWord(D.Target(9),17);
    v7 := D.Pool()+324;
    v8 := -(1);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(4);
    D.ResultWord(2147483520);
    D.ResultWord(v8);
    PC := 6584;
    D.Invoke(D.Target(6),47);
    Exit;
  B6584:
    D.Release(4);
    v1 := D.Reserve(4);
    v2 := D.Words[D.Global(15)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    D.Words[D.Check(Int64(v1)+2)] := 140;
    D.Words[D.Check(Int64(v1)+3)] := 145;
    v4 := D.ExternalWord(D.Target(9),17);
    v5 := D.Pool()+326;
    v6 := -(1);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v6);
    PC := 6615;
    D.Invoke(D.Target(6),47);
    Exit;
  B6615:
    D.Release(4);
    v1 := D.Reserve(4);
    v2 := D.Words[D.Global(15)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    D.Words[D.Check(Int64(v1)+2)] := 140;
    D.Words[D.Check(Int64(v1)+3)] := 130;
    v4 := D.ExternalWord(D.Target(9),17);
    v5 := D.Pool()+331;
    v6 := -(1);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(18);
    D.ResultWord(2147483520);
    D.ResultWord(v6);
    PC := 6646;
    D.Invoke(D.Target(6),47);
    Exit;
  B6646:
    D.Release(4);
    v1 := D.Reserve(4);
    v2 := D.Words[D.Global(15)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    D.Words[D.Check(Int64(v1)+2)] := 140;
    D.Words[D.Check(Int64(v1)+3)] := 115;
    v4 := D.ExternalWord(D.Target(9),17);
    v5 := D.Pool()+336;
    v6 := -(1);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(18);
    D.ResultWord(2147483520);
    D.ResultWord(v6);
    PC := 6677;
    D.Invoke(D.Target(6),47);
    Exit;
  B6677:
    D.Release(4);
    v1 := D.Reserve(4);
    v2 := D.Words[D.Global(15)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    D.Words[D.Check(Int64(v1)+2)] := 140;
    D.Words[D.Check(Int64(v1)+3)] := 100;
    v4 := D.ExternalWord(D.Target(9),17);
    v5 := D.Pool()+341;
    v6 := -(1);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(14);
    D.ResultWord(2147483520);
    D.ResultWord(v6);
    PC := 6707;
    D.Invoke(D.Target(6),47);
    Exit;
  B6707:
    D.Release(4);
    v1 := D.Reserve(4);
    v2 := D.Words[D.Global(15)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    D.Words[D.Check(Int64(v1)+2)] := 140;
    D.Words[D.Check(Int64(v1)+3)] := 85;
    v4 := D.ExternalWord(D.Target(9),17);
    v5 := D.Pool()+345;
    v6 := -(1);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(12);
    D.ResultWord(2147483520);
    D.ResultWord(v6);
    PC := 6737;
    D.Invoke(D.Target(6),47);
    Exit;
  B6737:
    D.Release(4);
    v1 := D.Reserve(4);
    v2 := D.Words[D.Global(15)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    D.Words[D.Check(Int64(v1)+2)] := 140;
    D.Words[D.Check(Int64(v1)+3)] := 70;
    v4 := D.ExternalWord(D.Target(9),17);
    v5 := D.Pool()+349;
    v6 := -(1);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(19);
    D.ResultWord(2147483520);
    D.ResultWord(v6);
    PC := 6768;
    D.Invoke(D.Target(6),47);
    Exit;
  B6768:
    D.Release(4);
    v1 := D.Reserve(4);
    v2 := D.Words[D.Global(15)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    D.Words[D.Check(Int64(v1)+2)] := 140;
    D.Words[D.Check(Int64(v1)+3)] := 55;
    v4 := D.ExternalWord(D.Target(9),17);
    v5 := D.Pool()+354;
    v6 := -(1);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(19);
    D.ResultWord(2147483520);
    D.ResultWord(v6);
    PC := 6799;
    D.Invoke(D.Target(6),47);
    Exit;
  B6799:
    D.Release(4);
    v1 := D.Reserve(4);
    v2 := D.Words[D.Global(15)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    D.Words[D.Check(Int64(v1)+2)] := 140;
    D.Words[D.Check(Int64(v1)+3)] := 40;
    v4 := D.ExternalWord(D.Target(9),17);
    v5 := D.Pool()+359;
    v6 := -(1);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(8);
    D.ResultWord(2147483520);
    D.ResultWord(v6);
    PC := 6829;
    D.Invoke(D.Target(6),47);
    Exit;
  B6829:
    D.Release(4);
    v1 := D.Reserve(4);
    v2 := D.Words[D.Global(15)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    D.Words[D.Check(Int64(v1)+2)] := 140;
    D.Words[D.Check(Int64(v1)+3)] := 25;
    v4 := D.ExternalWord(D.Target(9),17);
    v5 := D.Pool()+362;
    v6 := -(1);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(11);
    D.ResultWord(2147483520);
    D.ResultWord(v6);
    PC := 6859;
    D.Invoke(D.Target(6),47);
    Exit;
  B6859:
    D.Release(4);
    v1 := D.Reserve(4);
    v2 := D.Words[D.Global(15)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    D.Words[D.Check(Int64(v1)+2)] := 50;
    D.Words[D.Check(Int64(v1)+3)] := 10;
    v4 := D.ExternalWord(D.Target(9),17);
    v5 := D.Pool()+365;
    v6 := -(1);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(25);
    D.ResultWord(2147483520);
    D.ResultWord(v6);
    PC := 6889;
    D.Invoke(D.Target(6),47);
    Exit;
  B6889:
    D.Release(4);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B6892, B6917, B6962, B6963, B6991, B6992, B6997, B6998, B7000, B7002, B7004, B7041, B7047, B7051, B7055, B7059, B7072, B7074, B7075, B7083, B7086, B7088;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      6892: goto B6892;
      6917: goto B6917;
      6962: goto B6962;
      6963: goto B6963;
      6991: goto B6991;
      6992: goto B6992;
      6997: goto B6997;
      6998: goto B6998;
      7000: goto B7000;
      7002: goto B7002;
      7004: goto B7004;
      7041: goto B7041;
      7047: goto B7047;
      7051: goto B7051;
      7055: goto B7055;
      7059: goto B7059;
      7072: goto B7072;
      7074: goto B7074;
      7075: goto B7075;
      7083: goto B7083;
      7086: goto B7086;
      7088: goto B7088;
    else D.Trap('invalid continuation') end;
  B6892:
    D.Words[D.Global(2)] := 2147483520;
    v1 := -(1);
    D.Words[D.Global(3)] := v1;
    D.Words[D.Global(10)] := 2147483520;
    D.Words[D.Global(11)] := 2147483520;
    D.Words[D.Global(12)] := 2147483520;
    D.Words[D.Global(13)] := 2147483520;
    D.Words[D.Global(15)] := 2147483520;
    D.Words[D.Global(16)] := 2147483520;
    D.Words[D.Global(17)] := 0;
    D.Words[D.Global(19)] := 255;
    begin D.Step(6917); goto B6917 end;
  B6917:
    v1 := D.Words[D.Global(4)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Global(17)];
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := LongInt(Int64(v3) + (v3));
    v5 := LongInt(Int64(v2) + (v4));
    v6 := LongInt(Int64(v5) + (1));
    v7 := -(1);
    D.Words[D.Check(Int64(v6)+0)] := v7;
    D.Words[D.Check(Int64(v5)+0)] := 2147483520;
    v8 := D.Words[D.Global(4)];
    v9 := LongInt(Int64(v8) + (514));
    v10 := D.Words[D.Global(17)];
    if (v10<0) or (v10>255) then D.Trap('range');
    D.Words[D.Check(Int64(v9)+(v10))] := 0;
    v11 := D.Words[D.Global(17)];
    v12 := LongInt(Int64(v11) + (1));
    D.Words[D.Global(17)] := v12;
    v13 := D.Words[D.Global(19)];
    v14 := Ord(v12 > v13);
    if v14=0 then begin D.Step(6917); goto B6917 end else begin D.Step(6962); goto B6962 end;
  B6962:
    PC := 6963;
    D.Enter(1,D.Frame^);
    Exit;
  B6963:
    v1 := -(1);
    D.Words[D.Global(5)] := v1;
    v2 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v2)+0)] := 1;
    v3 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v3)+1)] := 1;
    D.Words[D.Global(9)] := 6;
    v4 := D.Words[D.Global(6)];
    v5 := D.Pool()+372;
    v6 := D.Words[D.Check(Int64(v5)+0)];
    D.Words[D.Check(Int64(v4)+0)] := v6;
    v7 := D.Words[D.Global(7)];
    v8 := D.Pool()+373;
    v9 := D.Words[D.Check(Int64(v8)+0)];
    D.Words[D.Check(Int64(v7)+0)] := v9;
    v10 := D.Global(13);
    D.ResultWord(v10);
    PC := 6991;
    D.Invoke(D.Target(6),1);
    Exit;
  B6991:
    PC := 6992;
    D.Enter(8,D.Frame^);
    Exit;
  B6992:
    v1 := D.Global(12);
    D.ResultWord(v1);
    PC := 6997;
    D.Invoke(D.Target(6),1);
    Exit;
  B6997:
    PC := 6998;
    D.Enter(9,D.Frame^);
    Exit;
  B6998:
    PC := 7000;
    D.Enter(37,D.Frame^);
    Exit;
  B7000:
    PC := 7002;
    D.Enter(39,D.Frame^);
    Exit;
  B7002:
    PC := 7004;
    D.Enter(38,D.Frame^);
    Exit;
  B7004:
    v1 := D.Reserve(6);
    v2 := D.Global(16);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.Words[D.Check(Int64(v1)+1)] := 340;
    D.Words[D.Check(Int64(v1)+2)] := 130;
    D.Words[D.Check(Int64(v1)+3)] := 100;
    D.Words[D.Check(Int64(v1)+4)] := 120;
    D.Words[D.Check(Int64(v1)+5)] := 0;
    v3 := D.Pool()+374;
    v4 := D.Pool()+375;
    D.ResultWord(v3);
    D.ResultWord(1);
    D.ResultWord(v4);
    D.ResultWord(5);
    D.ResultWord(3);
    PC := 7041;
    D.Invoke(D.Target(9),32);
    Exit;
  B7041:
    D.Release(6);
    v1 := D.Words[D.Global(13)];
    D.ResultWord(v1);
    PC := 7047;
    D.Invoke(D.Target(6),3);
    Exit;
  B7047:
    v1 := D.Words[D.Global(11)];
    D.ResultWord(v1);
    PC := 7051;
    D.Invoke(D.Target(9),49);
    Exit;
  B7051:
    v1 := D.Words[D.Global(10)];
    D.ResultWord(v1);
    PC := 7055;
    D.Invoke(D.Target(9),49);
    Exit;
  B7055:
    v1 := D.Words[D.Global(12)];
    D.ResultWord(v1);
    PC := 7059;
    D.Invoke(D.Target(6),3);
    Exit;
  B7059:
    D.Words[D.Global(8)] := 1701079412;
    v1 := D.ExternalWord(D.Target(1),3);
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(7086); goto B7086 end else begin D.Step(7072); goto B7072 end;
  B7072:
    PC := 7074;
    D.Enter(28,D.Frame^);
    Exit;
  B7074:
    PC := 7075;
    D.Enter(9,D.Frame^);
    Exit;
  B7075:
    v1 := D.Words[D.Global(7)];
    v2 := D.Pool()+377;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(7086); goto B7086 end else begin D.Step(7083); goto B7083 end;
  B7083:
    D.ResultWord(65);
    PC := 7086;
    D.Enter(13,D.Frame^);
    Exit;
  B7086:
    PC := 7088;
    D.Enter(36,D.Frame^);
    Exit;
  B7088:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    160..193: Routine1;
    194..275: Routine2;
    279..279: Routine3;
    324..324: Routine4;
    362..431: Routine5;
    437..489: Routine6;
    490..525: Routine7;
    528..928: Routine8;
    931..1228: Routine9;
    1229..1332: Routine10;
    1335..1354: Routine11;
    1355..1435: Routine14;
    1436..1539: Routine15;
    1540..1619: Routine17;
    1621..2051: Routine16;
    2052..2075: Routine18;
    2078..2428: Routine19;
    2437..2485: Routine20;
    2488..2613: Routine21;
    2614..2738: Routine22;
    2739..3195: Routine13;
    3196..3253: Routine23;
    3255..3306: Routine24;
    3307..3348: Routine25;
    3352..3393: Routine26;
    3394..3434: Routine27;
    3435..3724: Routine12;
    3727..4093: Routine28;
    4094..4180: Routine30;
    4182..4308: Routine29;
    4309..4523: Routine32;
    4524..5072: Routine31;
    5087..5148: Routine33;
    5149..5364: Routine34;
    5365..5572: Routine35;
    5573..5673: Routine36;
    5676..5808: Routine37;
    5809..6162: Routine38;
    6165..6889: Routine39;
    6892..7088: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

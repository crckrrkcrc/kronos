unit ExAot316_inVars;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from m86o/inVars.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init316(var Image: TCodeModule);
procedure Run316(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init316(var Image: TCodeModule);
  const DataBytes: array[0..1435] of Byte = (
    105,110,86,97,114,115,0,0,112,97,110,105,99,58,32,101,114,114,111,114,32,105,110,32,99,111,109,112,105,108,101,114,
    0,0,0,0,114,97,110,103,101,32,99,104,101,99,107,32,101,114,114,111,114,0,0,0,65,68,82,58,32,105,108,108,
    101,103,97,108,32,112,97,114,97,109,101,116,101,114,0,0,117,110,114,101,97,108,105,122,101,100,0,0,120,1,0,0,
    124,1,0,0,83,73,71,78,58,32,105,108,108,101,103,97,108,32,116,121,112,101,0,0,77,3,0,0,108,3,0,0,
    69,3,0,0,108,3,0,0,108,3,0,0,108,3,0,0,108,3,0,0,14,3,0,0,47,3,0,0,51,3,0,0,
    25,3,0,0,36,3,0,0,53,3,0,0,108,3,0,0,49,3,0,0,85,3,0,0,59,3,0,0,63,3,0,0,
    65,3,0,0,81,3,0,0,87,3,0,0,61,3,0,0,67,3,0,0,83,3,0,0,55,3,0,0,57,3,0,0,
    108,3,0,0,108,3,0,0,108,3,0,0,108,3,0,0,108,3,0,0,108,3,0,0,101,3,0,0,108,3,0,0,
    108,3,0,0,108,3,0,0,108,3,0,0,108,3,0,0,105,3,0,0,108,3,0,0,108,3,0,0,108,3,0,0,
    108,3,0,0,108,3,0,0,108,3,0,0,108,3,0,0,108,3,0,0,108,3,0,0,108,3,0,0,108,3,0,0,
    108,3,0,0,108,3,0,0,108,3,0,0,108,3,0,0,108,3,0,0,108,3,0,0,108,3,0,0,108,3,0,0,
    108,3,0,0,108,3,0,0,108,3,0,0,93,3,0,0,89,3,0,0,108,3,0,0,108,3,0,0,108,3,0,0,
    97,3,0,0,73,3,0,0,168,3,0,0,172,3,0,0,170,3,0,0,174,3,0,0,190,3,0,0,196,3,0,0,
    198,3,0,0,200,3,0,0,228,3,0,0,228,3,0,0,228,3,0,0,228,3,0,0,228,3,0,0,202,3,0,0,
    209,3,0,0,216,3,0,0,228,3,0,0,223,3,0,0,225,3,0,0,77,73,78,58,32,105,108,108,101,103,97,108,
    32,116,121,112,101,0,0,0,42,4,0,0,126,4,0,0,126,4,0,0,126,4,0,0,126,4,0,0,108,4,0,0,
    72,4,0,0,121,4,0,0,82,4,0,0,95,4,0,0,76,4,0,0,126,4,0,0,126,4,0,0,126,4,0,0,
    126,4,0,0,126,4,0,0,126,4,0,0,126,4,0,0,126,4,0,0,126,4,0,0,126,4,0,0,126,4,0,0,
    126,4,0,0,126,4,0,0,126,4,0,0,126,4,0,0,126,4,0,0,126,4,0,0,126,4,0,0,126,4,0,0,
    126,4,0,0,126,4,0,0,126,4,0,0,126,4,0,0,126,4,0,0,126,4,0,0,126,4,0,0,126,4,0,0,
    126,4,0,0,126,4,0,0,126,4,0,0,126,4,0,0,126,4,0,0,126,4,0,0,126,4,0,0,126,4,0,0,
    126,4,0,0,126,4,0,0,126,4,0,0,126,4,0,0,126,4,0,0,126,4,0,0,126,4,0,0,126,4,0,0,
    126,4,0,0,126,4,0,0,126,4,0,0,126,4,0,0,126,4,0,0,48,4,0,0,54,4,0,0,126,4,0,0,
    126,4,0,0,126,4,0,0,60,4,0,0,66,4,0,0,77,65,88,58,32,105,108,108,101,103,97,108,32,116,121,112,
    101,0,0,0,175,4,0,0,5,5,0,0,5,5,0,0,5,5,0,0,5,5,0,0,216,4,0,0,205,4,0,0,
    255,4,0,0,229,4,0,0,242,4,0,0,209,4,0,0,5,5,0,0,5,5,0,0,5,5,0,0,5,5,0,0,
    5,5,0,0,5,5,0,0,5,5,0,0,5,5,0,0,5,5,0,0,5,5,0,0,5,5,0,0,5,5,0,0,
    5,5,0,0,5,5,0,0,5,5,0,0,5,5,0,0,5,5,0,0,5,5,0,0,5,5,0,0,5,5,0,0,
    5,5,0,0,5,5,0,0,5,5,0,0,5,5,0,0,5,5,0,0,5,5,0,0,5,5,0,0,5,5,0,0,
    5,5,0,0,5,5,0,0,5,5,0,0,5,5,0,0,5,5,0,0,5,5,0,0,5,5,0,0,5,5,0,0,
    5,5,0,0,5,5,0,0,5,5,0,0,5,5,0,0,5,5,0,0,5,5,0,0,5,5,0,0,5,5,0,0,
    5,5,0,0,5,5,0,0,5,5,0,0,5,5,0,0,181,4,0,0,187,4,0,0,5,5,0,0,5,5,0,0,
    5,5,0,0,193,4,0,0,199,4,0,0,84,5,0,0,84,5,0,0,59,5,0,0,241,6,0,0,45,7,0,0,
    229,6,0,0,45,7,0,0,45,7,0,0,45,7,0,0,45,7,0,0,146,6,0,0,185,6,0,0,189,6,0,0,
    159,6,0,0,172,6,0,0,193,6,0,0,201,6,0,0,11,7,0,0,1,7,0,0,209,6,0,0,217,6,0,0,
    221,6,0,0,247,6,0,0,6,7,0,0,213,6,0,0,225,6,0,0,252,6,0,0,197,6,0,0,205,6,0,0,
    45,7,0,0,45,7,0,0,45,7,0,0,45,7,0,0,45,7,0,0,45,7,0,0,34,7,0,0,45,7,0,0,
    45,7,0,0,45,7,0,0,45,7,0,0,45,7,0,0,40,7,0,0,45,7,0,0,45,7,0,0,45,7,0,0,
    45,7,0,0,45,7,0,0,45,7,0,0,45,7,0,0,45,7,0,0,45,7,0,0,45,7,0,0,45,7,0,0,
    45,7,0,0,45,7,0,0,45,7,0,0,45,7,0,0,45,7,0,0,45,7,0,0,45,7,0,0,45,7,0,0,
    45,7,0,0,45,7,0,0,45,7,0,0,22,7,0,0,16,7,0,0,45,7,0,0,45,7,0,0,45,7,0,0,
    28,7,0,0,235,6,0,0,51,7,0,0,150,0,0,0,22,2,0,0,207,1,0,0,94,1,0,0,14,1,0,0,
    200,0,0,0,230,3,0,0,101,2,0,0,151,2,0,0,139,2,0,0,120,2,0,0,212,2,0,0,223,2,0,0,
    234,2,0,0,148,3,0,0,5,4,0,0,138,4,0,0,109,6,0,0,108,0,0,0,123,3,0,0,208,5,0,0,
    17,5,0,0,128,5,0,0,88,5,0,0,238,5,0,0,54,6,0,0,2,0,0,0,4,0,0,0);

  begin with Image do begin
    Name := 'inVars'; Path := Name+'.pas';
    Pool := 330; Procs := 27; Code := Procs;
    Multi := 1; Extra := 4;
    Globals := 33; SetLength(Imports,6);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 7;
    Imports[1].Target := 334;
    Imports[2].Target := 331;
    Imports[3].Target := 327;
    Imports[4].Target := 328;
    Imports[5].Target := 333;
  end end;

procedure Run316(var PC: Integer; const D: TDirectContext);
  procedure Routine19;
  label B108, B114, B118, B124, B130, B134, B147;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      108: goto B108;
      114: goto B114;
      118: goto B118;
      124: goto B124;
      130: goto B130;
      134: goto B134;
      147: goto B147;
    else D.Trap('invalid continuation') end;
  B108:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := v2 div 4+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+7)] := v4;
    D.CopyWords(v4,v1,v3);
    v5 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v5);
    begin D.Step(114); goto B114 end;
  B114:
    v1 := D.Argument();
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(134); goto B134 end else begin D.Step(118); goto B118 end;
  B118:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 <> 4);
    if v3=0 then begin D.Step(134); goto B134 end else begin D.Step(124); goto B124 end;
  B124:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 <> 1);
    if v3=0 then begin D.Step(134); goto B134 end else begin D.Step(130); goto B130 end;
  B130:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Global(25)] := v2;
    begin D.Step(134); goto B134 end;
  B134:
    v1 := D.Words[D.Global(25)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.ExternalWord(D.Target(2),10);
    D.Store(v6);
    D.ResultWord(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 147;
    D.IndirectCall();
    Exit;
  B147:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B150, B158, B171;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      150: goto B150;
      158: goto B158;
      171: goto B171;
    else D.Trap('invalid continuation') end;
  B150:
    D.Reserve(1);
    v1 := D.Words[D.Global(21)];
    v2 := D.Words[D.Global(10)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(171); goto B171 end else begin D.Step(158); goto B158 end;
  B158:
    v1 := D.Global(9);
    v2 := D.Global(10);
    v3 := D.Words[D.Global(21)];
    v4 := LongInt(Int64(v3) + (v3));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(16);
    PC := 171;
    D.Invoke(D.Target(3),10);
    Exit;
  B171:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Global(21)];
    v3 := D.Words[D.Global(10)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := LongInt(Cardinal(v2) shl (2 and 31));
    v5 := LongInt(Int64(v1) + (v4));
    D.Words[D.Check(D.Frame^+4)] := v5;
    D.Words[D.Check(Int64(v5)+0)] := 5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v6)+1)] := 0;
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v7)+2)] := 0;
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v8)+3)] := 0;
    v9 := D.Global(21);
    Inc(D.Words[D.Check(v9)],1);
    v10 := D.Words[D.Global(21)];
    v11 := LongInt(Int64(v10) - (1));
    D.ResultWord(v11);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B200, B209, B222;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      200: goto B200;
      209: goto B209;
      222: goto B222;
    else D.Trap('invalid continuation') end;
  B200:
    D.Reserve(1);
    v1 := D.Words[D.Global(24)];
    v2 := D.Words[D.Global(20)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(222); goto B222 end else begin D.Step(209); goto B209 end;
  B209:
    v1 := D.Global(19);
    v2 := D.Global(20);
    v3 := D.Words[D.Global(24)];
    v4 := LongInt(Int64(v3) + (v3));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(40);
    PC := 222;
    D.Invoke(D.Target(3),10);
    Exit;
  B222:
    v1 := D.Words[D.Global(19)];
    v2 := D.Words[D.Global(24)];
    v3 := D.Words[D.Global(20)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Check(Int64(v1)+Int64(v2)*10);
    D.Words[D.Check(D.Frame^+4)] := v4;
    D.Words[D.Check(Int64(v4)+0)] := 5;
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v5)+1)] := 0;
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v6)+2)] := 0;
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v7)+3)] := 0;
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v8)+4)] := 5;
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v9)+5)] := 0;
    v10 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v10)+6)] := 0;
    v11 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v11)+7)] := 0;
    v12 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v12)+8)] := 1;
    v13 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v13)+9)] := 4;
    v14 := D.Global(24);
    Inc(D.Words[D.Check(v14)],1);
    v15 := D.Words[D.Global(24)];
    v16 := LongInt(Int64(v15) - (1));
    D.ResultWord(v16);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B270, B282, B295, B308, B342;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      270: goto B270;
      282: goto B282;
      295: goto B295;
      308: goto B308;
      342: goto B342;
    else D.Trap('invalid continuation') end;
  B270:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := D.Words[D.Global(4)];
    v6 := LongInt(Int64(v5) + (1));
    v7 := Ord(v4 > v6);
    if v7=0 then begin D.Step(295); goto B295 end else begin D.Step(282); goto B282 end;
  B282:
    v1 := D.Global(3);
    v2 := D.Global(4);
    v3 := D.Words[D.Global(5)];
    v4 := LongInt(Int64(v3) + (v3));
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := LongInt(Int64(v4) + (v5));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v6);
    D.ResultWord(12);
    PC := 295;
    D.Invoke(D.Target(3),10);
    Exit;
  B295:
    v1 := D.Words[D.Global(5)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Global(5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := LongInt(Int64(v4) - (1));
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := Ord(v1 <= v5);
    if v6=0 then begin D.Step(342); goto B342 end else begin D.Step(308); goto B308 end;
  B308:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Global(4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Check(Int64(v1)+Int64(v2)*3);
    D.Words[D.Check(Int64(v4)+0)] := 0;
    v5 := D.Words[D.Global(3)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Global(4)];
    if (v6<0) or (v6>v7) then D.Trap('range');
    v8 := D.Check(Int64(v5)+Int64(v6)*3);
    D.Words[D.Check(Int64(v8)+1)] := 0;
    v9 := D.Words[D.Global(3)];
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := D.Words[D.Global(4)];
    if (v10<0) or (v10>v11) then D.Trap('range');
    v12 := D.Check(Int64(v9)+Int64(v10)*3);
    v13 := -(1);
    D.Words[D.Check(Int64(v12)+2)] := v13;
    v14 := D.Words[D.Check(D.Frame^+5)];
    v15 := LongInt(Int64(v14) + (1));
    D.Words[D.Check(D.Frame^+5)] := v15;
    v16 := D.Words[D.Check(D.Frame^+6)];
    v17 := Ord(v15 > v16);
    if v17=0 then begin D.Step(308); goto B308 end else begin D.Step(342); goto B342 end;
  B342:
    v1 := D.Global(5);
    v2 := D.Words[D.Check(D.Frame^+4)];
    Inc(D.Words[D.Check(v1)],v2);
    v3 := D.Words[D.Global(5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v3) - (v4));
    D.ResultWord(v5);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B350, B362, B365, B373, B376, B380, B388, B395, B406, B423, B438, B453;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      350: goto B350;
      362: goto B362;
      365: goto B365;
      373: goto B373;
      376: goto B376;
      380: goto B380;
      388: goto B388;
      395: goto B395;
      406: goto B406;
      423: goto B423;
      438: goto B438;
      453: goto B453;
    else D.Trap('invalid continuation') end;
  B350:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+23;
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v3 <= 0);
    if v4=0 then begin D.Step(365); goto B365 end else begin D.Step(362); goto B362 end;
  B362:
    D.Trap('TRAP 72');
    Exit;
  B365:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (1));
    v3 := Ord((v2>=0) and (v2<=1));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(388); goto B388 end else begin D.Step(373); goto B373 end;
  B373:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B376:
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(395); goto B395 end;
  B380:
    v1 := D.Words[D.Global(8)];
    v2 := LongInt(Int64(2) - (v1));
    v3 := v2 and (1);
    D.Words[D.Check(D.Frame^+6)] := v3;
    begin D.Step(395); goto B395 end;
  B388:
    v1 := D.Argument();
    v2 := D.Words[D.Global(8)];
    v3 := LongInt(Int64(4) - (v2));
    v4 := v3 and (3);
    D.Words[D.Check(D.Frame^+6)] := v4;
    begin D.Step(395); goto B395 end;
  B395:
    v1 := D.Words[D.Global(8)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := LongInt(Int64(v3) + (v4));
    v6 := D.Words[D.Global(7)];
    v7 := LongInt(Int64(v6) + (1));
    v8 := Ord(v5 > v7);
    if v8=0 then begin D.Step(423); goto B423 end else begin D.Step(406); goto B406 end;
  B406:
    v1 := D.Global(6);
    v2 := D.Global(7);
    v3 := D.Words[D.Global(8)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v3) + (v4));
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := LongInt(Int64(v5) + (v6));
    v8 := LongInt(Int64(v7) + (10000));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v8);
    D.ResultWord(1);
    PC := 423;
    D.Invoke(D.Target(3),10);
    Exit;
  B423:
    v1 := D.Words[D.Global(8)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Global(8)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := LongInt(Int64(v4) + (v5));
    v7 := LongInt(Int64(v6) - (1));
    D.Words[D.Check(D.Frame^+8)] := v7;
    v8 := Ord(v1 <= v7);
    if v8=0 then begin D.Step(453); goto B453 end else begin D.Step(438); goto B438 end;
  B438:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Global(7)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(D.Frame^+5)] := v5;
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := Ord(v5 > v6);
    if v7=0 then begin D.Step(438); goto B438 end else begin D.Step(453); goto B453 end;
  B453:
    v1 := D.Global(8);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v2) + (v3));
    Inc(D.Words[D.Check(v1)],v4);
    v5 := D.Words[D.Global(8)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := LongInt(Int64(v5) - (v6));
    D.ResultWord(v7);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B463, B472, B484, B496;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      463: goto B463;
      472: goto B472;
      484: goto B484;
      496: goto B496;
    else D.Trap('invalid continuation') end;
  B463:
    D.Reserve(1);
    v1 := D.Words[D.Global(23)];
    v2 := D.Words[D.Global(16)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(496); goto B496 end else begin D.Step(472); goto B472 end;
  B472:
    v1 := D.Global(15);
    v2 := D.Global(16);
    v3 := D.Words[D.Global(23)];
    v4 := LongInt(Int64(v3) + (v3));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(12);
    PC := 484;
    D.Invoke(D.Target(3),10);
    Exit;
  B484:
    v1 := D.Global(17);
    v2 := D.Global(18);
    v3 := D.Words[D.Global(16)];
    v4 := LongInt(Int64(v3) + (1));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(4);
    PC := 496;
    D.Invoke(D.Target(3),10);
    Exit;
  B496:
    v1 := D.Words[D.Global(15)];
    v2 := D.Words[D.Global(23)];
    v3 := D.Words[D.Global(16)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Check(Int64(v1)+Int64(v2)*3);
    D.Words[D.Check(D.Frame^+4)] := v4;
    v5 := -(1);
    D.Words[D.Check(Int64(v4)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := -(1);
    D.Words[D.Check(Int64(v6)+1)] := v7;
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v8)+2)] := 0;
    v9 := D.Words[D.Global(17)];
    v10 := D.Words[D.Global(23)];
    v11 := D.Words[D.Global(18)];
    if (v10<0) or (v10>v11) then D.Trap('range');
    v12 := -(1);
    D.Words[D.Check(Int64(v9)+(v10))] := v12;
    v13 := D.Global(23);
    Inc(D.Words[D.Check(v13)],1);
    v14 := D.Words[D.Global(23)];
    v15 := LongInt(Int64(v14) - (1));
    D.ResultWord(v15);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B534, B542, B555, B567;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18: LongInt;
  begin
    case PC of
      534: goto B534;
      542: goto B542;
      555: goto B555;
      567: goto B567;
    else D.Trap('invalid continuation') end;
  B534:
    D.Reserve(1);
    v1 := D.Words[D.Global(22)];
    v2 := D.Words[D.Global(12)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(567); goto B567 end else begin D.Step(542); goto B542 end;
  B542:
    v1 := D.Global(11);
    v2 := D.Global(12);
    v3 := D.Words[D.Global(22)];
    v4 := LongInt(Int64(v3) + (v3));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(28);
    PC := 555;
    D.Invoke(D.Target(3),10);
    Exit;
  B555:
    v1 := D.Global(13);
    v2 := D.Global(14);
    v3 := D.Words[D.Global(22)];
    v4 := LongInt(Int64(v3) + (v3));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(4);
    PC := 567;
    D.Invoke(D.Target(3),10);
    Exit;
  B567:
    v1 := D.Words[D.Global(13)];
    v2 := D.Words[D.Global(22)];
    v3 := D.Words[D.Global(14)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := -(1);
    D.Words[D.Check(Int64(v1)+(v2))] := v4;
    v5 := D.Words[D.Global(11)];
    v6 := D.Words[D.Global(22)];
    v7 := D.Words[D.Global(12)];
    if (v6<0) or (v6>v7) then D.Trap('range');
    v8 := D.Check(Int64(v5)+Int64(v6)*7);
    D.Words[D.Check(D.Frame^+4)] := v8;
    D.Words[D.Check(Int64(v8)+0)] := 0;
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := -(1);
    D.Words[D.Check(Int64(v9)+1)] := v10;
    v11 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v11)+2)] := 0;
    v12 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v12)+3)] := 0;
    v13 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v13)+4)] := 0;
    v14 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v14)+5)] := 0;
    v15 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v15)+6)] := 0;
    v16 := D.Global(22);
    Inc(D.Words[D.Check(v16)],1);
    v17 := D.Words[D.Global(22)];
    v18 := LongInt(Int64(v17) - (1));
    D.ResultWord(v18);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B613, B619, B626, B631;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      613: goto B613;
      619: goto B619;
      626: goto B626;
      631: goto B631;
    else D.Trap('invalid continuation') end;
  B613:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.ResultWord(0); begin D.Step(631); goto B631 end end else begin D.Step(619); goto B619 end;
  B619:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 17);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(631); goto B631 end end else begin D.Step(626); goto B626 end;
  B626:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 22);
    D.ResultWord(v3);
    begin D.Step(631); goto B631 end;
  B631:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B632, B638, B645, B650;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      632: goto B632;
      638: goto B638;
      645: goto B645;
      650: goto B650;
    else D.Trap('invalid continuation') end;
  B632:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.ResultWord(0); begin D.Step(650); goto B650 end end else begin D.Step(638); goto B638 end;
  B638:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 19);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(650); goto B650 end end else begin D.Step(645); goto B645 end;
  B645:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 23);
    D.ResultWord(v3);
    begin D.Step(650); goto B650 end;
  B650:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B651, B657, B662;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      651: goto B651;
      657: goto B657;
      662: goto B662;
    else D.Trap('invalid continuation') end;
  B651:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.ResultWord(0); begin D.Step(662); goto B662 end end else begin D.Step(657); goto B657 end;
  B657:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 25);
    D.ResultWord(v3);
    begin D.Step(662); goto B662 end;
  B662:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B663, B673, B675, B682, B689, B696, B698, B701, B706, B708, B714, B719;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      663: goto B663;
      673: goto B673;
      675: goto B675;
      682: goto B682;
      689: goto B689;
      696: goto B696;
      698: goto B698;
      701: goto B701;
      706: goto B706;
      708: goto B708;
      714: goto B714;
      719: goto B719;
    else D.Trap('invalid continuation') end;
  B663:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(675); goto B675 end else begin D.Step(673); goto B673 end;
  B673:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B675:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 <> 21);
    if v3=0 then begin D.Step(698); goto B698 end else begin D.Step(682); goto B682 end;
  B682:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 <> 22);
    if v3=0 then begin D.Step(698); goto B698 end else begin D.Step(689); goto B689 end;
  B689:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 <> 23);
    if v3=0 then begin D.Step(698); goto B698 end else begin D.Step(696); goto B696 end;
  B696:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B698:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(701); goto B701 end;
  B701:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(708); goto B708 end else begin D.Step(706); goto B706 end;
  B706:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B708:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 12);
    if v3=0 then begin D.Step(719); goto B719 end else begin D.Step(714); goto B714 end;
  B714:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(701); goto B701 end;
  B719:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 10);
    D.ResultWord(v3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B724, B730, B734;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      724: goto B724;
      730: goto B730;
      734: goto B734;
    else D.Trap('invalid continuation') end;
  B724:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.ResultWord(0); begin D.Step(734); goto B734 end end else begin D.Step(730); goto B730 end;
  B730:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 9);
    D.ResultWord(v3);
    begin D.Step(734); goto B734 end;
  B734:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B735, B741, B745;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      735: goto B735;
      741: goto B741;
      745: goto B745;
    else D.Trap('invalid continuation') end;
  B735:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.ResultWord(0); begin D.Step(745); goto B745 end end else begin D.Step(741); goto B741 end;
  B741:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 15);
    D.ResultWord(v3);
    begin D.Step(745); goto B745 end;
  B745:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B746, B758, B769, B779, B782, B793, B804, B815, B817, B819, B821, B823, B825, B827, B829, B831, B833, B835, B837, B840, B841, B844, B845, B848, B849, B851, B853, B855, B857, B860, B861, B864, B865, B868, B869, B872, B873, B875, B876, B887, B890;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      746: goto B746;
      758: goto B758;
      769: goto B769;
      779: goto B779;
      782: goto B782;
      793: goto B793;
      804: goto B804;
      815: goto B815;
      817: goto B817;
      819: goto B819;
      821: goto B821;
      823: goto B823;
      825: goto B825;
      827: goto B827;
      829: goto B829;
      831: goto B831;
      833: goto B833;
      835: goto B835;
      837: goto B837;
      840: goto B840;
      841: goto B841;
      844: goto B844;
      845: goto B845;
      848: goto B848;
      849: goto B849;
      851: goto B851;
      853: goto B853;
      855: goto B855;
      857: goto B857;
      860: goto B860;
      861: goto B861;
      864: goto B864;
      865: goto B865;
      868: goto B868;
      869: goto B869;
      872: goto B872;
      873: goto B873;
      875: goto B875;
      876: goto B876;
      887: goto B887;
      890: goto B890;
    else D.Trap('invalid continuation') end;
  B746:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+30;
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(769); goto B769 end else begin D.Step(758); goto B758 end;
  B758:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(24);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 769;
    D.Enter(19,D.Frame^);
    Exit;
  B769:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := Ord((v3>=0) and (v3<=67));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(875); goto B875 end else begin D.Step(779); goto B779 end;
  B779:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B782:
    v1 := D.Words[D.Global(19)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Global(20)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Check(Int64(v1)+Int64(v3)*10);
    v6 := D.Words[D.Check(Int64(v5)+8)];
    D.ResultWord(v6);
    D.ReturnFrame();
    Exit;
  B793:
    v1 := D.Words[D.Global(19)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Global(20)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Check(Int64(v1)+Int64(v3)*10);
    v6 := D.Words[D.Check(Int64(v5)+8)];
    D.ResultWord(v6);
    D.ReturnFrame();
    Exit;
  B804:
    v1 := D.Words[D.Global(19)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Global(20)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Check(Int64(v1)+Int64(v3)*10);
    v6 := D.Words[D.Check(Int64(v5)+8)];
    D.ResultWord(v6);
    D.ReturnFrame();
    Exit;
  B815:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B817:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B819:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B821:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B823:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B825:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B827:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B829:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B831:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B833:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B835:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B837:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 840;
    D.Enter(14,D.Frame^);
    Exit;
  B840:
    D.ReturnFrame();
    Exit;
  B841:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 844;
    D.Enter(14,D.Frame^);
    Exit;
  B844:
    D.ReturnFrame();
    Exit;
  B845:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 848;
    D.Enter(14,D.Frame^);
    Exit;
  B848:
    D.ReturnFrame();
    Exit;
  B849:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B851:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B853:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B855:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B857:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 860;
    D.Enter(14,D.Frame^);
    Exit;
  B860:
    D.ReturnFrame();
    Exit;
  B861:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 864;
    D.Enter(14,D.Frame^);
    Exit;
  B864:
    D.ReturnFrame();
    Exit;
  B865:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 868;
    D.Enter(14,D.Frame^);
    Exit;
  B868:
    D.ReturnFrame();
    Exit;
  B869:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 872;
    D.Enter(14,D.Frame^);
    Exit;
  B872:
    D.ReturnFrame();
    Exit;
  B873:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B875:
    v1 := D.Argument();
    begin D.Step(876); goto B876 end;
  B876:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+25;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(18);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 887;
    D.Enter(19,D.Frame^);
    Exit;
  B887:
    D.Trap('TRAP 70');
    Exit;
  B890:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B891, B898, B900, B906, B911, B914;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      891: goto B891;
      898: goto B898;
      900: goto B900;
      906: goto B906;
      911: goto B911;
      914: goto B914;
    else D.Trap('invalid continuation') end;
  B891:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 = 10);
    if v4=0 then begin D.Step(900); goto B900 end else begin D.Step(898); goto B898 end;
  B898:
    D.ResultWord(5);
    D.ReturnFrame();
    Exit;
  B900:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 12);
    if v3=0 then begin D.Step(914); goto B914 end else begin D.Step(906); goto B906 end;
  B906:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 911;
    D.Enter(20,v3);
    Exit;
  B911:
    v1 := D.Argument();
    if (v1<0) or (v1>7) then D.Trap('range');
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B914:
    D.ResultWord(6);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B916, B933, B936, B938, B940, B942, B954, B956, B958, B961, B964, B966, B968, B970, B974, B977, B981, B984, B988, B991, B993, B995, B996;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      916: goto B916;
      933: goto B933;
      936: goto B936;
      938: goto B938;
      940: goto B940;
      942: goto B942;
      954: goto B954;
      956: goto B956;
      958: goto B958;
      961: goto B961;
      964: goto B964;
      966: goto B966;
      968: goto B968;
      970: goto B970;
      974: goto B974;
      977: goto B977;
      981: goto B981;
      984: goto B984;
      988: goto B988;
      991: goto B991;
      993: goto B993;
      995: goto B995;
      996: goto B996;
    else D.Trap('invalid continuation') end;
  B916:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+98;
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := LongInt(Int64(v4) - (8));
    v6 := Ord((v5>=0) and (v5<=18));
    D.ResultWord(v5);
    if v6=0 then begin D.Step(995); goto B995 end else begin D.Step(933); goto B933 end;
  B933:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B936:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B938:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B940:
    D.ResultWord(2);
    D.ReturnFrame();
    Exit;
  B942:
    v1 := D.Words[D.Global(19)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Global(20)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Check(Int64(v1)+Int64(v3)*10);
    v6 := D.Words[D.Check(Int64(v5)+8)];
    if v6=0 then begin D.Step(956); goto B956 end else begin D.Step(954); goto B954 end;
  B954:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B956:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B958:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 961;
    D.Enter(15,D.Frame^);
    Exit;
  B961:
    v1 := D.Argument();
    if (v1<0) or (v1>7) then D.Trap('range');
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B964:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B966:
    D.ResultWord(4);
    D.ReturnFrame();
    Exit;
  B968:
    D.ResultWord(3);
    D.ReturnFrame();
    Exit;
  B970:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.ResultWord(v2);
    PC := 974;
    D.Enter(20,D.Frame^);
    Exit;
  B974:
    v1 := D.Argument();
    if (v1<0) or (v1>7) then D.Trap('range');
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B977:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.ResultWord(v2);
    PC := 981;
    D.Enter(20,D.Frame^);
    Exit;
  B981:
    v1 := D.Argument();
    if (v1<0) or (v1>7) then D.Trap('range');
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B984:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.ResultWord(v2);
    PC := 988;
    D.Enter(20,D.Frame^);
    Exit;
  B988:
    v1 := D.Argument();
    if (v1<0) or (v1>7) then D.Trap('range');
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B991:
    D.ResultWord(7);
    D.ReturnFrame();
    Exit;
  B993:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B995:
    v1 := D.Argument();
    begin D.Step(996); goto B996 end;
  B996:
    D.ResultWord(6);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B998, B1015, B1017, B1027;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      998: goto B998;
      1015: goto B1015;
      1017: goto B1017;
      1027: goto B1027;
    else D.Trap('invalid continuation') end;
  B998:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(15)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Global(16)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Check(Int64(v2)+Int64(v3)*3);
    v6 := D.Words[D.Check(Int64(v5)+1)];
    D.Words[D.Check(D.Frame^+5)] := v6;
    v7 := Ord(v6 < 0);
    if v7=0 then begin D.Step(1027); goto B1027 end else begin D.Step(1015); goto B1015 end;
  B1015:
    D.ResultWord(2);
    PC := 1017;
    D.Enter(4,D.Frame^);
    Exit;
  B1017:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Global(15)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Global(16)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Check(Int64(v2)+Int64(v3)*3);
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v5)+1)] := v6;
    begin D.Step(1027); goto B1027 end;
  B1027:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B1029, B1042, B1053, B1063, B1066, B1071, B1072, B1077, B1078, B1083, B1084, B1089, B1090, B1095, B1096, B1100, B1106, B1119, B1132, B1145, B1149, B1150, B1161;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1029: goto B1029;
      1042: goto B1042;
      1053: goto B1053;
      1063: goto B1063;
      1066: goto B1066;
      1071: goto B1071;
      1072: goto B1072;
      1077: goto B1077;
      1078: goto B1078;
      1083: goto B1083;
      1084: goto B1084;
      1089: goto B1089;
      1090: goto B1090;
      1095: goto B1095;
      1096: goto B1096;
      1100: goto B1100;
      1106: goto B1106;
      1119: goto B1119;
      1132: goto B1132;
      1145: goto B1145;
      1149: goto B1149;
      1150: goto B1150;
      1161: goto B1161;
    else D.Trap('invalid continuation') end;
  B1029:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+122;
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := Ord(v4 = 2147483520);
    if v5=0 then begin D.Step(1053); goto B1053 end else begin D.Step(1042); goto B1042 end;
  B1042:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(24);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 1053;
    D.Enter(19,D.Frame^);
    Exit;
  B1053:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(v2) - (3));
    v4 := Ord((v3>=0) and (v3<=65));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(1149); goto B1149 end else begin D.Step(1063); goto B1063 end;
  B1063:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1066:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1071;
    D.Enter(16,D.Frame^);
    Exit;
  B1071:
    D.ReturnFrame();
    Exit;
  B1072:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1077;
    D.Enter(16,D.Frame^);
    Exit;
  B1077:
    D.ReturnFrame();
    Exit;
  B1078:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1083;
    D.Enter(16,D.Frame^);
    Exit;
  B1083:
    D.ReturnFrame();
    Exit;
  B1084:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1089;
    D.Enter(16,D.Frame^);
    Exit;
  B1089:
    D.ReturnFrame();
    Exit;
  B1090:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1095;
    D.Enter(16,D.Frame^);
    Exit;
  B1095:
    D.ReturnFrame();
    Exit;
  B1096:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B1100:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(RorDWord(Cardinal(1),1 and 31));
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ReturnFrame();
    Exit;
  B1106:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(19)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.Words[D.Global(20)];
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Check(Int64(v2)+Int64(v4)*10);
    v7 := D.Words[D.Check(Int64(v6)+1)];
    D.Words[D.Check(Int64(v1)+0)] := v7;
    D.ReturnFrame();
    Exit;
  B1119:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(19)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.Words[D.Global(20)];
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Check(Int64(v2)+Int64(v4)*10);
    v7 := D.Words[D.Check(Int64(v6)+1)];
    D.Words[D.Check(Int64(v1)+0)] := v7;
    D.ReturnFrame();
    Exit;
  B1132:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(19)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.Words[D.Global(20)];
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Check(Int64(v2)+Int64(v4)*10);
    v7 := D.Words[D.Check(Int64(v6)+1)];
    D.Words[D.Check(Int64(v1)+0)] := v7;
    D.ReturnFrame();
    Exit;
  B1145:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B1149:
    v1 := D.Argument();
    begin D.Step(1150); goto B1150 end;
  B1150:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+117;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 1161;
    D.Enter(19,D.Frame^);
    Exit;
  B1161:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B1162, B1175, B1186, B1196, B1199, B1204, B1205, B1210, B1211, B1216, B1217, B1222, B1223, B1228, B1229, B1233, B1240, B1253, B1266, B1279, B1284, B1285, B1296;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1162: goto B1162;
      1175: goto B1175;
      1186: goto B1186;
      1196: goto B1196;
      1199: goto B1199;
      1204: goto B1204;
      1205: goto B1205;
      1210: goto B1210;
      1211: goto B1211;
      1216: goto B1216;
      1217: goto B1217;
      1222: goto B1222;
      1223: goto B1223;
      1228: goto B1228;
      1229: goto B1229;
      1233: goto B1233;
      1240: goto B1240;
      1253: goto B1253;
      1266: goto B1266;
      1279: goto B1279;
      1284: goto B1284;
      1285: goto B1285;
      1296: goto B1296;
    else D.Trap('invalid continuation') end;
  B1162:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+193;
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := Ord(v4 = 2147483520);
    if v5=0 then begin D.Step(1186); goto B1186 end else begin D.Step(1175); goto B1175 end;
  B1175:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(24);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 1186;
    D.Enter(19,D.Frame^);
    Exit;
  B1186:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(v2) - (3));
    v4 := Ord((v3>=0) and (v3<=65));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(1284); goto B1284 end else begin D.Step(1196); goto B1196 end;
  B1196:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1199:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1204;
    D.Enter(17,D.Frame^);
    Exit;
  B1204:
    D.ReturnFrame();
    Exit;
  B1205:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1210;
    D.Enter(17,D.Frame^);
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
    PC := 1216;
    D.Enter(17,D.Frame^);
    Exit;
  B1216:
    D.ReturnFrame();
    Exit;
  B1217:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1222;
    D.Enter(17,D.Frame^);
    Exit;
  B1222:
    D.ReturnFrame();
    Exit;
  B1223:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1228;
    D.Enter(17,D.Frame^);
    Exit;
  B1228:
    D.ReturnFrame();
    Exit;
  B1229:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    D.ReturnFrame();
    Exit;
  B1233:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := -(2);
    v3 := LongInt(RorDWord(Cardinal(v2),1 and 31));
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.ReturnFrame();
    Exit;
  B1240:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(19)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.Words[D.Global(20)];
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Check(Int64(v2)+Int64(v4)*10);
    v7 := D.Words[D.Check(Int64(v6)+5)];
    D.Words[D.Check(Int64(v1)+0)] := v7;
    D.ReturnFrame();
    Exit;
  B1253:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(19)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.Words[D.Global(20)];
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Check(Int64(v2)+Int64(v4)*10);
    v7 := D.Words[D.Check(Int64(v6)+5)];
    D.Words[D.Check(Int64(v1)+0)] := v7;
    D.ReturnFrame();
    Exit;
  B1266:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(19)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.Words[D.Global(20)];
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Check(Int64(v2)+Int64(v4)*10);
    v7 := D.Words[D.Check(Int64(v6)+5)];
    D.Words[D.Check(Int64(v1)+0)] := v7;
    D.ReturnFrame();
    Exit;
  B1279:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 255;
    D.ReturnFrame();
    Exit;
  B1284:
    v1 := D.Argument();
    begin D.Step(1285); goto B1285 end;
  B1285:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+188;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 1296;
    D.Enter(19,D.Frame^);
    Exit;
  B1296:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine22;
  label B1297, B1311, B1314, B1320, B1325, B1328, B1334, B1337, B1339, B1352, B1364;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      1297: goto B1297;
      1311: goto B1311;
      1314: goto B1314;
      1320: goto B1320;
      1325: goto B1325;
      1328: goto B1328;
      1334: goto B1334;
      1337: goto B1337;
      1339: goto B1339;
      1352: goto B1352;
      1364: goto B1364;
    else D.Trap('invalid continuation') end;
  B1297:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+259;
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := Ord(v5 <> 6);
    if v6=0 then begin D.Step(1314); goto B1314 end else begin D.Step(1311); goto B1311 end;
  B1311:
    D.Trap('TRAP 72');
    Exit;
  B1314:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Check(D.Frame^+6);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1320;
    D.Enter(18,D.Frame^);
    Exit;
  B1320:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(1328); goto B1328 end else begin D.Step(1325); goto B1325 end;
  B1325:
    D.Trap('TRAP 72');
    Exit;
  B1328:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord((v1>=0) and (v1<=2));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(1352); goto B1352 end else begin D.Step(1334); goto B1334 end;
  B1334:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1337:
    begin D.Step(1364); goto B1364 end;
  B1339:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(2) - (v4));
    v6 := v5 and (1);
    v7 := LongInt(Int64(v2) + (v6));
    D.Words[D.Check(Int64(v1)+0)] := v7;
    begin D.Step(1364); goto B1364 end;
  B1352:
    v1 := D.Argument();
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := LongInt(Int64(4) - (v5));
    v7 := v6 and (3);
    v8 := LongInt(Int64(v3) + (v7));
    D.Words[D.Check(Int64(v2)+0)] := v8;
    begin D.Step(1364); goto B1364 end;
  B1364:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    Inc(D.Words[D.Check(v1)],v2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine24;
  label B1368, B1372, B1377, B1383, B1388, B1390, B1397, B1402, B1407;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1368: goto B1368;
      1372: goto B1372;
      1377: goto B1377;
      1383: goto B1383;
      1388: goto B1388;
      1390: goto B1390;
      1397: goto B1397;
      1402: goto B1402;
      1407: goto B1407;
    else D.Trap('invalid continuation') end;
  B1368:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(1372); goto B1372 end;
  B1372:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1407); goto B1407 end else begin D.Step(1377); goto B1377 end;
  B1377:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 6);
    if v3=0 then begin D.Step(1390); goto B1390 end else begin D.Step(1383); goto B1383 end;
  B1383:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1388;
    D.Enter(22,v3);
    Exit;
  B1388:
    begin D.Step(1402); goto B1402 end;
  B1390:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 77);
    if v3=0 then begin D.Step(1402); goto B1402 end else begin D.Step(1397); goto B1397 end;
  B1397:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1402;
    D.Enter(23,v3);
    Exit;
  B1402:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(1372); goto B1372 end;
  B1407:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine23;
  label B1408, B1422, B1428, B1437, B1442, B1449, B1455, B1461, B1464, B1472, B1478, B1484, B1487;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1408: goto B1408;
      1422: goto B1422;
      1428: goto B1428;
      1437: goto B1437;
      1442: goto B1442;
      1449: goto B1449;
      1455: goto B1455;
      1461: goto B1461;
      1464: goto B1464;
      1472: goto B1472;
      1478: goto B1478;
      1484: goto B1484;
      1487: goto B1487;
    else D.Trap('invalid continuation') end;
  B1408:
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
    if v5=0 then begin D.Step(1428); goto B1428 end else begin D.Step(1422); goto B1422 end;
  B1422:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1428;
    D.Enter(22,v4);
    Exit;
  B1428:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    D.Words[D.Check(D.Frame^+7)] := v6;
    begin D.Step(1437); goto B1437 end;
  B1437:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1472); goto B1472 end else begin D.Step(1442); goto B1442 end;
  B1442:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 75);
    if v3=0 then begin D.Step(1455); goto B1455 end else begin D.Step(1449); goto B1449 end;
  B1449:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1455;
    D.Enter(24,v4);
    Exit;
  B1455:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1464); goto B1464 end else begin D.Step(1461); goto B1461 end;
  B1461:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(1464); goto B1464 end;
  B1464:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    D.Words[D.Check(D.Frame^+8)] := v4;
    begin D.Step(1437); goto B1437 end;
  B1472:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1478;
    D.Enter(24,v4);
    Exit;
  B1478:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 < v3);
    if v4=0 then begin D.Step(1487); goto B1487 end else begin D.Step(1484); goto B1484 end;
  B1484:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    begin D.Step(1487); goto B1487 end;
  B1487:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B1488, B1500, B1506, B1517;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1488: goto B1488;
      1500: goto B1500;
      1506: goto B1506;
      1517: goto B1517;
    else D.Trap('invalid continuation') end;
  B1488:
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
    PC := 1500;
    D.Enter(24,D.Frame^);
    Exit;
  B1500:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 > 2);
    if v3=0 then begin D.Step(1517); goto B1517 end else begin D.Step(1506); goto B1506 end;
  B1506:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(4) - (v4));
    v6 := v5 and (3);
    v7 := LongInt(Int64(v2) + (v6));
    D.Words[D.Check(Int64(v1)+0)] := v7;
    begin D.Step(1517); goto B1517 end;
  B1517:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine25;
  label B1518, B1553, B1558, B1566, B1578, B1589;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20: LongInt;
  begin
    case PC of
      1518: goto B1518;
      1553: goto B1553;
      1558: goto B1558;
      1566: goto B1566;
      1578: goto B1578;
      1589: goto B1589;
    else D.Trap('invalid continuation') end;
  B1518:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Global(19)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := D.Words[D.Global(20)];
    if (v6<0) or (v6>v7) then D.Trap('range');
    v8 := D.Check(Int64(v4)+Int64(v6)*10);
    v9 := D.Words[D.Check(Int64(v8)+5)];
    v10 := D.Words[D.Global(19)];
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Words[D.Check(Int64(v11)+7)];
    v13 := D.Words[D.Global(20)];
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
    PC := 1553;
    D.Enter(18,D.Frame^);
    Exit;
  B1553:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 > 2);
    if v2=0 then begin D.Step(1566); goto B1566 end else begin D.Step(1558); goto B1558 end;
  B1558:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(4) - (v2));
    v4 := v3 and (3);
    v5 := LongInt(Int64(v1) + (v4));
    D.Words[D.Check(D.Frame^+6)] := v5;
    begin D.Step(1566); goto B1566 end;
  B1566:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v2) * (v3));
    D.Words[D.Check(Int64(v1)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := Ord(v6 > 2);
    if v7=0 then begin D.Step(1589); goto B1589 end else begin D.Step(1578); goto B1578 end;
  B1578:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(4) - (v4));
    v6 := v5 and (3);
    v7 := LongInt(Int64(v2) + (v6));
    D.Words[D.Check(Int64(v1)+0)] := v7;
    begin D.Step(1589); goto B1589 end;
  B1589:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine26;
  label B1590, B1633, B1644;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24: LongInt;
  begin
    case PC of
      1590: goto B1590;
      1633: goto B1633;
      1644: goto B1644;
    else D.Trap('invalid continuation') end;
  B1590:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Global(19)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := D.Words[D.Global(20)];
    if (v6<0) or (v6>v7) then D.Trap('range');
    v8 := D.Check(Int64(v4)+Int64(v6)*10);
    v9 := D.Words[D.Check(Int64(v8)+5)];
    v10 := D.Words[D.Global(19)];
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Words[D.Check(Int64(v11)+7)];
    v13 := D.Words[D.Global(20)];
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
    v24 := Ord(v23 > 2);
    if v24=0 then begin D.Step(1644); goto B1644 end else begin D.Step(1633); goto B1633 end;
  B1633:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(4) - (v4));
    v6 := v5 and (3);
    v7 := LongInt(Int64(v2) + (v6));
    D.Words[D.Check(Int64(v1)+0)] := v7;
    begin D.Step(1644); goto B1644 end;
  B1644:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B1645, B1658, B1669, B1679, B1682, B1695, B1708, B1721, B1725, B1729, B1733, B1737, B1741, B1745, B1749, B1753, B1757, B1761, B1765, B1770, B1771, B1776, B1777, B1782, B1783, B1787, B1788, B1792, B1793, B1797, B1798, B1802, B1803, B1807, B1808, B1813, B1814, B1819, B1820, B1825, B1826, B1831, B1832, B1836, B1837, B1842;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1645: goto B1645;
      1658: goto B1658;
      1669: goto B1669;
      1679: goto B1679;
      1682: goto B1682;
      1695: goto B1695;
      1708: goto B1708;
      1721: goto B1721;
      1725: goto B1725;
      1729: goto B1729;
      1733: goto B1733;
      1737: goto B1737;
      1741: goto B1741;
      1745: goto B1745;
      1749: goto B1749;
      1753: goto B1753;
      1757: goto B1757;
      1761: goto B1761;
      1765: goto B1765;
      1770: goto B1770;
      1771: goto B1771;
      1776: goto B1776;
      1777: goto B1777;
      1782: goto B1782;
      1783: goto B1783;
      1787: goto B1787;
      1788: goto B1788;
      1792: goto B1792;
      1793: goto B1793;
      1797: goto B1797;
      1798: goto B1798;
      1802: goto B1802;
      1803: goto B1803;
      1807: goto B1807;
      1808: goto B1808;
      1813: goto B1813;
      1814: goto B1814;
      1819: goto B1819;
      1820: goto B1820;
      1825: goto B1825;
      1826: goto B1826;
      1831: goto B1831;
      1832: goto B1832;
      1836: goto B1836;
      1837: goto B1837;
      1842: goto B1842;
    else D.Trap('invalid continuation') end;
  B1645:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+262;
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := Ord(v4 = 2147483520);
    if v5=0 then begin D.Step(1669); goto B1669 end else begin D.Step(1658); goto B1658 end;
  B1658:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(24);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 1669;
    D.Enter(19,D.Frame^);
    Exit;
  B1669:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := Ord((v3>=0) and (v3<=67));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(1836); goto B1836 end else begin D.Step(1679); goto B1679 end;
  B1679:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1682:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(19)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.Words[D.Global(20)];
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Check(Int64(v2)+Int64(v4)*10);
    v7 := D.Words[D.Check(Int64(v6)+9)];
    D.Words[D.Check(Int64(v1)+0)] := v7;
    D.ReturnFrame();
    Exit;
  B1695:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(19)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.Words[D.Global(20)];
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Check(Int64(v2)+Int64(v4)*10);
    v7 := D.Words[D.Check(Int64(v6)+9)];
    D.Words[D.Check(Int64(v1)+0)] := v7;
    D.ReturnFrame();
    Exit;
  B1708:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(19)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.Words[D.Global(20)];
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Check(Int64(v2)+Int64(v4)*10);
    v7 := D.Words[D.Check(Int64(v6)+9)];
    D.Words[D.Check(Int64(v1)+0)] := v7;
    D.ReturnFrame();
    Exit;
  B1721:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    D.ReturnFrame();
    Exit;
  B1725:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    D.ReturnFrame();
    Exit;
  B1729:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 4;
    D.ReturnFrame();
    Exit;
  B1733:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 4;
    D.ReturnFrame();
    Exit;
  B1737:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 4;
    D.ReturnFrame();
    Exit;
  B1741:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 4;
    D.ReturnFrame();
    Exit;
  B1745:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 8;
    D.ReturnFrame();
    Exit;
  B1749:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 8;
    D.ReturnFrame();
    Exit;
  B1753:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 8;
    D.ReturnFrame();
    Exit;
  B1757:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 8;
    D.ReturnFrame();
    Exit;
  B1761:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 8;
    D.ReturnFrame();
    Exit;
  B1765:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1770;
    D.Enter(18,D.Frame^);
    Exit;
  B1770:
    D.ReturnFrame();
    Exit;
  B1771:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1776;
    D.Enter(18,D.Frame^);
    Exit;
  B1776:
    D.ReturnFrame();
    Exit;
  B1777:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1782;
    D.Enter(18,D.Frame^);
    Exit;
  B1782:
    D.ReturnFrame();
    Exit;
  B1783:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1787;
    D.Enter(21,D.Frame^);
    Exit;
  B1787:
    D.ReturnFrame();
    Exit;
  B1788:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1792;
    D.Enter(21,D.Frame^);
    Exit;
  B1792:
    D.ReturnFrame();
    Exit;
  B1793:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1797;
    D.Enter(25,D.Frame^);
    Exit;
  B1797:
    D.ReturnFrame();
    Exit;
  B1798:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1802;
    D.Enter(25,D.Frame^);
    Exit;
  B1802:
    D.ReturnFrame();
    Exit;
  B1803:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1807;
    D.Enter(26,D.Frame^);
    Exit;
  B1807:
    D.ReturnFrame();
    Exit;
  B1808:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1813;
    D.Enter(18,D.Frame^);
    Exit;
  B1813:
    D.ReturnFrame();
    Exit;
  B1814:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1819;
    D.Enter(18,D.Frame^);
    Exit;
  B1819:
    D.ReturnFrame();
    Exit;
  B1820:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1825;
    D.Enter(18,D.Frame^);
    Exit;
  B1825:
    D.ReturnFrame();
    Exit;
  B1826:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1831;
    D.Enter(18,D.Frame^);
    Exit;
  B1831:
    D.ReturnFrame();
    Exit;
  B1832:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 4;
    D.ReturnFrame();
    Exit;
  B1836:
    v1 := D.Argument();
    begin D.Step(1837); goto B1837 end;
  B1837:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1842;
    D.Enter(18,D.Frame^);
    Exit;
  B1842:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B1843;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      1843: goto B1843;
    else D.Trap('invalid continuation') end;
  B1843:
    D.Words[D.Global(3)] := 2147483520;
    v1 := -(1);
    D.Words[D.Global(4)] := v1;
    D.Words[D.Global(6)] := 2147483520;
    v2 := -(1);
    D.Words[D.Global(7)] := v2;
    D.Words[D.Global(9)] := 2147483520;
    v3 := -(1);
    D.Words[D.Global(10)] := v3;
    D.Words[D.Global(11)] := 2147483520;
    v4 := -(1);
    D.Words[D.Global(12)] := v4;
    D.Words[D.Global(13)] := 2147483520;
    v5 := -(1);
    D.Words[D.Global(14)] := v5;
    D.Words[D.Global(15)] := 2147483520;
    v6 := -(1);
    D.Words[D.Global(16)] := v6;
    D.Words[D.Global(17)] := 2147483520;
    v7 := -(1);
    D.Words[D.Global(18)] := v7;
    D.Words[D.Global(19)] := 2147483520;
    v8 := -(1);
    D.Words[D.Global(20)] := v8;
    D.Words[D.Global(25)] := 0;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    108..147: Routine19;
    150..171: Routine1;
    200..222: Routine6;
    270..342: Routine5;
    350..453: Routine4;
    463..496: Routine3;
    534..567: Routine2;
    613..631: Routine8;
    632..650: Routine11;
    651..662: Routine10;
    663..719: Routine9;
    724..734: Routine12;
    735..745: Routine13;
    746..890: Routine14;
    891..914: Routine20;
    916..996: Routine15;
    998..1027: Routine7;
    1029..1161: Routine16;
    1162..1296: Routine17;
    1297..1364: Routine22;
    1368..1407: Routine24;
    1408..1487: Routine23;
    1488..1517: Routine21;
    1518..1589: Routine25;
    1590..1644: Routine26;
    1645..1842: Routine18;
    1843..1843: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

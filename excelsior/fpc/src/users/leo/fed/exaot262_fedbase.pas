unit ExAot262_fedBase;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from fed/fedBase.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init262(var Image: TCodeModule);
procedure Run262(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init262(var Image: TCodeModule);
  const DataBytes: array[0..471] of Byte = (
    102,101,100,66,97,115,101,0,192,9,0,0,216,9,0,0,4,10,0,0,117,11,0,0,223,10,0,0,49,11,0,0,
    91,11,0,0,202,11,0,0,234,11,0,0,68,12,0,0,146,12,0,0,0,0,0,0,0,0,0,0,0,0,0,0,
    1,0,0,0,1,0,0,0,1,0,0,0,2,0,0,0,2,0,0,0,2,0,0,0,3,0,0,0,3,0,0,0,
    3,0,0,0,2,0,0,0,2,0,0,0,2,0,0,0,2,0,0,0,2,0,0,0,0,0,0,0,0,0,0,0,
    2,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,2,0,0,0,3,0,0,0,3,0,0,0,3,0,0,0,
    3,0,0,0,3,0,0,0,3,0,0,0,3,0,0,0,3,0,0,0,3,0,0,0,3,0,0,0,3,0,0,0,
    3,0,0,0,3,0,0,0,2,0,0,0,2,0,0,0,3,0,0,0,3,0,0,0,2,0,0,0,2,0,0,0,
    3,0,0,0,2,0,0,0,2,0,0,0,2,0,0,0,3,0,0,0,70,111,110,116,32,69,100,105,116,111,114,32,
    86,48,48,46,51,50,0,0,76,16,0,0,232,0,0,0,10,1,0,0,108,1,0,0,180,1,0,0,193,1,0,0,
    225,5,0,0,125,6,0,0,208,2,0,0,74,10,0,0,229,2,0,0,72,3,0,0,145,4,0,0,191,12,0,0,
    112,0,0,0,218,1,0,0,226,1,0,0,234,1,0,0,96,2,0,0,76,4,0,0,90,6,0,0,157,7,0,0,
    40,9,0,0,143,8,0,0,138,10,0,0,139,11,0,0,134,14,0,0,125,15,0,0,22,0,0,0,8,0,0,0,
    20,0,0,0,8,0,0,0,18,0,0,0,0,1,0,0,17,0,0,0,0,1,0,0,10,0,0,0,4,0,0,0,
    9,0,0,0,4,0,0,0,8,0,0,0,4,0,0,0,7,0,0,0,4,0,0,0,6,0,0,0,4,0,0,0,
    5,0,0,0,4,0,0,0,4,0,0,0,4,0,0,0,3,0,0,0,10,0,0,0);

  begin with Image do begin
    Name := 'fedBase'; Path := Name+'.pas';
    Pool := 66; Procs := 28; Code := Procs;
    Multi := 12; Extra := 566;
    Globals := 40; SetLength(Imports,16);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 7;
    Imports[1].Target := 131;
    Imports[2].Target := 46;
    Imports[3].Target := 37;
    Imports[4].Target := 72;
    Imports[5].Target := 36;
    Imports[6].Target := 132;
    Imports[7].Target := 128;
    Imports[8].Target := 130;
    Imports[9].Target := 129;
    Imports[10].Target := 35;
    Imports[11].Target := 55;
    Imports[12].Target := 56;
    Imports[13].Target := 67;
    Imports[14].Target := 66;
    Imports[15].Target := 68;
  end end;

procedure Run262(var PC: Integer; const D: TDirectContext);
  procedure Routine14;
  label B112, B124, B147, B149, B152, B159, B164, B176, B188, B193, B200, B205, B217, B229;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      112: goto B112;
      124: goto B124;
      147: goto B147;
      149: goto B149;
      152: goto B152;
      159: goto B159;
      164: goto B164;
      176: goto B176;
      188: goto B188;
      193: goto B193;
      200: goto B200;
      205: goto B205;
      217: goto B217;
      229: goto B229;
    else D.Trap('invalid continuation') end;
  B112:
    D.SaveValues();
    v1 := D.Reserve(10);
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Global(3)];
    D.ForwardWords(v1,v2,10);
    v3 := D.Words[D.Check(D.Frame^-1)];
    if v3=0 then begin D.Step(149); goto B149 end else begin D.Step(124); goto B124 end;
  B124:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.ExternalWord(D.Target(10),11);
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Words[D.Global(2)];
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := LongInt(Int64(v5) + (1));
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := LongInt(Int64(v7) + (1));
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := LongInt(Int64(v9) - (1));
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := LongInt(Int64(v11) - (1));
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(v10);
    D.ResultWord(v12);
    PC := 147;
    D.Invoke(D.Target(9),10);
    Exit;
  B147:
    D.Release(1);
    begin D.Step(149); goto B149 end;
  B149:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=0 then begin D.Step(159); goto B159 end else begin D.Step(152); goto B152 end;
  B152:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.ExternalWord(D.Target(10),10);
    D.Words[D.Check(Int64(v1)+2)] := v2;
    begin D.Step(164); goto B164 end;
  B159:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.ExternalWord(D.Target(10),12);
    D.Words[D.Check(Int64(v1)+2)] := v2;
    begin D.Step(164); goto B164 end;
  B164:
    v1 := D.Words[D.Global(2)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := LongInt(Int64(v4) + (1));
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 176;
    D.Invoke(D.Target(9),8);
    Exit;
  B176:
    D.Release(1);
    v1 := D.Words[D.Global(2)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 188;
    D.Invoke(D.Target(9),8);
    Exit;
  B188:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=0 then begin D.Step(200); goto B200 end else begin D.Step(193); goto B193 end;
  B193:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.ExternalWord(D.Target(10),12);
    D.Words[D.Check(Int64(v1)+2)] := v2;
    begin D.Step(205); goto B205 end;
  B200:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.ExternalWord(D.Target(10),10);
    D.Words[D.Check(Int64(v1)+2)] := v2;
    begin D.Step(205); goto B205 end;
  B205:
    v1 := D.Words[D.Global(2)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := LongInt(Int64(v6) - (1));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v7);
    PC := 217;
    D.Invoke(D.Target(9),8);
    Exit;
  B217:
    D.Release(1);
    v1 := D.Words[D.Global(2)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 229;
    D.Invoke(D.Target(9),8);
    Exit;
  B229:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B232, B263;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24: LongInt;
  begin
    case PC of
      232: goto B232;
      263: goto B263;
    else D.Trap('invalid continuation') end;
  B232:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := 3+1;
    v6 := D.Reserve(v5);
    D.Words[D.Check(D.Frame^+6)] := v6;
    D.CopyWords(v6,v4,v5);
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v7);
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    v11 := D.Words[D.Check(D.Frame^+6)];
    v12 := D.Words[D.Check(Int64(v11)+1)];
    v13 := D.Words[D.Check(D.Frame^+6)];
    v14 := D.Words[D.Check(Int64(v13)+0)];
    v15 := D.Words[D.Check(D.Frame^+6)];
    v16 := D.Words[D.Check(Int64(v15)+2)];
    v17 := LongInt(Int64(v14) + (v16));
    v18 := LongInt(Int64(v17) - (1));
    v19 := D.Words[D.Check(D.Frame^+6)];
    v20 := D.Words[D.Check(Int64(v19)+1)];
    v21 := D.Words[D.Check(D.Frame^+6)];
    v22 := D.Words[D.Check(Int64(v21)+3)];
    v23 := LongInt(Int64(v20) + (v22));
    v24 := LongInt(Int64(v23) - (1));
    D.ResultWord(v8);
    D.ResultWord(v10);
    D.ResultWord(v12);
    D.ResultWord(v18);
    D.ResultWord(v24);
    PC := 263;
    D.Enter(14,D.Frame^);
    Exit;
  B263:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B266, B361;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40, v41: LongInt;
  begin
    case PC of
      266: goto B266;
      361: goto B361;
    else D.Trap('invalid continuation') end;
  B266:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Reserve(4);
    D.Words[D.Check(D.Frame^-1)] := v2;
    D.ForwardWords(v2,v1,4);
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := v4 div 4+1;
    v6 := D.Reserve(v5);
    D.Words[D.Check(D.Frame^+7)] := v6;
    D.CopyWords(v6,v3,v5);
    v7 := D.Reserve(10);
    D.Words[D.Check(D.Frame^+9)] := v7;
    v8 := D.Words[D.Check(D.Frame^-1)];
    Inc(D.Words[D.Check(v8)],1);
    v9 := D.Words[D.Check(D.Frame^-1)];
    v10 := LongInt(Int64(v9) + (1));
    Inc(D.Words[D.Check(v10)],1);
    v11 := D.Words[D.Check(D.Frame^-1)];
    v12 := LongInt(Int64(v11) + (2));
    Inc(D.Words[D.Check(v12)],2);
    v13 := D.Words[D.Check(D.Frame^-1)];
    v14 := LongInt(Int64(v13) + (2));
    Inc(D.Words[D.Check(v14)],2);
    v15 := D.Words[D.Check(D.Frame^+9)];
    v16 := D.Words[D.Global(3)];
    D.ForwardWords(v15,v16,10);
    v17 := D.Words[D.Check(D.Frame^+9)];
    v18 := D.ExternalWord(D.Target(10),9);
    D.Words[D.Check(Int64(v17)+2)] := v18;
    v19 := D.Words[D.Check(D.Frame^+9)];
    v20 := LongInt(Int64(v19) + (4));
    v21 := D.Words[D.Check(D.Frame^-1)];
    D.ForwardWords(v20,v21,4);
    v22 := D.Words[D.Check(D.Frame^+9)];
    v23 := D.ExternalWord(D.Target(10),11);
    D.Words[D.Check(Int64(v22)+3)] := v23;
    v24 := D.Reserve(4);
    v25 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v24)+0)] := v25;
    v26 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v24)+1)] := v26;
    v27 := D.Words[D.Check(D.Frame^-1)];
    v28 := D.Words[D.Check(Int64(v27)+0)];
    v29 := D.Words[D.Check(D.Frame^+8)];
    v30 := LongInt(Int64(v28) + (v29));
    D.Words[D.Check(Int64(v24)+2)] := v30;
    v31 := D.Words[D.Check(D.Frame^-1)];
    v32 := D.Words[D.Check(Int64(v31)+1)];
    v33 := LongInt(Int64(v32) + (1));
    v34 := D.ExternalWord(D.Target(10),18);
    v35 := D.Words[D.Check(Int64(v34)+7)];
    v36 := LongInt(Int64(v33) + (v35));
    D.Words[D.Check(Int64(v24)+3)] := v36;
    v37 := D.ExternalWord(D.Target(10),18);
    v38 := D.Words[D.Check(D.Frame^+7)];
    v39 := D.Words[D.Check(D.Frame^+6)];
    v40 := D.Words[D.Check(D.Frame^+5)];
    v41 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v37);
    D.ResultWord(v38);
    D.ResultWord(v39);
    D.ResultWord(v40);
    D.ResultWord(v41);
    PC := 361;
    D.Invoke(D.Target(9),29);
    Exit;
  B361:
    D.Release(4);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B364, B402, B433;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22: LongInt;
  begin
    case PC of
      364: goto B364;
      402: goto B402;
      433: goto B433;
    else D.Trap('invalid continuation') end;
  B364:
    D.Reserve(1);
    v1 := D.Reserve(10);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(3)];
    D.ForwardWords(v1,v2,10);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.ExternalWord(D.Target(10),10);
    D.Words[D.Check(Int64(v3)+2)] := v4;
    v5 := D.Words[D.Global(2)];
    D.Store(v5);
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Global(4)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := D.Words[D.Global(4)];
    v10 := D.Words[D.Check(Int64(v9)+1)];
    v11 := D.Words[D.Global(4)];
    v12 := D.Words[D.Check(Int64(v11)+0)];
    v13 := D.Words[D.Global(4)];
    v14 := D.Words[D.Check(Int64(v13)+2)];
    v15 := LongInt(Int64(v12) + (v14));
    v16 := LongInt(Int64(v15) - (1));
    v17 := D.Words[D.Global(4)];
    v18 := D.Words[D.Check(Int64(v17)+1)];
    v19 := D.Words[D.Global(4)];
    v20 := D.Words[D.Check(Int64(v19)+3)];
    v21 := LongInt(Int64(v18) + (v20));
    v22 := LongInt(Int64(v21) - (1));
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(v10);
    D.ResultWord(v16);
    D.ResultWord(v22);
    PC := 402;
    D.Invoke(D.Target(9),10);
    Exit;
  B402:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(10),9);
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Words[D.Global(2)];
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Global(4)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Global(4)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    v9 := D.Words[D.Global(4)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    v11 := D.Words[D.Global(4)];
    v12 := D.Words[D.Check(Int64(v11)+2)];
    v13 := LongInt(Int64(v10) + (v12));
    v14 := LongInt(Int64(v13) - (1));
    v15 := D.Words[D.Global(4)];
    v16 := D.Words[D.Check(Int64(v15)+1)];
    v17 := D.Words[D.Global(4)];
    v18 := D.Words[D.Check(Int64(v17)+3)];
    v19 := LongInt(Int64(v16) + (v18));
    v20 := LongInt(Int64(v19) - (1));
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(v14);
    D.ResultWord(v20);
    PC := 433;
    D.Invoke(D.Target(9),11);
    Exit;
  B433:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B436;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      436: goto B436;
    else D.Trap('invalid continuation') end;
  B436:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v4) - (1));
    v6 := LongInt(Int64(v3) - (1));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.Graphics(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B449;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      449: goto B449;
    else D.Trap('invalid continuation') end;
  B449:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.ExternalWord(D.Target(15),6);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v2) - (v4));
    v6 := D.ExternalWord(D.Target(15),7);
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    v9 := LongInt(Int64(v6) - (v8));
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.Words[D.Check(Int64(v10)+3)];
    v12 := D.Words[D.Check(D.Frame^+4)];
    v13 := D.Words[D.Check(Int64(v12)+2)];
    v14 := LongInt(Int64(v13) - (1));
    v15 := LongInt(Int64(v11) - (1));
    D.ResultWord(v5);
    D.ResultWord(v9);
    D.ResultWord(v14);
    D.ResultWord(v15);
    D.Graphics(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B474;
  var v1: LongInt;
  begin
    case PC of
      474: goto B474;
    else D.Trap('invalid continuation') end;
  B474:
    D.Words[D.Global(15)] := 0;
    v1 := D.ExternalWord(D.Target(7),4);
    D.Words[D.Global(16)] := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B482;
  var v1: LongInt;
  begin
    case PC of
      482: goto B482;
    else D.Trap('invalid continuation') end;
  B482:
    D.Words[D.Global(15)] := 0;
    v1 := D.ExternalWord(D.Target(13),3);
    D.Words[D.Global(16)] := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B490, B501, B510, B512, B523, B532, B535, B538, B548, B549, B566;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      490: goto B490;
      501: goto B501;
      510: goto B510;
      512: goto B512;
      523: goto B523;
      532: goto B532;
      535: goto B535;
      538: goto B538;
      548: goto B548;
      549: goto B549;
      566: goto B566;
    else D.Trap('invalid continuation') end;
  B490:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Global(18)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    v5 := Ord(v4=0);
    if v5=0 then begin D.ResultWord(0); begin D.Step(510); goto B510 end end else begin D.Step(501); goto B501 end;
  B501:
    v1 := D.Words[D.Global(17)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := Ord(v3 = 2147483520);
    D.ResultWord(v4);
    begin D.Step(510); goto B510 end;
  B510:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(532); goto B532 end end else begin D.Step(512); goto B512 end;
  B512:
    v1 := D.Words[D.Global(18)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := Ord(v3 > 0);
    if v4=0 then begin D.ResultWord(0); begin D.Step(532); goto B532 end end else begin D.Step(523); goto B523 end;
  B523:
    v1 := D.Words[D.Global(17)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := Ord(v3 <> 2147483520);
    D.ResultWord(v4);
    begin D.Step(532); goto B532 end;
  B532:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(538); goto B538 end else begin D.Step(535); goto B535 end;
  B535:
    D.Trap('TRAP 72');
    Exit;
  B538:
    v1 := D.Words[D.Global(18)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(549); goto B549 end else begin D.Step(548); goto B548 end;
  B548:
    D.ReturnFrame();
    Exit;
  B549:
    v1 := D.Words[D.Global(17)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Global(18)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    if (v5<0) or (v5>255) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v4)+(v5))];
    D.ResultWord(v3);
    D.ResultWord(v6);
    PC := 566;
    D.Invoke(D.Target(13),5);
    Exit;
  B566:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Check(Int64(v1)+16)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>255) then D.Trap('range');
    D.Bytes[D.ByteIndex(v2,v3)] := Byte(0);
    v4 := D.Words[D.Global(18)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    if (v5<0) or (v5>255) then D.Trap('range');
    D.Words[D.Check(Int64(v4)+(v5))] := 0;
    v6 := D.Words[D.Global(12)];
    v7 := D.Words[D.Check(Int64(v6)+14)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    if (v8<0) or (v8>255) then D.Trap('range');
    D.Bytes[D.ByteIndex(v7,v8)] := Byte(0);
    v9 := D.Words[D.Global(17)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    if (v10<0) or (v10>255) then D.Trap('range');
    D.Words[D.Check(Int64(v9)+(v10))] := 2147483520;
    v11 := D.Words[D.Global(12)];
    v12 := D.Words[D.Check(Int64(v11)+15)];
    v13 := D.Words[D.Check(D.Frame^+4)];
    if (v13<0) or (v13>255) then D.Trap('range');
    D.Bytes[D.ByteIndex(v12,v13)] := Byte(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B608, B612, B643, B649, B651, B668, B685;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      608: goto B608;
      612: goto B612;
      643: goto B643;
      649: goto B649;
      651: goto B651;
      668: goto B668;
      685: goto B685;
    else D.Trap('invalid continuation') end;
  B608:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 612;
    D.Enter(17,D.Frame^);
    Exit;
  B612:
    v1 := D.Words[D.Global(18)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v3) * (v4));
    v6 := D.Check(Int64(v5)+31);
    v7 := SarLongInt(v6,5 and 31);
    D.Words[D.Check(Int64(v1)+(v2))] := v7;
    v8 := D.Words[D.Global(17)];
    v9 := D.Words[D.Check(D.Frame^+8)];
    if (v9<0) or (v9>255) then D.Trap('range');
    v10 := LongInt(Int64(v8) + (v9));
    v11 := D.Words[D.Global(18)];
    v12 := D.Words[D.Check(D.Frame^+8)];
    if (v12<0) or (v12>255) then D.Trap('range');
    v13 := D.Words[D.Check(Int64(v11)+(v12))];
    D.ResultWord(v10);
    D.ResultWord(v13);
    PC := 643;
    D.Invoke(D.Target(13),4);
    Exit;
  B643:
    v1 := D.ExternalWord(D.Target(13),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(668); goto B668 end else begin D.Step(649); goto B649 end;
  B649:
    PC := 651;
    D.Enter(16,D.Frame^);
    Exit;
  B651:
    v1 := D.Words[D.Global(18)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>255) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v2))] := 0;
    v3 := D.Words[D.Global(17)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    if (v4<0) or (v4>255) then D.Trap('range');
    D.Words[D.Check(Int64(v3)+(v4))] := 2147483520;
    D.ReturnFrame();
    Exit;
  B668:
    v1 := D.Words[D.Global(17)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := D.Words[D.Global(18)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    if (v5<0) or (v5>255) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v4)+(v5))];
    D.ResultWord(v3);
    D.ResultWord(v6);
    PC := 685;
    D.Invoke(D.Target(6),3);
    Exit;
  B685:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Check(Int64(v1)+17)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.Bytes[D.ByteIndex(v2,v3)] := Byte(v4);
    v5 := D.Words[D.Global(12)];
    v6 := D.Words[D.Check(Int64(v5)+16)];
    v7 := D.Words[D.Check(D.Frame^+8)];
    if (v7<0) or (v7>255) then D.Trap('range');
    v8 := D.Words[D.Check(D.Frame^+6)];
    D.Bytes[D.ByteIndex(v6,v7)] := Byte(v8);
    v9 := D.Words[D.Global(12)];
    v10 := D.Words[D.Check(Int64(v9)+14)];
    v11 := D.Words[D.Check(D.Frame^+8)];
    if (v11<0) or (v11>255) then D.Trap('range');
    v12 := D.Words[D.Check(D.Frame^+5)];
    D.Bytes[D.ByteIndex(v10,v11)] := Byte(v12);
    v13 := D.Words[D.Global(12)];
    v14 := D.Words[D.Check(Int64(v13)+15)];
    v15 := D.Words[D.Check(D.Frame^+8)];
    if (v15<0) or (v15>255) then D.Trap('range');
    v16 := D.Words[D.Check(D.Frame^+4)];
    D.Bytes[D.ByteIndex(v14,v15)] := Byte(v16);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B720, B734;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      720: goto B720;
      734: goto B734;
    else D.Trap('invalid continuation') end;
  B720:
    D.SaveValues();
    v1 := D.Global(12);
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := v6 or (4);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v7);
    PC := 734;
    D.Invoke(D.Target(7),1);
    Exit;
  B734:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Global(13)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Global(14)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B741, B748, B751, B760, B765, B766, B774, B782, B788, B796, B804, B812, B820, B829, B839;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      741: goto B741;
      748: goto B748;
      751: goto B751;
      760: goto B760;
      765: goto B765;
      766: goto B766;
      774: goto B774;
      782: goto B782;
      788: goto B788;
      796: goto B796;
      804: goto B804;
      812: goto B812;
      820: goto B820;
      829: goto B829;
      839: goto B839;
    else D.Trap('invalid continuation') end;
  B741:
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 255;
    begin D.Step(748); goto B748 end;
  B748:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 751;
    D.Enter(17,D.Frame^);
    Exit;
  B751:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(748); goto B748 end else begin D.Step(760); goto B760 end;
  B760:
    v1 := D.Words[D.Global(12)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(766); goto B766 end else begin D.Step(765); goto B765 end;
  B765:
    D.ReturnFrame();
    Exit;
  B766:
    v1 := D.Words[D.Global(12)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := 1 and (v3);
    if v4=0 then begin D.Step(782); goto B782 end else begin D.Step(774); goto B774 end;
  B774:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (12));
    D.ResultWord(v2);
    D.ResultWord(64);
    PC := 782;
    D.Invoke(D.Target(13),5);
    Exit;
  B782:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(796); goto B796 end else begin D.Step(788); goto B788 end;
  B788:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 796;
    D.Invoke(D.Target(13),5);
    Exit;
  B796:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (15));
    D.ResultWord(v2);
    D.ResultWord(64);
    PC := 804;
    D.Invoke(D.Target(13),5);
    Exit;
  B804:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (14));
    D.ResultWord(v2);
    D.ResultWord(64);
    PC := 812;
    D.Invoke(D.Target(13),5);
    Exit;
  B812:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(Int64(v1)+16);
    D.ResultWord(v2);
    D.ResultWord(64);
    PC := 820;
    D.Invoke(D.Target(13),5);
    Exit;
  B820:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(Int64(v1)+18);
    D.ResultWord(v2);
    D.ResultWord(256);
    PC := 829;
    D.Invoke(D.Target(13),5);
    Exit;
  B829:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+4)] := 0;
    v2 := D.Global(12);
    D.ResultWord(v2);
    D.ResultWord(19);
    PC := 839;
    D.Invoke(D.Target(13),5);
    Exit;
  B839:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B840, B857, B863, B864, B865, B869, B875, B876, B877, B884, B892, B912, B924, B927, B949, B957, B963, B980, B1011, B1017, B1019, B1020, B1021, B1050, B1070, B1079, B1087;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      840: goto B840;
      857: goto B857;
      863: goto B863;
      864: goto B864;
      865: goto B865;
      869: goto B869;
      875: goto B875;
      876: goto B876;
      877: goto B877;
      884: goto B884;
      892: goto B892;
      912: goto B912;
      924: goto B924;
      927: goto B927;
      949: goto B949;
      957: goto B957;
      963: goto B963;
      980: goto B980;
      1011: goto B1011;
      1017: goto B1017;
      1019: goto B1019;
      1020: goto B1020;
      1021: goto B1021;
      1050: goto B1050;
      1070: goto B1070;
      1079: goto B1079;
      1087: goto B1087;
    else D.Trap('invalid continuation') end;
  B840:
    D.Reserve(9);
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
    D.Words[D.Global(15)] := 1;
    v7 := D.Global(12);
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 857;
    D.Invoke(D.Target(7),3);
    Exit;
  B857:
    v1 := D.ExternalWord(D.Target(7),3);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(865); goto B865 end else begin D.Step(863); goto B863 end;
  B863:
    PC := 864;
    D.Enter(15,D.Frame^);
    Exit;
  B864:
    D.ReturnFrame();
    Exit;
  B865:
    v1 := D.Words[D.Global(12)];
    D.ResultWord(v1);
    PC := 869;
    D.Invoke(D.Target(7),5);
    Exit;
  B869:
    v1 := D.ExternalWord(D.Target(7),3);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(877); goto B877 end else begin D.Step(875); goto B875 end;
  B875:
    PC := 876;
    D.Enter(15,D.Frame^);
    Exit;
  B876:
    D.ReturnFrame();
    Exit;
  B877:
    v1 := D.Words[D.Global(18)];
    D.ResultWord(v1);
    D.ResultWord(255);
    PC := 884;
    D.Invoke(D.Target(6),5);
    Exit;
  B884:
    v1 := D.Words[D.Global(17)];
    D.ResultWord(v1);
    D.ResultWord(255);
    D.ResultWord(2147483520);
    PC := 892;
    D.Invoke(D.Target(6),6);
    Exit;
  B892:
    v1 := D.Words[D.Global(12)];
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := v2 and (1);
    v4 := Ord(v3 <> 0);
    D.Words[D.Check(D.Frame^+10)] := v4;
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := D.Words[D.Check(Int64(v5)+10)];
    D.Words[D.Check(D.Frame^+6)] := v6;
    v7 := D.Words[D.Check(D.Frame^+11)];
    v8 := D.Words[D.Check(Int64(v7)+11)];
    D.Words[D.Check(D.Frame^+12)] := v8;
    v9 := Ord(v6 <= v8);
    if v9=0 then begin D.Step(1079); goto B1079 end else begin D.Step(912); goto B912 end;
  B912:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+18)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    v5 := Ord(v4 >= 0);
    if v5=0 then begin D.Step(1070); goto B1070 end else begin D.Step(924); goto B924 end;
  B924:
    v1 := D.Words[D.Check(D.Frame^+10)];
    if v1=0 then begin D.Step(980); goto B980 end else begin D.Step(927); goto B927 end;
  B927:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+17)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v2,v3)];
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := D.Words[D.Check(Int64(v5)+13)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    if (v7<0) or (v7>255) then D.Trap('range');
    v8 := D.Bytes[D.ByteIndex(v6,v7)];
    D.Words[D.Check(D.Frame^+9)] := v8;
    v9 := D.Words[D.Check(D.Frame^+8)];
    v10 := D.Words[D.Check(D.Frame^+9)];
    v11 := Ord(v9 < v10);
    if v11=0 then begin D.Step(957); goto B957 end else begin D.Step(949); goto B949 end;
  B949:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := LongInt(Int64(v1) - (v2));
    D.Words[D.Check(D.Frame^+9)] := v3;
    D.Words[D.Check(D.Frame^+8)] := 0;
    begin D.Step(963); goto B963 end;
  B957:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v1) - (v2));
    D.Words[D.Check(D.Frame^+8)] := v3;
    D.Words[D.Check(D.Frame^+9)] := 0;
    begin D.Step(963); goto B963 end;
  B963:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+17)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.Bytes[D.ByteIndex(v2,v3)] := Byte(v4);
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := D.Words[D.Check(Int64(v5)+13)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    if (v7<0) or (v7>255) then D.Trap('range');
    v8 := D.Words[D.Check(D.Frame^+9)];
    D.Bytes[D.ByteIndex(v6,v7)] := Byte(v8);
    begin D.Step(980); goto B980 end;
  B980:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+14)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v2,v3)];
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := D.Words[D.Check(Int64(v5)+15)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    if (v7<0) or (v7>255) then D.Trap('range');
    v8 := D.Bytes[D.ByteIndex(v6,v7)];
    v9 := LongInt(Int64(v4) * (v8));
    D.Words[D.Check(D.Frame^+7)] := v9;
    v10 := D.Words[D.Global(17)];
    v11 := D.Words[D.Check(D.Frame^+6)];
    if (v11<0) or (v11>255) then D.Trap('range');
    v12 := LongInt(Int64(v10) + (v11));
    v13 := D.Words[D.Check(D.Frame^+7)];
    v14 := D.Check(Int64(v13)+31);
    v15 := SarLongInt(v14,5 and 31);
    D.ResultWord(v12);
    D.ResultWord(v15);
    PC := 1011;
    D.Invoke(D.Target(13),4);
    Exit;
  B1011:
    v1 := D.ExternalWord(D.Target(13),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1021); goto B1021 end else begin D.Step(1017); goto B1017 end;
  B1017:
    PC := 1019;
    D.Enter(16,D.Frame^);
    Exit;
  B1019:
    PC := 1020;
    D.Enter(10,D.Frame^);
    Exit;
  B1020:
    D.ReturnFrame();
    Exit;
  B1021:
    v1 := D.Words[D.Global(18)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Check(Int64(v3)+31);
    v5 := SarLongInt(v4,5 and 31);
    D.Words[D.Check(Int64(v1)+(v2))] := v5;
    v6 := D.Words[D.Global(17)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    if (v7<0) or (v7>255) then D.Trap('range');
    v8 := D.Words[D.Check(Int64(v6)+(v7))];
    v9 := D.Words[D.Global(18)];
    v10 := D.Words[D.Check(D.Frame^+6)];
    if (v10<0) or (v10>255) then D.Trap('range');
    v11 := D.Words[D.Check(Int64(v9)+(v10))];
    D.ResultWord(v8);
    D.ResultWord(v11);
    PC := 1050;
    D.Invoke(D.Target(6),3);
    Exit;
  B1050:
    v1 := D.Words[D.Global(17)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := D.Words[D.Check(D.Frame^+11)];
    v7 := D.Words[D.Check(Int64(v6)+18)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    if (v8<0) or (v8>255) then D.Trap('range');
    v9 := D.Words[D.Check(Int64(v7)+(v8))];
    v10 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v3);
    D.ResultWord(0);
    D.ResultWord(v5);
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.BitTransfer(False);
    begin D.Step(1070); goto B1070 end;
  B1070:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(912); goto B912 end else begin D.Step(1079); goto B1079 end;
  B1079:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 1087;
    D.Invoke(D.Target(13),5);
    Exit;
  B1087:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v1)+2)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v2)+6)] := 0;
    v3 := D.Words[D.Global(12)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Global(13)] := v4;
    v5 := D.Words[D.Global(12)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    D.Words[D.Global(14)] := v6;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B1100, B1142, B1147, B1154, B1165;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19: LongInt;
  begin
    case PC of
      1100: goto B1100;
      1142: goto B1142;
      1147: goto B1147;
      1154: goto B1154;
      1165: goto B1165;
    else D.Trap('invalid continuation') end;
  B1100:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(17)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    if (v4<0) or (v4>255) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v3)+(v4))];
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := D.Words[D.Global(17)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    if (v7<0) or (v7>255) then D.Trap('range');
    v8 := D.Words[D.Check(Int64(v6)+(v7))];
    D.Words[D.Check(D.Frame^+7)] := v8;
    D.Words[D.Check(D.Frame^+8)] := 0;
    v9 := D.Words[D.Global(12)];
    v10 := D.Words[D.Check(Int64(v9)+14)];
    v11 := D.Words[D.Check(D.Frame^+5)];
    if (v11<0) or (v11>255) then D.Trap('range');
    v12 := D.Bytes[D.ByteIndex(v10,v11)];
    v13 := D.Words[D.Global(12)];
    v14 := D.Words[D.Check(Int64(v13)+15)];
    v15 := D.Words[D.Check(D.Frame^+5)];
    if (v15<0) or (v15>255) then D.Trap('range');
    v16 := D.Bytes[D.ByteIndex(v14,v15)];
    v17 := LongInt(Int64(v12) * (v16));
    v18 := D.Check(Int64(v17)+31);
    v19 := SarLongInt(v18,5 and 31);
    D.Words[D.Check(D.Frame^+9)] := v19;
    begin D.Step(1142); goto B1142 end;
  B1142:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(1165); goto B1165 end else begin D.Step(1147); goto B1147 end;
  B1147:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v2 = v4);
    if v5=0 then begin D.Step(1165); goto B1165 end else begin D.Step(1154); goto B1154 end;
  B1154:
    v1 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v2)],1);
    v3 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v3)],1);
    begin D.Step(1142); goto B1142 end;
  B1165:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := Ord(v1 = v2);
    D.ResultWord(v3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B1169, B1192, B1205, B1216, B1219, B1224, B1251, B1262, B1279, B1296, B1300, B1302, B1311, B1316, B1325, B1336, B1342, B1344, B1345, B1359, B1369, B1382, B1393, B1403, B1447, B1468, B1477, B1483, B1489, B1490, B1498;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23: LongInt;
  begin
    case PC of
      1169: goto B1169;
      1192: goto B1192;
      1205: goto B1205;
      1216: goto B1216;
      1219: goto B1219;
      1224: goto B1224;
      1251: goto B1251;
      1262: goto B1262;
      1279: goto B1279;
      1296: goto B1296;
      1300: goto B1300;
      1302: goto B1302;
      1311: goto B1311;
      1316: goto B1316;
      1325: goto B1325;
      1336: goto B1336;
      1342: goto B1342;
      1344: goto B1344;
      1345: goto B1345;
      1359: goto B1359;
      1369: goto B1369;
      1382: goto B1382;
      1393: goto B1393;
      1403: goto B1403;
      1447: goto B1447;
      1468: goto B1468;
      1477: goto B1477;
      1483: goto B1483;
      1489: goto B1489;
      1490: goto B1490;
      1498: goto B1498;
    else D.Trap('invalid continuation') end;
  B1169:
    D.Reserve(10);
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
    v7 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+6)] := v7;
    D.Words[D.Global(15)] := 1;
    D.Words[D.Check(D.Frame^+10)] := 0;
    v8 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v8);
    D.ResultWord(63);
    D.ResultWord(0);
    PC := 1192;
    D.Invoke(D.Target(6),6);
    Exit;
  B1192:
    v1 := D.Words[D.Global(12)];
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := D.Words[D.Check(Int64(v1)+10)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := D.Words[D.Check(Int64(v3)+11)];
    D.Words[D.Check(D.Frame^+13)] := v4;
    v5 := Ord(v2 <= v4);
    if v5=0 then begin D.Step(1325); goto B1325 end else begin D.Step(1205); goto B1205 end;
  B1205:
    v1 := D.Words[D.Global(17)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := Ord(v3 <> 2147483520);
    if v4=0 then begin D.Step(1316); goto B1316 end else begin D.Step(1216); goto B1216 end;
  B1216:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    begin D.Step(1219); goto B1219 end;
  B1219:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(1251); goto B1251 end else begin D.Step(1224); goto B1224 end;
  B1224:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v3);
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := D.Words[D.Check(D.Frame^+12)];
    v6 := D.Words[D.Check(Int64(v5)+14)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    if (v7<0) or (v7>255) then D.Trap('range');
    v8 := D.Bytes[D.ByteIndex(v6,v7)];
    v9 := D.Words[D.Check(D.Frame^+12)];
    v10 := D.Words[D.Check(Int64(v9)+15)];
    v11 := D.Words[D.Check(D.Frame^+7)];
    if (v11<0) or (v11>255) then D.Trap('range');
    v12 := D.Bytes[D.ByteIndex(v10,v11)];
    v13 := LongInt(Int64(v8) * (v12));
    v14 := LongInt(Int64(v4) + (v13));
    D.Words[D.Check(D.Frame^+10)] := v14;
    begin D.Step(1316); goto B1316 end;
  B1251:
    v1 := D.Words[D.Global(17)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := Ord(v3 <> 2147483520);
    if v4=0 then begin D.Step(1311); goto B1311 end else begin D.Step(1262); goto B1262 end;
  B1262:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+14)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v2,v3)];
    v5 := D.Words[D.Check(D.Frame^+12)];
    v6 := D.Words[D.Check(Int64(v5)+14)];
    v7 := D.Words[D.Check(D.Frame^+8)];
    if (v7<0) or (v7>255) then D.Trap('range');
    v8 := D.Bytes[D.ByteIndex(v6,v7)];
    v9 := Ord(v4 = v8);
    if v9=0 then begin D.Step(1311); goto B1311 end else begin D.Step(1279); goto B1279 end;
  B1279:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+15)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v2,v3)];
    v5 := D.Words[D.Check(D.Frame^+12)];
    v6 := D.Words[D.Check(Int64(v5)+15)];
    v7 := D.Words[D.Check(D.Frame^+8)];
    if (v7<0) or (v7>255) then D.Trap('range');
    v8 := D.Bytes[D.ByteIndex(v6,v7)];
    v9 := Ord(v4 = v8);
    if v9=0 then begin D.Step(1311); goto B1311 end else begin D.Step(1296); goto B1296 end;
  B1296:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1300;
    D.Enter(19,D.Frame^);
    Exit;
  B1300:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1311); goto B1311 end else begin D.Step(1302); goto B1302 end;
  B1302:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v3);
    begin D.Step(1316); goto B1316 end;
  B1311:
    v1 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(1219); goto B1219 end;
  B1316:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1205); goto B1205 end else begin D.Step(1325); goto B1325 end;
  B1325:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Check(Int64(v3)+31);
    v5 := SarLongInt(v4,5 and 31);
    D.ResultWord(v2);
    D.ResultWord(v5);
    PC := 1336;
    D.Invoke(D.Target(13),4);
    Exit;
  B1336:
    v1 := D.ExternalWord(D.Target(13),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1345); goto B1345 end else begin D.Step(1342); goto B1342 end;
  B1342:
    PC := 1344;
    D.Enter(16,D.Frame^);
    Exit;
  B1344:
    D.ReturnFrame();
    Exit;
  B1345:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Check(Int64(v2)+31);
    v4 := SarLongInt(v3,5 and 31);
    D.Words[D.Check(Int64(v1)+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+12)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := D.Words[D.Check(D.Frame^+12)];
    v8 := D.Words[D.Check(Int64(v7)+6)];
    D.ResultWord(v6);
    D.ResultWord(v8);
    PC := 1359;
    D.Invoke(D.Target(6),3);
    Exit;
  B1359:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+18)];
    v3 := -(1);
    D.ResultWord(v2);
    D.ResultWord(255);
    D.ResultWord(v3);
    PC := 1369;
    D.Invoke(D.Target(6),6);
    Exit;
  B1369:
    D.Words[D.Check(D.Frame^+11)] := 0;
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := D.Words[D.Check(Int64(v3)+11)];
    D.Words[D.Check(D.Frame^+13)] := v4;
    v5 := Ord(v2 <= v4);
    if v5=0 then begin D.Step(1477); goto B1477 end else begin D.Step(1382); goto B1382 end;
  B1382:
    v1 := D.Words[D.Global(17)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := Ord(v3 <> 2147483520);
    if v4=0 then begin D.Step(1468); goto B1468 end else begin D.Step(1393); goto B1393 end;
  B1393:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(1447); goto B1447 end else begin D.Step(1403); goto B1403 end;
  B1403:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+14)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v2,v3)];
    v5 := D.Words[D.Check(D.Frame^+12)];
    v6 := D.Words[D.Check(Int64(v5)+15)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    if (v7<0) or (v7>255) then D.Trap('range');
    v8 := D.Bytes[D.ByteIndex(v6,v7)];
    v9 := LongInt(Int64(v4) * (v8));
    D.Words[D.Check(D.Frame^+10)] := v9;
    v10 := D.Words[D.Check(D.Frame^+12)];
    v11 := D.Words[D.Check(Int64(v10)+2)];
    v12 := D.Words[D.Check(D.Frame^+11)];
    v13 := D.Words[D.Global(17)];
    v14 := D.Words[D.Check(D.Frame^+7)];
    if (v14<0) or (v14>255) then D.Trap('range');
    v15 := D.Words[D.Check(Int64(v13)+(v14))];
    v16 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v11);
    D.ResultWord(v12);
    D.ResultWord(v15);
    D.ResultWord(0);
    D.ResultWord(v16);
    D.BitTransfer(False);
    v17 := D.Words[D.Check(D.Frame^+12)];
    v18 := D.Words[D.Check(Int64(v17)+18)];
    v19 := D.Words[D.Check(D.Frame^+7)];
    if (v19<0) or (v19>255) then D.Trap('range');
    v20 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v18)+(v19))] := v20;
    v21 := D.Words[D.Check(D.Frame^+11)];
    v22 := D.Words[D.Check(D.Frame^+10)];
    v23 := LongInt(Int64(v21) + (v22));
    D.Words[D.Check(D.Frame^+11)] := v23;
    begin D.Step(1468); goto B1468 end;
  B1447:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+18)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := D.Words[D.Check(Int64(v4)+18)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    if (v7<0) or (v7>255) then D.Trap('range');
    v8 := D.Bytes[D.ByteIndex(v6,v7)];
    if (v8<0) or (v8>255) then D.Trap('range');
    v9 := D.Words[D.Check(Int64(v5)+(v8))];
    D.Words[D.Check(Int64(v2)+(v3))] := v9;
    begin D.Step(1468); goto B1468 end;
  B1468:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1382); goto B1382 end else begin D.Step(1477); goto B1477 end;
  B1477:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1483;
    D.Invoke(D.Target(7),4);
    Exit;
  B1483:
    v1 := D.ExternalWord(D.Target(7),3);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1490); goto B1490 end else begin D.Step(1489); goto B1489 end;
  B1489:
    PC := 1490;
    D.Enter(15,D.Frame^);
    Exit;
  B1490:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 1498;
    D.Invoke(D.Target(13),5);
    Exit;
  B1498:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v1)+2)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v2)+6)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B1505, B1526, B1537, B1538, B1602, B1625;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31: LongInt;
  begin
    case PC of
      1505: goto B1505;
      1526: goto B1526;
      1537: goto B1537;
      1538: goto B1538;
      1602: goto B1602;
      1625: goto B1625;
    else D.Trap('invalid continuation') end;
  B1505:
    D.Reserve(12);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    D.Words[D.Check(D.Frame^+13)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := LongInt(Cardinal(v6) shl (5 and 31));
    D.Words[D.Check(D.Frame^+12)] := v7;
    v8 := D.Words[D.Check(D.Frame^+13)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(Int64(v9)+1)];
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Words[D.Check(Int64(v11)+2)];
    v13 := LongInt(Int64(v10) * (v12));
    D.ResultWord(v8);
    D.ResultWord(v13);
    PC := 1526;
    D.Invoke(D.Target(6),3);
    Exit;
  B1526:
    v1 := D.Words[D.Global(17)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(1538); goto B1538 end else begin D.Step(1537); goto B1537 end;
  B1537:
    D.ReturnFrame();
    Exit;
  B1538:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Check(Int64(v1)+16)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v2,v3)];
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Global(17)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    if (v6<0) or (v6>255) then D.Trap('range');
    v7 := D.Words[D.Check(Int64(v5)+(v6))];
    D.Words[D.Check(D.Frame^+14)] := v7;
    v8 := D.Words[D.Global(12)];
    v9 := D.Words[D.Check(Int64(v8)+14)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    if (v10<0) or (v10>255) then D.Trap('range');
    v11 := D.Bytes[D.ByteIndex(v9,v10)];
    D.Words[D.Check(D.Frame^+8)] := v11;
    D.Words[D.Check(D.Frame^+10)] := 0;
    v12 := D.Words[D.Global(12)];
    v13 := D.Words[D.Check(Int64(v12)+15)];
    v14 := D.Words[D.Check(D.Frame^+4)];
    if (v14<0) or (v14>255) then D.Trap('range');
    v15 := D.Bytes[D.ByteIndex(v13,v14)];
    D.Words[D.Check(D.Frame^+9)] := v15;
    v16 := D.Words[D.Check(D.Frame^+5)];
    v17 := D.Words[D.Check(Int64(v16)+1)];
    v18 := D.Words[D.Check(D.Frame^+7)];
    v19 := LongInt(Int64(v17) - (v18));
    v20 := D.Words[D.Check(D.Frame^+9)];
    v21 := LongInt(Int64(v19) - (v20));
    v22 := D.Words[D.Check(D.Frame^+12)];
    v23 := LongInt(Int64(v21) * (v22));
    v24 := D.Words[D.Global(12)];
    v25 := D.Words[D.Check(Int64(v24)+17)];
    v26 := D.Words[D.Check(D.Frame^+4)];
    if (v26<0) or (v26>255) then D.Trap('range');
    v27 := D.Bytes[D.ByteIndex(v25,v26)];
    v28 := LongInt(Int64(v23) + (v27));
    D.Words[D.Check(D.Frame^+11)] := v28;
    D.Words[D.Check(D.Frame^+6)] := 0;
    v29 := D.Words[D.Check(D.Frame^+9)];
    v30 := LongInt(Int64(v29) - (1));
    D.Words[D.Check(D.Frame^+15)] := v30;
    v31 := Ord(v30 >= 0);
    if v31=0 then begin D.Step(1625); goto B1625 end else begin D.Step(1602); goto B1602 end;
  B1602:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.BitTransfer(False);
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := LongInt(Int64(v6) + (v7));
    D.Words[D.Check(D.Frame^+10)] := v8;
    v9 := D.Words[D.Check(D.Frame^+11)];
    v10 := D.Words[D.Check(D.Frame^+12)];
    v11 := LongInt(Int64(v9) + (v10));
    D.Words[D.Check(D.Frame^+11)] := v11;
    v12 := D.Words[D.Check(D.Frame^+6)];
    v13 := LongInt(Int64(v12) + (1));
    D.Words[D.Check(D.Frame^+6)] := v13;
    v14 := D.Words[D.Check(D.Frame^+15)];
    v15 := Ord(v13 > v14);
    if v15=0 then begin D.Step(1602); goto B1602 end else begin D.Step(1625); goto B1625 end;
  B1625:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B1626, B1641, B1645, B1647, B1659;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1626: goto B1626;
      1641: goto B1641;
      1645: goto B1645;
      1647: goto B1647;
      1659: goto B1659;
    else D.Trap('invalid continuation') end;
  B1626:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 0;
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := LongInt(Int64(v3) - (1));
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := Ord(v4 >= 0);
    if v5=0 then begin D.Step(1659); goto B1659 end else begin D.Step(1641); goto B1641 end;
  B1641:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=0 then begin D.Step(1647); goto B1647 end else begin D.Step(1645); goto B1645 end;
  B1645:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1647:
    v1 := D.Check(D.Frame^+4);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v2) + (1));
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := Ord(v3 > v4);
    if v5=0 then begin D.Step(1641); goto B1641 end else begin D.Step(1659); goto B1659 end;
  B1659:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B1661, B1695, B1707, B1711, B1714, B1729, B1731, B1736, B1738, B1752, B1757, B1760, B1762, B1765, B1766, B1768, B1777, B1782, B1796, B1803, B1812, B1816, B1825, B1830, B1850, B1857, B1866, B1898, B1902, B1903, B1917, B1948;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23: LongInt;
  begin
    case PC of
      1661: goto B1661;
      1695: goto B1695;
      1707: goto B1707;
      1711: goto B1711;
      1714: goto B1714;
      1729: goto B1729;
      1731: goto B1731;
      1736: goto B1736;
      1738: goto B1738;
      1752: goto B1752;
      1757: goto B1757;
      1760: goto B1760;
      1762: goto B1762;
      1765: goto B1765;
      1766: goto B1766;
      1768: goto B1768;
      1777: goto B1777;
      1782: goto B1782;
      1796: goto B1796;
      1803: goto B1803;
      1812: goto B1812;
      1816: goto B1816;
      1825: goto B1825;
      1830: goto B1830;
      1850: goto B1850;
      1857: goto B1857;
      1866: goto B1866;
      1898: goto B1898;
      1902: goto B1902;
      1903: goto B1903;
      1917: goto B1917;
      1948: goto B1948;
    else D.Trap('invalid continuation') end;
  B1661:
    D.Reserve(17);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+19)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := -(1);
    D.Words[D.Check(D.Frame^+11)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(Int64(v9)+1)];
    v11 := LongInt(Int64(v10) - (1));
    v12 := D.Words[D.Check(D.Frame^+6)];
    v13 := LongInt(Int64(v11) * (v12));
    v14 := LongInt(Int64(v8) + (v13));
    D.Words[D.Check(D.Frame^+17)] := v14;
    v15 := -(1);
    D.Words[D.Check(D.Frame^+12)] := v15;
    v16 := D.Words[D.Check(D.Frame^+19)];
    D.ResultWord(v16);
    D.ResultWord(7);
    PC := 1695;
    D.Invoke(D.Target(6),5);
    Exit;
  B1695:
    D.Words[D.Check(D.Frame^+7)] := 0;
    v1 := D.Words[D.Global(14)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+20)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(1752); goto B1752 end else begin D.Step(1707); goto B1707 end;
  B1707:
    v1 := D.Words[D.Check(D.Frame^+17)];
    D.ResultWord(v1);
    PC := 1711;
    D.Enter(20,D.Frame^);
    Exit;
  B1711:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1738); goto B1738 end else begin D.Step(1714); goto B1714 end;
  B1714:
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := D.Words[D.Check(D.Frame^+17)];
    v3 := D.Words[D.Global(13)];
    D.ResultWord(1);
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(v3);
    D.Graphics(2);
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := Ord(v4 < 0);
    if v5=0 then begin D.Step(1731); goto B1731 end else begin D.Step(1729); goto B1729 end;
  B1729:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+11)] := v1;
    begin D.Step(1731); goto B1731 end;
  B1731:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(1738); goto B1738 end else begin D.Step(1736); goto B1736 end;
  B1736:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+12)] := v1;
    begin D.Step(1738); goto B1738 end;
  B1738:
    v1 := D.Check(D.Frame^+17);
    v2 := D.Words[D.Check(D.Frame^+6)];
    Dec(D.Words[D.Check(v1)],v2);
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+20)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(1707); goto B1707 end else begin D.Step(1752); goto B1752 end;
  B1752:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 < 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1760); goto B1760 end end else begin D.Step(1757); goto B1757 end;
  B1757:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 < 0);
    D.ResultWord(v2);
    begin D.Step(1760); goto B1760 end;
  B1760:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1766); goto B1766 end else begin D.Step(1762); goto B1762 end;
  B1762:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1765;
    D.Enter(17,D.Frame^);
    Exit;
  B1765:
    D.ReturnFrame();
    Exit;
  B1766:
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(1768); goto B1768 end;
  B1768:
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>7) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(1782); goto B1782 end else begin D.Step(1777); goto B1777 end;
  B1777:
    v1 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(1768); goto B1768 end;
  B1782:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Cardinal(v1) shl (5 and 31));
    D.Words[D.Check(D.Frame^+13)] := v2;
    D.Words[D.Check(D.Frame^+15)] := 1;
    v3 := D.Words[D.Check(D.Frame^+19)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    if (v4<0) or (v4>7) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v3)+(v4))];
    D.Words[D.Check(D.Frame^+16)] := v5;
    begin D.Step(1796); goto B1796 end;
  B1796:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(D.Frame^+16)];
    v3 := v1 and (v2);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(1812); goto B1812 end else begin D.Step(1803); goto B1803 end;
  B1803:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := LongInt(RolDWord(Cardinal(v1),1 and 31));
    D.Words[D.Check(D.Frame^+15)] := v2;
    v3 := D.Check(D.Frame^+13);
    Inc(D.Words[D.Check(v3)],1);
    begin D.Step(1796); goto B1796 end;
  B1812:
    v1 := D.Words[D.Global(13)];
    v2 := SarLongInt(v1,5 and 31);
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(1816); goto B1816 end;
  B1816:
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>7) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(1830); goto B1830 end else begin D.Step(1825); goto B1825 end;
  B1825:
    v1 := D.Check(D.Frame^+7);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(1816); goto B1816 end;
  B1830:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := LongInt(Cardinal(v2) shl (5 and 31));
    v4 := LongInt(Int64(v3) - (1));
    D.Words[D.Check(D.Frame^+14)] := v4;
    v5 := LongInt(RorDWord(Cardinal(1),1 and 31));
    D.Words[D.Check(D.Frame^+15)] := v5;
    v6 := D.Words[D.Check(D.Frame^+19)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    if (v7<0) or (v7>7) then D.Trap('range');
    v8 := D.Words[D.Check(Int64(v6)+(v7))];
    D.Words[D.Check(D.Frame^+16)] := v8;
    begin D.Step(1850); goto B1850 end;
  B1850:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(D.Frame^+16)];
    v3 := v1 and (v2);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(1866); goto B1866 end else begin D.Step(1857); goto B1857 end;
  B1857:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := LongInt(RorDWord(Cardinal(v1),1 and 31));
    D.Words[D.Check(D.Frame^+15)] := v2;
    v3 := D.Check(D.Frame^+14);
    Dec(D.Words[D.Check(v3)],1);
    begin D.Step(1850); goto B1850 end;
  B1866:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Check(D.Frame^+12)];
    v6 := LongInt(Int64(v4) - (v5));
    v7 := LongInt(Int64(v6) - (1));
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := LongInt(Int64(v7) * (v8));
    v10 := LongInt(Int64(v2) + (v9));
    D.Words[D.Check(D.Frame^+17)] := v10;
    v11 := D.Words[D.Check(D.Frame^+14)];
    v12 := D.Words[D.Check(D.Frame^+13)];
    v13 := LongInt(Int64(v11) - (v12));
    v14 := LongInt(Int64(v13) + (1));
    D.Words[D.Check(D.Frame^+14)] := v14;
    v15 := D.Words[D.Check(D.Frame^+12)];
    v16 := D.Words[D.Check(D.Frame^+11)];
    v17 := LongInt(Int64(v15) - (v16));
    v18 := LongInt(Int64(v17) + (1));
    D.Words[D.Check(D.Frame^+12)] := v18;
    v19 := D.Words[D.Check(D.Frame^+4)];
    v20 := D.Words[D.Check(D.Frame^+13)];
    v21 := D.Words[D.Check(D.Frame^+11)];
    v22 := D.Words[D.Check(D.Frame^+14)];
    v23 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v19);
    D.ResultWord(v20);
    D.ResultWord(v21);
    D.ResultWord(v22);
    D.ResultWord(v23);
    PC := 1898;
    D.Enter(18,D.Frame^);
    Exit;
  B1898:
    v1 := D.Words[D.Global(15)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1903); goto B1903 end else begin D.Step(1902); goto B1902 end;
  B1902:
    D.ReturnFrame();
    Exit;
  B1903:
    D.Words[D.Check(D.Frame^+8)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 0;
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+20)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(1948); goto B1948 end else begin D.Step(1917); goto B1917 end;
  B1917:
    v1 := D.Words[D.Global(17)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(D.Frame^+17)];
    v6 := D.Words[D.Check(D.Frame^+13)];
    v7 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.BitTransfer(False);
    v8 := D.Check(D.Frame^+8);
    v9 := D.Words[D.Check(D.Frame^+14)];
    Inc(D.Words[D.Check(v8)],v9);
    v10 := D.Check(D.Frame^+17);
    v11 := D.Words[D.Check(D.Frame^+6)];
    Inc(D.Words[D.Check(v10)],v11);
    v12 := D.Words[D.Check(D.Frame^+7)];
    v13 := LongInt(Int64(v12) + (1));
    D.Words[D.Check(D.Frame^+7)] := v13;
    v14 := D.Words[D.Check(D.Frame^+20)];
    v15 := Ord(v13 > v14);
    if v15=0 then begin D.Step(1917); goto B1917 end else begin D.Step(1948); goto B1948 end;
  B1948:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B1949, B1959, B1963, B1968, B1995, B2000, B2005, B2032, B2038, B2044, B2046, B2047, B2052, B2056, B2078, B2095, B2113, B2121, B2143, B2157, B2168, B2176, B2185;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      1949: goto B1949;
      1959: goto B1959;
      1963: goto B1963;
      1968: goto B1968;
      1995: goto B1995;
      2000: goto B2000;
      2005: goto B2005;
      2032: goto B2032;
      2038: goto B2038;
      2044: goto B2044;
      2046: goto B2046;
      2047: goto B2047;
      2052: goto B2052;
      2056: goto B2056;
      2078: goto B2078;
      2095: goto B2095;
      2113: goto B2113;
      2121: goto B2121;
      2143: goto B2143;
      2157: goto B2157;
      2168: goto B2168;
      2176: goto B2176;
      2185: goto B2185;
    else D.Trap('invalid continuation') end;
  B1949:
    D.Reserve(11);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Global(12)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := Ord(v3 >= v5);
    if v6=0 then begin D.Step(1963); goto B1963 end else begin D.Step(1959); goto B1959 end;
  B1959:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ReturnFrame();
    Exit;
  B1963:
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+14)] := 255;
    begin D.Step(1968); goto B1968 end;
  B1968:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Check(Int64(v1)+14)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v2,v3)];
    D.Words[D.Check(D.Frame^+9)] := v4;
    v5 := D.Words[D.Global(12)];
    v6 := D.Words[D.Check(Int64(v5)+15)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    if (v7<0) or (v7>255) then D.Trap('range');
    v8 := D.Bytes[D.ByteIndex(v6,v7)];
    D.Words[D.Check(D.Frame^+10)] := v8;
    v9 := D.Words[D.Global(17)];
    v10 := D.Words[D.Check(D.Frame^+6)];
    if (v10<0) or (v10>255) then D.Trap('range');
    v11 := D.Words[D.Check(Int64(v9)+(v10))];
    v12 := Ord(v11 <> 2147483520);
    if v12=0 then begin D.Step(2176); goto B2176 end else begin D.Step(1995); goto B1995 end;
  B1995:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 > 1);
    if v2=0 then begin D.Step(2176); goto B2176 end else begin D.Step(2000); goto B2000 end;
  B2000:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(2176); goto B2176 end else begin D.Step(2005); goto B2005 end;
  B2005:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := LongInt(Int64(v1) * (v2));
    v4 := D.Check(Int64(v3)+31);
    v5 := SarLongInt(v4,5 and 31);
    D.Words[D.Check(D.Frame^+13)] := v5;
    v6 := D.Words[D.Global(17)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    if (v7<0) or (v7>255) then D.Trap('range');
    v8 := D.Words[D.Check(Int64(v6)+(v7))];
    D.Words[D.Check(D.Frame^+8)] := v8;
    v9 := D.Words[D.Global(18)];
    v10 := D.Words[D.Check(D.Frame^+6)];
    if (v10<0) or (v10>255) then D.Trap('range');
    v11 := D.Words[D.Check(Int64(v9)+(v10))];
    v12 := D.Words[D.Check(D.Frame^+13)];
    v13 := Ord(v11 <> v12);
    if v13=0 then begin D.Step(2113); goto B2113 end else begin D.Step(2032); goto B2032 end;
  B2032:
    v1 := D.Check(D.Frame^+7);
    v2 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2038;
    D.Invoke(D.Target(13),4);
    Exit;
  B2038:
    v1 := D.ExternalWord(D.Target(13),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2047); goto B2047 end else begin D.Step(2044); goto B2044 end;
  B2044:
    PC := 2046;
    D.Enter(16,D.Frame^);
    Exit;
  B2046:
    D.ReturnFrame();
    Exit;
  B2047:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2052;
    D.Invoke(D.Target(6),3);
    Exit;
  B2052:
    D.Words[D.Check(D.Frame^+12)] := 0;
    D.Words[D.Check(D.Frame^+11)] := 0;
    begin D.Step(2056); goto B2056 end;
  B2056:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.BitTransfer(False);
    v6 := D.Words[D.Check(D.Frame^+11)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := LongInt(Int64(v6) + (v7));
    D.Words[D.Check(D.Frame^+11)] := v8;
    v9 := D.Words[D.Check(D.Frame^+12)];
    v10 := D.Words[D.Check(D.Frame^+9)];
    v11 := LongInt(Int64(v9) + (v10));
    D.Words[D.Check(D.Frame^+12)] := v11;
    v12 := D.Words[D.Check(D.Frame^+10)];
    v13 := LongInt(Int64(v12) - (1));
    D.Words[D.Check(D.Frame^+10)] := v13;
    v14 := Ord(v13=0);
    if v14=0 then begin D.Step(2056); goto B2056 end else begin D.Step(2078); goto B2078 end;
  B2078:
    v1 := D.Words[D.Global(17)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Global(18)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    if (v5<0) or (v5>255) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v4)+(v5))];
    D.ResultWord(v3);
    D.ResultWord(v6);
    PC := 2095;
    D.Invoke(D.Target(13),5);
    Exit;
  B2095:
    v1 := D.Words[D.Global(17)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+(v2))] := v3;
    v4 := D.Words[D.Global(18)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    if (v5<0) or (v5>255) then D.Trap('range');
    v6 := D.Words[D.Check(D.Frame^+13)];
    D.Words[D.Check(Int64(v4)+(v5))] := v6;
    begin D.Step(2143); goto B2143 end;
  B2113:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := LongInt(Int64(v3) - (1));
    D.Words[D.Check(D.Frame^+10)] := v4;
    begin D.Step(2121); goto B2121 end;
  B2121:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.BitTransfer(False);
    v6 := D.Words[D.Check(D.Frame^+11)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := LongInt(Int64(v6) + (v7));
    D.Words[D.Check(D.Frame^+11)] := v8;
    v9 := D.Words[D.Check(D.Frame^+12)];
    v10 := D.Words[D.Check(D.Frame^+9)];
    v11 := LongInt(Int64(v9) + (v10));
    D.Words[D.Check(D.Frame^+12)] := v11;
    v12 := D.Words[D.Check(D.Frame^+10)];
    v13 := LongInt(Int64(v12) - (1));
    D.Words[D.Check(D.Frame^+10)] := v13;
    v14 := Ord(v13=0);
    if v14=0 then begin D.Step(2121); goto B2121 end else begin D.Step(2143); goto B2143 end;
  B2143:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Check(Int64(v1)+14)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Bytes[D.ByteIndex(v2,v3)] := Byte(v4);
    v5 := D.Words[D.Global(12)];
    v6 := D.Words[D.Check(Int64(v5)+12)];
    v7 := Ord(v6 <> 2147483520);
    if v7=0 then begin D.Step(2176); goto B2176 end else begin D.Step(2157); goto B2157 end;
  B2157:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Check(Int64(v1)+12)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v2,v3)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(2176); goto B2176 end else begin D.Step(2168); goto B2168 end;
  B2168:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Check(Int64(v1)+12)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Bytes[D.ByteIndex(v2,v3)] := Byte(v4);
    begin D.Step(2176); goto B2176 end;
  B2176:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1968); goto B1968 end else begin D.Step(2185); goto B2185 end;
  B2185:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(13)] := v3;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine23;
  label B2191, B2199, B2203, B2204, B2235, B2241, B2247, B2249, B2250, B2255, B2288, B2308, B2312, B2333;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20: LongInt;
  begin
    case PC of
      2191: goto B2191;
      2199: goto B2199;
      2203: goto B2203;
      2204: goto B2204;
      2235: goto B2235;
      2241: goto B2241;
      2247: goto B2247;
      2249: goto B2249;
      2250: goto B2250;
      2255: goto B2255;
      2288: goto B2288;
      2308: goto B2308;
      2312: goto B2312;
      2333: goto B2333;
    else D.Trap('invalid continuation') end;
  B2191:
    D.Reserve(3);
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := Ord(v2 < 1);
    if v3=0 then begin D.Step(2204); goto B2204 end else begin D.Step(2199); goto B2199 end;
  B2199:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.ResultWord(v2);
    PC := 2203;
    D.Enter(17,D.Frame^);
    Exit;
  B2203:
    D.ReturnFrame();
    Exit;
  B2204:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    v5 := LongInt(Int64(v2) * (v4));
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+10)];
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := D.Words[D.Check(Int64(v9)+8)];
    v11 := LongInt(Int64(v8) * (v10));
    D.Words[D.Check(Int64(v6)+10)] := v11;
    v12 := D.Words[D.Check(D.Frame^+6)];
    v13 := D.Check(Int64(v12)+31);
    v14 := SarLongInt(v13,5 and 31);
    D.Words[D.Check(D.Frame^+5)] := v14;
    v15 := D.Words[D.Global(18)];
    v16 := D.Words[D.Check(D.Frame^)];
    v17 := D.Words[D.Check(Int64(v16)+6)];
    if (v17<0) or (v17>255) then D.Trap('range');
    v18 := D.Words[D.Check(Int64(v15)+(v17))];
    v19 := D.Words[D.Check(D.Frame^+5)];
    v20 := Ord(v18 <> v19);
    if v20=0 then begin D.Step(2308); goto B2308 end else begin D.Step(2235); goto B2235 end;
  B2235:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2241;
    D.Invoke(D.Target(13),4);
    Exit;
  B2241:
    v1 := D.ExternalWord(D.Target(13),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2250); goto B2250 end else begin D.Step(2247); goto B2247 end;
  B2247:
    PC := 2249;
    D.Enter(16,D.Frame^);
    Exit;
  B2249:
    D.ReturnFrame();
    Exit;
  B2250:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2255;
    D.Invoke(D.Target(6),3);
    Exit;
  B2255:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(17)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    if (v4<0) or (v4>255) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v2)+(v4))];
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+10)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(v5);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.BitTransfer(False);
    v9 := D.Words[D.Global(17)];
    v10 := D.Words[D.Check(D.Frame^)];
    v11 := D.Words[D.Check(Int64(v10)+6)];
    if (v11<0) or (v11>255) then D.Trap('range');
    v12 := LongInt(Int64(v9) + (v11));
    v13 := D.Words[D.Global(18)];
    v14 := D.Words[D.Check(D.Frame^)];
    v15 := D.Words[D.Check(Int64(v14)+6)];
    if (v15<0) or (v15>255) then D.Trap('range');
    v16 := D.Words[D.Check(Int64(v13)+(v15))];
    D.ResultWord(v12);
    D.ResultWord(v16);
    PC := 2288;
    D.Invoke(D.Target(13),5);
    Exit;
  B2288:
    v1 := D.Words[D.Global(17)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+(v3))] := v4;
    v5 := D.Words[D.Global(18)];
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+6)];
    if (v7<0) or (v7>255) then D.Trap('range');
    v8 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v5)+(v7))] := v8;
    begin D.Step(2333); goto B2333 end;
  B2308:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    if v2=0 then begin D.Step(2333); goto B2333 end else begin D.Step(2312); goto B2312 end;
  B2312:
    v1 := D.Words[D.Global(17)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := D.Words[D.Global(17)];
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+6)];
    if (v7<0) or (v7>255) then D.Trap('range');
    v8 := D.Words[D.Check(Int64(v5)+(v7))];
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := D.Words[D.Check(Int64(v9)+10)];
    v11 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(v8);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.BitTransfer(False);
    begin D.Step(2333); goto B2333 end;
  B2333:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Check(Int64(v1)+15)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    if (v4<0) or (v4>255) then D.Trap('range');
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+9)];
    D.Bytes[D.ByteIndex(v2,v4)] := Byte(v6);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine22;
  label B2344, B2357, B2365, B2371, B2379, B2385, B2390, B2401, B2419, B2428, B2434, B2443, B2454, B2475, B2478, B2493, B2496, B2503, B2515, B2519, B2520, B2525, B2535, B2539, B2540, B2551, B2564, B2571, B2576, B2586, B2590, B2591, B2602, B2615, B2619, B2628;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      2344: goto B2344;
      2357: goto B2357;
      2365: goto B2365;
      2371: goto B2371;
      2379: goto B2379;
      2385: goto B2385;
      2390: goto B2390;
      2401: goto B2401;
      2419: goto B2419;
      2428: goto B2428;
      2434: goto B2434;
      2443: goto B2443;
      2454: goto B2454;
      2475: goto B2475;
      2478: goto B2478;
      2493: goto B2493;
      2496: goto B2496;
      2503: goto B2503;
      2515: goto B2515;
      2519: goto B2519;
      2520: goto B2520;
      2525: goto B2525;
      2535: goto B2535;
      2539: goto B2539;
      2540: goto B2540;
      2551: goto B2551;
      2564: goto B2564;
      2571: goto B2571;
      2576: goto B2576;
      2586: goto B2586;
      2590: goto B2590;
      2591: goto B2591;
      2602: goto B2602;
      2615: goto B2615;
      2619: goto B2619;
      2628: goto B2628;
    else D.Trap('invalid continuation') end;
  B2344:
    D.Reserve(10);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+2;
    D.Words[D.Check(D.Frame^+13)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Global(14)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(2434); goto B2434 end else begin D.Step(2357); goto B2357 end;
  B2357:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(14)];
    v3 := LongInt(Int64(v1) - (v2));
    D.Words[D.Check(D.Frame^+11)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(2371); goto B2371 end else begin D.Step(2365); goto B2365 end;
  B2365:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(14)] := v3;
    D.ReturnFrame();
    Exit;
  B2371:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=0 then D.Trap('division by zero');
    v3 := KronosDivide(v1,v2,kdDiv);
    D.Words[D.Check(D.Frame^+11)] := v3;
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(2385); goto B2385 end else begin D.Step(2379); goto B2379 end;
  B2379:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(14)] := v3;
    D.ReturnFrame();
    Exit;
  B2385:
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+12)] := 255;
    begin D.Step(2390); goto B2390 end;
  B2390:
    v1 := D.Words[D.Global(17)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := Ord(v3 <> 2147483520);
    if v4=0 then begin D.Step(2419); goto B2419 end else begin D.Step(2401); goto B2401 end;
  B2401:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Check(Int64(v1)+16)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := D.Words[D.Global(12)];
    v5 := D.Words[D.Check(Int64(v4)+16)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    if (v6<0) or (v6>255) then D.Trap('range');
    v7 := D.Bytes[D.ByteIndex(v5,v6)];
    v8 := D.Words[D.Check(D.Frame^+11)];
    v9 := LongInt(Int64(v7) + (v8));
    D.Bytes[D.ByteIndex(v2,v3)] := Byte(v9);
    begin D.Step(2419); goto B2419 end;
  B2419:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2390); goto B2390 end else begin D.Step(2428); goto B2428 end;
  B2428:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(14)] := v3;
    D.ReturnFrame();
    Exit;
  B2434:
    v1 := D.Words[D.Global(14)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v1) - (v2));
    D.Words[D.Check(D.Frame^+11)] := v3;
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+12)] := 255;
    begin D.Step(2443); goto B2443 end;
  B2443:
    v1 := D.Words[D.Global(17)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := Ord(v3 <> 2147483520);
    if v4=0 then begin D.Step(2619); goto B2619 end else begin D.Step(2454); goto B2454 end;
  B2454:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Check(Int64(v1)+14)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v2,v3)];
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := D.Words[D.Global(12)];
    v6 := D.Words[D.Check(Int64(v5)+15)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    if (v7<0) or (v7>255) then D.Trap('range');
    v8 := D.Bytes[D.ByteIndex(v6,v7)];
    D.Words[D.Check(D.Frame^+9)] := v8;
    v9 := D.Words[D.Check(D.Frame^+9)];
    v10 := Ord(v9 <= 0);
    if v10=0 then begin D.Step(2478); goto B2478 end else begin D.Step(2475); goto B2475 end;
  B2475:
    D.Trap('TRAP 72');
    Exit;
  B2478:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Check(Int64(v1)+16)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v2,v3)];
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := Ord((v5>=0) and (v5<=2));
    D.ResultWord(v5);
    if v6=0 then begin D.Step(2615); goto B2615 end else begin D.Step(2493); goto B2493 end;
  B2493:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B2496:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := Ord(v3 > v4);
    if v5=0 then begin D.Step(2619); goto B2619 end else begin D.Step(2503); goto B2503 end;
  B2503:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v3) - (v4));
    D.Words[D.Check(D.Frame^+10)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := LongInt(Int64(v6) - (v7));
    D.Words[D.Check(D.Frame^+9)] := v8;
    PC := 2515;
    D.Enter(23,D.Frame^);
    Exit;
  B2515:
    v1 := D.Words[D.Global(15)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2619); goto B2619 end else begin D.Step(2519); goto B2519 end;
  B2519:
    D.ReturnFrame();
    Exit;
  B2520:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(2551); goto B2551 end else begin D.Step(2525); goto B2525 end;
  B2525:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := LongInt(Int64(v3) - (v4));
    D.Words[D.Check(D.Frame^+9)] := v5;
    D.Words[D.Check(D.Frame^+10)] := 0;
    PC := 2535;
    D.Enter(23,D.Frame^);
    Exit;
  B2535:
    v1 := D.Words[D.Global(15)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2540); goto B2540 end else begin D.Step(2539); goto B2539 end;
  B2539:
    D.ReturnFrame();
    Exit;
  B2540:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Check(Int64(v1)+16)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v3<0) or (v3>255) then D.Trap('range');
    D.Bytes[D.ByteIndex(v2,v3)] := Byte(0);
    begin D.Step(2619); goto B2619 end;
  B2551:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Check(Int64(v1)+16)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := LongInt(Int64(v4) - (v5));
    D.Bytes[D.ByteIndex(v2,v3)] := Byte(v6);
    begin D.Step(2619); goto B2619 end;
  B2564:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := Ord(v3 > v4);
    if v5=0 then begin D.Step(2619); goto B2619 end else begin D.Step(2571); goto B2571 end;
  B2571:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(2602); goto B2602 end else begin D.Step(2576); goto B2576 end;
  B2576:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := SarLongInt(v3,1 and 31);
    D.Words[D.Check(D.Frame^+10)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+9)] := v5;
    PC := 2586;
    D.Enter(23,D.Frame^);
    Exit;
  B2586:
    v1 := D.Words[D.Global(15)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2591); goto B2591 end else begin D.Step(2590); goto B2590 end;
  B2590:
    D.ReturnFrame();
    Exit;
  B2591:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Check(Int64(v1)+16)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v3<0) or (v3>255) then D.Trap('range');
    D.Bytes[D.ByteIndex(v2,v3)] := Byte(0);
    begin D.Step(2619); goto B2619 end;
  B2602:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Check(Int64(v1)+16)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := LongInt(Int64(v4) - (v5));
    D.Bytes[D.ByteIndex(v2,v3)] := Byte(v6);
    begin D.Step(2619); goto B2619 end;
  B2615:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B2619:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2443); goto B2443 end else begin D.Step(2628); goto B2628 end;
  B2628:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(14)] := v3;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B2634, B2640, B2647, B2652, B2657, B2662, B2667, B2672, B2678, B2682, B2687, B2693, B2697;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      2634: goto B2634;
      2640: goto B2640;
      2647: goto B2647;
      2652: goto B2652;
      2657: goto B2657;
      2662: goto B2662;
      2667: goto B2667;
      2672: goto B2672;
      2678: goto B2678;
      2682: goto B2682;
      2687: goto B2687;
      2693: goto B2693;
      2697: goto B2697;
    else D.Trap('invalid continuation') end;
  B2634:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.ResultWord(0); begin D.Step(2657); goto B2657 end end else begin D.Step(2640); goto B2640 end;
  B2640:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <= 256);
    if v2=0 then begin D.ResultWord(0); begin D.Step(2657); goto B2657 end end else begin D.Step(2647); goto B2647 end;
  B2647:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.ResultWord(0); begin D.Step(2657); goto B2657 end end else begin D.Step(2652); goto B2652 end;
  B2652:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <= 256);
    D.ResultWord(v2);
    begin D.Step(2657); goto B2657 end;
  B2657:
    v1 := D.Argument();
    D.Words[D.Global(15)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2667); goto B2667 end else begin D.Step(2662); goto B2662 end;
  B2662:
    D.Words[D.Global(16)] := 132;
    D.ReturnFrame();
    Exit;
  B2667:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(2682); goto B2682 end else begin D.Step(2672); goto B2672 end;
  B2672:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Global(12)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v1 <> v3);
    if v4=0 then begin D.Step(2682); goto B2682 end else begin D.Step(2678); goto B2678 end;
  B2678:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2682;
    D.Enter(21,D.Frame^);
    Exit;
  B2682:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(2697); goto B2697 end else begin D.Step(2687); goto B2687 end;
  B2687:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(12)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := Ord(v1 <> v3);
    if v4=0 then begin D.Step(2697); goto B2697 end else begin D.Step(2693); goto B2693 end;
  B2693:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2697;
    D.Enter(22,D.Frame^);
    Exit;
  B2697:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine24;
  label B2698, B2738, B2743, B2763, B2767, B2769, B2783, B2789, B2794, B2800, B2802, B2841, B2843, B2857, B2863, B2865, B2870, B2877, B2882, B2905, B2907, B2927, B2929, B2933, B2954;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20: LongInt;
  begin
    case PC of
      2698: goto B2698;
      2738: goto B2738;
      2743: goto B2743;
      2763: goto B2763;
      2767: goto B2767;
      2769: goto B2769;
      2783: goto B2783;
      2789: goto B2789;
      2794: goto B2794;
      2800: goto B2800;
      2802: goto B2802;
      2841: goto B2841;
      2843: goto B2843;
      2857: goto B2857;
      2863: goto B2863;
      2865: goto B2865;
      2870: goto B2870;
      2877: goto B2877;
      2882: goto B2882;
      2905: goto B2905;
      2907: goto B2907;
      2927: goto B2927;
      2929: goto B2929;
      2933: goto B2933;
      2954: goto B2954;
    else D.Trap('invalid continuation') end;
  B2698:
    D.SaveValues();
    D.Reserve(9);
    v1 := D.Pool()+5;
    D.Words[D.Check(D.Frame^+18)] := v1;
    v2 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+17)] := v2;
    v3 := D.Words[D.Global(2)];
    v4 := LongInt(Int64(v3) + (6));
    D.Words[D.Check(D.Frame^+9)] := v4;
    D.Words[D.Check(D.Frame^+10)] := 0;
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    D.Words[D.Check(D.Frame^+13)] := v7;
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := D.Words[D.Check(Int64(v8)+7)];
    v10 := D.Words[D.Check(Int64(v9)+1)];
    v11 := D.Words[D.Global(2)];
    v12 := D.Words[D.Check(Int64(v11)+5)];
    v13 := v10 and (v12);
    D.Words[D.Check(D.Frame^+14)] := v13;
    v14 := D.Words[D.Check(D.Frame^)];
    v15 := D.Words[D.Check(Int64(v14)+7)];
    v16 := D.Words[D.Check(Int64(v15)+3)];
    D.Words[D.Check(D.Frame^+16)] := v16;
    v17 := D.Words[D.Check(D.Frame^)];
    v18 := D.Words[D.Check(Int64(v17)+7)];
    v19 := D.Words[D.Check(Int64(v18)+2)];
    v20 := LongInt(RolDWord(Cardinal(v19),1 and 31));
    D.Words[D.Check(D.Frame^+15)] := v20;
    begin D.Step(2738); goto B2738 end;
  B2738:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := v1 and (1);
    if v2=0 then begin D.Step(2933); goto B2933 end else begin D.Step(2743); goto B2743 end;
  B2743:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := v1 and not (1);
    D.Words[D.Check(D.Frame^+14)] := v2;
    v3 := D.Words[D.Check(D.Frame^-4)];
    D.Words[D.Check(D.Frame^+11)] := v3;
    v4 := D.Words[D.Check(D.Frame^+15)];
    v5 := v4 and (2);
    v6 := D.Words[D.Check(D.Frame^+16)];
    v7 := v6 and (1);
    v8 := LongInt(Int64(v5) + (v7));
    v9 := Ord((v8>=0) and (v8<=3));
    D.ResultWord(v8);
    if v9=0 then begin D.Step(2929); goto B2929 end else begin D.Step(2763); goto B2763 end;
  B2763:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B2767:
    begin D.Step(2933); goto B2933 end;
  B2769:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := D.Words[D.Global(21)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(0);
    D.ResultWord(v6);
    D.Graphics(2);
    v7 := D.Words[D.Check(D.Frame^+11)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := LongInt(Int64(v7) + (v8));
    D.Words[D.Check(D.Frame^+11)] := v9;
    begin D.Step(2783); goto B2783 end;
  B2783:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^-3)];
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(2769); goto B2769 end else begin D.Step(2789); goto B2789 end;
  B2789:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(2857); goto B2857 end else begin D.Step(2794); goto B2794 end;
  B2794:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^-2)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(2857); goto B2857 end else begin D.Step(2800); goto B2800 end;
  B2800:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(D.Frame^+12)] := v1;
    begin D.Step(2802); goto B2802 end;
  B2802:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Words[D.Global(21)];
    D.ForwardWords(v1,v2,4);
    v3 := D.Words[D.Check(D.Frame^+17)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+12)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(2);
    D.ResultWord(v3);
    D.ResultWord(0);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.Graphics(2);
    v7 := D.Words[D.Check(D.Frame^+12)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := LongInt(Int64(v7) + (v8));
    D.Words[D.Check(D.Frame^+12)] := v9;
    v10 := D.Words[D.Check(D.Frame^+13)];
    v11 := D.Words[D.Check(D.Frame^+9)];
    v12 := D.Words[D.Check(Int64(v11)+0)];
    v13 := D.Words[D.Check(D.Frame^+11)];
    v14 := D.Words[D.Check(D.Frame^+17)];
    v15 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v10);
    D.ResultWord(v12);
    D.ResultWord(v13);
    D.ResultWord(v14);
    D.ResultWord(0);
    D.ResultWord(v15);
    D.Graphics(2);
    v16 := D.Words[D.Check(D.Frame^+11)];
    v17 := D.Words[D.Check(D.Frame^+5)];
    v18 := LongInt(Int64(v16) + (v17));
    D.Words[D.Check(D.Frame^+11)] := v18;
    v19 := D.Words[D.Check(D.Frame^-2)];
    v20 := Ord(v18 = v19);
    if v20=0 then begin D.Step(2802); goto B2802 end else begin D.Step(2841); goto B2841 end;
  B2841:
    begin D.Step(2857); goto B2857 end;
  B2843:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := D.Words[D.Global(21)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(0);
    D.ResultWord(v6);
    D.Graphics(2);
    v7 := D.Words[D.Check(D.Frame^+11)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := LongInt(Int64(v7) + (v8));
    D.Words[D.Check(D.Frame^+11)] := v9;
    begin D.Step(2857); goto B2857 end;
  B2857:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^-1)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(2843); goto B2843 end else begin D.Step(2863); goto B2863 end;
  B2863:
    begin D.Step(2933); goto B2933 end;
  B2865:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(2933); goto B2933 end else begin D.Step(2870); goto B2870 end;
  B2870:
    v1 := D.Words[D.Check(D.Frame^-3)];
    v2 := D.Words[D.Check(D.Frame^-2)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(2933); goto B2933 end else begin D.Step(2877); goto B2877 end;
  B2877:
    v1 := D.Words[D.Check(D.Frame^-3)];
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(D.Frame^+12)] := v2;
    begin D.Step(2882); goto B2882 end;
  B2882:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(D.Frame^+12)];
    v7 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.Graphics(2);
    v8 := D.Words[D.Check(D.Frame^+12)];
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := LongInt(Int64(v8) + (v9));
    D.Words[D.Check(D.Frame^+12)] := v10;
    v11 := D.Words[D.Check(D.Frame^+11)];
    v12 := D.Words[D.Check(D.Frame^+5)];
    v13 := LongInt(Int64(v11) + (v12));
    D.Words[D.Check(D.Frame^+11)] := v13;
    v14 := D.Words[D.Check(D.Frame^-2)];
    v15 := Ord(v13 = v14);
    if v15=0 then begin D.Step(2882); goto B2882 end else begin D.Step(2905); goto B2905 end;
  B2905:
    begin D.Step(2933); goto B2933 end;
  B2907:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := D.Words[D.Global(21)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(0);
    D.ResultWord(v6);
    D.Graphics(2);
    v7 := D.Words[D.Check(D.Frame^+11)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := LongInt(Int64(v7) + (v8));
    D.Words[D.Check(D.Frame^+11)] := v9;
    v10 := D.Words[D.Check(D.Frame^-1)];
    v11 := Ord(v9 = v10);
    if v11=0 then begin D.Step(2907); goto B2907 end else begin D.Step(2927); goto B2927 end;
  B2927:
    begin D.Step(2933); goto B2933 end;
  B2929:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B2933:
    v1 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+16)];
    v3 := LongInt(RorDWord(Cardinal(v2),1 and 31));
    D.Words[D.Check(D.Frame^+16)] := v3;
    v4 := D.Words[D.Check(D.Frame^+15)];
    v5 := LongInt(RorDWord(Cardinal(v4),1 and 31));
    D.Words[D.Check(D.Frame^+15)] := v5;
    v6 := D.Words[D.Check(D.Frame^+14)];
    v7 := LongInt(RorDWord(Cardinal(v6),1 and 31));
    D.Words[D.Check(D.Frame^+14)] := v7;
    v8 := Ord(v7=0);
    if v8=0 then begin D.Step(2738); goto B2738 end else begin D.Step(2954); goto B2954 end;
  B2954:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine25;
  label B2955, B2990, B2995, B3014, B3018, B3036, B3038, B3050, B3056, B3061, B3067, B3069, B3106, B3108, B3120, B3126, B3128, B3140, B3146, B3151, B3158, B3163, B3196, B3198, B3210, B3216, B3218, B3236, B3238, B3242, B3262;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23: LongInt;
  begin
    case PC of
      2955: goto B2955;
      2990: goto B2990;
      2995: goto B2995;
      3014: goto B3014;
      3018: goto B3018;
      3036: goto B3036;
      3038: goto B3038;
      3050: goto B3050;
      3056: goto B3056;
      3061: goto B3061;
      3067: goto B3067;
      3069: goto B3069;
      3106: goto B3106;
      3108: goto B3108;
      3120: goto B3120;
      3126: goto B3126;
      3128: goto B3128;
      3140: goto B3140;
      3146: goto B3146;
      3151: goto B3151;
      3158: goto B3158;
      3163: goto B3163;
      3196: goto B3196;
      3198: goto B3198;
      3210: goto B3210;
      3216: goto B3216;
      3218: goto B3218;
      3236: goto B3236;
      3238: goto B3238;
      3242: goto B3242;
      3262: goto B3262;
    else D.Trap('invalid continuation') end;
  B2955:
    D.SaveValues();
    D.Reserve(8);
    v1 := D.Pool()+9;
    D.Words[D.Check(D.Frame^+17)] := v1;
    v2 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+16)] := v2;
    v3 := D.Words[D.Global(2)];
    v4 := LongInt(Int64(v3) + (6));
    D.Words[D.Check(D.Frame^+9)] := v4;
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := D.Words[D.Global(2)];
    v9 := D.Words[D.Check(Int64(v8)+5)];
    v10 := v7 and (v9);
    D.Words[D.Check(D.Frame^+13)] := v10;
    v11 := D.Words[D.Check(D.Frame^)];
    v12 := D.Words[D.Check(Int64(v11)+7)];
    v13 := D.Words[D.Check(Int64(v12)+3)];
    D.Words[D.Check(D.Frame^+15)] := v13;
    v14 := D.Words[D.Check(D.Frame^)];
    v15 := D.Words[D.Check(Int64(v14)+7)];
    v16 := D.Words[D.Check(Int64(v15)+2)];
    v17 := LongInt(RolDWord(Cardinal(v16),1 and 31));
    D.Words[D.Check(D.Frame^+14)] := v17;
    D.Words[D.Check(D.Frame^+12)] := 0;
    begin D.Step(2990); goto B2990 end;
  B2990:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := v1 and (1);
    if v2=0 then begin D.Step(3242); goto B3242 end else begin D.Step(2995); goto B2995 end;
  B2995:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := v1 and not (1);
    D.Words[D.Check(D.Frame^+13)] := v2;
    v3 := D.Words[D.Check(D.Frame^-4)];
    D.Words[D.Check(D.Frame^+10)] := v3;
    v4 := D.Words[D.Check(D.Frame^+14)];
    v5 := v4 and (2);
    v6 := D.Words[D.Check(D.Frame^+15)];
    v7 := v6 and (1);
    v8 := LongInt(Int64(v5) + (v7));
    v9 := Ord((v8>=0) and (v8<=3));
    D.ResultWord(v8);
    if v9=0 then begin D.Step(3238); goto B3238 end else begin D.Step(3014); goto B3014 end;
  B3014:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B3018:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Global(19)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(v5);
    D.BitTransfer(False);
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := LongInt(Int64(v6) + (v7));
    D.Words[D.Check(D.Frame^+10)] := v8;
    v9 := D.Words[D.Check(D.Frame^-1)];
    v10 := Ord(v8 = v9);
    if v10=0 then begin D.Step(3018); goto B3018 end else begin D.Step(3036); goto B3036 end;
  B3036:
    begin D.Step(3242); goto B3242 end;
  B3038:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Global(21)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(v5);
    D.BitTransfer(False);
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := LongInt(Int64(v6) + (v7));
    D.Words[D.Check(D.Frame^+10)] := v8;
    begin D.Step(3050); goto B3050 end;
  B3050:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^-3)];
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(3038); goto B3038 end else begin D.Step(3056); goto B3056 end;
  B3056:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(3120); goto B3120 end else begin D.Step(3061); goto B3061 end;
  B3061:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^-2)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(3120); goto B3120 end else begin D.Step(3067); goto B3067 end;
  B3067:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(D.Frame^+11)] := v1;
    begin D.Step(3069); goto B3069 end;
  B3069:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Global(21)];
    D.ForwardWords(v1,v2,4);
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(2);
    D.ResultWord(v3);
    D.ResultWord(0);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.Graphics(2);
    v7 := D.Words[D.Check(D.Frame^+11)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := LongInt(Int64(v7) + (v8));
    D.Words[D.Check(D.Frame^+11)] := v9;
    v10 := D.Words[D.Check(D.Frame^+9)];
    v11 := D.Words[D.Check(Int64(v10)+0)];
    v12 := D.Words[D.Check(D.Frame^+10)];
    v13 := D.Words[D.Check(D.Frame^+16)];
    v14 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v11);
    D.ResultWord(v12);
    D.ResultWord(v13);
    D.ResultWord(0);
    D.ResultWord(v14);
    D.BitTransfer(False);
    v15 := D.Words[D.Check(D.Frame^+10)];
    v16 := D.Words[D.Check(D.Frame^+5)];
    v17 := LongInt(Int64(v15) + (v16));
    D.Words[D.Check(D.Frame^+10)] := v17;
    v18 := D.Words[D.Check(D.Frame^-2)];
    v19 := Ord(v17 = v18);
    if v19=0 then begin D.Step(3069); goto B3069 end else begin D.Step(3106); goto B3106 end;
  B3106:
    begin D.Step(3120); goto B3120 end;
  B3108:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Global(21)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(v5);
    D.BitTransfer(False);
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := LongInt(Int64(v6) + (v7));
    D.Words[D.Check(D.Frame^+10)] := v8;
    begin D.Step(3120); goto B3120 end;
  B3120:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^-1)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(3108); goto B3108 end else begin D.Step(3126); goto B3126 end;
  B3126:
    begin D.Step(3242); goto B3242 end;
  B3128:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Global(19)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(v5);
    D.BitTransfer(False);
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := LongInt(Int64(v6) + (v7));
    D.Words[D.Check(D.Frame^+10)] := v8;
    begin D.Step(3140); goto B3140 end;
  B3140:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^-3)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(3128); goto B3128 end else begin D.Step(3146); goto B3146 end;
  B3146:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(3210); goto B3210 end else begin D.Step(3151); goto B3151 end;
  B3151:
    v1 := D.Words[D.Check(D.Frame^-3)];
    v2 := D.Words[D.Check(D.Frame^-2)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(3210); goto B3210 end else begin D.Step(3158); goto B3158 end;
  B3158:
    v1 := D.Words[D.Check(D.Frame^-3)];
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(D.Frame^+11)] := v2;
    begin D.Step(3163); goto B3163 end;
  B3163:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.BitTransfer(False);
    v7 := D.Words[D.Check(D.Frame^+11)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := LongInt(Int64(v7) + (v8));
    D.Words[D.Check(D.Frame^+11)] := v9;
    v10 := D.Words[D.Check(D.Frame^+9)];
    v11 := D.Words[D.Check(Int64(v10)+0)];
    v12 := D.Words[D.Check(D.Frame^+10)];
    v13 := D.Words[D.Check(D.Frame^+8)];
    v14 := LongInt(Int64(v12) + (v13));
    v15 := D.Words[D.Global(19)];
    v16 := D.Words[D.Check(D.Frame^+6)];
    v17 := D.Words[D.Check(D.Frame^+8)];
    v18 := LongInt(Int64(v16) - (v17));
    D.ResultWord(v11);
    D.ResultWord(v14);
    D.ResultWord(v15);
    D.ResultWord(0);
    D.ResultWord(v18);
    D.BitTransfer(False);
    v19 := D.Words[D.Check(D.Frame^+10)];
    v20 := D.Words[D.Check(D.Frame^+5)];
    v21 := LongInt(Int64(v19) + (v20));
    D.Words[D.Check(D.Frame^+10)] := v21;
    v22 := D.Words[D.Check(D.Frame^-2)];
    v23 := Ord(v21 = v22);
    if v23=0 then begin D.Step(3163); goto B3163 end else begin D.Step(3196); goto B3196 end;
  B3196:
    begin D.Step(3210); goto B3210 end;
  B3198:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Global(19)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(v5);
    D.BitTransfer(False);
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := LongInt(Int64(v6) + (v7));
    D.Words[D.Check(D.Frame^+10)] := v8;
    begin D.Step(3210); goto B3210 end;
  B3210:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^-1)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(3198); goto B3198 end else begin D.Step(3216); goto B3216 end;
  B3216:
    begin D.Step(3242); goto B3242 end;
  B3218:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Global(21)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(v5);
    D.BitTransfer(False);
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := LongInt(Int64(v6) + (v7));
    D.Words[D.Check(D.Frame^+10)] := v8;
    v9 := D.Words[D.Check(D.Frame^-1)];
    v10 := Ord(v8 = v9);
    if v10=0 then begin D.Step(3218); goto B3218 end else begin D.Step(3236); goto B3236 end;
  B3236:
    begin D.Step(3242); goto B3242 end;
  B3238:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B3242:
    v1 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+15)];
    v3 := LongInt(RorDWord(Cardinal(v2),1 and 31));
    D.Words[D.Check(D.Frame^+15)] := v3;
    v4 := D.Words[D.Check(D.Frame^+14)];
    v5 := LongInt(RorDWord(Cardinal(v4),1 and 31));
    D.Words[D.Check(D.Frame^+14)] := v5;
    v6 := D.Words[D.Check(D.Frame^+13)];
    v7 := LongInt(RorDWord(Cardinal(v6),1 and 31));
    D.Words[D.Check(D.Frame^+13)] := v7;
    v8 := Ord(v7=0);
    if v8=0 then begin D.Step(2990); goto B2990 end else begin D.Step(3262); goto B3262 end;
  B3262:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B3263, B3294, B3297, B3304, B3309, B3314, B3320, B3323, B3332, B3343, B3346, B3459, B3468, B3473, B3479, B3484, B3520, B3529, B3532, B3556, B3562, B3568, B3578, B3592, B3598, B3608, B3614, B3622, B3630, B3635, B3644, B3650, B3655, B3681, B3685, B3711, B3713;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40, v41, v42, v43, v44, v45, v46, v47, v48, v49, v50, v51, v52, v53, v54, v55, v56, v57, v58, v59, v60, v61, v62, v63, v64, v65, v66, v67: LongInt;
  begin
    case PC of
      3263: goto B3263;
      3294: goto B3294;
      3297: goto B3297;
      3304: goto B3304;
      3309: goto B3309;
      3314: goto B3314;
      3320: goto B3320;
      3323: goto B3323;
      3332: goto B3332;
      3343: goto B3343;
      3346: goto B3346;
      3459: goto B3459;
      3468: goto B3468;
      3473: goto B3473;
      3479: goto B3479;
      3484: goto B3484;
      3520: goto B3520;
      3529: goto B3529;
      3532: goto B3532;
      3556: goto B3556;
      3562: goto B3562;
      3568: goto B3568;
      3578: goto B3578;
      3592: goto B3592;
      3598: goto B3598;
      3608: goto B3608;
      3614: goto B3614;
      3622: goto B3622;
      3630: goto B3630;
      3635: goto B3635;
      3644: goto B3644;
      3650: goto B3650;
      3655: goto B3655;
      3681: goto B3681;
      3685: goto B3685;
      3711: goto B3711;
      3713: goto B3713;
    else D.Trap('invalid continuation') end;
  B3263:
    D.SaveValues();
    D.Reserve(21);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := 9+1;
    v3 := D.Reserve(v2);
    D.Words[D.Check(D.Frame^+7)] := v3;
    D.CopyWords(v3,v1,v2);
    D.Words[D.Check(D.Frame^+16)] := 2147483520;
    v4 := D.Words[D.Global(12)];
    v5 := D.Words[D.Check(Int64(v4)+12)];
    D.Words[D.Check(D.Frame^+16)] := v5;
    v6 := Ord(v5 <> 2147483520);
    D.Words[D.Check(D.Frame^+10)] := v6;
    v7 := D.Words[D.Global(17)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    if (v8<0) or (v8>255) then D.Trap('range');
    v9 := D.Words[D.Check(Int64(v7)+(v8))];
    D.Words[D.Check(D.Frame^+13)] := v9;
    v10 := Ord(v9 = 2147483520);
    if v10=0 then begin D.Step(3309); goto B3309 end else begin D.Step(3294); goto B3294 end;
  B3294:
    v1 := D.Words[D.Check(D.Frame^+10)];
    if v1=0 then begin D.Step(3304); goto B3304 end else begin D.Step(3297); goto B3297 end;
  B3297:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := SarLongInt(v2,1 and 31);
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := LongInt(Int64(v3) + (v4));
    D.ResultWord(v5);
    D.ReturnFrame();
    Exit;
  B3304:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v2) + (v3));
    D.ResultWord(v4);
    D.ReturnFrame();
    Exit;
  B3309:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(3320); goto B3320 end else begin D.Step(3314); goto B3314 end;
  B3314:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := -(v1);
    D.Words[D.Check(D.Frame^+19)] := v2;
    begin D.Step(3323); goto B3323 end;
  B3320:
    D.Words[D.Check(D.Frame^+19)] := 0;
    begin D.Step(3323); goto B3323 end;
  B3323:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(12)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := Ord(v4 > v6);
    if v7=0 then begin D.Step(3343); goto B3343 end else begin D.Step(3332); goto B3332 end;
  B3332:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(12)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := LongInt(Int64(v4) - (v6));
    D.Words[D.Check(D.Frame^+20)] := v7;
    begin D.Step(3346); goto B3346 end;
  B3343:
    D.Words[D.Check(D.Frame^+20)] := 0;
    begin D.Step(3346); goto B3346 end;
  B3346:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Cardinal(v2) shl (5 and 31));
    D.Words[D.Check(D.Frame^+11)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    v7 := LongInt(Int64(v4) + (v6));
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := D.Words[D.Check(Int64(v8)+8)];
    v10 := LongInt(Int64(v7) + (v9));
    v11 := D.Words[D.Global(12)];
    v12 := D.Words[D.Check(Int64(v11)+17)];
    v13 := D.Words[D.Check(D.Frame^+4)];
    if (v13<0) or (v13>255) then D.Trap('range');
    v14 := D.Bytes[D.ByteIndex(v12,v13)];
    v15 := LongInt(Int64(v10) + (v14));
    v16 := D.Words[D.Global(12)];
    v17 := D.Words[D.Check(Int64(v16)+13)];
    v18 := D.Words[D.Check(D.Frame^+4)];
    if (v18<0) or (v18>255) then D.Trap('range');
    v19 := D.Bytes[D.ByteIndex(v17,v18)];
    v20 := LongInt(Int64(v15) - (v19));
    D.Words[D.Check(D.Frame^+15)] := v20;
    v21 := D.Words[D.Global(2)];
    v22 := D.Words[D.Check(Int64(v21)+1)];
    v23 := LongInt(Int64(v22) - (1));
    v24 := D.Words[D.Check(D.Frame^+5)];
    v25 := D.Words[D.Check(D.Frame^+7)];
    v26 := D.Words[D.Check(Int64(v25)+5)];
    v27 := LongInt(Int64(v24) + (v26));
    v28 := D.Words[D.Check(D.Frame^+7)];
    v29 := D.Words[D.Check(Int64(v28)+9)];
    v30 := LongInt(Int64(v27) + (v29));
    v31 := LongInt(Int64(v23) - (v30));
    D.Words[D.Check(D.Frame^+5)] := v31;
    v32 := D.Words[D.Global(12)];
    v33 := D.Words[D.Check(Int64(v32)+1)];
    v34 := LongInt(Int64(v33) - (1));
    v35 := LongInt(Int64(v31) - (v34));
    v36 := D.Words[D.Check(D.Frame^+20)];
    v37 := LongInt(Int64(v35) + (v36));
    D.Words[D.Check(D.Frame^+8)] := v37;
    v38 := D.Words[D.Check(D.Frame^+15)];
    v39 := D.Words[D.Check(D.Frame^+8)];
    v40 := D.Words[D.Check(D.Frame^+11)];
    v41 := LongInt(Int64(v39) * (v40));
    v42 := LongInt(Int64(v38) + (v41));
    D.Words[D.Check(D.Frame^+22)] := v42;
    v43 := D.Words[D.Check(D.Frame^+5)];
    v44 := LongInt(Int64(v43) + (1));
    v45 := D.Words[D.Check(D.Frame^+19)];
    v46 := LongInt(Int64(v44) - (v45));
    D.Words[D.Check(D.Frame^+9)] := v46;
    v47 := D.Words[D.Check(D.Frame^+15)];
    v48 := D.Words[D.Check(D.Frame^+9)];
    v49 := D.Words[D.Check(D.Frame^+11)];
    v50 := LongInt(Int64(v48) * (v49));
    v51 := LongInt(Int64(v47) + (v50));
    D.Words[D.Check(D.Frame^+25)] := v51;
    v52 := D.Words[D.Global(12)];
    v53 := D.Words[D.Check(Int64(v52)+16)];
    v54 := D.Words[D.Check(D.Frame^+4)];
    if (v54<0) or (v54>255) then D.Trap('range');
    v55 := D.Bytes[D.ByteIndex(v53,v54)];
    D.Words[D.Check(D.Frame^+28)] := v55;
    v56 := D.Words[D.Global(12)];
    v57 := D.Words[D.Check(Int64(v56)+14)];
    v58 := D.Words[D.Check(D.Frame^+4)];
    if (v58<0) or (v58>255) then D.Trap('range');
    v59 := D.Bytes[D.ByteIndex(v57,v58)];
    D.Words[D.Check(D.Frame^+26)] := v59;
    v60 := D.Words[D.Global(12)];
    v61 := D.Words[D.Check(Int64(v60)+15)];
    v62 := D.Words[D.Check(D.Frame^+4)];
    if (v62<0) or (v62>255) then D.Trap('range');
    v63 := D.Bytes[D.ByteIndex(v61,v62)];
    D.Words[D.Check(D.Frame^+29)] := v63;
    v64 := D.Words[D.Check(D.Frame^+26)];
    D.Words[D.Check(D.Frame^+27)] := v64;
    v65 := D.Words[D.Global(12)];
    v66 := D.Words[D.Check(Int64(v65)+0)];
    D.Words[D.Check(D.Frame^+21)] := v66;
    v67 := D.Words[D.Check(D.Frame^+10)];
    if v67=0 then begin D.Step(3468); goto B3468 end else begin D.Step(3459); goto B3459 end;
  B3459:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    D.Words[D.Check(D.Frame^+21)] := v3;
    begin D.Step(3468); goto B3468 end;
  B3468:
    v1 := D.Words[D.Check(D.Frame^+21)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3479); goto B3479 end else begin D.Step(3473); goto B3473 end;
  B3473:
    v1 := D.Words[D.Check(D.Frame^+21)];
    v2 := SarLongInt(v1,1 and 31);
    D.Words[D.Check(D.Frame^+21)] := v2;
    begin D.Step(3479); goto B3479 end;
  B3479:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(3520); goto B3520 end else begin D.Step(3484); goto B3484 end;
  B3484:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Abs(v1);
    D.Words[D.Check(D.Frame^+17)] := v2;
    v3 := D.Check(D.Frame^+27);
    v4 := D.Words[D.Check(D.Frame^+17)];
    Dec(D.Words[D.Check(v3)],v4);
    v5 := D.Check(D.Frame^+21);
    v6 := D.Words[D.Check(D.Frame^+17)];
    Dec(D.Words[D.Check(v5)],v6);
    v7 := D.Check(D.Frame^+14);
    v8 := D.Words[D.Check(D.Frame^+17)];
    Inc(D.Words[D.Check(v7)],v8);
    v9 := D.Check(D.Frame^+15);
    v10 := D.Words[D.Check(D.Frame^+17)];
    Inc(D.Words[D.Check(v9)],v10);
    v11 := D.Check(D.Frame^+22);
    v12 := D.Words[D.Check(D.Frame^+17)];
    Inc(D.Words[D.Check(v11)],v12);
    v13 := D.Check(D.Frame^+25);
    v14 := D.Words[D.Check(D.Frame^+17)];
    Inc(D.Words[D.Check(v13)],v14);
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(3520); goto B3520 end;
  B3520:
    v1 := D.Words[D.Check(D.Frame^+21)];
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := D.Words[D.Check(D.Frame^+27)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(3532); goto B3532 end else begin D.Step(3529); goto B3529 end;
  B3529:
    v1 := D.Words[D.Check(D.Frame^+27)];
    D.Words[D.Check(D.Frame^+12)] := v1;
    begin D.Step(3532); goto B3532 end;
  B3532:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+28)];
    v3 := D.Words[D.Check(D.Frame^+29)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := LongInt(Int64(v4) - (1));
    v6 := LongInt(Int64(v1) - (v5));
    D.Words[D.Check(D.Frame^+17)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(D.Frame^+28)];
    v9 := LongInt(Int64(v8) - (1));
    v10 := LongInt(Int64(v7) - (v9));
    D.Words[D.Check(D.Frame^+18)] := v10;
    v11 := D.Words[D.Check(D.Frame^+8)];
    v12 := Ord(v10 >= v11);
    if v12=0 then begin D.Step(3614); goto B3614 end else begin D.Step(3556); goto B3556 end;
  B3556:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(3614); goto B3614 end else begin D.Step(3562); goto B3562 end;
  B3562:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(3578); goto B3578 end else begin D.Step(3568); goto B3568 end;
  B3568:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := LongInt(Int64(v1) * (v2));
    v4 := D.Words[D.Check(D.Frame^+15)];
    v5 := LongInt(Int64(v3) + (v4));
    D.Words[D.Check(D.Frame^+23)] := v5;
    begin D.Step(3592); goto B3592 end;
  B3578:
    v1 := D.Words[D.Check(D.Frame^+22)];
    D.Words[D.Check(D.Frame^+23)] := v1;
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+17)];
    v5 := LongInt(Int64(v3) - (v4));
    v6 := D.Words[D.Check(D.Frame^+26)];
    v7 := LongInt(Int64(v5) * (v6));
    v8 := LongInt(Int64(v2) + (v7));
    D.Words[D.Check(D.Frame^+14)] := v8;
    begin D.Step(3592); goto B3592 end;
  B3592:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(3608); goto B3608 end else begin D.Step(3598); goto B3598 end;
  B3598:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := LongInt(Int64(v1) * (v2));
    v4 := D.Words[D.Check(D.Frame^+15)];
    v5 := LongInt(Int64(v3) + (v4));
    D.Words[D.Check(D.Frame^+24)] := v5;
    begin D.Step(3622); goto B3622 end;
  B3608:
    v1 := D.Words[D.Check(D.Frame^+25)];
    D.Words[D.Check(D.Frame^+24)] := v1;
    begin D.Step(3622); goto B3622 end;
  B3614:
    v1 := D.Words[D.Check(D.Frame^+22)];
    D.Words[D.Check(D.Frame^+23)] := v1;
    v2 := D.Words[D.Check(D.Frame^+22)];
    D.Words[D.Check(D.Frame^+24)] := v2;
    begin D.Step(3622); goto B3622 end;
  B3622:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := Ord(v3 > v5);
    if v6=0 then begin D.Step(3635); goto B3635 end else begin D.Step(3630); goto B3630 end;
  B3630:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v2) - (v3));
    D.Words[D.Check(D.Frame^+12)] := v4;
    begin D.Step(3635); goto B3635 end;
  B3635:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+27)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := Ord(v3 > v5);
    if v6=0 then begin D.Step(3650); goto B3650 end else begin D.Step(3644); goto B3644 end;
  B3644:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v2) - (v3));
    D.Words[D.Check(D.Frame^+27)] := v4;
    begin D.Step(3650); goto B3650 end;
  B3650:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(3685); goto B3685 end else begin D.Step(3655); goto B3655 end;
  B3655:
    v1 := D.Reserve(4);
    v2 := D.Words[D.Check(D.Frame^+22)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+23)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+24)];
    D.Words[D.Check(Int64(v1)+2)] := v4;
    v5 := D.Words[D.Check(D.Frame^+25)];
    D.Words[D.Check(Int64(v1)+3)] := v5;
    v6 := D.Words[D.Check(D.Frame^+27)];
    v7 := D.Words[D.Check(D.Frame^+26)];
    v8 := D.Words[D.Check(D.Frame^+12)];
    v9 := D.Words[D.Check(D.Frame^+11)];
    v10 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    PC := 3681;
    D.Enter(25,D.Frame^);
    Exit;
  B3681:
    D.Release(4);
    begin D.Step(3713); goto B3713 end;
  B3685:
    v1 := D.Reserve(4);
    v2 := D.Words[D.Check(D.Frame^+22)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+23)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+24)];
    D.Words[D.Check(Int64(v1)+2)] := v4;
    v5 := D.Words[D.Check(D.Frame^+25)];
    D.Words[D.Check(Int64(v1)+3)] := v5;
    v6 := D.Words[D.Check(D.Frame^+27)];
    v7 := D.Words[D.Check(D.Frame^+26)];
    v8 := D.Words[D.Check(D.Frame^+12)];
    v9 := D.Words[D.Check(D.Frame^+11)];
    v10 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    PC := 3711;
    D.Enter(24,D.Frame^);
    Exit;
  B3711:
    D.Release(4);
    begin D.Step(3713); goto B3713 end;
  B3713:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+21)];
    v3 := LongInt(Int64(v1) + (v2));
    D.ResultWord(v3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine26;
  label B3718, B3730, B3736, B3742, B3747, B3755, B3764, B3773, B3785, B3793, B3797, B3800, B3803, B3811, B3819, B3823, B3826, B3829, B3833, B3892, B3903, B3909, B3915, B3960, B3964;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26: LongInt;
  begin
    case PC of
      3718: goto B3718;
      3730: goto B3730;
      3736: goto B3736;
      3742: goto B3742;
      3747: goto B3747;
      3755: goto B3755;
      3764: goto B3764;
      3773: goto B3773;
      3785: goto B3785;
      3793: goto B3793;
      3797: goto B3797;
      3800: goto B3800;
      3803: goto B3803;
      3811: goto B3811;
      3819: goto B3819;
      3823: goto B3823;
      3826: goto B3826;
      3829: goto B3829;
      3833: goto B3833;
      3892: goto B3892;
      3903: goto B3903;
      3909: goto B3909;
      3915: goto B3915;
      3960: goto B3960;
      3964: goto B3964;
    else D.Trap('invalid continuation') end;
  B3718:
    D.Reserve(6);
    v1 := D.Global(2);
    D.ResultWord(1145913892);
    D.ResultWord(v1);
    PC := 3730;
    D.Invoke(D.Target(8),8);
    Exit;
  B3730:
    v1 := D.ExternalWord(D.Target(8),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3742); goto B3742 end else begin D.Step(3736); goto B3736 end;
  B3736:
    v1 := D.ExternalWord(D.Target(8),3);
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B3742:
    D.Words[D.Check(D.Frame^+6)] := 0;
    PC := 3747;
    D.Invoke(D.Target(12),2);
    Exit;
  B3747:
    v1 := D.Argument();
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(3773); goto B3773 end else begin D.Step(3755); goto B3755 end;
  B3755:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Check(D.Frame^+5);
    v3 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3764;
    D.Invoke(D.Target(12),1);
    Exit;
  B3764:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(3755); goto B3755 end else begin D.Step(3773); goto B3773 end;
  B3773:
    v1 := D.ExternalWord(D.Target(8),4);
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 >= 480);
    if v4=0 then begin D.ResultWord(0); begin D.Step(3797); goto B3797 end end else begin D.Step(3785); goto B3785 end;
  B3785:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Ord(v2 >= 360);
    if v3=0 then begin D.ResultWord(0); begin D.Step(3797); goto B3797 end end else begin D.Step(3793); goto B3793 end;
  B3793:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2 >= 4);
    D.ResultWord(v3);
    begin D.Step(3797); goto B3797 end;
  B3797:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3803); goto B3803 end else begin D.Step(3800); goto B3800 end;
  B3800:
    D.Trap('TRAP 129');
    Exit;
  B3803:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 <= 1024);
    if v3=0 then begin D.ResultWord(0); begin D.Step(3823); goto B3823 end end else begin D.Step(3811); goto B3811 end;
  B3811:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Ord(v2 <= 1024);
    if v3=0 then begin D.ResultWord(0); begin D.Step(3823); goto B3823 end end else begin D.Step(3819); goto B3819 end;
  B3819:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2 <= 8);
    D.ResultWord(v3);
    begin D.Step(3823); goto B3823 end;
  B3823:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3829); goto B3829 end else begin D.Step(3826); goto B3826 end;
  B3826:
    D.Trap('TRAP 165');
    Exit;
  B3829:
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+8)] := 15;
    begin D.Step(3833); goto B3833 end;
  B3833:
    v1 := D.ExternalWord(D.Target(8),4);
    v2 := LongInt(Int64(v1) + (12));
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Check(Int64(v5)+Int64(v3)*3);
    D.Words[D.Check(D.Frame^+9)] := v6;
    v7 := D.Pool()+13;
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := LongInt(Int64(v8) * (3));
    if (v9<0) or (v9>47) then D.Trap('range');
    v10 := D.Words[D.Check(Int64(v7)+(v9))];
    D.Words[D.Check(Int64(v6)+0)] := v10;
    v11 := D.Words[D.Check(D.Frame^+9)];
    v12 := D.Pool()+13;
    v13 := D.Words[D.Check(D.Frame^+6)];
    v14 := LongInt(Int64(v13) * (3));
    v15 := LongInt(Int64(v14) + (1));
    if (v15<0) or (v15>47) then D.Trap('range');
    v16 := D.Words[D.Check(Int64(v12)+(v15))];
    D.Words[D.Check(Int64(v11)+1)] := v16;
    v17 := D.Words[D.Check(D.Frame^+9)];
    v18 := D.Pool()+13;
    v19 := D.Words[D.Check(D.Frame^+6)];
    v20 := LongInt(Int64(v19) * (3));
    v21 := LongInt(Int64(v20) + (2));
    if (v21<0) or (v21>47) then D.Trap('range');
    v22 := D.Words[D.Check(Int64(v18)+(v21))];
    D.Words[D.Check(Int64(v17)+2)] := v22;
    v23 := D.Words[D.Check(D.Frame^+6)];
    v24 := LongInt(Int64(v23) + (1));
    D.Words[D.Check(D.Frame^+6)] := v24;
    v25 := D.Words[D.Check(D.Frame^+8)];
    v26 := Ord(v24 > v25);
    if v26=0 then begin D.Step(3833); goto B3833 end else begin D.Step(3892); goto B3892 end;
  B3892:
    v1 := D.ExternalWord(D.Target(8),4);
    v2 := LongInt(Int64(v1) + (12));
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(16);
    PC := 3903;
    D.Invoke(D.Target(8),4);
    Exit;
  B3903:
    v1 := D.ExternalWord(D.Target(8),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3915); goto B3915 end else begin D.Step(3909); goto B3909 end;
  B3909:
    v1 := D.ExternalWord(D.Target(8),3);
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B3915:
    v1 := D.Words[D.Global(3)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    D.Words[D.Check(Int64(v1)+8)] := 0;
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v2)+4)] := 0;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.ExternalWord(D.Target(8),4);
    v5 := D.Words[D.Check(Int64(v4)+2)];
    D.Words[D.Check(Int64(v3)+6)] := v5;
    v6 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v6)+0)] := 0;
    v7 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v7)+3)] := 0;
    v8 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v8)+9)] := 0;
    v9 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v9)+5)] := 0;
    v10 := D.Words[D.Check(D.Frame^+8)];
    v11 := D.ExternalWord(D.Target(8),4);
    v12 := D.Words[D.Check(Int64(v11)+3)];
    D.Words[D.Check(Int64(v10)+7)] := v12;
    v13 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v13)+1)] := 15;
    v14 := D.Words[D.Check(D.Frame^+8)];
    v15 := D.Words[D.Check(Int64(v14)+1)];
    D.Words[D.Check(Int64(v14)+2)] := v15;
    D.ResultWord(1);
    D.ResultWord(2);
    D.ResultWord(3);
    PC := 3960;
    D.Invoke(D.Target(10),1);
    Exit;
  B3960:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    PC := 3964;
    D.Invoke(D.Target(9),3);
    Exit;
  B3964:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine27;
  label B3965, B4008, B4036, B4135, B4140, B4144, B4156, B4162, B4166, B4170, B4171;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40, v41, v42, v43, v44, v45, v46, v47, v48, v49, v50, v51, v52, v53, v54, v55, v56, v57: LongInt;
  begin
    case PC of
      3965: goto B3965;
      4008: goto B4008;
      4036: goto B4036;
      4135: goto B4135;
      4140: goto B4140;
      4144: goto B4144;
      4156: goto B4156;
      4162: goto B4162;
      4166: goto B4166;
      4170: goto B4170;
      4171: goto B4171;
    else D.Trap('invalid continuation') end;
  B3965:
    D.Reserve(2);
    v1 := D.ExternalWord(D.Target(10),19);
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := LongInt(Int64(v2) + (3));
    D.Words[D.Check(D.Frame^+4)] := v3;
    v4 := D.Words[D.Global(4)];
    v5 := D.Words[D.Global(3)];
    v6 := LongInt(Int64(v5) + (4));
    D.ForwardWords(v4,v6,4);
    v7 := D.Words[D.Global(4)];
    D.Words[D.Check(D.Frame^+5)] := v7;
    D.Store(1);
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    v10 := LongInt(Int64(v9) + (1));
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Words[D.Check(Int64(v11)+1)];
    v13 := LongInt(Int64(v12) + (1));
    v14 := D.Words[D.Check(D.Frame^+5)];
    v15 := D.Words[D.Check(Int64(v14)+0)];
    v16 := D.Words[D.Check(D.Frame^+5)];
    v17 := D.Words[D.Check(Int64(v16)+2)];
    v18 := LongInt(Int64(v15) + (v17));
    v19 := LongInt(Int64(v18) - (2));
    v20 := D.Words[D.Check(D.Frame^+5)];
    v21 := D.Words[D.Check(Int64(v20)+1)];
    v22 := D.Words[D.Check(D.Frame^+5)];
    v23 := D.Words[D.Check(Int64(v22)+3)];
    v24 := LongInt(Int64(v21) + (v23));
    v25 := LongInt(Int64(v24) - (2));
    D.ResultWord(0);
    D.ResultWord(v10);
    D.ResultWord(v13);
    D.ResultWord(v19);
    D.ResultWord(v25);
    PC := 4008;
    D.Enter(14,D.Frame^);
    Exit;
  B4008:
    D.Release(1);
    D.Store(0);
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (3));
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := LongInt(Int64(v5) + (3));
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(Int64(v9)+2)];
    v11 := LongInt(Int64(v8) + (v10));
    v12 := LongInt(Int64(v11) - (4));
    v13 := D.Words[D.Check(D.Frame^+5)];
    v14 := D.Words[D.Check(Int64(v13)+1)];
    v15 := D.Words[D.Check(D.Frame^+5)];
    v16 := D.Words[D.Check(Int64(v15)+3)];
    v17 := LongInt(Int64(v14) + (v16));
    v18 := LongInt(Int64(v17) - (4));
    D.ResultWord(1);
    D.ResultWord(v3);
    D.ResultWord(v6);
    D.ResultWord(v12);
    D.ResultWord(v18);
    PC := 4036;
    D.Enter(14,D.Frame^);
    Exit;
  B4036:
    D.Release(1);
    v1 := D.Words[D.Global(4)];
    Inc(D.Words[D.Check(v1)],4);
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) + (2));
    Dec(D.Words[D.Check(v3)],8);
    v4 := D.Words[D.Global(4)];
    v5 := LongInt(Int64(v4) + (1));
    Inc(D.Words[D.Check(v5)],4);
    v6 := D.Words[D.Global(4)];
    v7 := LongInt(Int64(v6) + (3));
    Dec(D.Words[D.Check(v7)],8);
    v8 := D.Words[D.Global(8)];
    v9 := D.Words[D.Global(4)];
    D.ForwardWords(v8,v9,4);
    v10 := D.Words[D.Global(8)];
    v11 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v10)+3)] := v11;
    v12 := D.Words[D.Global(7)];
    v13 := D.Words[D.Global(8)];
    D.ForwardWords(v12,v13,4);
    v14 := D.Words[D.Global(7)];
    v15 := D.Words[D.Check(Int64(v14)+1)];
    v16 := D.Words[D.Check(D.Frame^+4)];
    v17 := LongInt(Int64(v15) + (v16));
    D.Words[D.Check(Int64(v14)+1)] := v17;
    v18 := D.Words[D.Global(6)];
    v19 := D.Words[D.Global(8)];
    D.ForwardWords(v18,v19,4);
    v20 := D.Words[D.Global(6)];
    v21 := D.Words[D.Global(4)];
    v22 := D.Words[D.Check(Int64(v21)+1)];
    v23 := D.Words[D.Global(4)];
    v24 := D.Words[D.Check(Int64(v23)+3)];
    v25 := LongInt(Int64(v22) + (v24));
    v26 := D.Words[D.Check(D.Frame^+4)];
    v27 := LongInt(Int64(v25) - (v26));
    D.Words[D.Check(Int64(v20)+1)] := v27;
    v28 := D.Words[D.Global(5)];
    v29 := D.Words[D.Global(6)];
    D.ForwardWords(v28,v29,4);
    v30 := D.Words[D.Global(5)];
    v31 := D.Words[D.Global(6)];
    v32 := D.Words[D.Check(Int64(v31)+1)];
    v33 := D.Words[D.Check(D.Frame^+4)];
    v34 := LongInt(Int64(v32) - (v33));
    D.Words[D.Check(Int64(v30)+1)] := v34;
    v35 := D.Words[D.Global(6)];
    v36 := D.Words[D.Check(Int64(v35)+2)];
    v37 := D.Words[D.Check(D.Frame^+4)];
    v38 := LongInt(Int64(v36) - (v37));
    D.Words[D.Check(Int64(v35)+2)] := v38;
    v39 := D.Words[D.Global(9)];
    v40 := D.Words[D.Global(6)];
    D.ForwardWords(v39,v40,4);
    v41 := D.Words[D.Global(9)];
    v42 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v41)+2)] := v42;
    v43 := D.Words[D.Global(6)];
    v44 := D.Words[D.Check(Int64(v43)+0)];
    v45 := D.Words[D.Check(D.Frame^+4)];
    v46 := LongInt(Int64(v44) + (v45));
    D.Words[D.Check(Int64(v43)+0)] := v46;
    v47 := D.Words[D.Global(4)];
    v48 := D.Words[D.Check(Int64(v47)+3)];
    v49 := D.Words[D.Check(D.Frame^+4)];
    v50 := LongInt(Cardinal(v49) shl (2 and 31));
    v51 := LongInt(Int64(v48) - (v50));
    D.Words[D.Check(Int64(v47)+3)] := v51;
    v52 := D.Words[D.Global(4)];
    v53 := D.Words[D.Check(Int64(v52)+1)];
    v54 := D.Words[D.Check(D.Frame^+4)];
    v55 := LongInt(Int64(v54) + (v54));
    v56 := LongInt(Int64(v53) + (v55));
    D.Words[D.Check(Int64(v52)+1)] := v56;
    v57 := D.Words[D.Global(9)];
    D.ResultWord(v57);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 4135;
    D.Enter(1,D.Frame^);
    Exit;
  B4135:
    v1 := D.Words[D.Global(9)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 4140;
    D.Invoke(D.Target(10),7);
    Exit;
  B4140:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 4144;
    D.Enter(1,D.Frame^);
    Exit;
  B4144:
    v1 := D.Words[D.Global(6)];
    D.Store(v1);
    v2 := D.Pool()+61;
    v3 := -(1);
    D.ResultWord(10);
    D.ResultWord(v2);
    D.ResultWord(18);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 4156;
    D.Enter(2,D.Frame^);
    Exit;
  B4156:
    D.Release(1);
    v1 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 4162;
    D.Enter(1,D.Frame^);
    Exit;
  B4162:
    v1 := D.Words[D.Global(8)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 4166;
    D.Enter(1,D.Frame^);
    Exit;
  B4166:
    v1 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 4170;
    D.Enter(1,D.Frame^);
    Exit;
  B4170:
    PC := 4171;
    D.Enter(3,D.Frame^);
    Exit;
  B4171:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B4172, B4180, B4182, B4198, B4205, B4216, B4228, B4235;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      4172: goto B4172;
      4180: goto B4180;
      4182: goto B4182;
      4198: goto B4198;
      4205: goto B4205;
      4216: goto B4216;
      4228: goto B4228;
      4235: goto B4235;
    else D.Trap('invalid continuation') end;
  B4172:
    D.Words[D.Global(2)] := 2147483520;
    D.Words[D.Global(11)] := 2147483520;
    D.Words[D.Global(12)] := 2147483520;
    PC := 4180;
    D.Enter(26,D.Frame^);
    Exit;
  B4180:
    PC := 4182;
    D.Enter(27,D.Frame^);
    Exit;
  B4182:
    D.Words[D.Global(12)] := 2147483520;
    D.Words[D.Global(13)] := 32;
    D.Words[D.Global(14)] := 32;
    v1 := D.Words[D.Global(17)];
    D.ResultWord(v1);
    D.ResultWord(255);
    D.ResultWord(2147483520);
    PC := 4198;
    D.Invoke(D.Target(6),6);
    Exit;
  B4198:
    v1 := D.Words[D.Global(18)];
    D.ResultWord(v1);
    D.ResultWord(255);
    PC := 4205;
    D.Invoke(D.Target(6),5);
    Exit;
  B4205:
    v1 := D.Words[D.Global(20)];
    D.Words[D.Global(19)] := v1;
    v2 := D.Words[D.Global(20)];
    D.ResultWord(v2);
    D.ResultWord(7);
    D.ResultWord(0);
    PC := 4216;
    D.Invoke(D.Target(6),6);
    Exit;
  B4216:
    v1 := D.Words[D.Global(22)];
    D.Words[D.Global(21)] := v1;
    v2 := D.Words[D.Global(22)];
    v3 := -(1);
    D.ResultWord(v2);
    D.ResultWord(7);
    D.ResultWord(v3);
    PC := 4228;
    D.Invoke(D.Target(6),6);
    Exit;
  B4228:
    v1 := D.ExternalWord(D.Target(15),5);
    D.ResultWord(v1);
    D.ResultWord(8);
    PC := 4235;
    D.Invoke(D.Target(15),7);
    Exit;
  B4235:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    112..229: Routine14;
    232..263: Routine1;
    266..361: Routine2;
    364..433: Routine3;
    436..436: Routine4;
    449..449: Routine5;
    474..474: Routine15;
    482..482: Routine16;
    490..566: Routine17;
    608..685: Routine18;
    720..734: Routine8;
    741..839: Routine10;
    840..1087: Routine11;
    1100..1165: Routine19;
    1169..1498: Routine12;
    1505..1625: Routine6;
    1626..1659: Routine20;
    1661..1948: Routine7;
    1949..2185: Routine21;
    2191..2333: Routine23;
    2344..2628: Routine22;
    2634..2697: Routine9;
    2698..2954: Routine24;
    2955..3262: Routine25;
    3263..3713: Routine13;
    3718..3964: Routine26;
    3965..4171: Routine27;
    4172..4235: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

unit ExAot266_fedScreen;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from fed/fedScreen.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init266(var Image: TCodeModule);
procedure Run266(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init266(var Image: TCodeModule);
  const DataBytes: array[0..327] of Byte = (
    102,101,100,83,99,114,101,101,110,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,0,0,0,1,0,0,0,
    1,0,0,0,2,0,0,0,2,0,0,0,2,0,0,0,3,0,0,0,3,0,0,0,3,0,0,0,2,0,0,0,
    2,0,0,0,2,0,0,0,2,0,0,0,2,0,0,0,0,0,0,0,0,0,0,0,2,0,0,0,0,0,0,0,
    0,0,0,0,0,0,0,0,2,0,0,0,3,0,0,0,3,0,0,0,3,0,0,0,3,0,0,0,3,0,0,0,
    3,0,0,0,3,0,0,0,3,0,0,0,3,0,0,0,3,0,0,0,3,0,0,0,3,0,0,0,3,0,0,0,
    2,0,0,0,2,0,0,0,3,0,0,0,3,0,0,0,2,0,0,0,2,0,0,0,3,0,0,0,2,0,0,0,
    2,0,0,0,2,0,0,0,3,0,0,0,32,32,70,111,110,116,32,69,100,105,116,111,114,32,86,48,49,46,48,48,
    0,0,0,0,51,3,0,0,156,0,0,0,190,0,0,0,32,1,0,0,104,1,0,0,117,1,0,0,36,0,0,0,
    142,1,0,0,102,2,0,0,10,0,0,0,8,0,0,0,9,0,0,0,4,0,0,0,8,0,0,0,4,0,0,0,
    7,0,0,0,4,0,0,0,6,0,0,0,4,0,0,0,5,0,0,0,4,0,0,0,4,0,0,0,4,0,0,0,
    3,0,0,0,10,0,0,0);

  begin with Image do begin
    Name := 'fedScreen'; Path := Name+'.pas';
    Pool := 57; Procs := 9; Code := Procs;
    Multi := 8; Extra := 42;
    Globals := 22; SetLength(Imports,10);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 131;
    Imports[1].Target := 36;
    Imports[2].Target := 132;
    Imports[3].Target := 67;
    Imports[4].Target := 128;
    Imports[5].Target := 130;
    Imports[6].Target := 56;
    Imports[7].Target := 55;
    Imports[8].Target := 66;
    Imports[9].Target := 68;
  end end;

procedure Run266(var PC: Integer; const D: TDirectContext);
  procedure Routine6;
  label B36, B48, B71, B73, B76, B83, B88, B100, B112, B117, B124, B129, B141, B153;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      36: goto B36;
      48: goto B48;
      71: goto B71;
      73: goto B73;
      76: goto B76;
      83: goto B83;
      88: goto B88;
      100: goto B100;
      112: goto B112;
      117: goto B117;
      124: goto B124;
      129: goto B129;
      141: goto B141;
      153: goto B153;
    else D.Trap('invalid continuation') end;
  B36:
    D.SaveValues();
    v1 := D.Reserve(10);
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Global(3)];
    D.ForwardWords(v1,v2,10);
    v3 := D.Words[D.Check(D.Frame^-1)];
    if v3=0 then begin D.Step(73); goto B73 end else begin D.Step(48); goto B48 end;
  B48:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.ExternalWord(D.Target(8),11);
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
    PC := 71;
    D.Invoke(D.Target(6),10);
    Exit;
  B71:
    D.Release(1);
    begin D.Step(73); goto B73 end;
  B73:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=0 then begin D.Step(83); goto B83 end else begin D.Step(76); goto B76 end;
  B76:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.ExternalWord(D.Target(8),10);
    D.Words[D.Check(Int64(v1)+2)] := v2;
    begin D.Step(88); goto B88 end;
  B83:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.ExternalWord(D.Target(8),12);
    D.Words[D.Check(Int64(v1)+2)] := v2;
    begin D.Step(88); goto B88 end;
  B88:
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
    PC := 100;
    D.Invoke(D.Target(6),8);
    Exit;
  B100:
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
    PC := 112;
    D.Invoke(D.Target(6),8);
    Exit;
  B112:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=0 then begin D.Step(124); goto B124 end else begin D.Step(117); goto B117 end;
  B117:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.ExternalWord(D.Target(8),12);
    D.Words[D.Check(Int64(v1)+2)] := v2;
    begin D.Step(129); goto B129 end;
  B124:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.ExternalWord(D.Target(8),10);
    D.Words[D.Check(Int64(v1)+2)] := v2;
    begin D.Step(129); goto B129 end;
  B129:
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
    PC := 141;
    D.Invoke(D.Target(6),8);
    Exit;
  B141:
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
    PC := 153;
    D.Invoke(D.Target(6),8);
    Exit;
  B153:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B156, B187;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24: LongInt;
  begin
    case PC of
      156: goto B156;
      187: goto B187;
    else D.Trap('invalid continuation') end;
  B156:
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
    PC := 187;
    D.Enter(6,D.Frame^);
    Exit;
  B187:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B190, B285;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40, v41: LongInt;
  begin
    case PC of
      190: goto B190;
      285: goto B285;
    else D.Trap('invalid continuation') end;
  B190:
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
    v18 := D.ExternalWord(D.Target(8),9);
    D.Words[D.Check(Int64(v17)+2)] := v18;
    v19 := D.Words[D.Check(D.Frame^+9)];
    v20 := LongInt(Int64(v19) + (4));
    v21 := D.Words[D.Check(D.Frame^-1)];
    D.ForwardWords(v20,v21,4);
    v22 := D.Words[D.Check(D.Frame^+9)];
    v23 := D.ExternalWord(D.Target(8),11);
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
    v34 := D.ExternalWord(D.Target(8),18);
    v35 := D.Words[D.Check(Int64(v34)+7)];
    v36 := LongInt(Int64(v33) + (v35));
    D.Words[D.Check(Int64(v24)+3)] := v36;
    v37 := D.ExternalWord(D.Target(8),18);
    v38 := D.Words[D.Check(D.Frame^+7)];
    v39 := D.Words[D.Check(D.Frame^+6)];
    v40 := D.Words[D.Check(D.Frame^+5)];
    v41 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v37);
    D.ResultWord(v38);
    D.ResultWord(v39);
    D.ResultWord(v40);
    D.ResultWord(v41);
    PC := 285;
    D.Invoke(D.Target(6),29);
    Exit;
  B285:
    D.Release(4);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B288, B326, B357;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22: LongInt;
  begin
    case PC of
      288: goto B288;
      326: goto B326;
      357: goto B357;
    else D.Trap('invalid continuation') end;
  B288:
    D.Reserve(1);
    v1 := D.Reserve(10);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(3)];
    D.ForwardWords(v1,v2,10);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.ExternalWord(D.Target(8),10);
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
    PC := 326;
    D.Invoke(D.Target(6),10);
    Exit;
  B326:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(8),9);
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
    PC := 357;
    D.Invoke(D.Target(6),11);
    Exit;
  B357:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B360;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      360: goto B360;
    else D.Trap('invalid continuation') end;
  B360:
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
  label B373;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      373: goto B373;
    else D.Trap('invalid continuation') end;
  B373:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.ExternalWord(D.Target(10),6);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v2) - (v4));
    v6 := D.ExternalWord(D.Target(10),7);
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
  procedure Routine7;
  label B398, B410, B416, B422, B434, B442, B446, B449, B452, B460, B468, B472, B475, B478, B482, B541, B552, B558, B564, B609, B613;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26: LongInt;
  begin
    case PC of
      398: goto B398;
      410: goto B410;
      416: goto B416;
      422: goto B422;
      434: goto B434;
      442: goto B442;
      446: goto B446;
      449: goto B449;
      452: goto B452;
      460: goto B460;
      468: goto B468;
      472: goto B472;
      475: goto B475;
      478: goto B478;
      482: goto B482;
      541: goto B541;
      552: goto B552;
      558: goto B558;
      564: goto B564;
      609: goto B609;
      613: goto B613;
    else D.Trap('invalid continuation') end;
  B398:
    D.Reserve(6);
    v1 := D.Global(2);
    D.ResultWord(1145913892);
    D.ResultWord(v1);
    PC := 410;
    D.Invoke(D.Target(5),8);
    Exit;
  B410:
    v1 := D.ExternalWord(D.Target(5),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(422); goto B422 end else begin D.Step(416); goto B416 end;
  B416:
    v1 := D.ExternalWord(D.Target(5),3);
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B422:
    v1 := D.ExternalWord(D.Target(5),4);
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 >= 480);
    if v4=0 then begin D.ResultWord(0); begin D.Step(446); goto B446 end end else begin D.Step(434); goto B434 end;
  B434:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Ord(v2 >= 360);
    if v3=0 then begin D.ResultWord(0); begin D.Step(446); goto B446 end end else begin D.Step(442); goto B442 end;
  B442:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2 >= 4);
    D.ResultWord(v3);
    begin D.Step(446); goto B446 end;
  B446:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(452); goto B452 end else begin D.Step(449); goto B449 end;
  B449:
    D.Trap('TRAP 129');
    Exit;
  B452:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 <= 1024);
    if v3=0 then begin D.ResultWord(0); begin D.Step(472); goto B472 end end else begin D.Step(460); goto B460 end;
  B460:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Ord(v2 <= 1024);
    if v3=0 then begin D.ResultWord(0); begin D.Step(472); goto B472 end end else begin D.Step(468); goto B468 end;
  B468:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2 <= 8);
    D.ResultWord(v3);
    begin D.Step(472); goto B472 end;
  B472:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(478); goto B478 end else begin D.Step(475); goto B475 end;
  B475:
    D.Trap('TRAP 165');
    Exit;
  B478:
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+8)] := 15;
    begin D.Step(482); goto B482 end;
  B482:
    v1 := D.ExternalWord(D.Target(5),4);
    v2 := LongInt(Int64(v1) + (12));
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Check(Int64(v5)+Int64(v3)*3);
    D.Words[D.Check(D.Frame^+9)] := v6;
    v7 := D.Pool()+3;
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := LongInt(Int64(v8) * (3));
    if (v9<0) or (v9>47) then D.Trap('range');
    v10 := D.Words[D.Check(Int64(v7)+(v9))];
    D.Words[D.Check(Int64(v6)+0)] := v10;
    v11 := D.Words[D.Check(D.Frame^+9)];
    v12 := D.Pool()+3;
    v13 := D.Words[D.Check(D.Frame^+6)];
    v14 := LongInt(Int64(v13) * (3));
    v15 := LongInt(Int64(v14) + (1));
    if (v15<0) or (v15>47) then D.Trap('range');
    v16 := D.Words[D.Check(Int64(v12)+(v15))];
    D.Words[D.Check(Int64(v11)+1)] := v16;
    v17 := D.Words[D.Check(D.Frame^+9)];
    v18 := D.Pool()+3;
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
    if v26=0 then begin D.Step(482); goto B482 end else begin D.Step(541); goto B541 end;
  B541:
    v1 := D.ExternalWord(D.Target(5),4);
    v2 := LongInt(Int64(v1) + (12));
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(16);
    PC := 552;
    D.Invoke(D.Target(5),4);
    Exit;
  B552:
    v1 := D.ExternalWord(D.Target(5),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(564); goto B564 end else begin D.Step(558); goto B558 end;
  B558:
    v1 := D.ExternalWord(D.Target(5),3);
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B564:
    v1 := D.Words[D.Global(3)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    D.Words[D.Check(Int64(v1)+8)] := 0;
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v2)+4)] := 0;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.ExternalWord(D.Target(5),4);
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
    v11 := D.ExternalWord(D.Target(5),4);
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
    PC := 609;
    D.Invoke(D.Target(8),1);
    Exit;
  B609:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    PC := 613;
    D.Invoke(D.Target(6),3);
    Exit;
  B613:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B614, B657, B685, B784, B789, B793, B803, B809, B813, B817, B818;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40, v41, v42, v43, v44, v45, v46, v47, v48, v49, v50, v51, v52, v53, v54, v55, v56, v57: LongInt;
  begin
    case PC of
      614: goto B614;
      657: goto B657;
      685: goto B685;
      784: goto B784;
      789: goto B789;
      793: goto B793;
      803: goto B803;
      809: goto B809;
      813: goto B813;
      817: goto B817;
      818: goto B818;
    else D.Trap('invalid continuation') end;
  B614:
    D.Reserve(2);
    v1 := D.ExternalWord(D.Target(8),19);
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
    PC := 657;
    D.Enter(6,D.Frame^);
    Exit;
  B657:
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
    PC := 685;
    D.Enter(6,D.Frame^);
    Exit;
  B685:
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
    PC := 784;
    D.Enter(1,D.Frame^);
    Exit;
  B784:
    v1 := D.Words[D.Global(9)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 789;
    D.Invoke(D.Target(8),7);
    Exit;
  B789:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 793;
    D.Enter(1,D.Frame^);
    Exit;
  B793:
    v1 := D.Words[D.Global(6)];
    D.Store(v1);
    v2 := D.Words[D.Global(10)];
    v3 := -(1);
    D.ResultWord(0);
    D.ResultWord(v2);
    D.ResultWord(31);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 803;
    D.Enter(2,D.Frame^);
    Exit;
  B803:
    D.Release(1);
    v1 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 809;
    D.Enter(1,D.Frame^);
    Exit;
  B809:
    v1 := D.Words[D.Global(8)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 813;
    D.Enter(1,D.Frame^);
    Exit;
  B813:
    v1 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 817;
    D.Enter(1,D.Frame^);
    Exit;
  B817:
    PC := 818;
    D.Enter(3,D.Frame^);
    Exit;
  B818:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B819, B828, B829, B836;
  var v1, v2: LongInt;
  begin
    case PC of
      819: goto B819;
      828: goto B828;
      829: goto B829;
      836: goto B836;
    else D.Trap('invalid continuation') end;
  B819:
    D.Words[D.Global(2)] := 2147483520;
    v1 := D.Words[D.Global(10)];
    v2 := D.Pool()+51;
    D.ForwardWords(v1,v2,6);
    PC := 828;
    D.Enter(7,D.Frame^);
    Exit;
  B828:
    PC := 829;
    D.Enter(8,D.Frame^);
    Exit;
  B829:
    v1 := D.ExternalWord(D.Target(10),5);
    D.ResultWord(v1);
    D.ResultWord(8);
    PC := 836;
    D.Invoke(D.Target(10),7);
    Exit;
  B836:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    36..153: Routine6;
    156..187: Routine1;
    190..285: Routine2;
    288..357: Routine3;
    360..360: Routine4;
    373..373: Routine5;
    398..613: Routine7;
    614..818: Routine8;
    819..836: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

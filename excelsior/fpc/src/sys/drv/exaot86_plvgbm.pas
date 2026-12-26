unit ExAot86_PLvgBM;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from drv/PLvgBM.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init86(var Image: TCodeModule);
procedure Run86(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init86(var Image: TCodeModule);
  const DataBytes: array[0..259] of Byte = (
    80,76,118,103,66,77,0,0,208,3,0,0,236,3,0,0,158,4,0,0,158,4,0,0,158,4,0,0,158,4,0,0,
    158,4,0,0,158,4,0,0,158,4,0,0,158,4,0,0,158,4,0,0,158,4,0,0,158,4,0,0,158,4,0,0,
    158,4,0,0,158,4,0,0,239,3,0,0,244,3,0,0,249,3,0,0,251,3,0,0,42,4,0,0,63,4,0,0,
    89,4,0,0,142,4,0,0,142,4,0,0,224,4,0,0,220,4,0,0,220,4,0,0,220,4,0,0,220,4,0,0,
    220,4,0,0,220,4,0,0,199,4,0,0,0,0,0,0,36,5,0,0,76,0,0,0,117,0,0,0,205,0,0,0,
    149,0,0,0,159,0,0,0,48,1,0,0,155,1,0,0,134,2,0,0,219,2,0,0,237,2,0,0,11,3,0,0,
    60,3,0,0,103,3,0,0,120,3,0,0,183,3,0,0,165,4,0,0,225,4,0,0,245,4,0,0,7,0,0,0,
    16,0,0,0,6,0,0,0,48,0,0,0,4,0,0,0,20,0,0,0,3,0,0,0,5,0,0,0,2,0,0,0,
    12,0,0,0);

  begin with Image do begin
    Name := 'PLvgBM'; Path := Name+'.pas';
    Pool := 36; Procs := 19; Code := Procs;
    Multi := 5; Extra := 101;
    Globals := 21; SetLength(Imports,9);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 7;
    Imports[1].Target := 45;
    Imports[2].Target := 55;
    Imports[3].Target := 46;
    Imports[4].Target := 71;
    Imports[5].Target := 0;
    Imports[6].Target := 58;
    Imports[7].Target := 50;
    Imports[8].Target := 56;
  end end;

procedure Run86(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B76;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26: LongInt;
  begin
    case PC of
      76: goto B76;
    else D.Trap('invalid continuation') end;
  B76:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(2)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    v7 := LongInt(Int64(v4) + (v6));
    D.Words[D.Check(Int64(v3)+6)] := v7;
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(Int64(v8)+7)];
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := D.Words[D.Check(Int64(v10)+5)];
    v12 := LongInt(Int64(v9) + (v11));
    D.Words[D.Check(Int64(v8)+7)] := v12;
    v13 := D.Words[D.Check(D.Frame^+6)];
    v14 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v13)+4)] := v14;
    v15 := D.Words[D.Check(D.Frame^+6)];
    v16 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v15)+5)] := v16;
    v17 := D.Words[D.Check(D.Frame^+6)];
    v18 := D.Words[D.Check(Int64(v17)+6)];
    v19 := D.Words[D.Check(D.Frame^+6)];
    v20 := D.Words[D.Check(Int64(v19)+4)];
    v21 := LongInt(Int64(v18) - (v20));
    D.Words[D.Check(Int64(v17)+6)] := v21;
    v22 := D.Words[D.Check(D.Frame^+6)];
    v23 := D.Words[D.Check(Int64(v22)+7)];
    v24 := D.Words[D.Check(D.Frame^+6)];
    v25 := D.Words[D.Check(Int64(v24)+5)];
    v26 := LongInt(Int64(v23) - (v25));
    D.Words[D.Check(Int64(v22)+7)] := v26;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B117, B123, B126, B129, B132;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      117: goto B117;
      123: goto B123;
      126: goto B126;
      129: goto B129;
      132: goto B132;
    else D.Trap('invalid continuation') end;
  B117:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.ResultWord(0); begin D.Step(126); goto B126 end end else begin D.Step(123); goto B123 end;
  B123:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 > 0);
    D.ResultWord(v2);
    begin D.Step(126); goto B126 end;
  B126:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(132); goto B132 end else begin D.Step(129); goto B129 end;
  B129:
    D.Trap('TRAP 74');
    Exit;
  B132:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Check(Int64(v6)+31);
    v8 := SarLongInt(v7,5 and 31);
    D.Words[D.Check(Int64(v5)+2)] := v8;
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v9)+3)] := v10;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B149;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      149: goto B149;
    else D.Trap('invalid continuation') end;
  B149:
    D.SaveValues();
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(0);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.Graphics(5);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B159, B192, B193, B204;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      159: goto B159;
      192: goto B192;
      193: goto B193;
      204: goto B204;
    else D.Trap('invalid continuation') end;
  B159:
    D.SaveValues();
    D.Reserve(3);
    v1 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+9)] := v1;
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v3)+2)] := v4;
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v5)+1)] := v6;
    v7 := D.Words[D.Check(D.Frame^+11)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v7)+3)] := v8;
    v9 := D.Words[D.Global(3)];
    D.Words[D.Check(D.Frame^+12)] := v9;
    v10 := D.Words[D.Check(D.Frame^+9)];
    v11 := D.Words[D.Check(D.Frame^+12)];
    v12 := D.Words[D.Check(Int64(v11)+0)];
    v13 := D.Words[D.Check(D.Frame^+12)];
    v14 := D.Words[D.Check(Int64(v13)+1)];
    D.ResultWord(v10);
    D.ResultWord(v12);
    D.ResultWord(v14);
    D.Graphics(4);
    v15 := D.Argument();
    v16 := Ord(v15=0);
    if v16=0 then begin D.Step(193); goto B193 end else begin D.Step(192); goto B192 end;
  B192:
    D.ReturnFrame();
    Exit;
  B193:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := D.Words[D.Check(D.Frame^+11)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    v9 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    PC := 204;
    D.Enter(4,v9);
    Exit;
  B204:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B205, B259, B271, B279, B287, B292, B293, B301;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32: LongInt;
  begin
    case PC of
      205: goto B205;
      259: goto B259;
      271: goto B271;
      279: goto B279;
      287: goto B287;
      292: goto B292;
      293: goto B293;
      301: goto B301;
    else D.Trap('invalid continuation') end;
  B205:
    D.SaveValues();
    D.Reserve(3);
    v1 := D.Words[D.Global(2)];
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Check(D.Frame^+7);
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    Inc(D.Words[D.Check(v2)],v4);
    v5 := D.Check(D.Frame^+6);
    v6 := D.Words[D.Check(D.Frame^+11)];
    v7 := D.Words[D.Check(Int64(v6)+5)];
    Inc(D.Words[D.Check(v5)],v7);
    v8 := D.Words[D.Check(D.Frame^+11)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v8)+6)] := v9;
    v10 := D.Words[D.Check(D.Frame^+11)];
    v11 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v10)+7)] := v11;
    v12 := D.Check(D.Frame^+5);
    v13 := D.Words[D.Check(D.Frame^+11)];
    v14 := D.Words[D.Check(Int64(v13)+4)];
    Inc(D.Words[D.Check(v12)],v14);
    v15 := D.Check(D.Frame^+4);
    v16 := D.Words[D.Check(D.Frame^+11)];
    v17 := D.Words[D.Check(Int64(v16)+5)];
    Inc(D.Words[D.Check(v15)],v17);
    v18 := D.Words[D.Global(3)];
    v19 := D.Words[D.Check(Int64(v18)+1)];
    D.Words[D.Check(D.Frame^+10)] := v19;
    v20 := D.Words[D.Global(3)];
    v21 := D.Words[D.Check(Int64(v20)+0)];
    D.Words[D.Check(D.Frame^+9)] := v21;
    v22 := D.Words[D.Check(D.Frame^+10)];
    v23 := LongInt(Int64(v22) - (1));
    v24 := D.Words[D.Check(D.Frame^+6)];
    v25 := LongInt(Int64(v23) - (v24));
    D.Words[D.Check(D.Frame^+6)] := v25;
    v26 := D.Words[D.Check(D.Frame^+10)];
    v27 := LongInt(Int64(v26) - (1));
    v28 := D.Words[D.Check(D.Frame^+4)];
    v29 := LongInt(Int64(v27) - (v28));
    D.Words[D.Check(D.Frame^+4)] := v29;
    v30 := D.Words[D.Check(D.Frame^+5)];
    v31 := D.Words[D.Check(D.Frame^+7)];
    v32 := Ord(v30 < v31);
    if v32=0 then begin D.Step(271); goto B271 end else begin D.Step(259); goto B259 end;
  B259:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+4)] := v5;
    v6 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+6)] := v6;
    begin D.Step(271); goto B271 end;
  B271:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.Graphics(0);
    v5 := D.Argument();
    if v5=0 then begin D.Step(293); goto B293 end else begin D.Step(279); goto B279 end;
  B279:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.Graphics(0);
    v5 := D.Argument();
    if v5=0 then begin D.Step(293); goto B293 end else begin D.Step(287); goto B287 end;
  B287:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 292;
    D.Enter(4,D.Frame^);
    Exit;
  B292:
    D.ReturnFrame();
    Exit;
  B293:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 301;
    D.Enter(5,D.Frame^);
    Exit;
  B301:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B304, B344, B352, B359, B366, B374, B380, B382, B383, B396, B410;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23: LongInt;
  begin
    case PC of
      304: goto B304;
      344: goto B344;
      352: goto B352;
      359: goto B359;
      366: goto B366;
      374: goto B374;
      380: goto B380;
      382: goto B382;
      383: goto B383;
      396: goto B396;
      410: goto B410;
    else D.Trap('invalid continuation') end;
  B304:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(3);
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Global(2)];
    D.Words[D.Check(D.Frame^+8)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := LongInt(Int64(v6) + (v7));
    D.Words[D.Check(Int64(v5)+6)] := v8;
    v9 := D.Words[D.Check(D.Frame^+8)];
    v10 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v9)+7)] := v10;
    v11 := D.Check(D.Frame^+6);
    v12 := D.Words[D.Check(D.Frame^+8)];
    v13 := D.Words[D.Check(Int64(v12)+4)];
    Inc(D.Words[D.Check(v11)],v13);
    v14 := D.Check(D.Frame^+5);
    v15 := D.Words[D.Check(D.Frame^+8)];
    v16 := D.Words[D.Check(Int64(v15)+5)];
    Inc(D.Words[D.Check(v14)],v16);
    v17 := D.Words[D.Global(3)];
    v18 := D.Words[D.Check(Int64(v17)+1)];
    v19 := LongInt(Int64(v18) - (1));
    v20 := D.Words[D.Check(D.Frame^+5)];
    v21 := LongInt(Int64(v19) - (v20));
    D.Words[D.Check(D.Frame^+5)] := v21;
    v22 := D.Words[D.Check(D.Frame^+4)];
    v23 := Ord(v22 < 1);
    if v23=0 then begin D.Step(352); goto B352 end else begin D.Step(344); goto B344 end;
  B344:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(0);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(1);
    D.Graphics(1);
    D.ReturnFrame();
    Exit;
  B352:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := Ord(v3 < 0);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(380); goto B380 end end else begin D.Step(359); goto B359 end;
  B359:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := Ord(v3 < 0);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(380); goto B380 end end else begin D.Step(366); goto B366 end;
  B366:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := D.Words[D.Global(3)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := Ord(v3 >= v5);
    if v6<>0 then begin D.ResultWord(1); begin D.Step(380); goto B380 end end else begin D.Step(374); goto B374 end;
  B374:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := D.Words[D.Global(3)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := Ord(v3 >= v5);
    D.ResultWord(v6);
    begin D.Step(380); goto B380 end;
  B380:
    v1 := D.Argument();
    if v1=0 then begin D.Step(383); goto B383 end else begin D.Step(382); goto B382 end;
  B382:
    D.ReturnFrame();
    Exit;
  B383:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v3)+1)] := 0;
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := SarLongInt(v5,1 and 31);
    D.Words[D.Check(Int64(v4)+2)] := v6;
    begin D.Step(396); goto B396 end;
  B396:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(0);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.Graphics(6);
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := Ord(v6 > v8);
    if v9=0 then begin D.Step(396); goto B396 end else begin D.Step(410); goto B410 end;
  B410:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B411, B464, B472, B481, B488, B490, B491, B519, B529, B633, B645;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40, v41, v42, v43, v44, v45, v46, v47, v48, v49, v50, v51, v52, v53, v54, v55, v56, v57, v58, v59, v60, v61, v62, v63: LongInt;
  begin
    case PC of
      411: goto B411;
      464: goto B464;
      472: goto B472;
      481: goto B481;
      488: goto B488;
      490: goto B490;
      491: goto B491;
      519: goto B519;
      529: goto B529;
      633: goto B633;
      645: goto B645;
    else D.Trap('invalid continuation') end;
  B411:
    D.SaveValues();
    D.Reserve(1);
    v1 := D.Reserve(19);
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Global(2)];
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v4)+7)] := v5;
    v6 := D.Check(D.Frame^-2);
    v7 := D.Words[D.Check(D.Frame^+10)];
    v8 := D.Words[D.Check(Int64(v7)+4)];
    Inc(D.Words[D.Check(v6)],v8);
    v9 := D.Check(D.Frame^-1);
    v10 := D.Words[D.Check(D.Frame^+10)];
    v11 := D.Words[D.Check(Int64(v10)+5)];
    Inc(D.Words[D.Check(v9)],v11);
    v12 := D.Check(D.Frame^+8);
    v13 := D.Words[D.Check(D.Frame^+10)];
    v14 := D.Words[D.Check(Int64(v13)+4)];
    Inc(D.Words[D.Check(v12)],v14);
    v15 := D.Check(D.Frame^+7);
    v16 := D.Words[D.Check(D.Frame^+10)];
    v17 := D.Words[D.Check(Int64(v16)+5)];
    Inc(D.Words[D.Check(v15)],v17);
    v18 := D.Check(D.Frame^+6);
    v19 := D.Words[D.Check(D.Frame^+10)];
    v20 := D.Words[D.Check(Int64(v19)+4)];
    Inc(D.Words[D.Check(v18)],v20);
    v21 := D.Check(D.Frame^+5);
    v22 := D.Words[D.Check(D.Frame^+10)];
    v23 := D.Words[D.Check(Int64(v22)+5)];
    Inc(D.Words[D.Check(v21)],v23);
    v24 := D.Words[D.Check(D.Frame^-2)];
    v25 := D.Words[D.Check(D.Frame^+4)];
    v26 := LongInt(Int64(v24) + (v25));
    v27 := Ord(v26 < 0);
    if v27<>0 then begin D.ResultWord(1); begin D.Step(488); goto B488 end end else begin D.Step(464); goto B464 end;
  B464:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := Ord(v3 < 0);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(488); goto B488 end end else begin D.Step(472); goto B472 end;
  B472:
    v1 := D.Words[D.Check(D.Frame^-2)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := D.Words[D.Global(3)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := Ord(v3 >= v5);
    if v6<>0 then begin D.ResultWord(1); begin D.Step(488); goto B488 end end else begin D.Step(481); goto B481 end;
  B481:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := D.Words[D.Global(3)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := Ord(v3 >= v5);
    D.ResultWord(v6);
    begin D.Step(488); goto B488 end;
  B488:
    v1 := D.Argument();
    if v1=0 then begin D.Step(491); goto B491 end else begin D.Step(490); goto B490 end;
  B490:
    D.ReturnFrame();
    Exit;
  B491:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := D.Words[D.Check(D.Frame^-1)];
    v5 := LongInt(Int64(v3) - (v4));
    D.Words[D.Check(D.Frame^-1)] := v5;
    v6 := D.Words[D.Global(3)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := LongInt(Int64(v7) - (1));
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := LongInt(Int64(v8) - (v9));
    D.Words[D.Check(D.Frame^+7)] := v10;
    v11 := D.Words[D.Global(3)];
    v12 := D.Words[D.Check(Int64(v11)+1)];
    v13 := LongInt(Int64(v12) - (1));
    v14 := D.Words[D.Check(D.Frame^+5)];
    v15 := LongInt(Int64(v13) - (v14));
    D.Words[D.Check(D.Frame^+5)] := v15;
    v16 := D.Words[D.Check(D.Frame^+4)];
    v17 := Ord(v16 < 1);
    if v17=0 then begin D.Step(529); goto B529 end else begin D.Step(519); goto B519 end;
  B519:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^-2)];
    v3 := D.Words[D.Check(D.Frame^-1)];
    D.ResultWord(0);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(1);
    D.Graphics(1);
    D.ReturnFrame();
    Exit;
  B529:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^-2)];
    v4 := LongInt(Int64(v2) - (v3));
    D.Words[D.Check(Int64(v1)+2)] := v4;
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^-2)];
    v8 := LongInt(Int64(v6) - (v7));
    D.Words[D.Check(Int64(v5)+4)] := v8;
    v9 := D.Words[D.Check(D.Frame^+10)];
    v10 := D.Words[D.Check(D.Frame^-2)];
    D.Words[D.Check(Int64(v9)+0)] := v10;
    v11 := D.Words[D.Check(D.Frame^+10)];
    v12 := D.Words[D.Check(D.Frame^+7)];
    v13 := D.Words[D.Check(D.Frame^-1)];
    v14 := LongInt(Int64(v12) - (v13));
    D.Words[D.Check(Int64(v11)+3)] := v14;
    v15 := D.Words[D.Check(D.Frame^+10)];
    v16 := D.Words[D.Check(D.Frame^+5)];
    v17 := D.Words[D.Check(D.Frame^-1)];
    v18 := LongInt(Int64(v16) - (v17));
    D.Words[D.Check(Int64(v15)+5)] := v18;
    v19 := D.Words[D.Check(D.Frame^+10)];
    v20 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(Int64(v19)+1)] := v20;
    v21 := D.Words[D.Check(D.Frame^+10)];
    v22 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v21)+7)] := v22;
    v23 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v23)+8)] := 0;
    v24 := D.Words[D.Check(D.Frame^+10)];
    v25 := D.Words[D.Check(D.Frame^+4)];
    v26 := SarLongInt(v25,1 and 31);
    D.Words[D.Check(Int64(v24)+9)] := v26;
    v27 := D.Words[D.Check(D.Frame^+10)];
    v28 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v27)+6)] := v28;
    v29 := D.Words[D.Check(D.Frame^+10)];
    v30 := D.Words[D.Check(Int64(v29)+7)];
    v31 := D.Words[D.Check(D.Frame^+10)];
    v32 := D.Words[D.Check(Int64(v31)+3)];
    v33 := LongInt(Int64(v30) * (v32));
    D.Words[D.Check(Int64(v29)+10)] := v33;
    v34 := D.Words[D.Check(D.Frame^+10)];
    v35 := D.Words[D.Check(Int64(v34)+7)];
    v36 := D.Words[D.Check(D.Frame^+10)];
    v37 := D.Words[D.Check(Int64(v36)+2)];
    v38 := LongInt(Int64(v35) * (v37));
    D.Words[D.Check(Int64(v34)+11)] := v38;
    v39 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v39)+14)] := 0;
    v40 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v40)+15)] := 0;
    v41 := D.Words[D.Check(D.Frame^+10)];
    v42 := D.Words[D.Check(Int64(v41)+7)];
    v43 := D.Words[D.Check(D.Frame^+10)];
    v44 := D.Words[D.Check(Int64(v43)+5)];
    v45 := LongInt(Int64(v42) * (v44));
    D.Words[D.Check(Int64(v41)+12)] := v45;
    v46 := D.Words[D.Check(D.Frame^+10)];
    v47 := D.Words[D.Check(Int64(v46)+7)];
    v48 := D.Words[D.Check(D.Frame^+10)];
    v49 := D.Words[D.Check(Int64(v48)+4)];
    v50 := LongInt(Int64(v47) * (v49));
    D.Words[D.Check(Int64(v46)+13)] := v50;
    v51 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v51)+16)] := 0;
    v52 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v52)+17)] := 0;
    v53 := D.Words[D.Check(D.Frame^+10)];
    v54 := D.Words[D.Check(Int64(v53)+5)];
    v55 := D.Words[D.Check(D.Frame^+10)];
    v56 := D.Words[D.Check(Int64(v55)+2)];
    v57 := LongInt(Int64(v54) * (v56));
    v58 := D.Words[D.Check(D.Frame^+10)];
    v59 := D.Words[D.Check(Int64(v58)+4)];
    v60 := D.Words[D.Check(D.Frame^+10)];
    v61 := D.Words[D.Check(Int64(v60)+3)];
    v62 := LongInt(Int64(v59) * (v61));
    v63 := Ord(v57 >= v62);
    D.Words[D.Check(Int64(v53)+18)] := v63;
    begin D.Step(633); goto B633 end;
  B633:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(0);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.Graphics(7);
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := Ord(v4 > v6);
    if v7=0 then begin D.Step(633); goto B633 end else begin D.Step(645); goto B645 end;
  B645:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B646, B656, B719, B725;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33: LongInt;
  begin
    case PC of
      646: goto B646;
      656: goto B656;
      719: goto B719;
      725: goto B725;
    else D.Trap('invalid continuation') end;
  B646:
    D.Reserve(8);
    v1 := D.Reserve(16);
    D.Words[D.Check(D.Frame^+9)] := v1;
    D.Words[D.Check(D.Frame^+8)] := 0;
    D.Words[D.Check(D.Frame^+10)] := 15;
    begin D.Step(656); goto B656 end;
  B656:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*3);
    D.Words[D.Check(D.Frame^+11)] := v3;
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := v4 and (15);
    D.Words[D.Check(D.Frame^+5)] := v5;
    v6 := D.Words[D.Check(D.Frame^+11)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := v7 and (15);
    D.Words[D.Check(D.Frame^+6)] := v8;
    v9 := D.Words[D.Check(D.Frame^+11)];
    v10 := D.Words[D.Check(Int64(v9)+2)];
    v11 := v10 and (15);
    D.Words[D.Check(D.Frame^+7)] := v11;
    v12 := D.Words[D.Global(7)];
    v13 := D.Words[D.Check(D.Frame^+5)];
    if (v13<0) or (v13>15) then D.Trap('range');
    v14 := D.Words[D.Check(Int64(v12)+(v13))];
    D.Words[D.Check(D.Frame^+5)] := v14;
    v15 := D.Words[D.Global(7)];
    v16 := D.Words[D.Check(D.Frame^+6)];
    if (v16<0) or (v16>15) then D.Trap('range');
    v17 := D.Words[D.Check(Int64(v15)+(v16))];
    D.Words[D.Check(D.Frame^+6)] := v17;
    v18 := D.Words[D.Global(7)];
    v19 := D.Words[D.Check(D.Frame^+7)];
    if (v19<0) or (v19>15) then D.Trap('range');
    v20 := D.Words[D.Check(Int64(v18)+(v19))];
    D.Words[D.Check(D.Frame^+7)] := v20;
    v21 := D.Words[D.Check(D.Frame^+9)];
    v22 := D.Words[D.Check(D.Frame^+8)];
    if (v22<0) or (v22>15) then D.Trap('range');
    v23 := D.Words[D.Check(D.Frame^+5)];
    v24 := D.Words[D.Check(D.Frame^+6)];
    v25 := LongInt(Cardinal(v24) shl (4 and 31));
    v26 := LongInt(Int64(v23) + (v25));
    v27 := D.Words[D.Check(D.Frame^+7)];
    v28 := LongInt(Cardinal(v27) shl (8 and 31));
    v29 := LongInt(Int64(v26) + (v28));
    D.Words[D.Check(Int64(v21)+(v22))] := v29;
    v30 := D.Words[D.Check(D.Frame^+8)];
    v31 := LongInt(Int64(v30) + (1));
    D.Words[D.Check(D.Frame^+8)] := v31;
    v32 := D.Words[D.Check(D.Frame^+10)];
    v33 := Ord(v31 > v32);
    if v33=0 then begin D.Step(656); goto B656 end else begin D.Step(719); goto B719 end;
  B719:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := v2 and (1);
    if v3=0 then begin D.Step(719); goto B719 end else begin D.Step(725); goto B725 end;
  B725:
    v1 := D.Words[D.Global(8)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ForwardWords(v1,v2,16);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B731;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      731: goto B731;
    else D.Trap('invalid continuation') end;
  B731:
    D.SaveValues();
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*3);
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v5)+1)] := v6;
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v7)+2)] := v8;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B749, B755, B756, B757, B761, B778;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      749: goto B749;
      755: goto B755;
      756: goto B756;
      757: goto B757;
      761: goto B761;
      778: goto B778;
    else D.Trap('invalid continuation') end;
  B749:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=0 then begin D.Step(757); goto B757 end else begin D.Step(755); goto B755 end;
  B755:
    PC := 756;
    D.Enter(8,D.Frame^);
    Exit;
  B756:
    D.ReturnFrame();
    Exit;
  B757:
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+6)] := 15;
    begin D.Step(761); goto B761 end;
  B761:
    v1 := D.Words[D.Global(8)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>15) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v2))] := 4095;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(761); goto B761 end else begin D.Step(778); goto B778 end;
  B778:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B779;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      779: goto B779;
    else D.Trap('invalid continuation') end;
  B779:
    v1 := D.Words[D.Global(7)];
    D.Words[D.Check(Int64(v1)+0)] := 15;
    v2 := D.Words[D.Global(7)];
    D.Words[D.Check(Int64(v2)+1)] := 7;
    v3 := D.Words[D.Global(7)];
    D.Words[D.Check(Int64(v3)+2)] := 11;
    v4 := D.Words[D.Global(7)];
    D.Words[D.Check(Int64(v4)+3)] := 3;
    v5 := D.Words[D.Global(7)];
    D.Words[D.Check(Int64(v5)+4)] := 13;
    v6 := D.Words[D.Global(7)];
    D.Words[D.Check(Int64(v6)+5)] := 5;
    v7 := D.Words[D.Global(7)];
    D.Words[D.Check(Int64(v7)+6)] := 9;
    v8 := D.Words[D.Global(7)];
    D.Words[D.Check(Int64(v8)+7)] := 1;
    v9 := D.Words[D.Global(7)];
    D.Words[D.Check(Int64(v9)+8)] := 14;
    v10 := D.Words[D.Global(7)];
    D.Words[D.Check(Int64(v10)+9)] := 6;
    v11 := D.Words[D.Global(7)];
    D.Words[D.Check(Int64(v11)+10)] := 10;
    v12 := D.Words[D.Global(7)];
    D.Words[D.Check(Int64(v12)+11)] := 2;
    v13 := D.Words[D.Global(7)];
    D.Words[D.Check(Int64(v13)+12)] := 12;
    v14 := D.Words[D.Global(7)];
    D.Words[D.Check(Int64(v14)+13)] := 4;
    v15 := D.Words[D.Global(7)];
    D.Words[D.Check(Int64(v15)+14)] := 8;
    v16 := D.Words[D.Global(7)];
    D.Words[D.Check(Int64(v16)+15)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B828, B843, B870;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      828: goto B828;
      843: goto B843;
      870: goto B870;
    else D.Trap('invalid continuation') end;
  B828:
    D.Reserve(1);
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(480);
    D.ResultWord(360);
    D.ResultWord(2064384);
    PC := 843;
    D.Enter(2,D.Frame^);
    Exit;
  B843:
    v1 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v1)+2)] := 16;
    v2 := D.Words[D.Global(3)];
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+4)] := v3;
    D.Words[D.Global(5)] := 2031616;
    D.Words[D.Global(9)] := 2031648;
    D.Words[D.Global(8)] := 2031632;
    PC := 870;
    D.Enter(11,D.Frame^);
    Exit;
  B870:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B871;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      871: goto B871;
    else D.Trap('invalid continuation') end;
  B871:
    D.Reserve(1);
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    D.Words[D.Check(Int64(v2)+0)] := 0;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) + (1));
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ForwardWords(v4,v5,32767);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B888, B929, B941, B946, B947, B950;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      888: goto B888;
      929: goto B929;
      941: goto B941;
      946: goto B946;
      947: goto B947;
      950: goto B950;
    else D.Trap('invalid continuation') end;
  B888:
    D.Reserve(1);
    v1 := D.Words[D.Global(2)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v2)+0)] := 1;
    v3 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v3)+1)] := 1;
    v4 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v4)+3)] := 0;
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v5)+2)] := 0;
    v6 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v6)+4)] := 0;
    v7 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v7)+5)] := 0;
    v8 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v8)+6)] := 0;
    v9 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v9)+7)] := 0;
    v10 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v10)+8)] := 1;
    v11 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v11)+9)] := 1;
    v12 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v12)+10)] := 1;
    v13 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v13)+11)] := 1;
    PC := 929;
    D.Enter(13,D.Frame^);
    Exit;
  B929:
    v1 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v1)+0)] := 267911168;
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(2);
    PC := 941;
    D.Enter(9,D.Frame^);
    Exit;
  B941:
    D.ResultWord(1);
    D.ResultWord(4);
    D.ResultWord(4);
    D.ResultWord(4);
    PC := 946;
    D.Enter(9,D.Frame^);
    Exit;
  B946:
    PC := 947;
    D.Enter(8,D.Frame^);
    Exit;
  B947:
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 950;
    D.Enter(1,D.Frame^);
    Exit;
  B950:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B951, B973, B976, B981, B988, B990, B993, B1004, B1005, B1007, B1012, B1017, B1019, B1024, B1027, B1033, B1048, B1050, B1064, B1066, B1071, B1074, B1085, B1087, B1092, B1095, B1111, B1113, B1118, B1121, B1162, B1166, B1171, B1176, B1178, B1181, B1182, B1185, B1188;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22: LongInt;
  begin
    case PC of
      951: goto B951;
      973: goto B973;
      976: goto B976;
      981: goto B981;
      988: goto B988;
      990: goto B990;
      993: goto B993;
      1004: goto B1004;
      1005: goto B1005;
      1007: goto B1007;
      1012: goto B1012;
      1017: goto B1017;
      1019: goto B1019;
      1024: goto B1024;
      1027: goto B1027;
      1033: goto B1033;
      1048: goto B1048;
      1050: goto B1050;
      1064: goto B1064;
      1066: goto B1066;
      1071: goto B1071;
      1074: goto B1074;
      1085: goto B1085;
      1087: goto B1087;
      1092: goto B1092;
      1095: goto B1095;
      1111: goto B1111;
      1113: goto B1113;
      1118: goto B1118;
      1121: goto B1121;
      1162: goto B1162;
      1166: goto B1166;
      1171: goto B1171;
      1176: goto B1176;
      1178: goto B1178;
      1181: goto B1181;
      1182: goto B1182;
      1185: goto B1185;
      1188: goto B1188;
    else D.Trap('invalid continuation') end;
  B951:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Pool()+2;
    D.Words[D.Check(D.Frame^+11)] := v4;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+8)] := v5;
    v6 := D.Words[D.Global(2)];
    D.Words[D.Check(D.Frame^+10)] := v6;
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := Ord((v7>=0) and (v7<=24));
    D.ResultWord(v7);
    if v8=0 then begin D.Step(1181); goto B1181 end else begin D.Step(973); goto B973 end;
  B973:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B976:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 < 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(988); goto B988 end end else begin D.Step(981); goto B981 end;
  B981:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (0<0) or (0>v2) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(0))];
    v4 := Ord(v3 <= 0);
    D.ResultWord(v4);
    begin D.Step(988); goto B988 end;
  B988:
    v1 := D.Argument();
    if v1=0 then begin D.Step(993); goto B993 end else begin D.Step(990); goto B990 end;
  B990:
    D.ResultWord(132);
    D.ReturnFrame();
    Exit;
  B993:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (0<0) or (0>v2) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(0))];
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1004:
    PC := 1005;
    D.Enter(14,D.Frame^);
    Exit;
  B1005:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1007:
    v1 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v1)+2)] := 0;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1012:
    v1 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v1)+2)] := 1;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1017:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1019:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 < 1);
    if v2=0 then begin D.Step(1027); goto B1027 end else begin D.Step(1024); goto B1024 end;
  B1024:
    D.ResultWord(132);
    D.ReturnFrame();
    Exit;
  B1027:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(1050); goto B1050 end else begin D.Step(1033); goto B1033 end;
  B1033:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Global(2)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    if (0<0) or (0>v6) then D.Trap('range');
    v7 := D.Words[D.Check(Int64(v5)+(0))];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    if (1<0) or (1>v9) then D.Trap('range');
    v10 := D.Words[D.Check(Int64(v8)+(1))];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v7);
    D.ResultWord(v10);
    PC := 1048;
    D.Enter(3,D.Frame^);
    Exit;
  B1048:
    begin D.Step(1064); goto B1064 end;
  B1050:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (0<0) or (0>v3) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(0))];
    D.Words[D.Check(Int64(v1)+6)] := v4;
    v5 := D.Words[D.Global(2)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    if (1<0) or (1>v7) then D.Trap('range');
    v8 := D.Words[D.Check(Int64(v6)+(1))];
    D.Words[D.Check(Int64(v5)+7)] := v8;
    begin D.Step(1064); goto B1064 end;
  B1064:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1066:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 < 1);
    if v2=0 then begin D.Step(1074); goto B1074 end else begin D.Step(1071); goto B1071 end;
  B1071:
    D.ResultWord(132);
    D.ReturnFrame();
    Exit;
  B1074:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (0<0) or (0>v2) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(0))];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    if (1<0) or (1>v5) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v4)+(1))];
    D.ResultWord(v3);
    D.ResultWord(v6);
    PC := 1085;
    D.Enter(1,D.Frame^);
    Exit;
  B1085:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1087:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 < 2);
    if v2=0 then begin D.Step(1095); goto B1095 end else begin D.Step(1092); goto B1092 end;
  B1092:
    D.ResultWord(132);
    D.ReturnFrame();
    Exit;
  B1095:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (0<0) or (0>v2) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(0))];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    if (1<0) or (1>v5) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v4)+(1))];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    if (2<0) or (2>v8) then D.Trap('range');
    v9 := D.Words[D.Check(Int64(v7)+(2))];
    D.ResultWord(v3);
    D.ResultWord(v6);
    D.ResultWord(v9);
    PC := 1111;
    D.Enter(6,D.Frame^);
    Exit;
  B1111:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1113:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 < 6);
    if v2=0 then begin D.Step(1121); goto B1121 end else begin D.Step(1118); goto B1118 end;
  B1118:
    D.ResultWord(132);
    D.ReturnFrame();
    Exit;
  B1121:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (0<0) or (0>v3) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(0))];
    D.Words[D.Check(Int64(v1)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    if (1<0) or (1>v6) then D.Trap('range');
    v7 := D.Words[D.Check(Int64(v5)+(1))];
    D.Words[D.Check(Int64(v1)+1)] := v7;
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    if (2<0) or (2>v9) then D.Trap('range');
    v10 := D.Words[D.Check(Int64(v8)+(2))];
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Words[D.Check(D.Frame^+4)];
    if (3<0) or (3>v12) then D.Trap('range');
    v13 := D.Words[D.Check(Int64(v11)+(3))];
    v14 := D.Words[D.Check(D.Frame^+5)];
    v15 := D.Words[D.Check(D.Frame^+4)];
    if (4<0) or (4>v15) then D.Trap('range');
    v16 := D.Words[D.Check(Int64(v14)+(4))];
    v17 := D.Words[D.Check(D.Frame^+5)];
    v18 := D.Words[D.Check(D.Frame^+4)];
    if (5<0) or (5>v18) then D.Trap('range');
    v19 := D.Words[D.Check(Int64(v17)+(5))];
    v20 := D.Words[D.Check(D.Frame^+5)];
    v21 := D.Words[D.Check(D.Frame^+4)];
    if (6<0) or (6>v21) then D.Trap('range');
    v22 := D.Words[D.Check(Int64(v20)+(6))];
    D.ResultWord(v10);
    D.ResultWord(v13);
    D.ResultWord(v16);
    D.ResultWord(v19);
    D.ResultWord(v22);
    PC := 1162;
    D.Enter(7,D.Frame^);
    Exit;
  B1162:
    D.Release(2);
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1166:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 < 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1176); goto B1176 end end else begin D.Step(1171); goto B1171 end;
  B1171:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (0<0) or (0>v2) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(0))];
    D.ResultWord(v3);
    begin D.Step(1176); goto B1176 end;
  B1176:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1185); goto B1185 end else begin D.Step(1178); goto B1178 end;
  B1178:
    D.ResultWord(132);
    D.ReturnFrame();
    Exit;
  B1181:
    v1 := D.Argument();
    begin D.Step(1182); goto B1182 end;
  B1182:
    D.ResultWord(133);
    D.ReturnFrame();
    Exit;
  B1185:
    D.Trap('TRAP 70');
    Exit;
  B1188:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B1189, B1219, B1222, B1223, B1240, B1243, B1244, B1248;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      1189: goto B1189;
      1219: goto B1219;
      1222: goto B1222;
      1223: goto B1223;
      1240: goto B1240;
      1243: goto B1243;
      1244: goto B1244;
      1248: goto B1248;
    else D.Trap('invalid continuation') end;
  B1189:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+27;
    D.Words[D.Check(D.Frame^+9)] := v2;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v3 := -(1);
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v4 := -(1);
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v5)+2)] := 0;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := v7 and (255);
    v9 := Ord((v8>=0) and (v8<=7));
    D.ResultWord(v8);
    if v9=0 then begin D.Step(1243); goto B1243 end else begin D.Step(1219); goto B1219 end;
  B1219:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1222:
    D.ReturnFrame();
    Exit;
  B1223:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := LongInt(Int64(v4) - (1));
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v6);
    D.SaveValues();
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := SarLongInt(v8,8 and 31);
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(v11);
    PC := 1240;
    D.Enter(15,D.Frame^);
    Exit;
  B1240:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+2)] := v2;
    D.ReturnFrame();
    Exit;
  B1243:
    v1 := D.Argument();
    begin D.Step(1244); goto B1244 end;
  B1244:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := 133;
    begin D.Step(1248); goto B1248 end;
  B1248:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B1249, B1267;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1249: goto B1249;
      1267: goto B1267;
    else D.Trap('invalid continuation') end;
  B1249:
    v1 := D.ExternalWord(D.Target(8),2);
    v2 := D.ExternalWord(D.Target(8),3);
    if (0<0) or (0>v2) then D.Trap('range');
    v3 := LongInt(Int64(0) + (0));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(Int64(v4)+1)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 1267;
    D.Invoke(D.Target(2),34);
    Exit;
  B1267:
    v1 := D.Argument();
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B1269, B1274, B1295, B1301, B1303, B1315;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1269: goto B1269;
      1274: goto B1274;
      1295: goto B1295;
      1301: goto B1301;
      1303: goto B1303;
      1315: goto B1315;
    else D.Trap('invalid continuation') end;
  B1269:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    PC := 1274;
    D.Enter(14,D.Frame^);
    Exit;
  B1274:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Pool()+35;
    v5 := D.Token(0,16);
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(256);
    D.ResultWord(v5);
    PC := 1295;
    D.Invoke(D.Target(2),33);
    Exit;
  B1295:
    D.Release(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    if v1=0 then begin D.Step(1303); goto B1303 end else begin D.Step(1301); goto B1301 end;
  B1301:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=71 then D.Finished^ := True
    else if v1=77 then D.Trap('HALT '+IntToStr(D.Argument()))
    else D.Trap('TRAP '+IntToStr(v1));
    Exit;
  B1303:
    v1 := D.ExternalWord(D.Target(6),1);
    v2 := D.Check(Int64(v1)+22);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(1);
    PC := 1315;
    D.Invoke(D.Target(6),4);
    Exit;
  B1315:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B1316, B1321, B1328, B1342, B1344, B1348, B1365, B1368, B1371, B1376;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1316: goto B1316;
      1321: goto B1321;
      1328: goto B1328;
      1342: goto B1342;
      1344: goto B1344;
      1348: goto B1348;
      1365: goto B1365;
      1368: goto B1368;
      1371: goto B1371;
      1376: goto B1376;
    else D.Trap('invalid continuation') end;
  B1316:
    D.Words[D.Global(8)] := 2147483520;
    D.Words[D.Global(9)] := 2147483520;
    PC := 1321;
    D.Enter(12,D.Frame^);
    Exit;
  B1321:
    v1 := D.ExternalWord(D.Target(8),3);
    v2 := Ord(v1 < 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1342); goto B1342 end end else begin D.Step(1328); goto B1328 end;
  B1328:
    v1 := D.ExternalWord(D.Target(8),2);
    v2 := D.ExternalWord(D.Target(8),3);
    if (0<0) or (0>v2) then D.Trap('range');
    v3 := LongInt(Int64(0) + (0));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := Ord(v5 > 7);
    D.ResultWord(v6);
    begin D.Step(1342); goto B1342 end;
  B1342:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1348); goto B1348 end else begin D.Step(1344); goto B1344 end;
  B1344:
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B1348:
    v1 := D.ExternalWord(D.Target(8),2);
    v2 := D.ExternalWord(D.Target(8),3);
    if (0<0) or (0>v2) then D.Trap('range');
    v3 := LongInt(Int64(0) + (0));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(Int64(v4)+1)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 1365;
    D.Enter(18,D.Frame^);
    Exit;
  B1365:
    PC := 1368;
    D.Invoke(D.Target(6),8);
    Exit;
  B1368:
    PC := 1371;
    D.Invoke(D.Target(4),1);
    Exit;
  B1371:
    v1 := -(1);
    D.ResultWord(v1);
    PC := 1376;
    D.Invoke(D.Target(4),9);
    Exit;
  B1376:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    76..76: Routine1;
    117..132: Routine2;
    149..149: Routine4;
    159..204: Routine5;
    205..301: Routine3;
    304..410: Routine6;
    411..645: Routine7;
    646..725: Routine8;
    731..731: Routine9;
    749..778: Routine10;
    779..779: Routine11;
    828..870: Routine12;
    871..871: Routine13;
    888..950: Routine14;
    951..1188: Routine15;
    1189..1248: Routine16;
    1249..1267: Routine17;
    1269..1315: Routine18;
    1316..1376: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

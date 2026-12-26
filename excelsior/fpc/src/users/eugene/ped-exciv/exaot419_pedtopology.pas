unit ExAot419_pedTopology;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from ped-exciv/pedTopology.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init419(var Image: TCodeModule);
procedure Run419(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init419(var Image: TCodeModule);
  const DataBytes: array[0..99] of Byte = (
    112,101,100,84,111,112,111,108,111,103,121,0,79,12,0,0,88,0,0,0,101,0,0,0,146,0,0,0,232,0,0,0,
    110,0,0,0,224,3,0,0,189,5,0,0,214,7,0,0,246,8,0,0,224,9,0,0,34,3,0,0,239,10,0,0,
    49,1,0,0,107,3,0,0,163,1,0,0,143,2,0,0,202,3,0,0,166,9,0,0,30,10,0,0,43,10,0,0,
    56,10,0,0);

  begin with Image do begin
    Name := 'pedTopology'; Path := Name+'.pas';
    Pool := 3; Procs := 22; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 41; SetLength(Imports,8);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 408;
    Imports[1].Target := 55;
    Imports[2].Target := 417;
    Imports[3].Target := 402;
    Imports[4].Target := 0;
    Imports[5].Target := 407;
    Imports[6].Target := 414;
    Imports[7].Target := 399;
  end end;

procedure Run419(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B88, B93, B100;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      88: goto B88;
      93: goto B93;
      100: goto B100;
    else D.Trap('invalid continuation') end;
  B88:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 93;
    D.Invoke(D.Target(6),9);
    Exit;
  B93:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(Int64(v2)+20)];
    D.ResultWord(v3);
    PC := 100;
    D.Invoke(D.Target(5),3);
    Exit;
  B100:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B101, B106, B109;
  var v1, v2: LongInt;
  begin
    case PC of
      101: goto B101;
      106: goto B106;
      109: goto B109;
    else D.Trap('invalid continuation') end;
  B101:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 106;
    D.Invoke(D.Target(6),10);
    Exit;
  B106:
    PC := 109;
    D.Invoke(D.Target(5),4);
    Exit;
  B109:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B110, B134, B145;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      110: goto B110;
      134: goto B134;
      145: goto B145;
    else D.Trap('invalid continuation') end;
  B110:
    D.SaveValues();
    D.Reserve(1);
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Global(2)];
    v3 := LongInt(Int64(v1) - (v2));
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Words[D.Global(5)];
    v5 := D.Words[D.Global(3)];
    v6 := LongInt(Int64(v4) - (v5));
    D.Words[D.Check(D.Frame^+9)] := v6;
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Global(2)];
    v9 := LongInt(Int64(v7) - (v8));
    v10 := D.Words[D.Check(D.Frame^+9)];
    v11 := LongInt(Int64(v9) * (v10));
    v12 := D.Words[D.Check(D.Frame^+6)];
    v13 := D.Words[D.Global(3)];
    v14 := LongInt(Int64(v12) - (v13));
    v15 := D.Words[D.Check(D.Frame^+8)];
    v16 := LongInt(Int64(v14) * (v15));
    v17 := Ord(v11 = v16);
    if v17=0 then begin D.ResultWord(0); begin D.Step(145); goto B145 end end else begin D.Step(134); goto B134 end;
  B134:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(2)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := LongInt(Int64(v3) * (v4));
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Global(3)];
    v8 := LongInt(Int64(v6) - (v7));
    v9 := D.Words[D.Check(D.Frame^+8)];
    v10 := LongInt(Int64(v8) * (v9));
    v11 := Ord(v5 = v10);
    D.ResultWord(v11);
    begin D.Step(145); goto B145 end;
  B145:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B146, B162, B166, B172, B177, B179, B181, B215, B220, B222, B227, B230;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26: LongInt;
  begin
    case PC of
      146: goto B146;
      162: goto B162;
      166: goto B166;
      172: goto B172;
      177: goto B177;
      179: goto B179;
      181: goto B181;
      215: goto B215;
      220: goto B220;
      222: goto B222;
      227: goto B227;
      230: goto B230;
    else D.Trap('invalid continuation') end;
  B146:
    D.SaveValues();
    D.Reserve(4);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^-1)];
    v3 := LongInt(Int64(v1) - (v2));
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := LongInt(Int64(v4) - (v5));
    D.Words[D.Check(D.Frame^+10)] := v6;
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := Ord(v7=0);
    if v8=0 then begin D.Step(181); goto B181 end else begin D.Step(162); goto B162 end;
  B162:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(181); goto B181 end else begin D.Step(166); goto B166 end;
  B166:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^-1)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(179); goto B179 end else begin D.Step(172); goto B172 end;
  B172:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(179); goto B179 end else begin D.Step(177); goto B177 end;
  B177:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B179:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B181:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v1) * (v2));
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := LongInt(Int64(v4) * (v5));
    v7 := LongInt(Int64(v3) + (v6));
    D.Words[D.Check(D.Frame^+13)] := v7;
    v8 := D.Words[D.Check(D.Frame^-1)];
    v9 := D.Words[D.Check(D.Frame^+9)];
    v10 := LongInt(Int64(v8) * (v9));
    v11 := LongInt(Int64(v7) - (v10));
    v12 := D.Words[D.Check(D.Frame^+8)];
    v13 := D.Words[D.Check(D.Frame^+10)];
    v14 := LongInt(Int64(v12) * (v13));
    v15 := LongInt(Int64(v11) - (v14));
    D.Words[D.Check(D.Frame^+11)] := v15;
    v16 := D.Words[D.Check(D.Frame^+7)];
    v17 := D.Words[D.Check(D.Frame^+9)];
    v18 := LongInt(Int64(v16) * (v17));
    v19 := D.Words[D.Check(D.Frame^+6)];
    v20 := D.Words[D.Check(D.Frame^+10)];
    v21 := LongInt(Int64(v19) * (v20));
    v22 := LongInt(Int64(v18) + (v21));
    v23 := D.Words[D.Check(D.Frame^+13)];
    v24 := LongInt(Int64(v22) - (v23));
    D.Words[D.Check(D.Frame^+12)] := v24;
    v25 := D.Words[D.Check(D.Frame^+11)];
    v26 := Ord(v25 >= 0);
    if v26=0 then begin D.Step(222); goto B222 end else begin D.Step(215); goto B215 end;
  B215:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(222); goto B222 end else begin D.Step(220); goto B220 end;
  B220:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B222:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(230); goto B230 end else begin D.Step(227); goto B227 end;
  B227:
    v1 := -(1);
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B230:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B232, B248, B252, B254, B288, B293, B295, B300, B303;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26: LongInt;
  begin
    case PC of
      232: goto B232;
      248: goto B248;
      252: goto B252;
      254: goto B254;
      288: goto B288;
      293: goto B293;
      295: goto B295;
      300: goto B300;
      303: goto B303;
    else D.Trap('invalid continuation') end;
  B232:
    D.SaveValues();
    D.Reserve(4);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^-1)];
    v3 := LongInt(Int64(v1) - (v2));
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := LongInt(Int64(v4) - (v5));
    D.Words[D.Check(D.Frame^+10)] := v6;
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := Ord(v7=0);
    if v8=0 then begin D.Step(254); goto B254 end else begin D.Step(248); goto B248 end;
  B248:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(254); goto B254 end else begin D.Step(252); goto B252 end;
  B252:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B254:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v1) * (v2));
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := LongInt(Int64(v4) * (v5));
    v7 := LongInt(Int64(v3) + (v6));
    D.Words[D.Check(D.Frame^+13)] := v7;
    v8 := D.Words[D.Check(D.Frame^-1)];
    v9 := D.Words[D.Check(D.Frame^+9)];
    v10 := LongInt(Int64(v8) * (v9));
    v11 := LongInt(Int64(v7) - (v10));
    v12 := D.Words[D.Check(D.Frame^+8)];
    v13 := D.Words[D.Check(D.Frame^+10)];
    v14 := LongInt(Int64(v12) * (v13));
    v15 := LongInt(Int64(v11) - (v14));
    D.Words[D.Check(D.Frame^+11)] := v15;
    v16 := D.Words[D.Check(D.Frame^+7)];
    v17 := D.Words[D.Check(D.Frame^+9)];
    v18 := LongInt(Int64(v16) * (v17));
    v19 := D.Words[D.Check(D.Frame^+6)];
    v20 := D.Words[D.Check(D.Frame^+10)];
    v21 := LongInt(Int64(v19) * (v20));
    v22 := LongInt(Int64(v18) + (v21));
    v23 := D.Words[D.Check(D.Frame^+13)];
    v24 := LongInt(Int64(v22) - (v23));
    D.Words[D.Check(D.Frame^+12)] := v24;
    v25 := D.Words[D.Check(D.Frame^+11)];
    v26 := Ord(v25 > 0);
    if v26=0 then begin D.Step(295); goto B295 end else begin D.Step(288); goto B288 end;
  B288:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(295); goto B295 end else begin D.Step(293); goto B293 end;
  B293:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B295:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(303); goto B303 end else begin D.Step(300); goto B300 end;
  B300:
    v1 := -(1);
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B303:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B305, B323, B336, B345, B353, B366, B371, B383;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27: LongInt;
  begin
    case PC of
      305: goto B305;
      323: goto B323;
      336: goto B336;
      345: goto B345;
      353: goto B353;
      366: goto B366;
      371: goto B371;
      383: goto B383;
    else D.Trap('invalid continuation') end;
  B305:
    D.SaveValues();
    D.Reserve(3);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^-1)];
    v3 := LongInt(Int64(v1) - (v2));
    D.Words[D.Check(D.Frame^+11)] := v3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := LongInt(Int64(v4) - (v5));
    D.Words[D.Check(D.Frame^+10)] := v6;
    v7 := D.Words[D.Check(D.Frame^+11)];
    v8 := v6 or (v7);
    v9 := Ord(v8=0);
    if v9=0 then begin D.Step(336); goto B336 end else begin D.Step(323); goto B323 end;
  B323:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := LongInt(Int64(v3) * (v3));
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := LongInt(Int64(v5) - (v6));
    v8 := LongInt(Int64(v7) * (v7));
    v9 := LongInt(Int64(v4) + (v8));
    D.ResultWord(v9);
    D.ReturnFrame();
    Exit;
  B336:
    v1 := D.Words[D.Check(D.Frame^-1)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 345;
    D.Enter(3,D.Frame^);
    Exit;
  B345:
    D.Release(1);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(366); goto B366 end else begin D.Step(353); goto B353 end;
  B353:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := LongInt(Int64(v3) * (v3));
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := LongInt(Int64(v5) - (v6));
    v8 := LongInt(Int64(v7) * (v7));
    v9 := LongInt(Int64(v4) + (v8));
    D.ResultWord(v9);
    D.ReturnFrame();
    Exit;
  B366:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(383); goto B383 end else begin D.Step(371); goto B371 end;
  B371:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := LongInt(Int64(v3) * (v3));
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := LongInt(Int64(v5) - (v6));
    v8 := LongInt(Int64(v7) * (v7));
    v9 := LongInt(Int64(v4) + (v8));
    D.ResultWord(v9);
    D.ReturnFrame();
    Exit;
  B383:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := LongInt(Int64(v1) * (v2));
    v4 := -(v3);
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+11)];
    v7 := LongInt(Int64(v5) * (v6));
    v8 := LongInt(Int64(v4) - (v7));
    D.Words[D.Check(D.Frame^+12)] := v8;
    v9 := D.Words[D.Check(D.Frame^+10)];
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := LongInt(Int64(v9) * (v10));
    v12 := D.Words[D.Check(D.Frame^+11)];
    v13 := D.Words[D.Check(D.Frame^+4)];
    v14 := LongInt(Int64(v12) * (v13));
    v15 := LongInt(Int64(v11) + (v14));
    v16 := D.Words[D.Check(D.Frame^+12)];
    v17 := LongInt(Int64(v15) + (v16));
    v18 := RealBits(v17);
    v19 := RealBits(RealValue(v18) * RealValue(v18));
    v20 := D.Words[D.Check(D.Frame^+10)];
    v21 := LongInt(Int64(v20) * (v20));
    v22 := D.Words[D.Check(D.Frame^+11)];
    v23 := LongInt(Int64(v22) * (v22));
    v24 := LongInt(Int64(v21) + (v23));
    v25 := RealBits(v24);
    if RealValue(v25)=0 then D.Trap('real division by zero');
    v26 := RealBits(RealValue(v19) / RealValue(v25));
    v27 := Trunc(RealValue(v26));
    D.ResultWord(v27);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B419, B428, B435, B443, B447, B449, B451, B516, B553, B555, B569, B575, B589, B595, B612, B618, B635, B639, B641, B653;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36: LongInt;
  begin
    case PC of
      419: goto B419;
      428: goto B428;
      435: goto B435;
      443: goto B443;
      447: goto B447;
      449: goto B449;
      451: goto B451;
      516: goto B516;
      553: goto B553;
      555: goto B555;
      569: goto B569;
      575: goto B575;
      589: goto B589;
      595: goto B595;
      612: goto B612;
      618: goto B618;
      635: goto B635;
      639: goto B639;
      641: goto B641;
      653: goto B653;
    else D.Trap('invalid continuation') end;
  B419:
    D.Reserve(3);
    v1 := D.ExternalWord(D.Target(5),12);
    v2 := D.Words[D.Global(9)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(653); goto B653 end else begin D.Step(428); goto B428 end;
  B428:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := D.Words[D.Global(10)];
    v3 := v1 and (v2);
    if v3=0 then begin D.Step(653); goto B653 end else begin D.Step(435); goto B435 end;
  B435:
    v1 := D.ExternalWord(D.Target(5),12);
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord((Cardinal(1)<32) and Odd(Cardinal(v2) shr (1 and 31)));
    if v3<>0 then begin D.ResultWord(1); begin D.Step(447); goto B447 end end else begin D.Step(443); goto B443 end;
  B443:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord((Cardinal(1)<32) and Odd(Cardinal(v2) shr (1 and 31)));
    D.ResultWord(v3);
    begin D.Step(447); goto B447 end;
  B447:
    v1 := D.Argument();
    if v1=0 then begin D.Step(451); goto B451 end else begin D.Step(449); goto B449 end;
  B449:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B451:
    v1 := D.ExternalWord(D.Target(5),6);
    v2 := LongInt(Int64(8) + (v1));
    v3 := D.Words[D.Global(11)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := LongInt(Int64(v4) * (v4));
    D.Words[D.Check(D.Frame^+4)] := v5;
    v6 := D.ExternalWord(D.Target(5),3);
    v7 := D.ExternalWord(D.Target(5),2);
    v8 := LongInt(Int64(v6) - (v7));
    D.Words[D.Check(D.Frame^+5)] := v8;
    v9 := D.ExternalWord(D.Target(5),5);
    v10 := D.ExternalWord(D.Target(5),4);
    v11 := LongInt(Int64(v9) - (v10));
    D.Words[D.Check(D.Frame^+6)] := v11;
    v12 := D.Words[D.Global(12)];
    v13 := D.ExternalWord(D.Target(5),4);
    v14 := D.Words[D.Global(16)];
    v15 := LongInt(Int64(v13) - (v14));
    v16 := LongInt(Int64(v12) * (v15));
    v17 := D.Words[D.Global(13)];
    v18 := D.ExternalWord(D.Target(5),2);
    v19 := D.Words[D.Global(14)];
    v20 := LongInt(Int64(v18) - (v19));
    v21 := LongInt(Int64(v17) * (v20));
    v22 := LongInt(Int64(v16) - (v21));
    v23 := Ord(v22 >= 0);
    v24 := D.Words[D.Global(12)];
    v25 := D.ExternalWord(D.Target(5),5);
    v26 := D.Words[D.Global(16)];
    v27 := LongInt(Int64(v25) - (v26));
    v28 := LongInt(Int64(v24) * (v27));
    v29 := D.Words[D.Global(13)];
    v30 := D.ExternalWord(D.Target(5),3);
    v31 := D.Words[D.Global(14)];
    v32 := LongInt(Int64(v30) - (v31));
    v33 := LongInt(Int64(v29) * (v32));
    v34 := LongInt(Int64(v28) - (v33));
    v35 := Ord(v34 >= 0);
    v36 := Ord(v23 <> v35);
    if v36=0 then begin D.ResultWord(0); begin D.Step(553); goto B553 end end else begin D.Step(516); goto B516 end;
  B516:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(16)];
    v3 := D.ExternalWord(D.Target(5),4);
    v4 := LongInt(Int64(v2) - (v3));
    v5 := LongInt(Int64(v1) * (v4));
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Global(14)];
    v8 := D.ExternalWord(D.Target(5),2);
    v9 := LongInt(Int64(v7) - (v8));
    v10 := LongInt(Int64(v6) * (v9));
    v11 := LongInt(Int64(v5) - (v10));
    v12 := Ord(v11 >= 0);
    v13 := D.Words[D.Check(D.Frame^+5)];
    v14 := D.Words[D.Global(17)];
    v15 := D.ExternalWord(D.Target(5),4);
    v16 := LongInt(Int64(v14) - (v15));
    v17 := LongInt(Int64(v13) * (v16));
    v18 := D.Words[D.Check(D.Frame^+6)];
    v19 := D.Words[D.Global(15)];
    v20 := D.ExternalWord(D.Target(5),2);
    v21 := LongInt(Int64(v19) - (v20));
    v22 := LongInt(Int64(v18) * (v21));
    v23 := LongInt(Int64(v17) - (v22));
    v24 := Ord(v23 >= 0);
    v25 := Ord(v12 <> v24);
    D.ResultWord(v25);
    begin D.Step(553); goto B553 end;
  B553:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(639); goto B639 end end else begin D.Step(555); goto B555 end;
  B555:
    v1 := D.Words[D.Global(14)];
    D.Store(v1);
    v2 := D.Words[D.Global(16)];
    v3 := D.Words[D.Global(15)];
    v4 := D.Words[D.Global(17)];
    v5 := D.ExternalWord(D.Target(5),2);
    v6 := D.ExternalWord(D.Target(5),4);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 569;
    D.Enter(13,D.Frame^);
    Exit;
  B569:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Argument();
    v3 := Ord(v2 < v1);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(639); goto B639 end end else begin D.Step(575); goto B575 end;
  B575:
    v1 := D.Words[D.Global(14)];
    D.Store(v1);
    v2 := D.Words[D.Global(16)];
    v3 := D.Words[D.Global(15)];
    v4 := D.Words[D.Global(17)];
    v5 := D.ExternalWord(D.Target(5),3);
    v6 := D.ExternalWord(D.Target(5),5);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 589;
    D.Enter(13,D.Frame^);
    Exit;
  B589:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Argument();
    v3 := Ord(v2 < v1);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(639); goto B639 end end else begin D.Step(595); goto B595 end;
  B595:
    v1 := D.ExternalWord(D.Target(5),2);
    D.Store(v1);
    v2 := D.ExternalWord(D.Target(5),4);
    v3 := D.ExternalWord(D.Target(5),3);
    v4 := D.ExternalWord(D.Target(5),5);
    v5 := D.Words[D.Global(14)];
    v6 := D.Words[D.Global(16)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 612;
    D.Enter(13,D.Frame^);
    Exit;
  B612:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Argument();
    v3 := Ord(v2 < v1);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(639); goto B639 end end else begin D.Step(618); goto B618 end;
  B618:
    v1 := D.ExternalWord(D.Target(5),2);
    D.Store(v1);
    v2 := D.ExternalWord(D.Target(5),4);
    v3 := D.ExternalWord(D.Target(5),3);
    v4 := D.ExternalWord(D.Target(5),5);
    v5 := D.Words[D.Global(15)];
    v6 := D.Words[D.Global(17)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 635;
    D.Enter(13,D.Frame^);
    Exit;
  B635:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Argument();
    v3 := Ord(v2 < v1);
    D.ResultWord(v3);
    begin D.Step(639); goto B639 end;
  B639:
    v1 := D.Argument();
    if v1=0 then begin D.Step(653); goto B653 end else begin D.Step(641); goto B641 end;
  B641:
    D.Words[D.Global(8)] := 1;
    v1 := D.ExternalWord(D.Target(5),12);
    D.Words[D.Global(6)] := v1;
    v2 := D.ExternalWord(D.Target(5),11);
    D.Words[D.Global(7)] := v2;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B653:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B655, B673, B680, B686, B688, B690, B691, B696, B701, B707, B709, B711, B712, B715, B720, B721, B773, B778, B782, B786, B791, B792, B801;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24: LongInt;
  begin
    case PC of
      655: goto B655;
      673: goto B673;
      680: goto B680;
      686: goto B686;
      688: goto B688;
      690: goto B690;
      691: goto B691;
      696: goto B696;
      701: goto B701;
      707: goto B707;
      709: goto B709;
      711: goto B711;
      712: goto B712;
      715: goto B715;
      720: goto B720;
      721: goto B721;
      773: goto B773;
      778: goto B778;
      782: goto B782;
      786: goto B786;
      791: goto B791;
      792: goto B792;
      801: goto B801;
    else D.Trap('invalid continuation') end;
  B655:
    D.Reserve(9);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    D.Words[D.Check(D.Frame^+11)] := 2147483520;
    v3 := D.Reserve(3);
    D.Words[D.Check(D.Frame^+12)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    if v4=0 then begin D.Step(696); goto B696 end else begin D.Step(673); goto B673 end;
  B673:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    v3 := Ord(v2 <> 2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(688); goto B688 end end else begin D.Step(680); goto B680 end;
  B680:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(688); goto B688 end end else begin D.Step(686); goto B686 end;
  B686:
    v1 := D.Words[D.Global(20)];
    D.ResultWord(v1);
    begin D.Step(688); goto B688 end;
  B688:
    v1 := D.Argument();
    if v1=0 then begin D.Step(691); goto B691 end else begin D.Step(690); goto B690 end;
  B690:
    D.ReturnFrame();
    Exit;
  B691:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    begin D.Step(715); goto B715 end;
  B696:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    if v2<>0 then begin D.ResultWord(1); begin D.Step(709); goto B709 end end else begin D.Step(701); goto B701 end;
  B701:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(709); goto B709 end end else begin D.Step(707); goto B707 end;
  B707:
    v1 := D.Words[D.Global(20)];
    D.ResultWord(v1);
    begin D.Step(709); goto B709 end;
  B709:
    v1 := D.Argument();
    if v1=0 then begin D.Step(712); goto B712 end else begin D.Step(711); goto B711 end;
  B711:
    D.ReturnFrame();
    Exit;
  B712:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    begin D.Step(715); goto B715 end;
  B715:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(721); goto B721 end else begin D.Step(720); goto B720 end;
  B720:
    D.ReturnFrame();
    Exit;
  B721:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Global(2)];
    v3 := LongInt(Int64(v2) + (32768));
    v4 := D.Words[D.Global(3)];
    v5 := LongInt(Int64(v4) + (32768));
    v6 := LongInt(RolDWord(Cardinal(v5),16 and 31));
    v7 := LongInt(Int64(v3) + (v6));
    D.Words[D.Check(Int64(v1)+0)] := v7;
    v8 := D.Words[D.Check(D.Frame^+12)];
    v9 := D.Words[D.Global(4)];
    v10 := LongInt(Int64(v9) + (32768));
    v11 := D.Words[D.Global(5)];
    v12 := LongInt(Int64(v11) + (32768));
    v13 := LongInt(RolDWord(Cardinal(v12),16 and 31));
    v14 := LongInt(Int64(v10) + (v13));
    D.Words[D.Check(Int64(v8)+1)] := v14;
    v15 := D.Words[D.Check(D.Frame^+8)];
    v16 := LongInt(Int64(v15) + (3));
    D.Words[D.Check(D.Frame^+11)] := v16;
    v17 := D.Words[D.Check(D.Frame^+8)];
    v18 := LongInt(Int64(v17) + (3));
    D.Words[D.Check(D.Frame^+9)] := v18;
    v19 := D.Words[D.Check(D.Frame^+8)];
    v20 := LongInt(Int64(v19) + (3));
    v21 := D.Words[D.Check(D.Frame^+8)];
    v22 := D.Words[D.Check(Int64(v21)+2)];
    v23 := D.Check(Int64(v20)+Int64(v22)*3);
    D.Words[D.Check(D.Frame^+10)] := v23;
    v24 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.ExternalAddress(D.Target(5),12)] := v24;
    begin D.Step(773); goto B773 end;
  B773:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.BoxesIntersect();
    v3 := D.Argument();
    if v3=0 then begin D.Step(792); goto B792 end else begin D.Step(778); goto B778 end;
  B778:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 782;
    D.Invoke(D.Target(5),9);
    Exit;
  B782:
    v1 := D.Words[D.Global(18)];
    D.Store(v1);
    PC := 786;
    D.IndirectCall();
    Exit;
  B786:
    v1 := D.Argument();
    D.Words[D.Global(20)] := v1;
    if v1=0 then begin D.Step(792); goto B792 end else begin D.Step(791); goto B791 end;
  B791:
    D.ReturnFrame();
    Exit;
  B792:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (3));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(773); goto B773 end else begin D.Step(801); goto B801 end;
  B801:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B802, B811, B817, B822, B828, B845, B859, B860, B874;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      802: goto B802;
      811: goto B811;
      817: goto B817;
      822: goto B822;
      828: goto B828;
      845: goto B845;
      859: goto B859;
      860: goto B860;
      874: goto B874;
    else D.Trap('invalid continuation') end;
  B802:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(2)];
    v4 := D.Words[D.Global(4)];
    v5 := Ord(v3 > v4);
    if v5=0 then begin D.Step(817); goto B817 end else begin D.Step(811); goto B811 end;
  B811:
    v1 := D.Words[D.Global(2)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Global(4)];
    D.Words[D.Global(2)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Global(4)] := v3;
    begin D.Step(817); goto B817 end;
  B817:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Global(5)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(828); goto B828 end else begin D.Step(822); goto B822 end;
  B822:
    v1 := D.Words[D.Global(3)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Global(5)];
    D.Words[D.Global(3)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Global(5)] := v3;
    begin D.Step(828); goto B828 end;
  B828:
    D.Words[D.Global(20)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(18)] := v1;
    D.Words[D.Global(19)] := 65535;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := D.Words[D.Check(Int64(v3)+20)];
    if v4=0 then begin D.Step(860); goto B860 end else begin D.Step(845); goto B845 end;
  B845:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (3));
    v4 := D.Token(0,16);
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := D.Words[D.Check(Int64(v6)+20)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v7);
    PC := 859;
    D.Invoke(D.Target(1),5);
    Exit;
  B859:
    D.ReturnFrame();
    Exit;
  B860:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Token(0,16);
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := D.Words[D.Check(Int64(v6)+20)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v7);
    PC := 874;
    D.Invoke(D.Target(1),5);
    Exit;
  B874:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B875, B920, B924, B931, B937, B958;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19: LongInt;
  begin
    case PC of
      875: goto B875;
      920: goto B920;
      924: goto B924;
      931: goto B931;
      937: goto B937;
      958: goto B958;
    else D.Trap('invalid continuation') end;
  B875:
    D.SaveValues();
    D.Words[D.Global(8)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(9)] := v1;
    D.Words[D.Global(10)] := 0;
    v2 := D.Global(10);
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v3<0) or (v3>31) then D.Trap('range');
    v4 := D.Check(v2);
    if Cardinal(v3)>31 then D.Trap('set element');
    D.Words[v4] := D.Words[v4] or (1 shl v3);
    v5 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Global(11)] := v5;
    v6 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v6)],8);
    v7 := D.Words[D.Global(2)];
    D.Words[D.Global(14)] := v7;
    v8 := D.Words[D.Global(4)];
    D.Words[D.Global(15)] := v8;
    v9 := D.Words[D.Global(3)];
    D.Words[D.Global(16)] := v9;
    v10 := D.Words[D.Global(5)];
    D.Words[D.Global(17)] := v10;
    v11 := D.Words[D.Global(15)];
    v12 := D.Words[D.Global(14)];
    v13 := LongInt(Int64(v11) - (v12));
    D.Words[D.Global(12)] := v13;
    v14 := D.Words[D.Global(17)];
    v15 := D.Words[D.Global(16)];
    v16 := LongInt(Int64(v14) - (v15));
    D.Words[D.Global(13)] := v16;
    v17 := D.Words[D.Global(14)];
    v18 := D.Words[D.Global(15)];
    v19 := Ord(v17 > v18);
    if v19=0 then begin D.Step(924); goto B924 end else begin D.Step(920); goto B920 end;
  B920:
    v1 := D.Words[D.Global(15)];
    D.Words[D.Global(2)] := v1;
    v2 := D.Words[D.Global(14)];
    D.Words[D.Global(4)] := v2;
    begin D.Step(924); goto B924 end;
  B924:
    v1 := D.Words[D.Global(16)];
    v2 := D.Words[D.Global(17)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(937); goto B937 end else begin D.Step(931); goto B931 end;
  B931:
    v1 := D.Words[D.Global(17)];
    D.Words[D.Global(3)] := v1;
    v2 := D.Words[D.Global(16)];
    D.Words[D.Global(5)] := v2;
    begin D.Step(937); goto B937 end;
  B937:
    v1 := D.Global(2);
    v2 := D.Words[D.Check(D.Frame^+7)];
    Dec(D.Words[D.Check(v1)],v2);
    v3 := D.Global(3);
    v4 := D.Words[D.Check(D.Frame^+7)];
    Dec(D.Words[D.Check(v3)],v4);
    v5 := D.Global(4);
    v6 := D.Words[D.Check(D.Frame^+7)];
    Inc(D.Words[D.Check(v5)],v6);
    v7 := D.Global(5);
    v8 := D.Words[D.Check(D.Frame^+7)];
    Inc(D.Words[D.Check(v7)],v8);
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Token(0,15);
    D.ResultWord(v9);
    D.ResultWord(v10);
    PC := 958;
    D.Enter(11,D.Frame^);
    Exit;
  B958:
    v1 := D.Words[D.Global(14)];
    D.Words[D.Global(2)] := v1;
    v2 := D.Words[D.Global(15)];
    D.Words[D.Global(4)] := v2;
    v3 := D.Words[D.Global(16)];
    D.Words[D.Global(3)] := v3;
    v4 := D.Words[D.Global(17)];
    D.Words[D.Global(5)] := v4;
    v5 := D.Words[D.Global(8)];
    D.ResultWord(v5);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B970, B973, B991;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      970: goto B970;
      973: goto B973;
      991: goto B991;
    else D.Trap('invalid continuation') end;
  B970:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 973;
    D.Enter(2,D.Frame^);
    Exit;
  B973:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.ExternalAddress(D.Target(5),2)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.ExternalAddress(D.Target(5),4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.ExternalAddress(D.Target(5),3)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.ExternalAddress(D.Target(5),5)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v5);
    PC := 991;
    D.Enter(1,D.Frame^);
    Exit;
  B991:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B992, B1016, B1021, B1023, B1026, B1032, B1034, B1036, B1052, B1058, B1062, B1068, B1073, B1079, B1083, B1088, B1094, B1098, B1175, B1182, B1187, B1198, B1204, B1211, B1224, B1226, B1242, B1261, B1268, B1272, B1280, B1282, B1286, B1294, B1299, B1312, B1325, B1329, B1337, B1342, B1355, B1368, B1377, B1385, B1388, B1392, B1394, B1406, B1423, B1431, B1467;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35: LongInt;
  begin
    case PC of
      992: goto B992;
      1016: goto B1016;
      1021: goto B1021;
      1023: goto B1023;
      1026: goto B1026;
      1032: goto B1032;
      1034: goto B1034;
      1036: goto B1036;
      1052: goto B1052;
      1058: goto B1058;
      1062: goto B1062;
      1068: goto B1068;
      1073: goto B1073;
      1079: goto B1079;
      1083: goto B1083;
      1088: goto B1088;
      1094: goto B1094;
      1098: goto B1098;
      1175: goto B1175;
      1182: goto B1182;
      1187: goto B1187;
      1198: goto B1198;
      1204: goto B1204;
      1211: goto B1211;
      1224: goto B1224;
      1226: goto B1226;
      1242: goto B1242;
      1261: goto B1261;
      1268: goto B1268;
      1272: goto B1272;
      1280: goto B1280;
      1282: goto B1282;
      1286: goto B1286;
      1294: goto B1294;
      1299: goto B1299;
      1312: goto B1312;
      1325: goto B1325;
      1329: goto B1329;
      1337: goto B1337;
      1342: goto B1342;
      1355: goto B1355;
      1368: goto B1368;
      1377: goto B1377;
      1385: goto B1385;
      1388: goto B1388;
      1392: goto B1392;
      1394: goto B1394;
      1406: goto B1406;
      1423: goto B1423;
      1431: goto B1431;
      1467: goto B1467;
    else D.Trap('invalid continuation') end;
  B992:
    D.SaveValues();
    D.Reserve(13);
    D.Words[D.Check(D.Frame^+17)] := 2147483520;
    v1 := D.Reserve(3);
    D.Words[D.Check(D.Frame^+18)] := v1;
    D.Words[D.Check(D.Frame^+19)] := 2147483520;
    D.Words[D.Check(D.Frame^+20)] := 2147483520;
    D.Words[D.Check(D.Frame^+21)] := 2147483520;
    v2 := D.Words[D.Global(2)];
    v3 := D.Words[D.Global(4)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(1023); goto B1023 end else begin D.Step(1016); goto B1016 end;
  B1016:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Global(5)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(1023); goto B1023 end else begin D.Step(1021); goto B1021 end;
  B1021:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1023:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(1036); goto B1036 end else begin D.Step(1026); goto B1026 end;
  B1026:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1032;
    D.Enter(14,D.Frame^);
    Exit;
  B1032:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1036); goto B1036 end else begin D.Step(1034); goto B1034 end;
  B1034:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1036:
    D.Words[D.Check(D.Frame^+16)] := 0;
    v1 := D.Check(D.Frame^+16);
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>31) then D.Trap('range');
    v3 := D.Check(v1);
    if Cardinal(v2)>31 then D.Trap('set element');
    D.Words[v3] := D.Words[v3] or (1 shl v2);
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := D.Words[D.Check(Int64(v5)+20)];
    if v6=0 then begin D.Step(1058); goto B1058 end else begin D.Step(1052); goto B1052 end;
  B1052:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+17)] := v2;
    begin D.Step(1062); goto B1062 end;
  B1058:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+17)] := v2;
    begin D.Step(1062); goto B1062 end;
  B1062:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    if v2=0 then begin D.Step(1423); goto B1423 end else begin D.Step(1068); goto B1068 end;
  B1068:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(4)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(1079); goto B1079 end else begin D.Step(1073); goto B1073 end;
  B1073:
    v1 := D.Words[D.Global(2)];
    D.Words[D.Check(D.Frame^+14)] := v1;
    v2 := D.Words[D.Global(4)];
    D.Words[D.Check(D.Frame^+12)] := v2;
    begin D.Step(1083); goto B1083 end;
  B1079:
    v1 := D.Words[D.Global(2)];
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := D.Words[D.Global(4)];
    D.Words[D.Check(D.Frame^+14)] := v2;
    begin D.Step(1083); goto B1083 end;
  B1083:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Global(5)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(1094); goto B1094 end else begin D.Step(1088); goto B1088 end;
  B1088:
    v1 := D.Words[D.Global(3)];
    D.Words[D.Check(D.Frame^+15)] := v1;
    v2 := D.Words[D.Global(5)];
    D.Words[D.Check(D.Frame^+13)] := v2;
    begin D.Step(1098); goto B1098 end;
  B1094:
    v1 := D.Words[D.Global(3)];
    D.Words[D.Check(D.Frame^+13)] := v1;
    v2 := D.Words[D.Global(5)];
    D.Words[D.Check(D.Frame^+15)] := v2;
    begin D.Step(1098); goto B1098 end;
  B1098:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Words[D.Check(D.Frame^-1)];
    v4 := LongInt(Int64(v2) - (v3));
    v5 := LongInt(Int64(v4) + (32768));
    v6 := D.Words[D.Check(D.Frame^+13)];
    v7 := D.Words[D.Check(D.Frame^-1)];
    v8 := LongInt(Int64(v6) - (v7));
    v9 := LongInt(Int64(v8) + (32768));
    v10 := LongInt(RolDWord(Cardinal(v9),16 and 31));
    v11 := LongInt(Int64(v5) + (v10));
    D.Words[D.Check(Int64(v1)+0)] := v11;
    v12 := D.Words[D.Check(D.Frame^+18)];
    v13 := D.Words[D.Check(D.Frame^+14)];
    v14 := D.Words[D.Check(D.Frame^-1)];
    v15 := LongInt(Int64(v13) + (v14));
    v16 := LongInt(Int64(v15) + (32768));
    v17 := D.Words[D.Check(D.Frame^+15)];
    v18 := D.Words[D.Check(D.Frame^-1)];
    v19 := LongInt(Int64(v17) + (v18));
    v20 := LongInt(Int64(v19) + (32768));
    v21 := LongInt(RolDWord(Cardinal(v20),16 and 31));
    v22 := LongInt(Int64(v16) + (v21));
    D.Words[D.Check(Int64(v12)+1)] := v22;
    v23 := D.Words[D.Check(D.Frame^+17)];
    v24 := LongInt(Int64(v23) + (3));
    D.Words[D.Check(D.Frame^+21)] := v24;
    v25 := D.Words[D.Check(D.Frame^+17)];
    v26 := LongInt(Int64(v25) + (3));
    D.Words[D.Check(D.Frame^+19)] := v26;
    v27 := D.Words[D.Check(D.Frame^+17)];
    v28 := LongInt(Int64(v27) + (3));
    v29 := D.Words[D.Check(D.Frame^+17)];
    v30 := D.Words[D.Check(Int64(v29)+2)];
    v31 := D.Check(Int64(v28)+Int64(v30)*3);
    D.Words[D.Check(D.Frame^+20)] := v31;
    v32 := D.Words[D.Check(D.Frame^+5)];
    v33 := D.Words[D.Check(D.Frame^+6)];
    v34 := D.Words[D.Check(Int64(v33)+2)];
    v35 := D.Words[D.Check(Int64(v34)+20)];
    D.ResultWord(v32);
    D.ResultWord(v35);
    PC := 1175;
    D.Invoke(D.Target(5),1);
    Exit;
  B1175:
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := D.Words[D.Check(D.Frame^+18)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.BoxesIntersect();
    v3 := D.Argument();
    if v3=0 then begin D.Step(1406); goto B1406 end else begin D.Step(1182); goto B1182 end;
  B1182:
    v1 := D.Words[D.Check(D.Frame^+19)];
    D.ResultWord(v1);
    PC := 1187;
    D.Invoke(D.Target(5),9);
    Exit;
  B1187:
    D.Words[D.Check(D.Frame^+22)] := 0;
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := D.Words[D.Check(D.Frame^+16)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(1388); goto B1388 end else begin D.Step(1198); goto B1198 end;
  B1198:
    v1 := D.ExternalWord(D.Target(5),7);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1388); goto B1388 end else begin D.Step(1204); goto B1204 end;
  B1204:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.ExternalWord(D.Target(5),9);
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(1388); goto B1388 end else begin D.Step(1211); goto B1211 end;
  B1211:
    v1 := D.ExternalWord(D.Target(5),2);
    v2 := D.ExternalWord(D.Target(5),4);
    v3 := D.ExternalWord(D.Target(5),3);
    v4 := D.ExternalWord(D.Target(5),5);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1224;
    D.Enter(5,D.Frame^);
    Exit;
  B1224:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1388); goto B1388 end else begin D.Step(1226); goto B1226 end;
  B1226:
    v1 := D.ExternalWord(D.Target(5),2);
    D.Store(v1);
    v2 := D.ExternalWord(D.Target(5),4);
    v3 := D.ExternalWord(D.Target(5),3);
    v4 := D.ExternalWord(D.Target(5),5);
    v5 := D.Words[D.Global(2)];
    v6 := D.Words[D.Global(3)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 1242;
    D.Enter(3,D.Frame^);
    Exit;
  B1242:
    D.Release(1);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.ExternalWord(D.Target(5),2);
    D.Store(v2);
    v3 := D.ExternalWord(D.Target(5),4);
    v4 := D.ExternalWord(D.Target(5),3);
    v5 := D.ExternalWord(D.Target(5),5);
    v6 := D.Words[D.Global(4)];
    v7 := D.Words[D.Global(5)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 1261;
    D.Enter(3,D.Frame^);
    Exit;
  B1261:
    D.Release(1);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1282); goto B1282 end else begin D.Step(1268); goto B1268 end;
  B1268:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1282); goto B1282 end else begin D.Step(1272); goto B1272 end;
  B1272:
    v1 := D.ExternalWord(D.Target(5),6);
    v2 := D.Words[D.Check(D.Frame^-1)];
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(1388); goto B1388 end else begin D.Step(1280); goto B1280 end;
  B1280:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1282:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1325); goto B1325 end else begin D.Step(1286); goto B1286 end;
  B1286:
    v1 := D.ExternalWord(D.Target(5),6);
    v2 := D.Words[D.Check(D.Frame^-1)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(1388); goto B1388 end else begin D.Step(1294); goto B1294 end;
  B1294:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(1312); goto B1312 end else begin D.Step(1299); goto B1299 end;
  B1299:
    v1 := D.ExternalWord(D.Target(5),2);
    D.Words[D.Global(2)] := v1;
    v2 := D.ExternalWord(D.Target(5),4);
    D.Words[D.Global(3)] := v2;
    D.Words[D.Check(D.Frame^+22)] := 1;
    begin D.Step(1388); goto B1388 end;
  B1312:
    v1 := D.ExternalWord(D.Target(5),3);
    D.Words[D.Global(2)] := v1;
    v2 := D.ExternalWord(D.Target(5),5);
    D.Words[D.Global(3)] := v2;
    D.Words[D.Check(D.Frame^+22)] := 1;
    begin D.Step(1388); goto B1388 end;
  B1325:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1368); goto B1368 end else begin D.Step(1329); goto B1329 end;
  B1329:
    v1 := D.ExternalWord(D.Target(5),6);
    v2 := D.Words[D.Check(D.Frame^-1)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(1388); goto B1388 end else begin D.Step(1337); goto B1337 end;
  B1337:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(1355); goto B1355 end else begin D.Step(1342); goto B1342 end;
  B1342:
    v1 := D.ExternalWord(D.Target(5),2);
    D.Words[D.Global(4)] := v1;
    v2 := D.ExternalWord(D.Target(5),4);
    D.Words[D.Global(5)] := v2;
    D.Words[D.Check(D.Frame^+22)] := 1;
    begin D.Step(1388); goto B1388 end;
  B1355:
    v1 := D.ExternalWord(D.Target(5),3);
    D.Words[D.Global(4)] := v1;
    v2 := D.ExternalWord(D.Target(5),5);
    D.Words[D.Global(5)] := v2;
    D.Words[D.Check(D.Frame^+22)] := 1;
    begin D.Step(1388); goto B1388 end;
  B1368:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 < 0);
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := Ord(v3 < 0);
    v5 := Ord(v2 <> v4);
    if v5=0 then begin D.Step(1388); goto B1388 end else begin D.Step(1377); goto B1377 end;
  B1377:
    v1 := D.ExternalWord(D.Target(5),6);
    v2 := D.Words[D.Check(D.Frame^-1)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(1388); goto B1388 end else begin D.Step(1385); goto B1385 end;
  B1385:
    D.Words[D.Check(D.Frame^+22)] := 1;
    begin D.Step(1388); goto B1388 end;
  B1388:
    v1 := D.Words[D.Check(D.Frame^+22)];
    if v1=0 then begin D.Step(1406); goto B1406 end else begin D.Step(1392); goto B1392 end;
  B1392:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 1394;
    D.Enter(2,D.Frame^);
    Exit;
  B1394:
    v1 := D.Words[D.Check(D.Frame^+20)];
    v2 := LongInt(Int64(v1) - (3));
    D.Words[D.Check(D.Frame^+20)] := v2;
    v3 := D.Words[D.Check(D.Frame^+19)];
    v4 := LongInt(Int64(v3) - (3));
    D.Words[D.Check(D.Frame^+19)] := v4;
    begin D.Step(1406); goto B1406 end;
  B1406:
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := LongInt(Int64(v1) + (3));
    D.Words[D.Check(D.Frame^+19)] := v2;
    v3 := D.ExternalAddress(D.Target(5),11);
    Inc(D.Words[D.Check(v3)],1);
    v4 := D.Words[D.Check(D.Frame^+19)];
    v5 := D.Words[D.Check(D.Frame^+20)];
    v6 := Ord(v4 = v5);
    if v6=0 then begin D.Step(1175); goto B1175 end else begin D.Step(1423); goto B1423 end;
  B1423:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := D.Words[D.Check(Int64(v3)+20)];
    D.ResultWord(v1);
    D.ResultWord(v4);
    PC := 1431;
    D.Invoke(D.Target(5),1);
    Exit;
  B1431:
    v1 := D.Words[D.Global(2)];
    D.Words[D.ExternalAddress(D.Target(5),2)] := v1;
    v2 := D.Words[D.Global(3)];
    D.Words[D.ExternalAddress(D.Target(5),4)] := v2;
    v3 := D.Words[D.Global(4)];
    D.Words[D.ExternalAddress(D.Target(5),3)] := v3;
    v4 := D.Words[D.Global(5)];
    D.Words[D.ExternalAddress(D.Target(5),5)] := v4;
    v5 := D.Words[D.Check(D.Frame^+16)];
    D.Words[D.ExternalAddress(D.Target(5),8)] := v5;
    v6 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.ExternalAddress(D.Target(5),6)] := v6;
    D.Words[D.ExternalAddress(D.Target(5),7)] := 0;
    v7 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.ExternalAddress(D.Target(5),9)] := v7;
    v8 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v8);
    PC := 1467;
    D.Enter(1,D.Frame^);
    Exit;
  B1467:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B1469, B1495, B1500, B1501, B1507, B1513, B1517, B1523, B1528, B1534, B1538, B1543, B1549, B1553, B1618, B1620, B1628, B1633, B1641, B1654, B1657, B1673, B1692, B1703, B1707, B1760, B1781, B1801, B1803, B1824, B1844, B1855, B1859, B1864, B1875, B1877, B1888, B1899, B1903, B1908, B1919, B1921, B1932, B1943, B1952, B1961, B1968, B1971, B1973, B1988, B2005;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33: LongInt;
  begin
    case PC of
      1469: goto B1469;
      1495: goto B1495;
      1500: goto B1500;
      1501: goto B1501;
      1507: goto B1507;
      1513: goto B1513;
      1517: goto B1517;
      1523: goto B1523;
      1528: goto B1528;
      1534: goto B1534;
      1538: goto B1538;
      1543: goto B1543;
      1549: goto B1549;
      1553: goto B1553;
      1618: goto B1618;
      1620: goto B1620;
      1628: goto B1628;
      1633: goto B1633;
      1641: goto B1641;
      1654: goto B1654;
      1657: goto B1657;
      1673: goto B1673;
      1692: goto B1692;
      1703: goto B1703;
      1707: goto B1707;
      1760: goto B1760;
      1781: goto B1781;
      1801: goto B1801;
      1803: goto B1803;
      1824: goto B1824;
      1844: goto B1844;
      1855: goto B1855;
      1859: goto B1859;
      1864: goto B1864;
      1875: goto B1875;
      1877: goto B1877;
      1888: goto B1888;
      1899: goto B1899;
      1903: goto B1903;
      1908: goto B1908;
      1919: goto B1919;
      1921: goto B1921;
      1932: goto B1932;
      1943: goto B1943;
      1952: goto B1952;
      1961: goto B1961;
      1968: goto B1968;
      1971: goto B1971;
      1973: goto B1973;
      1988: goto B1988;
      2005: goto B2005;
    else D.Trap('invalid continuation') end;
  B1469:
    D.Reserve(19);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+18)] := 2147483520;
    v4 := D.Reserve(3);
    D.Words[D.Check(D.Frame^+19)] := v4;
    D.Words[D.Check(D.Frame^+20)] := 2147483520;
    D.Words[D.Check(D.Frame^+21)] := 2147483520;
    D.Words[D.Check(D.Frame^+22)] := 2147483520;
    v5 := D.Words[D.Global(2)];
    v6 := D.Words[D.Global(4)];
    v7 := Ord(v5 = v6);
    if v7=0 then begin D.Step(1501); goto B1501 end else begin D.Step(1495); goto B1495 end;
  B1495:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Global(5)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(1501); goto B1501 end else begin D.Step(1500); goto B1500 end;
  B1500:
    D.ReturnFrame();
    Exit;
  B1501:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(Int64(v2)+20)];
    if v3=0 then begin D.Step(1513); goto B1513 end else begin D.Step(1507); goto B1507 end;
  B1507:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+18)] := v2;
    begin D.Step(1517); goto B1517 end;
  B1513:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+18)] := v2;
    begin D.Step(1517); goto B1517 end;
  B1517:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    if v2=0 then begin D.Step(2005); goto B2005 end else begin D.Step(1523); goto B1523 end;
  B1523:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(4)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(1534); goto B1534 end else begin D.Step(1528); goto B1528 end;
  B1528:
    v1 := D.Words[D.Global(2)];
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := D.Words[D.Global(4)];
    D.Words[D.Check(D.Frame^+10)] := v2;
    begin D.Step(1538); goto B1538 end;
  B1534:
    v1 := D.Words[D.Global(2)];
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Words[D.Global(4)];
    D.Words[D.Check(D.Frame^+12)] := v2;
    begin D.Step(1538); goto B1538 end;
  B1538:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Global(5)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(1549); goto B1549 end else begin D.Step(1543); goto B1543 end;
  B1543:
    v1 := D.Words[D.Global(3)];
    D.Words[D.Check(D.Frame^+13)] := v1;
    v2 := D.Words[D.Global(5)];
    D.Words[D.Check(D.Frame^+11)] := v2;
    begin D.Step(1553); goto B1553 end;
  B1549:
    v1 := D.Words[D.Global(3)];
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Words[D.Global(5)];
    D.Words[D.Check(D.Frame^+13)] := v2;
    begin D.Step(1553); goto B1553 end;
  B1553:
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := LongInt(Int64(v2) + (32768));
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := LongInt(Int64(v4) + (32768));
    v6 := LongInt(RolDWord(Cardinal(v5),16 and 31));
    v7 := LongInt(Int64(v3) + (v6));
    D.Words[D.Check(Int64(v1)+0)] := v7;
    v8 := D.Words[D.Check(D.Frame^+19)];
    v9 := D.Words[D.Check(D.Frame^+12)];
    v10 := LongInt(Int64(v9) + (32768));
    v11 := D.Words[D.Check(D.Frame^+13)];
    v12 := LongInt(Int64(v11) + (32768));
    v13 := LongInt(RolDWord(Cardinal(v12),16 and 31));
    v14 := LongInt(Int64(v10) + (v13));
    D.Words[D.Check(Int64(v8)+1)] := v14;
    v15 := D.Words[D.Check(D.Frame^+18)];
    v16 := LongInt(Int64(v15) + (3));
    D.Words[D.Check(D.Frame^+22)] := v16;
    v17 := D.Words[D.Check(D.Frame^+18)];
    v18 := LongInt(Int64(v17) + (3));
    D.Words[D.Check(D.Frame^+20)] := v18;
    v19 := D.Words[D.Check(D.Frame^+18)];
    v20 := LongInt(Int64(v19) + (3));
    v21 := D.Words[D.Check(D.Frame^+18)];
    v22 := D.Words[D.Check(Int64(v21)+2)];
    v23 := D.Check(Int64(v20)+Int64(v22)*3);
    D.Words[D.Check(D.Frame^+21)] := v23;
    v24 := D.Words[D.Check(D.Frame^+5)];
    v25 := D.Words[D.Check(D.Frame^+4)];
    v26 := D.Words[D.Check(Int64(v25)+2)];
    v27 := D.Words[D.Check(Int64(v26)+20)];
    D.ResultWord(v24);
    D.ResultWord(v27);
    PC := 1618;
    D.Invoke(D.Target(5),1);
    Exit;
  B1618:
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(1620); goto B1620 end;
  B1620:
    v1 := D.Words[D.Check(D.Frame^+20)];
    v2 := D.Words[D.Check(D.Frame^+19)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.BoxesIntersect();
    v3 := D.Argument();
    if v3=0 then begin D.Step(1988); goto B1988 end else begin D.Step(1628); goto B1628 end;
  B1628:
    v1 := D.Words[D.Check(D.Frame^+20)];
    D.ResultWord(v1);
    PC := 1633;
    D.Invoke(D.Target(5),9);
    Exit;
  B1633:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.ExternalWord(D.Target(5),8);
    v3 := Ord((Cardinal(v1)<32) and Odd(Cardinal(v2) shr (v1 and 31)));
    if v3=0 then begin D.Step(1988); goto B1988 end else begin D.Step(1641); goto B1641 end;
  B1641:
    v1 := D.ExternalWord(D.Target(5),2);
    v2 := D.ExternalWord(D.Target(5),4);
    v3 := D.ExternalWord(D.Target(5),3);
    v4 := D.ExternalWord(D.Target(5),5);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1654;
    D.Enter(5,D.Frame^);
    Exit;
  B1654:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1988); goto B1988 end else begin D.Step(1657); goto B1657 end;
  B1657:
    v1 := D.ExternalWord(D.Target(5),2);
    D.Store(v1);
    v2 := D.ExternalWord(D.Target(5),4);
    v3 := D.ExternalWord(D.Target(5),3);
    v4 := D.ExternalWord(D.Target(5),5);
    v5 := D.Words[D.Global(2)];
    v6 := D.Words[D.Global(3)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 1673;
    D.Enter(4,D.Frame^);
    Exit;
  B1673:
    D.Release(1);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.ExternalWord(D.Target(5),2);
    D.Store(v2);
    v3 := D.ExternalWord(D.Target(5),4);
    v4 := D.ExternalWord(D.Target(5),3);
    v5 := D.ExternalWord(D.Target(5),5);
    v6 := D.Words[D.Global(4)];
    v7 := D.Words[D.Global(5)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 1692;
    D.Enter(4,D.Frame^);
    Exit;
  B1692:
    D.Release(1);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.ExternalAddress(D.Target(5),11)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(1855); goto B1855 end else begin D.Step(1703); goto B1703 end;
  B1703:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1855); goto B1855 end else begin D.Step(1707); goto B1707 end;
  B1707:
    v1 := D.ExternalWord(D.Target(5),2);
    v2 := D.Words[D.Global(2)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := D.ExternalWord(D.Target(5),2);
    v5 := D.Words[D.Global(2)];
    v6 := LongInt(Int64(v4) - (v5));
    v7 := LongInt(Int64(v3) * (v6));
    v8 := D.ExternalWord(D.Target(5),4);
    v9 := D.Words[D.Global(3)];
    v10 := LongInt(Int64(v8) - (v9));
    v11 := D.ExternalWord(D.Target(5),4);
    v12 := D.Words[D.Global(3)];
    v13 := LongInt(Int64(v11) - (v12));
    v14 := LongInt(Int64(v10) * (v13));
    v15 := LongInt(Int64(v7) + (v14));
    D.Words[D.Check(D.Frame^+14)] := v15;
    v16 := D.ExternalWord(D.Target(5),2);
    v17 := D.Words[D.Global(4)];
    v18 := LongInt(Int64(v16) - (v17));
    v19 := D.ExternalWord(D.Target(5),2);
    v20 := D.Words[D.Global(4)];
    v21 := LongInt(Int64(v19) - (v20));
    v22 := LongInt(Int64(v18) * (v21));
    v23 := D.ExternalWord(D.Target(5),4);
    v24 := D.Words[D.Global(5)];
    v25 := LongInt(Int64(v23) - (v24));
    v26 := D.ExternalWord(D.Target(5),4);
    v27 := D.Words[D.Global(5)];
    v28 := LongInt(Int64(v26) - (v27));
    v29 := LongInt(Int64(v25) * (v28));
    v30 := LongInt(Int64(v22) + (v29));
    D.Words[D.Check(D.Frame^+15)] := v30;
    v31 := D.Words[D.Check(D.Frame^+14)];
    v32 := D.Words[D.Check(D.Frame^+15)];
    v33 := Ord(v31 < v32);
    if v33=0 then begin D.Step(1803); goto B1803 end else begin D.Step(1760); goto B1760 end;
  B1760:
    v1 := D.ExternalWord(D.Target(5),3);
    D.Words[D.Check(D.Frame^+16)] := v1;
    v2 := D.ExternalWord(D.Target(5),5);
    D.Words[D.Check(D.Frame^+17)] := v2;
    v3 := D.ExternalWord(D.Target(5),2);
    v4 := D.ExternalWord(D.Target(5),4);
    v5 := D.Words[D.Global(2)];
    v6 := D.Words[D.Global(3)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 1781;
    D.Enter(17,D.Frame^);
    Exit;
  B1781:
    v1 := D.Words[D.Global(4)];
    D.Words[D.ExternalAddress(D.Target(5),2)] := v1;
    v2 := D.Words[D.Global(5)];
    D.Words[D.ExternalAddress(D.Target(5),4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+16)];
    D.Words[D.ExternalAddress(D.Target(5),3)] := v3;
    v4 := D.Words[D.Check(D.Frame^+17)];
    D.Words[D.ExternalAddress(D.Target(5),5)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v5);
    PC := 1801;
    D.Enter(1,D.Frame^);
    Exit;
  B1801:
    begin D.Step(1844); goto B1844 end;
  B1803:
    v1 := D.ExternalWord(D.Target(5),3);
    D.Words[D.Check(D.Frame^+16)] := v1;
    v2 := D.ExternalWord(D.Target(5),5);
    D.Words[D.Check(D.Frame^+17)] := v2;
    v3 := D.ExternalWord(D.Target(5),2);
    v4 := D.ExternalWord(D.Target(5),4);
    v5 := D.Words[D.Global(4)];
    v6 := D.Words[D.Global(5)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 1824;
    D.Enter(17,D.Frame^);
    Exit;
  B1824:
    v1 := D.Words[D.Global(2)];
    D.Words[D.ExternalAddress(D.Target(5),2)] := v1;
    v2 := D.Words[D.Global(3)];
    D.Words[D.ExternalAddress(D.Target(5),4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+16)];
    D.Words[D.ExternalAddress(D.Target(5),3)] := v3;
    v4 := D.Words[D.Check(D.Frame^+17)];
    D.Words[D.ExternalAddress(D.Target(5),5)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v5);
    PC := 1844;
    D.Enter(1,D.Frame^);
    Exit;
  B1844:
    v1 := D.Words[D.Check(D.Frame^+20)];
    v2 := LongInt(Int64(v1) - (3));
    D.Words[D.Check(D.Frame^+20)] := v2;
    v3 := D.Check(D.Frame^+7);
    Dec(D.Words[D.Check(v3)],1);
    begin D.Step(1988); goto B1988 end;
  B1855:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1899); goto B1899 end else begin D.Step(1859); goto B1859 end;
  B1859:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(1877); goto B1877 end else begin D.Step(1864); goto B1864 end;
  B1864:
    v1 := D.ExternalWord(D.Target(5),2);
    v2 := D.ExternalWord(D.Target(5),4);
    v3 := D.Words[D.Global(2)];
    v4 := D.Words[D.Global(3)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1875;
    D.Enter(17,D.Frame^);
    Exit;
  B1875:
    begin D.Step(1888); goto B1888 end;
  B1877:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(3)];
    v3 := D.ExternalWord(D.Target(5),3);
    v4 := D.ExternalWord(D.Target(5),5);
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1888;
    D.Enter(17,D.Frame^);
    Exit;
  B1888:
    v1 := D.Words[D.Check(D.Frame^+20)];
    v2 := LongInt(Int64(v1) - (3));
    D.Words[D.Check(D.Frame^+20)] := v2;
    v3 := D.Check(D.Frame^+7);
    Dec(D.Words[D.Check(v3)],1);
    begin D.Step(1988); goto B1988 end;
  B1899:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1943); goto B1943 end else begin D.Step(1903); goto B1903 end;
  B1903:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(1921); goto B1921 end else begin D.Step(1908); goto B1908 end;
  B1908:
    v1 := D.ExternalWord(D.Target(5),2);
    v2 := D.ExternalWord(D.Target(5),4);
    v3 := D.Words[D.Global(4)];
    v4 := D.Words[D.Global(5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1919;
    D.Enter(17,D.Frame^);
    Exit;
  B1919:
    begin D.Step(1932); goto B1932 end;
  B1921:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Global(5)];
    v3 := D.ExternalWord(D.Target(5),3);
    v4 := D.ExternalWord(D.Target(5),5);
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1932;
    D.Enter(17,D.Frame^);
    Exit;
  B1932:
    v1 := D.Words[D.Check(D.Frame^+20)];
    v2 := LongInt(Int64(v1) - (3));
    D.Words[D.Check(D.Frame^+20)] := v2;
    v3 := D.Check(D.Frame^+7);
    Dec(D.Words[D.Check(v3)],1);
    begin D.Step(1988); goto B1988 end;
  B1943:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 < 0);
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v3 < 0);
    v5 := Ord(v2 <> v4);
    if v5=0 then begin D.Step(1988); goto B1988 end else begin D.Step(1952); goto B1952 end;
  B1952:
    v1 := D.ExternalWord(D.Target(5),2);
    v2 := D.ExternalWord(D.Target(5),3);
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.ResultWord(0); begin D.Step(1968); goto B1968 end end else begin D.Step(1961); goto B1961 end;
  B1961:
    v1 := D.ExternalWord(D.Target(5),4);
    v2 := D.ExternalWord(D.Target(5),5);
    v3 := Ord(v1 = v2);
    D.ResultWord(v3);
    begin D.Step(1968); goto B1968 end;
  B1968:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1988); goto B1988 end else begin D.Step(1971); goto B1971 end;
  B1971:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1973;
    D.Enter(2,D.Frame^);
    Exit;
  B1973:
    v1 := D.Words[D.Check(D.Frame^+21)];
    v2 := LongInt(Int64(v1) - (3));
    D.Words[D.Check(D.Frame^+21)] := v2;
    v3 := D.Words[D.Check(D.Frame^+20)];
    v4 := LongInt(Int64(v3) - (3));
    D.Words[D.Check(D.Frame^+20)] := v4;
    v5 := D.Check(D.Frame^+7);
    Dec(D.Words[D.Check(v5)],1);
    begin D.Step(1988); goto B1988 end;
  B1988:
    v1 := D.Words[D.Check(D.Frame^+20)];
    v2 := LongInt(Int64(v1) + (3));
    D.Words[D.Check(D.Frame^+20)] := v2;
    v3 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v3)],1);
    v4 := D.Words[D.Check(D.Frame^+20)];
    v5 := D.Words[D.Check(D.Frame^+21)];
    v6 := Ord(v4 = v5);
    if v6=0 then begin D.Step(1620); goto B1620 end else begin D.Step(2005); goto B2005 end;
  B2005:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B2006, B2025, B2028, B2031, B2034, B2037, B2043, B2045, B2051, B2053, B2055, B2061, B2066, B2069, B2073, B2141, B2146, B2150, B2157, B2166, B2175, B2182, B2189, B2197, B2202, B2209, B2217, B2224, B2226, B2228, B2236, B2249, B2257, B2292;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35: LongInt;
  begin
    case PC of
      2006: goto B2006;
      2025: goto B2025;
      2028: goto B2028;
      2031: goto B2031;
      2034: goto B2034;
      2037: goto B2037;
      2043: goto B2043;
      2045: goto B2045;
      2051: goto B2051;
      2053: goto B2053;
      2055: goto B2055;
      2061: goto B2061;
      2066: goto B2066;
      2069: goto B2069;
      2073: goto B2073;
      2141: goto B2141;
      2146: goto B2146;
      2150: goto B2150;
      2157: goto B2157;
      2166: goto B2166;
      2175: goto B2175;
      2182: goto B2182;
      2189: goto B2189;
      2197: goto B2197;
      2202: goto B2202;
      2209: goto B2209;
      2217: goto B2217;
      2224: goto B2224;
      2226: goto B2226;
      2228: goto B2228;
      2236: goto B2236;
      2249: goto B2249;
      2257: goto B2257;
      2292: goto B2292;
    else D.Trap('invalid continuation') end;
  B2006:
    D.SaveValues();
    D.Reserve(5);
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    v1 := D.Reserve(3);
    D.Words[D.Check(D.Frame^+11)] := v1;
    D.Words[D.Check(D.Frame^+12)] := 2147483520;
    D.Words[D.Check(D.Frame^+13)] := 2147483520;
    D.Words[D.Check(D.Frame^+14)] := 2147483520;
    v2 := D.Words[D.Global(2)];
    v3 := D.Words[D.Global(4)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.ResultWord(0); begin D.Step(2028); goto B2028 end end else begin D.Step(2025); goto B2025 end;
  B2025:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Global(5)];
    v3 := Ord(v1 = v2);
    D.ResultWord(v3);
    begin D.Step(2028); goto B2028 end;
  B2028:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2034); goto B2034 end else begin D.Step(2031); goto B2031 end;
  B2031:
    D.Trap('TRAP 72');
    Exit;
  B2034:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(2055); goto B2055 end else begin D.Step(2037); goto B2037 end;
  B2037:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2043;
    D.Enter(14,D.Frame^);
    Exit;
  B2043:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(2051); goto B2051 end end else begin D.Step(2045); goto B2045 end;
  B2045:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2051;
    D.Enter(14,D.Frame^);
    Exit;
  B2051:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2055); goto B2055 end else begin D.Step(2053); goto B2053 end;
  B2053:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B2055:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(Int64(v2)+20)];
    if v3=0 then begin D.Step(2066); goto B2066 end else begin D.Step(2061); goto B2061 end;
  B2061:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+10)] := v2;
    begin D.Step(2069); goto B2069 end;
  B2066:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+10)] := v2;
    begin D.Step(2069); goto B2069 end;
  B2069:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    if v2=0 then begin D.Step(2249); goto B2249 end else begin D.Step(2073); goto B2073 end;
  B2073:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Global(2)];
    v3 := D.Words[D.Check(D.Frame^-1)];
    v4 := LongInt(Int64(v2) - (v3));
    v5 := LongInt(Int64(v4) + (32768));
    v6 := D.Words[D.Global(3)];
    v7 := D.Words[D.Check(D.Frame^-1)];
    v8 := LongInt(Int64(v6) - (v7));
    v9 := LongInt(Int64(v8) + (32768));
    v10 := LongInt(RolDWord(Cardinal(v9),16 and 31));
    v11 := LongInt(Int64(v5) + (v10));
    D.Words[D.Check(Int64(v1)+0)] := v11;
    v12 := D.Words[D.Check(D.Frame^+11)];
    v13 := D.Words[D.Global(4)];
    v14 := D.Words[D.Check(D.Frame^-1)];
    v15 := LongInt(Int64(v13) + (v14));
    v16 := LongInt(Int64(v15) + (32768));
    v17 := D.Words[D.Global(5)];
    v18 := D.Words[D.Check(D.Frame^-1)];
    v19 := LongInt(Int64(v17) + (v18));
    v20 := LongInt(Int64(v19) + (32768));
    v21 := LongInt(RolDWord(Cardinal(v20),16 and 31));
    v22 := LongInt(Int64(v16) + (v21));
    D.Words[D.Check(Int64(v12)+1)] := v22;
    v23 := D.Words[D.Check(D.Frame^+10)];
    v24 := LongInt(Int64(v23) + (3));
    D.Words[D.Check(D.Frame^+14)] := v24;
    v25 := D.Words[D.Check(D.Frame^+10)];
    v26 := LongInt(Int64(v25) + (3));
    D.Words[D.Check(D.Frame^+12)] := v26;
    v27 := D.Words[D.Check(D.Frame^+10)];
    v28 := LongInt(Int64(v27) + (3));
    v29 := D.Words[D.Check(D.Frame^+10)];
    v30 := D.Words[D.Check(Int64(v29)+2)];
    v31 := D.Check(Int64(v28)+Int64(v30)*3);
    D.Words[D.Check(D.Frame^+13)] := v31;
    v32 := D.Words[D.Check(D.Frame^+5)];
    v33 := D.Words[D.Check(D.Frame^+6)];
    v34 := D.Words[D.Check(Int64(v33)+2)];
    v35 := D.Words[D.Check(Int64(v34)+20)];
    D.ResultWord(v32);
    D.ResultWord(v35);
    PC := 2141;
    D.Invoke(D.Target(5),1);
    Exit;
  B2141:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.BoxesIntersect();
    v3 := D.Argument();
    if v3=0 then begin D.Step(2236); goto B2236 end else begin D.Step(2146); goto B2146 end;
  B2146:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    PC := 2150;
    D.Invoke(D.Target(5),9);
    Exit;
  B2150:
    v1 := D.ExternalWord(D.Target(5),9);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(2236); goto B2236 end else begin D.Step(2157); goto B2157 end;
  B2157:
    v1 := D.ExternalWord(D.Target(5),2);
    v2 := D.ExternalWord(D.Target(5),3);
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(2236); goto B2236 end else begin D.Step(2166); goto B2166 end;
  B2166:
    v1 := D.ExternalWord(D.Target(5),4);
    v2 := D.ExternalWord(D.Target(5),5);
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(2236); goto B2236 end else begin D.Step(2175); goto B2175 end;
  B2175:
    v1 := D.ExternalWord(D.Target(5),2);
    v2 := D.Words[D.Global(2)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(2236); goto B2236 end else begin D.Step(2182); goto B2182 end;
  B2182:
    v1 := D.ExternalWord(D.Target(5),4);
    v2 := D.Words[D.Global(3)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(2236); goto B2236 end else begin D.Step(2189); goto B2189 end;
  B2189:
    v1 := D.ExternalWord(D.Target(5),6);
    v2 := D.Words[D.Check(D.Frame^-1)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(2202); goto B2202 end else begin D.Step(2197); goto B2197 end;
  B2197:
    v1 := D.ExternalWord(D.Target(5),6);
    D.Words[D.Check(D.Frame^-1)] := v1;
    begin D.Step(2202); goto B2202 end;
  B2202:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1 = 3);
    if v2=0 then begin D.Step(2226); goto B2226 end else begin D.Step(2209); goto B2209 end;
  B2209:
    v1 := D.ExternalWord(D.Target(5),6);
    v2 := D.Words[D.Check(D.Frame^-1)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(2226); goto B2226 end else begin D.Step(2217); goto B2217 end;
  B2217:
    v1 := D.ExternalWord(D.Target(5),7);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(2226); goto B2226 end else begin D.Step(2224); goto B2224 end;
  B2224:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B2226:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 2228;
    D.Enter(2,D.Frame^);
    Exit;
  B2228:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := LongInt(Int64(v1) - (3));
    D.Words[D.Check(D.Frame^+13)] := v2;
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := LongInt(Int64(v3) - (3));
    D.Words[D.Check(D.Frame^+12)] := v4;
    begin D.Step(2236); goto B2236 end;
  B2236:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := LongInt(Int64(v1) + (3));
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := D.ExternalAddress(D.Target(5),11);
    Inc(D.Words[D.Check(v3)],1);
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := D.Words[D.Check(D.Frame^+13)];
    v6 := Ord(v4 = v5);
    if v6=0 then begin D.Step(2141); goto B2141 end else begin D.Step(2249); goto B2249 end;
  B2249:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := D.Words[D.Check(Int64(v3)+20)];
    D.ResultWord(v1);
    D.ResultWord(v4);
    PC := 2257;
    D.Invoke(D.Target(5),1);
    Exit;
  B2257:
    v1 := D.Words[D.Global(2)];
    D.Words[D.ExternalAddress(D.Target(5),2)] := v1;
    v2 := D.Words[D.Global(3)];
    D.Words[D.ExternalAddress(D.Target(5),4)] := v2;
    v3 := D.Words[D.Global(4)];
    D.Words[D.ExternalAddress(D.Target(5),3)] := v3;
    v4 := D.Words[D.Global(5)];
    D.Words[D.ExternalAddress(D.Target(5),5)] := v4;
    D.Words[D.ExternalAddress(D.Target(5),8)] := 3;
    v5 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.ExternalAddress(D.Target(5),6)] := v5;
    v6 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.ExternalAddress(D.Target(5),7)] := v6;
    v7 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.ExternalAddress(D.Target(5),9)] := v7;
    v8 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v8);
    PC := 2292;
    D.Enter(1,D.Frame^);
    Exit;
  B2292:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B2294, B2314, B2317, B2320, B2323, B2331, B2337, B2342, B2345, B2349, B2405, B2410, B2414, B2423, B2432, B2439, B2446, B2448, B2456, B2469;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27: LongInt;
  begin
    case PC of
      2294: goto B2294;
      2314: goto B2314;
      2317: goto B2317;
      2320: goto B2320;
      2323: goto B2323;
      2331: goto B2331;
      2337: goto B2337;
      2342: goto B2342;
      2345: goto B2345;
      2349: goto B2349;
      2405: goto B2405;
      2410: goto B2410;
      2414: goto B2414;
      2423: goto B2423;
      2432: goto B2432;
      2439: goto B2439;
      2446: goto B2446;
      2448: goto B2448;
      2456: goto B2456;
      2469: goto B2469;
    else D.Trap('invalid continuation') end;
  B2294:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Reserve(3);
    D.Words[D.Check(D.Frame^+7)] := v3;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    v4 := D.Words[D.Global(2)];
    v5 := D.Words[D.Global(4)];
    v6 := Ord(v4 = v5);
    if v6=0 then begin D.ResultWord(0); begin D.Step(2317); goto B2317 end end else begin D.Step(2314); goto B2314 end;
  B2314:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Global(5)];
    v3 := Ord(v1 = v2);
    D.ResultWord(v3);
    begin D.Step(2317); goto B2317 end;
  B2317:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2323); goto B2323 end else begin D.Step(2320); goto B2320 end;
  B2320:
    D.Trap('TRAP 72');
    Exit;
  B2323:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := D.Words[D.Check(Int64(v3)+20)];
    D.ResultWord(v1);
    D.ResultWord(v4);
    PC := 2331;
    D.Invoke(D.Target(5),1);
    Exit;
  B2331:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(Int64(v2)+20)];
    if v3=0 then begin D.Step(2342); goto B2342 end else begin D.Step(2337); goto B2337 end;
  B2337:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(2345); goto B2345 end;
  B2342:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(2345); goto B2345 end;
  B2345:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    if v2=0 then begin D.Step(2469); goto B2469 end else begin D.Step(2349); goto B2349 end;
  B2349:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Global(2)];
    v3 := LongInt(Int64(v2) + (32768));
    v4 := D.Words[D.Global(3)];
    v5 := LongInt(Int64(v4) + (32768));
    v6 := LongInt(RolDWord(Cardinal(v5),16 and 31));
    v7 := LongInt(Int64(v3) + (v6));
    D.Words[D.Check(Int64(v1)+0)] := v7;
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := D.Words[D.Global(4)];
    v10 := LongInt(Int64(v9) + (32768));
    v11 := D.Words[D.Global(5)];
    v12 := LongInt(Int64(v11) + (32768));
    v13 := LongInt(RolDWord(Cardinal(v12),16 and 31));
    v14 := LongInt(Int64(v10) + (v13));
    D.Words[D.Check(Int64(v8)+1)] := v14;
    v15 := D.Words[D.Check(D.Frame^+6)];
    v16 := LongInt(Int64(v15) + (3));
    D.Words[D.Check(D.Frame^+10)] := v16;
    v17 := D.Words[D.Check(D.Frame^+6)];
    v18 := LongInt(Int64(v17) + (3));
    D.Words[D.Check(D.Frame^+8)] := v18;
    v19 := D.Words[D.Check(D.Frame^+6)];
    v20 := LongInt(Int64(v19) + (3));
    v21 := D.Words[D.Check(D.Frame^+6)];
    v22 := D.Words[D.Check(Int64(v21)+2)];
    v23 := D.Check(Int64(v20)+Int64(v22)*3);
    D.Words[D.Check(D.Frame^+9)] := v23;
    v24 := D.Words[D.Check(D.Frame^+5)];
    v25 := D.Words[D.Check(D.Frame^+4)];
    v26 := D.Words[D.Check(Int64(v25)+2)];
    v27 := D.Words[D.Check(Int64(v26)+20)];
    D.ResultWord(v24);
    D.ResultWord(v27);
    PC := 2405;
    D.Invoke(D.Target(5),1);
    Exit;
  B2405:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.BoxesIntersect();
    v3 := D.Argument();
    if v3=0 then begin D.Step(2456); goto B2456 end else begin D.Step(2410); goto B2410 end;
  B2410:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 2414;
    D.Invoke(D.Target(5),9);
    Exit;
  B2414:
    v1 := D.ExternalWord(D.Target(5),2);
    v2 := D.ExternalWord(D.Target(5),3);
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(2456); goto B2456 end else begin D.Step(2423); goto B2423 end;
  B2423:
    v1 := D.ExternalWord(D.Target(5),4);
    v2 := D.ExternalWord(D.Target(5),5);
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(2456); goto B2456 end else begin D.Step(2432); goto B2432 end;
  B2432:
    v1 := D.Words[D.Global(2)];
    v2 := D.ExternalWord(D.Target(5),2);
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(2456); goto B2456 end else begin D.Step(2439); goto B2439 end;
  B2439:
    v1 := D.Words[D.Global(3)];
    v2 := D.ExternalWord(D.Target(5),4);
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(2456); goto B2456 end else begin D.Step(2446); goto B2446 end;
  B2446:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2448;
    D.Enter(2,D.Frame^);
    Exit;
  B2448:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) - (3));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := LongInt(Int64(v3) - (3));
    D.Words[D.Check(D.Frame^+8)] := v4;
    begin D.Step(2456); goto B2456 end;
  B2456:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (3));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.ExternalAddress(D.Target(5),11);
    Inc(D.Words[D.Check(v3)],1);
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := Ord(v4 = v5);
    if v6=0 then begin D.Step(2405); goto B2405 end else begin D.Step(2469); goto B2469 end;
  B2469:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B2470, B2486, B2504, B2512, B2520, B2526;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      2470: goto B2470;
      2486: goto B2486;
      2504: goto B2504;
      2512: goto B2512;
      2520: goto B2520;
      2526: goto B2526;
    else D.Trap('invalid continuation') end;
  B2470:
    D.Reserve(1);
    v1 := D.ExternalWord(D.Target(5),6);
    v2 := D.Words[D.Global(21)];
    v3 := LongInt(Int64(v1) + (v2));
    D.Words[D.Check(D.Frame^+4)] := v3;
    v4 := D.ExternalWord(D.Target(5),8);
    v5 := D.Words[D.Global(10)];
    v6 := v4 and (v5);
    if v6=0 then begin D.Step(2526); goto B2526 end else begin D.Step(2486); goto B2486 end;
  B2486:
    v1 := D.ExternalWord(D.Target(5),2);
    D.Store(v1);
    v2 := D.ExternalWord(D.Target(5),4);
    v3 := D.ExternalWord(D.Target(5),3);
    v4 := D.ExternalWord(D.Target(5),5);
    v5 := D.Words[D.Global(22)];
    v6 := D.Words[D.Global(23)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 2504;
    D.Enter(13,D.Frame^);
    Exit;
  B2504:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) * (v1));
    v3 := D.Argument();
    v4 := Ord(v3 <= v2);
    if v4=0 then begin D.Step(2526); goto B2526 end else begin D.Step(2512); goto B2512 end;
  B2512:
    v1 := D.ExternalWord(D.Target(5),12);
    v2 := D.Words[D.Global(24)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(2526); goto B2526 end else begin D.Step(2520); goto B2520 end;
  B2520:
    v1 := D.ExternalWord(D.Target(5),12);
    D.Words[D.Global(6)] := v1;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B2526:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B2528, B2580, B2585, B2589;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21: LongInt;
  begin
    case PC of
      2528: goto B2528;
      2580: goto B2580;
      2585: goto B2585;
      2589: goto B2589;
    else D.Trap('invalid continuation') end;
  B2528:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v1) - (v2));
    D.Words[D.Global(2)] := v3;
    v4 := D.Words[D.Check(D.Frame^-1)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := LongInt(Int64(v4) + (v5));
    D.Words[D.Global(4)] := v6;
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := LongInt(Int64(v7) - (v8));
    D.Words[D.Global(3)] := v9;
    v10 := D.Words[D.Check(D.Frame^+8)];
    v11 := D.Words[D.Check(D.Frame^+6)];
    v12 := LongInt(Int64(v10) + (v11));
    D.Words[D.Global(5)] := v12;
    v13 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Global(21)] := v13;
    v14 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Global(22)] := v14;
    v15 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Global(23)] := v15;
    v16 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(24)] := v16;
    D.Words[D.Global(10)] := 0;
    v17 := D.Global(10);
    v18 := D.Words[D.Check(D.Frame^+7)];
    if (v18<0) or (v18>31) then D.Trap('range');
    v19 := D.Check(v17);
    if Cardinal(v18)>31 then D.Trap('set element');
    D.Words[v19] := D.Words[v19] or (1 shl v18);
    D.Words[D.Global(6)] := 2147483520;
    D.Words[D.ExternalAddress(D.Target(5),12)] := 2147483520;
    v20 := D.Words[D.Check(D.Frame^+5)];
    v21 := D.Token(0,18);
    D.ResultWord(v20);
    D.ResultWord(v21);
    PC := 2580;
    D.Enter(11,D.Frame^);
    Exit;
  B2580:
    v1 := D.Words[D.Global(6)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(2589); goto B2589 end else begin D.Step(2585); goto B2585 end;
  B2585:
    D.Words[D.ExternalAddress(D.Target(5),12)] := 2147483520;
    begin D.Step(2589); goto B2589 end;
  B2589:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B2590, B2599, B2601;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      2590: goto B2590;
      2599: goto B2599;
      2601: goto B2601;
    else D.Trap('invalid continuation') end;
  B2590:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v3 < v4);
    if v5=0 then begin D.Step(2601); goto B2601 end else begin D.Step(2599); goto B2599 end;
  B2599:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B2601:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B2603, B2612, B2614;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      2603: goto B2603;
      2612: goto B2612;
      2614: goto B2614;
    else D.Trap('invalid continuation') end;
  B2603:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v3 > v4);
    if v5=0 then begin D.Step(2614); goto B2614 end else begin D.Step(2612); goto B2612 end;
  B2612:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B2614:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B2616, B2691, B2724, B2726, B2738, B2744, B2756, B2762, B2776, B2782, B2794, B2798;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40, v41, v42, v43, v44, v45, v46, v47, v48, v49, v50, v51: LongInt;
  begin
    case PC of
      2616: goto B2616;
      2691: goto B2691;
      2724: goto B2724;
      2726: goto B2726;
      2738: goto B2738;
      2744: goto B2744;
      2756: goto B2756;
      2762: goto B2762;
      2776: goto B2776;
      2782: goto B2782;
      2794: goto B2794;
      2798: goto B2798;
    else D.Trap('invalid continuation') end;
  B2616:
    D.SaveValues();
    D.Reserve(6);
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+15)] := v1;
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := LongInt(Int64(v4) - (2));
    D.Words[D.Check(D.Frame^+10)] := v5;
    v6 := LongInt(Int64(v5) * (v5));
    D.Words[D.Check(D.Frame^+9)] := v6;
    v7 := D.Words[D.Check(D.Frame^+15)];
    v8 := D.Words[D.Check(Int64(v7)+6)];
    v9 := D.Words[D.Check(D.Frame^+15)];
    v10 := D.Words[D.Check(Int64(v9)+5)];
    v11 := LongInt(Int64(v8) - (v10));
    D.Words[D.Check(D.Frame^+11)] := v11;
    v12 := D.Words[D.Check(D.Frame^+15)];
    v13 := D.Words[D.Check(Int64(v12)+8)];
    v14 := D.Words[D.Check(D.Frame^+15)];
    v15 := D.Words[D.Check(Int64(v14)+7)];
    v16 := LongInt(Int64(v13) - (v15));
    D.Words[D.Check(D.Frame^+12)] := v16;
    v17 := D.Words[D.Check(D.Frame^+8)];
    v18 := D.Words[D.Check(D.Frame^-2)];
    v19 := LongInt(Int64(v17) - (v18));
    D.Words[D.Check(D.Frame^+13)] := v19;
    v20 := D.Words[D.Check(D.Frame^+7)];
    v21 := D.Words[D.Check(D.Frame^-1)];
    v22 := LongInt(Int64(v20) - (v21));
    D.Words[D.Check(D.Frame^+14)] := v22;
    v23 := D.Words[D.Check(D.Frame^+13)];
    v24 := D.Words[D.Check(D.Frame^+15)];
    v25 := D.Words[D.Check(Int64(v24)+7)];
    v26 := D.Words[D.Check(D.Frame^-1)];
    v27 := LongInt(Int64(v25) - (v26));
    v28 := LongInt(Int64(v23) * (v27));
    v29 := D.Words[D.Check(D.Frame^+14)];
    v30 := D.Words[D.Check(D.Frame^+15)];
    v31 := D.Words[D.Check(Int64(v30)+5)];
    v32 := D.Words[D.Check(D.Frame^-2)];
    v33 := LongInt(Int64(v31) - (v32));
    v34 := LongInt(Int64(v29) * (v33));
    v35 := LongInt(Int64(v28) - (v34));
    v36 := Ord(v35 >= 0);
    v37 := D.Words[D.Check(D.Frame^+13)];
    v38 := D.Words[D.Check(D.Frame^+15)];
    v39 := D.Words[D.Check(Int64(v38)+8)];
    v40 := D.Words[D.Check(D.Frame^-1)];
    v41 := LongInt(Int64(v39) - (v40));
    v42 := LongInt(Int64(v37) * (v41));
    v43 := D.Words[D.Check(D.Frame^+14)];
    v44 := D.Words[D.Check(D.Frame^+15)];
    v45 := D.Words[D.Check(Int64(v44)+6)];
    v46 := D.Words[D.Check(D.Frame^-2)];
    v47 := LongInt(Int64(v45) - (v46));
    v48 := LongInt(Int64(v43) * (v47));
    v49 := LongInt(Int64(v42) - (v48));
    v50 := Ord(v49 >= 0);
    v51 := Ord(v36 <> v50);
    if v51=0 then begin D.ResultWord(0); begin D.Step(2724); goto B2724 end end else begin D.Step(2691); goto B2691 end;
  B2691:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^-1)];
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := LongInt(Int64(v2) - (v4));
    v6 := LongInt(Int64(v1) * (v5));
    v7 := D.Words[D.Check(D.Frame^+12)];
    v8 := D.Words[D.Check(D.Frame^-2)];
    v9 := D.Words[D.Check(D.Frame^+15)];
    v10 := D.Words[D.Check(Int64(v9)+5)];
    v11 := LongInt(Int64(v8) - (v10));
    v12 := LongInt(Int64(v7) * (v11));
    v13 := LongInt(Int64(v6) - (v12));
    v14 := Ord(v13 >= 0);
    v15 := D.Words[D.Check(D.Frame^+11)];
    v16 := D.Words[D.Check(D.Frame^+7)];
    v17 := D.Words[D.Check(D.Frame^+15)];
    v18 := D.Words[D.Check(Int64(v17)+7)];
    v19 := LongInt(Int64(v16) - (v18));
    v20 := LongInt(Int64(v15) * (v19));
    v21 := D.Words[D.Check(D.Frame^+12)];
    v22 := D.Words[D.Check(D.Frame^+8)];
    v23 := D.Words[D.Check(D.Frame^+15)];
    v24 := D.Words[D.Check(Int64(v23)+5)];
    v25 := LongInt(Int64(v22) - (v24));
    v26 := LongInt(Int64(v21) * (v25));
    v27 := LongInt(Int64(v20) - (v26));
    v28 := Ord(v27 >= 0);
    v29 := Ord(v14 <> v28);
    D.ResultWord(v29);
    begin D.Step(2724); goto B2724 end;
  B2724:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(2798); goto B2798 end end else begin D.Step(2726); goto B2726 end;
  B2726:
    v1 := D.Words[D.Check(D.Frame^-2)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^-1)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+15)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := D.Words[D.Check(D.Frame^+15)];
    v8 := D.Words[D.Check(Int64(v7)+7)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    PC := 2738;
    D.Enter(13,D.Frame^);
    Exit;
  B2738:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Argument();
    v3 := Ord(v2 < v1);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(2798); goto B2798 end end else begin D.Step(2744); goto B2744 end;
  B2744:
    v1 := D.Words[D.Check(D.Frame^-2)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^-1)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+15)];
    v6 := D.Words[D.Check(Int64(v5)+6)];
    v7 := D.Words[D.Check(D.Frame^+15)];
    v8 := D.Words[D.Check(Int64(v7)+8)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    PC := 2756;
    D.Enter(13,D.Frame^);
    Exit;
  B2756:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Argument();
    v3 := Ord(v2 < v1);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(2798); goto B2798 end end else begin D.Step(2762); goto B2762 end;
  B2762:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.Words[D.Check(D.Frame^+15)];
    v6 := D.Words[D.Check(Int64(v5)+6)];
    v7 := D.Words[D.Check(D.Frame^+15)];
    v8 := D.Words[D.Check(Int64(v7)+8)];
    v9 := D.Words[D.Check(D.Frame^-2)];
    v10 := D.Words[D.Check(D.Frame^-1)];
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    PC := 2776;
    D.Enter(13,D.Frame^);
    Exit;
  B2776:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Argument();
    v3 := Ord(v2 < v1);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(2798); goto B2798 end end else begin D.Step(2782); goto B2782 end;
  B2782:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.Words[D.Check(D.Frame^+15)];
    v6 := D.Words[D.Check(Int64(v5)+6)];
    v7 := D.Words[D.Check(D.Frame^+15)];
    v8 := D.Words[D.Check(Int64(v7)+8)];
    v9 := D.Words[D.Check(D.Frame^+8)];
    v10 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    PC := 2794;
    D.Enter(13,D.Frame^);
    Exit;
  B2794:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Argument();
    v3 := Ord(v2 < v1);
    D.ResultWord(v3);
    begin D.Step(2798); goto B2798 end;
  B2798:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B2799, B2814, B2817, B2831, B2833, B2839, B2845, B2847, B2852, B2854, B2862, B2870, B2872, B2878, B2883, B2886, B2925, B2938, B2951, B2964, B2990, B2992, B3009, B3023, B3028, B3035, B3042, B3049, B3056, B3063, B3068, B3071, B3091, B3095, B3104, B3110, B3113, B3122, B3125, B3131, B3140, B3148;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      2799: goto B2799;
      2814: goto B2814;
      2817: goto B2817;
      2831: goto B2831;
      2833: goto B2833;
      2839: goto B2839;
      2845: goto B2845;
      2847: goto B2847;
      2852: goto B2852;
      2854: goto B2854;
      2862: goto B2862;
      2870: goto B2870;
      2872: goto B2872;
      2878: goto B2878;
      2883: goto B2883;
      2886: goto B2886;
      2925: goto B2925;
      2938: goto B2938;
      2951: goto B2951;
      2964: goto B2964;
      2990: goto B2990;
      2992: goto B2992;
      3009: goto B3009;
      3023: goto B3023;
      3028: goto B3028;
      3035: goto B3035;
      3042: goto B3042;
      3049: goto B3049;
      3056: goto B3056;
      3063: goto B3063;
      3068: goto B3068;
      3071: goto B3071;
      3091: goto B3091;
      3095: goto B3095;
      3104: goto B3104;
      3110: goto B3110;
      3113: goto B3113;
      3122: goto B3122;
      3125: goto B3125;
      3131: goto B3131;
      3140: goto B3140;
      3148: goto B3148;
    else D.Trap('invalid continuation') end;
  B2799:
    D.Reserve(11);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    D.Words[D.Check(D.Frame^+11)] := 2147483520;
    D.Words[D.Check(D.Frame^+12)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Bytes[D.ByteIndex(v3,0)];
    if v4=0 then begin D.Step(2817); goto B2817 end else begin D.Step(2814); goto B2814 end;
  B2814:
    D.Trap('TRAP 72');
    Exit;
  B2817:
    D.Words[D.Global(26)] := 0;
    D.Words[D.Global(27)] := 1;
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := D.Words[D.Check(Int64(v3)+20)];
    D.ResultWord(v1);
    D.ResultWord(v4);
    PC := 2831;
    D.Invoke(D.Target(5),1);
    Exit;
  B2831:
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(2833); goto B2833 end;
  B2833:
    v1 := D.ExternalWord(D.Target(5),10);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2847); goto B2847 end else begin D.Step(2839); goto B2839 end;
  B2839:
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],1);
    PC := 2845;
    D.Invoke(D.Target(5),2);
    Exit;
  B2845:
    begin D.Step(2833); goto B2833 end;
  B2847:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <= 1);
    if v2=0 then begin D.Step(2854); goto B2854 end else begin D.Step(2852); goto B2852 end;
  B2852:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B2854:
    v1 := D.Global(25);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v2) * (11));
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 2862;
    D.Invoke(D.Target(8),4);
    Exit;
  B2862:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := D.Words[D.Check(Int64(v3)+20)];
    D.ResultWord(v1);
    D.ResultWord(v4);
    PC := 2870;
    D.Invoke(D.Target(5),1);
    Exit;
  B2870:
    D.Words[D.Check(D.Frame^+9)] := 0;
    begin D.Step(2872); goto B2872 end;
  B2872:
    v1 := D.ExternalWord(D.Target(5),10);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2992); goto B2992 end else begin D.Step(2878); goto B2878 end;
  B2878:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(2886); goto B2886 end else begin D.Step(2883); goto B2883 end;
  B2883:
    D.Trap('TRAP 72');
    Exit;
  B2886:
    v1 := D.Words[D.Global(25)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Check(Int64(v1)+Int64(v2)*11);
    D.Words[D.Check(D.Frame^+13)] := v3;
    v4 := D.ExternalWord(D.Target(5),2);
    D.Words[D.Check(Int64(v3)+5)] := v4;
    v5 := D.Words[D.Check(D.Frame^+13)];
    v6 := D.ExternalWord(D.Target(5),3);
    D.Words[D.Check(Int64(v5)+6)] := v6;
    v7 := D.Words[D.Check(D.Frame^+13)];
    v8 := D.ExternalWord(D.Target(5),4);
    D.Words[D.Check(Int64(v7)+7)] := v8;
    v9 := D.Words[D.Check(D.Frame^+13)];
    v10 := D.ExternalWord(D.Target(5),5);
    D.Words[D.Check(Int64(v9)+8)] := v10;
    v11 := D.Words[D.Check(D.Frame^+13)];
    v12 := D.ExternalWord(D.Target(5),6);
    D.Words[D.Check(Int64(v11)+9)] := v12;
    v13 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v13);
    D.SaveValues();
    v14 := D.Words[D.Check(D.Frame^+13)];
    v15 := D.Words[D.Check(Int64(v14)+5)];
    v16 := D.Words[D.Check(D.Frame^+13)];
    v17 := D.Words[D.Check(Int64(v16)+6)];
    D.ResultWord(v15);
    D.ResultWord(v17);
    PC := 2925;
    D.Enter(19,D.Frame^);
    Exit;
  B2925:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    v4 := D.Argument();
    v5 := LongInt(Int64(v4) - (v3));
    v6 := D.Argument();
    D.Words[D.Check(Int64(v6)+0)] := v5;
    v7 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v7);
    D.SaveValues();
    v8 := D.Words[D.Check(D.Frame^+13)];
    v9 := D.Words[D.Check(Int64(v8)+5)];
    v10 := D.Words[D.Check(D.Frame^+13)];
    v11 := D.Words[D.Check(Int64(v10)+6)];
    D.ResultWord(v9);
    D.ResultWord(v11);
    PC := 2938;
    D.Enter(20,D.Frame^);
    Exit;
  B2938:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    v4 := D.Argument();
    v5 := LongInt(Int64(v4) + (v3));
    v6 := D.Argument();
    D.Words[D.Check(Int64(v6)+2)] := v5;
    v7 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v7);
    D.SaveValues();
    v8 := D.Words[D.Check(D.Frame^+13)];
    v9 := D.Words[D.Check(Int64(v8)+7)];
    v10 := D.Words[D.Check(D.Frame^+13)];
    v11 := D.Words[D.Check(Int64(v10)+8)];
    D.ResultWord(v9);
    D.ResultWord(v11);
    PC := 2951;
    D.Enter(19,D.Frame^);
    Exit;
  B2951:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    v4 := D.Argument();
    v5 := LongInt(Int64(v4) - (v3));
    v6 := D.Argument();
    D.Words[D.Check(Int64(v6)+1)] := v5;
    v7 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v7);
    D.SaveValues();
    v8 := D.Words[D.Check(D.Frame^+13)];
    v9 := D.Words[D.Check(Int64(v8)+7)];
    v10 := D.Words[D.Check(D.Frame^+13)];
    v11 := D.Words[D.Check(Int64(v10)+8)];
    D.ResultWord(v9);
    D.ResultWord(v11);
    PC := 2964;
    D.Enter(20,D.Frame^);
    Exit;
  B2964:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    v4 := D.Argument();
    v5 := LongInt(Int64(v4) + (v3));
    v6 := D.Argument();
    D.Words[D.Check(Int64(v6)+3)] := v5;
    v7 := D.Words[D.Check(D.Frame^+13)];
    v8 := D.ExternalWord(D.Target(5),8);
    D.Words[D.Check(Int64(v7)+10)] := v8;
    v9 := D.Words[D.Check(D.Frame^+13)];
    v10 := D.Words[D.Global(27)];
    D.Words[D.Check(Int64(v9)+4)] := v10;
    v11 := D.Global(27);
    Inc(D.Words[D.Check(v11)],1);
    v12 := D.Global(26);
    Inc(D.Words[D.Check(v12)],1);
    v13 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v13)],1);
    PC := 2990;
    D.Invoke(D.Target(5),2);
    Exit;
  B2990:
    begin D.Step(2872); goto B2872 end;
  B2992:
    v1 := D.Words[D.Global(25)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Check(Int64(v1)+Int64(v2)*11);
    D.Words[D.Check(D.Frame^+12)] := v3;
    D.Words[D.Check(D.Frame^+9)] := 0;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := LongInt(Int64(v4) - (1));
    D.Words[D.Check(D.Frame^+13)] := v5;
    v6 := Ord(v5 >= 0);
    if v6=0 then begin D.Step(3140); goto B3140 end else begin D.Step(3009); goto B3009 end;
  B3009:
    v1 := D.Words[D.Global(25)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Check(Int64(v1)+Int64(v2)*11);
    D.Words[D.Check(D.Frame^+14)] := v3;
    v4 := D.Words[D.Global(25)];
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := LongInt(Int64(v5) + (1));
    v7 := D.Check(Int64(v4)+Int64(v6)*11);
    D.Words[D.Check(D.Frame^+10)] := v7;
    begin D.Step(3023); goto B3023 end;
  B3023:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(3131); goto B3131 end else begin D.Step(3028); goto B3028 end;
  B3028:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := Ord(v2 <> v4);
    if v5=0 then begin D.Step(3125); goto B3125 end else begin D.Step(3035); goto B3035 end;
  B3035:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(Int64(v3)+10)];
    v5 := v2 and (v4);
    if v5=0 then begin D.Step(3125); goto B3125 end else begin D.Step(3042); goto B3042 end;
  B3042:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := Ord(v2 >= v4);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(3068); goto B3068 end end else begin D.Step(3049); goto B3049 end;
  B3049:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := Ord(v2 >= v4);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(3068); goto B3068 end end else begin D.Step(3056); goto B3056 end;
  B3056:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := Ord(v2 >= v4);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(3068); goto B3068 end end else begin D.Step(3063); goto B3063 end;
  B3063:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := Ord(v2 >= v4);
    D.ResultWord(v5);
    begin D.Step(3068); goto B3068 end;
  B3068:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3125); goto B3125 end else begin D.Step(3071); goto B3071 end;
  B3071:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+14)];
    v5 := D.Words[D.Check(Int64(v4)+7)];
    D.Words[D.Check(Int64(v1)+1)] := v5;
    v6 := D.Words[D.Check(D.Frame^+14)];
    v7 := D.Words[D.Check(Int64(v6)+6)];
    v8 := D.Words[D.Check(D.Frame^+14)];
    v9 := D.Words[D.Check(Int64(v8)+8)];
    v10 := D.Words[D.Check(D.Frame^+14)];
    v11 := D.Words[D.Check(Int64(v10)+9)];
    v12 := D.Words[D.Check(D.Frame^+14)];
    v13 := D.Words[D.Check(Int64(v12)+10)];
    v14 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v7);
    D.ResultWord(v9);
    D.ResultWord(v11);
    D.ResultWord(v13);
    D.ResultWord(v14);
    PC := 3091;
    D.Enter(21,D.Frame^);
    Exit;
  B3091:
    D.Release(2);
    v1 := D.Argument();
    if v1=0 then begin D.Step(3125); goto B3125 end else begin D.Step(3095); goto B3095 end;
  B3095:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := D.Words[D.Global(25)];
    D.Words[D.Check(D.Frame^+11)] := v5;
    begin D.Step(3104); goto B3104 end;
  B3104:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(3113); goto B3113 end else begin D.Step(3110); goto B3110 end;
  B3110:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+4)] := v2;
    begin D.Step(3113); goto B3113 end;
  B3113:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := LongInt(Int64(v1) + (11));
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := Ord(v2 >= v3);
    if v4=0 then begin D.Step(3104); goto B3104 end else begin D.Step(3122); goto B3122 end;
  B3122:
    v1 := D.Global(26);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(3125); goto B3125 end;
  B3125:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(v1) + (11));
    D.Words[D.Check(D.Frame^+10)] := v2;
    begin D.Step(3023); goto B3023 end;
  B3131:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(3009); goto B3009 end else begin D.Step(3140); goto B3140 end;
  B3140:
    v1 := D.Global(25);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v2) * (11));
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 3148;
    D.Invoke(D.Target(8),5);
    Exit;
  B3148:
    v1 := D.Words[D.Global(26)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B3151;
  begin
    case PC of
      3151: goto B3151;
    else D.Trap('invalid continuation') end;
  B3151:
    D.Words[D.Global(6)] := 2147483520;
    D.Words[D.Global(9)] := 2147483520;
    D.Words[D.Global(24)] := 2147483520;
    D.Words[D.Global(25)] := 2147483520;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    88..100: Routine1;
    101..109: Routine2;
    110..145: Routine5;
    146..230: Routine3;
    232..303: Routine4;
    305..383: Routine13;
    419..653: Routine15;
    655..801: Routine16;
    802..874: Routine11;
    875..958: Routine14;
    970..991: Routine17;
    992..1467: Routine6;
    1469..2005: Routine7;
    2006..2292: Routine8;
    2294..2469: Routine9;
    2470..2526: Routine18;
    2528..2589: Routine10;
    2590..2601: Routine19;
    2603..2614: Routine20;
    2616..2798: Routine21;
    2799..3148: Routine12;
    3151..3151: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

unit ExAot810_lr;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from game/lr.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init810(var Image: TCodeModule);
procedure Run810(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init810(var Image: TCodeModule);
  const DataBytes: array[0..1043] of Byte = (
    108,114,0,0,81,1,0,0,16,1,0,0,25,1,0,0,34,1,0,0,43,1,0,0,52,1,0,0,81,1,0,0,
    61,1,0,0,94,2,0,0,94,2,0,0,52,2,0,0,73,2,0,0,106,2,0,0,9,2,0,0,9,2,0,0,
    207,1,0,0,236,1,0,0,21,2,0,0,39,40,41,42,43,44,45,46,78,79,0,0,96,112,97,113,98,114,99,115,
    100,116,101,117,12,60,61,0,63,63,62,0,245,32,242,32,239,32,247,32,229,32,238,32,248,32,32,32,37,100,0,0,
    32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,37,100,0,0,243,239,226,229,242,233,32,254,229,237,239,228,
    225,238,254,233,235,233,0,0,108,114,46,98,109,102,0,0,114,0,0,0,37,99,0,0,108,114,46,100,97,116,0,0,
    114,0,0,0,224,10,0,0,216,10,0,0,149,10,0,0,182,10,0,0,140,11,0,0,6,11,0,0,72,11,0,0,
    28,15,0,0,40,15,0,0,4,15,0,0,16,15,0,0,52,15,0,0,235,16,0,0,240,16,0,0,245,16,0,0,
    250,16,0,0,72,17,0,0,72,17,0,0,83,17,0,0,83,17,0,0,188,17,0,0,194,17,0,0,200,17,0,0,
    206,17,0,0,74,20,0,0,115,20,0,0,115,20,0,0,115,20,0,0,115,20,0,0,115,20,0,0,115,20,0,0,
    115,20,0,0,115,20,0,0,115,20,0,0,115,20,0,0,115,20,0,0,115,20,0,0,115,20,0,0,115,20,0,0,
    115,20,0,0,115,20,0,0,115,20,0,0,115,20,0,0,115,20,0,0,115,20,0,0,115,20,0,0,115,20,0,0,
    115,20,0,0,115,20,0,0,108,20,0,0,115,20,0,0,115,20,0,0,115,20,0,0,115,20,0,0,115,20,0,0,
    115,20,0,0,115,20,0,0,115,20,0,0,115,20,0,0,115,20,0,0,115,20,0,0,115,20,0,0,115,20,0,0,
    115,20,0,0,115,20,0,0,84,20,0,0,115,20,0,0,96,20,0,0,115,20,0,0,115,20,0,0,115,20,0,0,
    115,20,0,0,59,20,0,0,115,20,0,0,64,20,0,0,115,20,0,0,69,20,0,0,74,20,0,0,54,20,0,0,
    79,20,0,0,115,20,0,0,115,20,0,0,115,20,0,0,115,20,0,0,115,20,0,0,115,20,0,0,115,20,0,0,
    115,20,0,0,115,20,0,0,115,20,0,0,115,20,0,0,115,20,0,0,115,20,0,0,115,20,0,0,115,20,0,0,
    115,20,0,0,115,20,0,0,115,20,0,0,115,20,0,0,115,20,0,0,115,20,0,0,115,20,0,0,115,20,0,0,
    115,20,0,0,109,20,0,0,115,20,0,0,115,20,0,0,115,20,0,0,115,20,0,0,115,20,0,0,115,20,0,0,
    115,20,0,0,115,20,0,0,115,20,0,0,115,20,0,0,115,20,0,0,115,20,0,0,115,20,0,0,115,20,0,0,
    115,20,0,0,115,20,0,0,115,20,0,0,115,20,0,0,115,20,0,0,115,20,0,0,115,20,0,0,115,20,0,0,
    115,20,0,0,115,20,0,0,115,20,0,0,115,20,0,0,115,20,0,0,115,20,0,0,115,20,0,0,115,20,0,0,
    115,20,0,0,109,20,0,0,115,20,0,0,115,20,0,0,115,20,0,0,115,20,0,0,115,20,0,0,115,20,0,0,
    115,20,0,0,115,20,0,0,115,20,0,0,115,20,0,0,115,20,0,0,115,20,0,0,115,20,0,0,54,20,0,0,
    59,20,0,0,69,20,0,0,64,20,0,0,79,20,0,0,79,20,0,0,74,20,0,0,74,20,0,0,79,20,0,0,
    74,20,0,0,108,101,118,101,108,0,0,0,157,20,0,0,144,0,0,0,184,0,0,0,193,0,0,0,213,0,0,0,
    82,1,0,0,246,2,0,0,80,4,0,0,118,4,0,0,220,4,0,0,183,4,0,0,180,5,0,0,9,7,0,0,
    59,7,0,0,101,8,0,0,108,8,0,0,252,8,0,0,161,8,0,0,208,9,0,0,249,9,0,0,55,10,0,0,
    146,11,0,0,164,12,0,0,190,12,0,0,80,13,0,0,66,15,0,0,233,15,0,0,215,15,0,0,73,16,0,0,
    227,17,0,0,217,16,0,0,54,17,0,0,2,17,0,0,99,17,0,0,173,19,0,0,243,19,0,0,20,0,0,0,
    160,1,0,0,18,0,0,0,0,35,0,0,13,0,0,0,48,0,0,0,11,0,0,0,48,0,0,0,9,0,0,0,
    48,0,0,0,8,0,0,0,8,0,0,0,5,0,0,0,160,1,0,0);

  begin with Image do begin
    Name := 'lr'; Path := Name+'.pas';
    Pool := 211; Procs := 36; Code := Procs;
    Multi := 7; Extra := 9944;
    Globals := 30; SetLength(Imports,6);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 37;
    Imports[1].Target := 270;
    Imports[2].Target := 45;
    Imports[3].Target := 36;
    Imports[4].Target := 6;
    Imports[5].Target := 43;
  end end;

procedure Run810(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B144, B155, B161, B172, B178;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      144: goto B144;
      155: goto B155;
      161: goto B161;
      172: goto B172;
      178: goto B178;
    else D.Trap('invalid continuation') end;
  B144:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(3)];
    v3 := LongInt(Int64(v1) + (v2));
    D.Words[D.Global(4)] := v3;
    v4 := Ord(v3 > 32767);
    if v4=0 then begin D.Step(161); goto B161 end else begin D.Step(155); goto B155 end;
  B155:
    v1 := D.Global(4);
    Dec(D.Words[D.Check(v1)],32768);
    begin D.Step(161); goto B161 end;
  B161:
    v1 := D.Words[D.Global(4)];
    v2 := LongInt(Int64(v1) + (v1));
    D.Words[D.Global(4)] := v2;
    v3 := Ord(v2 > 32767);
    if v3=0 then begin D.Step(178); goto B178 end else begin D.Step(172); goto B172 end;
  B172:
    v1 := D.Global(4);
    Dec(D.Words[D.Check(v1)],32767);
    begin D.Step(178); goto B178 end;
  B178:
    v1 := D.Words[D.Global(3)];
    D.Words[D.Global(2)] := v1;
    v2 := D.Words[D.Global(4)];
    D.Words[D.Global(3)] := v2;
    v3 := D.Words[D.Global(4)];
    D.ResultWord(v3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B184;
  begin
    case PC of
      184: goto B184;
    else D.Trap('invalid continuation') end;
  B184:
    D.Words[D.Global(2)] := 30000;
    D.Words[D.Global(3)] := 17000;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B193, B212;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      193: goto B193;
      212: goto B212;
    else D.Trap('invalid continuation') end;
  B193:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Global(18)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    if (v7<0) or (v7>255) then D.Trap('range');
    v8 := D.Check(Int64(v6)+Int64(v7)*35);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v8);
    PC := 212;
    D.Invoke(D.Target(5),18);
    Exit;
  B212:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B213, B252, B258, B262, B268, B271, B272, B276, B280, B281, B285, B289, B290, B294, B298, B299, B303, B307, B308, B312, B316, B317, B321, B326, B330, B335, B336, B337;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19: LongInt;
  begin
    case PC of
      213: goto B213;
      252: goto B252;
      258: goto B258;
      262: goto B262;
      268: goto B268;
      271: goto B271;
      272: goto B272;
      276: goto B276;
      280: goto B280;
      281: goto B281;
      285: goto B285;
      289: goto B289;
      290: goto B290;
      294: goto B294;
      298: goto B298;
      299: goto B299;
      303: goto B303;
      307: goto B307;
      308: goto B308;
      312: goto B312;
      316: goto B316;
      317: goto B317;
      321: goto B321;
      326: goto B326;
      330: goto B330;
      335: goto B335;
      336: goto B336;
      337: goto B337;
    else D.Trap('invalid continuation') end;
  B213:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Pool()+1;
    D.Words[D.Check(D.Frame^+10)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Global(6)];
    v7 := LongInt(Int64(v5) * (v6));
    v8 := LongInt(Int64(70) + (v7));
    D.Words[D.Check(D.Frame^+7)] := v8;
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Global(7)];
    v11 := LongInt(Int64(v9) * (v10));
    v12 := LongInt(Int64(220) - (v11));
    D.Words[D.Check(D.Frame^+8)] := v12;
    v13 := D.Words[D.Global(5)];
    v14 := D.Words[D.Check(D.Frame^+6)];
    if (v14<0) or (v14>25) then D.Trap('range');
    v15 := LongInt(Cardinal(v14) shl (4 and 31));
    v16 := LongInt(Int64(v13) + (v15));
    v17 := D.Words[D.Check(D.Frame^+5)];
    if (v17<0) or (v17>15) then D.Trap('range');
    v18 := D.Words[D.Check(Int64(v16)+(v17))];
    D.Words[D.Check(D.Frame^+9)] := v18;
    v19 := D.Words[D.Check(D.Frame^+4)];
    if v19=0 then begin D.Step(258); goto B258 end else begin D.Step(252); goto B252 end;
  B252:
    D.Words[D.ExternalAddress(D.Target(5),2)] := 1;
    begin D.Step(262); goto B262 end;
  B258:
    D.Words[D.ExternalAddress(D.Target(5),2)] := 3;
    begin D.Step(262); goto B262 end;
  B262:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord((v1>=0) and (v1<=7));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(336); goto B336 end else begin D.Step(268); goto B268 end;
  B268:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B271:
    D.ReturnFrame();
    Exit;
  B272:
    D.ResultWord(1);
    PC := 276;
    D.Invoke(D.Target(5),1);
    Exit;
  B276:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(12);
    PC := 280;
    D.Enter(3,D.Frame^);
    Exit;
  B280:
    D.ReturnFrame();
    Exit;
  B281:
    D.ResultWord(1);
    PC := 285;
    D.Invoke(D.Target(5),1);
    Exit;
  B285:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(13);
    PC := 289;
    D.Enter(3,D.Frame^);
    Exit;
  B289:
    D.ReturnFrame();
    Exit;
  B290:
    D.ResultWord(0);
    PC := 294;
    D.Invoke(D.Target(5),1);
    Exit;
  B294:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(14);
    PC := 298;
    D.Enter(3,D.Frame^);
    Exit;
  B298:
    D.ReturnFrame();
    Exit;
  B299:
    D.ResultWord(0);
    PC := 303;
    D.Invoke(D.Target(5),1);
    Exit;
  B303:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(15);
    PC := 307;
    D.Enter(3,D.Frame^);
    Exit;
  B307:
    D.ReturnFrame();
    Exit;
  B308:
    D.ResultWord(1);
    PC := 312;
    D.Invoke(D.Target(5),1);
    Exit;
  B312:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(12);
    PC := 316;
    D.Enter(3,D.Frame^);
    Exit;
  B316:
    D.ReturnFrame();
    Exit;
  B317:
    D.ResultWord(0);
    PC := 321;
    D.Invoke(D.Target(5),1);
    Exit;
  B321:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(28);
    PC := 326;
    D.Enter(3,D.Frame^);
    Exit;
  B326:
    D.ResultWord(1);
    PC := 330;
    D.Invoke(D.Target(5),1);
    Exit;
  B330:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(29);
    PC := 335;
    D.Enter(3,D.Frame^);
    Exit;
  B335:
    D.ReturnFrame();
    Exit;
  B336:
    v1 := D.Argument();
    begin D.Step(337); goto B337 end;
  B337:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B338, B356, B360, B365, B368, B374, B378, B450, B459, B463, B479, B484, B490, B492, B508, B513, B519, B521, B531, B533, B538, B540, B541, B547, B551, B560, B564, B572, B577, B583, B585, B593, B598, B604, B606, B616, B618, B623, B625, B626, B643, B647, B666, B669, B671, B688, B692, B693, B709, B713, B732, B735, B737, B753, B757;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39: LongInt;
  begin
    case PC of
      338: goto B338;
      356: goto B356;
      360: goto B360;
      365: goto B365;
      368: goto B368;
      374: goto B374;
      378: goto B378;
      450: goto B450;
      459: goto B459;
      463: goto B463;
      479: goto B479;
      484: goto B484;
      490: goto B490;
      492: goto B492;
      508: goto B508;
      513: goto B513;
      519: goto B519;
      521: goto B521;
      531: goto B531;
      533: goto B533;
      538: goto B538;
      540: goto B540;
      541: goto B541;
      547: goto B547;
      551: goto B551;
      560: goto B560;
      564: goto B564;
      572: goto B572;
      577: goto B577;
      583: goto B583;
      585: goto B585;
      593: goto B593;
      598: goto B598;
      604: goto B604;
      606: goto B606;
      616: goto B616;
      618: goto B618;
      623: goto B623;
      625: goto B625;
      626: goto B626;
      643: goto B643;
      647: goto B647;
      666: goto B666;
      669: goto B669;
      671: goto B671;
      688: goto B688;
      692: goto B692;
      693: goto B693;
      709: goto B709;
      713: goto B713;
      732: goto B732;
      735: goto B735;
      737: goto B737;
      753: goto B753;
      757: goto B757;
    else D.Trap('invalid continuation') end;
  B338:
    D.Reserve(14);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+9;
    D.Words[D.Check(D.Frame^+17)] := v3;
    v4 := D.Pool()+14;
    D.Words[D.Check(D.Frame^+16)] := v4;
    v5 := D.Words[D.Global(19)];
    if v5=0 then begin D.Step(365); goto B365 end else begin D.Step(356); goto B356 end;
  B356:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(365); goto B365 end else begin D.Step(360); goto B360 end;
  B360:
    D.ResultWord(2);
    D.ResultWord(0);
    PC := 365;
    D.Invoke(D.Target(1),7);
    Exit;
  B365:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(374); goto B374 end else begin D.Step(368); goto B368 end;
  B368:
    D.Words[D.ExternalAddress(D.Target(5),2)] := 1;
    begin D.Step(378); goto B378 end;
  B374:
    D.Words[D.ExternalAddress(D.Target(5),2)] := 3;
    begin D.Step(378); goto B378 end;
  B378:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+15)] := v1;
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := KronosDivide(v2,5,kdDiv);
    D.Words[D.Check(D.Frame^+11)] := v3;
    v4 := D.Words[D.Check(D.Frame^+15)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := KronosDivide(v5,6,kdDiv);
    D.Words[D.Check(D.Frame^+10)] := v6;
    v7 := D.Words[D.Check(D.Frame^+11)];
    v8 := D.Words[D.Global(7)];
    v9 := LongInt(Int64(v7) * (v8));
    v10 := LongInt(Int64(220) - (v9));
    v11 := D.Words[D.Check(D.Frame^+15)];
    v12 := D.Words[D.Check(Int64(v11)+2)];
    v13 := KronosDivide(v12,5,kdMod);
    v14 := LongInt(Int64(v13) + (v13));
    v15 := LongInt(Int64(v10) - (v14));
    D.Words[D.Check(D.Frame^+9)] := v15;
    v16 := D.Words[D.Check(D.Frame^+10)];
    v17 := D.Words[D.Global(6)];
    v18 := LongInt(Int64(v16) * (v17));
    v19 := LongInt(Int64(70) + (v18));
    v20 := D.Words[D.Check(D.Frame^+15)];
    v21 := D.Words[D.Check(Int64(v20)+1)];
    v22 := KronosDivide(v21,6,kdMod);
    v23 := LongInt(Cardinal(v22) shl (2 and 31));
    v24 := LongInt(Int64(v19) + (v23));
    D.Words[D.Check(D.Frame^+8)] := v24;
    v25 := D.Words[D.Global(5)];
    v26 := D.Words[D.Check(D.Frame^+15)];
    v27 := D.Words[D.Check(Int64(v26)+1)];
    v28 := LongInt(Int64(v27) + (3));
    v29 := KronosDivide(v28,6,kdDiv);
    if (v29<0) or (v29>25) then D.Trap('range');
    v30 := LongInt(Cardinal(v29) shl (4 and 31));
    v31 := LongInt(Int64(v25) + (v30));
    v32 := D.Words[D.Check(D.Frame^+15)];
    v33 := D.Words[D.Check(Int64(v32)+2)];
    v34 := LongInt(Int64(v33) + (3));
    v35 := KronosDivide(v34,5,kdDiv);
    if (v35<0) or (v35>15) then D.Trap('range');
    v36 := D.Words[D.Check(Int64(v31)+(v35))];
    D.Words[D.Check(D.Frame^+6)] := v36;
    v37 := D.Words[D.Check(D.Frame^+15)];
    v38 := D.Words[D.Check(Int64(v37)+1)];
    v39 := KronosDivide(v38,6,kdMod);
    D.Words[D.Check(D.Frame^+14)] := v39;
    D.ResultWord(1);
    PC := 450;
    D.Invoke(D.Target(5),1);
    Exit;
  B450:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := Ord((v3>=0) and (v3<=4));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(540); goto B540 end else begin D.Step(459); goto B459 end;
  B459:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B463:
    v1 := D.Check(D.Frame^+8);
    v2 := D.Words[D.Check(D.Frame^+15)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := v3 and (1);
    v5 := LongInt(Int64(v4) + (v4));
    Dec(D.Words[D.Check(v1)],v5);
    D.Words[D.Check(D.Frame^+7)] := 6;
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := Ord(v6 = 4);
    if v7=0 then begin D.Step(484); goto B484 end else begin D.Step(479); goto B479 end;
  B479:
    v1 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v1)],16);
    begin D.Step(484); goto B484 end;
  B484:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+14)];
    v5 := LongInt(Int64(v3) + (v4));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v5);
    PC := 490;
    D.Enter(3,D.Frame^);
    Exit;
  B490:
    begin D.Step(541); goto B541 end;
  B492:
    v1 := D.Check(D.Frame^+8);
    v2 := D.Words[D.Check(D.Frame^+15)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := v3 and (1);
    v5 := LongInt(Int64(v4) + (v4));
    Inc(D.Words[D.Check(v1)],v5);
    D.Words[D.Check(D.Frame^+7)] := 0;
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := Ord(v6 = 4);
    if v7=0 then begin D.Step(513); goto B513 end else begin D.Step(508); goto B508 end;
  B508:
    v1 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v1)],16);
    begin D.Step(513); goto B513 end;
  B513:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+14)];
    v5 := LongInt(Int64(v3) + (v4));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v5);
    PC := 519;
    D.Enter(3,D.Frame^);
    Exit;
  B519:
    begin D.Step(541); goto B541 end;
  B521:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := KronosDivide(v4,5,kdMod);
    v6 := LongInt(Int64(32) + (v5));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v6);
    PC := 531;
    D.Enter(3,D.Frame^);
    Exit;
  B531:
    begin D.Step(541); goto B541 end;
  B533:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(37);
    PC := 538;
    D.Enter(3,D.Frame^);
    Exit;
  B538:
    begin D.Step(541); goto B541 end;
  B540:
    v1 := D.Argument();
    begin D.Step(541); goto B541 end;
  B541:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 8);
    if v3=0 then begin D.Step(693); goto B693 end else begin D.Step(547); goto B547 end;
  B547:
    D.ResultWord(0);
    PC := 551;
    D.Invoke(D.Target(5),1);
    Exit;
  B551:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := Ord((v3>=0) and (v3<=4));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(625); goto B625 end else begin D.Step(560); goto B560 end;
  B560:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B564:
    D.Words[D.Check(D.Frame^+7)] := 54;
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 4);
    if v2=0 then begin D.Step(577); goto B577 end else begin D.Step(572); goto B572 end;
  B572:
    v1 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v1)],16);
    begin D.Step(577); goto B577 end;
  B577:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+14)];
    v5 := LongInt(Int64(v3) + (v4));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v5);
    PC := 583;
    D.Enter(3,D.Frame^);
    Exit;
  B583:
    begin D.Step(626); goto B626 end;
  B585:
    D.Words[D.Check(D.Frame^+7)] := 48;
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 4);
    if v2=0 then begin D.Step(598); goto B598 end else begin D.Step(593); goto B593 end;
  B593:
    v1 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v1)],16);
    begin D.Step(598); goto B598 end;
  B598:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+14)];
    v5 := LongInt(Int64(v3) + (v4));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v5);
    PC := 604;
    D.Enter(3,D.Frame^);
    Exit;
  B604:
    begin D.Step(626); goto B626 end;
  B606:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := KronosDivide(v4,5,kdMod);
    v6 := LongInt(Int64(80) + (v5));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v6);
    PC := 616;
    D.Enter(3,D.Frame^);
    Exit;
  B616:
    begin D.Step(626); goto B626 end;
  B618:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(85);
    PC := 623;
    D.Enter(3,D.Frame^);
    Exit;
  B623:
    begin D.Step(626); goto B626 end;
  B625:
    v1 := D.Argument();
    begin D.Step(626); goto B626 end;
  B626:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    if (v2<0) or (v2>25) then D.Trap('range');
    v3 := LongInt(Cardinal(v2) shl (4 and 31));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(D.Frame^+11)];
    if (v5<0) or (v5>15) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v4)+(v5))];
    v7 := Ord((Cardinal(v6)<32) and Odd(Cardinal(152) shr (v6 and 31)));
    if v7=0 then begin D.Step(647); goto B647 end else begin D.Step(643); goto B643 end;
  B643:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 647;
    D.Enter(4,D.Frame^);
    Exit;
  B647:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(v2) + (4));
    v4 := KronosDivide(v3,5,kdDiv);
    D.Words[D.Check(D.Frame^+13)] := v4;
    v5 := D.Words[D.Check(D.Frame^+15)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := LongInt(Int64(v6) + (5));
    v8 := KronosDivide(v7,6,kdDiv);
    D.Words[D.Check(D.Frame^+12)] := v8;
    v9 := D.Words[D.Check(D.Frame^+10)];
    v10 := Ord(v8 <> v9);
    if v10<>0 then begin D.ResultWord(1); begin D.Step(669); goto B669 end end else begin D.Step(666); goto B666 end;
  B666:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := Ord(v1 <> v2);
    D.ResultWord(v3);
    begin D.Step(669); goto B669 end;
  B669:
    v1 := D.Argument();
    if v1=0 then begin D.Step(692); goto B692 end else begin D.Step(671); goto B671 end;
  B671:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    if (v2<0) or (v2>25) then D.Trap('range');
    v3 := LongInt(Cardinal(v2) shl (4 and 31));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(D.Frame^+13)];
    if (v5<0) or (v5>15) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v4)+(v5))];
    v7 := Ord((Cardinal(v6)<32) and Odd(Cardinal(152) shr (v6 and 31)));
    if v7=0 then begin D.Step(692); goto B692 end else begin D.Step(688); goto B688 end;
  B688:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 692;
    D.Enter(4,D.Frame^);
    Exit;
  B692:
    D.ReturnFrame();
    Exit;
  B693:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    if (v2<0) or (v2>25) then D.Trap('range');
    v3 := LongInt(Cardinal(v2) shl (4 and 31));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(D.Frame^+11)];
    if (v5<0) or (v5>15) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v4)+(v5))];
    v7 := Ord(v6 = 7);
    if v7=0 then begin D.Step(713); goto B713 end else begin D.Step(709); goto B709 end;
  B709:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 713;
    D.Enter(4,D.Frame^);
    Exit;
  B713:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(v2) + (4));
    v4 := KronosDivide(v3,5,kdDiv);
    D.Words[D.Check(D.Frame^+13)] := v4;
    v5 := D.Words[D.Check(D.Frame^+15)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := LongInt(Int64(v6) + (5));
    v8 := KronosDivide(v7,6,kdDiv);
    D.Words[D.Check(D.Frame^+12)] := v8;
    v9 := D.Words[D.Check(D.Frame^+10)];
    v10 := Ord(v8 <> v9);
    if v10<>0 then begin D.ResultWord(1); begin D.Step(735); goto B735 end end else begin D.Step(732); goto B732 end;
  B732:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := Ord(v1 <> v2);
    D.ResultWord(v3);
    begin D.Step(735); goto B735 end;
  B735:
    v1 := D.Argument();
    if v1=0 then begin D.Step(757); goto B757 end else begin D.Step(737); goto B737 end;
  B737:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    if (v2<0) or (v2>25) then D.Trap('range');
    v3 := LongInt(Cardinal(v2) shl (4 and 31));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(D.Frame^+13)];
    if (v5<0) or (v5>15) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v4)+(v5))];
    v7 := Ord(v6 = 7);
    if v7=0 then begin D.Step(757); goto B757 end else begin D.Step(753); goto B753 end;
  B753:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 757;
    D.Enter(4,D.Frame^);
    Exit;
  B757:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B758, B765, B771, B775, B785, B788, B828, B832, B836, B842, B846, B861, B865, B882, B884, B890, B894, B909, B915, B918, B922, B939, B943, B962, B968, B972, B977, B983, B987, B1002, B1006, B1023, B1025, B1031, B1035, B1050, B1056, B1059, B1063, B1080, B1084, B1103;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25: LongInt;
  begin
    case PC of
      758: goto B758;
      765: goto B765;
      771: goto B771;
      775: goto B775;
      785: goto B785;
      788: goto B788;
      828: goto B828;
      832: goto B832;
      836: goto B836;
      842: goto B842;
      846: goto B846;
      861: goto B861;
      865: goto B865;
      882: goto B882;
      884: goto B884;
      890: goto B890;
      894: goto B894;
      909: goto B909;
      915: goto B915;
      918: goto B918;
      922: goto B922;
      939: goto B939;
      943: goto B943;
      962: goto B962;
      968: goto B968;
      972: goto B972;
      977: goto B977;
      983: goto B983;
      987: goto B987;
      1002: goto B1002;
      1006: goto B1006;
      1023: goto B1023;
      1025: goto B1025;
      1031: goto B1031;
      1035: goto B1035;
      1050: goto B1050;
      1056: goto B1056;
      1059: goto B1059;
      1063: goto B1063;
      1080: goto B1080;
      1084: goto B1084;
      1103: goto B1103;
    else D.Trap('invalid continuation') end;
  B758:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    if v3=0 then begin D.Step(771); goto B771 end else begin D.Step(765); goto B765 end;
  B765:
    D.Words[D.ExternalAddress(D.Target(5),2)] := 1;
    begin D.Step(775); goto B775 end;
  B771:
    D.Words[D.ExternalAddress(D.Target(5),2)] := 3;
    begin D.Step(775); goto B775 end;
  B775:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := Ord((Cardinal(v3)<32) and Odd(Cardinal(192) shr (v3 and 31)));
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(788); goto B788 end else begin D.Step(785); goto B785 end;
  B785:
    D.Trap('TRAP 72');
    Exit;
  B788:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := KronosDivide(v2,5,kdDiv);
    v4 := D.Words[D.Global(7)];
    v5 := LongInt(Int64(v3) * (v4));
    v6 := LongInt(Int64(220) - (v5));
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := D.Words[D.Check(Int64(v7)+2)];
    v9 := KronosDivide(v8,5,kdMod);
    v10 := LongInt(Int64(v9) + (v9));
    v11 := LongInt(Int64(v6) - (v10));
    D.Words[D.Check(D.Frame^+8)] := v11;
    v12 := D.Words[D.Check(D.Frame^+9)];
    v13 := D.Words[D.Check(Int64(v12)+1)];
    v14 := KronosDivide(v13,6,kdDiv);
    v15 := D.Words[D.Global(6)];
    v16 := LongInt(Int64(v14) * (v15));
    v17 := LongInt(Int64(70) + (v16));
    v18 := D.Words[D.Check(D.Frame^+9)];
    v19 := D.Words[D.Check(Int64(v18)+1)];
    v20 := KronosDivide(v19,6,kdMod);
    v21 := LongInt(Cardinal(v20) shl (2 and 31));
    v22 := LongInt(Int64(v17) + (v21));
    D.Words[D.Check(D.Frame^+7)] := v22;
    v23 := D.Words[D.Check(D.Frame^+9)];
    v24 := D.Words[D.Check(Int64(v23)+3)];
    v25 := Ord(v24 = 7);
    if v25=0 then begin D.Step(962); goto B962 end else begin D.Step(828); goto B828 end;
  B828:
    D.ResultWord(1);
    PC := 832;
    D.Invoke(D.Target(5),1);
    Exit;
  B832:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 836;
    D.Enter(3,D.Frame^);
    Exit;
  B836:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 < 2);
    if v3=0 then begin D.Step(884); goto B884 end else begin D.Step(842); goto B842 end;
  B842:
    D.ResultWord(0);
    PC := 846;
    D.Invoke(D.Target(5),1);
    Exit;
  B846:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Global(6)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Pool()+19;
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := D.Words[D.Check(Int64(v6)+5)];
    v8 := LongInt(Int64(v7) + (v7));
    if (v8<0) or (v8>3) then D.Trap('range');
    v9 := D.Bytes[D.ByteIndex(v5,v8)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v9);
    PC := 861;
    D.Enter(3,D.Frame^);
    Exit;
  B861:
    D.ResultWord(1);
    PC := 865;
    D.Invoke(D.Target(5),1);
    Exit;
  B865:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Global(6)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Pool()+19;
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := D.Words[D.Check(Int64(v6)+5)];
    v8 := LongInt(Int64(v7) + (v7));
    v9 := LongInt(Int64(v8) + (1));
    if (v9<0) or (v9>3) then D.Trap('range');
    v10 := D.Bytes[D.ByteIndex(v5,v9)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v10);
    PC := 882;
    D.Enter(3,D.Frame^);
    Exit;
  B882:
    begin D.Step(909); goto B909 end;
  B884:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 < 4);
    if v3=0 then begin D.Step(909); goto B909 end else begin D.Step(890); goto B890 end;
  B890:
    D.ResultWord(1);
    PC := 894;
    D.Invoke(D.Target(5),1);
    Exit;
  B894:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Global(6)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Pool()+21;
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := D.Words[D.Check(Int64(v6)+5)];
    v8 := LongInt(Int64(v7) - (2));
    if (v8<0) or (v8>1) then D.Trap('range');
    v9 := D.Bytes[D.ByteIndex(v5,v8)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v9);
    PC := 909;
    D.Enter(3,D.Frame^);
    Exit;
  B909:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 >= 6);
    if v3=0 then begin D.Step(918); goto B918 end else begin D.Step(915); goto B915 end;
  B915:
    D.Trap('TRAP 72');
    Exit;
  B918:
    D.ResultWord(0);
    PC := 922;
    D.Invoke(D.Target(5),1);
    Exit;
  B922:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Global(6)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Global(7)];
    v6 := LongInt(Int64(v4) - (v5));
    v7 := D.Pool()+22;
    v8 := D.Words[D.Check(D.Frame^+9)];
    v9 := D.Words[D.Check(Int64(v8)+5)];
    v10 := LongInt(Int64(v9) + (v9));
    if (v10<0) or (v10>11) then D.Trap('range');
    v11 := D.Bytes[D.ByteIndex(v7,v10)];
    D.ResultWord(v3);
    D.ResultWord(v6);
    D.ResultWord(v11);
    PC := 939;
    D.Enter(3,D.Frame^);
    Exit;
  B939:
    D.ResultWord(1);
    PC := 943;
    D.Invoke(D.Target(5),1);
    Exit;
  B943:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Global(6)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Global(7)];
    v6 := LongInt(Int64(v4) - (v5));
    v7 := D.Pool()+22;
    v8 := D.Words[D.Check(D.Frame^+9)];
    v9 := D.Words[D.Check(Int64(v8)+5)];
    v10 := LongInt(Int64(v9) + (v9));
    v11 := LongInt(Int64(v10) + (1));
    if (v11<0) or (v11>11) then D.Trap('range');
    v12 := D.Bytes[D.ByteIndex(v7,v11)];
    D.ResultWord(v3);
    D.ResultWord(v6);
    D.ResultWord(v12);
    PC := 962;
    D.Enter(3,D.Frame^);
    Exit;
  B962:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Ord(v2 = 6);
    if v3=0 then begin D.Step(1103); goto B1103 end else begin D.Step(968); goto B968 end;
  B968:
    D.ResultWord(1);
    PC := 972;
    D.Invoke(D.Target(5),1);
    Exit;
  B972:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(16);
    PC := 977;
    D.Enter(3,D.Frame^);
    Exit;
  B977:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 < 2);
    if v3=0 then begin D.Step(1025); goto B1025 end else begin D.Step(983); goto B983 end;
  B983:
    D.ResultWord(0);
    PC := 987;
    D.Invoke(D.Target(5),1);
    Exit;
  B987:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Global(6)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Pool()+20;
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := D.Words[D.Check(Int64(v6)+5)];
    v8 := LongInt(Int64(v7) + (v7));
    if (v8<0) or (v8>3) then D.Trap('range');
    v9 := D.Bytes[D.ByteIndex(v5,v8)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v9);
    PC := 1002;
    D.Enter(3,D.Frame^);
    Exit;
  B1002:
    D.ResultWord(1);
    PC := 1006;
    D.Invoke(D.Target(5),1);
    Exit;
  B1006:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Global(6)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Pool()+20;
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := D.Words[D.Check(Int64(v6)+5)];
    v8 := LongInt(Int64(v7) + (v7));
    v9 := LongInt(Int64(v8) + (1));
    if (v9<0) or (v9>3) then D.Trap('range');
    v10 := D.Bytes[D.ByteIndex(v5,v9)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v10);
    PC := 1023;
    D.Enter(3,D.Frame^);
    Exit;
  B1023:
    begin D.Step(1050); goto B1050 end;
  B1025:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 < 4);
    if v3=0 then begin D.Step(1050); goto B1050 end else begin D.Step(1031); goto B1031 end;
  B1031:
    D.ResultWord(1);
    PC := 1035;
    D.Invoke(D.Target(5),1);
    Exit;
  B1035:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Global(6)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Pool()+21;
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := D.Words[D.Check(Int64(v6)+5)];
    v8 := LongInt(Int64(v7) - (2));
    if (v8<0) or (v8>1) then D.Trap('range');
    v9 := D.Bytes[D.ByteIndex(v5,v8)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v9);
    PC := 1050;
    D.Enter(3,D.Frame^);
    Exit;
  B1050:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 >= 6);
    if v3=0 then begin D.Step(1059); goto B1059 end else begin D.Step(1056); goto B1056 end;
  B1056:
    D.Trap('TRAP 72');
    Exit;
  B1059:
    D.ResultWord(0);
    PC := 1063;
    D.Invoke(D.Target(5),1);
    Exit;
  B1063:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Global(6)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Global(7)];
    v6 := LongInt(Int64(v4) - (v5));
    v7 := D.Pool()+22;
    v8 := D.Words[D.Check(D.Frame^+9)];
    v9 := D.Words[D.Check(Int64(v8)+5)];
    v10 := LongInt(Int64(v9) + (v9));
    if (v10<0) or (v10>11) then D.Trap('range');
    v11 := D.Bytes[D.ByteIndex(v7,v10)];
    D.ResultWord(v3);
    D.ResultWord(v6);
    D.ResultWord(v11);
    PC := 1080;
    D.Enter(3,D.Frame^);
    Exit;
  B1080:
    D.ResultWord(1);
    PC := 1084;
    D.Invoke(D.Target(5),1);
    Exit;
  B1084:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Global(6)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Global(7)];
    v6 := LongInt(Int64(v4) - (v5));
    v7 := D.Pool()+22;
    v8 := D.Words[D.Check(D.Frame^+9)];
    v9 := D.Words[D.Check(Int64(v8)+5)];
    v10 := LongInt(Int64(v9) + (v9));
    v11 := LongInt(Int64(v10) + (1));
    if (v11<0) or (v11>11) then D.Trap('range');
    v12 := D.Bytes[D.ByteIndex(v7,v11)];
    D.ResultWord(v3);
    D.ResultWord(v6);
    D.ResultWord(v12);
    PC := 1103;
    D.Enter(3,D.Frame^);
    Exit;
  B1103:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B1104, B1131, B1141;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      1104: goto B1104;
      1131: goto B1131;
      1141: goto B1141;
    else D.Trap('invalid continuation') end;
  B1104:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Global(6)];
    v6 := LongInt(Int64(v4) * (v5));
    v7 := LongInt(Int64(70) + (v6));
    D.Words[D.Check(D.Frame^+7)] := v7;
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Global(7)];
    v10 := LongInt(Int64(v8) * (v9));
    v11 := LongInt(Int64(220) - (v10));
    D.Words[D.Check(D.Frame^+8)] := v11;
    D.Words[D.ExternalAddress(D.Target(5),2)] := 1;
    D.ResultWord(1);
    PC := 1131;
    D.Invoke(D.Target(5),1);
    Exit;
  B1131:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Pool()+25;
    v4 := D.Words[D.Check(D.Frame^+4)];
    if (v4<0) or (v4>2) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v3,v4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v5);
    PC := 1141;
    D.Enter(3,D.Frame^);
    Exit;
  B1141:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B1142, B1168, B1174, B1178, B1182, B1192, B1196, B1206;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      1142: goto B1142;
      1168: goto B1168;
      1174: goto B1174;
      1178: goto B1178;
      1182: goto B1182;
      1192: goto B1192;
      1196: goto B1196;
      1206: goto B1206;
    else D.Trap('invalid continuation') end;
  B1142:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Global(6)];
    v6 := LongInt(Int64(v4) * (v5));
    v7 := LongInt(Int64(70) + (v6));
    D.Words[D.Check(D.Frame^+7)] := v7;
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Global(7)];
    v10 := LongInt(Int64(v8) * (v9));
    v11 := LongInt(Int64(220) - (v10));
    D.Words[D.Check(D.Frame^+8)] := v11;
    v12 := D.Words[D.Check(D.Frame^+4)];
    v13 := KronosDivide(v12,3,kdMod);
    D.Words[D.Check(D.Frame^+4)] := v13;
    if v13=0 then begin D.Step(1174); goto B1174 end else begin D.Step(1168); goto B1168 end;
  B1168:
    D.Words[D.ExternalAddress(D.Target(5),2)] := 1;
    begin D.Step(1178); goto B1178 end;
  B1174:
    D.Words[D.ExternalAddress(D.Target(5),2)] := 3;
    begin D.Step(1178); goto B1178 end;
  B1178:
    D.ResultWord(1);
    PC := 1182;
    D.Invoke(D.Target(5),1);
    Exit;
  B1182:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Pool()+26;
    v4 := D.Words[D.Check(D.Frame^+4)];
    if (v4<0) or (v4>2) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v3,v4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v5);
    PC := 1192;
    D.Enter(3,D.Frame^);
    Exit;
  B1192:
    D.ResultWord(1);
    PC := 1196;
    D.Invoke(D.Target(5),1);
    Exit;
  B1196:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Pool()+26;
    v4 := D.Words[D.Check(D.Frame^+4)];
    if (v4<0) or (v4>2) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v3,v4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v5);
    PC := 1206;
    D.Enter(3,D.Frame^);
    Exit;
  B1206:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B1207, B1215, B1219, B1228, B1234, B1243;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1207: goto B1207;
      1215: goto B1215;
      1219: goto B1219;
      1228: goto B1228;
      1234: goto B1234;
      1243: goto B1243;
    else D.Trap('invalid continuation') end;
  B1207:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 25;
    begin D.Step(1215); goto B1215 end;
  B1215:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 1219;
    D.Enter(4,D.Frame^);
    Exit;
  B1219:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1215); goto B1215 end else begin D.Step(1228); goto B1228 end;
  B1228:
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 300;
    begin D.Step(1234); goto B1234 end;
  B1234:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1234); goto B1234 end else begin D.Step(1243); goto B1243 end;
  B1243:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B1244, B1251, B1255, B1261, B1270, B1274, B1308, B1314, B1348, B1354, B1378, B1404, B1408, B1412, B1418, B1427, B1430, B1441, B1450, B1459;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      1244: goto B1244;
      1251: goto B1251;
      1255: goto B1255;
      1261: goto B1261;
      1270: goto B1270;
      1274: goto B1274;
      1308: goto B1308;
      1314: goto B1314;
      1348: goto B1348;
      1354: goto B1354;
      1378: goto B1378;
      1404: goto B1404;
      1408: goto B1408;
      1412: goto B1412;
      1418: goto B1418;
      1427: goto B1427;
      1430: goto B1430;
      1441: goto B1441;
      1450: goto B1450;
      1459: goto B1459;
    else D.Trap('invalid continuation') end;
  B1244:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+8)] := 1;
    begin D.Step(1251); goto B1251 end;
  B1251:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 1255;
    D.Invoke(D.Target(5),1);
    Exit;
  B1255:
    v1 := -(1);
    D.ResultWord(2147483520);
    D.ResultWord(v1);
    PC := 1261;
    D.Invoke(D.Target(5),2);
    Exit;
  B1261:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1251); goto B1251 end else begin D.Step(1270); goto B1270 end;
  B1270:
    D.ResultWord(1);
    PC := 1274;
    D.Invoke(D.Target(5),1);
    Exit;
  B1274:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Global(6)];
    v3 := LongInt(Int64(13) * (v2));
    v4 := LongInt(Int64(70) + (v3));
    v5 := LongInt(Int64(v4) - (60));
    D.Store(v5);
    v6 := D.Words[D.Global(7)];
    v7 := LongInt(Int64(230) + (v6));
    v8 := D.Pool()+27;
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(18);
    D.SaveValues();
    v9 := D.Words[D.Check(D.Frame^+8)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := LongInt(Int64(v10) + (1));
    D.Words[D.Check(Int64(v9)+0)] := v11;
    D.RestoreValues(v9);
    D.ResultWord(0);
    PC := 1308;
    D.Invoke(D.Target(5),13);
    Exit;
  B1308:
    D.Release(2);
    D.ResultWord(0);
    PC := 1314;
    D.Invoke(D.Target(5),1);
    Exit;
  B1314:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Global(6)];
    v3 := LongInt(Int64(13) * (v2));
    v4 := LongInt(Int64(70) + (v3));
    v5 := LongInt(Int64(v4) - (60));
    D.Store(v5);
    v6 := D.Words[D.Global(7)];
    v7 := LongInt(Int64(230) + (v6));
    v8 := D.Pool()+32;
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(18);
    D.SaveValues();
    v9 := D.Words[D.Check(D.Frame^+8)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := LongInt(Int64(v10) + (1));
    D.Words[D.Check(Int64(v9)+0)] := v11;
    D.RestoreValues(v9);
    D.ResultWord(0);
    PC := 1348;
    D.Invoke(D.Target(5),13);
    Exit;
  B1348:
    D.Release(2);
    D.ResultWord(1);
    PC := 1354;
    D.Invoke(D.Target(5),1);
    Exit;
  B1354:
    v1 := D.Words[D.Global(7)];
    v2 := LongInt(Int64(221) + (v1));
    v3 := D.Words[D.Global(6)];
    v4 := LongInt(Int64(26) * (v3));
    v5 := LongInt(Int64(70) + (v4));
    v6 := D.Words[D.Global(7)];
    v7 := LongInt(Int64(15) * (v6));
    v8 := LongInt(Int64(220) - (v7));
    v9 := LongInt(Int64(v8) - (1));
    D.ResultWord(69);
    D.ResultWord(v2);
    D.ResultWord(v5);
    D.ResultWord(v9);
    PC := 1378;
    D.Invoke(D.Target(5),8);
    Exit;
  B1378:
    v1 := D.Words[D.Global(7)];
    v2 := LongInt(Int64(224) + (v1));
    v3 := D.Words[D.Global(6)];
    v4 := LongInt(Int64(26) * (v3));
    v5 := LongInt(Int64(70) + (v4));
    v6 := LongInt(Int64(v5) + (3));
    v7 := D.Words[D.Global(7)];
    v8 := LongInt(Int64(15) * (v7));
    v9 := LongInt(Int64(220) - (v8));
    v10 := LongInt(Int64(v9) - (4));
    D.ResultWord(66);
    D.ResultWord(v2);
    D.ResultWord(v6);
    D.ResultWord(v10);
    PC := 1404;
    D.Invoke(D.Target(5),8);
    Exit;
  B1404:
    D.Words[D.Check(D.Frame^+7)] := 0;
    D.Words[D.Check(D.Frame^+8)] := 7;
    begin D.Step(1408); goto B1408 end;
  B1408:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(7) - (v1));
    D.ResultWord(v2);
    PC := 1412;
    D.Enter(10,D.Frame^);
    Exit;
  B1412:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(7) + (v1));
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v3);
    PC := 1418;
    D.Enter(10,D.Frame^);
    Exit;
  B1418:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1408); goto B1408 end else begin D.Step(1427); goto B1427 end;
  B1427:
    v1 := D.Words[D.Global(8)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 1430;
    D.Enter(5,D.Frame^);
    Exit;
  B1430:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Global(10)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(1459); goto B1459 end else begin D.Step(1441); goto B1441 end;
  B1441:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>5) then D.Trap('range');
    v3 := LongInt(Cardinal(v2) shl (3 and 31));
    v4 := LongInt(Int64(v1) + (v3));
    D.ResultWord(v4);
    D.ResultWord(1);
    PC := 1450;
    D.Enter(5,D.Frame^);
    Exit;
  B1450:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1441); goto B1441 end else begin D.Step(1459); goto B1459 end;
  B1459:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B1460, B1482, B1488, B1492, B1505, B1510, B1525, B1531, B1535, B1540, B1546, B1578, B1605, B1611, B1615, B1628, B1633, B1672, B1706, B1725, B1730, B1734, B1752, B1775, B1785, B1794;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      1460: goto B1460;
      1482: goto B1482;
      1488: goto B1488;
      1492: goto B1492;
      1505: goto B1505;
      1510: goto B1510;
      1525: goto B1525;
      1531: goto B1531;
      1535: goto B1535;
      1540: goto B1540;
      1546: goto B1546;
      1578: goto B1578;
      1605: goto B1605;
      1611: goto B1611;
      1615: goto B1615;
      1628: goto B1628;
      1633: goto B1633;
      1672: goto B1672;
      1706: goto B1706;
      1725: goto B1725;
      1730: goto B1730;
      1734: goto B1734;
      1752: goto B1752;
      1775: goto B1775;
      1785: goto B1785;
      1794: goto B1794;
    else D.Trap('invalid continuation') end;
  B1460:
    D.Reserve(16);
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v1 := -(1);
    D.Words[D.Check(D.Frame^+6)] := v1;
    D.Words[D.Check(D.Frame^+15)] := 2147483520;
    v2 := D.Check(D.Frame^+15);
    v3 := D.Pool()+42;
    v4 := D.Pool()+44;
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(6);
    D.ResultWord(v4);
    D.ResultWord(1);
    PC := 1482;
    D.Invoke(D.Target(3),1);
    Exit;
  B1482:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1492); goto B1492 end else begin D.Step(1488); goto B1488 end;
  B1488:
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B1492:
    v1 := D.Check(D.Frame^+5);
    v2 := D.Check(D.Frame^+6);
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.SaveValues();
    v4 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v4);
    PC := 1505;
    D.Invoke(D.Target(3),18);
    Exit;
  B1505:
    v1 := D.Argument();
    D.RestoreValues(v1);
    D.ResultWord(1);
    PC := 1510;
    D.Invoke(D.Target(6),3);
    Exit;
  B1510:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v3) + (4));
    v5 := SarLongInt(v4,2 and 31);
    v6 := LongInt(Int64(v5) - (1));
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := LongInt(Int64(v7) + (1));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v6);
    D.ResultWord(v8);
    PC := 1525;
    D.Invoke(D.Target(3),34);
    Exit;
  B1525:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1535); goto B1535 end else begin D.Step(1531); goto B1531 end;
  B1531:
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B1535:
    v1 := D.Check(D.Frame^+15);
    D.ResultWord(v1);
    PC := 1540;
    D.Invoke(D.Target(3),3);
    Exit;
  B1540:
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+16)] := 255;
    begin D.Step(1546); goto B1546 end;
  B1546:
    v1 := D.Words[D.Global(18)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*35);
    D.Words[D.Check(Int64(v3)+0)] := 0;
    v4 := D.Words[D.Global(18)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    if (v5<0) or (v5>255) then D.Trap('range');
    v6 := D.Check(Int64(v4)+Int64(v5)*35);
    D.Words[D.Check(Int64(v6)+1)] := 0;
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := LongInt(Int64(v7) + (1));
    D.Words[D.Check(D.Frame^+4)] := v8;
    v9 := D.Words[D.Check(D.Frame^+16)];
    v10 := Ord(v8 > v9);
    if v10=0 then begin D.Step(1546); goto B1546 end else begin D.Step(1578); goto B1578 end;
  B1578:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v3)],1);
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.Words[D.Check(D.Frame^+9)] := v5;
    v6 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v6)],1);
    v7 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v7)],1);
    D.Words[D.ExternalAddress(D.Target(5),2)] := 2;
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+16)] := 128;
    begin D.Step(1605); goto B1605 end;
  B1605:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.SaveValues();
    D.ResultWord(0);
    PC := 1611;
    D.Invoke(D.Target(1),5);
    Exit;
  B1611:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) + (v2));
    D.ResultWord(v4);
    D.SaveValues();
    PC := 1615;
    D.Enter(1,D.Frame^);
    Exit;
  B1615:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := KronosDivide(v2,100,kdMod);
    v4 := D.Argument();
    v5 := LongInt(Int64(v4) + (v3));
    v6 := KronosDivide(v5,18,kdMod);
    D.Words[D.Check(D.Frame^+10)] := v6;
    D.ResultWord(0);
    PC := 1628;
    D.Invoke(D.Target(1),5);
    Exit;
  B1628:
    v1 := D.Argument();
    v2 := v1 and (1);
    D.ResultWord(v2);
    PC := 1633;
    D.Invoke(D.Target(5),1);
    Exit;
  B1633:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+17)] := v1;
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := LongInt(Int64(v2) - (9));
    v4 := LongInt(Int64(v3) * (20));
    v5 := LongInt(Int64(400) + (v4));
    D.Store(v5);
    v6 := D.Pool()+45;
    D.ResultWord(135);
    D.ResultWord(v6);
    D.ResultWord(2);
    D.SaveValues();
    v7 := D.Words[D.Check(D.Frame^+17)];
    v8 := D.Pool()+37;
    v9 := D.Words[D.Check(D.Frame^+10)];
    if (v9<0) or (v9>18) then D.Trap('range');
    v10 := D.Bytes[D.ByteIndex(v8,v9)];
    D.Words[D.Check(Int64(v7)+0)] := v10;
    D.RestoreValues(v7);
    D.ResultWord(0);
    PC := 1672;
    D.Invoke(D.Target(5),13);
    Exit;
  B1672:
    D.Release(2);
    v1 := D.Words[D.Global(18)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*35);
    D.Words[D.Check(D.Frame^+17)] := v3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := LongInt(Int64(v4) + (v4));
    D.Words[D.Check(Int64(v3)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+17)];
    v7 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v6)+1)] := v7;
    D.Words[D.Check(D.Frame^+10)] := 0;
    v8 := D.Words[D.Check(D.Frame^+9)];
    v9 := LongInt(Int64(v8) - (1));
    D.Words[D.Check(D.Frame^+18)] := v9;
    v10 := Ord(v9 >= 0);
    if v10=0 then begin D.Step(1775); goto B1775 end else begin D.Step(1706); goto B1706 end;
  B1706:
    D.Words[D.Check(D.Frame^+12)] := 0;
    D.Words[D.Check(D.Frame^+14)] := 3;
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+13)] := v2;
    D.Words[D.Check(D.Frame^+11)] := 0;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := LongInt(Int64(v3) - (1));
    D.Words[D.Check(D.Frame^+19)] := v4;
    v5 := Ord(v4 >= 0);
    if v5=0 then begin D.Step(1752); goto B1752 end else begin D.Step(1725); goto B1725 end;
  B1725:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := v1 and (1);
    if v2=0 then begin D.Step(1734); goto B1734 end else begin D.Step(1730); goto B1730 end;
  B1730:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := v1 or (v2);
    D.Words[D.Check(D.Frame^+12)] := v3;
    begin D.Step(1734); goto B1734 end;
  B1734:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := LongInt(RorDWord(Cardinal(v1),1 and 31));
    D.Words[D.Check(D.Frame^+13)] := v2;
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := LongInt(RolDWord(Cardinal(v3),2 and 31));
    D.Words[D.Check(D.Frame^+14)] := v4;
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := LongInt(Int64(v5) + (1));
    D.Words[D.Check(D.Frame^+11)] := v6;
    v7 := D.Words[D.Check(D.Frame^+19)];
    v8 := Ord(v6 > v7);
    if v8=0 then begin D.Step(1725); goto B1725 end else begin D.Step(1752); goto B1752 end;
  B1752:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := LongInt(Int64(v1) + (3));
    v3 := D.Words[D.Check(D.Frame^+10)];
    if (v3<0) or (v3>31) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v2)+(v3))] := v4;
    v5 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v5)],1);
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := LongInt(Int64(v6) + (1));
    D.Words[D.Check(D.Frame^+10)] := v7;
    v8 := D.Words[D.Check(D.Frame^+18)];
    v9 := Ord(v7 > v8);
    if v9=0 then begin D.Step(1706); goto B1706 end else begin D.Step(1775); goto B1775 end;
  B1775:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1605); goto B1605 end else begin D.Step(1785); goto B1785 end;
  B1785:
    v1 := D.Check(D.Frame^+5);
    v2 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 1794;
    D.Invoke(D.Target(6),3);
    Exit;
  B1794:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (v1));
    D.Words[D.Global(6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Global(7)] := v3;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B1801, B1807, B1811, B1817, B1826, B1827, B1831, B1835, B1841, B1850;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1801: goto B1801;
      1807: goto B1807;
      1811: goto B1811;
      1817: goto B1817;
      1826: goto B1826;
      1827: goto B1827;
      1831: goto B1831;
      1835: goto B1835;
      1841: goto B1841;
      1850: goto B1850;
    else D.Trap('invalid continuation') end;
  B1801:
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 1;
    begin D.Step(1807); goto B1807 end;
  B1807:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1811;
    D.Invoke(D.Target(5),1);
    Exit;
  B1811:
    v1 := -(1);
    D.ResultWord(2147483520);
    D.ResultWord(v1);
    PC := 1817;
    D.Invoke(D.Target(5),2);
    Exit;
  B1817:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1807); goto B1807 end else begin D.Step(1826); goto B1826 end;
  B1826:
    PC := 1827;
    D.Enter(11,D.Frame^);
    Exit;
  B1827:
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 1;
    begin D.Step(1831); goto B1831 end;
  B1831:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1835;
    D.Invoke(D.Target(5),1);
    Exit;
  B1835:
    v1 := -(1);
    D.ResultWord(2147483520);
    D.ResultWord(v1);
    PC := 1841;
    D.Invoke(D.Target(5),2);
    Exit;
  B1841:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1831); goto B1831 end else begin D.Step(1850); goto B1850 end;
  B1850:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B1851, B1873, B1879, B1883, B1891, B1897, B1901, B1911, B1917, B1921, B1926, B1933, B1937, B1975, B1988, B1997, B2006, B2081, B2141, B2143;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27: LongInt;
  begin
    case PC of
      1851: goto B1851;
      1873: goto B1873;
      1879: goto B1879;
      1883: goto B1883;
      1891: goto B1891;
      1897: goto B1897;
      1901: goto B1901;
      1911: goto B1911;
      1917: goto B1917;
      1921: goto B1921;
      1926: goto B1926;
      1933: goto B1933;
      1937: goto B1937;
      1975: goto B1975;
      1988: goto B1988;
      1997: goto B1997;
      2006: goto B2006;
      2081: goto B2081;
      2141: goto B2141;
      2143: goto B2143;
    else D.Trap('invalid continuation') end;
  B1851:
    D.Reserve(9);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(128);
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    v3 := D.Check(D.Frame^+10);
    v4 := D.Pool()+46;
    v5 := D.Pool()+48;
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(6);
    D.ResultWord(v5);
    D.ResultWord(1);
    PC := 1873;
    D.Invoke(D.Target(3),1);
    Exit;
  B1873:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1883); goto B1883 end else begin D.Step(1879); goto B1879 end;
  B1879:
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B1883:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Cardinal(v2) shl (9 and 31));
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 1891;
    D.Invoke(D.Target(3),16);
    Exit;
  B1891:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1901); goto B1901 end else begin D.Step(1897); goto B1897 end;
  B1897:
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B1901:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(127);
    D.ResultWord(512);
    PC := 1911;
    D.Invoke(D.Target(3),34);
    Exit;
  B1911:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1921); goto B1921 end else begin D.Step(1917); goto B1917 end;
  B1917:
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B1921:
    v1 := D.Check(D.Frame^+10);
    D.ResultWord(v1);
    PC := 1926;
    D.Invoke(D.Target(3),3);
    Exit;
  B1926:
    D.Words[D.Check(D.Frame^+9)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 0;
    D.Words[D.Check(D.Frame^+11)] := 25;
    begin D.Step(1933); goto B1933 end;
  B1933:
    D.Words[D.Check(D.Frame^+8)] := 0;
    D.Words[D.Check(D.Frame^+12)] := 15;
    begin D.Step(1937); goto B1937 end;
  B1937:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>25) then D.Trap('range');
    v3 := LongInt(Cardinal(v2) shl (4 and 31));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(D.Frame^+8)];
    if (v5<0) or (v5>15) then D.Trap('range');
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^+9)];
    if (v7<0) or (v7>511) then D.Trap('range');
    v8 := D.Bytes[D.ByteIndex(v6,v7)];
    D.Words[D.Check(Int64(v4)+(v5))] := v8;
    v9 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v9)],1);
    v10 := D.Words[D.Global(5)];
    v11 := D.Words[D.Check(D.Frame^+7)];
    if (v11<0) or (v11>25) then D.Trap('range');
    v12 := LongInt(Cardinal(v11) shl (4 and 31));
    v13 := LongInt(Int64(v10) + (v12));
    v14 := D.Words[D.Check(D.Frame^+8)];
    if (v14<0) or (v14>15) then D.Trap('range');
    v15 := D.Words[D.Check(Int64(v13)+(v14))];
    v16 := Ord(v15 > 7);
    if v16=0 then begin D.Step(1988); goto B1988 end else begin D.Step(1975); goto B1975 end;
  B1975:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>25) then D.Trap('range');
    v3 := LongInt(Cardinal(v2) shl (4 and 31));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(D.Frame^+8)];
    if (v5<0) or (v5>15) then D.Trap('range');
    D.Words[D.Check(Int64(v4)+(v5))] := 0;
    begin D.Step(1988); goto B1988 end;
  B1988:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1937); goto B1937 end else begin D.Step(1997); goto B1997 end;
  B1997:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1933); goto B1933 end else begin D.Step(2006); goto B2006 end;
  B2006:
    v1 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    if (v3<0) or (v3>511) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v2,v3)];
    D.Words[D.Global(16)] := v4;
    v5 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v5)],2);
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^+9)];
    if (v7<0) or (v7>511) then D.Trap('range');
    v8 := D.Bytes[D.ByteIndex(v6,v7)];
    D.Words[D.Global(10)] := v8;
    v9 := D.Words[D.Global(8)];
    D.Words[D.Check(Int64(v9)+0)] := 9;
    v10 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v10)],1);
    v11 := D.Words[D.Global(8)];
    v12 := D.Words[D.Check(D.Frame^+5)];
    v13 := D.Words[D.Check(D.Frame^+9)];
    if (v13<0) or (v13>511) then D.Trap('range');
    v14 := D.Bytes[D.ByteIndex(v12,v13)];
    v15 := LongInt(Int64(6) * (v14));
    D.Words[D.Check(Int64(v11)+1)] := v15;
    v16 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v16)],1);
    v17 := D.Words[D.Global(8)];
    v18 := D.Words[D.Check(D.Frame^+5)];
    v19 := D.Words[D.Check(D.Frame^+9)];
    if (v19<0) or (v19>511) then D.Trap('range');
    v20 := D.Bytes[D.ByteIndex(v18,v19)];
    v21 := LongInt(Int64(5) * (v20));
    D.Words[D.Check(Int64(v17)+2)] := v21;
    v22 := D.Words[D.Global(8)];
    D.Words[D.Check(Int64(v22)+3)] := 4;
    v23 := D.Words[D.Global(8)];
    D.Words[D.Check(Int64(v23)+4)] := 0;
    v24 := D.Words[D.Global(8)];
    D.Words[D.Check(Int64(v24)+6)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 0;
    v25 := D.Words[D.Global(10)];
    v26 := LongInt(Int64(v25) - (1));
    D.Words[D.Check(D.Frame^+11)] := v26;
    v27 := Ord(v26 >= 0);
    if v27=0 then begin D.Step(2141); goto B2141 end else begin D.Step(2081); goto B2081 end;
  B2081:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>5) then D.Trap('range');
    v3 := LongInt(Cardinal(v2) shl (3 and 31));
    v4 := LongInt(Int64(v1) + (v3));
    D.Words[D.Check(D.Frame^+12)] := v4;
    D.Words[D.Check(Int64(v4)+0)] := 8;
    v5 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v5)],1);
    v6 := D.Words[D.Check(D.Frame^+12)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(D.Frame^+9)];
    if (v8<0) or (v8>511) then D.Trap('range');
    v9 := D.Bytes[D.ByteIndex(v7,v8)];
    v10 := LongInt(Int64(6) * (v9));
    D.Words[D.Check(Int64(v6)+1)] := v10;
    v11 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v11)],1);
    v12 := D.Words[D.Check(D.Frame^+12)];
    v13 := D.Words[D.Check(D.Frame^+5)];
    v14 := D.Words[D.Check(D.Frame^+9)];
    if (v14<0) or (v14>511) then D.Trap('range');
    v15 := D.Bytes[D.ByteIndex(v13,v14)];
    v16 := LongInt(Int64(5) * (v15));
    D.Words[D.Check(Int64(v12)+2)] := v16;
    v17 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v17)+3)] := 3;
    v18 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v18)+4)] := 0;
    v19 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v19)+6)] := 0;
    v20 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v20)+7)] := 0;
    v21 := D.Words[D.Check(D.Frame^+7)];
    v22 := LongInt(Int64(v21) + (1));
    D.Words[D.Check(D.Frame^+7)] := v22;
    v23 := D.Words[D.Check(D.Frame^+11)];
    v24 := Ord(v22 > v23);
    if v24=0 then begin D.Step(2081); goto B2081 end else begin D.Step(2141); goto B2141 end;
  B2141:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2143;
    D.Enter(9,D.Frame^);
    Exit;
  B2143:
    D.Words[D.Global(17)] := 1;
    D.Words[D.Global(12)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B2149, B2155;
  var v1, v2: LongInt;
  begin
    case PC of
      2149: goto B2149;
      2155: goto B2155;
    else D.Trap('invalid continuation') end;
  B2149:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(2);
    PC := 2155;
    D.Invoke(D.Target(1),7);
    Exit;
  B2155:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B2156, B2165, B2168, B2189;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      2156: goto B2156;
      2165: goto B2165;
      2168: goto B2168;
      2189: goto B2189;
    else D.Trap('invalid continuation') end;
  B2156:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(12)];
    v4 := Ord(v3 > 15);
    if v4=0 then begin D.Step(2168); goto B2168 end else begin D.Step(2165); goto B2165 end;
  B2165:
    D.Trap('TRAP 72');
    Exit;
  B2168:
    v1 := D.Words[D.Global(11)];
    v2 := D.Words[D.Global(12)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*3);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v5)+1)] := v6;
    v7 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v7)+2)] := 100;
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(0);
    PC := 2189;
    D.Enter(4,D.Frame^);
    Exit;
  B2189:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    if (v3<0) or (v3>25) then D.Trap('range');
    v4 := LongInt(Cardinal(v3) shl (4 and 31));
    v5 := LongInt(Int64(v1) + (v4));
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    if (v7<0) or (v7>15) then D.Trap('range');
    D.Words[D.Check(Int64(v5)+(v7))] := 17;
    v8 := D.Global(12);
    Inc(D.Words[D.Check(v8)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B2209, B2227, B2232, B2247, B2257, B2266, B2274, B2285;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      2209: goto B2209;
      2227: goto B2227;
      2232: goto B2232;
      2247: goto B2247;
      2257: goto B2257;
      2266: goto B2266;
      2274: goto B2274;
      2285: goto B2285;
    else D.Trap('invalid continuation') end;
  B2209:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(26);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := LongInt(Int64(v3) + (6));
    v5 := D.Check(v4);
    D.Words[v5] := D.Words[v5] or (1 shl 2);
    D.Words[D.Check(D.Frame^+8)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(2227); goto B2227 end;
  B2227:
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+10)] := 25;
    begin D.Step(2232); goto B2232 end;
  B2232:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>25) then D.Trap('range');
    v3 := LongInt(Cardinal(v2) shl (4 and 31));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(D.Frame^+7)];
    if (v5<0) or (v5>15) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v4)+(v5))];
    v7 := Ord(v6=0);
    if v7=0 then begin D.Step(2257); goto B2257 end else begin D.Step(2247); goto B2247 end;
  B2247:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>25) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+(v2))] := v3;
    v4 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v4)],1);
    begin D.Step(2257); goto B2257 end;
  B2257:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2232); goto B2232 end else begin D.Step(2266); goto B2266 end;
  B2266:
    v1 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := Ord(v2 > 0);
    if v3=0 then begin D.Step(2227); goto B2227 end else begin D.Step(2274); goto B2274 end;
  B2274:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := LongInt(Int64(v3) * (5));
    D.Words[D.Check(Int64(v1)+2)] := v4;
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.SaveValues();
    PC := 2285;
    D.Enter(1,D.Frame^);
    Exit;
  B2285:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Argument();
    if v2=0 then D.Trap('division by zero');
    v4 := KronosDivide(v3,v2,kdMod);
    if (v4<0) or (v4>25) then D.Trap('range');
    v5 := D.Argument();
    v6 := D.Words[D.Check(Int64(v5)+(v4))];
    v7 := LongInt(Int64(v6) * (6));
    v8 := D.Argument();
    D.Words[D.Check(Int64(v8)+1)] := v7;
    v9 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v9)+5)] := 20;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B2300, B2308, B2311, B2337, B2340, B2361, B2381, B2387, B2389, B2400, B2432, B2438, B2447, B2453, B2462, B2471, B2482, B2507;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18: LongInt;
  begin
    case PC of
      2300: goto B2300;
      2308: goto B2308;
      2311: goto B2311;
      2337: goto B2337;
      2340: goto B2340;
      2361: goto B2361;
      2381: goto B2381;
      2387: goto B2387;
      2389: goto B2389;
      2400: goto B2400;
      2432: goto B2432;
      2438: goto B2438;
      2447: goto B2447;
      2453: goto B2453;
      2462: goto B2462;
      2471: goto B2471;
      2482: goto B2482;
      2507: goto B2507;
    else D.Trap('invalid continuation') end;
  B2300:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Global(12)];
    v4 := Ord(v2 >= v3);
    if v4=0 then begin D.Step(2311); goto B2311 end else begin D.Step(2308); goto B2308 end;
  B2308:
    D.Trap('TRAP 72');
    Exit;
  B2311:
    v1 := D.Words[D.Global(11)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*3);
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Words[D.Global(5)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    if (v6<0) or (v6>25) then D.Trap('range');
    v7 := LongInt(Cardinal(v6) shl (4 and 31));
    v8 := LongInt(Int64(v4) + (v7));
    v9 := D.Words[D.Check(D.Frame^+8)];
    v10 := D.Words[D.Check(Int64(v9)+1)];
    if (v10<0) or (v10>15) then D.Trap('range');
    v11 := D.Words[D.Check(Int64(v8)+(v10))];
    v12 := Ord(v11 <> 17);
    if v12=0 then begin D.Step(2340); goto B2340 end else begin D.Step(2337); goto B2337 end;
  B2337:
    D.Trap('TRAP 72');
    Exit;
  B2340:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    if (v3<0) or (v3>25) then D.Trap('range');
    v4 := LongInt(Cardinal(v3) shl (4 and 31));
    v5 := LongInt(Int64(v1) + (v4));
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    if (v7<0) or (v7>15) then D.Trap('range');
    D.Words[D.Check(Int64(v5)+(v7))] := 1;
    v8 := D.Words[D.Check(D.Frame^+8)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    v10 := D.Words[D.Check(D.Frame^+8)];
    v11 := D.Words[D.Check(Int64(v10)+1)];
    D.ResultWord(v9);
    D.ResultWord(v11);
    D.ResultWord(1);
    PC := 2361;
    D.Enter(4,D.Frame^);
    Exit;
  B2361:
    v1 := D.Words[D.Global(8)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := LongInt(Int64(v2) + (3));
    v4 := KronosDivide(v3,6,kdDiv);
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Global(8)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := LongInt(Int64(v6) + (3));
    v8 := KronosDivide(v7,5,kdDiv);
    D.Words[D.Check(D.Frame^+7)] := v8;
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Check(D.Frame^+8)];
    v11 := D.Words[D.Check(Int64(v10)+0)];
    v12 := Ord(v9 = v11);
    if v12=0 then begin D.Step(2389); goto B2389 end else begin D.Step(2381); goto B2381 end;
  B2381:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(2389); goto B2389 end else begin D.Step(2387); goto B2387 end;
  B2387:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B2389:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Global(10)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(2471); goto B2471 end else begin D.Step(2400); goto B2400 end;
  B2400:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>5) then D.Trap('range');
    v3 := LongInt(Cardinal(v2) shl (3 and 31));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := LongInt(Int64(v5) + (3));
    v7 := KronosDivide(v6,6,kdDiv);
    D.Words[D.Check(D.Frame^+6)] := v7;
    v8 := D.Words[D.Global(9)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    if (v9<0) or (v9>5) then D.Trap('range');
    v10 := LongInt(Cardinal(v9) shl (3 and 31));
    v11 := LongInt(Int64(v8) + (v10));
    v12 := D.Words[D.Check(Int64(v11)+2)];
    v13 := LongInt(Int64(v12) + (3));
    v14 := KronosDivide(v13,5,kdDiv);
    D.Words[D.Check(D.Frame^+7)] := v14;
    v15 := D.Words[D.Check(D.Frame^+8)];
    v16 := D.Words[D.Check(Int64(v15)+0)];
    v17 := D.Words[D.Check(D.Frame^+6)];
    v18 := Ord(v16 = v17);
    if v18=0 then begin D.Step(2462); goto B2462 end else begin D.Step(2432); goto B2432 end;
  B2432:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(2462); goto B2462 end else begin D.Step(2438); goto B2438 end;
  B2438:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>5) then D.Trap('range');
    v3 := LongInt(Cardinal(v2) shl (3 and 31));
    v4 := LongInt(Int64(v1) + (v3));
    D.ResultWord(v4);
    D.ResultWord(0);
    PC := 2447;
    D.Enter(5,D.Frame^);
    Exit;
  B2447:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(1);
    PC := 2453;
    D.Enter(4,D.Frame^);
    Exit;
  B2453:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>5) then D.Trap('range');
    v3 := LongInt(Cardinal(v2) shl (3 and 31));
    v4 := LongInt(Int64(v1) + (v3));
    D.ResultWord(v4);
    PC := 2462;
    D.Enter(17,D.Frame^);
    Exit;
  B2462:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2400); goto B2400 end else begin D.Step(2471); goto B2471 end;
  B2471:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Global(12)];
    v3 := LongInt(Int64(v2) - (2));
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := Ord(v1 <= v3);
    if v4=0 then begin D.Step(2507); goto B2507 end else begin D.Step(2482); goto B2482 end;
  B2482:
    v1 := D.Words[D.Global(11)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*3);
    v4 := D.Words[D.Global(11)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := LongInt(Int64(v5) + (1));
    if (v6<0) or (v6>15) then D.Trap('range');
    v7 := D.Check(Int64(v4)+Int64(v6)*3);
    D.ForwardWords(v3,v7,3);
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := LongInt(Int64(v8) + (1));
    D.Words[D.Check(D.Frame^+5)] := v9;
    v10 := D.Words[D.Check(D.Frame^+8)];
    v11 := Ord(v9 > v10);
    if v11=0 then begin D.Step(2482); goto B2482 end else begin D.Step(2507); goto B2507 end;
  B2507:
    v1 := D.Global(12);
    Dec(D.Words[D.Check(v1)],1);
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B2512, B2516, B2521, B2527, B2530, B2535, B2541, B2544, B2552;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      2512: goto B2512;
      2516: goto B2516;
      2521: goto B2521;
      2527: goto B2527;
      2530: goto B2530;
      2535: goto B2535;
      2541: goto B2541;
      2544: goto B2544;
      2552: goto B2552;
    else D.Trap('invalid continuation') end;
  B2512:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 2516;
    D.Enter(5,D.Frame^);
    Exit;
  B2516:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(2530); goto B2530 end else begin D.Step(2521); goto B2521 end;
  B2521:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 80);
    if v2=0 then begin D.Step(2530); goto B2530 end else begin D.Step(2527); goto B2527 end;
  B2527:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    begin D.Step(2530); goto B2530 end;
  B2530:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(2544); goto B2544 end else begin D.Step(2535); goto B2535 end;
  B2535:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 < 156);
    if v2=0 then begin D.Step(2544); goto B2544 end else begin D.Step(2541); goto B2541 end;
  B2541:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    begin D.Step(2544); goto B2544 end;
  B2544:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>7) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+3)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 2552;
    D.Enter(5,D.Frame^);
    Exit;
  B2552:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B2553, B2568, B2582, B2592, B2602, B2604, B2613;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      2553: goto B2553;
      2568: goto B2568;
      2582: goto B2582;
      2592: goto B2592;
      2602: goto B2602;
      2604: goto B2604;
      2613: goto B2613;
    else D.Trap('invalid continuation') end;
  B2553:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 0;
    v3 := D.Words[D.Global(10)];
    v4 := LongInt(Int64(v3) - (1));
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := Ord(v4 >= 0);
    if v5=0 then begin D.Step(2613); goto B2613 end else begin D.Step(2568); goto B2568 end;
  B2568:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>5) then D.Trap('range');
    v3 := LongInt(Cardinal(v2) shl (3 and 31));
    v4 := LongInt(Int64(v1) + (v3));
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := D.Words[D.Check(Int64(v4)+3)];
    v6 := Ord(v5 = 5);
    if v6=0 then begin D.Step(2604); goto B2604 end else begin D.Step(2582); goto B2582 end;
  B2582:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := LongInt(Int64(v2) + (3));
    v4 := KronosDivide(v3,6,kdDiv);
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := Ord(v4 = v5);
    if v6=0 then begin D.Step(2604); goto B2604 end else begin D.Step(2592); goto B2592 end;
  B2592:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(v2) + (3));
    v4 := KronosDivide(v3,5,kdDiv);
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := Ord(v4 = v5);
    if v6=0 then begin D.Step(2604); goto B2604 end else begin D.Step(2602); goto B2602 end;
  B2602:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B2604:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2568); goto B2568 end else begin D.Step(2613); goto B2613 end;
  B2613:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B2615, B2642, B2659, B2661, B2667, B2669, B2671, B2677, B2682, B2685, B2687, B2694, B2696, B2698, B2706, B2709, B2714, B2731, B2733, B2740, B2742, B2748, B2765, B2767, B2774, B2776, B2782, B2784, B2789, B2806, B2808, B2815, B2820, B2822, B2827, B2847, B2866, B2870, B2872, B2881, B2886, B2888, B2894, B2914, B2933, B2937, B2939, B2948, B2953, B2955, B2956, B2960;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      2615: goto B2615;
      2642: goto B2642;
      2659: goto B2659;
      2661: goto B2661;
      2667: goto B2667;
      2669: goto B2669;
      2671: goto B2671;
      2677: goto B2677;
      2682: goto B2682;
      2685: goto B2685;
      2687: goto B2687;
      2694: goto B2694;
      2696: goto B2696;
      2698: goto B2698;
      2706: goto B2706;
      2709: goto B2709;
      2714: goto B2714;
      2731: goto B2731;
      2733: goto B2733;
      2740: goto B2740;
      2742: goto B2742;
      2748: goto B2748;
      2765: goto B2765;
      2767: goto B2767;
      2774: goto B2774;
      2776: goto B2776;
      2782: goto B2782;
      2784: goto B2784;
      2789: goto B2789;
      2806: goto B2806;
      2808: goto B2808;
      2815: goto B2815;
      2820: goto B2820;
      2822: goto B2822;
      2827: goto B2827;
      2847: goto B2847;
      2866: goto B2866;
      2870: goto B2870;
      2872: goto B2872;
      2881: goto B2881;
      2886: goto B2886;
      2888: goto B2888;
      2894: goto B2894;
      2914: goto B2914;
      2933: goto B2933;
      2937: goto B2937;
      2939: goto B2939;
      2948: goto B2948;
      2953: goto B2953;
      2955: goto B2955;
      2956: goto B2956;
      2960: goto B2960;
    else D.Trap('invalid continuation') end;
  B2615:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Pool()+49;
    D.Words[D.Check(D.Frame^+11)] := v4;
    v5 := D.Words[D.Global(5)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    if (v6<0) or (v6>25) then D.Trap('range');
    v7 := LongInt(Cardinal(v6) shl (4 and 31));
    v8 := LongInt(Int64(v5) + (v7));
    v9 := D.Words[D.Check(D.Frame^+4)];
    if (v9<0) or (v9>15) then D.Trap('range');
    v10 := D.Words[D.Check(Int64(v8)+(v9))];
    D.Words[D.Check(D.Frame^+7)] := v10;
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := Ord(v11 < 15);
    if v12=0 then begin D.Step(2659); goto B2659 end else begin D.Step(2642); goto B2642 end;
  B2642:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>25) then D.Trap('range');
    v3 := LongInt(Cardinal(v2) shl (4 and 31));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := LongInt(Int64(v5) + (1));
    if (v6<0) or (v6>15) then D.Trap('range');
    v7 := D.Words[D.Check(Int64(v4)+(v6))];
    D.Words[D.Check(D.Frame^+8)] := v7;
    begin D.Step(2661); goto B2661 end;
  B2659:
    D.Words[D.Check(D.Frame^+8)] := 2;
    begin D.Step(2661); goto B2661 end;
  B2661:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 2667;
    D.Enter(19,D.Frame^);
    Exit;
  B2667:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2671); goto B2671 end else begin D.Step(2669); goto B2669 end;
  B2669:
    D.Words[D.Check(D.Frame^+8)] := 2;
    begin D.Step(2671); goto B2671 end;
  B2671:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(14) shr (v1 and 31)));
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(2698); goto B2698 end else begin D.Step(2677); goto B2677 end;
  B2677:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 4);
    if v2=0 then begin D.ResultWord(0); begin D.Step(2685); goto B2685 end end else begin D.Step(2682); goto B2682 end;
  B2682:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 2);
    D.ResultWord(v2);
    begin D.Step(2685); goto B2685 end;
  B2685:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(2694); goto B2694 end end else begin D.Step(2687); goto B2687 end;
  B2687:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(131265) shr (v1 and 31)));
    D.ResultWord(v2);
    begin D.Step(2694); goto B2694 end;
  B2694:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2698); goto B2698 end else begin D.Step(2696); goto B2696 end;
  B2696:
    D.ResultWord(5);
    D.ReturnFrame();
    Exit;
  B2698:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) - (1));
    v3 := Ord((v2>=0) and (v2<=6));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(2955); goto B2955 end else begin D.Step(2706); goto B2706 end;
  B2706:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B2709:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(2731); goto B2731 end else begin D.Step(2714); goto B2714 end;
  B2714:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>25) then D.Trap('range');
    v4 := LongInt(Cardinal(v3) shl (4 and 31));
    v5 := LongInt(Int64(v1) + (v4));
    v6 := D.Words[D.Check(D.Frame^+4)];
    if (v6<0) or (v6>15) then D.Trap('range');
    v7 := D.Words[D.Check(Int64(v5)+(v6))];
    D.Words[D.Check(D.Frame^+9)] := v7;
    begin D.Step(2733); goto B2733 end;
  B2731:
    D.Words[D.Check(D.Frame^+9)] := 2;
    begin D.Step(2733); goto B2733 end;
  B2733:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(38) shr (v1 and 31)));
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(2960); goto B2960 end else begin D.Step(2740); goto B2740 end;
  B2740:
    D.ResultWord(3);
    D.ReturnFrame();
    Exit;
  B2742:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 < 25);
    if v2=0 then begin D.Step(2765); goto B2765 end else begin D.Step(2748); goto B2748 end;
  B2748:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v2) + (1));
    if (v3<0) or (v3>25) then D.Trap('range');
    v4 := LongInt(Cardinal(v3) shl (4 and 31));
    v5 := LongInt(Int64(v1) + (v4));
    v6 := D.Words[D.Check(D.Frame^+4)];
    if (v6<0) or (v6>15) then D.Trap('range');
    v7 := D.Words[D.Check(Int64(v5)+(v6))];
    D.Words[D.Check(D.Frame^+9)] := v7;
    begin D.Step(2767); goto B2767 end;
  B2765:
    D.Words[D.Check(D.Frame^+9)] := 2;
    begin D.Step(2767); goto B2767 end;
  B2767:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(38) shr (v1 and 31)));
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(2960); goto B2960 end else begin D.Step(2774); goto B2774 end;
  B2774:
    D.ResultWord(4);
    D.ReturnFrame();
    Exit;
  B2776:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(6) shr (v1 and 31)));
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(2960); goto B2960 end else begin D.Step(2782); goto B2782 end;
  B2782:
    D.ResultWord(2);
    D.ReturnFrame();
    Exit;
  B2784:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(2806); goto B2806 end else begin D.Step(2789); goto B2789 end;
  B2789:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>25) then D.Trap('range');
    v3 := LongInt(Cardinal(v2) shl (4 and 31));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := LongInt(Int64(v5) - (1));
    if (v6<0) or (v6>15) then D.Trap('range');
    v7 := D.Words[D.Check(Int64(v4)+(v6))];
    D.Words[D.Check(D.Frame^+9)] := v7;
    begin D.Step(2808); goto B2808 end;
  B2806:
    D.Words[D.Check(D.Frame^+9)] := 2;
    begin D.Step(2808); goto B2808 end;
  B2808:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(38) shr (v1 and 31)));
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(2960); goto B2960 end else begin D.Step(2815); goto B2815 end;
  B2815:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 3);
    if v2=0 then begin D.Step(2960); goto B2960 end else begin D.Step(2820); goto B2820 end;
  B2820:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B2822:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(2870); goto B2870 end else begin D.Step(2827); goto B2827 end;
  B2827:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>25) then D.Trap('range');
    v4 := LongInt(Cardinal(v3) shl (4 and 31));
    v5 := LongInt(Int64(v1) + (v4));
    v6 := D.Words[D.Check(D.Frame^+4)];
    if (v6<0) or (v6>15) then D.Trap('range');
    v7 := D.Words[D.Check(Int64(v5)+(v6))];
    D.Words[D.Check(D.Frame^+9)] := v7;
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := Ord(v8 < 15);
    if v9=0 then begin D.Step(2866); goto B2866 end else begin D.Step(2847); goto B2847 end;
  B2847:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>25) then D.Trap('range');
    v4 := LongInt(Cardinal(v3) shl (4 and 31));
    v5 := LongInt(Int64(v1) + (v4));
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := LongInt(Int64(v6) + (1));
    if (v7<0) or (v7>15) then D.Trap('range');
    v8 := D.Words[D.Check(Int64(v5)+(v7))];
    D.Words[D.Check(D.Frame^+8)] := v8;
    begin D.Step(2872); goto B2872 end;
  B2866:
    D.Words[D.Check(D.Frame^+8)] := 2;
    begin D.Step(2872); goto B2872 end;
  B2870:
    D.Words[D.Check(D.Frame^+9)] := 2;
    begin D.Step(2872); goto B2872 end;
  B2872:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(131137) shr (v1 and 31)));
    if v2=0 then begin D.Step(2960); goto B2960 end else begin D.Step(2881); goto B2881 end;
  B2881:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(2960); goto B2960 end else begin D.Step(2886); goto B2886 end;
  B2886:
    D.ResultWord(6);
    D.ReturnFrame();
    Exit;
  B2888:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 < 25);
    if v2=0 then begin D.Step(2937); goto B2937 end else begin D.Step(2894); goto B2894 end;
  B2894:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v2) + (1));
    if (v3<0) or (v3>25) then D.Trap('range');
    v4 := LongInt(Cardinal(v3) shl (4 and 31));
    v5 := LongInt(Int64(v1) + (v4));
    v6 := D.Words[D.Check(D.Frame^+4)];
    if (v6<0) or (v6>15) then D.Trap('range');
    v7 := D.Words[D.Check(Int64(v5)+(v6))];
    D.Words[D.Check(D.Frame^+9)] := v7;
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := Ord(v8 < 15);
    if v9=0 then begin D.Step(2933); goto B2933 end else begin D.Step(2914); goto B2914 end;
  B2914:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v2) + (1));
    if (v3<0) or (v3>25) then D.Trap('range');
    v4 := LongInt(Cardinal(v3) shl (4 and 31));
    v5 := LongInt(Int64(v1) + (v4));
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := LongInt(Int64(v6) + (1));
    if (v7<0) or (v7>15) then D.Trap('range');
    v8 := D.Words[D.Check(Int64(v5)+(v7))];
    D.Words[D.Check(D.Frame^+8)] := v8;
    begin D.Step(2939); goto B2939 end;
  B2933:
    D.Words[D.Check(D.Frame^+8)] := 2;
    begin D.Step(2939); goto B2939 end;
  B2937:
    D.Words[D.Check(D.Frame^+9)] := 2;
    begin D.Step(2939); goto B2939 end;
  B2939:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(131137) shr (v1 and 31)));
    if v2=0 then begin D.Step(2960); goto B2960 end else begin D.Step(2948); goto B2948 end;
  B2948:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(2960); goto B2960 end else begin D.Step(2953); goto B2953 end;
  B2953:
    D.ResultWord(7);
    D.ReturnFrame();
    Exit;
  B2955:
    v1 := D.Argument();
    begin D.Step(2956); goto B2956 end;
  B2956:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if (v1<0) or (v1>7) then D.Trap('range');
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B2960:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B2962, B2968, B2976, B2979, B2997, B3014, B3016, B3022, B3024, B3026, B3032, B3037, B3040, B3042, B3048, B3053, B3055, B3058, B3060, B3062, B3067, B3071, B3073, B3078, B3081, B3083, B3085, B3090, B3095, B3115, B3134, B3138, B3140, B3149, B3154, B3156, B3158, B3163, B3169, B3189, B3208, B3212, B3214, B3223, B3228, B3230, B3232;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      2962: goto B2962;
      2968: goto B2968;
      2976: goto B2976;
      2979: goto B2979;
      2997: goto B2997;
      3014: goto B3014;
      3016: goto B3016;
      3022: goto B3022;
      3024: goto B3024;
      3026: goto B3026;
      3032: goto B3032;
      3037: goto B3037;
      3040: goto B3040;
      3042: goto B3042;
      3048: goto B3048;
      3053: goto B3053;
      3055: goto B3055;
      3058: goto B3058;
      3060: goto B3060;
      3062: goto B3062;
      3067: goto B3067;
      3071: goto B3071;
      3073: goto B3073;
      3078: goto B3078;
      3081: goto B3081;
      3083: goto B3083;
      3085: goto B3085;
      3090: goto B3090;
      3095: goto B3095;
      3115: goto B3115;
      3134: goto B3134;
      3138: goto B3138;
      3140: goto B3140;
      3149: goto B3149;
      3154: goto B3154;
      3156: goto B3156;
      3158: goto B3158;
      3163: goto B3163;
      3169: goto B3169;
      3189: goto B3189;
      3208: goto B3208;
      3212: goto B3212;
      3214: goto B3214;
      3223: goto B3223;
      3228: goto B3228;
      3230: goto B3230;
      3232: goto B3232;
    else D.Trap('invalid continuation') end;
  B2962:
    D.SaveValues();
    D.Reserve(3);
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=0 then begin D.Step(2976); goto B2976 end else begin D.Step(2968); goto B2968 end;
  B2968:
    D.Words[D.Check(D.Frame^+11)] := 131297;
    begin D.Step(2979); goto B2979 end;
  B2976:
    D.Words[D.Check(D.Frame^+11)] := 225;
    begin D.Step(2979); goto B2979 end;
  B2979:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>25) then D.Trap('range');
    v3 := LongInt(Cardinal(v2) shl (4 and 31));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(D.Frame^+4)];
    if (v5<0) or (v5>15) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v4)+(v5))];
    D.Words[D.Check(D.Frame^+8)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := Ord(v7 < 15);
    if v8=0 then begin D.Step(3014); goto B3014 end else begin D.Step(2997); goto B2997 end;
  B2997:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>25) then D.Trap('range');
    v3 := LongInt(Cardinal(v2) shl (4 and 31));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := LongInt(Int64(v5) + (1));
    if (v6<0) or (v6>15) then D.Trap('range');
    v7 := D.Words[D.Check(Int64(v4)+(v6))];
    D.Words[D.Check(D.Frame^+9)] := v7;
    begin D.Step(3016); goto B3016 end;
  B3014:
    D.Words[D.Check(D.Frame^+9)] := 2;
    begin D.Step(3016); goto B3016 end;
  B3016:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 3022;
    D.Enter(19,D.Frame^);
    Exit;
  B3022:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3026); goto B3026 end else begin D.Step(3024); goto B3024 end;
  B3024:
    D.Words[D.Check(D.Frame^+9)] := 2;
    begin D.Step(3026); goto B3026 end;
  B3026:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(14) shr (v1 and 31)));
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(3062); goto B3062 end else begin D.Step(3032); goto B3032 end;
  B3032:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 2);
    if v2=0 then begin D.ResultWord(0); begin D.Step(3040); goto B3040 end end else begin D.Step(3037); goto B3037 end;
  B3037:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 <> 3);
    D.ResultWord(v2);
    begin D.Step(3040); goto B3040 end;
  B3040:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(3058); goto B3058 end end else begin D.Step(3042); goto B3042 end;
  B3042:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(24) shr (v1 and 31)));
    if v2=0 then begin D.ResultWord(0); begin D.Step(3053); goto B3053 end end else begin D.Step(3048); goto B3048 end;
  B3048:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(24) shr (v1 and 31)));
    v3 := Ord(v2=0);
    D.ResultWord(v3);
    begin D.Step(3053); goto B3053 end;
  B3053:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(3058); goto B3058 end end else begin D.Step(3055); goto B3055 end;
  B3055:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := Ord((Cardinal(v1)<32) and Odd(Cardinal(v2) shr (v1 and 31)));
    D.ResultWord(v3);
    begin D.Step(3058); goto B3058 end;
  B3058:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3062); goto B3062 end else begin D.Step(3060); goto B3060 end;
  B3060:
    D.ResultWord(5);
    D.ReturnFrame();
    Exit;
  B3062:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.ResultWord(0); begin D.Step(3071); goto B3071 end end else begin D.Step(3067); goto B3067 end;
  B3067:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(8) shr (v1 and 31)));
    v3 := Ord(v2=0);
    D.ResultWord(v3);
    begin D.Step(3071); goto B3071 end;
  B3071:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(3081); goto B3081 end end else begin D.Step(3073); goto B3073 end;
  B3073:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 2);
    if v2=0 then begin D.Step(3085); goto B3085 end else begin D.Step(3078); goto B3078 end;
  B3078:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(6) shr (v1 and 31)));
    D.ResultWord(v2);
    begin D.Step(3081); goto B3081 end;
  B3081:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3085); goto B3085 end else begin D.Step(3083); goto B3083 end;
  B3083:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B3085:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 6);
    if v2=0 then begin D.Step(3158); goto B3158 end else begin D.Step(3090); goto B3090 end;
  B3090:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(3138); goto B3138 end else begin D.Step(3095); goto B3095 end;
  B3095:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>25) then D.Trap('range');
    v4 := LongInt(Cardinal(v3) shl (4 and 31));
    v5 := LongInt(Int64(v1) + (v4));
    v6 := D.Words[D.Check(D.Frame^+4)];
    if (v6<0) or (v6>15) then D.Trap('range');
    v7 := D.Words[D.Check(Int64(v5)+(v6))];
    D.Words[D.Check(D.Frame^+10)] := v7;
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := Ord(v8 < 15);
    if v9=0 then begin D.Step(3134); goto B3134 end else begin D.Step(3115); goto B3115 end;
  B3115:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>25) then D.Trap('range');
    v4 := LongInt(Cardinal(v3) shl (4 and 31));
    v5 := LongInt(Int64(v1) + (v4));
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := LongInt(Int64(v6) + (1));
    if (v7<0) or (v7>15) then D.Trap('range');
    v8 := D.Words[D.Check(Int64(v5)+(v7))];
    D.Words[D.Check(D.Frame^+9)] := v8;
    begin D.Step(3140); goto B3140 end;
  B3134:
    D.Words[D.Check(D.Frame^+9)] := 2;
    begin D.Step(3140); goto B3140 end;
  B3138:
    D.Words[D.Check(D.Frame^+10)] := 2;
    begin D.Step(3140); goto B3140 end;
  B3140:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(131137) shr (v1 and 31)));
    if v2=0 then begin D.Step(3156); goto B3156 end else begin D.Step(3149); goto B3149 end;
  B3149:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(3156); goto B3156 end else begin D.Step(3154); goto B3154 end;
  B3154:
    D.ResultWord(6);
    D.ReturnFrame();
    Exit;
  B3156:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B3158:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 7);
    if v2=0 then begin D.Step(3232); goto B3232 end else begin D.Step(3163); goto B3163 end;
  B3163:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 < 25);
    if v2=0 then begin D.Step(3212); goto B3212 end else begin D.Step(3169); goto B3169 end;
  B3169:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v2) + (1));
    if (v3<0) or (v3>25) then D.Trap('range');
    v4 := LongInt(Cardinal(v3) shl (4 and 31));
    v5 := LongInt(Int64(v1) + (v4));
    v6 := D.Words[D.Check(D.Frame^+4)];
    if (v6<0) or (v6>15) then D.Trap('range');
    v7 := D.Words[D.Check(Int64(v5)+(v6))];
    D.Words[D.Check(D.Frame^+10)] := v7;
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := Ord(v8 < 15);
    if v9=0 then begin D.Step(3208); goto B3208 end else begin D.Step(3189); goto B3189 end;
  B3189:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v2) + (1));
    if (v3<0) or (v3>25) then D.Trap('range');
    v4 := LongInt(Cardinal(v3) shl (4 and 31));
    v5 := LongInt(Int64(v1) + (v4));
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := LongInt(Int64(v6) + (1));
    if (v7<0) or (v7>15) then D.Trap('range');
    v8 := D.Words[D.Check(Int64(v5)+(v7))];
    D.Words[D.Check(D.Frame^+9)] := v8;
    begin D.Step(3214); goto B3214 end;
  B3208:
    D.Words[D.Check(D.Frame^+9)] := 2;
    begin D.Step(3214); goto B3214 end;
  B3212:
    D.Words[D.Check(D.Frame^+10)] := 2;
    begin D.Step(3214); goto B3214 end;
  B3214:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(131137) shr (v1 and 31)));
    if v2=0 then begin D.Step(3230); goto B3230 end else begin D.Step(3223); goto B3223 end;
  B3223:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(3230); goto B3230 end else begin D.Step(3228); goto B3228 end;
  B3228:
    D.ResultWord(7);
    D.ReturnFrame();
    Exit;
  B3230:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B3232:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if (v1<0) or (v1>7) then D.Trap('range');
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine22;
  label B3236, B3253;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      3236: goto B3236;
      3253: goto B3253;
    else D.Trap('invalid continuation') end;
  B3236:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(Int64(v3)+5)] := 0;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(Int64(v8)+2)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v7);
    D.ResultWord(v9);
    PC := 3253;
    D.Enter(18,D.Frame^);
    Exit;
  B3253:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (6));
    v3 := D.Check(v2);
    D.Words[v3] := D.Words[v3] or (1 shl 1);
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v4)+4)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine23;
  label B3262, B3273, B3279, B3282, B3289, B3290, B3296, B3309, B3312, B3320, B3322, B3335, B3338, B3346, B3352, B3358, B3364, B3371, B3384, B3389, B3398, B3403, B3407;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      3262: goto B3262;
      3273: goto B3273;
      3279: goto B3279;
      3282: goto B3282;
      3289: goto B3289;
      3290: goto B3290;
      3296: goto B3296;
      3309: goto B3309;
      3312: goto B3312;
      3320: goto B3320;
      3322: goto B3322;
      3335: goto B3335;
      3338: goto B3338;
      3346: goto B3346;
      3352: goto B3352;
      3358: goto B3358;
      3364: goto B3364;
      3371: goto B3371;
      3384: goto B3384;
      3389: goto B3389;
      3398: goto B3398;
      3403: goto B3403;
      3407: goto B3407;
    else D.Trap('invalid continuation') end;
  B3262:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := Ord((Cardinal(1)<32) and Odd(Cardinal(v4) shr (1 and 31)));
    if v5=0 then begin D.Step(3352); goto B3352 end else begin D.Step(3273); goto B3273 end;
  B3273:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 < 5);
    if v3=0 then begin D.Step(3290); goto B3290 end else begin D.Step(3279); goto B3279 end;
  B3279:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 3282;
    D.Enter(6,D.Frame^);
    Exit;
  B3282:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (5));
    Inc(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 3289;
    D.Enter(6,D.Frame^);
    Exit;
  B3289:
    D.ReturnFrame();
    Exit;
  B3290:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Ord(v2 = 6);
    if v3=0 then begin D.Step(3322); goto B3322 end else begin D.Step(3296); goto B3296 end;
  B3296:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := KronosDivide(v2,6,kdDiv);
    v4 := LongInt(Int64(v3) - (1));
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := KronosDivide(v6,5,kdDiv);
    v8 := LongInt(Int64(v7) + (1));
    D.ResultWord(v4);
    D.ResultWord(v8);
    PC := 3309;
    D.Enter(15,D.Frame^);
    Exit;
  B3309:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 3312;
    D.Enter(6,D.Frame^);
    Exit;
  B3312:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 3320;
    D.Enter(18,D.Frame^);
    Exit;
  B3320:
    begin D.Step(3346); goto B3346 end;
  B3322:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := KronosDivide(v2,6,kdDiv);
    v4 := LongInt(Int64(v3) + (1));
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := KronosDivide(v6,5,kdDiv);
    v8 := LongInt(Int64(v7) + (1));
    D.ResultWord(v4);
    D.ResultWord(v8);
    PC := 3335;
    D.Enter(15,D.Frame^);
    Exit;
  B3335:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 3338;
    D.Enter(6,D.Frame^);
    Exit;
  B3338:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 3346;
    D.Enter(18,D.Frame^);
    Exit;
  B3346:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (6));
    v3 := D.Check(v2);
    D.Words[v3] := D.Words[v3] and not (1 shl 1);
    D.ReturnFrame();
    Exit;
  B3352:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord((Cardinal(2)<32) and Odd(Cardinal(v2) shr (2 and 31)));
    if v3=0 then begin D.Step(3407); goto B3407 end else begin D.Step(3358); goto B3358 end;
  B3358:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 < 12);
    if v3=0 then begin D.Step(3403); goto B3403 end else begin D.Step(3364); goto B3364 end;
  B3364:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := v2 and (3);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(3403); goto B3403 end else begin D.Step(3371); goto B3371 end;
  B3371:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := KronosDivide(v2,6,kdDiv);
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := KronosDivide(v5,5,kdDiv);
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(Int64(v7)+5)];
    v9 := SarLongInt(v8,2 and 31);
    D.ResultWord(v3);
    D.ResultWord(v6);
    D.ResultWord(v9);
    PC := 3384;
    D.Enter(8,D.Frame^);
    Exit;
  B3384:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(3403); goto B3403 end else begin D.Step(3389); goto B3389 end;
  B3389:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+3)] := 5;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+4)] := 0;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 3398;
    D.Enter(5,D.Frame^);
    Exit;
  B3398:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (6));
    v3 := D.Check(v2);
    D.Words[v3] := D.Words[v3] and not (1 shl 2);
    begin D.Step(3403); goto B3403 end;
  B3403:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (5));
    Dec(D.Words[D.Check(v2)],1);
    begin D.Step(3407); goto B3407 end;
  B3407:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine24;
  label B3408, B3421, B3424, B3425, B3431, B3436, B3437, B3444, B3464, B3477, B3486, B3487, B3496, B3505, B3521, B3529, B3549, B3550, B3556, B3563, B3570, B3574, B3575, B3581, B3602, B3604, B3608, B3615, B3631, B3638, B3642, B3647, B3653, B3657, B3658, B3666, B3667, B3676, B3685, B3691, B3698, B3718, B3725, B3726, B3731, B3751, B3752, B3768, B3777, B3782, B3802, B3804, B3808, B3815, B3822, B3826, B3829, B3832, B3841, B3844, B3855, B3856, B3867, B3868, B3879, B3880, B3891, B3892, B3903, B3904;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      3408: goto B3408;
      3421: goto B3421;
      3424: goto B3424;
      3425: goto B3425;
      3431: goto B3431;
      3436: goto B3436;
      3437: goto B3437;
      3444: goto B3444;
      3464: goto B3464;
      3477: goto B3477;
      3486: goto B3486;
      3487: goto B3487;
      3496: goto B3496;
      3505: goto B3505;
      3521: goto B3521;
      3529: goto B3529;
      3549: goto B3549;
      3550: goto B3550;
      3556: goto B3556;
      3563: goto B3563;
      3570: goto B3570;
      3574: goto B3574;
      3575: goto B3575;
      3581: goto B3581;
      3602: goto B3602;
      3604: goto B3604;
      3608: goto B3608;
      3615: goto B3615;
      3631: goto B3631;
      3638: goto B3638;
      3642: goto B3642;
      3647: goto B3647;
      3653: goto B3653;
      3657: goto B3657;
      3658: goto B3658;
      3666: goto B3666;
      3667: goto B3667;
      3676: goto B3676;
      3685: goto B3685;
      3691: goto B3691;
      3698: goto B3698;
      3718: goto B3718;
      3725: goto B3725;
      3726: goto B3726;
      3731: goto B3731;
      3751: goto B3751;
      3752: goto B3752;
      3768: goto B3768;
      3777: goto B3777;
      3782: goto B3782;
      3802: goto B3802;
      3804: goto B3804;
      3808: goto B3808;
      3815: goto B3815;
      3822: goto B3822;
      3826: goto B3826;
      3829: goto B3829;
      3832: goto B3832;
      3841: goto B3841;
      3844: goto B3844;
      3855: goto B3855;
      3856: goto B3856;
      3867: goto B3867;
      3868: goto B3868;
      3879: goto B3879;
      3880: goto B3880;
      3891: goto B3891;
      3892: goto B3892;
      3903: goto B3903;
      3904: goto B3904;
    else D.Trap('invalid continuation') end;
  B3408:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+56;
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(Int64(v3)+6)];
    if v4=0 then begin D.Step(3425); goto B3425 end else begin D.Step(3421); goto B3421 end;
  B3421:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 3424;
    D.Enter(23,D.Frame^);
    Exit;
  B3424:
    D.ReturnFrame();
    Exit;
  B3425:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Ord(v2 <> 5);
    if v3=0 then begin D.Step(3608); goto B3608 end else begin D.Step(3431); goto B3431 end;
  B3431:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(3437); goto B3437 end else begin D.Step(3436); goto B3436 end;
  B3436:
    D.ReturnFrame();
    Exit;
  B3437:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := Ord(v2 <> v4);
    if v5=0 then begin D.Step(3667); goto B3667 end else begin D.Step(3444); goto B3444 end;
  B3444:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    if Cardinal(v2)>31 then D.Trap('set element');
    v3 := LongInt(Cardinal(1) shl v2);
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    if Cardinal(v5)>31 then D.Trap('set element');
    v6 := LongInt(Cardinal(1) shl v5);
    v7 := v3 or (v6);
    v8 := v7 and (30);
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Check(Int64(v9)+3)];
    if Cardinal(v10)>31 then D.Trap('set element');
    v11 := LongInt(Cardinal(1) shl v10);
    v12 := D.Words[D.Check(D.Frame^+6)];
    v13 := D.Words[D.Check(Int64(v12)+4)];
    if Cardinal(v13)>31 then D.Trap('set element');
    v14 := LongInt(Cardinal(1) shl v13);
    v15 := v11 or (v14);
    v16 := Ord(v8 = v15);
    if v16=0 then begin D.Step(3487); goto B3487 end else begin D.Step(3464); goto B3464 end;
  B3464:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(24) shr (v2 and 31)));
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := Ord((Cardinal(v5)<32) and Odd(Cardinal(24) shr (v5 and 31)));
    v7 := Ord(v3 = v6);
    if v7=0 then begin D.Step(3487); goto B3487 end else begin D.Step(3477); goto B3477 end;
  B3477:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(Int64(v6)+2)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v7);
    PC := 3486;
    D.Enter(18,D.Frame^);
    Exit;
  B3486:
    D.ReturnFrame();
    Exit;
  B3487:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := KronosDivide(v2,6,kdMod);
    v4 := Ord((Cardinal(v3)<32) and Odd(Cardinal(35) shr (v3 and 31)));
    if v4=0 then begin D.Step(3667); goto B3667 end else begin D.Step(3496); goto B3496 end;
  B3496:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := KronosDivide(v2,5,kdMod);
    v4 := Ord((Cardinal(v3)<32) and Odd(Cardinal(19) shr (v3 and 31)));
    if v4=0 then begin D.Step(3667); goto B3667 end else begin D.Step(3505); goto B3505 end;
  B3505:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := LongInt(Int64(v4) + (3));
    v6 := KronosDivide(v5,6,kdDiv);
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(Int64(v7)+2)];
    v9 := LongInt(Int64(v8) + (3));
    v10 := KronosDivide(v9,5,kdDiv);
    D.ResultWord(v2);
    D.ResultWord(v6);
    D.ResultWord(v10);
    PC := 3521;
    D.Enter(20,D.Frame^);
    Exit;
  B3521:
    v1 := D.Argument();
    if (v1<0) or (v1>7) then D.Trap('range');
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := Ord(v1 = 5);
    if v2=0 then begin D.Step(3550); goto B3550 end else begin D.Step(3529); goto B3529 end;
  B3529:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := LongInt(Int64(v3) + (3));
    v5 := KronosDivide(v4,6,kdDiv);
    v6 := LongInt(Int64(v5) * (6));
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(Int64(v7)+2)];
    v9 := LongInt(Int64(v8) + (3));
    v10 := KronosDivide(v9,5,kdDiv);
    v11 := LongInt(Int64(v10) * (5));
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(v6);
    D.ResultWord(v11);
    PC := 3549;
    D.Enter(18,D.Frame^);
    Exit;
  B3549:
    D.ReturnFrame();
    Exit;
  B3550:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(192) shr (v1 and 31)));
    if v2=0 then begin D.Step(3575); goto B3575 end else begin D.Step(3556); goto B3556 end;
  B3556:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := KronosDivide(v2,6,kdMod);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(3667); goto B3667 end else begin D.Step(3563); goto B3563 end;
  B3563:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := KronosDivide(v2,5,kdMod);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(3667); goto B3667 end else begin D.Step(3570); goto B3570 end;
  B3570:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3574;
    D.Enter(22,D.Frame^);
    Exit;
  B3574:
    D.ReturnFrame();
    Exit;
  B3575:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := Ord(v1 = v3);
    if v4=0 then begin D.Step(3604); goto B3604 end else begin D.Step(3581); goto B3581 end;
  B3581:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := LongInt(Int64(v5) + (3));
    v7 := KronosDivide(v6,6,kdDiv);
    v8 := LongInt(Int64(v7) * (6));
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Check(Int64(v9)+2)];
    v11 := LongInt(Int64(v10) + (3));
    v12 := KronosDivide(v11,5,kdDiv);
    v13 := LongInt(Int64(v12) * (5));
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v8);
    D.ResultWord(v13);
    PC := 3602;
    D.Enter(18,D.Frame^);
    Exit;
  B3602:
    begin D.Step(3667); goto B3667 end;
  B3604:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+4)] := 0;
    D.ReturnFrame();
    Exit;
  B3608:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := KronosDivide(v2,5,kdMod);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(3667); goto B3667 end else begin D.Step(3615); goto B3615 end;
  B3615:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 1);
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := KronosDivide(v7,6,kdDiv);
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Check(Int64(v9)+2)];
    v11 := KronosDivide(v10,5,kdDiv);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v8);
    D.ResultWord(v11);
    PC := 3631;
    D.Enter(21,D.Frame^);
    Exit;
  B3631:
    v1 := D.Argument();
    if (v1<0) or (v1>7) then D.Trap('range');
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3642); goto B3642 end else begin D.Step(3638); goto B3638 end;
  B3638:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+4)] := 0;
    D.ReturnFrame();
    Exit;
  B3642:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 5);
    if v2=0 then begin D.Step(3667); goto B3667 end else begin D.Step(3647); goto B3647 end;
  B3647:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(192) shr (v1 and 31)));
    if v2=0 then begin D.Step(3658); goto B3658 end else begin D.Step(3653); goto B3653 end;
  B3653:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3657;
    D.Enter(22,D.Frame^);
    Exit;
  B3657:
    D.ReturnFrame();
    Exit;
  B3658:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v6);
    PC := 3666;
    D.Enter(18,D.Frame^);
    Exit;
  B3666:
    D.ReturnFrame();
    Exit;
  B3667:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := KronosDivide(v2,6,kdMod);
    v4 := Ord((Cardinal(v3)<32) and Odd(Cardinal(35) shr (v3 and 31)));
    if v4=0 then begin D.Step(3832); goto B3832 end else begin D.Step(3676); goto B3676 end;
  B3676:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := KronosDivide(v2,5,kdMod);
    v4 := Ord((Cardinal(v3)<32) and Odd(Cardinal(19) shr (v3 and 31)));
    if v4=0 then begin D.Step(3832); goto B3832 end else begin D.Step(3685); goto B3685 end;
  B3685:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Ord(v2 = 5);
    if v3=0 then begin D.Step(3752); goto B3752 end else begin D.Step(3691); goto B3691 end;
  B3691:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := KronosDivide(v2,5,kdMod);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(3752); goto B3752 end else begin D.Step(3698); goto B3698 end;
  B3698:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 1);
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := LongInt(Int64(v7) + (3));
    v9 := KronosDivide(v8,6,kdDiv);
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := D.Words[D.Check(Int64(v10)+2)];
    v12 := LongInt(Int64(v11) + (3));
    v13 := KronosDivide(v12,5,kdDiv);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v9);
    D.ResultWord(v13);
    PC := 3718;
    D.Enter(21,D.Frame^);
    Exit;
  B3718:
    v1 := D.Argument();
    if (v1<0) or (v1>7) then D.Trap('range');
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3726); goto B3726 end else begin D.Step(3725); goto B3725 end;
  B3725:
    D.ReturnFrame();
    Exit;
  B3726:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 5);
    if v2=0 then begin D.Step(3832); goto B3832 end else begin D.Step(3731); goto B3731 end;
  B3731:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := LongInt(Int64(v4) + (3));
    v6 := KronosDivide(v5,6,kdDiv);
    v7 := LongInt(Int64(v6) * (6));
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(Int64(v8)+2)];
    v10 := LongInt(Int64(v9) + (3));
    v11 := KronosDivide(v10,5,kdDiv);
    v12 := LongInt(Int64(v11) * (5));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v7);
    D.ResultWord(v12);
    PC := 3751;
    D.Enter(18,D.Frame^);
    Exit;
  B3751:
    D.ReturnFrame();
    Exit;
  B3752:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := LongInt(Int64(v4) + (3));
    v6 := KronosDivide(v5,6,kdDiv);
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(Int64(v7)+2)];
    v9 := LongInt(Int64(v8) + (3));
    v10 := KronosDivide(v9,5,kdDiv);
    D.ResultWord(v2);
    D.ResultWord(v6);
    D.ResultWord(v10);
    PC := 3768;
    D.Enter(20,D.Frame^);
    Exit;
  B3768:
    v1 := D.Argument();
    if (v1<0) or (v1>7) then D.Trap('range');
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := Ord(v1 <> v3);
    if v4=0 then begin D.Step(3832); goto B3832 end else begin D.Step(3777); goto B3777 end;
  B3777:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 5);
    if v2=0 then begin D.Step(3804); goto B3804 end else begin D.Step(3782); goto B3782 end;
  B3782:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := LongInt(Int64(v3) + (3));
    v5 := KronosDivide(v4,6,kdDiv);
    v6 := LongInt(Int64(v5) * (6));
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(Int64(v7)+2)];
    v9 := LongInt(Int64(v8) + (3));
    v10 := KronosDivide(v9,5,kdDiv);
    v11 := LongInt(Int64(v10) * (5));
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(v6);
    D.ResultWord(v11);
    PC := 3802;
    D.Enter(18,D.Frame^);
    Exit;
  B3802:
    begin D.Step(3832); goto B3832 end;
  B3804:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3826); goto B3826 end else begin D.Step(3808); goto B3808 end;
  B3808:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := KronosDivide(v2,6,kdMod);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(3826); goto B3826 end else begin D.Step(3815); goto B3815 end;
  B3815:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := KronosDivide(v2,5,kdMod);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(3826); goto B3826 end else begin D.Step(3822); goto B3822 end;
  B3822:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+4)] := 0;
    D.ReturnFrame();
    Exit;
  B3826:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=0 then begin D.Step(3832); goto B3832 end else begin D.Step(3829); goto B3829 end;
  B3829:
    D.Trap('TRAP 72');
    Exit;
  B3832:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := Ord((v3>=0) and (v3<=4));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(3904); goto B3904 end else begin D.Step(3841); goto B3841 end;
  B3841:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B3844:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := LongInt(Int64(v5) - (1));
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(Int64(v7)+2)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v6);
    D.ResultWord(v8);
    PC := 3855;
    D.Enter(18,D.Frame^);
    Exit;
  B3855:
    D.ReturnFrame();
    Exit;
  B3856:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := LongInt(Int64(v5) + (1));
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(Int64(v7)+2)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v6);
    D.ResultWord(v8);
    PC := 3867;
    D.Enter(18,D.Frame^);
    Exit;
  B3867:
    D.ReturnFrame();
    Exit;
  B3868:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(Int64(v6)+2)];
    v8 := LongInt(Int64(v7) - (1));
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v8);
    PC := 3879;
    D.Enter(18,D.Frame^);
    Exit;
  B3879:
    D.ReturnFrame();
    Exit;
  B3880:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(Int64(v6)+2)];
    v8 := LongInt(Int64(v7) + (1));
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v8);
    PC := 3891;
    D.Enter(18,D.Frame^);
    Exit;
  B3891:
    D.ReturnFrame();
    Exit;
  B3892:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(Int64(v6)+2)];
    v8 := LongInt(Int64(v7) + (1));
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v8);
    PC := 3903;
    D.Enter(18,D.Frame^);
    Exit;
  B3903:
    D.ReturnFrame();
    Exit;
  B3904:
    v1 := D.Argument();
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine25;
  label B3906, B3929, B3935, B3960, B3967, B3979, B3981, B3989, B3997, B4022, B4029, B4035, B4037, B4045, B4051, B4054;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      3906: goto B3906;
      3929: goto B3929;
      3935: goto B3935;
      3960: goto B3960;
      3967: goto B3967;
      3979: goto B3979;
      3981: goto B3981;
      3989: goto B3989;
      3997: goto B3997;
      4022: goto B4022;
      4029: goto B4029;
      4035: goto B4035;
      4037: goto B4037;
      4045: goto B4045;
      4051: goto B4051;
      4054: goto B4054;
    else D.Trap('invalid continuation') end;
  B3906:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(8)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := LongInt(Int64(v2) + (6));
    v4 := D.Check(v3);
    D.Words[v4] := D.Words[v4] and not (1 shl 1);
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := KronosDivide(v6,6,kdDiv);
    D.Words[D.Check(D.Frame^+5)] := v7;
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := D.Words[D.Check(Int64(v8)+2)];
    v10 := KronosDivide(v9,5,kdDiv);
    D.Words[D.Check(D.Frame^+6)] := v10;
    v11 := D.Words[D.Global(8)];
    D.ResultWord(v11);
    D.ResultWord(0);
    PC := 3929;
    D.Enter(6,D.Frame^);
    Exit;
  B3929:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Ord(v2 = 6);
    if v3=0 then begin D.Step(3997); goto B3997 end else begin D.Step(3935); goto B3935 end;
  B3935:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>25) then D.Trap('range');
    v4 := LongInt(Cardinal(v3) shl (4 and 31));
    v5 := LongInt(Int64(v1) + (v4));
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := LongInt(Int64(v6) + (1));
    if (v7<0) or (v7>15) then D.Trap('range');
    D.Words[D.Check(Int64(v5)+(v7))] := 1;
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := LongInt(Int64(v8) - (1));
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := LongInt(Int64(v10) + (1));
    D.ResultWord(v9);
    D.ResultWord(v11);
    D.ResultWord(1);
    PC := 3960;
    D.Enter(4,D.Frame^);
    Exit;
  B3960:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := Ord(v2 <> v4);
    if v5=0 then begin D.Step(3989); goto B3989 end else begin D.Step(3967); goto B3967 end;
  B3967:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := KronosDivide(v4,6,kdDiv);
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(Int64(v6)+2)];
    v8 := KronosDivide(v7,5,kdDiv);
    D.ResultWord(v2);
    D.ResultWord(v5);
    D.ResultWord(v8);
    PC := 3979;
    D.Enter(20,D.Frame^);
    Exit;
  B3979:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3989); goto B3989 end else begin D.Step(3981); goto B3981 end;
  B3981:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    if (v2<0) or (v2>7) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+3)] := v2;
    begin D.Step(4051); goto B4051 end;
  B3989:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+3)] := 3;
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+4)] := 0;
    begin D.Step(4051); goto B4051 end;
  B3997:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v2) + (1));
    if (v3<0) or (v3>25) then D.Trap('range');
    v4 := LongInt(Cardinal(v3) shl (4 and 31));
    v5 := LongInt(Int64(v1) + (v4));
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := LongInt(Int64(v6) + (1));
    if (v7<0) or (v7>15) then D.Trap('range');
    D.Words[D.Check(Int64(v5)+(v7))] := 1;
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := LongInt(Int64(v8) + (1));
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := LongInt(Int64(v10) + (1));
    D.ResultWord(v9);
    D.ResultWord(v11);
    D.ResultWord(1);
    PC := 4022;
    D.Enter(4,D.Frame^);
    Exit;
  B4022:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := Ord(v2 <> v4);
    if v5=0 then begin D.Step(4045); goto B4045 end else begin D.Step(4029); goto B4029 end;
  B4029:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 4035;
    D.Enter(20,D.Frame^);
    Exit;
  B4035:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4045); goto B4045 end else begin D.Step(4037); goto B4037 end;
  B4037:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    if (v2<0) or (v2>7) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+3)] := v2;
    begin D.Step(4051); goto B4051 end;
  B4045:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+3)] := 3;
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+4)] := 0;
    begin D.Step(4051); goto B4051 end;
  B4051:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 4054;
    D.Enter(5,D.Frame^);
    Exit;
  B4054:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine27;
  label B4055;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      4055: goto B4055;
    else D.Trap('invalid continuation') end;
  B4055:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := LongInt(Int64(v4) - (v6));
    v8 := Abs(v7);
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(Int64(v9)+2)];
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := D.Words[D.Check(Int64(v11)+2)];
    v13 := LongInt(Int64(v10) - (v12));
    v14 := Abs(v13);
    v15 := LongInt(Int64(v8) + (v14));
    D.ResultWord(v15);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine26;
  label B4073, B4086, B4103, B4113, B4117, B4119, B4126, B4139, B4145, B4155, B4158, B4167;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      4073: goto B4073;
      4086: goto B4086;
      4103: goto B4103;
      4113: goto B4113;
      4117: goto B4117;
      4119: goto B4119;
      4126: goto B4126;
      4139: goto B4139;
      4145: goto B4145;
      4155: goto B4155;
      4158: goto B4158;
      4167: goto B4167;
    else D.Trap('invalid continuation') end;
  B4073:
    D.Reserve(6);
    D.Words[D.Check(D.Frame^+4)] := 0;
    v1 := D.Words[D.Global(10)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(4167); goto B4167 end else begin D.Step(4086); goto B4086 end;
  B4086:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>5) then D.Trap('range');
    v3 := LongInt(Cardinal(v2) shl (3 and 31));
    v4 := LongInt(Int64(v1) + (v3));
    D.Words[D.Check(D.Frame^+9)] := v4;
    v5 := D.Words[D.Global(9)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    if (v6<0) or (v6>5) then D.Trap('range');
    v7 := LongInt(Cardinal(v6) shl (3 and 31));
    v8 := LongInt(Int64(v5) + (v7));
    D.ResultWord(v8);
    PC := 4103;
    D.Enter(24,D.Frame^);
    Exit;
  B4103:
    v1 := D.Words[D.Global(8)];
    v2 := D.Words[D.Global(9)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>5) then D.Trap('range');
    v4 := LongInt(Cardinal(v3) shl (3 and 31));
    v5 := LongInt(Int64(v2) + (v4));
    D.ResultWord(v1);
    D.ResultWord(v5);
    PC := 4113;
    D.Enter(27,D.Frame^);
    Exit;
  B4113:
    v1 := D.Argument();
    v2 := Ord(v1 < 5);
    if v2=0 then begin D.Step(4119); goto B4119 end else begin D.Step(4117); goto B4117 end;
  B4117:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B4119:
    v1 := D.Words[D.Global(8)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(192) shr (v2 and 31)));
    if v3=0 then begin D.Step(4158); goto B4158 end else begin D.Step(4126); goto B4126 end;
  B4126:
    v1 := D.Words[D.Global(8)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := LongInt(Int64(v2) - (v4));
    D.Words[D.Check(D.Frame^+5)] := v5;
    v6 := D.Words[D.Global(8)];
    v7 := D.Words[D.Check(Int64(v6)+2)];
    v8 := D.Words[D.Check(D.Frame^+9)];
    v9 := D.Words[D.Check(Int64(v8)+2)];
    v10 := Ord(v7 = v9);
    if v10=0 then begin D.Step(4158); goto B4158 end else begin D.Step(4139); goto B4139 end;
  B4139:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Abs(v1);
    v3 := Ord(v2 < 9);
    if v3=0 then begin D.Step(4158); goto B4158 end else begin D.Step(4145); goto B4145 end;
  B4145:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 > 0);
    v3 := D.Words[D.Global(8)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := Ord(v4 = 6);
    v6 := Ord(v2 = v5);
    if v6=0 then begin D.Step(4158); goto B4158 end else begin D.Step(4155); goto B4155 end;
  B4155:
    v1 := D.Words[D.Global(8)];
    D.ResultWord(v1);
    PC := 4158;
    D.Enter(25,D.Frame^);
    Exit;
  B4158:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(4086); goto B4086 end else begin D.Step(4167); goto B4167 end;
  B4167:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine28;
  label B4169, B4181, B4188, B4214, B4218, B4234, B4239, B4243, B4251, B4255, B4271, B4288, B4297, B4306;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      4169: goto B4169;
      4181: goto B4181;
      4188: goto B4188;
      4214: goto B4214;
      4218: goto B4218;
      4234: goto B4234;
      4239: goto B4239;
      4243: goto B4243;
      4251: goto B4251;
      4255: goto B4255;
      4271: goto B4271;
      4288: goto B4288;
      4297: goto B4297;
      4306: goto B4306;
    else D.Trap('invalid continuation') end;
  B4169:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := KronosDivide(v3,6,kdMod);
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(4234); goto B4234 end else begin D.Step(4181); goto B4181 end;
  B4181:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := KronosDivide(v2,5,kdMod);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(4234); goto B4234 end else begin D.Step(4188); goto B4188 end;
  B4188:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := KronosDivide(v2,6,kdDiv);
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := KronosDivide(v5,5,kdDiv);
    D.Words[D.Check(D.Frame^+6)] := v6;
    v7 := D.Words[D.Global(5)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    if (v8<0) or (v8>25) then D.Trap('range');
    v9 := LongInt(Cardinal(v8) shl (4 and 31));
    v10 := LongInt(Int64(v7) + (v9));
    v11 := D.Words[D.Check(D.Frame^+6)];
    if (v11<0) or (v11>15) then D.Trap('range');
    v12 := D.Words[D.Check(Int64(v10)+(v11))];
    v13 := Ord(v12 = 7);
    if v13=0 then begin D.Step(4234); goto B4234 end else begin D.Step(4214); goto B4214 end;
  B4214:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 4218;
    D.Enter(4,D.Frame^);
    Exit;
  B4218:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>25) then D.Trap('range');
    v3 := LongInt(Cardinal(v2) shl (4 and 31));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(D.Frame^+6)];
    if (v5<0) or (v5>15) then D.Trap('range');
    D.Words[D.Check(Int64(v4)+(v5))] := 0;
    v6 := D.Global(16);
    Dec(D.Words[D.Check(v6)],1);
    begin D.Step(4234); goto B4234 end;
  B4234:
    v1 := D.Words[D.Global(16)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4306); goto B4306 end else begin D.Step(4239); goto B4239 end;
  B4239:
    v1 := D.Words[D.Global(17)];
    if v1=0 then begin D.Step(4306); goto B4306 end else begin D.Step(4243); goto B4243 end;
  B4243:
    D.Words[D.Global(17)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+8)] := 25;
    begin D.Step(4251); goto B4251 end;
  B4251:
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+9)] := 15;
    begin D.Step(4255); goto B4255 end;
  B4255:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>25) then D.Trap('range');
    v3 := LongInt(Cardinal(v2) shl (4 and 31));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(D.Frame^+6)];
    if (v5<0) or (v5>15) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v4)+(v5))];
    v7 := Ord(v6 = 6);
    if v7=0 then begin D.Step(4288); goto B4288 end else begin D.Step(4271); goto B4271 end;
  B4271:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>25) then D.Trap('range');
    v3 := LongInt(Cardinal(v2) shl (4 and 31));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(D.Frame^+6)];
    if (v5<0) or (v5>15) then D.Trap('range');
    D.Words[D.Check(Int64(v4)+(v5))] := 3;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(1);
    PC := 4288;
    D.Enter(4,D.Frame^);
    Exit;
  B4288:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(4255); goto B4255 end else begin D.Step(4297); goto B4297 end;
  B4297:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(4251); goto B4251 end else begin D.Step(4306); goto B4306 end;
  B4306:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Global(16)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := Ord(v4=0);
    D.ResultWord(v5);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine30;
  label B4313, B4328, B4331, B4336, B4341, B4346, B4351;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      4313: goto B4313;
      4328: goto B4328;
      4331: goto B4331;
      4336: goto B4336;
      4341: goto B4341;
      4346: goto B4346;
      4351: goto B4351;
    else D.Trap('invalid continuation') end;
  B4313:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+61;
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) - (1));
    v5 := Ord((v4>=0) and (v4<=3));
    D.ResultWord(v4);
    if v5=0 then begin D.Step(4351); goto B4351 end else begin D.Step(4328); goto B4328 end;
  B4328:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B4331:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := Ord(v2 < 0);
    D.ResultWord(v3);
    D.ReturnFrame();
    Exit;
  B4336:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := Ord(v2 > 0);
    D.ResultWord(v3);
    D.ReturnFrame();
    Exit;
  B4341:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 < 0);
    D.ResultWord(v3);
    D.ReturnFrame();
    Exit;
  B4346:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 > 0);
    D.ResultWord(v3);
    D.ReturnFrame();
    Exit;
  B4351:
    v1 := D.Argument();
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine32;
  label B4354, B4358, B4363, B4370, B4374, B4378, B4381, B4386, B4393, B4397, B4401;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      4354: goto B4354;
      4358: goto B4358;
      4363: goto B4363;
      4370: goto B4370;
      4374: goto B4374;
      4378: goto B4378;
      4381: goto B4381;
      4386: goto B4386;
      4393: goto B4393;
      4397: goto B4397;
      4401: goto B4401;
    else D.Trap('invalid continuation') end;
  B4354:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=0 then begin D.Step(4378); goto B4378 end else begin D.Step(4358); goto B4358 end;
  B4358:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(v2)];
    D.ResultWord(v1);
    PC := 4363;
    D.Enter(30,v3);
    Exit;
  B4363:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(v3)];
    D.ResultWord(v2);
    PC := 4370;
    D.Enter(30,v4);
    Exit;
  B4370:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := Ord(v3 > v2);
    if v4=0 then begin D.Step(4378); goto B4378 end else begin D.Step(4374); goto B4374 end;
  B4374:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if (v1<0) or (v1>7) then D.Trap('range');
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B4378:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(4401); goto B4401 end else begin D.Step(4381); goto B4381 end;
  B4381:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(v2)];
    D.ResultWord(v1);
    PC := 4386;
    D.Enter(30,v3);
    Exit;
  B4386:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(v3)];
    D.ResultWord(v2);
    PC := 4393;
    D.Enter(30,v4);
    Exit;
  B4393:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := Ord(v3 > v2);
    if v4=0 then begin D.Step(4401); goto B4401 end else begin D.Step(4397); goto B4397 end;
  B4397:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if (v1<0) or (v1>7) then D.Trap('range');
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B4401:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    if (v2<0) or (v2>7) then D.Trap('range');
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine31;
  label B4406, B4421, B4424, B4432, B4435, B4443, B4446;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      4406: goto B4406;
      4421: goto B4421;
      4424: goto B4424;
      4432: goto B4432;
      4435: goto B4435;
      4443: goto B4443;
      4446: goto B4446;
    else D.Trap('invalid continuation') end;
  B4406:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+65;
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) - (1));
    v5 := Ord((v4>=0) and (v4<=3));
    D.ResultWord(v4);
    if v5=0 then begin D.Step(4446); goto B4446 end else begin D.Step(4421); goto B4421 end;
  B4421:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B4424:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+14)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+15)];
    D.ResultWord(3);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 4432;
    D.Enter(32,D.Frame^);
    Exit;
  B4432:
    v1 := D.Argument();
    if (v1<0) or (v1>7) then D.Trap('range');
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B4435:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+12)];
    D.ResultWord(1);
    D.ResultWord(2);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 4443;
    D.Enter(32,D.Frame^);
    Exit;
  B4443:
    v1 := D.Argument();
    if (v1<0) or (v1>7) then D.Trap('range');
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B4446:
    v1 := D.Argument();
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>7) then D.Trap('range');
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine33;
  label B4451, B4462, B4470, B4474, B4480, B4484, B4486, B4492, B4496, B4498, B4504, B4508, B4510, B4516, B4520, B4522, B4526, B4527, B4537, B4540, B4544, B4546, B4550, B4552, B4556, B4558, B4562, B4564, B4568, B4577;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      4451: goto B4451;
      4462: goto B4462;
      4470: goto B4470;
      4474: goto B4474;
      4480: goto B4480;
      4484: goto B4484;
      4486: goto B4486;
      4492: goto B4492;
      4496: goto B4496;
      4498: goto B4498;
      4504: goto B4504;
      4508: goto B4508;
      4510: goto B4510;
      4516: goto B4516;
      4520: goto B4520;
      4522: goto B4522;
      4526: goto B4526;
      4527: goto B4527;
      4537: goto B4537;
      4540: goto B4540;
      4544: goto B4544;
      4546: goto B4546;
      4550: goto B4550;
      4552: goto B4552;
      4556: goto B4556;
      4558: goto B4558;
      4562: goto B4562;
      4564: goto B4564;
      4568: goto B4568;
      4577: goto B4577;
    else D.Trap('invalid continuation') end;
  B4451:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+69;
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v3);
    PC := 4462;
    D.Enter(31,v4);
    Exit;
  B4462:
    v1 := D.Argument();
    if (v1<0) or (v1>7) then D.Trap('range');
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(4474); goto B4474 end else begin D.Step(4470); goto B4470 end;
  B4470:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if (v1<0) or (v1>7) then D.Trap('range');
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B4474:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := Ord(v2 > 0);
    if v3=0 then begin D.Step(4486); goto B4486 end else begin D.Step(4480); goto B4480 end;
  B4480:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+12)];
    if v2=0 then begin D.Step(4486); goto B4486 end else begin D.Step(4484); goto B4484 end;
  B4484:
    D.ResultWord(2);
    D.ReturnFrame();
    Exit;
  B4486:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(4498); goto B4498 end else begin D.Step(4492); goto B4492 end;
  B4492:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    if v2=0 then begin D.Step(4498); goto B4498 end else begin D.Step(4496); goto B4496 end;
  B4496:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B4498:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 > 0);
    if v3=0 then begin D.Step(4510); goto B4510 end else begin D.Step(4504); goto B4504 end;
  B4504:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+15)];
    if v2=0 then begin D.Step(4510); goto B4510 end else begin D.Step(4508); goto B4508 end;
  B4508:
    D.ResultWord(4);
    D.ReturnFrame();
    Exit;
  B4510:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(4522); goto B4522 end else begin D.Step(4516); goto B4516 end;
  B4516:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+14)];
    if v2=0 then begin D.Step(4522); goto B4522 end else begin D.Step(4520); goto B4520 end;
  B4520:
    D.ResultWord(3);
    D.ReturnFrame();
    Exit;
  B4522:
    v1 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v1)+11)] := 16;
    begin D.Step(4526); goto B4526 end;
  B4526:
    PC := 4527;
    D.Enter(1,D.Frame^);
    Exit;
  B4527:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) + (v2));
    v5 := v4 and (3);
    v6 := Ord((v5>=0) and (v5<=3));
    D.ResultWord(v5);
    if v6=0 then begin D.Step(4564); goto B4564 end else begin D.Step(4537); goto B4537 end;
  B4537:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B4540:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+12)];
    if v2=0 then begin D.Step(4568); goto B4568 end else begin D.Step(4544); goto B4544 end;
  B4544:
    D.ResultWord(2);
    D.ReturnFrame();
    Exit;
  B4546:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    if v2=0 then begin D.Step(4568); goto B4568 end else begin D.Step(4550); goto B4550 end;
  B4550:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B4552:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+15)];
    if v2=0 then begin D.Step(4568); goto B4568 end else begin D.Step(4556); goto B4556 end;
  B4556:
    D.ResultWord(4);
    D.ReturnFrame();
    Exit;
  B4558:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+14)];
    if v2=0 then begin D.Step(4568); goto B4568 end else begin D.Step(4562); goto B4562 end;
  B4562:
    D.ResultWord(3);
    D.ReturnFrame();
    Exit;
  B4564:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B4568:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (11));
    Dec(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+11)];
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(4526); goto B4526 end else begin D.Step(4577); goto B4577 end;
  B4577:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine29;
  label B4579, B4608, B4645, B4653, B4661, B4669, B4696, B4702, B4706, B4723, B4740, B4749, B4759, B4769, B4794, B4796, B4803, B4822, B4828, B4843, B4865, B4867, B4889, B4891, B4897, B4904, B4908, B4914, B4920, B4927, B4928, B4930, B4938, B4944, B4949, B4953, B4958, B4961, B4962, B4970, B4978, B4984, B4989, B4997, B5003, B5010, B5017, B5025, B5036;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19: LongInt;
  begin
    case PC of
      4579: goto B4579;
      4608: goto B4608;
      4645: goto B4645;
      4653: goto B4653;
      4661: goto B4661;
      4669: goto B4669;
      4696: goto B4696;
      4702: goto B4702;
      4706: goto B4706;
      4723: goto B4723;
      4740: goto B4740;
      4749: goto B4749;
      4759: goto B4759;
      4769: goto B4769;
      4794: goto B4794;
      4796: goto B4796;
      4803: goto B4803;
      4822: goto B4822;
      4828: goto B4828;
      4843: goto B4843;
      4865: goto B4865;
      4867: goto B4867;
      4889: goto B4889;
      4891: goto B4891;
      4897: goto B4897;
      4904: goto B4904;
      4908: goto B4908;
      4914: goto B4914;
      4920: goto B4920;
      4927: goto B4927;
      4928: goto B4928;
      4930: goto B4930;
      4938: goto B4938;
      4944: goto B4944;
      4949: goto B4949;
      4953: goto B4953;
      4958: goto B4958;
      4961: goto B4961;
      4962: goto B4962;
      4970: goto B4970;
      4978: goto B4978;
      4984: goto B4984;
      4989: goto B4989;
      4997: goto B4997;
      5003: goto B5003;
      5010: goto B5010;
      5017: goto B5017;
      5025: goto B5025;
      5036: goto B5036;
    else D.Trap('invalid continuation') end;
  B4579:
    D.Reserve(14);
    v1 := D.Words[D.Global(8)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(v2) + (3));
    v4 := KronosDivide(v3,5,kdDiv);
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := D.Words[D.Global(8)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := LongInt(Int64(v6) + (3));
    v8 := KronosDivide(v7,6,kdDiv);
    D.Words[D.Check(D.Frame^+4)] := v8;
    D.Words[D.Check(D.Frame^+8)] := 0;
    v9 := D.Words[D.Global(10)];
    v10 := LongInt(Int64(v9) - (1));
    D.Words[D.Check(D.Frame^+16)] := v10;
    v11 := Ord(v10 >= 0);
    if v11=0 then begin D.Step(5036); goto B5036 end else begin D.Step(4608); goto B4608 end;
  B4608:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>5) then D.Trap('range');
    v3 := LongInt(Cardinal(v2) shl (3 and 31));
    v4 := LongInt(Int64(v1) + (v3));
    D.Words[D.Check(D.Frame^+17)] := v4;
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := LongInt(Int64(v5) + (3));
    v7 := KronosDivide(v6,6,kdDiv);
    D.Words[D.Check(D.Frame^+9)] := v7;
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(D.Frame^+9)];
    v10 := LongInt(Int64(v8) - (v9));
    D.Words[D.Check(D.Frame^+6)] := v10;
    v11 := D.Words[D.Check(D.Frame^+17)];
    v12 := D.Words[D.Check(Int64(v11)+2)];
    v13 := LongInt(Int64(v12) + (3));
    v14 := KronosDivide(v13,5,kdDiv);
    D.Words[D.Check(D.Frame^+10)] := v14;
    v15 := D.Words[D.Check(D.Frame^+5)];
    v16 := D.Words[D.Check(D.Frame^+10)];
    v17 := LongInt(Int64(v15) - (v16));
    D.Words[D.Check(D.Frame^+7)] := v17;
    v18 := D.Words[D.Check(D.Frame^+9)];
    v19 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(1);
    D.ResultWord(v18);
    D.ResultWord(v19);
    PC := 4645;
    D.Enter(20,D.Frame^);
    Exit;
  B4645:
    v1 := D.Argument();
    v2 := Ord(v1 <> 0);
    D.Words[D.Check(D.Frame^+13)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(3);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 4653;
    D.Enter(20,D.Frame^);
    Exit;
  B4653:
    v1 := D.Argument();
    v2 := Ord(v1 <> 0);
    D.Words[D.Check(D.Frame^+14)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 4661;
    D.Enter(20,D.Frame^);
    Exit;
  B4661:
    v1 := D.Argument();
    v2 := Ord(v1 <> 0);
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(4);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 4669;
    D.Enter(20,D.Frame^);
    Exit;
  B4669:
    v1 := D.Argument();
    v2 := Ord(v1 <> 0);
    D.Words[D.Check(D.Frame^+15)] := v2;
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := D.Words[D.Check(D.Frame^+13)];
    v5 := LongInt(Int64(v3) + (v4));
    v6 := D.Words[D.Check(D.Frame^+14)];
    v7 := LongInt(Int64(v5) + (v6));
    v8 := D.Words[D.Check(D.Frame^+15)];
    v9 := LongInt(Int64(v7) + (v8));
    D.Words[D.Check(D.Frame^+11)] := v9;
    v10 := D.Words[D.Global(5)];
    v11 := D.Words[D.Check(D.Frame^+9)];
    if (v11<0) or (v11>25) then D.Trap('range');
    v12 := LongInt(Cardinal(v11) shl (4 and 31));
    v13 := LongInt(Int64(v10) + (v12));
    v14 := D.Words[D.Check(D.Frame^+10)];
    if (v14<0) or (v14>15) then D.Trap('range');
    v15 := D.Words[D.Check(Int64(v13)+(v14))];
    v16 := Ord(v15 = 7);
    if v16=0 then begin D.Step(4723); goto B4723 end else begin D.Step(4696); goto B4696 end;
  B4696:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(4723); goto B4723 end else begin D.Step(4702); goto B4702 end;
  B4702:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 4706;
    D.Enter(4,D.Frame^);
    Exit;
  B4706:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    if (v2<0) or (v2>25) then D.Trap('range');
    v3 := LongInt(Cardinal(v2) shl (4 and 31));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(D.Frame^+10)];
    if (v5<0) or (v5>15) then D.Trap('range');
    D.Words[D.Check(Int64(v4)+(v5))] := 0;
    v6 := D.Words[D.Check(D.Frame^+17)];
    D.Words[D.Check(Int64(v6)+7)] := 1;
    begin D.Step(4723); goto B4723 end;
  B4723:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    if (v2<0) or (v2>25) then D.Trap('range');
    v3 := LongInt(Cardinal(v2) shl (4 and 31));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(D.Frame^+10)];
    if (v5<0) or (v5>15) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v4)+(v5))];
    v7 := Ord(v6 = 17);
    if v7=0 then begin D.Step(4904); goto B4904 end else begin D.Step(4740); goto B4740 end;
  B4740:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(24) shr (v2 and 31)));
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(4904); goto B4904 end else begin D.Step(4749); goto B4749 end;
  B4749:
    v1 := D.Words[D.Check(D.Frame^+17)];
    D.Words[D.Check(Int64(v1)+4)] := 0;
    v2 := D.Words[D.Check(D.Frame^+17)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(4796); goto B4796 end else begin D.Step(4759); goto B4759 end;
  B4759:
    v1 := D.Words[D.Check(D.Frame^+17)];
    D.Words[D.Check(Int64(v1)+5)] := 50;
    v2 := D.Words[D.Check(D.Frame^+17)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    if v3=0 then begin D.Step(5010); goto B5010 end else begin D.Step(4769); goto B4769 end;
  B4769:
    v1 := D.Words[D.Check(D.Frame^+17)];
    D.Words[D.Check(Int64(v1)+7)] := 0;
    v2 := D.Words[D.Global(5)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    if (v3<0) or (v3>25) then D.Trap('range');
    v4 := LongInt(Cardinal(v3) shl (4 and 31));
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := LongInt(Int64(v6) - (1));
    if (v7<0) or (v7>15) then D.Trap('range');
    D.Words[D.Check(Int64(v5)+(v7))] := 7;
    v8 := D.Words[D.Check(D.Frame^+9)];
    v9 := D.Words[D.Check(D.Frame^+10)];
    v10 := LongInt(Int64(v9) - (1));
    D.ResultWord(v8);
    D.ResultWord(v10);
    D.ResultWord(1);
    PC := 4794;
    D.Enter(4,D.Frame^);
    Exit;
  B4794:
    begin D.Step(5010); goto B5010 end;
  B4796:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(4897); goto B4897 end else begin D.Step(4803); goto B4803 end;
  B4803:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    if (v2<0) or (v2>25) then D.Trap('range');
    v3 := LongInt(Cardinal(v2) shl (4 and 31));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := LongInt(Int64(v5) - (1));
    if (v6<0) or (v6>15) then D.Trap('range');
    v7 := D.Words[D.Check(Int64(v4)+(v6))];
    v8 := Ord((Cardinal(v7)<32) and Odd(Cardinal(193) shr (v7 and 31)));
    if v8=0 then begin D.Step(4891); goto B4891 end else begin D.Step(4822); goto B4822 end;
  B4822:
    v1 := D.Words[D.Check(D.Frame^+17)];
    D.ResultWord(v1);
    D.SaveValues();
    D.ResultWord(1);
    PC := 4828;
    D.Enter(33,D.Frame^);
    Exit;
  B4828:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    if (v2<0) or (v2>7) then D.Trap('range');
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+4)] := v2;
    v4 := D.Words[D.Check(D.Frame^+17)];
    D.Words[D.Check(Int64(v4)+5)] := 0;
    v5 := D.Words[D.Check(D.Frame^+17)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    v7 := Ord(v6 = 3);
    if v7=0 then begin D.Step(4867); goto B4867 end else begin D.Step(4843); goto B4843 end;
  B4843:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>5) then D.Trap('range');
    v3 := LongInt(Cardinal(v2) shl (3 and 31));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(D.Frame^+17)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := LongInt(Int64(v7) - (1));
    v9 := LongInt(Int64(v8) * (6));
    v10 := D.Words[D.Check(D.Frame^+10)];
    v11 := LongInt(Int64(v10) - (1));
    v12 := LongInt(Int64(v11) * (5));
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v9);
    D.ResultWord(v12);
    PC := 4865;
    D.Enter(18,D.Frame^);
    Exit;
  B4865:
    begin D.Step(5010); goto B5010 end;
  B4867:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>5) then D.Trap('range');
    v3 := LongInt(Cardinal(v2) shl (3 and 31));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(D.Frame^+17)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := LongInt(Int64(v7) + (1));
    v9 := LongInt(Int64(v8) * (6));
    v10 := D.Words[D.Check(D.Frame^+10)];
    v11 := LongInt(Int64(v10) - (1));
    v12 := LongInt(Int64(v11) * (5));
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v9);
    D.ResultWord(v12);
    PC := 4889;
    D.Enter(18,D.Frame^);
    Exit;
  B4889:
    begin D.Step(5010); goto B5010 end;
  B4891:
    v1 := D.Words[D.Check(D.Frame^+17)];
    D.Words[D.Check(Int64(v1)+5)] := 5;
    begin D.Step(5010); goto B5010 end;
  B4897:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := LongInt(Int64(v1) + (5));
    Dec(D.Words[D.Check(v2)],1);
    begin D.Step(5010); goto B5010 end;
  B4904:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4914); goto B4914 end else begin D.Step(4908); goto B4908 end;
  B4908:
    v1 := D.Words[D.Check(D.Frame^+17)];
    D.Words[D.Check(Int64(v1)+4)] := 0;
    begin D.Step(5010); goto B5010 end;
  B4914:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2=0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(4928); goto B4928 end end else begin D.Step(4920); goto B4920 end;
  B4920:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 4927;
    D.Enter(20,D.Frame^);
    Exit;
  B4927:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    D.ResultWord(v2);
    begin D.Step(4928); goto B4928 end;
  B4928:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4944); goto B4944 end else begin D.Step(4930); goto B4930 end;
  B4930:
    v1 := D.Words[D.Check(D.Frame^+17)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+17)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    D.ResultWord(v3);
    PC := 4938;
    D.Enter(33,D.Frame^);
    Exit;
  B4938:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    if (v2<0) or (v2>7) then D.Trap('range');
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+4)] := v2;
    begin D.Step(5010); goto B5010 end;
  B4944:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 = 2);
    if v2=0 then begin D.Step(4984); goto B4984 end else begin D.Step(4949); goto B4949 end;
  B4949:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4984); goto B4984 end else begin D.Step(4953); goto B4953 end;
  B4953:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.ResultWord(v2);
    PC := 4958;
    D.Enter(30,D.Frame^);
    Exit;
  B4958:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4984); goto B4984 end else begin D.Step(4961); goto B4961 end;
  B4961:
    PC := 4962;
    D.Enter(1,D.Frame^);
    Exit;
  B4962:
    v1 := D.Argument();
    v2 := v1 and (1);
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := v3 and (1);
    v5 := Ord(v2 = v4);
    if v5=0 then begin D.Step(4984); goto B4984 end else begin D.Step(4970); goto B4970 end;
  B4970:
    v1 := D.Words[D.Check(D.Frame^+17)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+17)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    D.ResultWord(v3);
    PC := 4978;
    D.Enter(33,D.Frame^);
    Exit;
  B4978:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    if (v2<0) or (v2>7) then D.Trap('range');
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+4)] := v2;
    begin D.Step(5010); goto B5010 end;
  B4984:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 > 2);
    if v2=0 then begin D.Step(5003); goto B5003 end else begin D.Step(4989); goto B4989 end;
  B4989:
    v1 := D.Words[D.Check(D.Frame^+17)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+17)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    D.ResultWord(v3);
    PC := 4997;
    D.Enter(31,D.Frame^);
    Exit;
  B4997:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    if (v2<0) or (v2>7) then D.Trap('range');
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+4)] := v2;
    begin D.Step(5010); goto B5010 end;
  B5003:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    if (v2<0) or (v2>7) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+4)] := v2;
    begin D.Step(5010); goto B5010 end;
  B5010:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2 = 5);
    if v3=0 then begin D.Step(5025); goto B5025 end else begin D.Step(5017); goto B5017 end;
  B5017:
    v1 := D.Words[D.Check(D.Frame^+17)];
    D.Words[D.Check(Int64(v1)+5)] := 0;
    v2 := D.Words[D.Check(D.Frame^+17)];
    D.Words[D.Check(Int64(v2)+4)] := 0;
    begin D.Step(5025); goto B5025 end;
  B5025:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(4608); goto B4608 end else begin D.Step(5036); goto B5036 end;
  B5036:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine34;
  label B5037, B5050, B5064, B5071, B5080, B5085, B5088, B5090, B5092, B5105;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      5037: goto B5037;
      5050: goto B5050;
      5064: goto B5064;
      5071: goto B5071;
      5080: goto B5080;
      5085: goto B5085;
      5088: goto B5088;
      5090: goto B5090;
      5092: goto B5092;
      5105: goto B5105;
    else D.Trap('invalid continuation') end;
  B5037:
    D.Reserve(3);
    D.Words[D.Check(D.Frame^+4)] := 0;
    v1 := D.Words[D.Global(12)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(5105); goto B5105 end else begin D.Step(5050); goto B5050 end;
  B5050:
    v1 := D.Words[D.Global(11)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*3);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := Ord(v4 < 48);
    if v5=0 then begin D.Step(5080); goto B5080 end else begin D.Step(5064); goto B5064 end;
  B5064:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := v2 and (15);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(5080); goto B5080 end else begin D.Step(5071); goto B5071 end;
  B5071:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := SarLongInt(v6,4 and 31);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v7);
    PC := 5080;
    D.Enter(7,D.Frame^);
    Exit;
  B5080:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(5092); goto B5092 end else begin D.Step(5085); goto B5085 end;
  B5085:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 5088;
    D.Enter(16,D.Frame^);
    Exit;
  B5088:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5092); goto B5092 end else begin D.Step(5090); goto B5090 end;
  B5090:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B5092:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (2));
    Dec(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+4)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(5050); goto B5050 end else begin D.Step(5105); goto B5105 end;
  B5105:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine35;
  label B5107, B5114, B5117, B5121, B5126, B5128, B5131, B5134, B5137, B5140, B5143, B5146, B5148, B5150, B5153, B5157, B5162, B5171, B5174, B5179, B5184, B5189, B5194, B5199, B5204, B5216, B5228, B5229, B5232, B5234, B5235, B5238, B5241, B5244, B5247, B5253, B5255, B5257, B5259, B5261, B5263, B5265, B5266, B5272, B5274;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      5107: goto B5107;
      5114: goto B5114;
      5117: goto B5117;
      5121: goto B5121;
      5126: goto B5126;
      5128: goto B5128;
      5131: goto B5131;
      5134: goto B5134;
      5137: goto B5137;
      5140: goto B5140;
      5143: goto B5143;
      5146: goto B5146;
      5148: goto B5148;
      5150: goto B5150;
      5153: goto B5153;
      5157: goto B5157;
      5162: goto B5162;
      5171: goto B5171;
      5174: goto B5174;
      5179: goto B5179;
      5184: goto B5184;
      5189: goto B5189;
      5194: goto B5194;
      5199: goto B5199;
      5204: goto B5204;
      5216: goto B5216;
      5228: goto B5228;
      5229: goto B5229;
      5232: goto B5232;
      5234: goto B5234;
      5235: goto B5235;
      5238: goto B5238;
      5241: goto B5241;
      5244: goto B5244;
      5247: goto B5247;
      5253: goto B5253;
      5255: goto B5255;
      5257: goto B5257;
      5259: goto B5259;
      5261: goto B5261;
      5263: goto B5263;
      5265: goto B5265;
      5266: goto B5266;
      5272: goto B5272;
      5274: goto B5274;
    else D.Trap('invalid continuation') end;
  B5107:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+73;
    D.Words[D.Check(D.Frame^+8)] := v2;
    begin D.Step(5114); goto B5114 end;
  B5114:
    PC := 5117;
    D.Invoke(D.Target(2),5);
    Exit;
  B5117:
    v1 := D.Argument();
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(5128); goto B5128 end else begin D.Step(5121); goto B5121 end;
  B5121:
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    PC := 5126;
    D.Invoke(D.Target(2),1);
    Exit;
  B5126:
    begin D.Step(5114); goto B5114 end;
  B5128:
    PC := 5131;
    D.Invoke(D.Target(2),5);
    Exit;
  B5131:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5148); goto B5148 end else begin D.Step(5134); goto B5134 end;
  B5134:
    D.ResultWord(140);
    PC := 5137;
    D.Enter(14,D.Frame^);
    Exit;
  B5137:
    v1 := D.Words[D.Global(8)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 5140;
    D.Enter(5,D.Frame^);
    Exit;
  B5140:
    D.ResultWord(140);
    PC := 5143;
    D.Enter(14,D.Frame^);
    Exit;
  B5143:
    v1 := D.Words[D.Global(8)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 5146;
    D.Enter(5,D.Frame^);
    Exit;
  B5146:
    begin D.Step(5128); goto B5128 end;
  B5148:
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(5150); goto B5150 end;
  B5150:
    PC := 5153;
    D.Invoke(D.Target(2),5);
    Exit;
  B5153:
    v1 := D.Argument();
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(5238); goto B5238 end else begin D.Step(5157); goto B5157 end;
  B5157:
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    PC := 5162;
    D.Invoke(D.Target(2),1);
    Exit;
  B5162:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) - (2));
    v3 := Ord((v2>=0) and (v2<=135));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(5234); goto B5234 end else begin D.Step(5171); goto B5171 end;
  B5171:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B5174:
    v1 := D.Words[D.Global(8)];
    D.Words[D.Check(Int64(v1)+4)] := 1;
    begin D.Step(5238); goto B5238 end;
  B5179:
    v1 := D.Words[D.Global(8)];
    D.Words[D.Check(Int64(v1)+4)] := 2;
    begin D.Step(5238); goto B5238 end;
  B5184:
    v1 := D.Words[D.Global(8)];
    D.Words[D.Check(Int64(v1)+4)] := 3;
    begin D.Step(5238); goto B5238 end;
  B5189:
    v1 := D.Words[D.Global(8)];
    D.Words[D.Check(Int64(v1)+4)] := 4;
    begin D.Step(5238); goto B5238 end;
  B5194:
    v1 := D.Words[D.Global(8)];
    D.Words[D.Check(Int64(v1)+4)] := 6;
    begin D.Step(5238); goto B5238 end;
  B5199:
    v1 := D.Words[D.Global(8)];
    D.Words[D.Check(Int64(v1)+4)] := 7;
    begin D.Step(5238); goto B5238 end;
  B5204:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Check(Int64(v3)+150);
    v5 := KronosDivide(v4,150,kdMod);
    D.Words[D.Check(Int64(v1)+0)] := v5;
    D.ReturnFrame();
    Exit;
  B5216:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := D.Check(Int64(v3)+150);
    v5 := KronosDivide(v4,150,kdMod);
    D.Words[D.Check(Int64(v1)+0)] := v5;
    D.ReturnFrame();
    Exit;
  B5228:
    D.ReturnFrame();
    Exit;
  B5229:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 5232;
    D.Enter(9,D.Frame^);
    Exit;
  B5232:
    begin D.Step(5238); goto B5238 end;
  B5234:
    v1 := D.Argument();
    begin D.Step(5235); goto B5235 end;
  B5235:
    v1 := D.Words[D.Global(8)];
    D.Words[D.Check(Int64(v1)+4)] := 0;
    begin D.Step(5238); goto B5238 end;
  B5238:
    v1 := D.Words[D.Global(8)];
    D.ResultWord(v1);
    PC := 5241;
    D.Enter(24,D.Frame^);
    Exit;
  B5241:
    v1 := D.Words[D.Global(8)];
    D.ResultWord(v1);
    PC := 5244;
    D.Enter(28,D.Frame^);
    Exit;
  B5244:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5274); goto B5274 end else begin D.Step(5247); goto B5247 end;
  B5247:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := v1 and (1);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(5257); goto B5257 end else begin D.Step(5253); goto B5253 end;
  B5253:
    PC := 5255;
    D.Enter(29,D.Frame^);
    Exit;
  B5255:
    begin D.Step(5266); goto B5266 end;
  B5257:
    PC := 5259;
    D.Enter(26,D.Frame^);
    Exit;
  B5259:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(5263); goto B5263 end end else begin D.Step(5261); goto B5261 end;
  B5261:
    PC := 5263;
    D.Enter(34,D.Frame^);
    Exit;
  B5263:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5266); goto B5266 end else begin D.Step(5265); goto B5265 end;
  B5265:
    D.ReturnFrame();
    Exit;
  B5266:
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],1);
    D.ResultWord(30);
    PC := 5272;
    D.Enter(14,D.Frame^);
    Exit;
  B5272:
    begin D.Step(5150); goto B5150 end;
  B5274:
    v1 := D.Words[D.Check(D.Frame^+4)];
    Inc(D.Words[D.Check(v1)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B5277, B5286, B5293, B5304, B5306, B5311, B5314, B5323, B5327, B5330, B5333, B5336, B5339, B5343, B5348, B5355, B5368, B5375, B5388, B5392;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      5277: goto B5277;
      5286: goto B5286;
      5293: goto B5293;
      5304: goto B5304;
      5306: goto B5306;
      5311: goto B5311;
      5314: goto B5314;
      5323: goto B5323;
      5327: goto B5327;
      5330: goto B5330;
      5333: goto B5333;
      5336: goto B5336;
      5339: goto B5339;
      5343: goto B5343;
      5348: goto B5348;
      5355: goto B5355;
      5368: goto B5368;
      5375: goto B5375;
      5388: goto B5388;
      5392: goto B5392;
    else D.Trap('invalid continuation') end;
  B5277:
    D.Words[D.Global(2)] := 30000;
    D.Words[D.Global(3)] := 17000;
    PC := 5286;
    D.Enter(12,D.Frame^);
    Exit;
  B5286:
    D.ResultWord(43);
    D.ResultWord(115);
    PC := 5293;
    D.Invoke(D.Target(4),3);
    Exit;
  B5293:
    v1 := D.Argument();
    D.Words[D.Global(19)] := v1;
    v2 := D.Pool()+209;
    v3 := D.Global(22);
    D.ResultWord(v2);
    D.ResultWord(5);
    D.ResultWord(v3);
    PC := 5304;
    D.Invoke(D.Target(4),5);
    Exit;
  B5304:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5311); goto B5311 end else begin D.Step(5306); goto B5306 end;
  B5306:
    v1 := D.Global(22);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(5314); goto B5314 end;
  B5311:
    D.Words[D.Global(22)] := 0;
    begin D.Step(5314); goto B5314 end;
  B5314:
    v1 := D.Words[D.Global(22)];
    v2 := KronosDivide(v1,150,kdMod);
    D.Words[D.Global(22)] := v2;
    D.ResultWord(v2);
    PC := 5323;
    D.Enter(13,D.Frame^);
    Exit;
  B5323:
    v1 := D.Global(22);
    D.ResultWord(v1);
    PC := 5327;
    D.Enter(35,D.Frame^);
    Exit;
  B5327:
    PC := 5330;
    D.Invoke(D.Target(2),5);
    Exit;
  B5330:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5336); goto B5336 end else begin D.Step(5333); goto B5333 end;
  B5333:
    D.ResultWord(250);
    PC := 5336;
    D.Enter(14,D.Frame^);
    Exit;
  B5336:
    PC := 5339;
    D.Invoke(D.Target(2),5);
    Exit;
  B5339:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(5314); goto B5314 end else begin D.Step(5343); goto B5343 end;
  B5343:
    v1 := D.Global(21);
    D.ResultWord(v1);
    PC := 5348;
    D.Invoke(D.Target(2),1);
    Exit;
  B5348:
    v1 := D.Words[D.Global(21)];
    v2 := Ord(v1 = 43);
    if v2=0 then begin D.Step(5368); goto B5368 end else begin D.Step(5355); goto B5355 end;
  B5355:
    v1 := D.Words[D.Global(22)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Check(Int64(v2)+150);
    v4 := KronosDivide(v3,150,kdMod);
    D.Words[D.Global(22)] := v4;
    begin D.Step(5327); goto B5327 end;
  B5368:
    v1 := D.Words[D.Global(21)];
    v2 := Ord(v1 = 45);
    if v2=0 then begin D.Step(5388); goto B5388 end else begin D.Step(5375); goto B5375 end;
  B5375:
    v1 := D.Words[D.Global(22)];
    v2 := LongInt(Int64(v1) - (1));
    v3 := D.Check(Int64(v2)+150);
    v4 := KronosDivide(v3,150,kdMod);
    D.Words[D.Global(22)] := v4;
    begin D.Step(5327); goto B5327 end;
  B5388:
    D.ResultWord(500);
    PC := 5392;
    D.Enter(14,D.Frame^);
    Exit;
  B5392:
    begin D.Step(5314); goto B5314 end;
  end;
begin
  case PC of
    144..178: Routine1;
    184..184: Routine2;
    193..212: Routine3;
    213..337: Routine4;
    338..757: Routine5;
    758..1103: Routine6;
    1104..1141: Routine7;
    1142..1206: Routine8;
    1207..1243: Routine10;
    1244..1459: Routine9;
    1460..1794: Routine11;
    1801..1850: Routine12;
    1851..2143: Routine13;
    2149..2155: Routine14;
    2156..2189: Routine15;
    2209..2285: Routine17;
    2300..2507: Routine16;
    2512..2552: Routine18;
    2553..2613: Routine19;
    2615..2960: Routine20;
    2962..3232: Routine21;
    3236..3253: Routine22;
    3262..3407: Routine23;
    3408..3904: Routine24;
    3906..4054: Routine25;
    4055..4055: Routine27;
    4073..4167: Routine26;
    4169..4306: Routine28;
    4313..4351: Routine30;
    4354..4401: Routine32;
    4406..4446: Routine31;
    4451..4577: Routine33;
    4579..5036: Routine29;
    5037..5105: Routine34;
    5107..5274: Routine35;
    5277..5392: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

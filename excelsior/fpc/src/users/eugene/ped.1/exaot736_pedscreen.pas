unit ExAot736_pedScreen;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from ped.1/pedScreen.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init736(var Image: TCodeModule);
procedure Run736(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init736(var Image: TCodeModule);
  const DataBytes: array[0..143] of Byte = (
    112,101,100,83,99,114,101,101,110,0,0,0,37,115,0,0,37,115,0,0,0,0,0,0,212,8,0,0,166,7,0,0,
    227,7,0,0,204,7,0,0,51,8,0,0,77,8,0,0,140,8,0,0,176,8,0,0,96,0,0,0,149,0,0,0,
    74,1,0,0,32,1,0,0,136,2,0,0,244,2,0,0,113,3,0,0,178,3,0,0,220,3,0,0,144,5,0,0,
    161,4,0,0,198,4,0,0,204,6,0,0,21,7,0,0,55,7,0,0,89,7,0,0,46,0,0,0,6,0,0,0,
    22,0,0,0,80,0,0,0,21,0,0,0,208,7,0,0);

  begin with Image do begin
    Name := 'pedScreen'; Path := Name+'.pas';
    Pool := 6; Procs := 24; Code := Procs;
    Multi := 3; Extra := 2086;
    Globals := 60; SetLength(Imports,4);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 620;
    Imports[1].Target := 846;
    Imports[2].Target := 857;
    Imports[3].Target := 847;
  end end;

procedure Run736(var PC: Integer; const D: TDirectContext);
  procedure Routine8;
  label B96, B102, B103, B111, B115, B122, B127, B129, B140, B148;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      96: goto B96;
      102: goto B102;
      103: goto B103;
      111: goto B111;
      115: goto B115;
      122: goto B122;
      127: goto B127;
      129: goto B129;
      140: goto B140;
      148: goto B148;
    else D.Trap('invalid continuation') end;
  B96:
    v1 := D.Words[D.Global(43)];
    v2 := Ord((Cardinal(1)<32) and Odd(Cardinal(v1) shr (1 and 31)));
    if v2=0 then begin D.Step(103); goto B103 end else begin D.Step(102); goto B102 end;
  B102:
    D.ReturnFrame();
    Exit;
  B103:
    v1 := D.Global(43);
    v2 := D.Check(v1);
    D.Words[v2] := D.Words[v2] or (1 shl 1);
    D.ResultWord(0);
    PC := 111;
    D.Invoke(D.Target(2),3);
    Exit;
  B111:
    D.ResultWord(3);
    PC := 115;
    D.Invoke(D.Target(2),2);
    Exit;
  B115:
    v1 := D.Words[D.Global(38)];
    v2 := D.Words[D.Global(39)];
    v3 := Ord(v1 <> v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(127); goto B127 end end else begin D.Step(122); goto B122 end;
  B122:
    v1 := D.Words[D.Global(40)];
    v2 := D.Words[D.Global(41)];
    v3 := Ord(v1 <> v2);
    D.ResultWord(v3);
    begin D.Step(127); goto B127 end;
  B127:
    v1 := D.Argument();
    if v1=0 then begin D.Step(140); goto B140 end else begin D.Step(129); goto B129 end;
  B129:
    v1 := D.Words[D.Global(38)];
    v2 := D.Words[D.Global(40)];
    v3 := D.Words[D.Global(39)];
    v4 := D.Words[D.Global(41)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 140;
    D.Invoke(D.Target(2),6);
    Exit;
  B140:
    v1 := D.Words[D.Global(39)];
    v2 := D.Words[D.Global(41)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    PC := 148;
    D.Invoke(D.Target(2),11);
    Exit;
  B148:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B149, B197, B203, B209, B213, B215, B216, B223, B224, B230, B250, B254, B261, B266, B268, B279, B287;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25: LongInt;
  begin
    case PC of
      149: goto B149;
      197: goto B197;
      203: goto B203;
      209: goto B209;
      213: goto B213;
      215: goto B215;
      216: goto B216;
      223: goto B223;
      224: goto B224;
      230: goto B230;
      250: goto B250;
      254: goto B254;
      261: goto B261;
      266: goto B266;
      268: goto B268;
      279: goto B279;
      287: goto B287;
    else D.Trap('invalid continuation') end;
  B149:
    D.Reserve(4);
    v1 := D.Words[D.Global(26)];
    v2 := D.Words[D.Global(36)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := D.Words[D.Global(34)];
    if v4=0 then D.Trap('division by zero');
    v5 := KronosDivide(v3,v4,kdDiv);
    D.Words[D.Check(D.Frame^+4)] := v5;
    v6 := D.Words[D.Global(27)];
    v7 := D.Words[D.Global(36)];
    v8 := LongInt(Int64(v6) - (v7));
    v9 := D.Words[D.Global(34)];
    if v9=0 then D.Trap('division by zero');
    v10 := KronosDivide(v8,v9,kdDiv);
    D.Words[D.Check(D.Frame^+6)] := v10;
    v11 := D.Words[D.Global(28)];
    v12 := D.Words[D.Global(37)];
    v13 := LongInt(Int64(v11) - (v12));
    v14 := D.Words[D.Global(35)];
    if v14=0 then D.Trap('division by zero');
    v15 := KronosDivide(v13,v14,kdDiv);
    D.Words[D.Check(D.Frame^+5)] := v15;
    v16 := D.Words[D.Global(29)];
    v17 := D.Words[D.Global(37)];
    v18 := LongInt(Int64(v16) - (v17));
    v19 := D.Words[D.Global(35)];
    if v19=0 then D.Trap('division by zero');
    v20 := KronosDivide(v18,v19,kdDiv);
    D.Words[D.Check(D.Frame^+7)] := v20;
    v21 := D.Global(42);
    v22 := D.Check(v21);
    D.Words[v22] := D.Words[v22] and not (1 shl 1);
    v23 := D.Words[D.Check(D.Frame^+4)];
    v24 := D.Words[D.Global(38)];
    v25 := Ord(v23 <> v24);
    if v25<>0 then begin D.ResultWord(1); begin D.Step(213); goto B213 end end else begin D.Step(197); goto B197 end;
  B197:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(39)];
    v3 := Ord(v1 <> v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(213); goto B213 end end else begin D.Step(203); goto B203 end;
  B203:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(40)];
    v3 := Ord(v1 <> v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(213); goto B213 end end else begin D.Step(209); goto B209 end;
  B209:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Global(41)];
    v3 := Ord(v1 <> v2);
    D.ResultWord(v3);
    begin D.Step(213); goto B213 end;
  B213:
    v1 := D.Argument();
    if v1=0 then begin D.Step(216); goto B216 end else begin D.Step(215); goto B215 end;
  B215:
    PC := 216;
    D.Enter(8,D.Frame^);
    Exit;
  B216:
    v1 := D.Words[D.Global(42)];
    v2 := 19 and (v1);
    if v2=0 then begin D.Step(224); goto B224 end else begin D.Step(223); goto B223 end;
  B223:
    D.ReturnFrame();
    Exit;
  B224:
    v1 := D.Words[D.Global(43)];
    v2 := Ord((Cardinal(1)<32) and Odd(Cardinal(v1) shr (1 and 31)));
    if v2=0 then begin D.Step(287); goto B287 end else begin D.Step(230); goto B230 end;
  B230:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(38)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Global(39)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(40)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Global(41)] := v4;
    v5 := D.Global(43);
    v6 := D.Check(v5);
    D.Words[v6] := D.Words[v6] and not (1 shl 1);
    D.ResultWord(0);
    PC := 250;
    D.Invoke(D.Target(2),3);
    Exit;
  B250:
    D.ResultWord(3);
    PC := 254;
    D.Invoke(D.Target(2),2);
    Exit;
  B254:
    v1 := D.Words[D.Global(38)];
    v2 := D.Words[D.Global(39)];
    v3 := Ord(v1 <> v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(266); goto B266 end end else begin D.Step(261); goto B261 end;
  B261:
    v1 := D.Words[D.Global(40)];
    v2 := D.Words[D.Global(41)];
    v3 := Ord(v1 <> v2);
    D.ResultWord(v3);
    begin D.Step(266); goto B266 end;
  B266:
    v1 := D.Argument();
    if v1=0 then begin D.Step(279); goto B279 end else begin D.Step(268); goto B268 end;
  B268:
    v1 := D.Words[D.Global(38)];
    v2 := D.Words[D.Global(40)];
    v3 := D.Words[D.Global(39)];
    v4 := D.Words[D.Global(41)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 279;
    D.Invoke(D.Target(2),6);
    Exit;
  B279:
    v1 := D.Words[D.Global(39)];
    v2 := D.Words[D.Global(41)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    PC := 287;
    D.Invoke(D.Target(2),11);
    Exit;
  B287:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B288, B296, B301, B302, B307, B309, B313, B328;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      288: goto B288;
      296: goto B296;
      301: goto B301;
      302: goto B302;
      307: goto B307;
      309: goto B309;
      313: goto B313;
      328: goto B328;
    else D.Trap('invalid continuation') end;
  B288:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(302); goto B302 end else begin D.Step(296); goto B296 end;
  B296:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := -(v1);
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 301;
    D.Enter(11,v3);
    Exit;
  B301:
    D.ReturnFrame();
    Exit;
  B302:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 2);
    if v2=0 then begin D.Step(309); goto B309 end else begin D.Step(307); goto B307 end;
  B307:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B309:
    D.Words[D.Check(D.Frame^+5)] := 1;
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin D.Step(313); goto B313 end;
  B313:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := SarLongInt(v3,1 and 31);
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    if v6=0 then D.Trap('division by zero');
    v7 := KronosDivide(v5,v6,kdDiv);
    D.Words[D.Check(D.Frame^+5)] := v7;
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := Ord(v7 >= v8);
    if v9=0 then begin D.Step(313); goto B313 end else begin D.Step(328); goto B328 end;
  B328:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B330, B338, B339, B369, B373, B375, B381, B385, B387, B388, B394, B398, B400, B406, B410, B412, B413, B418, B425, B430, B435, B446, B447, B452, B463, B464, B479, B480, B486, B489, B501, B506, B510, B515, B523, B524, B528, B529, B557, B561, B568, B569, B624, B630, B641, B647;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30: LongInt;
  begin
    case PC of
      330: goto B330;
      338: goto B338;
      339: goto B339;
      369: goto B369;
      373: goto B373;
      375: goto B375;
      381: goto B381;
      385: goto B385;
      387: goto B387;
      388: goto B388;
      394: goto B394;
      398: goto B398;
      400: goto B400;
      406: goto B406;
      410: goto B410;
      412: goto B412;
      413: goto B413;
      418: goto B418;
      425: goto B425;
      430: goto B430;
      435: goto B435;
      446: goto B446;
      447: goto B447;
      452: goto B452;
      463: goto B463;
      464: goto B464;
      479: goto B479;
      480: goto B480;
      486: goto B486;
      489: goto B489;
      501: goto B501;
      506: goto B506;
      510: goto B510;
      515: goto B515;
      523: goto B523;
      524: goto B524;
      528: goto B528;
      529: goto B529;
      557: goto B557;
      561: goto B561;
      568: goto B568;
      569: goto B569;
      624: goto B624;
      630: goto B630;
      641: goto B641;
      647: goto B647;
    else D.Trap('invalid continuation') end;
  B330:
    D.SaveValues();
    D.Reserve(18);
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(339); goto B339 end else begin D.Step(338); goto B338 end;
  B338:
    D.ReturnFrame();
    Exit;
  B339:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := SarLongInt(v1,1 and 31);
    D.Words[D.Check(D.Frame^+14)] := v2;
    v3 := D.ExternalWord(D.Target(2),14);
    D.Words[D.Check(D.Frame^+27)] := v3;
    v4 := D.ExternalWord(D.Target(2),15);
    D.Words[D.Check(D.Frame^+26)] := v4;
    v5 := D.ExternalWord(D.Target(2),17);
    D.Words[D.Check(D.Frame^+24)] := v5;
    v6 := D.ExternalWord(D.Target(2),16);
    D.Words[D.Check(D.Frame^+25)] := v6;
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(D.Frame^+27)];
    v9 := Ord(v7 < v8);
    if v9=0 then begin D.ResultWord(0); begin D.Step(373); goto B373 end end else begin D.Step(369); goto B369 end;
  B369:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+27)];
    v3 := Ord(v1 < v2);
    D.ResultWord(v3);
    begin D.Step(373); goto B373 end;
  B373:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(385); goto B385 end end else begin D.Step(375); goto B375 end;
  B375:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+24)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(388); goto B388 end else begin D.Step(381); goto B381 end;
  B381:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+24)];
    v3 := Ord(v1 < v2);
    D.ResultWord(v3);
    begin D.Step(385); goto B385 end;
  B385:
    v1 := D.Argument();
    if v1=0 then begin D.Step(388); goto B388 end else begin D.Step(387); goto B387 end;
  B387:
    D.ReturnFrame();
    Exit;
  B388:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+26)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.ResultWord(0); begin D.Step(398); goto B398 end end else begin D.Step(394); goto B394 end;
  B394:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+26)];
    v3 := Ord(v1 > v2);
    D.ResultWord(v3);
    begin D.Step(398); goto B398 end;
  B398:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(410); goto B410 end end else begin D.Step(400); goto B400 end;
  B400:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+25)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(413); goto B413 end else begin D.Step(406); goto B406 end;
  B406:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+25)];
    v3 := Ord(v1 > v2);
    D.ResultWord(v3);
    begin D.Step(410); goto B410 end;
  B410:
    v1 := D.Argument();
    if v1=0 then begin D.Step(413); goto B413 end else begin D.Step(412); goto B412 end;
  B412:
    D.ReturnFrame();
    Exit;
  B413:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := Ord(v1 <= 2);
    if v2=0 then begin D.Step(480); goto B480 end else begin D.Step(418); goto B418 end;
  B418:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 425;
    D.Invoke(D.Target(2),6);
    Exit;
  B425:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := Ord(v1 = 2);
    if v2=0 then begin D.Step(479); goto B479 end else begin D.Step(430); goto B430 end;
  B430:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(447); goto B447 end else begin D.Step(435); goto B435 end;
  B435:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := LongInt(Int64(v4) + (1));
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 446;
    D.Invoke(D.Target(2),6);
    Exit;
  B446:
    D.ReturnFrame();
    Exit;
  B447:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(464); goto B464 end else begin D.Step(452); goto B452 end;
  B452:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := LongInt(Int64(v5) + (1));
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v6);
    PC := 463;
    D.Invoke(D.Target(2),6);
    Exit;
  B463:
    D.ReturnFrame();
    Exit;
  B464:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Int64(v3) + (1));
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := LongInt(Int64(v5) + (1));
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := LongInt(Int64(v7) + (1));
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    PC := 479;
    D.Invoke(D.Target(2),6);
    Exit;
  B479:
    D.ReturnFrame();
    Exit;
  B480:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := v1 and (1);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(489); goto B489 end else begin D.Step(486); goto B486 end;
  B486:
    v1 := D.Check(D.Frame^+14);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(489); goto B489 end;
  B489:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := LongInt(Int64(v1) - (v2));
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := LongInt(Int64(v4) - (v5));
    D.Words[D.Check(D.Frame^+10)] := v6;
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := Ord(v7=0);
    if v8=0 then begin D.Step(506); goto B506 end else begin D.Step(501); goto B501 end;
  B501:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Abs(v1);
    D.Words[D.Check(D.Frame^+11)] := v2;
    begin D.Step(524); goto B524 end;
  B506:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(515); goto B515 end else begin D.Step(510); goto B510 end;
  B510:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Abs(v1);
    D.Words[D.Check(D.Frame^+11)] := v2;
    begin D.Step(524); goto B524 end;
  B515:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) * (v1));
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := LongInt(Int64(v3) * (v3));
    v5 := LongInt(Int64(v2) + (v4));
    D.ResultWord(v5);
    PC := 523;
    D.Enter(11,D.Frame^);
    Exit;
  B523:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+11)] := v1;
    begin D.Step(524); goto B524 end;
  B524:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(529); goto B529 end else begin D.Step(528); goto B528 end;
  B528:
    D.ReturnFrame();
    Exit;
  B529:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := LongInt(Int64(v1) * (v2));
    v4 := D.Words[D.Check(D.Frame^+11)];
    if v4=0 then D.Trap('division by zero');
    v5 := KronosDivide(v3,v4,kdDiv);
    v6 := SarLongInt(v5,1 and 31);
    D.Words[D.Check(D.Frame^+12)] := v6;
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := D.Words[D.Check(D.Frame^+14)];
    v9 := LongInt(Int64(v7) * (v8));
    v10 := D.Words[D.Check(D.Frame^+11)];
    if v10=0 then D.Trap('division by zero');
    v11 := KronosDivide(v9,v10,kdDiv);
    v12 := SarLongInt(v11,1 and 31);
    v13 := D.ExternalWord(D.Target(2),8);
    v14 := LongInt(Int64(v12) * (v13));
    v15 := D.ExternalWord(D.Target(2),9);
    if v15=0 then D.Trap('division by zero');
    v16 := KronosDivide(v14,v15,kdDiv);
    D.Words[D.Check(D.Frame^+13)] := v16;
    v17 := D.Words[D.Check(D.Frame^+12)];
    v18 := Ord(v17=0);
    if v18=0 then begin D.Step(569); goto B569 end else begin D.Step(557); goto B557 end;
  B557:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(569); goto B569 end else begin D.Step(561); goto B561 end;
  B561:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 568;
    D.Invoke(D.Target(2),6);
    Exit;
  B568:
    D.ReturnFrame();
    Exit;
  B569:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := LongInt(Int64(v1) - (v2));
    D.Words[D.Check(D.Frame^+16)] := v3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(D.Frame^+12)];
    v6 := LongInt(Int64(v4) + (v5));
    D.Words[D.Check(D.Frame^+17)] := v6;
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(D.Frame^+13)];
    v9 := LongInt(Int64(v7) + (v8));
    D.Words[D.Check(D.Frame^+20)] := v9;
    v10 := D.Words[D.Check(D.Frame^+7)];
    v11 := D.Words[D.Check(D.Frame^+13)];
    v12 := LongInt(Int64(v10) - (v11));
    D.Words[D.Check(D.Frame^+21)] := v12;
    v13 := D.Words[D.Check(D.Frame^+6)];
    v14 := D.Words[D.Check(D.Frame^+12)];
    v15 := LongInt(Int64(v13) - (v14));
    D.Words[D.Check(D.Frame^+18)] := v15;
    v16 := D.Words[D.Check(D.Frame^+6)];
    v17 := D.Words[D.Check(D.Frame^+12)];
    v18 := LongInt(Int64(v16) + (v17));
    D.Words[D.Check(D.Frame^+19)] := v18;
    v19 := D.Words[D.Check(D.Frame^+5)];
    v20 := D.Words[D.Check(D.Frame^+13)];
    v21 := LongInt(Int64(v19) + (v20));
    D.Words[D.Check(D.Frame^+22)] := v21;
    v22 := D.Words[D.Check(D.Frame^+5)];
    v23 := D.Words[D.Check(D.Frame^+13)];
    v24 := LongInt(Int64(v22) - (v23));
    D.Words[D.Check(D.Frame^+23)] := v24;
    v25 := D.Words[D.Check(D.Frame^+14)];
    v26 := SarLongInt(v25,1 and 31);
    D.Words[D.Check(D.Frame^+15)] := v26;
    v27 := D.Words[D.Check(D.Frame^+16)];
    v28 := D.Words[D.Check(D.Frame^+20)];
    v29 := D.Words[D.Check(D.Frame^+18)];
    v30 := D.Words[D.Check(D.Frame^+22)];
    D.ResultWord(v27);
    D.ResultWord(v28);
    D.ResultWord(v29);
    D.ResultWord(v30);
    PC := 624;
    D.Invoke(D.Target(2),6);
    Exit;
  B624:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 630;
    D.Invoke(D.Target(2),8);
    Exit;
  B630:
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := D.Words[D.Check(D.Frame^+23)];
    v3 := D.Words[D.Check(D.Frame^+17)];
    v4 := D.Words[D.Check(D.Frame^+21)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 641;
    D.Invoke(D.Target(2),6);
    Exit;
  B641:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 647;
    D.Invoke(D.Target(2),8);
    Exit;
  B647:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B648, B655, B660, B685, B690, B695, B697, B703, B705, B709, B744, B748, B753;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24: LongInt;
  begin
    case PC of
      648: goto B648;
      655: goto B655;
      660: goto B660;
      685: goto B685;
      690: goto B690;
      695: goto B695;
      697: goto B697;
      703: goto B703;
      705: goto B705;
      709: goto B709;
      744: goto B744;
      748: goto B748;
      753: goto B753;
    else D.Trap('invalid continuation') end;
  B648:
    D.Reserve(3);
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Global(11)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(705); goto B705 end else begin D.Step(655); goto B655 end;
  B655:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Global(13)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(705); goto B705 end else begin D.Step(660); goto B660 end;
  B660:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Global(36)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := D.Words[D.Global(34)];
    if v4=0 then D.Trap('division by zero');
    v5 := KronosDivide(v3,v4,kdDiv);
    D.Words[D.Check(D.Frame^+4)] := v5;
    v6 := D.Words[D.Global(12)];
    v7 := D.Words[D.Global(37)];
    v8 := LongInt(Int64(v6) - (v7));
    v9 := D.Words[D.Global(35)];
    if v9=0 then D.Trap('division by zero');
    v10 := KronosDivide(v8,v9,kdDiv);
    D.Words[D.Check(D.Frame^+5)] := v10;
    v11 := D.Words[D.Global(14)];
    v12 := D.Words[D.Global(34)];
    if v12=0 then D.Trap('division by zero');
    v13 := KronosDivide(v11,v12,kdDiv);
    D.Words[D.Check(D.Frame^+6)] := v13;
    v14 := D.Words[D.Global(15)];
    D.ResultWord(v14);
    PC := 685;
    D.Invoke(D.Target(2),2);
    Exit;
  B685:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <= 2);
    if v2=0 then begin D.Step(697); goto B697 end else begin D.Step(690); goto B690 end;
  B690:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 695;
    D.Invoke(D.Target(2),7);
    Exit;
  B695:
    begin D.Step(744); goto B744 end;
  B697:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 703;
    D.Invoke(D.Target(2),8);
    Exit;
  B703:
    begin D.Step(744); goto B744 end;
  B705:
    v1 := D.Words[D.Global(15)];
    D.ResultWord(v1);
    PC := 709;
    D.Invoke(D.Target(2),2);
    Exit;
  B709:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Global(36)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := D.Words[D.Global(34)];
    if v4=0 then D.Trap('division by zero');
    v5 := KronosDivide(v3,v4,kdDiv);
    v6 := D.Words[D.Global(12)];
    v7 := D.Words[D.Global(37)];
    v8 := LongInt(Int64(v6) - (v7));
    v9 := D.Words[D.Global(35)];
    if v9=0 then D.Trap('division by zero');
    v10 := KronosDivide(v8,v9,kdDiv);
    v11 := D.Words[D.Global(11)];
    v12 := D.Words[D.Global(36)];
    v13 := LongInt(Int64(v11) - (v12));
    v14 := D.Words[D.Global(34)];
    if v14=0 then D.Trap('division by zero');
    v15 := KronosDivide(v13,v14,kdDiv);
    v16 := D.Words[D.Global(13)];
    v17 := D.Words[D.Global(37)];
    v18 := LongInt(Int64(v16) - (v17));
    v19 := D.Words[D.Global(35)];
    if v19=0 then D.Trap('division by zero');
    v20 := KronosDivide(v18,v19,kdDiv);
    v21 := D.Words[D.Global(14)];
    v22 := LongInt(Cardinal(v21) shl (2 and 31));
    v23 := D.Words[D.Global(34)];
    if v23=0 then D.Trap('division by zero');
    v24 := KronosDivide(v22,v23,kdDiv);
    D.ResultWord(v5);
    D.ResultWord(v10);
    D.ResultWord(v15);
    D.ResultWord(v20);
    D.ResultWord(v24);
    PC := 744;
    D.Enter(10,D.Frame^);
    Exit;
  B744:
    v1 := D.Words[D.Global(44)];
    if v1<>0 then begin D.ResultWord(1); begin D.Step(753); goto B753 end end else begin D.Step(748); goto B748 end;
  B748:
    v1 := D.Words[D.Global(42)];
    v2 := 17 and (v1);
    D.ResultWord(v2);
    begin D.Step(753); goto B753 end;
  B753:
    v1 := D.Argument();
    D.Words[D.Global(44)] := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B756, B766, B770, B785, B825, B863;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26: LongInt;
  begin
    case PC of
      756: goto B756;
      766: goto B766;
      770: goto B770;
      785: goto B785;
      825: goto B825;
      863: goto B863;
    else D.Trap('invalid continuation') end;
  B756:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(770); goto B770 end else begin D.Step(766); goto B766 end;
  B766:
    D.Words[D.Global(18)] := 1;
    D.ReturnFrame();
    Exit;
  B770:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(RolDWord(Cardinal(v2),12 and 31));
    v4 := v3 and (4095);
    D.Words[D.Global(14)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := Ord((Cardinal(1)<32) and Odd(Cardinal(v6) shr (1 and 31)));
    if v7=0 then begin D.Step(825); goto B825 end else begin D.Step(785); goto B785 end;
  B785:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(48)];
    v4 := v2 and (v3);
    v5 := D.Words[D.Global(14)];
    v6 := LongInt(Int64(v4) + (v5));
    D.Words[D.Global(10)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := LongInt(RorDWord(Cardinal(v8),16 and 31));
    v10 := D.Words[D.Global(48)];
    v11 := v9 and (v10);
    v12 := D.Words[D.Global(14)];
    v13 := LongInt(Int64(v11) + (v12));
    D.Words[D.Global(12)] := v13;
    v14 := D.Words[D.Check(D.Frame^+5)];
    v15 := D.Words[D.Check(Int64(v14)+1)];
    v16 := D.Words[D.Global(48)];
    v17 := v15 and (v16);
    v18 := D.Words[D.Global(14)];
    v19 := LongInt(Int64(v17) - (v18));
    D.Words[D.Global(11)] := v19;
    v20 := D.Words[D.Check(D.Frame^+5)];
    v21 := D.Words[D.Check(Int64(v20)+1)];
    v22 := LongInt(RorDWord(Cardinal(v21),16 and 31));
    v23 := D.Words[D.Global(48)];
    v24 := v22 and (v23);
    v25 := D.Words[D.Global(14)];
    v26 := LongInt(Int64(v24) - (v25));
    D.Words[D.Global(13)] := v26;
    begin D.Step(863); goto B863 end;
  B825:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(48)];
    v4 := v2 and (v3);
    v5 := D.Words[D.Global(14)];
    v6 := LongInt(Int64(v4) + (v5));
    D.Words[D.Global(10)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := LongInt(RorDWord(Cardinal(v8),16 and 31));
    v10 := D.Words[D.Global(48)];
    v11 := v9 and (v10);
    v12 := D.Words[D.Global(14)];
    v13 := LongInt(Int64(v11) + (v12));
    D.Words[D.Global(13)] := v13;
    v14 := D.Words[D.Check(D.Frame^+5)];
    v15 := D.Words[D.Check(Int64(v14)+1)];
    v16 := D.Words[D.Global(48)];
    v17 := v15 and (v16);
    v18 := D.Words[D.Global(14)];
    v19 := LongInt(Int64(v17) - (v18));
    D.Words[D.Global(11)] := v19;
    v20 := D.Words[D.Check(D.Frame^+5)];
    v21 := D.Words[D.Check(Int64(v20)+1)];
    v22 := LongInt(RorDWord(Cardinal(v21),16 and 31));
    v23 := D.Words[D.Global(48)];
    v24 := v22 and (v23);
    v25 := D.Words[D.Global(14)];
    v26 := LongInt(Int64(v24) - (v25));
    D.Words[D.Global(12)] := v26;
    begin D.Step(863); goto B863 end;
  B863:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(RorDWord(Cardinal(v2),12 and 31));
    v4 := v3 and (255);
    D.Words[D.Global(15)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := Ord((Cardinal(0)<32) and Odd(Cardinal(v6) shr (0 and 31)));
    D.Words[D.Global(16)] := v7;
    D.Words[D.Global(18)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B881, B896, B900, B901, B910, B916, B918, B926, B940, B945;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      881: goto B881;
      896: goto B896;
      900: goto B900;
      901: goto B901;
      910: goto B910;
      916: goto B916;
      918: goto B918;
      926: goto B926;
      940: goto B940;
      945: goto B945;
    else D.Trap('invalid continuation') end;
  B881:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(20)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    D.Words[D.Global(47)] := v4;
    v5 := -(1);
    D.Words[D.Global(19)] := v5;
    D.Words[D.Global(17)] := 0;
    begin D.Step(896); goto B896 end;
  B896:
    v1 := D.Words[D.Global(17)];
    if v1=0 then begin D.Step(901); goto B901 end else begin D.Step(900); goto B900 end;
  B900:
    D.ReturnFrame();
    Exit;
  B901:
    v1 := D.Global(19);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(47)];
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(916); goto B916 end end else begin D.Step(910); goto B910 end;
  B910:
    v1 := D.Words[D.Global(19)];
    v2 := D.Words[D.Global(20)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := Ord(v1 >= v3);
    D.ResultWord(v4);
    begin D.Step(916); goto B916 end;
  B916:
    v1 := D.Argument();
    if v1=0 then begin D.Step(926); goto B926 end else begin D.Step(918); goto B918 end;
  B918:
    D.Words[D.Global(17)] := 1;
    D.Words[D.Global(18)] := 1;
    begin D.Step(940); goto B940 end;
  B926:
    D.Words[D.Global(17)] := 0;
    v1 := D.Words[D.Global(47)];
    v2 := D.Words[D.Global(19)];
    if (v2<0) or (v2>65535) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*3);
    D.ResultWord(v3);
    PC := 940;
    D.Enter(13,D.Frame^);
    Exit;
  B940:
    v1 := D.Words[D.Global(18)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(896); goto B896 end else begin D.Step(945); goto B945 end;
  B945:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B946, B958, B964, B966, B973, B987;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      946: goto B946;
      958: goto B958;
      964: goto B964;
      966: goto B966;
      973: goto B973;
      987: goto B987;
    else D.Trap('invalid continuation') end;
  B946:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(19)] := v2;
    v3 := D.Words[D.Global(47)];
    v4 := Ord(v3 = 2147483520);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(964); goto B964 end end else begin D.Step(958); goto B958 end;
  B958:
    v1 := D.Words[D.Global(19)];
    v2 := D.Words[D.Global(20)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := Ord(v1 >= v3);
    D.ResultWord(v4);
    begin D.Step(964); goto B964 end;
  B964:
    v1 := D.Argument();
    if v1=0 then begin D.Step(973); goto B973 end else begin D.Step(966); goto B966 end;
  B966:
    D.Words[D.Global(17)] := 1;
    D.Words[D.Global(18)] := 1;
    D.ReturnFrame();
    Exit;
  B973:
    D.Words[D.Global(17)] := 0;
    v1 := D.Words[D.Global(47)];
    v2 := D.Words[D.Global(19)];
    if (v2<0) or (v2>65535) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*3);
    D.ResultWord(v3);
    PC := 987;
    D.Enter(13,D.Frame^);
    Exit;
  B987:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B988, B1007, B1017, B1024, B1034, B1047, B1063, B1082, B1086, B1129, B1157, B1158, B1162, B1163, B1169, B1175, B1184;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29: LongInt;
  begin
    case PC of
      988: goto B988;
      1007: goto B1007;
      1017: goto B1017;
      1024: goto B1024;
      1034: goto B1034;
      1047: goto B1047;
      1063: goto B1063;
      1082: goto B1082;
      1086: goto B1086;
      1129: goto B1129;
      1157: goto B1157;
      1158: goto B1158;
      1162: goto B1162;
      1163: goto B1163;
      1169: goto B1169;
      1175: goto B1175;
      1184: goto B1184;
    else D.Trap('invalid continuation') end;
  B988:
    D.Reserve(8);
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    v1 := D.Words[D.Global(49)];
    v2 := D.Words[D.Global(51)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(1017); goto B1017 end else begin D.Step(1007); goto B1007 end;
  B1007:
    v1 := D.Words[D.Global(49)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(51)];
    D.Words[D.Global(49)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(51)] := v3;
    begin D.Step(1017); goto B1017 end;
  B1017:
    v1 := D.Words[D.Global(50)];
    v2 := D.Words[D.Global(52)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(1034); goto B1034 end else begin D.Step(1024); goto B1024 end;
  B1024:
    v1 := D.Words[D.Global(50)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(52)];
    D.Words[D.Global(50)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(52)] := v3;
    begin D.Step(1034); goto B1034 end;
  B1034:
    D.Words[D.Check(D.Frame^+4)] := 0;
    v1 := D.Words[D.Global(23)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+11)] := v3;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(1184); goto B1184 end else begin D.Step(1047); goto B1047 end;
  B1047:
    v1 := D.Words[D.Global(23)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>65535) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    D.Words[D.Check(D.Frame^+10)] := v4;
    v5 := D.Words[D.Check(Int64(v4)+3)];
    v6 := Ord(v5 > 0);
    if v6=0 then begin D.Step(1175); goto B1175 end else begin D.Step(1063); goto B1063 end;
  B1063:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    D.Words[D.Check(D.Frame^+9)] := v2;
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := D.Words[D.Check(Int64(v4)+3)];
    v6 := LongInt(Int64(v5) - (1));
    if (v6<0) or (v6>65535) then D.Trap('range');
    v7 := D.Check(Int64(v3)+Int64(v6)*3);
    D.Words[D.Check(D.Frame^+8)] := v7;
    begin D.Step(1082); goto B1082 end;
  B1082:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    if v2=0 then begin D.Step(1163); goto B1163 end else begin D.Step(1086); goto B1086 end;
  B1086:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(48)];
    v4 := v2 and (v3);
    v5 := D.Words[D.Global(51)];
    v6 := Ord(v4 <= v5);
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := LongInt(RorDWord(Cardinal(v8),16 and 31));
    v10 := D.Words[D.Global(48)];
    v11 := v9 and (v10);
    v12 := D.Words[D.Global(52)];
    v13 := Ord(v11 <= v12);
    v14 := v6 and (v13);
    v15 := D.Words[D.Check(D.Frame^+7)];
    v16 := D.Words[D.Check(Int64(v15)+1)];
    v17 := D.Words[D.Global(48)];
    v18 := v16 and (v17);
    v19 := D.Words[D.Global(49)];
    v20 := Ord(v18 >= v19);
    v21 := v14 and (v20);
    v22 := D.Words[D.Check(D.Frame^+7)];
    v23 := D.Words[D.Check(Int64(v22)+1)];
    v24 := LongInt(RorDWord(Cardinal(v23),16 and 31));
    v25 := D.Words[D.Global(48)];
    v26 := v24 and (v25);
    v27 := D.Words[D.Global(50)];
    v28 := Ord(v26 >= v27);
    v29 := v21 and (v28);
    if v29=0 then begin D.Step(1163); goto B1163 end else begin D.Step(1129); goto B1129 end;
  B1129:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Global(20)] := v1;
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.Words[D.Global(47)] := v3;
    D.Words[D.Global(17)] := 0;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := LongInt(Int64(v4) - (v5));
    v7 := KronosDivide(v6,3,kdDiv);
    D.Words[D.Global(19)] := v7;
    v8 := D.Words[D.Global(47)];
    v9 := D.Words[D.Global(19)];
    if (v9<0) or (v9>65535) then D.Trap('range');
    v10 := D.Check(Int64(v8)+Int64(v9)*3);
    D.ResultWord(v10);
    PC := 1157;
    D.Enter(13,D.Frame^);
    Exit;
  B1157:
    PC := 1158;
    D.Enter(12,D.Frame^);
    Exit;
  B1158:
    v1 := D.Words[D.Global(44)];
    if v1=0 then begin D.Step(1163); goto B1163 end else begin D.Step(1162); goto B1162 end;
  B1162:
    D.ReturnFrame();
    Exit;
  B1163:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := Ord(v1 = v2);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(1175); goto B1175 end else begin D.Step(1169); goto B1169 end;
  B1169:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (3));
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(1082); goto B1082 end;
  B1175:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1047); goto B1047 end else begin D.Step(1184); goto B1184 end;
  B1184:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B1185, B1189;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      1185: goto B1185;
      1189: goto B1189;
    else D.Trap('invalid continuation') end;
  B1185:
    D.ResultWord(0);
    PC := 1189;
    D.Invoke(D.Target(2),5);
    Exit;
  B1189:
    v1 := D.Words[D.Global(43)];
    v2 := v1 or (35);
    D.Words[D.Global(43)] := v2;
    D.Words[D.Global(45)] := 15;
    D.Words[D.Global(30)] := 0;
    v3 := -(1);
    D.Words[D.Global(32)] := v3;
    D.Words[D.Global(31)] := 0;
    v4 := -(1);
    D.Words[D.Global(33)] := v4;
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+6)];
    D.Words[D.Global(36)] := v6;
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+8)];
    D.Words[D.Global(37)] := v8;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B1222, B1234, B1254, B1256, B1261, B1267, B1268, B1284, B1311, B1313, B1318, B1324, B1325, B1334, B1354, B1356, B1361, B1367, B1368, B1383, B1409, B1411, B1416, B1422, B1423;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1222: goto B1222;
      1234: goto B1234;
      1254: goto B1254;
      1256: goto B1256;
      1261: goto B1261;
      1267: goto B1267;
      1268: goto B1268;
      1284: goto B1284;
      1311: goto B1311;
      1313: goto B1313;
      1318: goto B1318;
      1324: goto B1324;
      1325: goto B1325;
      1334: goto B1334;
      1354: goto B1354;
      1356: goto B1356;
      1361: goto B1361;
      1367: goto B1367;
      1368: goto B1368;
      1383: goto B1383;
      1409: goto B1409;
      1411: goto B1411;
      1416: goto B1416;
      1422: goto B1422;
      1423: goto B1423;
    else D.Trap('invalid continuation') end;
  B1222:
    D.Words[D.Global(44)] := 0;
    v1 := D.Words[D.Global(30)];
    v2 := D.Words[D.Global(36)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := Ord(v3 > 0);
    if v4=0 then begin D.Step(1268); goto B1268 end else begin D.Step(1234); goto B1234 end;
  B1234:
    v1 := D.Words[D.Global(36)];
    D.Words[D.Global(49)] := v1;
    v2 := D.Words[D.Global(30)];
    D.Words[D.Global(51)] := v2;
    v3 := D.Words[D.Global(31)];
    D.Words[D.Global(50)] := v3;
    v4 := D.Words[D.Global(33)];
    D.Words[D.Global(52)] := v4;
    D.ResultWord(2);
    PC := 1254;
    D.Invoke(D.Target(2),3);
    Exit;
  B1254:
    PC := 1256;
    D.Enter(16,D.Frame^);
    Exit;
  B1256:
    v1 := D.Words[D.Global(44)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1267); goto B1267 end else begin D.Step(1261); goto B1261 end;
  B1261:
    v1 := D.Words[D.Global(49)];
    D.Words[D.Global(30)] := v1;
    begin D.Step(1222); goto B1222 end;
  B1267:
    D.ReturnFrame();
    Exit;
  B1268:
    v1 := D.Words[D.Global(36)];
    v2 := D.Words[D.Global(34)];
    v3 := LongInt(Int64(799) * (v2));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Global(32)];
    v6 := LongInt(Int64(v4) - (v5));
    v7 := Ord(v6 > 0);
    if v7=0 then begin D.Step(1325); goto B1325 end else begin D.Step(1284); goto B1284 end;
  B1284:
    v1 := D.Words[D.Global(32)];
    D.Words[D.Global(49)] := v1;
    v2 := D.Words[D.Global(36)];
    v3 := D.Words[D.Global(34)];
    v4 := LongInt(Int64(799) * (v3));
    v5 := LongInt(Int64(v2) + (v4));
    D.Words[D.Global(51)] := v5;
    v6 := D.Words[D.Global(31)];
    D.Words[D.Global(50)] := v6;
    v7 := D.Words[D.Global(33)];
    D.Words[D.Global(52)] := v7;
    D.ResultWord(2);
    PC := 1311;
    D.Invoke(D.Target(2),3);
    Exit;
  B1311:
    PC := 1313;
    D.Enter(16,D.Frame^);
    Exit;
  B1313:
    v1 := D.Words[D.Global(44)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1324); goto B1324 end else begin D.Step(1318); goto B1318 end;
  B1318:
    v1 := D.Words[D.Global(51)];
    D.Words[D.Global(32)] := v1;
    begin D.Step(1222); goto B1222 end;
  B1324:
    D.ReturnFrame();
    Exit;
  B1325:
    v1 := D.Words[D.Global(31)];
    v2 := D.Words[D.Global(37)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := Ord(v3 > 0);
    if v4=0 then begin D.Step(1368); goto B1368 end else begin D.Step(1334); goto B1334 end;
  B1334:
    v1 := D.Words[D.Global(30)];
    D.Words[D.Global(49)] := v1;
    v2 := D.Words[D.Global(32)];
    D.Words[D.Global(51)] := v2;
    v3 := D.Words[D.Global(37)];
    D.Words[D.Global(50)] := v3;
    v4 := D.Words[D.Global(31)];
    D.Words[D.Global(52)] := v4;
    D.ResultWord(2);
    PC := 1354;
    D.Invoke(D.Target(2),3);
    Exit;
  B1354:
    PC := 1356;
    D.Enter(16,D.Frame^);
    Exit;
  B1356:
    v1 := D.Words[D.Global(44)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1367); goto B1367 end else begin D.Step(1361); goto B1361 end;
  B1361:
    v1 := D.Words[D.Global(50)];
    D.Words[D.Global(31)] := v1;
    begin D.Step(1222); goto B1222 end;
  B1367:
    D.ReturnFrame();
    Exit;
  B1368:
    v1 := D.Words[D.Global(37)];
    v2 := D.Words[D.Global(35)];
    v3 := LongInt(Int64(251) * (v2));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Global(33)];
    v6 := LongInt(Int64(v4) - (v5));
    v7 := Ord(v6 > 0);
    if v7=0 then begin D.Step(1423); goto B1423 end else begin D.Step(1383); goto B1383 end;
  B1383:
    v1 := D.Words[D.Global(30)];
    D.Words[D.Global(49)] := v1;
    v2 := D.Words[D.Global(32)];
    D.Words[D.Global(51)] := v2;
    v3 := D.Words[D.Global(33)];
    D.Words[D.Global(50)] := v3;
    v4 := D.Words[D.Global(37)];
    v5 := D.Words[D.Global(35)];
    v6 := LongInt(Int64(251) * (v5));
    v7 := LongInt(Int64(v4) + (v6));
    D.Words[D.Global(52)] := v7;
    D.ResultWord(2);
    PC := 1409;
    D.Invoke(D.Target(2),3);
    Exit;
  B1409:
    PC := 1411;
    D.Enter(16,D.Frame^);
    Exit;
  B1411:
    v1 := D.Words[D.Global(44)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1422); goto B1422 end else begin D.Step(1416); goto B1416 end;
  B1416:
    v1 := D.Words[D.Global(52)];
    D.Words[D.Global(33)] := v1;
    begin D.Step(1222); goto B1222 end;
  B1422:
    D.ReturnFrame();
    Exit;
  B1423:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B1424, B1461, B1467, B1473, B1486, B1499, B1508, B1517, B1518, B1524, B1530, B1536, B1549, B1561, B1574, B1584, B1586, B1590, B1643, B1645, B1650, B1656, B1657, B1659, B1666, B1667, B1669, B1673, B1677, B1718, B1725, B1732, B1739;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24: LongInt;
  begin
    case PC of
      1424: goto B1424;
      1461: goto B1461;
      1467: goto B1467;
      1473: goto B1473;
      1486: goto B1486;
      1499: goto B1499;
      1508: goto B1508;
      1517: goto B1517;
      1518: goto B1518;
      1524: goto B1524;
      1530: goto B1530;
      1536: goto B1536;
      1549: goto B1549;
      1561: goto B1561;
      1574: goto B1574;
      1584: goto B1584;
      1586: goto B1586;
      1590: goto B1590;
      1643: goto B1643;
      1645: goto B1645;
      1650: goto B1650;
      1656: goto B1656;
      1657: goto B1657;
      1659: goto B1659;
      1666: goto B1666;
      1667: goto B1667;
      1669: goto B1669;
      1673: goto B1673;
      1677: goto B1677;
      1718: goto B1718;
      1725: goto B1725;
      1732: goto B1732;
      1739: goto B1739;
    else D.Trap('invalid continuation') end;
  B1424:
    D.Reserve(9);
    v1 := D.Words[D.Global(2)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(3)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.ExternalWord(D.Target(2),12);
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v3) * (v4));
    D.Words[D.Check(D.Frame^+11)] := v5;
    v6 := D.ExternalWord(D.Target(2),13);
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := LongInt(Int64(v6) * (v7));
    D.Words[D.Check(D.Frame^+12)] := v8;
    v9 := D.Words[D.Global(6)];
    D.Words[D.Check(D.Frame^+6)] := v9;
    v10 := D.Words[D.Global(7)];
    D.Words[D.Check(D.Frame^+7)] := v10;
    v11 := D.Words[D.Global(8)];
    D.Words[D.Check(D.Frame^+8)] := v11;
    v12 := D.Words[D.Global(9)];
    D.Words[D.Check(D.Frame^+9)] := v12;
    v13 := D.Global(42);
    v14 := D.Check(v13);
    D.Words[v14] := D.Words[v14] and not (1 shl 0);
    v15 := D.Words[D.Global(43)];
    v16 := Ord((Cardinal(0)<32) and Odd(Cardinal(v15) shr (0 and 31)));
    v17 := Ord(v16=0);
    if v17=0 then begin D.Step(1518); goto B1518 end else begin D.Step(1461); goto B1461 end;
  B1461:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(34)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(1518); goto B1518 end else begin D.Step(1467); goto B1467 end;
  B1467:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(35)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(1518); goto B1518 end else begin D.Step(1473); goto B1473 end;
  B1473:
    v1 := D.Words[D.Global(32)];
    v2 := D.Words[D.Global(30)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(799) * (v4));
    v6 := Ord(v3 >= v5);
    if v6=0 then begin D.Step(1518); goto B1518 end else begin D.Step(1486); goto B1486 end;
  B1486:
    v1 := D.Words[D.Global(33)];
    v2 := D.Words[D.Global(31)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(599) * (v4));
    v6 := Ord(v3 >= v5);
    if v6=0 then begin D.Step(1518); goto B1518 end else begin D.Step(1499); goto B1499 end;
  B1499:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(30)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := Abs(v3);
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := Ord(v4 < v5);
    if v6=0 then begin D.Step(1518); goto B1518 end else begin D.Step(1508); goto B1508 end;
  B1508:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Global(31)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := Abs(v3);
    v5 := D.Words[D.Check(D.Frame^+12)];
    v6 := Ord(v4 < v5);
    if v6=0 then begin D.Step(1518); goto B1518 end else begin D.Step(1517); goto B1517 end;
  B1517:
    D.ReturnFrame();
    Exit;
  B1518:
    v1 := D.Words[D.Global(43)];
    v2 := Ord((Cardinal(0)<32) and Odd(Cardinal(v1) shr (0 and 31)));
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1584); goto B1584 end end else begin D.Step(1524); goto B1524 end;
  B1524:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(34)];
    v3 := Ord(v1 <> v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(1584); goto B1584 end end else begin D.Step(1530); goto B1530 end;
  B1530:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(35)];
    v3 := Ord(v1 <> v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(1584); goto B1584 end end else begin D.Step(1536); goto B1536 end;
  B1536:
    v1 := D.Words[D.Global(30)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := Abs(v3);
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := LongInt(Int64(400) * (v5));
    v7 := Ord(v4 > v6);
    if v7<>0 then begin D.ResultWord(1); begin D.Step(1584); goto B1584 end end else begin D.Step(1549); goto B1549 end;
  B1549:
    v1 := D.Words[D.Global(31)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := Abs(v3);
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := LongInt(Int64(150) * (v5));
    v7 := Ord(v4 > v6);
    if v7<>0 then begin D.ResultWord(1); begin D.Step(1584); goto B1584 end end else begin D.Step(1561); goto B1561 end;
  B1561:
    v1 := D.Words[D.Global(32)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := Abs(v3);
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := LongInt(Int64(400) * (v5));
    v7 := Ord(v4 > v6);
    if v7<>0 then begin D.ResultWord(1); begin D.Step(1584); goto B1584 end end else begin D.Step(1574); goto B1574 end;
  B1574:
    v1 := D.Words[D.Global(33)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := Abs(v3);
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := LongInt(Int64(150) * (v5));
    v7 := Ord(v4 > v6);
    D.ResultWord(v7);
    begin D.Step(1584); goto B1584 end;
  B1584:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1656); goto B1656 end else begin D.Step(1586); goto B1586 end;
  B1586:
    D.ResultWord(0);
    PC := 1590;
    D.Invoke(D.Target(2),5);
    Exit;
  B1590:
    v1 := D.Words[D.Global(43)];
    v2 := v1 or (35);
    D.Words[D.Global(43)] := v2;
    D.Words[D.Global(45)] := 15;
    D.Words[D.Global(44)] := 0;
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Global(36)] := v3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Global(37)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Global(30)] := v5;
    v6 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Global(31)] := v6;
    v7 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Global(32)] := v7;
    v8 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Global(33)] := v8;
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(34)] := v9;
    v10 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(35)] := v10;
    v11 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Global(49)] := v11;
    v12 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Global(51)] := v12;
    v13 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Global(50)] := v13;
    v14 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Global(52)] := v14;
    D.ResultWord(2);
    PC := 1643;
    D.Invoke(D.Target(2),3);
    Exit;
  B1643:
    PC := 1645;
    D.Enter(16,D.Frame^);
    Exit;
  B1645:
    v1 := D.Words[D.Global(44)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1669); goto B1669 end else begin D.Step(1650); goto B1650 end;
  B1650:
    v1 := D.Global(43);
    v2 := D.Check(v1);
    D.Words[v2] := D.Words[v2] and not (1 shl 0);
    begin D.Step(1669); goto B1669 end;
  B1656:
    PC := 1657;
    D.Enter(8,D.Frame^);
    Exit;
  B1657:
    PC := 1659;
    D.Enter(18,D.Frame^);
    Exit;
  B1659:
    v1 := D.Words[D.Global(42)];
    v2 := v1 and (17);
    if v2=0 then begin D.Step(1667); goto B1667 end else begin D.Step(1666); goto B1666 end;
  B1666:
    D.ReturnFrame();
    Exit;
  B1667:
    PC := 1669;
    D.Enter(19,D.Frame^);
    Exit;
  B1669:
    D.ResultWord(2);
    PC := 1673;
    D.Invoke(D.Target(2),3);
    Exit;
  B1673:
    D.ResultWord(3);
    PC := 1677;
    D.Invoke(D.Target(2),2);
    Exit;
  B1677:
    v1 := D.Words[D.Global(36)];
    v2 := -(v1);
    v3 := D.Words[D.Global(34)];
    if v3=0 then D.Trap('division by zero');
    v4 := KronosDivide(v2,v3,kdDiv);
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Global(37)];
    v6 := -(v5);
    v7 := D.Words[D.Global(35)];
    if v7=0 then D.Trap('division by zero');
    v8 := KronosDivide(v6,v7,kdDiv);
    D.Words[D.Check(D.Frame^+8)] := v8;
    v9 := D.Words[D.Global(23)];
    v10 := D.Words[D.Check(Int64(v9)+10)];
    v11 := D.Words[D.Global(36)];
    v12 := LongInt(Int64(v10) - (v11));
    v13 := D.Words[D.Global(34)];
    if v13=0 then D.Trap('division by zero');
    v14 := KronosDivide(v12,v13,kdDiv);
    D.Words[D.Check(D.Frame^+7)] := v14;
    v15 := D.Words[D.Global(23)];
    v16 := D.Words[D.Check(Int64(v15)+11)];
    v17 := D.Words[D.Global(37)];
    v18 := LongInt(Int64(v16) - (v17));
    v19 := D.Words[D.Global(35)];
    if v19=0 then D.Trap('division by zero');
    v20 := KronosDivide(v18,v19,kdDiv);
    D.Words[D.Check(D.Frame^+9)] := v20;
    v21 := D.Words[D.Check(D.Frame^+6)];
    v22 := D.Words[D.Check(D.Frame^+8)];
    v23 := D.Words[D.Check(D.Frame^+7)];
    v24 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v21);
    D.ResultWord(v22);
    D.ResultWord(v23);
    D.ResultWord(v24);
    PC := 1718;
    D.Invoke(D.Target(2),6);
    Exit;
  B1718:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1725;
    D.Invoke(D.Target(2),6);
    Exit;
  B1725:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1732;
    D.Invoke(D.Target(2),6);
    Exit;
  B1732:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1739;
    D.Invoke(D.Target(2),6);
    Exit;
  B1739:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B1740, B1766, B1771, B1797, B1799, B1808;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1740: goto B1740;
      1766: goto B1766;
      1771: goto B1771;
      1797: goto B1797;
      1799: goto B1799;
      1808: goto B1808;
    else D.Trap('invalid continuation') end;
  B1740:
    D.Reserve(5);
    v1 := D.Reserve(80);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(22)];
    D.ForwardWords(v1,v2,80);
    v3 := D.Words[D.Global(45)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Global(45)] := 0;
    v4 := D.Global(42);
    v5 := D.Check(v4);
    D.Words[v5] := D.Words[v5] and not (1 shl 5);
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 3;
    begin D.Step(1766); goto B1766 end;
  B1766:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord((Cardinal(v1)<32) and Odd(Cardinal(v2) shr (v1 and 31)));
    if v3=0 then begin D.Step(1799); goto B1799 end else begin D.Step(1771); goto B1771 end;
  B1771:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v2);
    v3 := D.Pool()+3;
    D.ResultWord(0);
    D.ResultWord(v3);
    D.ResultWord(2);
    D.SaveValues();
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    if (v6<0) or (v6>3) then D.Trap('range');
    v7 := D.Check(Int64(v5)+Int64(v6)*20);
    D.Words[D.Check(Int64(v4)+0)] := v7;
    D.RestoreValues(v4);
    D.ResultWord(0);
    PC := 1797;
    D.Invoke(D.Target(2),16);
    Exit;
  B1797:
    D.Release(2);
    begin D.Step(1799); goto B1799 end;
  B1799:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1766); goto B1766 end else begin D.Step(1808); goto B1808 end;
  B1808:
    v1 := D.Global(43);
    v2 := D.Check(v1);
    D.Words[v2] := D.Words[v2] and not (1 shl 5);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B1813, B1821, B1846;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      1813: goto B1813;
      1821: goto B1821;
      1846: goto B1846;
    else D.Trap('invalid continuation') end;
  B1813:
    v1 := D.Global(42);
    v2 := D.Check(v1);
    D.Words[v2] := D.Words[v2] and not (1 shl 2);
    D.ResultWord(2);
    PC := 1821;
    D.Invoke(D.Target(2),3);
    Exit;
  B1821:
    v1 := D.Words[D.Global(46)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Global(10)] := v2;
    v3 := D.Words[D.Global(46)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    D.Words[D.Global(11)] := v4;
    v5 := D.Words[D.Global(46)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    D.Words[D.Global(12)] := v6;
    v7 := D.Words[D.Global(46)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    D.Words[D.Global(13)] := v8;
    v9 := D.Words[D.Global(46)];
    v10 := D.Words[D.Check(Int64(v9)+4)];
    D.Words[D.Global(14)] := v10;
    v11 := D.Words[D.Global(46)];
    v12 := D.Words[D.Check(Int64(v11)+5)];
    D.Words[D.Global(15)] := v12;
    PC := 1846;
    D.Enter(12,D.Frame^);
    Exit;
  B1846:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine22;
  label B1847, B1855, B1880;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      1847: goto B1847;
      1855: goto B1855;
      1880: goto B1880;
    else D.Trap('invalid continuation') end;
  B1847:
    v1 := D.Global(42);
    v2 := D.Check(v1);
    D.Words[v2] := D.Words[v2] and not (1 shl 3);
    D.ResultWord(0);
    PC := 1855;
    D.Invoke(D.Target(2),3);
    Exit;
  B1855:
    v1 := D.Words[D.Global(46)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Global(10)] := v2;
    v3 := D.Words[D.Global(46)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    D.Words[D.Global(11)] := v4;
    v5 := D.Words[D.Global(46)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    D.Words[D.Global(12)] := v6;
    v7 := D.Words[D.Global(46)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    D.Words[D.Global(13)] := v8;
    v9 := D.Words[D.Global(46)];
    v10 := D.Words[D.Check(Int64(v9)+4)];
    D.Words[D.Global(14)] := v10;
    v11 := D.Words[D.Global(46)];
    v12 := D.Words[D.Check(Int64(v11)+5)];
    D.Words[D.Global(15)] := v12;
    PC := 1880;
    D.Enter(12,D.Frame^);
    Exit;
  B1880:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine23;
  label B1881, B1888, B1894, B1898, B1899, B1908, B1910, B1912, B1921, B1922, B1924, B1933, B1935, B1937, B1943, B1945, B1947, B1953, B1955, B1957;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1881: goto B1881;
      1888: goto B1888;
      1894: goto B1894;
      1898: goto B1898;
      1899: goto B1899;
      1908: goto B1908;
      1910: goto B1910;
      1912: goto B1912;
      1921: goto B1921;
      1922: goto B1922;
      1924: goto B1924;
      1933: goto B1933;
      1935: goto B1935;
      1937: goto B1937;
      1943: goto B1943;
      1945: goto B1945;
      1947: goto B1947;
      1953: goto B1953;
      1955: goto B1955;
      1957: goto B1957;
    else D.Trap('invalid continuation') end;
  B1881:
    v1 := D.Words[D.Global(42)];
    v2 := D.Words[D.Global(43)];
    v3 := v1 or (v2);
    if v3=0 then begin D.Step(1957); goto B1957 end else begin D.Step(1888); goto B1888 end;
  B1888:
    v1 := D.Words[D.Global(42)];
    v2 := Ord((Cardinal(4)<32) and Odd(Cardinal(v1) shr (4 and 31)));
    if v2=0 then begin D.Step(1899); goto B1899 end else begin D.Step(1894); goto B1894 end;
  B1894:
    D.ResultWord(0);
    PC := 1898;
    D.Invoke(D.Target(2),5);
    Exit;
  B1898:
    D.ReturnFrame();
    Exit;
  B1899:
    v1 := D.Words[D.Global(42)];
    v2 := D.Words[D.Global(43)];
    v3 := v1 or (v2);
    v4 := Ord((Cardinal(0)<32) and Odd(Cardinal(v3) shr (0 and 31)));
    if v4=0 then begin D.Step(1912); goto B1912 end else begin D.Step(1908); goto B1908 end;
  B1908:
    PC := 1910;
    D.Enter(17,D.Frame^);
    Exit;
  B1910:
    begin D.Step(1881); goto B1881 end;
  B1912:
    v1 := D.Words[D.Global(42)];
    v2 := D.Words[D.Global(43)];
    v3 := v1 or (v2);
    v4 := Ord((Cardinal(1)<32) and Odd(Cardinal(v3) shr (1 and 31)));
    if v4=0 then begin D.Step(1924); goto B1924 end else begin D.Step(1921); goto B1921 end;
  B1921:
    PC := 1922;
    D.Enter(9,D.Frame^);
    Exit;
  B1922:
    begin D.Step(1881); goto B1881 end;
  B1924:
    v1 := D.Words[D.Global(42)];
    v2 := D.Words[D.Global(43)];
    v3 := v1 or (v2);
    v4 := Ord((Cardinal(5)<32) and Odd(Cardinal(v3) shr (5 and 31)));
    if v4=0 then begin D.Step(1937); goto B1937 end else begin D.Step(1933); goto B1933 end;
  B1933:
    PC := 1935;
    D.Enter(20,D.Frame^);
    Exit;
  B1935:
    begin D.Step(1881); goto B1881 end;
  B1937:
    v1 := D.Words[D.Global(42)];
    v2 := Ord((Cardinal(2)<32) and Odd(Cardinal(v1) shr (2 and 31)));
    if v2=0 then begin D.Step(1947); goto B1947 end else begin D.Step(1943); goto B1943 end;
  B1943:
    PC := 1945;
    D.Enter(21,D.Frame^);
    Exit;
  B1945:
    begin D.Step(1881); goto B1881 end;
  B1947:
    v1 := D.Words[D.Global(42)];
    v2 := Ord((Cardinal(3)<32) and Odd(Cardinal(v1) shr (3 and 31)));
    if v2=0 then begin D.Step(1881); goto B1881 end else begin D.Step(1953); goto B1953 end;
  B1953:
    PC := 1955;
    D.Enter(22,D.Frame^);
    Exit;
  B1955:
    begin D.Step(1881); goto B1881 end;
  B1957:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B1958, B1964, B1965, B1966, B1971, B1988, B1991, B1995;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1958: goto B1958;
      1964: goto B1964;
      1965: goto B1965;
      1966: goto B1966;
      1971: goto B1971;
      1988: goto B1988;
      1991: goto B1991;
      1995: goto B1995;
    else D.Trap('invalid continuation') end;
  B1958:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(1966); goto B1966 end else begin D.Step(1964); goto B1964 end;
  B1964:
    PC := 1965;
    D.Enter(3,D.Frame^);
    Exit;
  B1965:
    D.ReturnFrame();
    Exit;
  B1966:
    v1 := D.Words[D.Global(25)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1991); goto B1991 end else begin D.Step(1971); goto B1971 end;
  B1971:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Global(23)] := v1;
    D.Words[D.Global(42)] := 0;
    D.Words[D.Global(43)] := 35;
    D.Words[D.Global(45)] := 15;
    D.ResultWord(0);
    PC := 1988;
    D.Invoke(D.Target(2),5);
    Exit;
  B1988:
    D.Words[D.Global(25)] := 1;
    begin D.Step(1991); goto B1991 end;
  B1991:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1995;
    D.Enter(2,D.Frame^);
    Exit;
  B1995:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B1996, B2007, B2008, B2012;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1996: goto B1996;
      2007: goto B2007;
      2008: goto B2008;
      2012: goto B2012;
    else D.Trap('invalid continuation') end;
  B1996:
    D.Reserve(1);
    v1 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(25)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(2008); goto B2008 end else begin D.Step(2007); goto B2007 end;
  B2007:
    D.ReturnFrame();
    Exit;
  B2008:
    D.ResultWord(0);
    PC := 2012;
    D.Invoke(D.Target(2),5);
    Exit;
  B2012:
    D.Words[D.Global(23)] := 2147483520;
    D.Words[D.Global(25)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B2019, B2029, B2030, B2098;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31: LongInt;
  begin
    case PC of
      2019: goto B2019;
      2029: goto B2029;
      2030: goto B2030;
      2098: goto B2098;
    else D.Trap('invalid continuation') end;
  B2019:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Global(25)];
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(2030); goto B2030 end else begin D.Step(2029); goto B2029 end;
  B2029:
    D.ReturnFrame();
    Exit;
  B2030:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Global(2)] := v1;
    v2 := D.ExternalWord(D.Target(2),9);
    v3 := LongInt(Int64(v1) * (v2));
    v4 := D.ExternalWord(D.Target(2),8);
    if v4=0 then D.Trap('division by zero');
    v5 := KronosDivide(v3,v4,kdDiv);
    D.Words[D.Global(3)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(4)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(5)] := v7;
    v8 := D.Words[D.Global(4)];
    v9 := D.Words[D.Global(2)];
    v10 := LongInt(Int64(400) * (v9));
    v11 := LongInt(Int64(v8) - (v10));
    D.Words[D.Global(6)] := v11;
    v12 := D.Words[D.Global(4)];
    v13 := D.Words[D.Global(2)];
    v14 := LongInt(Int64(399) * (v13));
    v15 := LongInt(Int64(v12) + (v14));
    D.Words[D.Global(7)] := v15;
    v16 := D.Words[D.Global(5)];
    v17 := D.Words[D.Global(3)];
    v18 := LongInt(Int64(150) * (v17));
    v19 := LongInt(Int64(v16) - (v18));
    D.Words[D.Global(8)] := v19;
    v20 := D.Words[D.Global(5)];
    v21 := D.Words[D.Global(3)];
    v22 := LongInt(Int64(101) * (v21));
    v23 := LongInt(Int64(v20) + (v22));
    D.Words[D.Global(9)] := v23;
    v24 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(26)] := v24;
    v25 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(27)] := v25;
    v26 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(28)] := v26;
    v27 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(29)] := v27;
    v28 := D.Global(42);
    v29 := D.Check(v28);
    D.Words[v29] := D.Words[v29] or (1 shl 0);
    v30 := D.Global(42);
    v31 := D.Check(v30);
    D.Words[v31] := D.Words[v31] or (1 shl 1);
    PC := 2098;
    D.Enter(23,D.Frame^);
    Exit;
  B2098:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B2099, B2105, B2106, B2124;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      2099: goto B2099;
      2105: goto B2105;
      2106: goto B2106;
      2124: goto B2124;
    else D.Trap('invalid continuation') end;
  B2099:
    D.SaveValues();
    v1 := D.Words[D.Global(25)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2106); goto B2106 end else begin D.Step(2105); goto B2105 end;
  B2105:
    D.ReturnFrame();
    Exit;
  B2106:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Global(26)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Global(28)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(27)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(29)] := v4;
    v5 := D.Global(42);
    v6 := D.Check(v5);
    D.Words[v6] := D.Words[v6] or (1 shl 1);
    PC := 2124;
    D.Enter(23,D.Frame^);
    Exit;
  B2124:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B2125, B2139, B2140, B2172, B2187;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      2125: goto B2125;
      2139: goto B2139;
      2140: goto B2140;
      2172: goto B2172;
      2187: goto B2187;
    else D.Trap('invalid continuation') end;
  B2125:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := v5 div 4+1;
    v7 := D.Reserve(v6);
    D.Words[D.Check(D.Frame^+5)] := v7;
    D.CopyWords(v7,v4,v6);
    v8 := D.Words[D.Global(25)];
    v9 := Ord(v8=0);
    if v9=0 then begin D.Step(2140); goto B2140 end else begin D.Step(2139); goto B2139 end;
  B2139:
    D.ReturnFrame();
    Exit;
  B2140:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Global(22)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    if (v4<0) or (v4>3) then D.Trap('range');
    v5 := D.Check(Int64(v3)+Int64(v4)*20);
    D.Words[D.Check(Int64(v2)+1)] := v5;
    D.Words[D.Check(Int64(v2)+0)] := 79;
    v6 := D.Pool()+4;
    D.ResultWord(v6);
    D.ResultWord(2);
    D.SaveValues();
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v7)+0)] := v8;
    D.RestoreValues(v7);
    D.ResultWord(0);
    PC := 2172;
    D.Invoke(D.Target(3),1);
    Exit;
  B2172:
    D.Release(3);
    v1 := D.Global(45);
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>31) then D.Trap('range');
    v3 := D.Check(v1);
    if Cardinal(v2)>31 then D.Trap('set element');
    D.Words[v3] := D.Words[v3] or (1 shl v2);
    v4 := D.Global(42);
    v5 := D.Check(v4);
    D.Words[v5] := D.Words[v5] or (1 shl 5);
    PC := 2187;
    D.Enter(23,D.Frame^);
    Exit;
  B2187:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B2188, B2194, B2195, B2223;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      2188: goto B2188;
      2194: goto B2194;
      2195: goto B2195;
      2223: goto B2223;
    else D.Trap('invalid continuation') end;
  B2188:
    D.SaveValues();
    v1 := D.Words[D.Global(25)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2195); goto B2195 end else begin D.Step(2194); goto B2194 end;
  B2194:
    D.ReturnFrame();
    Exit;
  B2195:
    v1 := D.Words[D.Global(46)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v3)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v5)+2)] := v6;
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v7)+3)] := v8;
    v9 := D.Words[D.Check(D.Frame^+9)];
    v10 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v9)+4)] := v10;
    v11 := D.Words[D.Check(D.Frame^+9)];
    v12 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v11)+5)] := v12;
    v13 := D.Global(42);
    v14 := D.Check(v13);
    D.Words[v14] := D.Words[v14] or (1 shl 2);
    PC := 2223;
    D.Enter(23,D.Frame^);
    Exit;
  B2223:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B2224, B2230, B2231, B2259;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      2224: goto B2224;
      2230: goto B2230;
      2231: goto B2231;
      2259: goto B2259;
    else D.Trap('invalid continuation') end;
  B2224:
    D.SaveValues();
    v1 := D.Words[D.Global(25)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2231); goto B2231 end else begin D.Step(2230); goto B2230 end;
  B2230:
    D.ReturnFrame();
    Exit;
  B2231:
    v1 := D.Words[D.Global(46)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v3)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v5)+2)] := v6;
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v7)+3)] := v8;
    v9 := D.Words[D.Check(D.Frame^+9)];
    v10 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v9)+4)] := v10;
    v11 := D.Words[D.Check(D.Frame^+9)];
    v12 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v11)+5)] := v12;
    v13 := D.Global(42);
    v14 := D.Check(v13);
    D.Words[v14] := D.Words[v14] or (1 shl 3);
    PC := 2259;
    D.Enter(23,D.Frame^);
    Exit;
  B2259:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B2260, B2281, B2307, B2321;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      2260: goto B2260;
      2281: goto B2281;
      2307: goto B2307;
      2321: goto B2321;
    else D.Trap('invalid continuation') end;
  B2260:
    D.Words[D.Global(20)] := 2147483520;
    D.Words[D.Global(23)] := 2147483520;
    D.Words[D.Global(47)] := 2147483520;
    D.Words[D.Global(25)] := 0;
    D.Words[D.Global(45)] := 0;
    D.Words[D.Global(53)] := 0;
    D.Words[D.Global(54)] := 3;
    begin D.Step(2281); goto B2281 end;
  B2281:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Global(22)];
    v3 := D.Words[D.Global(53)];
    if (v3<0) or (v3>3) then D.Trap('range');
    v4 := D.Check(Int64(v2)+Int64(v3)*20);
    D.Words[D.Check(Int64(v1)+1)] := v4;
    D.Words[D.Check(Int64(v1)+0)] := 79;
    v5 := D.Pool()+5;
    v6 := -(1);
    D.ResultWord(v5);
    D.ResultWord(0);
    D.ResultWord(2147483520);
    D.ResultWord(v6);
    PC := 2307;
    D.Invoke(D.Target(3),1);
    Exit;
  B2307:
    D.Release(2);
    v1 := D.Words[D.Global(53)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Global(53)] := v2;
    v3 := D.Words[D.Global(54)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2281); goto B2281 end else begin D.Step(2321); goto B2321 end;
  B2321:
    D.Words[D.Global(20)] := 2147483520;
    D.Words[D.Global(47)] := 2147483520;
    D.Words[D.Global(17)] := 1;
    D.Words[D.Global(18)] := 1;
    D.Words[D.Global(48)] := 65535;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    96..148: Routine8;
    149..287: Routine9;
    288..328: Routine11;
    330..647: Routine10;
    648..753: Routine12;
    756..863: Routine13;
    881..945: Routine14;
    946..987: Routine15;
    988..1184: Routine16;
    1185..1189: Routine18;
    1222..1423: Routine19;
    1424..1739: Routine17;
    1740..1808: Routine20;
    1813..1846: Routine21;
    1847..1880: Routine22;
    1881..1957: Routine23;
    1958..1995: Routine1;
    1996..2012: Routine3;
    2019..2098: Routine2;
    2099..2124: Routine4;
    2125..2187: Routine5;
    2188..2223: Routine6;
    2224..2259: Routine7;
    2260..2321: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

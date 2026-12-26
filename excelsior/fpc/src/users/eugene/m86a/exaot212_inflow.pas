unit ExAot212_inFlow;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from m86a/inFlow.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init212(var Image: TCodeModule);
procedure Run212(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init212(var Image: TCodeModule);
  const DataBytes: array[0..51] of Byte = (
    105,110,70,108,111,119,0,0,231,0,0,0,145,1,0,0,26,2,0,0,76,3,0,0,169,3,0,0,28,0,0,0,
    121,0,0,0,140,0,0,0,206,0,0,0,107,3,0,0,150,0,0,0);

  begin with Image do begin
    Name := 'inFlow'; Path := Name+'.pas';
    Pool := 6; Procs := 7; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 15; SetLength(Imports,8);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 7;
    Imports[1].Target := 227;
    Imports[2].Target := 233;
    Imports[3].Target := 216;
    Imports[4].Target := 234;
    Imports[5].Target := 231;
    Imports[6].Target := 226;
    Imports[7].Target := 232;
  end end;

procedure Run212(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B28, B39;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25: LongInt;
  begin
    case PC of
      28: goto B28;
      39: goto B39;
    else D.Trap('invalid continuation') end;
  B28:
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    D.ResultWord(19);
    PC := 39;
    D.Invoke(D.Target(2),8);
    Exit;
  B39:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    D.Words[D.Check(Int64(v1)+1)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+2)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+0)] := 3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v4)+3)] := 0;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := LongInt(Int64(v5) + (4));
    v7 := LongInt(Int64(v6) + (1));
    v8 := -(1);
    D.Words[D.Check(Int64(v7)+0)] := v8;
    D.Words[D.Check(Int64(v6)+0)] := 2147483520;
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := LongInt(Int64(v9) + (6));
    v11 := LongInt(Int64(v10) + (1));
    v12 := -(1);
    D.Words[D.Check(Int64(v11)+0)] := v12;
    D.Words[D.Check(Int64(v10)+0)] := 2147483520;
    v13 := D.Words[D.Check(D.Frame^+5)];
    v14 := LongInt(Int64(v13) + (9));
    v15 := LongInt(Int64(v14) + (1));
    v16 := -(1);
    D.Words[D.Check(Int64(v15)+0)] := v16;
    D.Words[D.Check(Int64(v14)+0)] := 2147483520;
    v17 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v17)+11)] := 0;
    v18 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v18)+12)] := 0;
    v19 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v19)+13)] := 0;
    v20 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v20)+14)] := 0;
    v21 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v21)+15)] := 0;
    v22 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v22)+16)] := 0;
    v23 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v23)+17)] := 2147483520;
    v24 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v24)+18)] := 0;
    v25 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v25);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B121, B126, B139;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      121: goto B121;
      126: goto B126;
      139: goto B139;
    else D.Trap('invalid continuation') end;
  B121:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(139); goto B139 end else begin D.Step(126); goto B126 end;
  B126:
    v1 := D.Words[D.Global(2)];
    v2 := D.ExternalWord(D.Target(1),4);
    v3 := D.Words[D.Global(2)];
    v4 := D.Words[D.Check(Int64(v3)+11)];
    v5 := LongInt(Int64(v2) - (v4));
    D.Words[D.Check(Int64(v1)+12)] := v5;
    D.Words[D.Global(2)] := 2147483520;
    v6 := -(1);
    D.Words[D.Global(5)] := v6;
    begin D.Step(139); goto B139 end;
  B139:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B140, B142;
  var v1, v2: LongInt;
  begin
    case PC of
      140: goto B140;
      142: goto B142;
    else D.Trap('invalid continuation') end;
  B140:
    v1 := D.Argument();
    D.Store(v1);
    PC := 142;
    D.Enter(2,D.Frame^);
    Exit;
  B142:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(2)] := v1;
    v2 := D.ExternalWord(D.Target(1),4);
    D.Words[D.Check(Int64(v1)+11)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B150, B175, B182, B187, B193, B194, B199, B205;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      150: goto B150;
      175: goto B175;
      182: goto B182;
      187: goto B187;
      193: goto B193;
      194: goto B194;
      199: goto B199;
      205: goto B205;
    else D.Trap('invalid continuation') end;
  B150:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := D.Words[D.Check(Int64(v4)+15)];
    v6 := LongInt(Int64(v2) - (v5));
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+4)];
    v9 := D.Words[D.Check(Int64(v8)+12)];
    v10 := LongInt(Int64(v6) - (v9));
    v11 := D.ExternalWord(D.Target(1),4);
    v12 := LongInt(Int64(v10) - (v11));
    v13 := D.Words[D.Check(D.Frame^)];
    v14 := D.Words[D.Check(Int64(v13)+4)];
    v15 := D.Words[D.Check(Int64(v14)+13)];
    v16 := LongInt(Int64(v12) + (v15));
    D.Words[D.Check(D.Frame^+4)] := v16;
    v17 := Ord(v16 <= 129);
    if v17=0 then begin D.Step(194); goto B194 end else begin D.Step(175); goto B175 end;
  B175:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := -(126);
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(194); goto B194 end else begin D.Step(182); goto B182 end;
  B182:
    D.ResultWord(235);
    PC := 187;
    D.Invoke(D.Target(1),1);
    Exit;
  B187:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (2));
    D.ResultWord(v2);
    PC := 193;
    D.Invoke(D.Target(1),1);
    Exit;
  B193:
    D.ReturnFrame();
    Exit;
  B194:
    D.ResultWord(233);
    PC := 199;
    D.Invoke(D.Target(1),1);
    Exit;
  B199:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (3));
    D.ResultWord(v2);
    PC := 205;
    D.Invoke(D.Target(1),2);
    Exit;
  B205:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B206, B228, B231, B245, B265, B268, B273, B278, B282, B284, B298, B328, B333, B339, B341, B372, B378, B385, B394, B398, B401, B408, B412, B413, B422, B434, B437, B442, B447, B452, B457, B461, B472, B484, B490, B498, B535, B538, B544, B547, B553, B556, B563, B572, B576, B579, B587, B603, B610, B618, B624, B626, B636, B640, B645, B651, B653, B661, B677, B684, B694, B700, B702, B710, B714, B719, B725, B727, B743, B750, B758, B764, B768, B770, B786, B793, B803, B809, B813, B815, B823, B827, B832, B838, B842, B844, B850, B858, B862, B864, B868;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      206: goto B206;
      228: goto B228;
      231: goto B231;
      245: goto B245;
      265: goto B265;
      268: goto B268;
      273: goto B273;
      278: goto B278;
      282: goto B282;
      284: goto B284;
      298: goto B298;
      328: goto B328;
      333: goto B333;
      339: goto B339;
      341: goto B341;
      372: goto B372;
      378: goto B378;
      385: goto B385;
      394: goto B394;
      398: goto B398;
      401: goto B401;
      408: goto B408;
      412: goto B412;
      413: goto B413;
      422: goto B422;
      434: goto B434;
      437: goto B437;
      442: goto B442;
      447: goto B447;
      452: goto B452;
      457: goto B457;
      461: goto B461;
      472: goto B472;
      484: goto B484;
      490: goto B490;
      498: goto B498;
      535: goto B535;
      538: goto B538;
      544: goto B544;
      547: goto B547;
      553: goto B553;
      556: goto B556;
      563: goto B563;
      572: goto B572;
      576: goto B576;
      579: goto B579;
      587: goto B587;
      603: goto B603;
      610: goto B610;
      618: goto B618;
      624: goto B624;
      626: goto B626;
      636: goto B636;
      640: goto B640;
      645: goto B645;
      651: goto B651;
      653: goto B653;
      661: goto B661;
      677: goto B677;
      684: goto B684;
      694: goto B694;
      700: goto B700;
      702: goto B702;
      710: goto B710;
      714: goto B714;
      719: goto B719;
      725: goto B725;
      727: goto B727;
      743: goto B743;
      750: goto B750;
      758: goto B758;
      764: goto B764;
      768: goto B768;
      770: goto B770;
      786: goto B786;
      793: goto B793;
      803: goto B803;
      809: goto B809;
      813: goto B813;
      815: goto B815;
      823: goto B823;
      827: goto B827;
      832: goto B832;
      838: goto B838;
      842: goto B842;
      844: goto B844;
      850: goto B850;
      858: goto B858;
      862: goto B862;
      864: goto B864;
      868: goto B868;
    else D.Trap('invalid continuation') end;
  B206:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+2;
    D.Words[D.Check(D.Frame^+10)] := v2;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.ExternalWord(D.Target(1),4);
    D.Words[D.Check(Int64(v3)+13)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := Ord((v6>=0) and (v6<=3));
    D.ResultWord(v6);
    if v7=0 then begin D.Step(864); goto B864 end else begin D.Step(228); goto B228 end;
  B228:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B231:
    v1 := D.ExternalWord(D.Target(5),11);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := D.ExternalWord(D.Target(5),12);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Check(Int64(v1)+Int64(v3)*7);
    v6 := D.Words[D.Check(Int64(v5)+0)];
    if v6=0 then begin D.Step(284); goto B284 end else begin D.Step(245); goto B245 end;
  B245:
    v1 := D.ExternalWord(D.Target(5),11);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := D.ExternalWord(D.Target(5),12);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Check(Int64(v1)+Int64(v3)*7);
    v6 := D.Words[D.Check(Int64(v5)+1)];
    D.Words[D.Check(D.Frame^+8)] := v6;
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := Ord(v7 > 65532);
    if v8=0 then begin D.Step(268); goto B268 end else begin D.Step(265); goto B265 end;
  B265:
    D.Trap('TRAP 72');
    Exit;
  B268:
    D.ResultWord(255);
    PC := 273;
    D.Invoke(D.Target(1),1);
    Exit;
  B273:
    D.ResultWord(30);
    PC := 278;
    D.Invoke(D.Target(1),1);
    Exit;
  B278:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 282;
    D.Invoke(D.Target(1),2);
    Exit;
  B282:
    begin D.Step(378); goto B378 end;
  B284:
    v1 := D.ExternalWord(D.Target(5),11);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := D.ExternalWord(D.Target(5),12);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Check(Int64(v1)+Int64(v3)*7);
    v6 := D.Words[D.Check(Int64(v5)+5)];
    if v6=0 then begin D.Step(341); goto B341 end else begin D.Step(298); goto B298 end;
  B298:
    v1 := D.ExternalWord(D.Target(5),11);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := D.ExternalWord(D.Target(5),12);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Check(Int64(v1)+Int64(v3)*7);
    v6 := D.Words[D.Check(Int64(v5)+3)];
    D.Words[D.Check(D.Frame^+8)] := v6;
    v7 := D.Words[D.Global(3)];
    v8 := D.Words[D.Check(D.Frame^+8)];
    v9 := D.Words[D.Global(4)];
    if (v8<0) or (v8>v9) then D.Trap('range');
    v10 := D.Words[D.Check(Int64(v7)+(v8))];
    v11 := D.Words[D.Check(Int64(v10)+15)];
    v12 := D.Words[D.Check(D.Frame^+4)];
    v13 := D.Words[D.Check(Int64(v12)+15)];
    v14 := LongInt(Int64(v11) - (v13));
    v15 := D.Words[D.Check(D.Frame^+4)];
    v16 := D.Words[D.Check(Int64(v15)+12)];
    v17 := LongInt(Int64(v14) - (v16));
    D.Words[D.Check(D.Frame^+7)] := v17;
    D.ResultWord(14);
    PC := 328;
    D.Invoke(D.Target(1),1);
    Exit;
  B328:
    D.ResultWord(232);
    PC := 333;
    D.Invoke(D.Target(1),1);
    Exit;
  B333:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) - (4));
    D.ResultWord(v2);
    PC := 339;
    D.Invoke(D.Target(1),2);
    Exit;
  B339:
    begin D.Step(378); goto B378 end;
  B341:
    v1 := D.ExternalWord(D.Target(5),11);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := D.ExternalWord(D.Target(5),12);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Check(Int64(v1)+Int64(v3)*7);
    v6 := D.Words[D.Check(Int64(v5)+3)];
    D.Words[D.Check(D.Frame^+8)] := v6;
    v7 := D.Words[D.Global(3)];
    v8 := D.Words[D.Check(D.Frame^+8)];
    v9 := D.Words[D.Global(4)];
    if (v8<0) or (v8>v9) then D.Trap('range');
    v10 := D.Words[D.Check(Int64(v7)+(v8))];
    v11 := D.Words[D.Check(Int64(v10)+15)];
    v12 := D.Words[D.Check(D.Frame^+4)];
    v13 := D.Words[D.Check(Int64(v12)+15)];
    v14 := LongInt(Int64(v11) - (v13));
    v15 := D.Words[D.Check(D.Frame^+4)];
    v16 := D.Words[D.Check(Int64(v15)+12)];
    v17 := LongInt(Int64(v14) - (v16));
    D.Words[D.Check(D.Frame^+7)] := v17;
    D.ResultWord(232);
    PC := 372;
    D.Invoke(D.Target(1),1);
    Exit;
  B372:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) - (3));
    D.ResultWord(v2);
    PC := 378;
    D.Invoke(D.Target(1),2);
    Exit;
  B378:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(868); goto B868 end else begin D.Step(385); goto B385 end;
  B385:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+17)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := Ord(v2 <> v4);
    if v5=0 then begin D.Step(868); goto B868 end else begin D.Step(394); goto B394 end;
  B394:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+15)];
    D.ResultWord(v3);
    PC := 398;
    D.Enter(6,D.Frame^);
    Exit;
  B398:
    begin D.Step(868); goto B868 end;
  B401:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := v1 and (1);
    if v2=0 then begin D.Step(413); goto B413 end else begin D.Step(408); goto B408 end;
  B408:
    D.ResultWord(1);
    PC := 412;
    D.Invoke(D.Target(5),4);
    Exit;
  B412:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    begin D.Step(413); goto B413 end;
  B413:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := LongInt(Int64(v3) + (v3));
    D.ResultWord(v4);
    PC := 422;
    D.Invoke(D.Target(5),4);
    Exit;
  B422:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.ExternalWord(D.Target(5),8);
    v3 := Ord(v2 > 65536);
    if v3=0 then begin D.Step(437); goto B437 end else begin D.Step(434); goto B434 end;
  B434:
    D.Trap('TRAP 72');
    Exit;
  B437:
    D.ResultWord(209);
    PC := 442;
    D.Invoke(D.Target(1),1);
    Exit;
  B442:
    D.ResultWord(230);
    PC := 447;
    D.Invoke(D.Target(1),1);
    Exit;
  B447:
    D.ResultWord(255);
    PC := 452;
    D.Invoke(D.Target(1),1);
    Exit;
  B452:
    D.ResultWord(164);
    PC := 457;
    D.Invoke(D.Target(1),1);
    Exit;
  B457:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 461;
    D.Invoke(D.Target(1),2);
    Exit;
  B461:
    D.Words[D.Check(D.Frame^+7)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(868); goto B868 end else begin D.Step(472); goto B472 end;
  B472:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (6));
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Words[D.Check(Int64(v5)+(v3))];
    D.Words[D.Check(D.Frame^+9)] := v6;
    v7 := Ord(v6 < 0);
    if v7=0 then begin D.Step(490); goto B490 end else begin D.Step(484); goto B484 end;
  B484:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(Int64(v2)+15)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    begin D.Step(498); goto B498 end;
  B490:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Words[D.Check(Int64(v5)+(v3))];
    v7 := D.Words[D.Check(Int64(v6)+15)];
    D.Words[D.Check(D.Frame^+6)] := v7;
    begin D.Step(498); goto B498 end;
  B498:
    v1 := D.ExternalWord(D.Target(5),6);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.ExternalWord(D.Target(5),7);
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v4);
    v5 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v5)],1);
    v6 := D.ExternalWord(D.Target(5),6);
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.ExternalWord(D.Target(5),7);
    if (v7<0) or (v7>v8) then D.Trap('range');
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := LongInt(RorDWord(Cardinal(v9),8 and 31));
    D.Bytes[D.ByteIndex(v6,v7)] := Byte(v10);
    v11 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v11)],1);
    v12 := D.Words[D.Check(D.Frame^+7)];
    v13 := LongInt(Int64(v12) + (1));
    D.Words[D.Check(D.Frame^+7)] := v13;
    v14 := D.Words[D.Check(D.Frame^+11)];
    v15 := Ord(v13 > v14);
    if v15=0 then begin D.Step(472); goto B472 end else begin D.Step(535); goto B535 end;
  B535:
    begin D.Step(868); goto B868 end;
  B538:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(547); goto B547 end else begin D.Step(544); goto B544 end;
  B544:
    D.Trap('TRAP 72');
    Exit;
  B547:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(556); goto B556 end else begin D.Step(553); goto B553 end;
  B553:
    D.Trap('TRAP 72');
    Exit;
  B556:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := Ord(v2 = v4);
    if v5=0 then begin D.Step(579); goto B579 end else begin D.Step(563); goto B563 end;
  B563:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+17)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := Ord(v2 <> v4);
    if v5=0 then begin D.Step(868); goto B868 end else begin D.Step(572); goto B572 end;
  B572:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+15)];
    D.ResultWord(v3);
    PC := 576;
    D.Enter(6,D.Frame^);
    Exit;
  B576:
    begin D.Step(868); goto B868 end;
  B579:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+17)];
    v5 := Ord(v2 = v4);
    if v5=0 then begin D.Step(653); goto B653 end else begin D.Step(587); goto B587 end;
  B587:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+15)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+15)];
    v6 := LongInt(Int64(v3) - (v5));
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+12)];
    v9 := LongInt(Int64(v6) - (v8));
    D.Words[D.Check(D.Frame^+7)] := v9;
    v10 := Ord(v9 <= 129);
    if v10=0 then begin D.Step(626); goto B626 end else begin D.Step(603); goto B603 end;
  B603:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := -(126);
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(626); goto B626 end else begin D.Step(610); goto B610 end;
  B610:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := LongInt(Int64(112) + (v2));
    D.ResultWord(v3);
    PC := 618;
    D.Invoke(D.Target(1),1);
    Exit;
  B618:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) - (2));
    D.ResultWord(v2);
    PC := 624;
    D.Invoke(D.Target(1),1);
    Exit;
  B624:
    begin D.Step(868); goto B868 end;
  B626:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := v2 xor (1);
    v4 := LongInt(Int64(112) + (v3));
    D.ResultWord(v4);
    PC := 636;
    D.Invoke(D.Target(1),1);
    Exit;
  B636:
    D.ResultWord(3);
    PC := 640;
    D.Invoke(D.Target(1),1);
    Exit;
  B640:
    D.ResultWord(233);
    PC := 645;
    D.Invoke(D.Target(1),1);
    Exit;
  B645:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) - (5));
    D.ResultWord(v2);
    PC := 651;
    D.Invoke(D.Target(1),2);
    Exit;
  B651:
    begin D.Step(868); goto B868 end;
  B653:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+17)];
    v5 := Ord(v2 = v4);
    if v5=0 then begin D.Step(727); goto B727 end else begin D.Step(661); goto B661 end;
  B661:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(Int64(v2)+15)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+15)];
    v6 := LongInt(Int64(v3) - (v5));
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+12)];
    v9 := LongInt(Int64(v6) - (v8));
    D.Words[D.Check(D.Frame^+7)] := v9;
    v10 := Ord(v9 <= 129);
    if v10=0 then begin D.Step(702); goto B702 end else begin D.Step(677); goto B677 end;
  B677:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := -(126);
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(702); goto B702 end else begin D.Step(684); goto B684 end;
  B684:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := v2 xor (1);
    v4 := LongInt(Int64(112) + (v3));
    D.ResultWord(v4);
    PC := 694;
    D.Invoke(D.Target(1),1);
    Exit;
  B694:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) - (2));
    D.ResultWord(v2);
    PC := 700;
    D.Invoke(D.Target(1),1);
    Exit;
  B700:
    begin D.Step(868); goto B868 end;
  B702:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := LongInt(Int64(112) + (v2));
    D.ResultWord(v3);
    PC := 710;
    D.Invoke(D.Target(1),1);
    Exit;
  B710:
    D.ResultWord(3);
    PC := 714;
    D.Invoke(D.Target(1),1);
    Exit;
  B714:
    D.ResultWord(233);
    PC := 719;
    D.Invoke(D.Target(1),1);
    Exit;
  B719:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) - (5));
    D.ResultWord(v2);
    PC := 725;
    D.Invoke(D.Target(1),2);
    Exit;
  B725:
    begin D.Step(868); goto B868 end;
  B727:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+15)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+15)];
    v6 := LongInt(Int64(v3) - (v5));
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+12)];
    v9 := LongInt(Int64(v6) - (v8));
    D.Words[D.Check(D.Frame^+7)] := v9;
    v10 := Ord(v9 <= 129);
    if v10=0 then begin D.Step(770); goto B770 end else begin D.Step(743); goto B743 end;
  B743:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := -(126);
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(770); goto B770 end else begin D.Step(750); goto B750 end;
  B750:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := LongInt(Int64(112) + (v2));
    D.ResultWord(v3);
    PC := 758;
    D.Invoke(D.Target(1),1);
    Exit;
  B758:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) - (2));
    D.ResultWord(v2);
    PC := 764;
    D.Invoke(D.Target(1),1);
    Exit;
  B764:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(Int64(v2)+15)];
    D.ResultWord(v3);
    PC := 768;
    D.Enter(6,D.Frame^);
    Exit;
  B768:
    begin D.Step(868); goto B868 end;
  B770:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(Int64(v2)+15)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+15)];
    v6 := LongInt(Int64(v3) - (v5));
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+12)];
    v9 := LongInt(Int64(v6) - (v8));
    D.Words[D.Check(D.Frame^+7)] := v9;
    v10 := Ord(v9 <= 129);
    if v10=0 then begin D.Step(815); goto B815 end else begin D.Step(786); goto B786 end;
  B786:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := -(126);
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(815); goto B815 end else begin D.Step(793); goto B793 end;
  B793:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := v2 xor (1);
    v4 := LongInt(Int64(112) + (v3));
    D.ResultWord(v4);
    PC := 803;
    D.Invoke(D.Target(1),1);
    Exit;
  B803:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) - (2));
    D.ResultWord(v2);
    PC := 809;
    D.Invoke(D.Target(1),1);
    Exit;
  B809:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+15)];
    D.ResultWord(v3);
    PC := 813;
    D.Enter(6,D.Frame^);
    Exit;
  B813:
    begin D.Step(868); goto B868 end;
  B815:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := LongInt(Int64(112) + (v2));
    D.ResultWord(v3);
    PC := 823;
    D.Invoke(D.Target(1),1);
    Exit;
  B823:
    D.ResultWord(3);
    PC := 827;
    D.Invoke(D.Target(1),1);
    Exit;
  B827:
    D.ResultWord(233);
    PC := 832;
    D.Invoke(D.Target(1),1);
    Exit;
  B832:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) - (5));
    D.ResultWord(v2);
    PC := 838;
    D.Invoke(D.Target(1),2);
    Exit;
  B838:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+15)];
    D.ResultWord(v3);
    PC := 842;
    D.Enter(6,D.Frame^);
    Exit;
  B842:
    begin D.Step(868); goto B868 end;
  B844:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(868); goto B868 end else begin D.Step(850); goto B850 end;
  B850:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+17)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := Ord(v2 <> v4);
    if v5=0 then begin D.Step(868); goto B868 end else begin D.Step(858); goto B858 end;
  B858:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+15)];
    D.ResultWord(v3);
    PC := 862;
    D.Enter(6,D.Frame^);
    Exit;
  B862:
    begin D.Step(868); goto B868 end;
  B864:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B868:
    v1 := D.ExternalWord(D.Target(1),4);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+13)];
    v4 := LongInt(Int64(v1) - (v3));
    D.ResultWord(v4);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B875, B889, B890, B908, B916, B928;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      875: goto B875;
      889: goto B889;
      890: goto B890;
      908: goto B908;
      916: goto B916;
      928: goto B928;
    else D.Trap('invalid continuation') end;
  B875:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := SarLongInt(v2,12 and 31);
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := D.Words[D.Global(5)];
    v6 := Ord(v4 = v5);
    if v6=0 then begin D.Step(890); goto B890 end else begin D.Step(889); goto B889 end;
  B889:
    D.ReturnFrame();
    Exit;
  B890:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(5)] := v1;
    v2 := D.Words[D.Global(2)];
    v3 := LongInt(Int64(v2) + (9));
    v4 := LongInt(Int64(v3) + (1));
    v5 := D.Words[D.Global(2)];
    v6 := D.Words[D.Check(Int64(v5)+10)];
    v7 := LongInt(Int64(v6) + (1));
    v8 := LongInt(Int64(v7) + (1));
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v8);
    D.ResultWord(4);
    PC := 908;
    D.Invoke(D.Target(2),10);
    Exit;
  B908:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := Ord(v3 > 1);
    if v4=0 then begin D.Step(928); goto B928 end else begin D.Step(916); goto B916 end;
  B916:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.ExternalWord(D.Target(1),4);
    v3 := D.Words[D.Global(2)];
    v4 := D.Words[D.Check(Int64(v3)+11)];
    v5 := LongInt(Int64(v2) - (v4));
    v6 := LongInt(RolDWord(Cardinal(v5),16 and 31));
    v7 := LongInt(Int64(v1) + (v6));
    D.Words[D.Check(D.Frame^+5)] := v7;
    begin D.Step(928); goto B928 end;
  B928:
    v1 := D.Words[D.Global(2)];
    v2 := LongInt(Int64(v1) + (9));
    v3 := D.Words[D.Global(2)];
    v4 := D.Words[D.Check(Int64(v3)+10)];
    v5 := D.Check(v2);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v6)+(v4))] := v7;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B937;
  var v1, v2: LongInt;
  begin
    case PC of
      937: goto B937;
    else D.Trap('invalid continuation') end;
  B937:
    D.Words[D.Global(2)] := 2147483520;
    D.Words[D.Global(3)] := 2147483520;
    v1 := -(1);
    D.Words[D.Global(4)] := v1;
    D.Words[D.Global(2)] := 2147483520;
    v2 := -(1);
    D.Words[D.Global(5)] := v2;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    28..39: Routine1;
    121..139: Routine2;
    140..142: Routine3;
    150..205: Routine6;
    206..868: Routine4;
    875..928: Routine5;
    937..937: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

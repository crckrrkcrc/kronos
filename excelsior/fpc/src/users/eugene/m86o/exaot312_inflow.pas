unit ExAot312_inFlow;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from m86o/inFlow.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init312(var Image: TCodeModule);
procedure Run312(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init312(var Image: TCodeModule);
  const DataBytes: array[0..59] of Byte = (
    105,110,70,108,111,119,0,0,199,0,0,0,42,3,0,0,112,1,0,0,231,1,0,0,23,3,0,0,50,4,0,0,
    32,0,0,0,89,0,0,0,108,0,0,0,174,0,0,0,85,3,0,0,147,3,0,0,118,0,0,0);

  begin with Image do begin
    Name := 'inFlow'; Path := Name+'.pas';
    Pool := 7; Procs := 8; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 16; SetLength(Imports,8);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 7;
    Imports[1].Target := 328;
    Imports[2].Target := 333;
    Imports[3].Target := 316;
    Imports[4].Target := 334;
    Imports[5].Target := 331;
    Imports[6].Target := 327;
    Imports[7].Target := 332;
  end end;

procedure Run312(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B32, B42;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      32: goto B32;
      42: goto B42;
    else D.Trap('invalid continuation') end;
  B32:
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    D.ResultWord(14);
    PC := 42;
    D.Invoke(D.Target(2),8);
    Exit;
  B42:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+1)] := 4;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+3)] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v4) + (5));
    v6 := LongInt(Int64(v5) + (1));
    v7 := -(1);
    D.Words[D.Check(Int64(v6)+0)] := v7;
    D.Words[D.Check(Int64(v5)+0)] := 2147483520;
    v8 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v8)+7)] := 0;
    v9 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v9)+8)] := 0;
    v10 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v10)+9)] := 0;
    v11 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v11)+10)] := 0;
    v12 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v12)+11)] := 0;
    v13 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v13)+12)] := 0;
    v14 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v14)+13)] := 2147483520;
    v15 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v15);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B89, B94, B107;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      89: goto B89;
      94: goto B94;
      107: goto B107;
    else D.Trap('invalid continuation') end;
  B89:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(107); goto B107 end else begin D.Step(94); goto B94 end;
  B94:
    v1 := D.Words[D.Global(2)];
    v2 := D.ExternalWord(D.Target(1),4);
    v3 := D.Words[D.Global(2)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := LongInt(Int64(v2) - (v4));
    D.Words[D.Check(Int64(v1)+8)] := v5;
    D.Words[D.Global(2)] := 2147483520;
    v6 := -(1);
    D.Words[D.Global(6)] := v6;
    begin D.Step(107); goto B107 end;
  B107:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B108, B110;
  var v1, v2: LongInt;
  begin
    case PC of
      108: goto B108;
      110: goto B110;
    else D.Trap('invalid continuation') end;
  B108:
    v1 := D.Argument();
    D.Store(v1);
    PC := 110;
    D.Enter(2,D.Frame^);
    Exit;
  B110:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(2)] := v1;
    v2 := D.ExternalWord(D.Target(1),4);
    D.Words[D.Check(Int64(v1)+7)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B118, B143, B150, B155, B161, B162, B167, B173;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      118: goto B118;
      143: goto B143;
      150: goto B150;
      155: goto B155;
      161: goto B161;
      162: goto B162;
      167: goto B167;
      173: goto B173;
    else D.Trap('invalid continuation') end;
  B118:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := D.Words[D.Check(Int64(v4)+11)];
    v6 := LongInt(Int64(v2) - (v5));
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+4)];
    v9 := D.Words[D.Check(Int64(v8)+8)];
    v10 := LongInt(Int64(v6) - (v9));
    v11 := D.ExternalWord(D.Target(1),4);
    v12 := LongInt(Int64(v10) - (v11));
    v13 := D.Words[D.Check(D.Frame^)];
    v14 := D.Words[D.Check(Int64(v13)+4)];
    v15 := D.Words[D.Check(Int64(v14)+9)];
    v16 := LongInt(Int64(v12) + (v15));
    D.Words[D.Check(D.Frame^+4)] := v16;
    v17 := Ord(v16 <= 129);
    if v17=0 then begin D.Step(162); goto B162 end else begin D.Step(143); goto B143 end;
  B143:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := -(126);
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(162); goto B162 end else begin D.Step(150); goto B150 end;
  B150:
    D.ResultWord(235);
    PC := 155;
    D.Invoke(D.Target(1),1);
    Exit;
  B155:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (2));
    D.ResultWord(v2);
    PC := 161;
    D.Invoke(D.Target(1),1);
    Exit;
  B161:
    D.ReturnFrame();
    Exit;
  B162:
    D.ResultWord(233);
    PC := 167;
    D.Invoke(D.Target(1),1);
    Exit;
  B167:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (3));
    D.ResultWord(v2);
    PC := 173;
    D.Invoke(D.Target(1),2);
    Exit;
  B173:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B174, B196, B199, B213, B233, B236, B241, B246, B250, B252, B266, B296, B301, B307, B309, B340, B346, B353, B361, B365, B368, B375, B379, B380, B389, B401, B404, B409, B414, B419, B424, B428, B439, B484, B487, B493, B496, B502, B505, B512, B520, B524, B527, B534, B550, B557, B565, B571, B574, B584, B588, B593, B599, B601, B608, B624, B631, B641, B647, B649, B657, B661, B666, B672, B674, B690, B697, B705, B711, B715, B717, B733, B740, B750, B756, B760, B762, B770, B774, B779, B785, B789, B791, B797, B804, B808, B810, B815, B819, B823, B829, B836, B840, B842, B846;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22: LongInt;
  begin
    case PC of
      174: goto B174;
      196: goto B196;
      199: goto B199;
      213: goto B213;
      233: goto B233;
      236: goto B236;
      241: goto B241;
      246: goto B246;
      250: goto B250;
      252: goto B252;
      266: goto B266;
      296: goto B296;
      301: goto B301;
      307: goto B307;
      309: goto B309;
      340: goto B340;
      346: goto B346;
      353: goto B353;
      361: goto B361;
      365: goto B365;
      368: goto B368;
      375: goto B375;
      379: goto B379;
      380: goto B380;
      389: goto B389;
      401: goto B401;
      404: goto B404;
      409: goto B409;
      414: goto B414;
      419: goto B419;
      424: goto B424;
      428: goto B428;
      439: goto B439;
      484: goto B484;
      487: goto B487;
      493: goto B493;
      496: goto B496;
      502: goto B502;
      505: goto B505;
      512: goto B512;
      520: goto B520;
      524: goto B524;
      527: goto B527;
      534: goto B534;
      550: goto B550;
      557: goto B557;
      565: goto B565;
      571: goto B571;
      574: goto B574;
      584: goto B584;
      588: goto B588;
      593: goto B593;
      599: goto B599;
      601: goto B601;
      608: goto B608;
      624: goto B624;
      631: goto B631;
      641: goto B641;
      647: goto B647;
      649: goto B649;
      657: goto B657;
      661: goto B661;
      666: goto B666;
      672: goto B672;
      674: goto B674;
      690: goto B690;
      697: goto B697;
      705: goto B705;
      711: goto B711;
      715: goto B715;
      717: goto B717;
      733: goto B733;
      740: goto B740;
      750: goto B750;
      756: goto B756;
      760: goto B760;
      762: goto B762;
      770: goto B770;
      774: goto B774;
      779: goto B779;
      785: goto B785;
      789: goto B789;
      791: goto B791;
      797: goto B797;
      804: goto B804;
      808: goto B808;
      810: goto B810;
      815: goto B815;
      819: goto B819;
      823: goto B823;
      829: goto B829;
      836: goto B836;
      840: goto B840;
      842: goto B842;
      846: goto B846;
    else D.Trap('invalid continuation') end;
  B174:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+2;
    D.Words[D.Check(D.Frame^+10)] := v2;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.ExternalWord(D.Target(1),4);
    D.Words[D.Check(Int64(v3)+9)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := Ord((v6>=0) and (v6<=4));
    D.ResultWord(v6);
    if v7=0 then begin D.Step(842); goto B842 end else begin D.Step(196); goto B196 end;
  B196:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B199:
    v1 := D.ExternalWord(D.Target(5),11);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := D.ExternalWord(D.Target(5),12);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Check(Int64(v1)+Int64(v3)*7);
    v6 := D.Words[D.Check(Int64(v5)+0)];
    if v6=0 then begin D.Step(252); goto B252 end else begin D.Step(213); goto B213 end;
  B213:
    v1 := D.ExternalWord(D.Target(5),11);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := D.ExternalWord(D.Target(5),12);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Check(Int64(v1)+Int64(v3)*7);
    v6 := D.Words[D.Check(Int64(v5)+1)];
    D.Words[D.Check(D.Frame^+8)] := v6;
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := Ord(v7 > 65532);
    if v8=0 then begin D.Step(236); goto B236 end else begin D.Step(233); goto B233 end;
  B233:
    D.Trap('TRAP 72');
    Exit;
  B236:
    D.ResultWord(255);
    PC := 241;
    D.Invoke(D.Target(1),1);
    Exit;
  B241:
    D.ResultWord(30);
    PC := 246;
    D.Invoke(D.Target(1),1);
    Exit;
  B246:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 250;
    D.Invoke(D.Target(1),2);
    Exit;
  B250:
    begin D.Step(346); goto B346 end;
  B252:
    v1 := D.ExternalWord(D.Target(5),11);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := D.ExternalWord(D.Target(5),12);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Check(Int64(v1)+Int64(v3)*7);
    v6 := D.Words[D.Check(Int64(v5)+5)];
    if v6=0 then begin D.Step(309); goto B309 end else begin D.Step(266); goto B266 end;
  B266:
    v1 := D.ExternalWord(D.Target(5),11);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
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
    v11 := D.Words[D.Check(Int64(v10)+11)];
    v12 := D.Words[D.Check(D.Frame^+4)];
    v13 := D.Words[D.Check(Int64(v12)+11)];
    v14 := LongInt(Int64(v11) - (v13));
    v15 := D.Words[D.Check(D.Frame^+4)];
    v16 := D.Words[D.Check(Int64(v15)+8)];
    v17 := LongInt(Int64(v14) - (v16));
    D.Words[D.Check(D.Frame^+7)] := v17;
    D.ResultWord(14);
    PC := 296;
    D.Invoke(D.Target(1),1);
    Exit;
  B296:
    D.ResultWord(232);
    PC := 301;
    D.Invoke(D.Target(1),1);
    Exit;
  B301:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) - (4));
    D.ResultWord(v2);
    PC := 307;
    D.Invoke(D.Target(1),2);
    Exit;
  B307:
    begin D.Step(346); goto B346 end;
  B309:
    v1 := D.ExternalWord(D.Target(5),11);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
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
    v11 := D.Words[D.Check(Int64(v10)+11)];
    v12 := D.Words[D.Check(D.Frame^+4)];
    v13 := D.Words[D.Check(Int64(v12)+11)];
    v14 := LongInt(Int64(v11) - (v13));
    v15 := D.Words[D.Check(D.Frame^+4)];
    v16 := D.Words[D.Check(Int64(v15)+8)];
    v17 := LongInt(Int64(v14) - (v16));
    D.Words[D.Check(D.Frame^+7)] := v17;
    D.ResultWord(232);
    PC := 340;
    D.Invoke(D.Target(1),1);
    Exit;
  B340:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) - (3));
    D.ResultWord(v2);
    PC := 346;
    D.Invoke(D.Target(1),2);
    Exit;
  B346:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(846); goto B846 end else begin D.Step(353); goto B353 end;
  B353:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v2 <> v4);
    if v5=0 then begin D.Step(846); goto B846 end else begin D.Step(361); goto B361 end;
  B361:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+11)];
    D.ResultWord(v3);
    PC := 365;
    D.Enter(7,D.Frame^);
    Exit;
  B365:
    begin D.Step(846); goto B846 end;
  B368:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := v1 and (1);
    if v2=0 then begin D.Step(380); goto B380 end else begin D.Step(375); goto B375 end;
  B375:
    D.ResultWord(1);
    PC := 379;
    D.Invoke(D.Target(5),4);
    Exit;
  B379:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    begin D.Step(380); goto B380 end;
  B380:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := LongInt(Int64(v3) + (v3));
    D.ResultWord(v4);
    PC := 389;
    D.Invoke(D.Target(5),4);
    Exit;
  B389:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.ExternalWord(D.Target(5),8);
    v3 := Ord(v2 > 65536);
    if v3=0 then begin D.Step(404); goto B404 end else begin D.Step(401); goto B401 end;
  B401:
    D.Trap('TRAP 72');
    Exit;
  B404:
    D.ResultWord(209);
    PC := 409;
    D.Invoke(D.Target(1),1);
    Exit;
  B409:
    D.ResultWord(230);
    PC := 414;
    D.Invoke(D.Target(1),1);
    Exit;
  B414:
    D.ResultWord(255);
    PC := 419;
    D.Invoke(D.Target(1),1);
    Exit;
  B419:
    D.ResultWord(164);
    PC := 424;
    D.Invoke(D.Target(1),1);
    Exit;
  B424:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 428;
    D.Invoke(D.Target(1),2);
    Exit;
  B428:
    D.Words[D.Check(D.Frame^+7)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(846); goto B846 end else begin D.Step(439); goto B439 end;
  B439:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (3));
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Words[D.Check(Int64(v5)+(v3))];
    v7 := D.Words[D.Check(Int64(v6)+11)];
    D.Words[D.Check(D.Frame^+6)] := v7;
    v8 := D.ExternalWord(D.Target(5),6);
    v9 := D.Words[D.Check(D.Frame^+8)];
    v10 := D.ExternalWord(D.Target(5),7);
    if (v9<0) or (v9>v10) then D.Trap('range');
    v11 := D.Words[D.Check(D.Frame^+6)];
    D.Bytes[D.ByteIndex(v8,v9)] := Byte(v11);
    v12 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v12)],1);
    v13 := D.ExternalWord(D.Target(5),6);
    v14 := D.Words[D.Check(D.Frame^+8)];
    v15 := D.ExternalWord(D.Target(5),7);
    if (v14<0) or (v14>v15) then D.Trap('range');
    v16 := D.Words[D.Check(D.Frame^+6)];
    v17 := LongInt(RorDWord(Cardinal(v16),8 and 31));
    D.Bytes[D.ByteIndex(v13,v14)] := Byte(v17);
    v18 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v18)],1);
    v19 := D.Words[D.Check(D.Frame^+7)];
    v20 := LongInt(Int64(v19) + (1));
    D.Words[D.Check(D.Frame^+7)] := v20;
    v21 := D.Words[D.Check(D.Frame^+11)];
    v22 := Ord(v20 > v21);
    if v22=0 then begin D.Step(439); goto B439 end else begin D.Step(484); goto B484 end;
  B484:
    begin D.Step(846); goto B846 end;
  B487:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(496); goto B496 end else begin D.Step(493); goto B493 end;
  B493:
    D.Trap('TRAP 72');
    Exit;
  B496:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(505); goto B505 end else begin D.Step(502); goto B502 end;
  B502:
    D.Trap('TRAP 72');
    Exit;
  B505:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v2 = v4);
    if v5=0 then begin D.Step(527); goto B527 end else begin D.Step(512); goto B512 end;
  B512:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v2 <> v4);
    if v5=0 then begin D.Step(846); goto B846 end else begin D.Step(520); goto B520 end;
  B520:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+11)];
    D.ResultWord(v3);
    PC := 524;
    D.Enter(7,D.Frame^);
    Exit;
  B524:
    begin D.Step(846); goto B846 end;
  B527:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+13)];
    v5 := Ord(v2 = v4);
    if v5=0 then begin D.Step(601); goto B601 end else begin D.Step(534); goto B534 end;
  B534:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+11)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+11)];
    v6 := LongInt(Int64(v3) - (v5));
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+8)];
    v9 := LongInt(Int64(v6) - (v8));
    D.Words[D.Check(D.Frame^+7)] := v9;
    v10 := Ord(v9 <= 129);
    if v10=0 then begin D.Step(574); goto B574 end else begin D.Step(550); goto B550 end;
  B550:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := -(126);
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(574); goto B574 end else begin D.Step(557); goto B557 end;
  B557:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(112) + (v2));
    D.ResultWord(v3);
    PC := 565;
    D.Invoke(D.Target(1),1);
    Exit;
  B565:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) - (2));
    D.ResultWord(v2);
    PC := 571;
    D.Invoke(D.Target(1),1);
    Exit;
  B571:
    begin D.Step(846); goto B846 end;
  B574:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := v2 xor (1);
    v4 := LongInt(Int64(112) + (v3));
    D.ResultWord(v4);
    PC := 584;
    D.Invoke(D.Target(1),1);
    Exit;
  B584:
    D.ResultWord(3);
    PC := 588;
    D.Invoke(D.Target(1),1);
    Exit;
  B588:
    D.ResultWord(233);
    PC := 593;
    D.Invoke(D.Target(1),1);
    Exit;
  B593:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) - (5));
    D.ResultWord(v2);
    PC := 599;
    D.Invoke(D.Target(1),2);
    Exit;
  B599:
    begin D.Step(846); goto B846 end;
  B601:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+13)];
    v5 := Ord(v2 = v4);
    if v5=0 then begin D.Step(674); goto B674 end else begin D.Step(608); goto B608 end;
  B608:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(Int64(v2)+11)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+11)];
    v6 := LongInt(Int64(v3) - (v5));
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+8)];
    v9 := LongInt(Int64(v6) - (v8));
    D.Words[D.Check(D.Frame^+7)] := v9;
    v10 := Ord(v9 <= 129);
    if v10=0 then begin D.Step(649); goto B649 end else begin D.Step(624); goto B624 end;
  B624:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := -(126);
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(649); goto B649 end else begin D.Step(631); goto B631 end;
  B631:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := v2 xor (1);
    v4 := LongInt(Int64(112) + (v3));
    D.ResultWord(v4);
    PC := 641;
    D.Invoke(D.Target(1),1);
    Exit;
  B641:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) - (2));
    D.ResultWord(v2);
    PC := 647;
    D.Invoke(D.Target(1),1);
    Exit;
  B647:
    begin D.Step(846); goto B846 end;
  B649:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(112) + (v2));
    D.ResultWord(v3);
    PC := 657;
    D.Invoke(D.Target(1),1);
    Exit;
  B657:
    D.ResultWord(3);
    PC := 661;
    D.Invoke(D.Target(1),1);
    Exit;
  B661:
    D.ResultWord(233);
    PC := 666;
    D.Invoke(D.Target(1),1);
    Exit;
  B666:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) - (5));
    D.ResultWord(v2);
    PC := 672;
    D.Invoke(D.Target(1),2);
    Exit;
  B672:
    begin D.Step(846); goto B846 end;
  B674:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+11)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+11)];
    v6 := LongInt(Int64(v3) - (v5));
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+8)];
    v9 := LongInt(Int64(v6) - (v8));
    D.Words[D.Check(D.Frame^+7)] := v9;
    v10 := Ord(v9 <= 129);
    if v10=0 then begin D.Step(717); goto B717 end else begin D.Step(690); goto B690 end;
  B690:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := -(126);
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(717); goto B717 end else begin D.Step(697); goto B697 end;
  B697:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(112) + (v2));
    D.ResultWord(v3);
    PC := 705;
    D.Invoke(D.Target(1),1);
    Exit;
  B705:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) - (2));
    D.ResultWord(v2);
    PC := 711;
    D.Invoke(D.Target(1),1);
    Exit;
  B711:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(Int64(v2)+11)];
    D.ResultWord(v3);
    PC := 715;
    D.Enter(7,D.Frame^);
    Exit;
  B715:
    begin D.Step(846); goto B846 end;
  B717:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(Int64(v2)+11)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+11)];
    v6 := LongInt(Int64(v3) - (v5));
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+8)];
    v9 := LongInt(Int64(v6) - (v8));
    D.Words[D.Check(D.Frame^+7)] := v9;
    v10 := Ord(v9 <= 129);
    if v10=0 then begin D.Step(762); goto B762 end else begin D.Step(733); goto B733 end;
  B733:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := -(126);
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(762); goto B762 end else begin D.Step(740); goto B740 end;
  B740:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := v2 xor (1);
    v4 := LongInt(Int64(112) + (v3));
    D.ResultWord(v4);
    PC := 750;
    D.Invoke(D.Target(1),1);
    Exit;
  B750:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) - (2));
    D.ResultWord(v2);
    PC := 756;
    D.Invoke(D.Target(1),1);
    Exit;
  B756:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+11)];
    D.ResultWord(v3);
    PC := 760;
    D.Enter(7,D.Frame^);
    Exit;
  B760:
    begin D.Step(846); goto B846 end;
  B762:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(112) + (v2));
    D.ResultWord(v3);
    PC := 770;
    D.Invoke(D.Target(1),1);
    Exit;
  B770:
    D.ResultWord(3);
    PC := 774;
    D.Invoke(D.Target(1),1);
    Exit;
  B774:
    D.ResultWord(233);
    PC := 779;
    D.Invoke(D.Target(1),1);
    Exit;
  B779:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) - (5));
    D.ResultWord(v2);
    PC := 785;
    D.Invoke(D.Target(1),2);
    Exit;
  B785:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+11)];
    D.ResultWord(v3);
    PC := 789;
    D.Enter(7,D.Frame^);
    Exit;
  B789:
    begin D.Step(846); goto B846 end;
  B791:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(846); goto B846 end else begin D.Step(797); goto B797 end;
  B797:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v2 <> v4);
    if v5=0 then begin D.Step(846); goto B846 end else begin D.Step(804); goto B804 end;
  B804:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+11)];
    D.ResultWord(v3);
    PC := 808;
    D.Enter(7,D.Frame^);
    Exit;
  B808:
    begin D.Step(846); goto B846 end;
  B810:
    D.ResultWord(154);
    PC := 815;
    D.Invoke(D.Target(1),1);
    Exit;
  B815:
    D.ResultWord(0);
    PC := 819;
    D.Invoke(D.Target(1),2);
    Exit;
  B819:
    D.ResultWord(0);
    PC := 823;
    D.Invoke(D.Target(1),2);
    Exit;
  B823:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(846); goto B846 end else begin D.Step(829); goto B829 end;
  B829:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v2 <> v4);
    if v5=0 then begin D.Step(846); goto B846 end else begin D.Step(836); goto B836 end;
  B836:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+11)];
    D.ResultWord(v3);
    PC := 840;
    D.Enter(7,D.Frame^);
    Exit;
  B840:
    begin D.Step(846); goto B846 end;
  B842:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B846:
    v1 := D.ExternalWord(D.Target(1),4);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    v4 := LongInt(Int64(v1) - (v3));
    D.ResultWord(v4);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B853, B867, B868, B886, B894, B906;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      853: goto B853;
      867: goto B867;
      868: goto B868;
      886: goto B886;
      894: goto B894;
      906: goto B906;
    else D.Trap('invalid continuation') end;
  B853:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := SarLongInt(v2,12 and 31);
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := D.Words[D.Global(6)];
    v6 := Ord(v4 = v5);
    if v6=0 then begin D.Step(868); goto B868 end else begin D.Step(867); goto B867 end;
  B867:
    D.ReturnFrame();
    Exit;
  B868:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(6)] := v1;
    v2 := D.Words[D.Global(2)];
    v3 := LongInt(Int64(v2) + (5));
    v4 := LongInt(Int64(v3) + (1));
    v5 := D.Words[D.Global(2)];
    v6 := D.Words[D.Check(Int64(v5)+6)];
    v7 := LongInt(Int64(v6) + (1));
    v8 := LongInt(Int64(v7) + (1));
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v8);
    D.ResultWord(4);
    PC := 886;
    D.Invoke(D.Target(2),10);
    Exit;
  B886:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := Ord(v3 > 1);
    if v4=0 then begin D.Step(906); goto B906 end else begin D.Step(894); goto B894 end;
  B894:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.ExternalWord(D.Target(1),4);
    v3 := D.Words[D.Global(2)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := LongInt(Int64(v2) - (v4));
    v6 := LongInt(RolDWord(Cardinal(v5),16 and 31));
    v7 := LongInt(Int64(v1) + (v6));
    D.Words[D.Check(D.Frame^+5)] := v7;
    begin D.Step(906); goto B906 end;
  B906:
    v1 := D.Words[D.Global(2)];
    v2 := LongInt(Int64(v1) + (5));
    v3 := D.Words[D.Global(2)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Check(v2);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v6)+(v4))] := v7;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B915, B928, B933, B939, B944, B958, B963, B970, B975, B993, B995, B1000, B1007, B1024, B1034, B1044, B1052, B1059, B1064, B1071, B1073;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      915: goto B915;
      928: goto B928;
      933: goto B933;
      939: goto B939;
      944: goto B944;
      958: goto B958;
      963: goto B963;
      970: goto B970;
      975: goto B975;
      993: goto B993;
      995: goto B995;
      1000: goto B1000;
      1007: goto B1007;
      1024: goto B1024;
      1034: goto B1034;
      1044: goto B1044;
      1052: goto B1052;
      1059: goto B1059;
      1064: goto B1064;
      1071: goto B1071;
      1073: goto B1073;
    else D.Trap('invalid continuation') end;
  B915:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v4 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v4)+1)] := 1;
    v5 := D.Words[D.Global(2)];
    D.ResultWord(v5);
    D.SaveValues();
    PC := 928;
    D.Enter(1,D.Frame^);
    Exit;
  B928:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.Global(5);
    D.Words[D.Check(D.Frame^+7)] := v4;
    begin D.Step(933); goto B933 end;
  B933:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(1034); goto B1034 end else begin D.Step(939); goto B939 end;
  B939:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 944;
    D.Invoke(D.Target(2),8);
    Exit;
  B944:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(Int64(v2)+1)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(Int64(v4)+0)] := 2147483520;
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    D.Words[D.Check(Int64(v6)+4)] := 0;
    D.Words[D.Check(D.Frame^+8)] := 0;
    begin D.Step(958); goto B958 end;
  B958:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(975); goto B975 end else begin D.Step(963); goto B963 end;
  B963:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    if v4=0 then begin D.Step(975); goto B975 end else begin D.Step(970); goto B970 end;
  B970:
    v1 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(958); goto B958 end;
  B975:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (2));
    v4 := LongInt(Int64(v3) + (1));
    v5 := -(1);
    D.Words[D.Check(Int64(v4)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := LongInt(Int64(v6) + (1));
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v7);
    D.ResultWord(1);
    PC := 993;
    D.Invoke(D.Target(2),10);
    Exit;
  B993:
    D.Words[D.Check(D.Frame^+8)] := 0;
    begin D.Step(995); goto B995 end;
  B995:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(1024); goto B1024 end else begin D.Step(1000); goto B1000 end;
  B1000:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    if v4=0 then begin D.Step(1024); goto B1024 end else begin D.Step(1007); goto B1007 end;
  B1007:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (2));
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Check(v3);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(D.Frame^+8)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    if (v8<0) or (v8>v9) then D.Trap('range');
    v10 := D.Bytes[D.ByteIndex(v7,v8)];
    D.Bytes[D.ByteIndex(v6,v4)] := Byte(v10);
    v11 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v11)],1);
    begin D.Step(995); goto B995 end;
  B1024:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (2));
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Check(v3);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    D.Bytes[D.ByteIndex(v6,v4)] := Byte(0);
    begin D.Step(1064); goto B1064 end;
  B1034:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v2)+2)];
    D.CompareText(v3,v4,v5,v6);
    v7 := Ord(v5 = v6);
    v8 := Ord(v7=0);
    if v8=0 then begin D.Step(1064); goto B1064 end else begin D.Step(1044); goto B1044 end;
  B1044:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    D.CompareText(v1,v4,v5,v6);
    v7 := Ord(v5 > v6);
    if v7=0 then begin D.Step(1059); goto B1059 end else begin D.Step(1052); goto B1052 end;
  B1052:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (1));
    D.Words[D.Check(D.Frame^+7)] := v3;
    begin D.Step(933); goto B933 end;
  B1059:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(933); goto B933 end;
  B1064:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+2)] := v3;
    v4 := D.Words[D.Global(2)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.ResultWord(v5);
    PC := 1071;
    D.Enter(3,D.Frame^);
    Exit;
  B1071:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 1073;
    D.Enter(5,D.Frame^);
    Exit;
  B1073:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B1074;
  var v1, v2: LongInt;
  begin
    case PC of
      1074: goto B1074;
    else D.Trap('invalid continuation') end;
  B1074:
    D.Words[D.Global(2)] := 2147483520;
    D.Words[D.Global(3)] := 2147483520;
    v1 := -(1);
    D.Words[D.Global(4)] := v1;
    D.Words[D.Global(5)] := 2147483520;
    D.Words[D.Global(2)] := 2147483520;
    v2 := -(1);
    D.Words[D.Global(6)] := v2;
    D.Words[D.Global(5)] := 2147483520;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    32..42: Routine1;
    89..107: Routine2;
    108..110: Routine3;
    118..173: Routine7;
    174..846: Routine4;
    853..906: Routine5;
    915..1073: Routine6;
    1074..1074: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

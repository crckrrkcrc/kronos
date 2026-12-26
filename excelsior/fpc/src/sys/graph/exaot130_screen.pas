unit ExAot130_Screen;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from graph/Screen.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init130(var Image: TCodeModule);
procedure Run130(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init130(var Image: TCodeModule);
  const DataBytes: array[0..79] of Byte = (
    83,99,114,101,101,110,0,0,114,119,0,0,120,2,0,0,115,0,0,0,251,0,0,0,30,1,0,0,67,0,0,0,
    235,0,0,0,243,0,0,0,65,1,0,0,112,1,0,0,219,1,0,0,60,0,0,0,144,0,0,0,146,1,0,0,
    31,2,0,0,92,2,0,0,7,0,0,0,15,0,0,0);

  begin with Image do begin
    Name := 'Screen'; Path := Name+'.pas';
    Pool := 3; Procs := 15; Code := Procs;
    Multi := 1; Extra := 15;
    Globals := 15; SetLength(Imports,6);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 46;
    Imports[1].Target := 58;
    Imports[2].Target := 35;
    Imports[3].Target := 56;
    Imports[4].Target := 36;
    Imports[5].Target := 68;
  end end;

procedure Run130(var PC: Integer; const D: TDirectContext);
  procedure Routine10;
  label B60;
  var v1: LongInt;
  begin
    case PC of
      60: goto B60;
    else D.Trap('invalid continuation') end;
  B60:
    D.Words[D.Global(2)] := 0;
    v1 := D.ExternalWord(D.Target(2),9);
    D.Words[D.Global(3)] := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B67, B102, B106, B107, B113, B114;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      67: goto B67;
      102: goto B102;
      106: goto B106;
      107: goto B107;
      113: goto B113;
      114: goto B114;
    else D.Trap('invalid continuation') end;
  B67:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := 1+1;
    v6 := D.Reserve(v5);
    D.Words[D.Check(D.Frame^+6)] := v6;
    D.CopyWords(v6,v4,v5);
    v7 := D.Reserve(14);
    D.Words[D.Check(D.Frame^+7)] := v7;
    D.Words[D.Check(Int64(v7)+0)] := 1287;
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    D.Words[D.Check(Int64(v8)+4)] := v10;
    v11 := D.Words[D.Check(D.Frame^+7)];
    v12 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v11)+5)] := v12;
    v13 := D.Words[D.Check(D.Frame^+7)];
    v14 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v13)+6)] := v14;
    D.Words[D.Global(2)] := 1;
    v15 := D.Words[D.Global(6)];
    D.Store(v15);
    v16 := D.Words[D.Global(5)];
    v17 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v16);
    D.ResultWord(v17);
    D.ResultWord(13);
    PC := 102;
    D.IndirectCall();
    Exit;
  B102:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(107); goto B107 end else begin D.Step(106); goto B106 end;
  B106:
    D.ReturnFrame();
    Exit;
  B107:
    v1 := D.ExternalWord(D.Target(2),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(114); goto B114 end else begin D.Step(113); goto B113 end;
  B113:
    PC := 114;
    D.Enter(10,D.Frame^);
    Exit;
  B114:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B115, B131, B135, B136, B142, B143;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      115: goto B115;
      131: goto B131;
      135: goto B135;
      136: goto B136;
      142: goto B142;
      143: goto B143;
    else D.Trap('invalid continuation') end;
  B115:
    D.Reserve(1);
    v1 := D.Reserve(14);
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.Words[D.Global(2)] := 1;
    v2 := D.Words[D.Global(6)];
    D.Store(v2);
    v3 := D.Words[D.Global(5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(13);
    PC := 131;
    D.IndirectCall();
    Exit;
  B131:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(136); goto B136 end else begin D.Step(135); goto B135 end;
  B135:
    D.ReturnFrame();
    Exit;
  B136:
    v1 := D.ExternalWord(D.Target(2),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(143); goto B143 end else begin D.Step(142); goto B142 end;
  B142:
    PC := 143;
    D.Enter(10,D.Frame^);
    Exit;
  B143:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B144, B155, B158, B160, B161, B169, B174, B182, B185, B187, B193, B222, B226, B227, B233, B234;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      144: goto B144;
      155: goto B155;
      158: goto B158;
      160: goto B160;
      161: goto B161;
      169: goto B169;
      174: goto B174;
      182: goto B182;
      185: goto B185;
      187: goto B187;
      193: goto B193;
      222: goto B222;
      226: goto B226;
      227: goto B227;
      233: goto B233;
      234: goto B234;
    else D.Trap('invalid continuation') end;
  B144:
    D.SaveValues();
    v1 := D.Reserve(14);
    D.Words[D.Check(D.Frame^+9)] := v1;
    D.Words[D.Global(2)] := 1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v2 <= 0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(158); goto B158 end end else begin D.Step(155); goto B155 end;
  B155:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 0);
    D.ResultWord(v2);
    begin D.Step(158); goto B158 end;
  B158:
    v1 := D.Argument();
    if v1=0 then begin D.Step(161); goto B161 end else begin D.Step(160); goto B160 end;
  B160:
    D.ReturnFrame();
    Exit;
  B161:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Global(4)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := Ord(v3 > v5);
    if v6<>0 then begin D.ResultWord(1); begin D.Step(185); goto B185 end end else begin D.Step(169); goto B169 end;
  B169:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 < 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(185); goto B185 end end else begin D.Step(174); goto B174 end;
  B174:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Global(4)];
    v5 := D.Words[D.Check(Int64(v4)+3)];
    v6 := Ord(v3 > v5);
    if v6<>0 then begin D.ResultWord(1); begin D.Step(185); goto B185 end end else begin D.Step(182); goto B182 end;
  B182:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 < 0);
    D.ResultWord(v2);
    begin D.Step(185); goto B185 end;
  B185:
    v1 := D.Argument();
    if v1=0 then begin D.Step(193); goto B193 end else begin D.Step(187); goto B187 end;
  B187:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 132;
    D.ReturnFrame();
    Exit;
  B193:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := LongInt(Cardinal(v2) shl (8 and 31));
    v4 := LongInt(Int64(7) + (v3));
    D.Words[D.Check(Int64(v1)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := LongInt(Cardinal(v7) shl (16 and 31));
    v9 := LongInt(Int64(v6) + (v8));
    D.Words[D.Check(Int64(v5)+5)] := v9;
    v10 := D.Words[D.Check(D.Frame^+9)];
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Words[D.Check(D.Frame^+4)];
    v13 := LongInt(Cardinal(v12) shl (16 and 31));
    v14 := LongInt(Int64(v11) + (v13));
    D.Words[D.Check(Int64(v10)+6)] := v14;
    v15 := D.Words[D.Global(6)];
    D.Store(v15);
    v16 := D.Words[D.Global(5)];
    v17 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v16);
    D.ResultWord(v17);
    D.ResultWord(13);
    PC := 222;
    D.IndirectCall();
    Exit;
  B222:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(227); goto B227 end else begin D.Step(226); goto B226 end;
  B226:
    D.ReturnFrame();
    Exit;
  B227:
    v1 := D.ExternalWord(D.Target(2),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(234); goto B234 end else begin D.Step(233); goto B233 end;
  B233:
    PC := 234;
    D.Enter(10,D.Frame^);
    Exit;
  B234:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B235, B242;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      235: goto B235;
      242: goto B242;
    else D.Trap('invalid continuation') end;
  B235:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(7);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 242;
    D.Enter(11,D.Frame^);
    Exit;
  B242:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B243, B250;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      243: goto B243;
      250: goto B250;
    else D.Trap('invalid continuation') end;
  B243:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(8);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 250;
    D.Enter(11,D.Frame^);
    Exit;
  B250:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B251, B273, B277, B278, B284, B285;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      251: goto B251;
      273: goto B273;
      277: goto B277;
      278: goto B278;
      284: goto B284;
      285: goto B285;
    else D.Trap('invalid continuation') end;
  B251:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(14);
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(Int64(v2)+0)] := 775;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+6)] := v4;
    D.Words[D.Global(2)] := 1;
    v5 := D.Words[D.Global(6)];
    D.Store(v5);
    v6 := D.Words[D.Global(5)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(13);
    PC := 273;
    D.IndirectCall();
    Exit;
  B273:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(278); goto B278 end else begin D.Step(277); goto B277 end;
  B277:
    D.ReturnFrame();
    Exit;
  B278:
    v1 := D.ExternalWord(D.Target(2),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(285); goto B285 end else begin D.Step(284); goto B284 end;
  B284:
    PC := 285;
    D.Enter(10,D.Frame^);
    Exit;
  B285:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B286, B308, B312, B313, B319, B320;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      286: goto B286;
      308: goto B308;
      312: goto B312;
      313: goto B313;
      319: goto B319;
      320: goto B320;
    else D.Trap('invalid continuation') end;
  B286:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(14);
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(Int64(v2)+0)] := 1031;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+6)] := v4;
    D.Words[D.Global(2)] := 1;
    v5 := D.Words[D.Global(6)];
    D.Store(v5);
    v6 := D.Words[D.Global(5)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(13);
    PC := 308;
    D.IndirectCall();
    Exit;
  B308:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(313); goto B313 end else begin D.Step(312); goto B312 end;
  B312:
    D.ReturnFrame();
    Exit;
  B313:
    v1 := D.ExternalWord(D.Target(2),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(320); goto B320 end else begin D.Step(319); goto B319 end;
  B319:
    PC := 320;
    D.Enter(10,D.Frame^);
    Exit;
  B320:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B321, B355, B359, B360, B366, B367;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      321: goto B321;
      355: goto B355;
      359: goto B359;
      360: goto B360;
      366: goto B366;
      367: goto B367;
    else D.Trap('invalid continuation') end;
  B321:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(14);
    D.Words[D.Check(D.Frame^+7)] := v4;
    D.Words[D.Global(2)] := 1;
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := LongInt(Cardinal(v6) shl (16 and 31));
    v8 := LongInt(Int64(v7) + (7));
    v9 := LongInt(Int64(v8) + (1));
    D.Words[D.Check(Int64(v5)+0)] := v9;
    v10 := D.Words[D.Check(D.Frame^+7)];
    v11 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v10)+4)] := v11;
    v12 := D.Words[D.Check(D.Frame^+7)];
    v13 := D.Words[D.Check(D.Frame^+4)];
    v14 := LongInt(Int64(v13) + (1));
    D.Words[D.Check(Int64(v12)+6)] := v14;
    v15 := D.Words[D.Global(6)];
    D.Store(v15);
    v16 := D.Words[D.Global(5)];
    v17 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v16);
    D.ResultWord(v17);
    D.ResultWord(13);
    PC := 355;
    D.IndirectCall();
    Exit;
  B355:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(360); goto B360 end else begin D.Step(359); goto B359 end;
  B359:
    D.ReturnFrame();
    Exit;
  B360:
    v1 := D.ExternalWord(D.Target(2),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(367); goto B367 end else begin D.Step(366); goto B366 end;
  B366:
    PC := 367;
    D.Enter(10,D.Frame^);
    Exit;
  B367:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B368, B379, B380, B384, B385, B391, B397;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      368: goto B368;
      379: goto B379;
      380: goto B380;
      384: goto B384;
      385: goto B385;
      391: goto B391;
      397: goto B397;
    else D.Trap('invalid continuation') end;
  B368:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Global(2)] := 1;
    v3 := D.Words[D.Global(4)];
    v4 := D.Words[D.Global(7)];
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(380); goto B380 end else begin D.Step(379); goto B379 end;
  B379:
    PC := 380;
    D.Enter(1,D.Frame^);
    Exit;
  B380:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(385); goto B385 end else begin D.Step(384); goto B384 end;
  B384:
    D.ReturnFrame();
    Exit;
  B385:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.Step(397); goto B397 end else begin D.Step(391); goto B391 end;
  B391:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 142;
    D.ReturnFrame();
    Exit;
  B397:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(4)];
    v3 := D.Words[D.Check(Int64(v2)+14)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B402, B421, B427, B428, B433, B434, B445, B451, B452, B453, B466, B472, B473, B474;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      402: goto B402;
      421: goto B421;
      427: goto B427;
      428: goto B428;
      433: goto B433;
      434: goto B434;
      445: goto B445;
      451: goto B451;
      452: goto B452;
      453: goto B453;
      466: goto B466;
      472: goto B472;
      473: goto B473;
      474: goto B474;
    else D.Trap('invalid continuation') end;
  B402:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(14);
    D.Words[D.Check(D.Frame^+7)] := v4;
    D.Words[D.Global(2)] := 1;
    v5 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v5)+0)] := 1;
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(13);
    PC := 421;
    D.Invoke(D.Target(2),69);
    Exit;
  B421:
    v1 := D.ExternalWord(D.Target(2),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(434); goto B434 end else begin D.Step(427); goto B427 end;
  B427:
    PC := 428;
    D.Enter(10,D.Frame^);
    Exit;
  B428:
    v1 := D.Global(5);
    D.ResultWord(v1);
    PC := 433;
    D.Invoke(D.Target(2),3);
    Exit;
  B433:
    D.ReturnFrame();
    Exit;
  B434:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := 519;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(13);
    PC := 445;
    D.Invoke(D.Target(2),69);
    Exit;
  B445:
    v1 := D.ExternalWord(D.Target(2),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(453); goto B453 end else begin D.Step(451); goto B451 end;
  B451:
    PC := 452;
    D.Enter(10,D.Frame^);
    Exit;
  B452:
    D.ReturnFrame();
    Exit;
  B453:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Global(4)] := v2;
    v3 := D.Token(2,69);
    D.Words[D.Global(6)] := v3;
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 466;
    D.IndirectCall();
    Exit;
  B466:
    v1 := D.ExternalWord(D.Target(2),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(474); goto B474 end else begin D.Step(472); goto B472 end;
  B472:
    PC := 473;
    D.Enter(10,D.Frame^);
    Exit;
  B473:
    D.ReturnFrame();
    Exit;
  B474:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B475, B499, B505, B506, B507, B512, B514, B519, B520, B529, B534;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      475: goto B475;
      499: goto B499;
      505: goto B505;
      506: goto B506;
      507: goto B507;
      512: goto B512;
      514: goto B514;
      519: goto B519;
      520: goto B520;
      529: goto B529;
      534: goto B534;
    else D.Trap('invalid continuation') end;
  B475:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v3 := D.Reserve(14);
    D.Words[D.Check(D.Frame^+8)] := v3;
    D.Words[D.Global(2)] := 1;
    v4 := D.Check(D.Frame^+7);
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Pool()+2;
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(2);
    PC := 499;
    D.Invoke(D.Target(2),1);
    Exit;
  B499:
    v1 := D.ExternalWord(D.Target(2),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(507); goto B507 end else begin D.Step(505); goto B505 end;
  B505:
    PC := 506;
    D.Enter(10,D.Frame^);
    Exit;
  B506:
    D.ReturnFrame();
    Exit;
  B507:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 512;
    D.Invoke(D.Target(2),9);
    Exit;
  B512:
    v1 := D.Argument();
    if v1=0 then begin D.Step(520); goto B520 end else begin D.Step(514); goto B514 end;
  B514:
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    PC := 519;
    D.Invoke(D.Target(2),3);
    Exit;
  B519:
    D.ReturnFrame();
    Exit;
  B520:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+0)] := 2;
    v2 := D.Words[D.Global(5)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(13);
    PC := 529;
    D.Invoke(D.Target(2),69);
    Exit;
  B529:
    v1 := D.Global(5);
    D.ResultWord(v1);
    PC := 534;
    D.Invoke(D.Target(2),3);
    Exit;
  B534:
    v1 := D.Words[D.Global(7)];
    D.Words[D.Global(4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Global(5)] := v2;
    v3 := D.Token(0,12);
    D.Words[D.Global(6)] := v3;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B543, B564, B570, B577, B580, B584, B585, B591, B595, B596, B602, B603;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      543: goto B543;
      564: goto B564;
      570: goto B570;
      577: goto B577;
      580: goto B580;
      584: goto B584;
      585: goto B585;
      591: goto B591;
      595: goto B595;
      596: goto B596;
      602: goto B602;
      603: goto B603;
    else D.Trap('invalid continuation') end;
  B543:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v4 := -(1);
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := D.ExternalWord(D.Target(6),1);
    v6 := LongInt(Int64(v5) + (15));
    v7 := D.Check(D.Frame^+7);
    D.ResultWord(v6);
    D.ResultWord(3);
    D.ResultWord(v7);
    PC := 564;
    D.Invoke(D.Target(6),1);
    Exit;
  B564:
    v1 := D.ExternalWord(D.Target(6),3);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(577); goto B577 end else begin D.Step(570); goto B570 end;
  B570:
    v1 := D.ExternalWord(D.Target(6),4);
    D.Words[D.Global(3)] := v1;
    D.Words[D.Global(2)] := 0;
    D.ReturnFrame();
    Exit;
  B577:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 580;
    D.Enter(9,D.Frame^);
    Exit;
  B580:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(585); goto B585 end else begin D.Step(584); goto B584 end;
  B584:
    D.ReturnFrame();
    Exit;
  B585:
    v1 := D.Words[D.Global(6)];
    D.Store(v1);
    v2 := D.Words[D.Global(5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 591;
    D.IndirectCall();
    Exit;
  B591:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(596); goto B596 end else begin D.Step(595); goto B595 end;
  B595:
    D.ReturnFrame();
    Exit;
  B596:
    v1 := D.ExternalWord(D.Target(2),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(603); goto B603 end else begin D.Step(602); goto B602 end;
  B602:
    PC := 603;
    D.Enter(10,D.Frame^);
    Exit;
  B603:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B604, B616, B617, B626, B631;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      604: goto B604;
      616: goto B616;
      617: goto B617;
      626: goto B626;
      631: goto B631;
    else D.Trap('invalid continuation') end;
  B604:
    D.Reserve(1);
    v1 := D.Reserve(14);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(5)];
    v3 := D.ExternalWord(D.Target(2),2);
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(617); goto B617 end else begin D.Step(616); goto B616 end;
  B616:
    D.ReturnFrame();
    Exit;
  B617:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 2;
    v2 := D.Words[D.Global(5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(13);
    PC := 626;
    D.Invoke(D.Target(2),69);
    Exit;
  B626:
    v1 := D.Global(5);
    D.ResultWord(v1);
    PC := 631;
    D.Invoke(D.Target(2),3);
    Exit;
  B631:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B632, B643, B673;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      632: goto B632;
      643: goto B643;
      673: goto B673;
    else D.Trap('invalid continuation') end;
  B632:
    D.Words[D.Global(4)] := 2147483520;
    D.Words[D.Global(5)] := 2147483520;
    v1 := D.Words[D.Global(7)];
    D.Words[D.Global(4)] := v1;
    v2 := D.Words[D.Global(7)];
    D.ResultWord(v2);
    D.ResultWord(14);
    PC := 643;
    D.Invoke(D.Target(4),5);
    Exit;
  B643:
    v1 := D.Words[D.Global(7)];
    D.Words[D.Check(Int64(v1)+14)] := 2147483520;
    v2 := D.Words[D.Global(7)];
    v3 := LongInt(Int64(v2) + (12));
    v4 := LongInt(Int64(v3) + (1));
    v5 := -(1);
    D.Words[D.Check(Int64(v4)+0)] := v5;
    D.Words[D.Check(Int64(v3)+0)] := 2147483520;
    v6 := D.ExternalWord(D.Target(2),2);
    D.Words[D.Global(5)] := v6;
    v7 := D.Token(0,13);
    D.Words[D.Global(6)] := v7;
    v8 := D.Token(0,14);
    D.ResultWord(v8);
    PC := 673;
    D.Invoke(D.Target(6),6);
    Exit;
  B673:
    D.Words[D.Global(3)] := 0;
    D.Words[D.Global(2)] := 1;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    60..60: Routine10;
    67..114: Routine4;
    115..143: Routine1;
    144..234: Routine11;
    235..242: Routine5;
    243..250: Routine6;
    251..285: Routine2;
    286..320: Routine3;
    321..367: Routine7;
    368..397: Routine8;
    402..474: Routine12;
    475..534: Routine9;
    543..603: Routine13;
    604..631: Routine14;
    632..673: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

unit ExAot2_Exceptions;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from lib/Exceptions.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init2(var Image: TCodeModule);
procedure Run2(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init2(var Image: TCodeModule);
  const DataBytes: array[0..71] of Byte = (
    69,120,99,101,112,116,105,111,110,115,0,0,49,3,0,0,142,1,0,0,156,1,0,0,172,1,0,0,149,1,0,0,
    164,1,0,0,161,0,0,0,44,0,0,0,174,0,0,0,25,2,0,0,123,2,0,0,6,0,0,0,64,0,0,0,
    5,0,0,0,64,0,0,0);

  begin with Image do begin
    Name := 'Exceptions'; Path := Name+'.pas';
    Pool := 3; Procs := 11; Code := Procs;
    Multi := 2; Extra := 128;
    Globals := 11; SetLength(Imports,3);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 46;
    Imports[1].Target := 0;
    Imports[2].Target := 55;
  end end;

procedure Run2(var PC: Integer; const D: TDirectContext);
  procedure Routine7;
  label B44, B59, B77, B83, B88, B90, B97, B104, B110, B117, B133, B159, B160;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      44: goto B44;
      59: goto B59;
      77: goto B77;
      83: goto B83;
      88: goto B88;
      90: goto B90;
      97: goto B97;
      104: goto B104;
      110: goto B110;
      117: goto B117;
      133: goto B133;
      159: goto B159;
      160: goto B160;
    else D.Trap('invalid continuation') end;
  B44:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    PC := 59;
    D.Invoke(D.Target(2),1);
    Exit;
  B59:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(Int64(v1)+17)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Check(D.Frame^+0);
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := Ord(v5 <> 1380864804);
    if v6<>0 then begin D.ResultWord(1); begin D.Step(88); goto B88 end end else begin D.Step(77); goto B77 end;
  B77:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(88); goto B88 end end else begin D.Step(83); goto B83 end;
  B83:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := Ord(v3 <> v4);
    D.ResultWord(v5);
    begin D.Step(88); goto B88 end;
  B88:
    v1 := D.Argument();
    if v1=0 then begin D.Step(97); goto B97 end else begin D.Step(90); goto B90 end;
  B90:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+16)] := 2147483520;
    D.Trap('TRAP 72');
    Exit;
  B97:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(Int64(v4)+11)];
    D.Words[D.Check(Int64(v3)+1)] := v5;
    begin D.Step(104); goto B104 end;
  B104:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(133); goto B133 end else begin D.Step(110); goto B110 end;
  B110:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(133); goto B133 end else begin D.Step(117); goto B117 end;
  B117:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.Words[D.Check(Int64(v1)+11)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v4)+2)] := v5;
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    D.Words[D.Check(D.Frame^+9)] := v7;
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := D.Words[D.Check(D.Frame^+9)];
    v10 := D.Words[D.Check(Int64(v9)+11)];
    D.Words[D.Check(Int64(v8)+1)] := v10;
    begin D.Step(104); goto B104 end;
  B133:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := LongInt(RorDWord(Cardinal(1),1 and 31));
    v8 := v6 or (v7);
    D.Words[D.Check(Int64(v4)+2)] := v8;
    v9 := D.Words[D.Check(D.Frame^+8)];
    v10 := D.Words[D.Check(D.Frame^+9)];
    v11 := D.Words[D.Check(Int64(v10)+6)];
    D.Words[D.Check(Int64(v9)+3)] := v11;
    v12 := D.Words[D.Check(D.Frame^+9)];
    v13 := D.Words[D.Check(D.Frame^+7)];
    v14 := D.Words[D.Check(Int64(v13)+2)];
    D.Words[D.Check(Int64(v12)+11)] := v14;
    v15 := D.Words[D.Check(D.Frame^+7)];
    v16 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v15)+2)] := v16;
    v17 := D.Words[D.Check(D.Frame^+5)];
    if v17=0 then begin D.Step(160); goto B160 end else begin D.Step(159); goto B159 end;
  B159:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    begin D.Step(160); goto B160 end;
  B160:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B161, B166, B169, B170, B173;
  var v1, v2: LongInt;
  begin
    case PC of
      161: goto B161;
      166: goto B166;
      169: goto B169;
      170: goto B170;
      173: goto B173;
    else D.Trap('invalid continuation') end;
  B161:
    D.SaveValues();
    v1 := D.Take();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(170); goto B170 end else begin D.Step(166); goto B166 end;
  B166:
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 169;
    D.Enter(7,D.Frame^);
    Exit;
  B169:
    D.ReturnFrame();
    Exit;
  B170:
    v1 := D.Take();
    D.ResultWord(1);
    D.ResultWord(v1);
    PC := 173;
    D.Enter(7,D.Frame^);
    Exit;
  B173:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B174, B192, B202, B208, B213, B216, B239, B249, B252, B258, B267, B273, B278, B281, B296, B301, B308, B345, B351, B355;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23: LongInt;
  begin
    case PC of
      174: goto B174;
      192: goto B192;
      202: goto B202;
      208: goto B208;
      213: goto B213;
      216: goto B216;
      239: goto B239;
      249: goto B249;
      252: goto B252;
      258: goto B258;
      267: goto B267;
      273: goto B273;
      278: goto B278;
      281: goto B281;
      296: goto B296;
      301: goto B301;
      308: goto B308;
      345: goto B345;
      351: goto B351;
      355: goto B355;
    else D.Trap('invalid continuation') end;
  B174:
    D.Reserve(9);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    D.Words[D.Check(D.Frame^+11)] := 2147483520;
    PC := 192;
    D.Invoke(D.Target(2),1);
    Exit;
  B192:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(Int64(v1)+17)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(239); goto B239 end else begin D.Step(202); goto B202 end;
  B202:
    v1 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 208;
    D.Invoke(D.Target(3),10);
    Exit;
  B208:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(216); goto B216 end else begin D.Step(213); goto B213 end;
  B213:
    D.Trap('TRAP 78');
    Exit;
  B216:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+0)] := 1380864804;
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v2)+1)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v3)+2)] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v4)+17)] := v5;
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v6)+16)] := v7;
    begin D.Step(252); goto B252 end;
  B239:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 1380864804);
    if v3=0 then begin D.Step(252); goto B252 end else begin D.Step(249); goto B249 end;
  B249:
    D.Trap('TRAP 72');
    Exit;
  B252:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(267); goto B267 end else begin D.Step(258); goto B258 end;
  B258:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(Int64(v4)+11)];
    D.Words[D.Check(Int64(v3)+2)] := v5;
    begin D.Step(281); goto B281 end;
  B267:
    v1 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    D.ResultWord(12);
    PC := 273;
    D.Invoke(D.Target(3),10);
    Exit;
  B273:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(281); goto B281 end else begin D.Step(278); goto B278 end;
  B278:
    D.Trap('TRAP 78');
    Exit;
  B281:
    v1 := D.Check(D.Frame^+0);
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+8)] := v4;
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v5)+9)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    if v7=0 then begin D.Step(301); goto B301 end else begin D.Step(296); goto B296 end;
  B296:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+7)] := v2;
    begin D.Step(308); goto B308 end;
  B301:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v1)+7)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(Int64(v2)+10)] := v4;
    begin D.Step(308); goto B308 end;
  B308:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    D.Words[D.Check(Int64(v4)+1)] := v6;
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v7)+2)] := v8;
    v9 := D.Words[D.Check(D.Frame^+9)];
    v10 := D.Words[D.Check(D.Frame^+10)];
    v11 := D.Words[D.Check(Int64(v10)+2)];
    v12 := v11 and (65535);
    D.Words[D.Check(Int64(v9)+3)] := v12;
    v13 := D.Words[D.Check(D.Frame^+10)];
    v14 := D.Words[D.Check(Int64(v13)+1)];
    D.Words[D.Check(D.Frame^+10)] := v14;
    v15 := D.Words[D.Check(D.Frame^+9)];
    v16 := D.Words[D.Check(D.Frame^+10)];
    v17 := D.Words[D.Check(Int64(v16)+3)];
    D.Words[D.Check(Int64(v15)+6)] := v17;
    v18 := D.Words[D.Check(D.Frame^+9)];
    v19 := D.Words[D.Check(D.Frame^+10)];
    v20 := D.Words[D.Check(Int64(v19)+2)];
    D.Words[D.Check(Int64(v18)+5)] := v20;
    v21 := D.Words[D.Check(D.Frame^+10)];
    v22 := D.Words[D.Check(Int64(v21)+2)];
    v23 := Ord((Cardinal(31)<32) and Odd(Cardinal(v22) shr (31 and 31)));
    if v23=0 then begin D.Step(351); goto B351 end else begin D.Step(345); goto B345 end;
  B345:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+4)] := v3;
    begin D.Step(355); goto B355 end;
  B351:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(Int64(v1)+4)] := v2;
    begin D.Step(355); goto B355 end;
  B355:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(Int64(v1)+11)] := v3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v4)+1)] := v5;
    v6 := D.Token(0,6);
    v7 := LongInt(RorDWord(Cardinal(255),8 and 31));
    v8 := v6 and not (v7);
    v9 := D.Words[D.Check(Int64(v8)+0)];
    D.Words[D.Check(D.Frame^+11)] := v9;
    v10 := D.Token(0,6);
    v11 := LongInt(RolDWord(Cardinal(v10),8 and 31));
    v12 := v11 and (255);
    D.Words[D.Check(D.Frame^+12)] := v12;
    v13 := D.Words[D.Check(D.Frame^+10)];
    v14 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v13)+0)] := v14;
    v15 := D.Words[D.Check(D.Frame^+10)];
    v16 := D.Words[D.Check(D.Frame^+11)];
    v17 := D.Words[D.Check(Int64(v16)+0)];
    v18 := D.Words[D.Check(D.Frame^+12)];
    if (v18<0) or (v18>255) then D.Trap('range');
    v19 := D.Words[D.Check(Int64(v17)+(v18))];
    v20 := LongInt(RorDWord(Cardinal(1),1 and 31));
    v21 := v19 or (v20);
    D.Words[D.Check(Int64(v15)+2)] := v21;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B398, B403;
  var v1, v2: LongInt;
  begin
    case PC of
      398: goto B398;
      403: goto B403;
    else D.Trap('invalid continuation') end;
  B398:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(1);
    D.ResultWord(1);
    PC := 403;
    D.Enter(8,D.Frame^);
    Exit;
  B403:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B405, B410;
  var v1, v2: LongInt;
  begin
    case PC of
      405: goto B405;
      410: goto B410;
    else D.Trap('invalid continuation') end;
  B405:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 410;
    D.Enter(8,D.Frame^);
    Exit;
  B410:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B412, B418;
  var v1, v2: LongInt;
  begin
    case PC of
      412: goto B412;
      418: goto B418;
    else D.Trap('invalid continuation') end;
  B412:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Check(D.Frame^+4);
    D.ResultWord(v2);
    D.ResultWord(1);
    D.ResultWord(0);
    PC := 418;
    D.Enter(8,D.Frame^);
    Exit;
  B418:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B420, B426;
  var v1, v2: LongInt;
  begin
    case PC of
      420: goto B420;
      426: goto B426;
    else D.Trap('invalid continuation') end;
  B420:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Check(D.Frame^+4);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 426;
    D.Enter(8,D.Frame^);
    Exit;
  B426:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B428, B442, B452, B460, B462, B469, B472, B477, B480, B481, B485, B489, B493, B496, B523, B527, B531, B536;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      428: goto B428;
      442: goto B442;
      452: goto B452;
      460: goto B460;
      462: goto B462;
      469: goto B469;
      472: goto B472;
      477: goto B477;
      480: goto B480;
      481: goto B481;
      485: goto B485;
      489: goto B489;
      493: goto B493;
      496: goto B496;
      523: goto B523;
      527: goto B527;
      531: goto B531;
      536: goto B536;
    else D.Trap('invalid continuation') end;
  B428:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    PC := 442;
    D.Invoke(D.Target(2),1);
    Exit;
  B442:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(Int64(v1)+17)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(460); goto B460 end end else begin D.Step(452); goto B452 end;
  B452:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 1380864804);
    D.ResultWord(v3);
    begin D.Step(460); goto B460 end;
  B460:
    v1 := D.Argument();
    if v1=0 then begin D.Step(469); goto B469 end else begin D.Step(462); goto B462 end;
  B462:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+16)] := 2147483520;
    D.Trap('TRAP 84');
    Exit;
  B469:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(472); goto B472 end;
  B472:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(481); goto B481 end else begin D.Step(477); goto B477 end;
  B477:
    D.Trap('TRAP 84');
    Exit;
  B480:
    D.ReturnFrame();
    Exit;
  B481:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    if v2=0 then begin D.Step(496); goto B496 end else begin D.Step(485); goto B485 end;
  B485:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    if v2<>0 then begin D.ResultWord(1); begin D.Step(493); goto B493 end end else begin D.Step(489); goto B489 end;
  B489:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v2 = v3);
    D.ResultWord(v4);
    begin D.Step(493); goto B493 end;
  B493:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(523); goto B523 end else begin D.Step(496); goto B496 end;
  B496:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(Int64(v6)+5)];
    D.Words[D.Check(Int64(v5)+2)] := v7;
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := D.Words[D.Check(Int64(v9)+11)];
    D.Words[D.Check(Int64(v8)+1)] := v10;
    v11 := D.Words[D.Check(D.Frame^+7)];
    v12 := D.Words[D.Check(D.Frame^+6)];
    v13 := D.Words[D.Check(Int64(v12)+2)];
    D.Words[D.Check(Int64(v11)+11)] := v13;
    v14 := D.Words[D.Check(D.Frame^+6)];
    v15 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v14)+2)] := v15;
    v16 := D.Words[D.Check(D.Frame^+6)];
    v17 := D.Words[D.Check(Int64(v16)+1)];
    D.Words[D.Check(D.Frame^+7)] := v17;
    begin D.Step(472); goto B472 end;
  B523:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    if v2=0 then begin D.Step(531); goto B531 end else begin D.Step(527); goto B527 end;
  B527:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    begin D.Step(531); goto B531 end;
  B531:
    v1 := D.Global(4);
    v2 := D.Global(2);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 536;
    D.TransferProcess();
    Exit;
  B536:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B537, B547, B602, B608, B610, B621, B633;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30: LongInt;
  begin
    case PC of
      537: goto B537;
      547: goto B547;
      602: goto B602;
      608: goto B608;
      610: goto B610;
      621: goto B621;
      633: goto B633;
    else D.Trap('invalid continuation') end;
  B537:
    D.Reserve(5);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    begin D.Step(547); goto B547 end;
  B547:
    D.Words[D.Check(D.Frame^+7)] := 1;
    v1 := D.Words[D.Check(Int64(1)+0)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Check(Int64(v2)+17)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.Words[D.Check(D.Frame^+4)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+11)];
    D.Words[D.Check(Int64(v5)+1)] := v7;
    v8 := D.Words[D.Check(D.Frame^+8)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    D.Words[D.Check(Int64(v8)+0)] := v10;
    v11 := D.Words[D.Check(D.Frame^+8)];
    v12 := D.Words[D.Check(D.Frame^+4)];
    v13 := D.Words[D.Check(Int64(v12)+1)];
    D.Words[D.Check(Int64(v11)+1)] := v13;
    v14 := D.Words[D.Check(D.Frame^+8)];
    v15 := D.Words[D.Check(D.Frame^+4)];
    v16 := D.Words[D.Check(Int64(v15)+3)];
    D.Words[D.Check(Int64(v14)+2)] := v16;
    v17 := D.Words[D.Check(D.Frame^+8)];
    v18 := D.Words[D.Check(D.Frame^+4)];
    v19 := D.Words[D.Check(Int64(v18)+2)];
    D.Words[D.Check(Int64(v17)+4)] := v19;
    v20 := D.Words[D.Check(D.Frame^+8)];
    v21 := D.Words[D.Check(Int64(v20)+4)];
    D.Words[D.Check(Int64(v21)+0)] := 1;
    v22 := D.Words[D.Check(D.Frame^+8)];
    v23 := LongInt(Int64(v22) + (4));
    Inc(D.Words[D.Check(v23)],1);
    v24 := D.Words[D.Check(D.Frame^+8)];
    v25 := D.Words[D.Check(Int64(v24)+4)];
    D.Words[D.Check(Int64(v25)+0)] := 1;
    v26 := D.Words[D.Check(D.Frame^+8)];
    v27 := LongInt(Int64(v26) + (4));
    Inc(D.Words[D.Check(v27)],1);
    v28 := D.Words[D.Check(D.Frame^+5)];
    v29 := D.Words[D.Check(Int64(v28)+1)];
    v30 := Ord(v29 = 2147483520);
    if v30<>0 then begin D.ResultWord(1); begin D.Step(608); goto B608 end end else begin D.Step(602); goto B602 end;
  B602:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := Ord(v3 <> v5);
    D.ResultWord(v6);
    begin D.Step(608); goto B608 end;
  B608:
    v1 := D.Argument();
    if v1=0 then begin D.Step(621); goto B621 end else begin D.Step(610); goto B610 end;
  B610:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+5)];
    D.Words[D.Check(Int64(v5)+2)] := v7;
    begin D.Step(621); goto B621 end;
  B621:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.Words[D.Check(Int64(v1)+11)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+2)] := v5;
    v6 := D.Global(4);
    v7 := D.Check(D.Frame^+8);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 633;
    D.TransferProcess();
    Exit;
  B633:
    begin D.Step(547); goto B547 end;
  end;
  procedure Routine10;
  label B635, B647, B666, B676, B679, B685, B690, B694, B699, B701, B721, B726, B755, B761, B763, B774, B783, B810, B815;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      635: goto B635;
      647: goto B647;
      666: goto B666;
      676: goto B676;
      679: goto B679;
      685: goto B685;
      690: goto B690;
      694: goto B694;
      699: goto B699;
      701: goto B701;
      721: goto B721;
      726: goto B726;
      755: goto B755;
      761: goto B761;
      763: goto B763;
      774: goto B774;
      783: goto B783;
      810: goto B810;
      815: goto B815;
    else D.Trap('invalid continuation') end;
  B635:
    D.Reserve(6);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    begin D.Step(647); goto B647 end;
  B647:
    D.Words[D.Check(D.Frame^+7)] := 1;
    v1 := D.Words[D.Check(Int64(1)+0)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Check(Int64(v2)+17)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(Int64(v4)+8)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    D.Words[D.Check(D.Frame^+9)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := Ord(v7 <> 2147483520);
    if v8=0 then begin D.Step(810); goto B810 end else begin D.Step(666); goto B666 end;
  B666:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 1380864804);
    if v3=0 then begin D.Step(810); goto B810 end else begin D.Step(676); goto B676 end;
  B676:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    begin D.Step(679); goto B679 end;
  B679:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 2147483520);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(810); goto B810 end else begin D.Step(685); goto B685 end;
  B685:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(783); goto B783 end else begin D.Step(690); goto B690 end;
  B690:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    if v2<>0 then begin D.ResultWord(1); begin D.Step(699); goto B699 end end else begin D.Step(694); goto B694 end;
  B694:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := Ord(v2 = v4);
    D.ResultWord(v5);
    begin D.Step(699); goto B699 end;
  B699:
    v1 := D.Argument();
    if v1=0 then begin D.Step(783); goto B783 end else begin D.Step(701); goto B701 end;
  B701:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+11)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    D.Words[D.Check(Int64(v4)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(Int64(v8)+1)];
    D.Words[D.Check(Int64(v7)+1)] := v9;
    v10 := D.Words[D.Check(D.Frame^+9)];
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := D.Words[D.Check(Int64(v11)+3)];
    D.Words[D.Check(Int64(v10)+2)] := v12;
    v13 := D.Words[D.Check(D.Frame^+4)];
    v14 := D.Words[D.Check(Int64(v13)+9)];
    if v14=0 then begin D.Step(726); goto B726 end else begin D.Step(721); goto B721 end;
  B721:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    begin D.Step(726); goto B726 end;
  B726:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v1)+6)] := 0;
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    D.Words[D.Check(Int64(v2)+4)] := v4;
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    D.Words[D.Check(Int64(v6)+0)] := 1;
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := LongInt(Int64(v7) + (4));
    Inc(D.Words[D.Check(v8)],1);
    v9 := D.Words[D.Check(D.Frame^+9)];
    v10 := D.Words[D.Check(Int64(v9)+4)];
    D.Words[D.Check(Int64(v10)+0)] := 1;
    v11 := D.Words[D.Check(D.Frame^+9)];
    v12 := LongInt(Int64(v11) + (4));
    Inc(D.Words[D.Check(v12)],1);
    v13 := D.Words[D.Check(D.Frame^+5)];
    v14 := D.Words[D.Check(Int64(v13)+1)];
    v15 := Ord(v14 = 2147483520);
    if v15<>0 then begin D.ResultWord(1); begin D.Step(761); goto B761 end end else begin D.Step(755); goto B755 end;
  B755:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := Ord(v3 <> v5);
    D.ResultWord(v6);
    begin D.Step(761); goto B761 end;
  B761:
    v1 := D.Argument();
    if v1=0 then begin D.Step(774); goto B774 end else begin D.Step(763); goto B763 end;
  B763:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+5)];
    D.Words[D.Check(Int64(v5)+2)] := v7;
    begin D.Step(774); goto B774 end;
  B774:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.Words[D.Check(Int64(v1)+11)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+2)] := v5;
    begin D.Step(810); goto B810 end;
  B783:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+5)];
    D.Words[D.Check(Int64(v5)+2)] := v7;
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Check(Int64(v9)+11)];
    D.Words[D.Check(Int64(v8)+1)] := v10;
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := D.Words[D.Check(D.Frame^+5)];
    v13 := D.Words[D.Check(Int64(v12)+2)];
    D.Words[D.Check(Int64(v11)+11)] := v13;
    v14 := D.Words[D.Check(D.Frame^+5)];
    v15 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v14)+2)] := v15;
    v16 := D.Words[D.Check(D.Frame^+5)];
    v17 := D.Words[D.Check(Int64(v16)+1)];
    D.Words[D.Check(D.Frame^+4)] := v17;
    begin D.Step(679); goto B679 end;
  B810:
    v1 := D.Global(4);
    v2 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 815;
    D.TransferProcess();
    Exit;
  B815:
    begin D.Step(647); goto B647 end;
  end;
  procedure Routine0;
  label B817, B834, B851;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      817: goto B817;
      834: goto B834;
      851: goto B851;
    else D.Trap('invalid continuation') end;
  B817:
    D.Words[D.Global(2)] := 2147483520;
    D.Words[D.Global(3)] := 2147483520;
    D.Words[D.Global(4)] := 2147483520;
    v1 := D.Token(0,9);
    v2 := D.Words[D.Global(5)];
    v3 := D.Global(2);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(64);
    D.ResultWord(v3);
    PC := 834;
    D.Invoke(D.Target(2),24);
    Exit;
  B834:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := v2 and not (3);
    D.Words[D.Check(Int64(v1)+3)] := v3;
    v4 := D.Token(0,10);
    v5 := D.Words[D.Global(6)];
    v6 := D.Global(3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(64);
    D.ResultWord(v6);
    PC := 851;
    D.Invoke(D.Target(2),24);
    Exit;
  B851:
    v1 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v1)+3)] := 0;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    44..160: Routine7;
    161..173: Routine6;
    174..355: Routine8;
    398..403: Routine1;
    405..410: Routine4;
    412..418: Routine2;
    420..426: Routine5;
    428..536: Routine3;
    537..633: Routine9;
    635..815: Routine10;
    817..851: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

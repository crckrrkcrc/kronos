unit ExAot834_newcond;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from ped.6/newcond.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init834(var Image: TCodeModule);
procedure Run834(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init834(var Image: TCodeModule);
  const DataBytes: array[0..163] of Byte = (
    110,101,119,99,111,110,100,0,69,120,112,101,99,116,101,100,32,109,111,100,101,108,32,118,101,114,115,105,111,110,32,50,
    49,44,32,103,111,116,32,37,100,0,0,0,238,197,211,207,207,212,215,197,212,211,212,215,201,197,32,215,197,210,211,201,
    202,32,208,210,201,32,222,212,197,206,201,201,201,32,205,207,196,197,204,201,46,0,0,0,82,5,0,0,68,0,0,0,
    134,0,0,0,70,0,0,0,43,1,0,0,65,1,0,0,180,1,0,0,142,1,0,0,58,2,0,0,70,2,0,0,
    249,2,0,0,254,2,0,0,4,3,0,0,172,3,0,0,203,3,0,0,58,5,0,0,144,4,0,0,3,0,0,0,
    4,0,0,0);

  begin with Image do begin
    Name := 'newcond'; Path := Name+'.pas';
    Pool := 22; Procs := 17; Code := Procs;
    Multi := 1; Extra := 4;
    Globals := 19; SetLength(Imports,10);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 432;
    Imports[1].Target := 852;
    Imports[2].Target := 0;
    Imports[3].Target := 427;
    Imports[4].Target := 424;
    Imports[5].Target := 425;
    Imports[6].Target := 423;
    Imports[7].Target := 847;
    Imports[8].Target := 845;
    Imports[9].Target := 55;
  end end;

procedure Run834(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B68;
  var v1: LongInt;
  begin
    case PC of
      68: goto B68;
    else D.Trap('invalid continuation') end;
  B68:
    v1 := D.Argument();
    D.Store(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B70, B80, B84, B90, B101, B107, B110, B114, B120, B124, B133;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      70: goto B70;
      80: goto B80;
      84: goto B84;
      90: goto B90;
      101: goto B101;
      107: goto B107;
      110: goto B110;
      114: goto B114;
      120: goto B120;
      124: goto B124;
      133: goto B133;
    else D.Trap('invalid continuation') end;
  B70:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.ResultWord(v3);
    PC := 80;
    D.Invoke(D.Target(6),5);
    Exit;
  B80:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 84;
    D.Invoke(D.Target(4),1);
    Exit;
  B84:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 90;
    D.Invoke(D.Target(6),3);
    Exit;
  B90:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(133); goto B133 end else begin D.Step(101); goto B101 end;
  B101:
    v1 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 107;
    D.Invoke(D.Target(6),3);
    Exit;
  B107:
    PC := 110;
    D.Invoke(D.Target(6),6);
    Exit;
  B110:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Check(D.Frame^+8);
    D.ResultWord(v2);
    PC := 114;
    D.Enter(2,D.Frame^);
    Exit;
  B114:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 120;
    D.Invoke(D.Target(4),6);
    Exit;
  B120:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 124;
    D.Invoke(D.Target(6),5);
    Exit;
  B124:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(101); goto B101 end else begin D.Step(133); goto B133 end;
  B133:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B134, B143, B147, B155, B158, B163, B166, B175, B183, B192, B198, B206, B212, B223, B239, B241, B248, B254, B264, B298;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      134: goto B134;
      143: goto B143;
      147: goto B147;
      155: goto B155;
      158: goto B158;
      163: goto B163;
      166: goto B166;
      175: goto B175;
      183: goto B183;
      192: goto B192;
      198: goto B198;
      206: goto B206;
      212: goto B212;
      223: goto B223;
      239: goto B239;
      241: goto B241;
      248: goto B248;
      254: goto B254;
      264: goto B264;
      298: goto B298;
    else D.Trap('invalid continuation') end;
  B134:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Global(4)];
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(147); goto B147 end else begin D.Step(143); goto B143 end;
  B143:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    D.ReturnFrame();
    Exit;
  B147:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v3 < 0);
    if v4=0 then begin D.Step(158); goto B158 end else begin D.Step(155); goto B155 end;
  B155:
    D.Trap('TRAP 72');
    Exit;
  B158:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(5)];
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(166); goto B166 end else begin D.Step(163); goto B163 end;
  B163:
    D.Trap('TRAP 72');
    Exit;
  B166:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Global(7)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v2))];
    v5 := Ord(v4 > 0);
    if v5=0 then begin D.Step(183); goto B183 end else begin D.Step(175); goto B175 end;
  B175:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(6)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Global(7)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v2)+(v3))];
    D.Words[D.Check(Int64(v1)+0)] := v5;
    D.ReturnFrame();
    Exit;
  B183:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Global(7)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v2))];
    v5 := -(v4);
    D.ResultWord(v5);
    PC := 192;
    D.Invoke(D.Target(6),5);
    Exit;
  B192:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 198;
    D.Invoke(D.Target(6),3);
    Exit;
  B198:
    v1 := D.Check(D.Frame^+5);
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    v3 := Ord(v2 = 5);
    if v3=0 then begin D.Step(241); goto B241 end else begin D.Step(206); goto B206 end;
  B206:
    v1 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 212;
    D.Invoke(D.Target(6),3);
    Exit;
  B212:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) * (3));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := LongInt(Int64(v4) + (3));
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 223;
    D.Invoke(D.Target(10),4);
    Exit;
  B223:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v5)+2)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := LongInt(Int64(v8) + (3));
    v10 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v9);
    D.ResultWord(v10);
    PC := 239;
    D.Invoke(D.Target(6),3);
    Exit;
  B239:
    begin D.Step(264); goto B264 end;
  B241:
    v1 := D.Check(D.Frame^+5);
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    D.ResultWord(v2);
    PC := 248;
    D.Invoke(D.Target(4),9);
    Exit;
  B248:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 254;
    D.Invoke(D.Target(10),4);
    Exit;
  B254:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := LongInt(Int64(v4) - (1));
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 264;
    D.Invoke(D.Target(6),3);
    Exit;
  B264:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Global(6)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Global(7)];
    if (v5<0) or (v5>v6) then D.Trap('range');
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    D.Words[D.Check(Int64(v4)+(v5))] := v8;
    v9 := D.Token(0,2);
    D.Words[D.ExternalAddress(D.Target(4),3)] := v9;
    v10 := D.Token(0,3);
    D.Words[D.ExternalAddress(D.Target(4),2)] := v10;
    v11 := D.Token(0,1);
    D.Words[D.ExternalAddress(D.Target(4),4)] := v11;
    v12 := D.Words[D.Check(D.Frame^+4)];
    v13 := D.Words[D.Check(Int64(v12)+0)];
    D.ResultWord(v13);
    PC := 298;
    D.Invoke(D.Target(4),14);
    Exit;
  B298:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B299, B306, B310;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      299: goto B299;
      306: goto B306;
      310: goto B310;
    else D.Trap('invalid continuation') end;
  B299:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(310); goto B310 end else begin D.Step(306); goto B306 end;
  B306:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ReturnFrame();
    Exit;
  B310:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := v3 and not (255);
    v5 := SarLongInt(v4,8 and 31);
    D.Words[D.Check(Int64(v1)+0)] := v5;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B321, B330, B334, B341, B352, B357, B363, B377, B379, B385, B394;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      321: goto B321;
      330: goto B330;
      334: goto B334;
      341: goto B341;
      352: goto B352;
      357: goto B357;
      363: goto B363;
      377: goto B377;
      379: goto B379;
      385: goto B385;
      394: goto B394;
    else D.Trap('invalid continuation') end;
  B321:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 330;
    D.Invoke(D.Target(4),8);
    Exit;
  B330:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    PC := 334;
    D.Invoke(D.Target(6),6);
    Exit;
  B334:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Check(D.Frame^+6);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 341;
    D.Invoke(D.Target(6),4);
    Exit;
  B341:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(394); goto B394 end else begin D.Step(352); goto B352 end;
  B352:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 357;
    D.Invoke(D.Target(4),7);
    Exit;
  B357:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(379); goto B379 end else begin D.Step(363); goto B363 end;
  B363:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := v2 and not (255);
    v4 := SarLongInt(v3,8 and 31);
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := D.Check(D.Frame^+8);
    D.ResultWord(v5);
    D.ResultWord(1);
    PC := 377;
    D.Invoke(D.Target(6),4);
    Exit;
  B377:
    begin D.Step(385); goto B385 end;
  B379:
    v1 := D.Global(4);
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 385;
    D.Invoke(D.Target(6),4);
    Exit;
  B385:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(352); goto B352 end else begin D.Step(394); goto B394 end;
  B394:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B398, B409, B417, B422, B426, B435;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      398: goto B398;
      409: goto B409;
      417: goto B417;
      422: goto B422;
      426: goto B426;
      435: goto B435;
    else D.Trap('invalid continuation') end;
  B398:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+5)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 409;
    D.Invoke(D.Target(4),8);
    Exit;
  B409:
    v1 := D.Argument();
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(435); goto B435 end else begin D.Step(417); goto B417 end;
  B417:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 422;
    D.Invoke(D.Target(4),7);
    Exit;
  B422:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Check(D.Frame^+6);
    D.ResultWord(v2);
    PC := 426;
    D.Enter(6,D.Frame^);
    Exit;
  B426:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(417); goto B417 end else begin D.Step(435); goto B435 end;
  B435:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B436, B445, B446, B458, B470, B473, B490, B493, B494, B513, B524, B527, B531, B536, B569;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      436: goto B436;
      445: goto B445;
      446: goto B446;
      458: goto B458;
      470: goto B470;
      473: goto B473;
      490: goto B490;
      493: goto B493;
      494: goto B494;
      513: goto B513;
      524: goto B524;
      527: goto B527;
      531: goto B531;
      536: goto B536;
      569: goto B569;
    else D.Trap('invalid continuation') end;
  B436:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(446); goto B446 end else begin D.Step(445); goto B445 end;
  B445:
    D.ReturnFrame();
    Exit;
  B446:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := v3 and not (255);
    v5 := SarLongInt(v4,8 and 31);
    v6 := Ord(v5 >= 0);
    if v6=0 then begin D.Step(494); goto B494 end else begin D.Step(458); goto B458 end;
  B458:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := v3 and not (255);
    v5 := SarLongInt(v4,8 and 31);
    v6 := D.Words[D.Global(5)];
    v7 := Ord(v5 > v6);
    if v7=0 then begin D.Step(473); goto B473 end else begin D.Step(470); goto B470 end;
  B470:
    D.Trap('TRAP 67');
    Exit;
  B473:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := v4 and not (255);
    v6 := SarLongInt(v5,8 and 31);
    v7 := D.Words[D.Global(7)];
    if (v6<0) or (v6>v7) then D.Trap('range');
    v8 := D.Words[D.Check(Int64(v1)+(v6))];
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    v11 := Ord(v8 <> v10);
    if v11=0 then begin D.Step(493); goto B493 end else begin D.Step(490); goto B490 end;
  B490:
    D.Trap('TRAP 68');
    Exit;
  B493:
    D.ReturnFrame();
    Exit;
  B494:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(5)];
    D.Store(v3);
    v4 := D.Words[D.Check(Int64(v2)+0)];
    v5 := v4 and (255);
    v6 := D.Take();
    v7 := LongInt(Cardinal(v6) shl (8 and 31));
    v8 := LongInt(Int64(v5) + (v7));
    D.Words[D.Check(Int64(v2)+0)] := v8;
    v9 := D.Words[D.Global(5)];
    v10 := D.Words[D.Global(7)];
    v11 := Ord(v9 > v10);
    if v11=0 then begin D.Step(536); goto B536 end else begin D.Step(513); goto B513 end;
  B513:
    v1 := D.Global(6);
    v2 := D.Words[D.Global(7)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Global(7)];
    v5 := D.Check(Int64(v4)+17);
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 524;
    D.Invoke(D.Target(10),6);
    Exit;
  B524:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(531); goto B531 end else begin D.Step(527); goto B527 end;
  B527:
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B531:
    v1 := D.Global(7);
    Inc(D.Words[D.Check(v1)],16);
    begin D.Step(536); goto B536 end;
  B536:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(5)];
    v3 := D.Words[D.Global(7)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.Words[D.Check(Int64(v1)+(v2))] := v5;
    v6 := D.Global(5);
    Inc(D.Words[D.Check(v6)],1);
    v7 := D.Token(0,6);
    D.Words[D.ExternalAddress(D.Target(4),3)] := v7;
    v8 := D.Token(0,7);
    D.Words[D.ExternalAddress(D.Target(4),2)] := v8;
    v9 := D.Token(0,1);
    D.Words[D.ExternalAddress(D.Target(4),4)] := v9;
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.Words[D.Check(Int64(v10)+0)];
    D.ResultWord(v11);
    PC := 569;
    D.Invoke(D.Target(4),14);
    Exit;
  B569:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B570, B576, B581;
  var v1, v2: LongInt;
  begin
    case PC of
      570: goto B570;
      576: goto B576;
      581: goto B581;
    else D.Trap('invalid continuation') end;
  B570:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 576;
    D.Invoke(D.Target(4),12);
    Exit;
  B576:
    D.Words[D.Global(5)] := 0;
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 581;
    D.Enter(6,D.Frame^);
    Exit;
  B581:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B582, B592, B595, B601, B608, B614, B620, B623, B636, B642, B646, B652, B660, B667, B675, B686, B706, B714, B718, B746, B749, B757;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      582: goto B582;
      592: goto B592;
      595: goto B595;
      601: goto B601;
      608: goto B608;
      614: goto B614;
      620: goto B620;
      623: goto B623;
      636: goto B636;
      642: goto B642;
      646: goto B646;
      652: goto B652;
      660: goto B660;
      667: goto B667;
      675: goto B675;
      686: goto B686;
      706: goto B706;
      714: goto B714;
      718: goto B718;
      746: goto B746;
      749: goto B749;
      757: goto B757;
    else D.Trap('invalid continuation') end;
  B582:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Bytes[D.ByteIndex(v2,0)];
    v4 := Ord(v3 <> 4);
    if v4=0 then begin D.Step(595); goto B595 end else begin D.Step(592); goto B592 end;
  B592:
    D.Trap('TRAP 72');
    Exit;
  B595:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (3));
    D.ResultWord(v2);
    PC := 601;
    D.Invoke(D.Target(4),2);
    Exit;
  B601:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (11));
    D.ResultWord(v2);
    D.ResultWord(15);
    PC := 608;
    D.Invoke(D.Target(6),1);
    Exit;
  B608:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 614;
    D.Invoke(D.Target(6),3);
    Exit;
  B614:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 21);
    if v2=0 then begin D.Step(646); goto B646 end else begin D.Step(620); goto B620 end;
  B620:
    PC := 623;
    D.Invoke(D.Target(6),7);
    Exit;
  B623:
    v1 := D.Pool()+2;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(33);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 636;
    D.Invoke(D.Target(3),1);
    Exit;
  B636:
    D.Release(1);
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B642:
    D.ResultWord(4);
    PC := 646;
    D.Invoke(D.Target(7),4);
    Exit;
  B646:
    v1 := D.Global(5);
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 652;
    D.Invoke(D.Target(6),3);
    Exit;
  B652:
    v1 := D.Global(6);
    v2 := D.Words[D.Global(5)];
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 660;
    D.Invoke(D.Target(10),4);
    Exit;
  B660:
    v1 := D.Words[D.Global(5)];
    D.Words[D.Global(7)] := v1;
    v2 := D.Words[D.Global(6)];
    v3 := D.Words[D.Global(5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 667;
    D.Invoke(D.Target(6),3);
    Exit;
  B667:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(7)];
    if (0<0) or (0>v2) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(0))];
    D.ResultWord(v3);
    PC := 675;
    D.Invoke(D.Target(6),5);
    Exit;
  B675:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Global(5)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(706); goto B706 end else begin D.Step(686); goto B686 end;
  B686:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Global(7)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Global(6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Global(7)];
    if (v5<0) or (v5>v6) then D.Trap('range');
    v7 := D.Words[D.Check(Int64(v4)+(v5))];
    v8 := -(v7);
    D.Words[D.Check(Int64(v1)+(v2))] := v8;
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := LongInt(Int64(v9) + (1));
    D.Words[D.Check(D.Frame^+5)] := v10;
    v11 := D.Words[D.Check(D.Frame^+6)];
    v12 := Ord(v10 > v11);
    if v12=0 then begin D.Step(686); goto B686 end else begin D.Step(706); goto B706 end;
  B706:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Bytes[D.ByteIndex(v2,0)];
    D.ResultWord(v3);
    PC := 714;
    D.Invoke(D.Target(4),9);
    Exit;
  B714:
    v1 := D.Argument();
    D.RestoreValues(v1);
    PC := 718;
    D.Invoke(D.Target(6),3);
    Exit;
  B718:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(7)];
    if (0<0) or (0>v2) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+(0))] := v3;
    v4 := D.Token(0,2);
    D.Words[D.ExternalAddress(D.Target(4),3)] := v4;
    v5 := D.Token(0,3);
    D.Words[D.ExternalAddress(D.Target(4),2)] := v5;
    v6 := D.Token(0,1);
    D.Words[D.ExternalAddress(D.Target(4),4)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v7);
    PC := 746;
    D.Invoke(D.Target(4),14);
    Exit;
  B746:
    PC := 749;
    D.Invoke(D.Target(6),7);
    Exit;
  B749:
    v1 := D.Global(6);
    v2 := D.Words[D.Global(7)];
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 757;
    D.Invoke(D.Target(10),5);
    Exit;
  B757:
    v1 := -(1);
    D.Words[D.Global(7)] := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B761;
  var v1, v2: LongInt;
  begin
    case PC of
      761: goto B761;
    else D.Trap('invalid continuation') end;
  B761:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+0)] := 2147483520;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B766, B771;
  var v1, v2: LongInt;
  begin
    case PC of
      766: goto B766;
      771: goto B771;
    else D.Trap('invalid continuation') end;
  B766:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 771;
    D.Invoke(D.Target(4),1);
    Exit;
  B771:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B772, B787, B791, B810, B816, B819, B832, B836, B842, B850, B857, B865, B876, B896, B904, B908, B920, B924, B927, B935;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      772: goto B772;
      787: goto B787;
      791: goto B791;
      810: goto B810;
      816: goto B816;
      819: goto B819;
      832: goto B832;
      836: goto B836;
      842: goto B842;
      850: goto B850;
      857: goto B857;
      865: goto B865;
      876: goto B876;
      896: goto B896;
      904: goto B904;
      908: goto B908;
      920: goto B920;
      924: goto B924;
      927: goto B927;
      935: goto B935;
    else D.Trap('invalid continuation') end;
  B772:
    D.Reserve(5);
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
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 787;
    D.Invoke(D.Target(6),1);
    Exit;
  B787:
    D.ResultWord(4);
    PC := 791;
    D.Invoke(D.Target(4),10);
    Exit;
  B791:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := LongInt(Int64(v1) + (11));
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ForwardWords(v2,v3,4);
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := LongInt(Int64(v4) + (11));
    D.Bytes[D.ByteIndex(v5,15)] := Byte(0);
    v6 := D.Check(D.Frame^+6);
    D.ResultWord(v6);
    D.ResultWord(1);
    PC := 810;
    D.Invoke(D.Target(6),3);
    Exit;
  B810:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <> 21);
    if v2=0 then begin D.Step(836); goto B836 end else begin D.Step(816); goto B816 end;
  B816:
    PC := 819;
    D.Invoke(D.Target(6),7);
    Exit;
  B819:
    v1 := D.ExternalWord(D.Target(7),2);
    v2 := D.Pool()+11;
    D.ResultWord(v1);
    D.ResultWord(80);
    D.ResultWord(v2);
    D.ResultWord(41);
    PC := 832;
    D.Invoke(D.Target(9),3);
    Exit;
  B832:
    D.ResultWord(4);
    PC := 836;
    D.Invoke(D.Target(7),4);
    Exit;
  B836:
    v1 := D.Global(5);
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 842;
    D.Invoke(D.Target(6),3);
    Exit;
  B842:
    v1 := D.Global(6);
    v2 := D.Words[D.Global(5)];
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 850;
    D.Invoke(D.Target(10),4);
    Exit;
  B850:
    v1 := D.Words[D.Global(5)];
    D.Words[D.Global(7)] := v1;
    v2 := D.Words[D.Global(6)];
    v3 := D.Words[D.Global(5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 857;
    D.Invoke(D.Target(6),3);
    Exit;
  B857:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(7)];
    if (0<0) or (0>v2) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(0))];
    D.ResultWord(v3);
    PC := 865;
    D.Invoke(D.Target(6),5);
    Exit;
  B865:
    D.Words[D.Check(D.Frame^+6)] := 0;
    v1 := D.Words[D.Global(5)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(896); goto B896 end else begin D.Step(876); goto B876 end;
  B876:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Global(7)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Global(6)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Global(7)];
    if (v5<0) or (v5>v6) then D.Trap('range');
    v7 := D.Words[D.Check(Int64(v4)+(v5))];
    v8 := -(v7);
    D.Words[D.Check(Int64(v1)+(v2))] := v8;
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := LongInt(Int64(v9) + (1));
    D.Words[D.Check(D.Frame^+6)] := v10;
    v11 := D.Words[D.Check(D.Frame^+8)];
    v12 := Ord(v10 > v11);
    if v12=0 then begin D.Step(876); goto B876 end else begin D.Step(896); goto B896 end;
  B896:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Bytes[D.ByteIndex(v2,0)];
    D.ResultWord(v3);
    PC := 904;
    D.Invoke(D.Target(4),9);
    Exit;
  B904:
    v1 := D.Argument();
    D.RestoreValues(v1);
    PC := 908;
    D.Invoke(D.Target(6),3);
    Exit;
  B908:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(7)];
    if (0<0) or (0>v2) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+(0))] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := LongInt(Int64(v4) + (1));
    D.ResultWord(v5);
    PC := 920;
    D.Invoke(D.Target(4),1);
    Exit;
  B920:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (3));
    D.ResultWord(v2);
    PC := 924;
    D.Enter(3,D.Frame^);
    Exit;
  B924:
    PC := 927;
    D.Invoke(D.Target(6),7);
    Exit;
  B927:
    v1 := D.Global(6);
    v2 := D.Words[D.Global(7)];
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 935;
    D.Invoke(D.Target(10),5);
    Exit;
  B935:
    v1 := -(1);
    D.Words[D.Global(7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B940, B954, B969;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      940: goto B940;
      954: goto B954;
      969: goto B969;
    else D.Trap('invalid continuation') end;
  B940:
    D.Reserve(3);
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
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.ResultWord(4);
    PC := 954;
    D.Invoke(D.Target(4),10);
    Exit;
  B954:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := LongInt(Int64(v1) + (11));
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ForwardWords(v2,v3,4);
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := LongInt(Int64(v4) + (11));
    D.Bytes[D.ByteIndex(v5,15)] := Byte(0);
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v6);
    PC := 969;
    D.Enter(9,D.Frame^);
    Exit;
  B969:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B971, B988, B991, B995, B999, B1007, B1014, B1021, B1023, B1032, B1038, B1041, B1048, B1059, B1072, B1081, B1087, B1116, B1124, B1131, B1140, B1144, B1149, B1152, B1160, B1167;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      971: goto B971;
      988: goto B988;
      991: goto B991;
      995: goto B995;
      999: goto B999;
      1007: goto B1007;
      1014: goto B1014;
      1021: goto B1021;
      1023: goto B1023;
      1032: goto B1032;
      1038: goto B1038;
      1041: goto B1041;
      1048: goto B1048;
      1059: goto B1059;
      1072: goto B1072;
      1081: goto B1081;
      1087: goto B1087;
      1116: goto B1116;
      1124: goto B1124;
      1131: goto B1131;
      1140: goto B1140;
      1144: goto B1144;
      1149: goto B1149;
      1152: goto B1152;
      1160: goto B1160;
      1167: goto B1167;
    else D.Trap('invalid continuation') end;
  B971:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(30);
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Reserve(11);
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Bytes[D.ByteIndex(v4,0)];
    v6 := Ord(v5 <> 4);
    if v6=0 then begin D.Step(991); goto B991 end else begin D.Step(988); goto B988 end;
  B988:
    D.Trap('TRAP 72');
    Exit;
  B991:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 995;
    D.Invoke(D.Target(7),1);
    Exit;
  B995:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+10)] := v1;
    if v1=0 then begin D.Step(1014); goto B1014 end else begin D.Step(999); goto B999 end;
  B999:
    v1 := D.Global(6);
    v2 := D.Words[D.Global(7)];
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 1007;
    D.Invoke(D.Target(10),5);
    Exit;
  B1007:
    v1 := -(1);
    D.Words[D.Global(7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v2);
    PC := 1014;
    D.Invoke(D.Target(7),4);
    Exit;
  B1014:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (11));
    D.ResultWord(v2);
    D.ResultWord(15);
    PC := 1021;
    D.Invoke(D.Target(6),2);
    Exit;
  B1021:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1023;
    D.Enter(8,D.Frame^);
    Exit;
  B1023:
    D.Words[D.Check(D.Frame^+5)] := 21;
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 1032;
    D.Invoke(D.Target(6),4);
    Exit;
  B1032:
    v1 := D.Global(5);
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 1038;
    D.Invoke(D.Target(6),4);
    Exit;
  B1038:
    PC := 1041;
    D.Invoke(D.Target(6),6);
    Exit;
  B1041:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Global(5)];
    v3 := LongInt(Int64(v1) + (v2));
    D.ResultWord(v3);
    PC := 1048;
    D.Invoke(D.Target(6),5);
    Exit;
  B1048:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Global(5)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(1140); goto B1140 end else begin D.Step(1059); goto B1059 end;
  B1059:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Global(7)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v2))];
    D.Words[D.Check(D.Frame^+4)] := v4;
    v5 := D.Bytes[D.ByteIndex(v4,0)];
    v6 := Ord(v5 = 5);
    if v6=0 then begin D.Step(1081); goto B1081 end else begin D.Step(1072); goto B1072 end;
  B1072:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := LongInt(Int64(v2) * (3));
    v4 := LongInt(Int64(3) + (v3));
    D.Words[D.Check(D.Frame^+6)] := v4;
    begin D.Step(1116); goto B1116 end;
  B1081:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    D.ResultWord(v2);
    PC := 1087;
    D.Invoke(D.Target(4),9);
    Exit;
  B1087:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ForwardWords(v2,v3,v4);
    v5 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+4)] := v5;
    v6 := D.Token(0,4);
    D.Words[D.ExternalAddress(D.Target(4),3)] := v6;
    v7 := D.Token(0,5);
    D.Words[D.ExternalAddress(D.Target(4),2)] := v7;
    v8 := D.Token(0,1);
    D.Words[D.ExternalAddress(D.Target(4),4)] := v8;
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v9);
    PC := 1116;
    D.Invoke(D.Target(4),14);
    Exit;
  B1116:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Global(7)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.SaveValues();
    PC := 1124;
    D.Invoke(D.Target(6),6);
    Exit;
  B1124:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := D.Argument();
    D.Words[D.Check(Int64(v4)+(v3))] := v2;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 1131;
    D.Invoke(D.Target(6),4);
    Exit;
  B1131:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1059); goto B1059 end else begin D.Step(1140); goto B1140 end;
  B1140:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 1144;
    D.Invoke(D.Target(6),5);
    Exit;
  B1144:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1149;
    D.Invoke(D.Target(6),4);
    Exit;
  B1149:
    PC := 1152;
    D.Invoke(D.Target(6),7);
    Exit;
  B1152:
    v1 := D.Global(6);
    v2 := D.Words[D.Global(7)];
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 1160;
    D.Invoke(D.Target(10),5);
    Exit;
  B1160:
    v1 := -(1);
    D.Words[D.Global(7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v2);
    PC := 1167;
    D.Invoke(D.Target(7),2);
    Exit;
  B1167:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B1168, B1179, B1180, B1183, B1190, B1194, B1196, B1197, B1202, B1209, B1211, B1216, B1220, B1222, B1223, B1226, B1229, B1238, B1246, B1248, B1255, B1265, B1273, B1275, B1282, B1299, B1316, B1319, B1323, B1330, B1334;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      1168: goto B1168;
      1179: goto B1179;
      1180: goto B1180;
      1183: goto B1183;
      1190: goto B1190;
      1194: goto B1194;
      1196: goto B1196;
      1197: goto B1197;
      1202: goto B1202;
      1209: goto B1209;
      1211: goto B1211;
      1216: goto B1216;
      1220: goto B1220;
      1222: goto B1222;
      1223: goto B1223;
      1226: goto B1226;
      1229: goto B1229;
      1238: goto B1238;
      1246: goto B1246;
      1248: goto B1248;
      1255: goto B1255;
      1265: goto B1265;
      1273: goto B1273;
      1275: goto B1275;
      1282: goto B1282;
      1299: goto B1299;
      1316: goto B1316;
      1319: goto B1319;
      1323: goto B1323;
      1330: goto B1330;
      1334: goto B1334;
    else D.Trap('invalid continuation') end;
  B1168:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(1180); goto B1180 end else begin D.Step(1179); goto B1179 end;
  B1179:
    D.ReturnFrame();
    Exit;
  B1180:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(1202); goto B1202 end else begin D.Step(1183); goto B1183 end;
  B1183:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    v3 := Ord(v2 <> 2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(1194); goto B1194 end end else begin D.Step(1190); goto B1190 end;
  B1190:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 2147483520);
    D.ResultWord(v3);
    begin D.Step(1194); goto B1194 end;
  B1194:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1197); goto B1197 end else begin D.Step(1196); goto B1196 end;
  B1196:
    D.ReturnFrame();
    Exit;
  B1197:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(1226); goto B1226 end;
  B1202:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    v3 := Ord(v2 = 4);
    if v3=0 then begin D.Step(1211); goto B1211 end else begin D.Step(1209); goto B1209 end;
  B1209:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 1211;
    D.Enter(15,D.Frame^);
    Exit;
  B1211:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1220); goto B1220 end end else begin D.Step(1216); goto B1216 end;
  B1216:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2 = 2147483520);
    D.ResultWord(v3);
    begin D.Step(1220); goto B1220 end;
  B1220:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1223); goto B1223 end else begin D.Step(1222); goto B1222 end;
  B1222:
    D.ReturnFrame();
    Exit;
  B1223:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(1226); goto B1226 end;
  B1226:
    v1 := -(1);
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin D.Step(1229); goto B1229 end;
  B1229:
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := Ord(v2 = v4);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(1246); goto B1246 end end else begin D.Step(1238); goto B1238 end;
  B1238:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (3));
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Check(Int64(v2)+Int64(v3)*3);
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := Ord(v5=0);
    D.ResultWord(v6);
    begin D.Step(1246); goto B1246 end;
  B1246:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1229); goto B1229 end else begin D.Step(1248); goto B1248 end;
  B1248:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v1 = v3);
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(1299); goto B1299 end else begin D.Step(1255); goto B1255 end;
  B1255:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (2));
    Dec(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := Ord(v4 = v5);
    if v6<>0 then begin D.ResultWord(1); begin D.Step(1273); goto B1273 end end else begin D.Step(1265); goto B1265 end;
  B1265:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (3));
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := D.Check(Int64(v2)+Int64(v4)*3);
    v6 := D.Words[D.Check(Int64(v5)+2)];
    D.ResultWord(v6);
    begin D.Step(1273); goto B1273 end;
  B1273:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1255); goto B1255 end else begin D.Step(1275); goto B1275 end;
  B1275:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v1 = v3);
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(1299); goto B1299 end else begin D.Step(1282); goto B1282 end;
  B1282:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (3));
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Check(Int64(v2)+Int64(v3)*3);
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := LongInt(Int64(v5) + (3));
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(Int64(v7)+2)];
    v9 := D.Check(Int64(v6)+Int64(v8)*3);
    D.ForwardWords(v4,v9,3);
    begin D.Step(1229); goto B1229 end;
  B1299:
    v1 := D.Check(D.Frame^+7);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := LongInt(Int64(v3) * (3));
    v5 := LongInt(Int64(v4) + (3));
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(Int64(v6)+2)];
    v8 := LongInt(Int64(v7) * (3));
    v9 := LongInt(Int64(v8) + (3));
    D.ResultWord(v1);
    D.ResultWord(v5);
    D.ResultWord(v9);
    PC := 1316;
    D.Invoke(D.Target(10),6);
    Exit;
  B1316:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1323); goto B1323 end else begin D.Step(1319); goto B1319 end;
  B1319:
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B1323:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    if v3=0 then begin D.Step(1334); goto B1334 end else begin D.Step(1330); goto B1330 end;
  B1330:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.ReturnFrame();
    Exit;
  B1334:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+4)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B1338, B1351, B1361;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1338: goto B1338;
      1351: goto B1351;
      1361: goto B1361;
    else D.Trap('invalid continuation') end;
  B1338:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (3));
    v4 := D.Token(0,16);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(1);
    PC := 1351;
    D.Invoke(D.Target(4),5);
    Exit;
  B1351:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Token(0,16);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 1361;
    D.Invoke(D.Target(4),5);
    Exit;
  B1361:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B1362, B1375, B1380, B1386, B1389, B1392, B1395, B1399;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1362: goto B1362;
      1375: goto B1375;
      1380: goto B1380;
      1386: goto B1386;
      1389: goto B1389;
      1392: goto B1392;
      1395: goto B1395;
      1399: goto B1399;
    else D.Trap('invalid continuation') end;
  B1362:
    D.Words[D.Global(2)] := 2147483520;
    D.Words[D.Global(6)] := 2147483520;
    v1 := -(1);
    D.Words[D.Global(7)] := v1;
    v2 := -(1);
    D.Words[D.Global(4)] := v2;
    PC := 1375;
    D.Invoke(D.Target(2),3);
    Exit;
  B1375:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(15);
    PC := 1380;
    D.Invoke(D.Target(2),1);
    Exit;
  B1380:
    v1 := D.Words[D.Global(3)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1389); goto B1389 end else begin D.Step(1386); goto B1386 end;
  B1386:
    D.Finished^ := True;
    Exit;
  B1389:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(15);
    PC := 1392;
    D.Enter(13,D.Frame^);
    Exit;
  B1392:
    v1 := D.Argument();
    D.Words[D.Global(2)] := v1;
    D.ResultWord(v1);
    PC := 1395;
    D.Enter(15,D.Frame^);
    Exit;
  B1395:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    PC := 1399;
    D.Invoke(D.Target(5),3);
    Exit;
  B1399:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    68..68: Routine1;
    70..133: Routine3;
    134..298: Routine2;
    299..310: Routine4;
    321..394: Routine5;
    398..435: Routine7;
    436..569: Routine6;
    570..581: Routine8;
    582..757: Routine9;
    761..761: Routine10;
    766..771: Routine11;
    772..935: Routine12;
    940..969: Routine13;
    971..1167: Routine14;
    1168..1334: Routine16;
    1338..1361: Routine15;
    1362..1399: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

unit ExAot837_abc;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from abc/abc.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init837(var Image: TCodeModule);
procedure Run837(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init837(var Image: TCodeModule);
  const DataBytes: array[0..1295] of Byte = (
    97,98,99,79,108,100,0,0,31,1,0,0,35,1,0,0,51,1,0,0,65,66,67,32,32,32,69,110,103,108,105,115,
    104,32,47,32,82,117,115,115,105,97,110,32,32,32,32,118,118,118,46,97,98,99,0,0,119,111,114,100,32,32,42,32,
    37,37,32,115,101,97,114,99,104,32,32,32,32,119,111,114,100,47,101,32,101,100,105,116,32,32,32,119,111,114,100,47,
    100,32,100,101,108,101,116,101,32,32,32,119,111,114,100,47,98,32,98,117,102,102,101,114,32,32,32,47,63,32,104,101,
    108,112,32,32,32,47,113,0,83,112,97,99,101,58,32,110,101,120,116,32,112,97,103,101,32,32,32,69,115,99,58,32,
    115,116,111,112,0,0,0,0,0,0,0,0,0,0,0,0,37,115,32,61,32,37,115,92,110,0,0,0,79,117,116,112,
    117,116,32,101,114,114,111,114,0,0,0,0,37,115,32,61,32,0,0,0,37,115,0,0,0,0,0,0,87,111,114,100,
    32,110,111,116,32,102,111,117,110,100,46,32,85,115,101,32,119,111,114,100,47,101,32,116,111,32,97,100,100,32,105,116,
    46,0,0,0,46,65,66,67,46,83,65,86,69,0,0,0,97,98,99,32,118,50,46,53,46,48,32,47,49,49,45,77,
    97,114,45,56,57,47,32,40,99,41,32,75,82,79,78,79,83,0,0,0,37,115,92,110,0,0,0,0,119,0,0,0,
    67,97,110,110,111,116,32,99,114,101,97,116,101,32,115,101,115,115,105,111,110,0,0,0,37,115,92,110,37,115,92,110,
    0,0,0,0,0,0,0,0,0,0,0,0,67,97,110,110,111,116,32,119,114,105,116,101,32,115,101,115,115,105,111,110,
    0,0,0,0,67,97,110,110,111,116,32,99,108,111,115,101,32,115,101,115,115,105,111,110,0,0,0,0,67,97,110,110,
    111,116,32,114,101,115,116,111,114,101,32,46,65,66,67,46,83,65,86,69,0,0,0,0,114,0,0,0,65,66,67,45,
    70,80,67,45,49,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,114,119,0,0,67,97,110,110,111,116,32,114,
    101,109,111,118,101,32,115,101,115,115,105,111,110,0,0,0,0,0,0,0,65,66,67,62,32,0,0,0,47,113,0,0,
    47,114,0,0,0,0,0,0,37,99,37,115,32,61,32,37,115,0,0,0,47,63,0,0,47,104,0,0,119,111,114,100,
    47,98,32,32,32,75,101,101,112,32,97,32,119,111,114,100,32,102,111,114,32,108,97,116,101,114,32,108,111,111,107,117,
    112,0,0,0,47,118,32,32,32,32,32,32,32,76,105,115,116,32,98,117,102,102,101,114,101,100,32,119,111,114,100,115,
    32,105,110,32,97,108,112,104,97,98,101,116,105,99,97,108,32,111,114,100,101,114,0,0,47,110,32,32,32,32,32,32,
    32,84,97,107,101,32,116,104,101,32,110,101,120,116,32,119,111,114,100,32,102,114,111,109,32,116,104,101,32,98,117,102,
    102,101,114,0,119,111,114,100,47,101,32,32,32,65,100,100,32,111,114,32,114,101,112,108,97,99,101,32,97,32,116,114,
    97,110,115,108,97,116,105,111,110,0,0,0,119,111,114,100,47,100,32,32,32,68,101,108,101,116,101,32,97,32,119,111,
    114,100,32,97,102,116,101,114,32,99,111,110,102,105,114,109,97,116,105,111,110,0,0,0,47,113,32,32,32,32,32,32,
    32,67,108,111,115,101,32,100,105,99,116,105,111,110,97,114,121,32,97,110,100,32,111,117,116,112,117,116,32,102,105,108,
    101,0,0,0,47,101,32,32,32,32,32,32,32,83,97,118,101,32,113,117,101,117,101,32,97,110,100,32,111,117,116,112,
    117,116,32,112,97,116,104,44,32,116,104,101,110,32,101,120,105,116,0,0,47,33,32,32,32,32,32,32,32,69,120,99,
    101,108,115,105,111,114,32,115,104,101,108,108,44,32,101,109,112,116,121,32,108,105,110,101,32,116,111,32,114,101,116,117,
    114,110,0,0,47,114,32,32,32,32,32,32,32,82,101,99,97,108,108,32,116,104,101,32,108,97,115,116,32,50,48,32,
    116,114,97,110,115,108,97,116,105,111,110,115,0,0,0,0,47,33,0,0,0,0,0,0,65,66,67,62,62,62,32,0,
    0,0,0,0,92,110,0,0,0,0,0,0,47,101,0,0,47,118,0,0,69,109,112,116,121,32,98,117,102,102,101,114,
    0,0,0,0,47,110,0,0,69,109,112,116,121,32,98,117,102,102,101,114,0,0,0,0,69,110,116,101,114,32,111,110,
    101,32,119,111,114,100,0,0,77,97,120,105,109,117,109,32,55,57,32,99,104,97,114,97,99,116,101,114,115,0,0,0,
    79,117,116,32,111,102,32,109,101,109,111,114,121,0,0,0,66,117,102,102,101,114,101,100,32,37,115,0,37,115,32,61,
    32,37,115,0,0,0,0,0,84,114,97,110,115,108,97,116,105,111,110,62,32,0,0,0,0,0,0,0,68,101,108,101,
    116,101,32,37,115,63,32,121,47,110,32,0,68,101,108,101,116,101,100,0,118,118,118,0,77,105,115,115,105,110,103,32,
    118,118,118,46,97,98,99,0,0,0,0,0,119,0,0,0,67,97,110,110,111,116,32,99,114,101,97,116,101,32,111,117,
    116,112,117,116,32,102,105,108,101,0,0,0,60,9,0,0,76,0,0,0,102,0,0,0,144,0,0,0,202,0,0,0,
    73,1,0,0,157,1,0,0,193,1,0,0,199,1,0,0,241,1,0,0,28,2,0,0,115,3,0,0,152,3,0,0,
    164,3,0,0,201,3,0,0,166,4,0,0,144,4,0,0,12,6,0,0,8,9,0,0,13,0,0,0,64,0,0,0,
    9,0,0,0,6,0,0,0,8,0,0,0,0,10,0,0);

  begin with Image do begin
    Name := 'abcOld'; Path := Name+'.pas';
    Pool := 299; Procs := 19; Code := Procs;
    Multi := 3; Extra := 2630;
    Globals := 25; SetLength(Imports,9);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 3;
    Imports[1].Target := 37;
    Imports[2].Target := 45;
    Imports[3].Target := 36;
    Imports[4].Target := 34;
    Imports[5].Target := 8;
    Imports[6].Target := 6;
    Imports[7].Target := 7;
    Imports[8].Target := 201;
  end end;

procedure Run837(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B76, B79, B84, B86, B91, B97, B101;
  var v1: LongInt;
  begin
    case PC of
      76: goto B76;
      79: goto B79;
      84: goto B84;
      86: goto B86;
      91: goto B91;
      97: goto B97;
      101: goto B101;
    else D.Trap('invalid continuation') end;
  B76:
    v1 := D.Words[D.Global(7)];
    if v1=0 then begin D.Step(86); goto B86 end else begin D.Step(79); goto B79 end;
  B79:
    v1 := D.Global(6);
    D.ResultWord(v1);
    PC := 84;
    D.Invoke(D.Target(6),3);
    Exit;
  B84:
    D.Words[D.Global(7)] := 0;
    begin D.Step(86); goto B86 end;
  B86:
    v1 := D.Global(2);
    D.ResultWord(v1);
    PC := 91;
    D.Invoke(D.Target(1),3);
    Exit;
  B91:
    D.ResultWord(23);
    D.ResultWord(0);
    PC := 97;
    D.Invoke(D.Target(2),8);
    Exit;
  B97:
    D.ResultWord(0);
    PC := 101;
    D.Invoke(D.Target(2),13);
    Exit;
  B101:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B102, B105, B110, B112, B115, B119, B122, B137;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      102: goto B102;
      105: goto B105;
      110: goto B110;
      112: goto B112;
      115: goto B115;
      119: goto B119;
      122: goto B122;
      137: goto B137;
    else D.Trap('invalid continuation') end;
  B102:
    D.SaveValues();
    D.Words[D.Check(D.Frame^+8)] := 0;
    begin D.Step(105); goto B105 end;
  B105:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(137); goto B137 end else begin D.Step(110); goto B110 end;
  B110:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    begin D.Step(112); goto B112 end;
  B112:
    v1 := D.Argument();
    v2 := D.Argument();
    v3 := Ord(v2 < v1);
    if v3=0 then begin D.Step(137); goto B137 end else begin D.Step(115); goto B115 end;
  B115:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    D.ResultWord(v1);
    D.ResultWord(v2);
    begin D.Step(119); goto B119 end;
  B119:
    v1 := D.Argument();
    v2 := D.Argument();
    v3 := D.Bytes[D.ByteIndex(v2,v1)];
    if v3=0 then begin D.Step(137); goto B137 end else begin D.Step(122); goto B122 end;
  B122:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    if (v5<0) or (v5>v6) then D.Trap('range');
    v7 := D.Bytes[D.ByteIndex(v4,v5)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v7);
    v8 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v8)],1);
    begin D.Step(105); goto B105 end;
  B137:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B144, B152, B154, B160, B163, B169, B178, B181, B190, B191, B195, B200;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      144: goto B144;
      152: goto B152;
      154: goto B154;
      160: goto B160;
      163: goto B163;
      169: goto B169;
      178: goto B178;
      181: goto B181;
      190: goto B190;
      191: goto B191;
      195: goto B195;
      200: goto B200;
    else D.Trap('invalid continuation') end;
  B144:
    D.SaveValues();
    D.Reserve(1);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(154); goto B154 end else begin D.Step(152); goto B152 end;
  B152:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B154:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(163); goto B163 end else begin D.Step(160); goto B160 end;
  B160:
    v1 := -(1);
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B163:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 > v4);
    if v5=0 then begin D.Step(181); goto B181 end else begin D.Step(169); goto B169 end;
  B169:
    D.Words[D.Check(D.Frame^+8)] := 1;
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+20)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 178;
    D.Enter(3,D.Frame^);
    Exit;
  B178:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    begin D.Step(191); goto B191 end;
  B181:
    D.Words[D.Check(D.Frame^+8)] := 2;
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+21)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 190;
    D.Enter(3,D.Frame^);
    Exit;
  B190:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    begin D.Step(191); goto B191 end;
  B191:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(200); goto B200 end else begin D.Step(195); goto B195 end;
  B195:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v3);
    D.ReturnFrame();
    Exit;
  B200:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B202, B222, B224, B230, B236, B239, B245, B247, B254, B259, B264, B270, B284, B287, B291, B298, B301, B307, B314, B317, B323, B327;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      202: goto B202;
      222: goto B222;
      224: goto B224;
      230: goto B230;
      236: goto B236;
      239: goto B239;
      245: goto B245;
      247: goto B247;
      254: goto B254;
      259: goto B259;
      264: goto B264;
      270: goto B270;
      284: goto B284;
      287: goto B287;
      291: goto B291;
      298: goto B298;
      301: goto B301;
      307: goto B307;
      314: goto B314;
      317: goto B317;
      323: goto B323;
      327: goto B327;
    else D.Trap('invalid continuation') end;
  B202:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+2;
    D.Words[D.Check(D.Frame^+9)] := v3;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    if (0<0) or (0>v5) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v4,0)];
    v7 := Ord(v6=0);
    if v7=0 then begin D.Step(224); goto B224 end else begin D.Step(222); goto B222 end;
  B222:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B224:
    v1 := D.Words[D.Global(11)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 230;
    D.Enter(3,D.Frame^);
    Exit;
  B230:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := Ord(v2 > 2);
    if v3=0 then begin D.Step(239); goto B239 end else begin D.Step(236); goto B236 end;
  B236:
    D.Trap('TRAP 75');
    Exit;
  B239:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := -(1);
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(247); goto B247 end else begin D.Step(245); goto B245 end;
  B245:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B247:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(22);
    PC := 254;
    D.Invoke(D.Target(8),4);
    Exit;
  B254:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(264); goto B264 end else begin D.Step(259); goto B259 end;
  B259:
    v1 := -(259);
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B264:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(79);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 270;
    D.Enter(2,D.Frame^);
    Exit;
  B270:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+20)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+21)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord((v3>=0) and (v3<=2));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(323); goto B323 end else begin D.Step(284); goto B284 end;
  B284:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B287:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Global(11)] := v1;
    begin D.Step(327); goto B327 end;
  B291:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+20)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(301); goto B301 end else begin D.Step(298); goto B298 end;
  B298:
    D.Trap('TRAP 72');
    Exit;
  B301:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+20)] := v2;
    begin D.Step(327); goto B327 end;
  B307:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+21)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(317); goto B317 end else begin D.Step(314); goto B314 end;
  B314:
    D.Trap('TRAP 72');
    Exit;
  B317:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+21)] := v2;
    begin D.Step(327); goto B327 end;
  B323:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B327:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B329, B342, B347, B354, B360, B373, B375, B377, B384, B392, B398, B411;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      329: goto B329;
      342: goto B342;
      347: goto B347;
      354: goto B354;
      360: goto B360;
      373: goto B373;
      375: goto B375;
      377: goto B377;
      384: goto B384;
      392: goto B392;
      398: goto B398;
      411: goto B411;
    else D.Trap('invalid continuation') end;
  B329:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v3 := D.Words[D.Global(11)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(347); goto B347 end else begin D.Step(342); goto B342 end;
  B342:
    v1 := -(260);
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B347:
    v1 := D.Words[D.Global(11)];
    v2 := D.Words[D.Check(Int64(v1)+20)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(375); goto B375 end else begin D.Step(354); goto B354 end;
  B354:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Global(11)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(79);
    PC := 360;
    D.Enter(2,D.Frame^);
    Exit;
  B360:
    v1 := D.Words[D.Global(11)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Global(11)];
    v3 := D.Words[D.Check(Int64(v2)+21)];
    D.Words[D.Global(11)] := v3;
    v4 := D.Check(D.Frame^+7);
    D.ResultWord(v4);
    D.ResultWord(22);
    PC := 373;
    D.Invoke(D.Target(8),5);
    Exit;
  B373:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B375:
    v1 := D.Words[D.Global(11)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    begin D.Step(377); goto B377 end;
  B377:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+20)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(392); goto B392 end else begin D.Step(384); goto B384 end;
  B384:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+20)];
    D.Words[D.Check(D.Frame^+7)] := v3;
    begin D.Step(377); goto B377 end;
  B392:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(79);
    PC := 398;
    D.Enter(2,D.Frame^);
    Exit;
  B398:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+21)];
    D.Words[D.Check(Int64(v1)+20)] := v3;
    v4 := D.Check(D.Frame^+7);
    D.ResultWord(v4);
    D.ResultWord(22);
    PC := 411;
    D.Invoke(D.Target(8),5);
    Exit;
  B411:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B413, B422, B424, B429, B431, B433, B439, B441, B443, B448;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      413: goto B413;
      422: goto B422;
      424: goto B424;
      429: goto B429;
      431: goto B431;
      433: goto B433;
      439: goto B439;
      441: goto B441;
      443: goto B443;
      448: goto B448;
    else D.Trap('invalid continuation') end;
  B413:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(424); goto B424 end else begin D.Step(422); goto B422 end;
  B422:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B424:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+20)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 429;
    D.Enter(6,D.Frame^);
    Exit;
  B429:
    v1 := D.Argument();
    if v1=0 then begin D.Step(433); goto B433 end else begin D.Step(431); goto B431 end;
  B431:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B433:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(79);
    PC := 439;
    D.IndirectCall();
    Exit;
  B439:
    v1 := D.Argument();
    if v1=0 then begin D.Step(443); goto B443 end else begin D.Step(441); goto B441 end;
  B441:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B443:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+21)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 448;
    D.Enter(6,D.Frame^);
    Exit;
  B448:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B449, B453;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      449: goto B449;
      453: goto B453;
    else D.Trap('invalid continuation') end;
  B449:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Global(11)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 453;
    D.Enter(6,D.Frame^);
    Exit;
  B453:
    v1 := D.Argument();
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B455, B461, B468, B478, B486, B488, B490, B495;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      455: goto B455;
      461: goto B461;
      468: goto B468;
      478: goto B478;
      486: goto B486;
      488: goto B488;
      490: goto B490;
      495: goto B495;
    else D.Trap('invalid continuation') end;
  B455:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(461); goto B461 end;
  B461:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    if v4=0 then begin D.Step(495); goto B495 end else begin D.Step(468); goto B468 end;
  B468:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 = 42);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(486); goto B486 end end else begin D.Step(478); goto B478 end;
  B478:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 = 37);
    D.ResultWord(v5);
    begin D.Step(486); goto B486 end;
  B486:
    v1 := D.Argument();
    if v1=0 then begin D.Step(490); goto B490 end else begin D.Step(488); goto B488 end;
  B488:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B490:
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(461); goto B461 end;
  B495:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B497, B500, B504, B515, B521, B532, B537;
  var v1, v2: LongInt;
  begin
    case PC of
      497: goto B497;
      500: goto B500;
      504: goto B504;
      515: goto B515;
      521: goto B521;
      532: goto B532;
      537: goto B537;
    else D.Trap('invalid continuation') end;
  B497:
    PC := 500;
    D.Invoke(D.Target(2),9);
    Exit;
  B500:
    D.ResultWord(0);
    PC := 504;
    D.Invoke(D.Target(2),12);
    Exit;
  B504:
    v1 := D.Pool()+5;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(34);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 515;
    D.Invoke(D.Target(2),5);
    Exit;
  B515:
    D.ResultWord(23);
    D.ResultWord(0);
    PC := 521;
    D.Invoke(D.Target(2),8);
    Exit;
  B521:
    v1 := D.Pool()+14;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(79);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 532;
    D.Invoke(D.Target(2),5);
    Exit;
  B532:
    D.ResultWord(2);
    D.ResultWord(0);
    PC := 537;
    D.Invoke(D.Target(2),8);
    Exit;
  B537:
    D.Words[D.Global(5)] := 2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B540, B564, B570, B581, B586, B592, B594, B595, B603, B609, B614, B658, B661, B698, B701, B709, B729, B737, B738, B748, B752, B760, B772, B782, B785, B791, B799, B805, B813, B815, B821, B832, B837, B853, B867, B878;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19: LongInt;
  begin
    case PC of
      540: goto B540;
      564: goto B564;
      570: goto B570;
      581: goto B581;
      586: goto B586;
      592: goto B592;
      594: goto B594;
      595: goto B595;
      603: goto B603;
      609: goto B609;
      614: goto B614;
      658: goto B658;
      661: goto B661;
      698: goto B698;
      701: goto B701;
      709: goto B709;
      729: goto B729;
      737: goto B737;
      738: goto B738;
      748: goto B748;
      752: goto B752;
      760: goto B760;
      772: goto B772;
      782: goto B782;
      785: goto B785;
      791: goto B791;
      799: goto B799;
      805: goto B805;
      813: goto B813;
      815: goto B815;
      821: goto B821;
      832: goto B832;
      837: goto B837;
      853: goto B853;
      867: goto B867;
      878: goto B878;
    else D.Trap('invalid continuation') end;
  B540:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := 63+1;
    v5 := D.Reserve(v4);
    D.Words[D.Check(D.Frame^+5)] := v5;
    D.CopyWords(v5,v3,v4);
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := 63+1;
    v8 := D.Reserve(v7);
    D.Words[D.Check(D.Frame^+4)] := v8;
    D.CopyWords(v8,v6,v7);
    v9 := D.Reserve(19);
    D.Words[D.Check(D.Frame^+10)] := v9;
    v10 := D.Words[D.Global(5)];
    v11 := Ord(v10 >= 18);
    if v11=0 then begin D.Step(595); goto B595 end else begin D.Step(564); goto B564 end;
  B564:
    D.ResultWord(22);
    D.ResultWord(0);
    PC := 570;
    D.Invoke(D.Target(2),8);
    Exit;
  B570:
    v1 := D.Pool()+34;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(28);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 581;
    D.Invoke(D.Target(2),5);
    Exit;
  B581:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    PC := 586;
    D.Invoke(D.Target(3),1);
    Exit;
  B586:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <> 32);
    if v2=0 then begin D.Step(594); goto B594 end else begin D.Step(592); goto B592 end;
  B592:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B594:
    PC := 595;
    D.Enter(9,D.Frame^);
    Exit;
  B595:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+42;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(698); goto B698 end else begin D.Step(603); goto B603 end;
  B603:
    v1 := D.Words[D.Global(10)];
    v2 := Ord(v1 = 20);
    if v2=0 then begin D.Step(661); goto B661 end else begin D.Step(609); goto B609 end;
  B609:
    D.Words[D.Check(D.Frame^+7)] := 0;
    D.Words[D.Check(D.Frame^+11)] := 18;
    begin D.Step(614); goto B614 end;
  B614:
    v1 := D.Words[D.Global(8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>19) then D.Trap('range');
    v3 := LongInt(Cardinal(v2) shl (7 and 31));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Global(8)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := LongInt(Int64(v6) + (1));
    if (v7<0) or (v7>19) then D.Trap('range');
    v8 := LongInt(Cardinal(v7) shl (7 and 31));
    v9 := LongInt(Int64(v5) + (v8));
    D.ForwardWords(v4,v9,128);
    v10 := D.Words[D.Global(9)];
    v11 := D.Words[D.Check(D.Frame^+7)];
    if (v11<0) or (v11>20) then D.Trap('range');
    v12 := D.Words[D.Global(9)];
    v13 := D.Words[D.Check(D.Frame^+7)];
    v14 := LongInt(Int64(v13) + (1));
    if (v14<0) or (v14>20) then D.Trap('range');
    v15 := D.Bytes[D.ByteIndex(v12,v14)];
    D.Bytes[D.ByteIndex(v10,v11)] := Byte(v15);
    v16 := D.Words[D.Check(D.Frame^+7)];
    v17 := LongInt(Int64(v16) + (1));
    D.Words[D.Check(D.Frame^+7)] := v17;
    v18 := D.Words[D.Check(D.Frame^+11)];
    v19 := Ord(v17 > v18);
    if v19=0 then begin D.Step(614); goto B614 end else begin D.Step(658); goto B658 end;
  B658:
    v1 := D.Global(10);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(661); goto B661 end;
  B661:
    v1 := D.Words[D.Global(8)];
    v2 := D.Words[D.Global(10)];
    if (v2<0) or (v2>19) then D.Trap('range');
    v3 := LongInt(Cardinal(v2) shl (7 and 31));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.ForwardWords(v4,v5,64);
    v6 := D.Words[D.Global(8)];
    v7 := D.Words[D.Global(10)];
    if (v7<0) or (v7>19) then D.Trap('range');
    v8 := LongInt(Cardinal(v7) shl (7 and 31));
    v9 := LongInt(Int64(v6) + (v8));
    v10 := D.Check(Int64(v9)+64);
    v11 := D.Words[D.Check(D.Frame^+4)];
    D.ForwardWords(v10,v11,64);
    v12 := D.Words[D.Global(9)];
    v13 := D.Words[D.Global(10)];
    if (v13<0) or (v13>20) then D.Trap('range');
    D.Bytes[D.ByteIndex(v12,v13)] := Byte(32);
    v14 := D.Global(10);
    Inc(D.Words[D.Check(v14)],1);
    begin D.Step(698); goto B698 end;
  B698:
    v1 := D.Words[D.Global(7)];
    if v1=0 then begin D.Step(752); goto B752 end else begin D.Step(701); goto B701 end;
  B701:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+43;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(752); goto B752 end else begin D.Step(709); goto B709 end;
  B709:
    v1 := D.Words[D.Global(6)];
    v2 := D.Pool()+44;
    v3 := D.Reserve(2);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(9);
    D.SaveValues();
    D.Store(v3);
    v4 := D.Take();
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+1)] := v6;
    D.RestoreValues(v4);
    D.ResultWord(1);
    PC := 729;
    D.Invoke(D.Target(6),40);
    Exit;
  B729:
    D.Release(2);
    v1 := D.ExternalWord(D.Target(6),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(752); goto B752 end else begin D.Step(737); goto B737 end;
  B737:
    PC := 738;
    D.Enter(1,D.Frame^);
    Exit;
  B738:
    v1 := D.Pool()+47;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(12);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 748;
    D.Invoke(D.Target(2),5);
    Exit;
  B748:
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B752:
    v1 := D.Global(4);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(5)];
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 760;
    D.Invoke(D.Target(2),8);
    Exit;
  B760:
    v1 := D.Pool()+51;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 772;
    D.Invoke(D.Target(2),5);
    Exit;
  B772:
    D.Release(1);
    D.Words[D.Check(D.Frame^+7)] := 0;
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(255);
    PC := 782;
    D.Invoke(D.Target(5),1);
    Exit;
  B782:
    v1 := D.Argument();
    v2 := LongInt(Int64(v1) + (3));
    D.Words[D.Check(D.Frame^+8)] := v2;
    begin D.Step(785); goto B785 end;
  B785:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <= 255);
    if v2=0 then begin D.Step(878); goto B878 end else begin D.Step(791); goto B791 end;
  B791:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    if v3=0 then begin D.Step(878); goto B878 end else begin D.Step(799); goto B799 end;
  B799:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 >= 76);
    if v2=0 then begin D.Step(815); goto B815 end else begin D.Step(805); goto B805 end;
  B805:
    v1 := D.Global(5);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(5)];
    D.ResultWord(v2);
    D.ResultWord(2);
    PC := 813;
    D.Invoke(D.Target(2),8);
    Exit;
  B813:
    D.Words[D.Check(D.Frame^+8)] := 2;
    begin D.Step(815); goto B815 end;
  B815:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(255);
    PC := 821;
    D.Invoke(D.Target(5),1);
    Exit;
  B821:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := LongInt(Int64(v2) - (v1));
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := LongInt(Int64(76) - (v4));
    v6 := Ord(v3 > v5);
    if v6=0 then begin D.Step(837); goto B837 end else begin D.Step(832); goto B832 end;
  B832:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(76) - (v1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    begin D.Step(837); goto B837 end;
  B837:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 75;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v3);
    D.ResultWord(255);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 853;
    D.Invoke(D.Target(5),10);
    Exit;
  B853:
    D.Release(2);
    v1 := D.Pool()+53;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 867;
    D.Invoke(D.Target(2),5);
    Exit;
  B867:
    D.Release(1);
    v1 := D.Check(D.Frame^+7);
    v2 := D.Words[D.Check(D.Frame^+9)];
    Inc(D.Words[D.Check(v1)],v2);
    D.Words[D.Check(D.Frame^+8)] := 76;
    begin D.Step(785); goto B785 end;
  B878:
    v1 := D.Global(5);
    Inc(D.Words[D.Check(v1)],1);
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B883, B919;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18: LongInt;
  begin
    case PC of
      883: goto B883;
      919: goto B919;
    else D.Trap('invalid continuation') end;
  B883:
    D.Reserve(4);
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
    v7 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+6)] := v7;
    v8 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+7)] := v8;
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := D.Words[D.Check(D.Frame^+4)];
    if (v11<0) or (v11>255) then D.Trap('range');
    v12 := LongInt(Int64(v11) + (4));
    v13 := SarLongInt(v12,2 and 31);
    D.ForwardWords(v9,v10,v13);
    v14 := D.Words[D.Check(D.Frame^+7)];
    v15 := D.Pool()+54;
    v16 := D.Words[D.Check(Int64(v15)+0)];
    D.Words[D.Check(Int64(v14)+0)] := v16;
    v17 := D.Words[D.Check(D.Frame^+6)];
    v18 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v17);
    D.ResultWord(v18);
    PC := 919;
    D.Enter(10,D.Frame^);
    Exit;
  B919:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B920, B931;
  var v1, v2: LongInt;
  begin
    case PC of
      920: goto B920;
      931: goto B931;
    else D.Trap('invalid continuation') end;
  B920:
    v1 := D.Pool()+55;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(37);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 931;
    D.Invoke(D.Target(2),5);
    Exit;
  B931:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B932, B943, B960, B966;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      932: goto B932;
      943: goto B943;
      960: goto B960;
      966: goto B966;
    else D.Trap('invalid continuation') end;
  B932:
    D.Reserve(2);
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
    v7 := D.Words[D.Global(14)];
    if v7=0 then begin D.Step(966); goto B966 end else begin D.Step(943); goto B943 end;
  B943:
    v1 := D.Words[D.Global(12)];
    v2 := D.Pool()+77;
    v3 := D.Reserve(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    D.SaveValues();
    D.Store(v3);
    v4 := D.Take();
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    D.RestoreValues(v4);
    D.ResultWord(0);
    PC := 960;
    D.Invoke(D.Target(6),40);
    Exit;
  B960:
    D.Release(1);
    v1 := D.ExternalWord(D.Target(6),8);
    D.Words[D.Global(14)] := v1;
    begin D.Step(966); goto B966 end;
  B966:
    v1 := D.Words[D.Global(14)];
    v2 := Ord(v1=0);
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B969, B986, B994, B1005, B1006, B1028, B1039, B1044, B1055, B1069, B1071, B1073, B1078, B1080, B1085, B1094, B1103, B1112, B1115, B1119, B1123, B1128, B1139, B1140, B1145, B1151, B1162, B1163, B1164, B1167;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      969: goto B969;
      986: goto B986;
      994: goto B994;
      1005: goto B1005;
      1006: goto B1006;
      1028: goto B1028;
      1039: goto B1039;
      1044: goto B1044;
      1055: goto B1055;
      1069: goto B1069;
      1071: goto B1071;
      1073: goto B1073;
      1078: goto B1078;
      1080: goto B1080;
      1085: goto B1085;
      1094: goto B1094;
      1103: goto B1103;
      1112: goto B1112;
      1115: goto B1115;
      1119: goto B1119;
      1123: goto B1123;
      1128: goto B1128;
      1139: goto B1139;
      1140: goto B1140;
      1145: goto B1145;
      1151: goto B1151;
      1162: goto B1162;
      1163: goto B1163;
      1164: goto B1164;
      1167: goto B1167;
    else D.Trap('invalid continuation') end;
  B969:
    D.Reserve(2);
    v1 := D.Global(12);
    D.Store(v1);
    v2 := D.Pool()+65;
    v3 := D.Pool()+79;
    D.ResultWord(v2);
    D.ResultWord(9);
    D.ResultWord(v3);
    D.ResultWord(1);
    D.ResultWord(0);
    PC := 986;
    D.Invoke(D.Target(6),2);
    Exit;
  B986:
    D.Release(1);
    v1 := D.ExternalWord(D.Target(6),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1006); goto B1006 end else begin D.Step(994); goto B994 end;
  B994:
    v1 := D.Pool()+80;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(21);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1005;
    D.Invoke(D.Target(2),5);
    Exit;
  B1005:
    D.ReturnFrame();
    Exit;
  B1006:
    v1 := D.Words[D.Global(12)];
    v2 := D.Pool()+86;
    v3 := D.Reserve(2);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(8);
    D.SaveValues();
    D.Store(v3);
    v4 := D.Take();
    v5 := D.Pool()+68;
    D.Words[D.Check(Int64(v4)+0)] := v5;
    v6 := D.Words[D.Global(13)];
    D.Words[D.Check(Int64(v4)+1)] := v6;
    D.RestoreValues(v4);
    D.ResultWord(1);
    PC := 1028;
    D.Invoke(D.Target(6),40);
    Exit;
  B1028:
    D.Release(2);
    v1 := D.ExternalWord(D.Target(6),8);
    D.Words[D.Global(14)] := v1;
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 19;
    begin D.Step(1039); goto B1039 end;
  B1039:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(10)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(1073); goto B1073 end else begin D.Step(1044); goto B1044 end;
  B1044:
    v1 := D.Words[D.Global(8)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>19) then D.Trap('range');
    v3 := LongInt(Cardinal(v2) shl (7 and 31));
    v4 := LongInt(Int64(v1) + (v3));
    D.ResultWord(v4);
    D.ResultWord(255);
    PC := 1055;
    D.Enter(13,D.Frame^);
    Exit;
  B1055:
    v1 := D.Argument();
    v2 := D.Words[D.Global(8)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>19) then D.Trap('range');
    v4 := LongInt(Cardinal(v3) shl (7 and 31));
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Check(Int64(v5)+64);
    D.ResultWord(v6);
    D.ResultWord(255);
    PC := 1069;
    D.Enter(13,D.Frame^);
    Exit;
  B1069:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1094); goto B1094 end else begin D.Step(1071); goto B1071 end;
  B1071:
    begin D.Step(1094); goto B1094 end;
  B1073:
    v1 := D.Pool()+89;
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 1078;
    D.Enter(13,D.Frame^);
    Exit;
  B1078:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(1085); goto B1085 end end else begin D.Step(1080); goto B1080 end;
  B1080:
    v1 := D.Pool()+90;
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 1085;
    D.Enter(13,D.Frame^);
    Exit;
  B1085:
    v1 := D.Argument();
    v2 := D.Words[D.Global(9)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>20) then D.Trap('range');
    D.Bytes[D.ByteIndex(v2,v3)] := Byte(32);
    begin D.Step(1094); goto B1094 end;
  B1094:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1039); goto B1039 end else begin D.Step(1103); goto B1103 end;
  B1103:
    v1 := D.Words[D.Global(9)];
    D.Bytes[D.ByteIndex(v1,20)] := Byte(0);
    v2 := D.Words[D.Global(9)];
    D.ResultWord(v2);
    D.ResultWord(20);
    PC := 1112;
    D.Enter(13,D.Frame^);
    Exit;
  B1112:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1119); goto B1119 end else begin D.Step(1115); goto B1115 end;
  B1115:
    v1 := D.Token(0,13);
    D.ResultWord(v1);
    PC := 1119;
    D.Enter(7,D.Frame^);
    Exit;
  B1119:
    v1 := D.Words[D.Global(14)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1140); goto B1140 end else begin D.Step(1123); goto B1123 end;
  B1123:
    v1 := D.Global(12);
    D.ResultWord(v1);
    PC := 1128;
    D.Invoke(D.Target(6),4);
    Exit;
  B1128:
    v1 := D.Pool()+91;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(20);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1139;
    D.Invoke(D.Target(2),5);
    Exit;
  B1139:
    D.ReturnFrame();
    Exit;
  B1140:
    v1 := D.Global(12);
    D.ResultWord(v1);
    PC := 1145;
    D.Invoke(D.Target(6),3);
    Exit;
  B1145:
    v1 := D.ExternalWord(D.Target(6),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1163); goto B1163 end else begin D.Step(1151); goto B1151 end;
  B1151:
    v1 := D.Pool()+97;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(20);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1162;
    D.Invoke(D.Target(2),5);
    Exit;
  B1162:
    D.ReturnFrame();
    Exit;
  B1163:
    PC := 1164;
    D.Enter(1,D.Frame^);
    Exit;
  B1164:
    D.Finished^ := True;
    Exit;
  B1167:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B1168, B1173, B1174, B1185, B1189;
  var v1, v2: LongInt;
  begin
    case PC of
      1168: goto B1168;
      1173: goto B1173;
      1174: goto B1174;
      1185: goto B1185;
      1189: goto B1189;
    else D.Trap('invalid continuation') end;
  B1168:
    v1 := D.Global(12);
    D.ResultWord(v1);
    PC := 1173;
    D.Invoke(D.Target(6),3);
    Exit;
  B1173:
    PC := 1174;
    D.Enter(1,D.Frame^);
    Exit;
  B1174:
    v1 := D.Pool()+103;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(24);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1185;
    D.Invoke(D.Target(2),5);
    Exit;
  B1185:
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B1189:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B1190, B1209, B1215, B1216, B1224, B1237, B1241, B1247, B1249, B1251, B1259, B1265, B1267, B1270, B1275, B1290, B1296, B1298, B1315, B1321, B1323, B1338, B1342, B1351, B1359, B1365, B1371, B1374, B1376, B1378, B1383, B1404, B1408, B1413, B1417, B1425, B1431, B1437, B1442, B1448, B1450, B1452, B1456, B1460, B1462, B1464, B1472, B1484, B1490, B1492, B1500, B1505, B1511, B1513, B1518, B1525, B1531, B1532, B1543, B1547;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      1190: goto B1190;
      1209: goto B1209;
      1215: goto B1215;
      1216: goto B1216;
      1224: goto B1224;
      1237: goto B1237;
      1241: goto B1241;
      1247: goto B1247;
      1249: goto B1249;
      1251: goto B1251;
      1259: goto B1259;
      1265: goto B1265;
      1267: goto B1267;
      1270: goto B1270;
      1275: goto B1275;
      1290: goto B1290;
      1296: goto B1296;
      1298: goto B1298;
      1315: goto B1315;
      1321: goto B1321;
      1323: goto B1323;
      1338: goto B1338;
      1342: goto B1342;
      1351: goto B1351;
      1359: goto B1359;
      1365: goto B1365;
      1371: goto B1371;
      1374: goto B1374;
      1376: goto B1376;
      1378: goto B1378;
      1383: goto B1383;
      1404: goto B1404;
      1408: goto B1408;
      1413: goto B1413;
      1417: goto B1417;
      1425: goto B1425;
      1431: goto B1431;
      1437: goto B1437;
      1442: goto B1442;
      1448: goto B1448;
      1450: goto B1450;
      1452: goto B1452;
      1456: goto B1456;
      1460: goto B1460;
      1462: goto B1462;
      1464: goto B1464;
      1472: goto B1472;
      1484: goto B1484;
      1490: goto B1490;
      1492: goto B1492;
      1500: goto B1500;
      1505: goto B1505;
      1511: goto B1511;
      1513: goto B1513;
      1518: goto B1518;
      1525: goto B1525;
      1531: goto B1531;
      1532: goto B1532;
      1543: goto B1543;
      1547: goto B1547;
    else D.Trap('invalid continuation') end;
  B1190:
    D.Reserve(4);
    v1 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Global(12);
    v3 := D.Pool()+65;
    v4 := D.Pool()+110;
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(9);
    D.ResultWord(v4);
    D.ResultWord(1);
    PC := 1209;
    D.Invoke(D.Target(6),1);
    Exit;
  B1209:
    v1 := D.ExternalWord(D.Target(6),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1216); goto B1216 end else begin D.Step(1215); goto B1215 end;
  B1215:
    D.ReturnFrame();
    Exit;
  B1216:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(255);
    D.ResultWord(0);
    PC := 1224;
    D.Invoke(D.Target(6),38);
    Exit;
  B1224:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+68;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := D.ExternalWord(D.Target(6),8);
    v7 := Ord(v6=0);
    if v7<>0 then begin D.ResultWord(1); begin D.Step(1247); goto B1247 end end else begin D.Step(1237); goto B1237 end;
  B1237:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1251); goto B1251 end else begin D.Step(1241); goto B1241 end;
  B1241:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+111;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 <> v4);
    D.ResultWord(v5);
    begin D.Step(1247); goto B1247 end;
  B1247:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1251); goto B1251 end else begin D.Step(1249); goto B1249 end;
  B1249:
    PC := 1251;
    D.Enter(16,D.Frame^);
    Exit;
  B1251:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Global(13)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(255);
    D.ResultWord(0);
    PC := 1259;
    D.Invoke(D.Target(6),38);
    Exit;
  B1259:
    v1 := D.ExternalWord(D.Target(6),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1267); goto B1267 end else begin D.Step(1265); goto B1265 end;
  B1265:
    PC := 1267;
    D.Enter(16,D.Frame^);
    Exit;
  B1267:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=0 then begin D.Step(1404); goto B1404 end else begin D.Step(1270); goto B1270 end;
  B1270:
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 19;
    begin D.Step(1275); goto B1275 end;
  B1275:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Global(8)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    if (v3<0) or (v3>19) then D.Trap('range');
    v4 := LongInt(Cardinal(v3) shl (7 and 31));
    v5 := LongInt(Int64(v2) + (v4));
    D.ResultWord(v1);
    D.ResultWord(v5);
    D.ResultWord(255);
    D.ResultWord(0);
    PC := 1290;
    D.Invoke(D.Target(6),38);
    Exit;
  B1290:
    v1 := D.ExternalWord(D.Target(6),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1298); goto B1298 end else begin D.Step(1296); goto B1296 end;
  B1296:
    PC := 1298;
    D.Enter(16,D.Frame^);
    Exit;
  B1298:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Global(8)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    if (v3<0) or (v3>19) then D.Trap('range');
    v4 := LongInt(Cardinal(v3) shl (7 and 31));
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Check(Int64(v5)+64);
    D.ResultWord(v1);
    D.ResultWord(v6);
    D.ResultWord(255);
    D.ResultWord(0);
    PC := 1315;
    D.Invoke(D.Target(6),38);
    Exit;
  B1315:
    v1 := D.ExternalWord(D.Target(6),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1323); goto B1323 end else begin D.Step(1321); goto B1321 end;
  B1321:
    PC := 1323;
    D.Enter(16,D.Frame^);
    Exit;
  B1323:
    v1 := D.Words[D.Global(8)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>19) then D.Trap('range');
    v3 := LongInt(Cardinal(v2) shl (7 and 31));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Pool()+114;
    D.CompareText(v4,v5,v6,v7);
    v8 := Ord(v6 <> v7);
    if v8=0 then begin D.Step(1342); goto B1342 end else begin D.Step(1338); goto B1338 end;
  B1338:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Global(10)] := v2;
    begin D.Step(1342); goto B1342 end;
  B1342:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1275); goto B1275 end else begin D.Step(1351); goto B1351 end;
  B1351:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(255);
    D.ResultWord(0);
    PC := 1359;
    D.Invoke(D.Target(6),38);
    Exit;
  B1359:
    v1 := D.ExternalWord(D.Target(6),8);
    v2 := Ord(v1=0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1374); goto B1374 end end else begin D.Step(1365); goto B1365 end;
  B1365:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(255);
    PC := 1371;
    D.Invoke(D.Target(5),1);
    Exit;
  B1371:
    v1 := D.Argument();
    v2 := Ord(v1 <> 20);
    D.ResultWord(v2);
    begin D.Step(1374); goto B1374 end;
  B1374:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1378); goto B1378 end else begin D.Step(1376); goto B1376 end;
  B1376:
    PC := 1378;
    D.Enter(16,D.Frame^);
    Exit;
  B1378:
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 19;
    begin D.Step(1383); goto B1383 end;
  B1383:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>20) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    if (v4<0) or (v4>255) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v3,v4)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v5);
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := LongInt(Int64(v6) + (1));
    D.Words[D.Check(D.Frame^+5)] := v7;
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := Ord(v7 > v8);
    if v9=0 then begin D.Step(1383); goto B1383 end else begin D.Step(1404); goto B1404 end;
  B1404:
    v1 := D.Words[D.Global(12)];
    D.ResultWord(v1);
    PC := 1408;
    D.Invoke(D.Target(6),17);
    Exit;
  B1408:
    D.SaveValues();
    v1 := D.Words[D.Global(12)];
    D.ResultWord(v1);
    PC := 1413;
    D.Invoke(D.Target(6),18);
    Exit;
  B1413:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := Ord(v3 < v2);
    if v4=0 then begin D.Step(1464); goto B1464 end else begin D.Step(1417); goto B1417 end;
  B1417:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(255);
    D.ResultWord(0);
    PC := 1425;
    D.Invoke(D.Target(6),38);
    Exit;
  B1425:
    v1 := D.ExternalWord(D.Target(6),8);
    v2 := Ord(v1=0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1448); goto B1448 end end else begin D.Step(1431); goto B1431 end;
  B1431:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(255);
    PC := 1437;
    D.Invoke(D.Target(5),1);
    Exit;
  B1437:
    v1 := D.Argument();
    v2 := Ord(v1 > 79);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1448); goto B1448 end end else begin D.Step(1442); goto B1442 end;
  B1442:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+115;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    D.ResultWord(v5);
    begin D.Step(1448); goto B1448 end;
  B1448:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1452); goto B1452 end else begin D.Step(1450); goto B1450 end;
  B1450:
    PC := 1452;
    D.Enter(16,D.Frame^);
    Exit;
  B1452:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(255);
    PC := 1456;
    D.Enter(4,D.Frame^);
    Exit;
  B1456:
    v1 := D.Argument();
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(1404); goto B1404 end else begin D.Step(1460); goto B1460 end;
  B1460:
    PC := 1462;
    D.Enter(16,D.Frame^);
    Exit;
  B1462:
    begin D.Step(1404); goto B1404 end;
  B1464:
    v1 := D.Words[D.Global(13)];
    v2 := D.Pool()+116;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(1513); goto B1513 end else begin D.Step(1472); goto B1472 end;
  B1472:
    v1 := D.Global(6);
    v2 := D.Words[D.Global(13)];
    v3 := D.Pool()+117;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(255);
    D.ResultWord(v3);
    D.ResultWord(2);
    PC := 1484;
    D.Invoke(D.Target(6),1);
    Exit;
  B1484:
    v1 := D.ExternalWord(D.Target(6),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1492); goto B1492 end else begin D.Step(1490); goto B1490 end;
  B1490:
    PC := 1492;
    D.Enter(16,D.Frame^);
    Exit;
  B1492:
    D.Words[D.Global(7)] := 1;
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Global(6)];
    D.ResultWord(v2);
    PC := 1500;
    D.Invoke(D.Target(6),18);
    Exit;
  B1500:
    v1 := D.Argument();
    D.RestoreValues(v1);
    D.ResultWord(0);
    PC := 1505;
    D.Invoke(D.Target(6),16);
    Exit;
  B1505:
    v1 := D.ExternalWord(D.Target(6),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1513); goto B1513 end else begin D.Step(1511); goto B1511 end;
  B1511:
    PC := 1513;
    D.Enter(16,D.Frame^);
    Exit;
  B1513:
    v1 := D.Global(12);
    D.ResultWord(v1);
    PC := 1518;
    D.Invoke(D.Target(6),3);
    Exit;
  B1518:
    v1 := D.Pool()+65;
    D.ResultWord(v1);
    D.ResultWord(9);
    PC := 1525;
    D.Invoke(D.Target(6),7);
    Exit;
  B1525:
    v1 := D.ExternalWord(D.Target(6),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1547); goto B1547 end else begin D.Step(1531); goto B1531 end;
  B1531:
    PC := 1532;
    D.Enter(1,D.Frame^);
    Exit;
  B1532:
    v1 := D.Pool()+118;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(21);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1543;
    D.Invoke(D.Target(2),5);
    Exit;
  B1543:
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B1547:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B1548, B1555, B1560, B1564, B1589, B1599, B1600, B1603, B1604, B1612, B1621, B1632, B1647, B1654, B1691, B1693, B1702, B1704, B1712, B1718, B1720, B1731, B1736, B1747, B1752, B1763, B1768, B1779, B1784, B1795, B1800, B1811, B1816, B1827, B1832, B1843, B1848, B1859, B1862, B1870, B1895, B1906, B1916, B1926, B1928, B1929, B1932, B1940, B1941, B1944, B1952, B1956, B1961, B1971, B1974, B1982, B1986, B1990, B1991, B2001, B2004, B2010, B2024, B2037, B2050, B2061, B2063, B2085, B2087, B2097, B2100, B2106, B2112, B2123, B2126, B2130, B2134, B2144, B2147, B2159, B2164, B2170, B2176, B2178, B2192, B2194, B2199, B2224, B2235, B2241, B2244, B2245, B2246, B2252, B2254, B2266;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      1548: goto B1548;
      1555: goto B1555;
      1560: goto B1560;
      1564: goto B1564;
      1589: goto B1589;
      1599: goto B1599;
      1600: goto B1600;
      1603: goto B1603;
      1604: goto B1604;
      1612: goto B1612;
      1621: goto B1621;
      1632: goto B1632;
      1647: goto B1647;
      1654: goto B1654;
      1691: goto B1691;
      1693: goto B1693;
      1702: goto B1702;
      1704: goto B1704;
      1712: goto B1712;
      1718: goto B1718;
      1720: goto B1720;
      1731: goto B1731;
      1736: goto B1736;
      1747: goto B1747;
      1752: goto B1752;
      1763: goto B1763;
      1768: goto B1768;
      1779: goto B1779;
      1784: goto B1784;
      1795: goto B1795;
      1800: goto B1800;
      1811: goto B1811;
      1816: goto B1816;
      1827: goto B1827;
      1832: goto B1832;
      1843: goto B1843;
      1848: goto B1848;
      1859: goto B1859;
      1862: goto B1862;
      1870: goto B1870;
      1895: goto B1895;
      1906: goto B1906;
      1916: goto B1916;
      1926: goto B1926;
      1928: goto B1928;
      1929: goto B1929;
      1932: goto B1932;
      1940: goto B1940;
      1941: goto B1941;
      1944: goto B1944;
      1952: goto B1952;
      1956: goto B1956;
      1961: goto B1961;
      1971: goto B1971;
      1974: goto B1974;
      1982: goto B1982;
      1986: goto B1986;
      1990: goto B1990;
      1991: goto B1991;
      2001: goto B2001;
      2004: goto B2004;
      2010: goto B2010;
      2024: goto B2024;
      2037: goto B2037;
      2050: goto B2050;
      2061: goto B2061;
      2063: goto B2063;
      2085: goto B2085;
      2087: goto B2087;
      2097: goto B2097;
      2100: goto B2100;
      2106: goto B2106;
      2112: goto B2112;
      2123: goto B2123;
      2126: goto B2126;
      2130: goto B2130;
      2134: goto B2134;
      2144: goto B2144;
      2147: goto B2147;
      2159: goto B2159;
      2164: goto B2164;
      2170: goto B2170;
      2176: goto B2176;
      2178: goto B2178;
      2192: goto B2192;
      2194: goto B2194;
      2199: goto B2199;
      2224: goto B2224;
      2235: goto B2235;
      2241: goto B2241;
      2244: goto B2244;
      2245: goto B2245;
      2246: goto B2246;
      2252: goto B2252;
      2254: goto B2254;
      2266: goto B2266;
    else D.Trap('invalid continuation') end;
  B1548:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+8)] := v2;
    begin D.Step(1555); goto B1555 end;
  B1555:
    D.ResultWord(1);
    D.ResultWord(0);
    PC := 1560;
    D.Invoke(D.Target(2),8);
    Exit;
  B1560:
    D.ResultWord(0);
    PC := 1564;
    D.Invoke(D.Target(2),13);
    Exit;
  B1564:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+124;
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Reserve(2);
    v5 := D.Pool()+125;
    D.Words[D.Check(Int64(v4)+1)] := v5;
    D.Words[D.Check(Int64(v4)+0)] := 5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Global(3)];
    v8 := -(1);
    D.ResultWord(v6);
    D.ResultWord(255);
    D.ResultWord(v7);
    D.ResultWord(2147483520);
    D.ResultWord(v8);
    PC := 1589;
    D.Invoke(D.Target(4),1);
    Exit;
  B1589:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+127;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(1603); goto B1603 end else begin D.Step(1599); goto B1599 end;
  B1599:
    PC := 1600;
    D.Enter(1,D.Frame^);
    Exit;
  B1600:
    D.Finished^ := True;
    Exit;
  B1603:
    PC := 1604;
    D.Enter(9,D.Frame^);
    Exit;
  B1604:
    D.Words[D.Global(4)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(255);
    PC := 1612;
    D.Invoke(D.Target(5),1);
    Exit;
  B1612:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Pool()+128;
    D.CompareText(v2,v3,v4,v5);
    v6 := Ord(v4 = v5);
    if v6=0 then begin D.Step(1704); goto B1704 end else begin D.Step(1621); goto B1621 end;
  B1621:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Global(10)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(1555); goto B1555 end else begin D.Step(1632); goto B1632 end;
  B1632:
    v1 := D.Words[D.Global(8)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>19) then D.Trap('range');
    v3 := LongInt(Cardinal(v2) shl (7 and 31));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Pool()+129;
    D.CompareText(v4,v5,v6,v7);
    v8 := Ord(v6 <> v7);
    if v8=0 then begin D.Step(1693); goto B1693 end else begin D.Step(1647); goto B1647 end;
  B1647:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (2));
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1654;
    D.Invoke(D.Target(2),8);
    Exit;
  B1654:
    v1 := D.Pool()+130;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(9)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    if (v4<0) or (v4>20) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v3,v4)];
    D.Store(v5);
    v6 := D.Words[D.Global(8)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    if (v7<0) or (v7>19) then D.Trap('range');
    v8 := LongInt(Cardinal(v7) shl (7 and 31));
    v9 := LongInt(Int64(v6) + (v8));
    D.Store(v9);
    v10 := D.Words[D.Global(8)];
    v11 := D.Words[D.Check(D.Frame^+5)];
    if (v11<0) or (v11>19) then D.Trap('range');
    v12 := LongInt(Cardinal(v11) shl (7 and 31));
    v13 := LongInt(Int64(v10) + (v12));
    v14 := D.Check(Int64(v13)+64);
    D.Store(v14);
    D.ResultWord(v1);
    D.ResultWord(9);
    D.ResultWord(v2);
    D.ResultWord(2);
    PC := 1691;
    D.Invoke(D.Target(2),5);
    Exit;
  B1691:
    D.Release(3);
    begin D.Step(1693); goto B1693 end;
  B1693:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1632); goto B1632 end else begin D.Step(1702); goto B1702 end;
  B1702:
    begin D.Step(1555); goto B1555 end;
  B1704:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+133;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(1718); goto B1718 end end else begin D.Step(1712); goto B1712 end;
  B1712:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+134;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    D.ResultWord(v5);
    begin D.Step(1718); goto B1718 end;
  B1718:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1862); goto B1862 end else begin D.Step(1720); goto B1720 end;
  B1720:
    v1 := D.Pool()+135;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(37);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1731;
    D.Invoke(D.Target(2),5);
    Exit;
  B1731:
    D.ResultWord(4);
    D.ResultWord(0);
    PC := 1736;
    D.Invoke(D.Target(2),8);
    Exit;
  B1736:
    v1 := D.Pool()+145;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(50);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1747;
    D.Invoke(D.Target(2),5);
    Exit;
  B1747:
    D.ResultWord(5);
    D.ResultWord(0);
    PC := 1752;
    D.Invoke(D.Target(2),8);
    Exit;
  B1752:
    v1 := D.Pool()+158;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(43);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1763;
    D.Invoke(D.Target(2),5);
    Exit;
  B1763:
    D.ResultWord(6);
    D.ResultWord(0);
    PC := 1768;
    D.Invoke(D.Target(2),8);
    Exit;
  B1768:
    v1 := D.Pool()+169;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(37);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1779;
    D.Invoke(D.Target(2),5);
    Exit;
  B1779:
    D.ResultWord(7);
    D.ResultWord(0);
    PC := 1784;
    D.Invoke(D.Target(2),8);
    Exit;
  B1784:
    v1 := D.Pool()+179;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(41);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1795;
    D.Invoke(D.Target(2),5);
    Exit;
  B1795:
    D.ResultWord(8);
    D.ResultWord(0);
    PC := 1800;
    D.Invoke(D.Target(2),8);
    Exit;
  B1800:
    v1 := D.Pool()+190;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(41);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1811;
    D.Invoke(D.Target(2),5);
    Exit;
  B1811:
    D.ResultWord(9);
    D.ResultWord(0);
    PC := 1816;
    D.Invoke(D.Target(2),8);
    Exit;
  B1816:
    v1 := D.Pool()+201;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(46);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1827;
    D.Invoke(D.Target(2),5);
    Exit;
  B1827:
    D.ResultWord(10);
    D.ResultWord(0);
    PC := 1832;
    D.Invoke(D.Target(2),8);
    Exit;
  B1832:
    v1 := D.Pool()+213;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(46);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1843;
    D.Invoke(D.Target(2),5);
    Exit;
  B1843:
    D.ResultWord(11);
    D.ResultWord(0);
    PC := 1848;
    D.Invoke(D.Target(2),8);
    Exit;
  B1848:
    v1 := D.Pool()+225;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(40);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1859;
    D.Invoke(D.Target(2),5);
    Exit;
  B1859:
    begin D.Step(1555); goto B1555 end;
  B1862:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+236;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(1932); goto B1932 end else begin D.Step(1870); goto B1870 end;
  B1870:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+237;
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Reserve(2);
    v5 := D.Pool()+238;
    D.Words[D.Check(Int64(v4)+1)] := v5;
    D.Words[D.Check(Int64(v4)+0)] := 7;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Global(3)];
    v8 := -(1);
    D.ResultWord(v6);
    D.ResultWord(255);
    D.ResultWord(v7);
    D.ResultWord(2147483520);
    D.ResultWord(v8);
    PC := 1895;
    D.Invoke(D.Target(4),1);
    Exit;
  B1895:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+240;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    v6 := Ord(v5=0);
    if v6=0 then begin D.Step(1928); goto B1928 end else begin D.Step(1906); goto B1906 end;
  B1906:
    v1 := D.Pool()+241;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1916;
    D.Invoke(D.Target(2),5);
    Exit;
  B1916:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+242;
    D.ResultWord(v1);
    D.ResultWord(255);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1926;
    D.Invoke(D.Target(9),3);
    Exit;
  B1926:
    begin D.Step(1870); goto B1870 end;
  B1928:
    PC := 1929;
    D.Enter(9,D.Frame^);
    Exit;
  B1929:
    begin D.Step(1555); goto B1555 end;
  B1932:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+243;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(1944); goto B1944 end else begin D.Step(1940); goto B1940 end;
  B1940:
    PC := 1941;
    D.Enter(14,D.Frame^);
    Exit;
  B1941:
    begin D.Step(1555); goto B1555 end;
  B1944:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+244;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(1974); goto B1974 end else begin D.Step(1952); goto B1952 end;
  B1952:
    v1 := D.Token(0,11);
    D.ResultWord(v1);
    PC := 1956;
    D.Enter(7,D.Frame^);
    Exit;
  B1956:
    v1 := D.Words[D.Global(4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1555); goto B1555 end else begin D.Step(1961); goto B1961 end;
  B1961:
    v1 := D.Pool()+245;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(12);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1971;
    D.Invoke(D.Target(2),5);
    Exit;
  B1971:
    begin D.Step(1555); goto B1555 end;
  B1974:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+249;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(2004); goto B2004 end else begin D.Step(1982); goto B1982 end;
  B1982:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(255);
    PC := 1986;
    D.Enter(5,D.Frame^);
    Exit;
  B1986:
    v1 := D.Argument();
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(1991); goto B1991 end else begin D.Step(1990); goto B1990 end;
  B1990:
    D.ReturnFrame();
    Exit;
  B1991:
    v1 := D.Pool()+250;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(12);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2001;
    D.Invoke(D.Target(2),5);
    Exit;
  B2001:
    begin D.Step(1555); goto B1555 end;
  B2004:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 > 2);
    if v2=0 then begin PC := 2305; Exit end else begin D.Step(2010); goto B2010 end;
  B2010:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v2) - (2));
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v3)];
    v5 := Ord(v4 = 47);
    if v5=0 then begin PC := 2305; Exit end else begin D.Step(2024); goto B2024 end;
  B2024:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v3)];
    v5 := Ord(v4 = 101);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(2061); goto B2061 end end else begin D.Step(2037); goto B2037 end;
  B2037:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v3)];
    v5 := Ord(v4 = 100);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(2061); goto B2061 end end else begin D.Step(2050); goto B2050 end;
  B2050:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v3)];
    v5 := Ord(v4 = 98);
    D.ResultWord(v5);
    begin D.Step(2061); goto B2061 end;
  B2061:
    v1 := D.Argument();
    if v1=0 then begin PC := 2305; Exit end else begin D.Step(2063); goto B2063 end;
  B2063:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v3)];
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := LongInt(Int64(v6) - (2));
    if (v7<0) or (v7>255) then D.Trap('range');
    D.Bytes[D.ByteIndex(v5,v7)] := Byte(0);
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v8);
    D.ResultWord(255);
    PC := 2085;
    D.Enter(8,D.Frame^);
    Exit;
  B2085:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2100); goto B2100 end else begin D.Step(2087); goto B2087 end;
  B2087:
    v1 := D.Pool()+254;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(14);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2097;
    D.Invoke(D.Target(2),5);
    Exit;
  B2097:
    begin D.Step(1555); goto B1555 end;
  B2100:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 98);
    if v2=0 then begin D.Step(2164); goto B2164 end else begin D.Step(2106); goto B2106 end;
  B2106:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 > 81);
    if v2=0 then begin D.Step(2126); goto B2126 end else begin D.Step(2112); goto B2112 end;
  B2112:
    v1 := D.Pool()+258;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(21);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2123;
    D.Invoke(D.Target(2),5);
    Exit;
  B2123:
    begin D.Step(1555); goto B1555 end;
  B2126:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(255);
    PC := 2130;
    D.Enter(4,D.Frame^);
    Exit;
  B2130:
    v1 := D.Argument();
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(2147); goto B2147 end else begin D.Step(2134); goto B2134 end;
  B2134:
    v1 := D.Pool()+264;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(13);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2144;
    D.Invoke(D.Target(2),5);
    Exit;
  B2144:
    begin D.Step(1555); goto B1555 end;
  B2147:
    v1 := D.Pool()+268;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(11);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 2159;
    D.Invoke(D.Target(2),5);
    Exit;
  B2159:
    D.Release(1);
    begin D.Step(1555); goto B1555 end;
  B2164:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 101);
    if v2=0 then begin D.Step(2246); goto B2246 end else begin D.Step(2170); goto B2170 end;
  B2170:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2176;
    D.Invoke(D.Target(1),5);
    Exit;
  B2176:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2194); goto B2194 end else begin D.Step(2178); goto B2178 end;
  B2178:
    v1 := D.Pool()+271;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(7);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 2192;
    D.Invoke(D.Target(2),5);
    Exit;
  B2192:
    D.Release(2);
    begin D.Step(2194); goto B2194 end;
  B2194:
    D.ResultWord(7);
    D.ResultWord(0);
    PC := 2199;
    D.Invoke(D.Target(2),8);
    Exit;
  B2199:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Pool()+273;
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Reserve(2);
    v5 := D.Pool()+274;
    D.Words[D.Check(Int64(v4)+1)] := v5;
    D.Words[D.Check(Int64(v4)+0)] := 13;
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Global(3)];
    v8 := -(1);
    D.ResultWord(v6);
    D.ResultWord(255);
    D.ResultWord(v7);
    D.ResultWord(2147483520);
    D.ResultWord(v8);
    PC := 2224;
    D.Invoke(D.Target(4),1);
    Exit;
  B2224:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Pool()+278;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(1555); goto B1555 end else begin D.Step(2235); goto B2235 end;
  B2235:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2241;
    D.Invoke(D.Target(1),6);
    Exit;
  B2241:
    PC := 2244;
    D.Invoke(D.Target(1),9);
    Exit;
  B2244:
    PC := 2245;
    D.Enter(9,D.Frame^);
    Exit;
  B2245:
    D.ReturnFrame();
    Exit;
  B2246:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2252;
    D.Invoke(D.Target(1),5);
    Exit;
  B2252:
    v1 := D.Argument();
    if v1=0 then begin PC := 2301; Exit end else begin D.Step(2254); goto B2254 end;
  B2254:
    v1 := D.Pool()+279;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(15);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 2266;
    D.Invoke(D.Target(2),5);
    Exit;
  B2266:
    D.Release(1);
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    PC := 2273;
    D.Invoke(D.Target(3),1);
    Exit;
  end;
  procedure Routine17_1;
  label B2273, B2280, B2285, B2288, B2298, B2301, B2302, B2305, B2311;
  var v1, v2: LongInt;
  begin
    case PC of
      2273: goto B2273;
      2280: goto B2280;
      2285: goto B2285;
      2288: goto B2288;
      2298: goto B2298;
      2301: goto B2301;
      2302: goto B2302;
      2305: goto B2305;
      2311: goto B2311;
    else D.Trap('invalid continuation') end;
  B2273:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 121);
    if v2=0 then begin PC := 1555; Exit end else begin D.Step(2280); goto B2280 end;
  B2280:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2285;
    D.Invoke(D.Target(1),7);
    Exit;
  B2285:
    PC := 2288;
    D.Invoke(D.Target(1),9);
    Exit;
  B2288:
    v1 := D.Pool()+283;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(7);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2298;
    D.Invoke(D.Target(2),5);
    Exit;
  B2298:
    begin PC := 1555; Exit end;
  B2301:
    PC := 2302;
    D.Enter(12,D.Frame^);
    Exit;
  B2302:
    begin PC := 1555; Exit end;
  B2305:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin PC := 1555; Exit end else begin D.Step(2311); goto B2311 end;
  B2311:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B2312, B2322, B2325, B2329, B2331, B2339, B2343, B2344, B2346, B2352, B2354, B2357, B2359, B2361, B2362;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      2312: goto B2312;
      2322: goto B2322;
      2325: goto B2325;
      2329: goto B2329;
      2331: goto B2331;
      2339: goto B2339;
      2343: goto B2343;
      2344: goto B2344;
      2346: goto B2346;
      2352: goto B2352;
      2354: goto B2354;
      2357: goto B2357;
      2359: goto B2359;
      2361: goto B2361;
      2362: goto B2362;
    else D.Trap('invalid continuation') end;
  B2312:
    D.Reserve(2);
    v1 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(2322); goto B2322 end;
  B2322:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2325;
    D.Enter(17,D.Frame^);
    Exit;
  B2325:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(255);
    PC := 2329;
    D.Enter(8,D.Frame^);
    Exit;
  B2329:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2346); goto B2346 end else begin D.Step(2331); goto B2331 end;
  B2331:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Token(0,10);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2339;
    D.Invoke(D.Target(1),4);
    Exit;
  B2339:
    v1 := D.Words[D.Global(4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2322); goto B2322 end else begin D.Step(2343); goto B2343 end;
  B2343:
    PC := 2344;
    D.Enter(12,D.Frame^);
    Exit;
  B2344:
    begin D.Step(2322); goto B2322 end;
  B2346:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2352;
    D.Invoke(D.Target(1),5);
    Exit;
  B2352:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2361); goto B2361 end else begin D.Step(2354); goto B2354 end;
  B2354:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2357;
    D.Enter(10,D.Frame^);
    Exit;
  B2357:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2322); goto B2322 end else begin D.Step(2359); goto B2359 end;
  B2359:
    begin D.Step(2322); goto B2322 end;
  B2361:
    PC := 2362;
    D.Enter(12,D.Frame^);
    Exit;
  B2362:
    begin D.Step(2322); goto B2322 end;
  end;
  procedure Routine0;
  label B2364, B2385, B2388, B2398, B2402, B2419, B2420, B2422, B2474, B2482, B2487, B2498, B2502, B2508, B2509, B2511;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      2364: goto B2364;
      2385: goto B2385;
      2388: goto B2388;
      2398: goto B2398;
      2402: goto B2402;
      2419: goto B2419;
      2420: goto B2420;
      2422: goto B2422;
      2474: goto B2474;
      2482: goto B2482;
      2487: goto B2487;
      2498: goto B2498;
      2502: goto B2502;
      2508: goto B2508;
      2509: goto B2509;
      2511: goto B2511;
    else D.Trap('invalid continuation') end;
  B2364:
    D.Words[D.Global(2)] := 2147483520;
    D.Words[D.Global(3)] := 2147483520;
    D.Words[D.Global(6)] := 2147483520;
    D.Words[D.Global(11)] := 2147483520;
    D.Words[D.Global(11)] := 2147483520;
    D.Words[D.Global(12)] := 2147483520;
    v1 := D.Global(2);
    v2 := D.Pool()+285;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    PC := 2385;
    D.Invoke(D.Target(1),1);
    Exit;
  B2385:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2402); goto B2402 end else begin D.Step(2388); goto B2388 end;
  B2388:
    v1 := D.Pool()+286;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(15);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2398;
    D.Invoke(D.Target(2),5);
    Exit;
  B2398:
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B2402:
    D.Words[D.Global(10)] := 0;
    D.Words[D.Global(7)] := 0;
    v1 := D.Words[D.Global(13)];
    v2 := D.Pool()+290;
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.ExternalWord(D.Target(7),3);
    v5 := Ord(v4 < 0);
    if v5=0 then begin D.Step(2422); goto B2422 end else begin D.Step(2419); goto B2419 end;
  B2419:
    PC := 2420;
    D.Enter(15,D.Frame^);
    Exit;
  B2420:
    begin D.Step(2502); goto B2502 end;
  B2422:
    v1 := D.Words[D.Global(13)];
    v2 := D.ExternalWord(D.Target(7),2);
    v3 := D.ExternalWord(D.Target(7),3);
    if (0<0) or (0>v3) then D.Trap('range');
    v4 := LongInt(Int64(0) + (0));
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(Int64(v5)+1)];
    if (v7<0) or (v7>255) then D.Trap('range');
    v8 := LongInt(Int64(v7) + (4));
    v9 := SarLongInt(v8,2 and 31);
    D.ForwardWords(v1,v6,v9);
    D.Words[D.Global(7)] := 1;
    v10 := D.Global(6);
    D.Store(v10);
    v11 := D.ExternalWord(D.Target(7),2);
    v12 := D.ExternalWord(D.Target(7),3);
    if (0<0) or (0>v12) then D.Trap('range');
    v13 := LongInt(Int64(0) + (0));
    v14 := LongInt(Int64(v11) + (v13));
    v15 := D.Words[D.Check(Int64(v14)+0)];
    v16 := D.Words[D.Check(Int64(v14)+1)];
    v17 := D.Pool()+291;
    D.ResultWord(v15);
    D.ResultWord(v16);
    D.ResultWord(v17);
    D.ResultWord(1);
    D.ResultWord(0);
    PC := 2474;
    D.Invoke(D.Target(6),2);
    Exit;
  B2474:
    D.Release(1);
    v1 := D.ExternalWord(D.Target(6),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2502); goto B2502 end else begin D.Step(2482); goto B2482 end;
  B2482:
    v1 := D.Global(2);
    D.ResultWord(v1);
    PC := 2487;
    D.Invoke(D.Target(1),3);
    Exit;
  B2487:
    v1 := D.Pool()+292;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(25);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2498;
    D.Invoke(D.Target(2),5);
    Exit;
  B2498:
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B2502:
    v1 := D.Global(3);
    D.ResultWord(v1);
    D.ResultWord(8);
    PC := 2508;
    D.Invoke(D.Target(4),3);
    Exit;
  B2508:
    PC := 2509;
    D.Enter(9,D.Frame^);
    Exit;
  B2509:
    PC := 2511;
    D.Enter(18,D.Frame^);
    Exit;
  B2511:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    76..101: Routine1;
    102..137: Routine2;
    144..200: Routine3;
    202..327: Routine4;
    329..411: Routine5;
    413..448: Routine6;
    449..453: Routine7;
    455..495: Routine8;
    497..537: Routine9;
    540..878: Routine10;
    883..919: Routine11;
    920..931: Routine12;
    932..966: Routine13;
    969..1167: Routine14;
    1168..1189: Routine16;
    1190..1547: Routine15;
    1548..2266: Routine17;
    2273..2311: Routine17_1;
    2312..2362: Routine18;
    2364..2511: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

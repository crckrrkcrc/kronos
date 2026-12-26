unit ExAot795_fed;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from fed/fed.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init795(var Image: TCodeModule);
procedure Run795(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init795(var Image: TCodeModule);
  const DataBytes: array[0..59] of Byte = (
    102,101,100,0,37,48,51,100,58,37,48,51,100,0,0,0,219,0,0,0,245,0,0,0,0,1,0,0,10,1,0,0,
    20,1,0,0,30,1,0,0,233,0,0,0,51,1,0,0,16,0,0,0,61,0,0,0,50,1,0,0);

  begin with Image do begin
    Name := 'fed'; Path := Name+'.pas';
    Pool := 11; Procs := 4; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 21; SetLength(Imports,13);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 43;
    Imports[1].Target := 6;
    Imports[2].Target := 264;
    Imports[3].Target := 131;
    Imports[4].Target := 72;
    Imports[5].Target := 36;
    Imports[6].Target := 132;
    Imports[7].Target := 265;
    Imports[8].Target := 262;
    Imports[9].Target := 67;
    Imports[10].Target := 66;
    Imports[11].Target := 68;
    Imports[12].Target := 128;
  end end;

procedure Run795(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B16, B21, B24, B34, B39, B43, B48, B57, B60;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      16: goto B16;
      21: goto B21;
      24: goto B24;
      34: goto B34;
      39: goto B39;
      43: goto B43;
      48: goto B48;
      57: goto B57;
      60: goto B60;
    else D.Trap('invalid continuation') end;
  B16:
    v1 := D.Argument();
    D.Store(v1);
    D.ResultWord(1);
    PC := 21;
    D.Invoke(D.Target(10),5);
    Exit;
  B21:
    PC := 24;
    D.Invoke(D.Target(10),2);
    Exit;
  B24:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(9),4);
    v3 := D.Words[D.Check(Int64(v2)+7)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.ResultWord(0);
    PC := 34;
    D.Invoke(D.Target(10),5);
    Exit;
  B34:
    D.Words[D.Global(3)] := 0;
    PC := 39;
    D.Invoke(D.Target(12),5);
    Exit;
  B39:
    v1 := D.Argument();
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(60); goto B60 end else begin D.Step(43); goto B43 end;
  B43:
    v1 := D.Global(3);
    D.ResultWord(v1);
    PC := 48;
    D.Invoke(D.Target(12),1);
    Exit;
  B48:
    v1 := D.Words[D.Global(3)];
    v2 := v1 and not (32);
    v3 := Ord(v2 = 87);
    if v3=0 then begin D.Step(60); goto B60 end else begin D.Step(57); goto B57 end;
  B57:
    PC := 60;
    D.Invoke(D.Target(6),5);
    Exit;
  B60:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B61, B74, B75, B83, B86, B92, B95, B98, B99, B100, B104, B108, B110, B115, B121, B123, B174, B185, B188, B190, B195, B198, B200, B216, B219, B222, B226, B231, B233, B236, B240, B243, B245, B248, B254, B256, B259, B264, B266, B269, B274, B276, B279, B284, B286, B289, B295, B297, B298;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18: LongInt;
  begin
    case PC of
      61: goto B61;
      74: goto B74;
      75: goto B75;
      83: goto B83;
      86: goto B86;
      92: goto B92;
      95: goto B95;
      98: goto B98;
      99: goto B99;
      100: goto B100;
      104: goto B104;
      108: goto B108;
      110: goto B110;
      115: goto B115;
      121: goto B121;
      123: goto B123;
      174: goto B174;
      185: goto B185;
      188: goto B188;
      190: goto B190;
      195: goto B195;
      198: goto B198;
      200: goto B200;
      216: goto B216;
      219: goto B219;
      222: goto B222;
      226: goto B226;
      231: goto B231;
      233: goto B233;
      236: goto B236;
      240: goto B240;
      243: goto B243;
      245: goto B245;
      248: goto B248;
      254: goto B254;
      256: goto B256;
      259: goto B259;
      264: goto B264;
      266: goto B266;
      269: goto B269;
      274: goto B274;
      276: goto B276;
      279: goto B279;
      284: goto B284;
      286: goto B286;
      289: goto B289;
      295: goto B295;
      297: goto B297;
      298: goto B298;
    else D.Trap('invalid continuation') end;
  B61:
    D.Reserve(9);
    v1 := D.Pool()+4;
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := D.ExternalWord(D.Target(5),12);
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(75); goto B75 end else begin D.Step(74); goto B74 end;
  B74:
    D.ReturnFrame();
    Exit;
  B75:
    v1 := -(1);
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := -(1);
    D.Words[D.Check(D.Frame^+7)] := v2;
    D.Words[D.Check(D.Frame^+9)] := 0;
    begin D.Step(83); goto B83 end;
  B83:
    v1 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    PC := 86;
    D.Enter(1,D.Frame^);
    Exit;
  B86:
    v1 := D.ExternalWord(D.Target(5),4);
    D.ResultWord(v1);
    PC := 92;
    D.Invoke(D.Target(5),5);
    Exit;
  B92:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(99); goto B99 end else begin D.Step(95); goto B95 end;
  B95:
    PC := 98;
    D.Invoke(D.Target(6),4);
    Exit;
  B98:
    D.ReturnFrame();
    Exit;
  B99:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    begin D.Step(100); goto B100 end;
  B100:
    v1 := D.Argument();
    v2 := v1 and (4);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(108); goto B108 end end else begin D.Step(104); goto B104 end;
  B104:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1 = 27);
    D.ResultWord(v2);
    begin D.Step(108); goto B108 end;
  B108:
    v1 := D.Argument();
    if v1=0 then begin D.Step(115); goto B115 end else begin D.Step(110); goto B110 end;
  B110:
    v1 := D.Global(6);
    D.ResultWord(v1);
    PC := 115;
    D.Invoke(D.Target(6),3);
    Exit;
  B115:
    v1 := D.ExternalWord(D.Target(11),7);
    D.ResultWord(v1);
    PC := 121;
    D.Invoke(D.Target(5),5);
    Exit;
  B121:
    v1 := D.Argument();
    if v1=0 then begin D.Step(83); goto B83 end else begin D.Step(123); goto B123 end;
  B123:
    v1 := D.ExternalWord(D.Target(10),6);
    v2 := D.ExternalWord(D.Target(11),7);
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v1) - (v3));
    v5 := D.ExternalWord(D.Target(11),3);
    if v5=0 then D.Trap('division by zero');
    v6 := KronosDivide(v4,v5,kdDiv);
    D.Words[D.Check(D.Frame^+4)] := v6;
    v7 := D.ExternalWord(D.Target(10),7);
    v8 := D.ExternalWord(D.Target(11),7);
    v9 := D.Words[D.Check(Int64(v8)+1)];
    v10 := LongInt(Int64(v7) - (v9));
    v11 := D.ExternalWord(D.Target(11),4);
    if v11=0 then D.Trap('division by zero');
    v12 := KronosDivide(v10,v11,kdDiv);
    D.Words[D.Check(D.Frame^+5)] := v12;
    v13 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+11)] := v13;
    v14 := D.ExternalWord(D.Target(6),2);
    D.Store(v14);
    v15 := D.Pool()+1;
    D.ResultWord(9);
    D.ResultWord(v15);
    D.ResultWord(9);
    D.SaveValues();
    v16 := D.Words[D.Check(D.Frame^+11)];
    v17 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v16)+0)] := v17;
    v18 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v16)+1)] := v18;
    D.RestoreValues(v16);
    D.ResultWord(1);
    PC := 174;
    D.Invoke(D.Target(5),2);
    Exit;
  B174:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := v1 and (3);
    v3 := Ord(v2 <> 0);
    D.Words[D.Check(D.Frame^+10)] := v3;
    if v3=0 then begin D.ResultWord(0); begin D.Step(188); goto B188 end end else begin D.Step(185); goto B185 end;
  B185:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := Ord(v1 <> v2);
    D.ResultWord(v3);
    begin D.Step(188); goto B188 end;
  B188:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(198); goto B198 end end else begin D.Step(190); goto B190 end;
  B190:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 <> v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(198); goto B198 end end else begin D.Step(195); goto B195 end;
  B195:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord(v1 <> v2);
    D.ResultWord(v3);
    begin D.Step(198); goto B198 end;
  B198:
    v1 := D.Argument();
    if v1=0 then begin D.Step(298); goto B298 end else begin D.Step(200); goto B200 end;
  B200:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := v1 and (1);
    v3 := Ord(v2 <> 0);
    D.Words[D.ExternalAddress(D.Target(11),8)] := v3;
    v4 := D.Words[D.Global(6)];
    v5 := LongInt(Int64(v4) - (1));
    v6 := Ord((v5>=0) and (v5<=6));
    D.ResultWord(v5);
    if v6=0 then begin D.Step(297); goto B297 end else begin D.Step(216); goto B216 end;
  B216:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B219:
    v1 := D.Words[D.Check(D.Frame^+10)];
    if v1=0 then begin D.Step(298); goto B298 end else begin D.Step(222); goto B222 end;
  B222:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(298); goto B298 end else begin D.Step(226); goto B226 end;
  B226:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 231;
    D.Invoke(D.Target(11),11);
    Exit;
  B231:
    begin D.Step(298); goto B298 end;
  B233:
    v1 := D.Words[D.Check(D.Frame^+10)];
    if v1=0 then begin D.Step(298); goto B298 end else begin D.Step(236); goto B236 end;
  B236:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(298); goto B298 end else begin D.Step(240); goto B240 end;
  B240:
    PC := 243;
    D.Invoke(D.Target(11),6);
    Exit;
  B243:
    begin D.Step(298); goto B298 end;
  B245:
    v1 := D.Words[D.Check(D.Frame^+10)];
    if v1=0 then begin D.Step(298); goto B298 end else begin D.Step(248); goto B248 end;
  B248:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 254;
    D.Invoke(D.Target(11),10);
    Exit;
  B254:
    begin D.Step(298); goto B298 end;
  B256:
    v1 := D.Words[D.Check(D.Frame^+10)];
    if v1=0 then begin D.Step(298); goto B298 end else begin D.Step(259); goto B259 end;
  B259:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 264;
    D.Invoke(D.Target(11),4);
    Exit;
  B264:
    begin D.Step(298); goto B298 end;
  B266:
    v1 := D.Words[D.Check(D.Frame^+10)];
    if v1=0 then begin D.Step(298); goto B298 end else begin D.Step(269); goto B269 end;
  B269:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 274;
    D.Invoke(D.Target(11),7);
    Exit;
  B274:
    begin D.Step(298); goto B298 end;
  B276:
    v1 := D.Words[D.Check(D.Frame^+10)];
    if v1=0 then begin D.Step(298); goto B298 end else begin D.Step(279); goto B279 end;
  B279:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 284;
    D.Invoke(D.Target(11),8);
    Exit;
  B284:
    begin D.Step(298); goto B298 end;
  B286:
    v1 := D.Words[D.Check(D.Frame^+10)];
    if v1=0 then begin D.Step(298); goto B298 end else begin D.Step(289); goto B289 end;
  B289:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 295;
    D.Invoke(D.Target(11),9);
    Exit;
  B295:
    begin D.Step(298); goto B298 end;
  B297:
    v1 := D.Argument();
    begin D.Step(298); goto B298 end;
  B298:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+9)] := v3;
    begin D.Step(83); goto B83 end;
  end;
  procedure Routine3;
  label B306;
  begin
    case PC of
      306: goto B306;
    else D.Trap('invalid continuation') end;
  B306:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B307, B309, B312, B318, B320, B323, B325, B331, B333, B337, B339, B345, B347, B351, B353, B359, B361, B362, B364, B370, B372, B377, B384, B393, B399, B406, B412, B414, B420, B427, B433, B440, B446;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      307: goto B307;
      309: goto B309;
      312: goto B312;
      318: goto B318;
      320: goto B320;
      323: goto B323;
      325: goto B325;
      331: goto B331;
      333: goto B333;
      337: goto B337;
      339: goto B339;
      345: goto B345;
      347: goto B347;
      351: goto B351;
      353: goto B353;
      359: goto B359;
      361: goto B361;
      362: goto B362;
      364: goto B364;
      370: goto B370;
      372: goto B372;
      377: goto B377;
      384: goto B384;
      393: goto B393;
      399: goto B399;
      406: goto B406;
      412: goto B412;
      414: goto B414;
      420: goto B420;
      427: goto B427;
      433: goto B433;
      440: goto B440;
      446: goto B446;
    else D.Trap('invalid continuation') end;
  B307:
    D.Words[D.Global(6)] := 3;
    begin D.Step(309); goto B309 end;
  B309:
    v1 := D.Global(2);
    D.ResultWord(v1);
    PC := 312;
    D.Enter(1,D.Frame^);
    Exit;
  B312:
    v1 := D.ExternalWord(D.Target(5),5);
    D.ResultWord(v1);
    PC := 318;
    D.Invoke(D.Target(5),5);
    Exit;
  B318:
    v1 := D.Argument();
    if v1=0 then begin D.Step(325); goto B325 end else begin D.Step(320); goto B320 end;
  B320:
    PC := 323;
    D.Invoke(D.Target(6),1);
    Exit;
  B323:
    begin D.Step(309); goto B309 end;
  B325:
    v1 := D.ExternalWord(D.Target(5),7);
    D.ResultWord(v1);
    PC := 331;
    D.Invoke(D.Target(5),5);
    Exit;
  B331:
    v1 := D.Argument();
    if v1=0 then begin D.Step(339); goto B339 end else begin D.Step(333); goto B333 end;
  B333:
    D.ResultWord(1);
    PC := 337;
    D.Invoke(D.Target(6),2);
    Exit;
  B337:
    begin D.Step(309); goto B309 end;
  B339:
    v1 := D.ExternalWord(D.Target(5),8);
    D.ResultWord(v1);
    PC := 345;
    D.Invoke(D.Target(5),5);
    Exit;
  B345:
    v1 := D.Argument();
    if v1=0 then begin D.Step(353); goto B353 end else begin D.Step(347); goto B347 end;
  B347:
    D.ResultWord(0);
    PC := 351;
    D.Invoke(D.Target(6),2);
    Exit;
  B351:
    begin D.Step(309); goto B309 end;
  B353:
    v1 := D.ExternalWord(D.Target(5),4);
    D.ResultWord(v1);
    PC := 359;
    D.Invoke(D.Target(5),5);
    Exit;
  B359:
    v1 := D.Argument();
    if v1=0 then begin D.Step(364); goto B364 end else begin D.Step(361); goto B361 end;
  B361:
    PC := 362;
    D.Enter(2,D.Frame^);
    Exit;
  B362:
    begin D.Step(309); goto B309 end;
  B364:
    v1 := D.ExternalWord(D.Target(5),9);
    D.ResultWord(v1);
    PC := 370;
    D.Invoke(D.Target(5),5);
    Exit;
  B370:
    v1 := D.Argument();
    if v1=0 then begin D.Step(414); goto B414 end else begin D.Step(372); goto B372 end;
  B372:
    v1 := D.Words[D.Global(2)];
    v2 := v1 and (1);
    if v2=0 then begin D.Step(309); goto B309 end else begin D.Step(377); goto B377 end;
  B377:
    v1 := D.ExternalWord(D.Target(5),9);
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 384;
    D.Invoke(D.Target(7),7);
    Exit;
  B384:
    v1 := D.Global(4);
    v2 := D.Global(5);
    v3 := D.Global(2);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 393;
    D.Invoke(D.Target(9),1);
    Exit;
  B393:
    v1 := D.Words[D.Global(2)];
    v2 := v1 and (1);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(384); goto B384 end else begin D.Step(399); goto B399 end;
  B399:
    v1 := D.ExternalWord(D.Target(5),9);
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 406;
    D.Invoke(D.Target(7),7);
    Exit;
  B406:
    D.ResultWord(200);
    D.ResultWord(2);
    PC := 412;
    D.Invoke(D.Target(13),7);
    Exit;
  B412:
    begin D.Step(446); goto B446 end;
  B414:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1 = 27);
    if v2=0 then begin D.Step(309); goto B309 end else begin D.Step(420); goto B420 end;
  B420:
    v1 := D.ExternalWord(D.Target(5),9);
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 427;
    D.Invoke(D.Target(7),7);
    Exit;
  B427:
    D.ResultWord(200);
    D.ResultWord(2);
    PC := 433;
    D.Invoke(D.Target(13),7);
    Exit;
  B433:
    v1 := D.ExternalWord(D.Target(5),9);
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 440;
    D.Invoke(D.Target(7),7);
    Exit;
  B440:
    D.ResultWord(200);
    D.ResultWord(2);
    PC := 446;
    D.Invoke(D.Target(13),7);
    Exit;
  B446:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    16..60: Routine1;
    61..298: Routine2;
    306..306: Routine3;
    307..446: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

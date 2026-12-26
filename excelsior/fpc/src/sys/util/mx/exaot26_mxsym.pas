unit ExAot26_mxSym;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from mx/mxSym.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init26(var Image: TCodeModule);
procedure Run26(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init26(var Image: TCodeModule);
  const DataBytes: array[0..627] of Byte = (
    109,120,83,121,109,0,0,0,77,111,100,117,108,97,45,88,0,0,0,0,0,0,0,0,249,3,0,0,80,4,0,0,
    22,4,0,0,143,4,0,0,54,4,0,0,63,4,0,0,130,4,0,0,33,4,0,0,99,4,0,0,254,3,0,0,
    112,4,0,0,145,5,0,0,42,5,0,0,153,5,0,0,74,5,0,0,153,5,0,0,103,5,0,0,150,5,0,0,
    133,5,0,0,2,9,0,0,245,8,0,0,2,9,0,0,2,9,0,0,226,8,0,0,232,8,0,0,245,8,0,0,
    210,8,0,0,245,8,0,0,196,8,0,0,245,8,0,0,240,210,201,200,207,196,201,212,197,32,208,207,211,204,197,32,
    0,0,0,0,37,115,0,0,45,45,32,37,115,0,0,0,37,115,0,0,0,0,0,0,116,97,103,61,37,36,104,0,
    27,11,0,0,37,11,0,0,61,11,0,0,78,11,0,0,108,11,0,0,116,11,0,0,165,11,0,0,177,11,0,0,
    202,11,0,0,232,11,0,0,245,11,0,0,90,11,0,0,42,14,0,0,42,14,0,0,42,14,0,0,42,14,0,0,
    138,12,0,0,173,12,0,0,234,12,0,0,95,12,0,0,34,13,0,0,115,13,0,0,183,13,0,0,253,13,0,0,
    42,14,0,0,42,14,0,0,42,14,0,0,42,14,0,0,42,14,0,0,42,14,0,0,42,14,0,0,42,14,0,0,
    4,12,0,0,61,12,0,0,42,14,0,0,42,14,0,0,42,14,0,0,42,14,0,0,42,14,0,0,42,14,0,0,
    42,14,0,0,42,14,0,0,42,14,0,0,42,14,0,0,42,14,0,0,42,14,0,0,42,14,0,0,42,14,0,0,
    248,13,0,0,42,14,0,0,42,14,0,0,42,14,0,0,3,14,0,0,42,14,0,0,10,14,0,0,34,37,115,34,
    0,0,0,0,34,37,115,34,0,0,0,0,34,37,115,34,0,0,0,0,30,15,0,0,63,14,0,0,11,2,0,0,
    154,5,0,0,183,2,0,0,131,2,0,0,244,14,0,0,29,15,0,0,192,0,0,0,231,0,0,0,250,0,0,0,
    5,1,0,0,22,1,0,0,97,1,0,0,129,1,0,0,173,1,0,0,220,1,0,0,196,2,0,0,211,2,0,0,
    221,3,0,0,30,3,0,0,89,3,0,0,142,3,0,0,189,3,0,0,221,4,0,0,25,5,0,0,77,6,0,0,
    89,6,0,0,100,6,0,0,123,6,0,0,143,6,0,0,216,6,0,0,207,10,0,0,16,7,0,0,47,7,0,0,
    105,7,0,0,131,7,0,0,151,7,0,0,72,8,0,0,86,8,0,0,161,8,0,0,109,8,0,0,133,8,0,0,
    8,9,0,0,89,9,0,0,202,9,0,0,147,9,0,0,137,10,0,0);

  begin with Image do begin
    Name := 'mxSym'; Path := Name+'.pas';
    Pool := 109; Procs := 48; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 15; SetLength(Imports,6);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 29;
    Imports[1].Target := 25;
    Imports[2].Target := 27;
    Imports[3].Target := 23;
    Imports[4].Target := 52;
    Imports[5].Target := 53;
  end end;

procedure Run26(var PC: Integer; const D: TDirectContext);
  procedure Routine8;
  label B192, B197, B198, B203, B206, B221, B226, B230;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      192: goto B192;
      197: goto B197;
      198: goto B198;
      203: goto B203;
      206: goto B206;
      221: goto B221;
      226: goto B226;
      230: goto B230;
    else D.Trap('invalid continuation') end;
  B192:
    v1 := D.ExternalWord(D.Target(4),4);
    if v1=0 then begin D.Step(198); goto B198 end else begin D.Step(197); goto B197 end;
  B197:
    D.ReturnFrame();
    Exit;
  B198:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(206); goto B206 end else begin D.Step(203); goto B203 end;
  B203:
    D.Trap('TRAP 72');
    Exit;
  B206:
    v1 := D.Words[D.Global(2)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := D.Global(3);
    D.ForwardWords(v2,v3,2);
    v4 := D.Words[D.Global(2)];
    v5 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v4)+6)] := v5;
    v6 := D.Words[D.Global(2)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    D.Store(v7);
    v8 := D.Words[D.Global(2)];
    D.ResultWord(v8);
    PC := 221;
    D.IndirectCall();
    Exit;
  B221:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(230); goto B230 end else begin D.Step(226); goto B226 end;
  B226:
    D.Words[D.ExternalAddress(D.Target(4),4)] := 1;
    begin D.Step(230); goto B230 end;
  B230:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B231, B237, B238, B240;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      231: goto B231;
      237: goto B237;
      238: goto B238;
      240: goto B240;
    else D.Trap('invalid continuation') end;
  B231:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Global(5)];
    v3 := D.Words[D.Global(4)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(240); goto B240 end else begin D.Step(237); goto B237 end;
  B237:
    PC := 238;
    D.Enter(8,D.Frame^);
    Exit;
  B238:
    D.Words[D.Global(5)] := 0;
    begin D.Step(240); goto B240 end;
  B240:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Global(5)];
    v3 := D.Words[D.Global(4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v4);
    v5 := D.Global(5);
    Inc(D.Words[D.Check(v5)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B250, B256, B260;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      250: goto B250;
      256: goto B256;
      260: goto B260;
    else D.Trap('invalid continuation') end;
  B250:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := v2 and (255);
    D.ResultWord(v3);
    PC := 256;
    D.Enter(9,D.Frame^);
    Exit;
  B256:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := SarLongInt(v1,8 and 31);
    D.ResultWord(v2);
    PC := 260;
    D.Enter(9,D.Frame^);
    Exit;
  B260:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B261, B268, B277;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      261: goto B261;
      268: goto B268;
      277: goto B277;
    else D.Trap('invalid continuation') end;
  B261:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := v2 and (65535);
    D.ResultWord(v3);
    PC := 268;
    D.Enter(10,D.Frame^);
    Exit;
  B268:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(RorDWord(Cardinal(v1),16 and 31));
    v3 := v2 and (65535);
    D.ResultWord(v3);
    PC := 277;
    D.Enter(10,D.Frame^);
    Exit;
  B277:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B278, B286, B292, B296, B297, B302, B308, B310, B312, B313, B318, B325, B327, B330, B331, B336, B343, B345, B347, B348, B350, B352;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      278: goto B278;
      286: goto B286;
      292: goto B292;
      296: goto B296;
      297: goto B297;
      302: goto B302;
      308: goto B308;
      310: goto B310;
      312: goto B312;
      313: goto B313;
      318: goto B318;
      325: goto B325;
      327: goto B327;
      330: goto B330;
      331: goto B331;
      336: goto B336;
      343: goto B343;
      345: goto B345;
      347: goto B347;
      348: goto B348;
      350: goto B350;
      352: goto B352;
    else D.Trap('invalid continuation') end;
  B278:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := -(120);
    v4 := Ord(v2 >= v3);
    if v4=0 then begin D.Step(297); goto B297 end else begin D.Step(286); goto B286 end;
  B286:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 127);
    if v2=0 then begin D.Step(297); goto B297 end else begin D.Step(292); goto B292 end;
  B292:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Check(Int64(v1)+128);
    D.ResultWord(v2);
    PC := 296;
    D.Enter(9,D.Frame^);
    Exit;
  B296:
    D.ReturnFrame();
    Exit;
  B297:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(313); goto B313 end else begin D.Step(302); goto B302 end;
  B302:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 255);
    if v2=0 then begin D.Step(313); goto B313 end else begin D.Step(308); goto B308 end;
  B308:
    D.ResultWord(0);
    PC := 310;
    D.Enter(9,D.Frame^);
    Exit;
  B310:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 312;
    D.Enter(9,D.Frame^);
    Exit;
  B312:
    D.ReturnFrame();
    Exit;
  B313:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(331); goto B331 end else begin D.Step(318); goto B318 end;
  B318:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := -(255);
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(331); goto B331 end else begin D.Step(325); goto B325 end;
  B325:
    D.ResultWord(1);
    PC := 327;
    D.Enter(9,D.Frame^);
    Exit;
  B327:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := -(v1);
    D.ResultWord(v2);
    PC := 330;
    D.Enter(9,D.Frame^);
    Exit;
  B330:
    D.ReturnFrame();
    Exit;
  B331:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(348); goto B348 end else begin D.Step(336); goto B336 end;
  B336:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 65535);
    if v2=0 then begin D.Step(348); goto B348 end else begin D.Step(343); goto B343 end;
  B343:
    D.ResultWord(2);
    PC := 345;
    D.Enter(9,D.Frame^);
    Exit;
  B345:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 347;
    D.Enter(10,D.Frame^);
    Exit;
  B347:
    D.ReturnFrame();
    Exit;
  B348:
    D.ResultWord(3);
    PC := 350;
    D.Enter(9,D.Frame^);
    Exit;
  B350:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 352;
    D.Enter(11,D.Frame^);
    Exit;
  B352:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B353, B359, B364, B371, B377, B382, B384;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      353: goto B353;
      359: goto B359;
      364: goto B364;
      371: goto B371;
      377: goto B377;
      382: goto B382;
      384: goto B384;
    else D.Trap('invalid continuation') end;
  B353:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(359); goto B359 end;
  B359:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(382); goto B382 end else begin D.Step(364); goto B364 end;
  B364:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    if v4=0 then begin D.Step(382); goto B382 end else begin D.Step(371); goto B371 end;
  B371:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    D.ResultWord(v4);
    PC := 377;
    D.Enter(9,D.Frame^);
    Exit;
  B377:
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(359); goto B359 end;
  B382:
    D.ResultWord(0);
    PC := 384;
    D.Enter(9,D.Frame^);
    Exit;
  B384:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B385, B428;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      385: goto B385;
      428: goto B428;
    else D.Trap('invalid continuation') end;
  B385:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(5);
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(Int64(v3)+0)] := 1297699839;
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v4)+1)] := 3;
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v5)+2)] := 20;
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v6)+3)] := v7;
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v8)+4)] := v9;
    v10 := D.Words[D.Global(2)];
    v11 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v10)+4)] := v11;
    v12 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v12)+5)] := 19;
    v13 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v13)+6)] := 20;
    v14 := D.Words[D.Global(2)];
    v15 := D.Words[D.Check(Int64(v14)+1)];
    D.Store(v15);
    v16 := D.Words[D.Global(2)];
    D.ResultWord(v16);
    PC := 428;
    D.IndirectCall();
    Exit;
  B428:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B429, B446, B447, B452, B457, B469;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      429: goto B429;
      446: goto B446;
      447: goto B447;
      452: goto B452;
      457: goto B457;
      469: goto B469;
    else D.Trap('invalid continuation') end;
  B429:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(447); goto B447 end else begin D.Step(446); goto B446 end;
  B446:
    D.ReturnFrame();
    Exit;
  B447:
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(452); goto B452 end;
  B452:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(469); goto B469 end else begin D.Step(457); goto B457 end;
  B457:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(Int64(v4)+2)];
    D.Words[D.Check(D.Frame^+7)] := v5;
    begin D.Step(452); goto B452 end;
  B469:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B476, B489, B492, B495, B503, B507, B512, B516, B518, B522;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      476: goto B476;
      489: goto B489;
      492: goto B492;
      495: goto B495;
      503: goto B503;
      507: goto B507;
      512: goto B512;
      516: goto B516;
      518: goto B518;
      522: goto B522;
    else D.Trap('invalid continuation') end;
  B476:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    v5 := Ord(v4 <> 7);
    if v5=0 then begin D.Step(492); goto B492 end else begin D.Step(489); goto B489 end;
  B489:
    D.Trap('TRAP 72');
    Exit;
  B492:
    D.ResultWord(80);
    PC := 495;
    D.Enter(9,D.Frame^);
    Exit;
  B495:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(255);
    PC := 503;
    D.Invoke(D.Target(4),2);
    Exit;
  B503:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(255);
    PC := 507;
    D.Enter(13,D.Frame^);
    Exit;
  B507:
    v1 := D.Pool()+2;
    D.ResultWord(v1);
    D.ResultWord(8);
    PC := 512;
    D.Enter(13,D.Frame^);
    Exit;
  B512:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.ResultWord(v3);
    PC := 516;
    D.Enter(12,D.Frame^);
    Exit;
  B516:
    D.ResultWord(0);
    PC := 518;
    D.Enter(9,D.Frame^);
    Exit;
  B518:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    D.ResultWord(v3);
    PC := 522;
    D.Enter(12,D.Frame^);
    Exit;
  B522:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B523, B533, B537, B539, B552, B557, B562, B565, B570, B575, B590, B595, B598, B603, B605, B609, B611, B613, B618, B620, B622, B627, B629, B631, B634, B636, B642;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      523: goto B523;
      533: goto B533;
      537: goto B537;
      539: goto B539;
      552: goto B552;
      557: goto B557;
      562: goto B562;
      565: goto B565;
      570: goto B570;
      575: goto B575;
      590: goto B590;
      595: goto B595;
      598: goto B598;
      603: goto B603;
      605: goto B605;
      609: goto B609;
      611: goto B611;
      613: goto B613;
      618: goto B618;
      620: goto B620;
      622: goto B622;
      627: goto B627;
      629: goto B629;
      631: goto B631;
      634: goto B634;
      636: goto B636;
      642: goto B642;
    else D.Trap('invalid continuation') end;
  B523:
    D.SaveValues();
    D.Words[D.Global(6)] := 32;
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1=0);
    D.Words[D.Global(7)] := v2;
    if v2=0 then begin D.Step(537); goto B537 end else begin D.Step(533); goto B533 end;
  B533:
    D.Words[D.Check(D.Frame^+9)] := 5;
    begin D.Step(539); goto B539 end;
  B537:
    D.Words[D.Check(D.Frame^+9)] := 6;
    begin D.Step(539); goto B539 end;
  B539:
    v1 := D.ExternalWord(D.Target(3),2);
    D.Store(v1);
    v2 := D.Global(2);
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Token(4,8);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 552;
    D.IndirectCall();
    Exit;
  B552:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(562); goto B562 end else begin D.Step(557); goto B557 end;
  B557:
    D.Words[D.ExternalAddress(D.Target(4),4)] := 1;
    D.ReturnFrame();
    Exit;
  B562:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 565;
    D.Enter(14,D.Frame^);
    Exit;
  B565:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(575); goto B575 end else begin D.Step(570); goto B570 end;
  B570:
    D.Words[D.ExternalAddress(D.Target(4),4)] := 1;
    D.ReturnFrame();
    Exit;
  B575:
    v1 := D.Global(3);
    v2 := D.Global(4);
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(256);
    D.ResultWord(1);
    PC := 590;
    D.Invoke(D.Target(3),9);
    Exit;
  B590:
    D.Words[D.Global(5)] := 0;
    D.ResultWord(80);
    PC := 595;
    D.Enter(9,D.Frame^);
    Exit;
  B595:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 598;
    D.Enter(13,D.Frame^);
    Exit;
  B598:
    v1 := D.Pool()+2;
    D.ResultWord(v1);
    D.ResultWord(8);
    PC := 603;
    D.Enter(13,D.Frame^);
    Exit;
  B603:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 605;
    D.Enter(12,D.Frame^);
    Exit;
  B605:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(613); goto B613 end else begin D.Step(609); goto B609 end;
  B609:
    D.ResultWord(0);
    PC := 611;
    D.Enter(9,D.Frame^);
    Exit;
  B611:
    begin D.Step(634); goto B634 end;
  B613:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(622); goto B622 end else begin D.Step(618); goto B618 end;
  B618:
    D.ResultWord(1);
    PC := 620;
    D.Enter(9,D.Frame^);
    Exit;
  B620:
    begin D.Step(634); goto B634 end;
  B622:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 2);
    if v2=0 then begin D.Step(631); goto B631 end else begin D.Step(627); goto B627 end;
  B627:
    D.ResultWord(2);
    PC := 629;
    D.Enter(9,D.Frame^);
    Exit;
  B629:
    begin D.Step(634); goto B634 end;
  B631:
    D.Trap('TRAP 72');
    Exit;
  B634:
    D.ResultWord(0);
    PC := 636;
    D.Enter(12,D.Frame^);
    Exit;
  B636:
    v1 := D.Token(0,16);
    D.ResultWord(v1);
    PC := 642;
    D.Invoke(D.Target(5),20);
    Exit;
  B642:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B643, B648, B651, B653, B658, B661, B665, B669, B672, B677, B678, B685, B694;
  var v1, v2: LongInt;
  begin
    case PC of
      643: goto B643;
      648: goto B648;
      651: goto B651;
      653: goto B653;
      658: goto B658;
      661: goto B661;
      665: goto B665;
      669: goto B669;
      672: goto B672;
      677: goto B677;
      678: goto B678;
      685: goto B685;
      694: goto B694;
    else D.Trap('invalid continuation') end;
  B643:
    v1 := D.ExternalWord(D.Target(4),4);
    if v1<>0 then begin D.ResultWord(1); begin D.Step(651); goto B651 end end else begin D.Step(648); goto B648 end;
  B648:
    v1 := D.ExternalWord(D.Target(4),11);
    D.ResultWord(v1);
    begin D.Step(651); goto B651 end;
  B651:
    v1 := D.Argument();
    if v1=0 then begin D.Step(658); goto B658 end else begin D.Step(653); goto B653 end;
  B653:
    v1 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v1)+2)] := 0;
    begin D.Step(678); goto B678 end;
  B658:
    D.ResultWord(86);
    PC := 661;
    D.Enter(9,D.Frame^);
    Exit;
  B661:
    v1 := D.ExternalWord(D.Target(6),2);
    D.ResultWord(v1);
    PC := 665;
    D.Enter(12,D.Frame^);
    Exit;
  B665:
    v1 := D.ExternalWord(D.Target(6),3);
    D.ResultWord(v1);
    PC := 669;
    D.Enter(12,D.Frame^);
    Exit;
  B669:
    D.ResultWord(253);
    PC := 672;
    D.Enter(9,D.Frame^);
    Exit;
  B672:
    v1 := D.Words[D.Global(5)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(678); goto B678 end else begin D.Step(677); goto B677 end;
  B677:
    PC := 678;
    D.Enter(8,D.Frame^);
    Exit;
  B678:
    v1 := D.ExternalWord(D.Target(3),3);
    D.Store(v1);
    v2 := D.Global(2);
    D.ResultWord(v2);
    PC := 685;
    D.IndirectCall();
    Exit;
  B685:
    v1 := D.Global(3);
    v2 := D.Global(4);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 694;
    D.Invoke(D.Target(3),9);
    Exit;
  B694:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B695, B699, B701, B703, B705, B707;
  var v1: LongInt;
  begin
    case PC of
      695: goto B695;
      699: goto B699;
      701: goto B701;
      703: goto B703;
      705: goto B705;
      707: goto B707;
    else D.Trap('invalid continuation') end;
  B695:
    D.SaveValues();
    D.ResultWord(83);
    PC := 699;
    D.Enter(9,D.Frame^);
    Exit;
  B699:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 701;
    D.Enter(12,D.Frame^);
    Exit;
  B701:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 703;
    D.Enter(12,D.Frame^);
    Exit;
  B703:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 705;
    D.Enter(10,D.Frame^);
    Exit;
  B705:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 707;
    D.Enter(9,D.Frame^);
    Exit;
  B707:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B708, B717, B722;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      708: goto B708;
      717: goto B717;
      722: goto B722;
    else D.Trap('invalid continuation') end;
  B708:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(255);
    PC := 717;
    D.Invoke(D.Target(4),2);
    Exit;
  B717:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    D.ResultWord(255);
    PC := 722;
    D.Enter(13,D.Frame^);
    Exit;
  B722:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B723, B733, B737, B742, B746, B751, B755, B764, B767, B772, B791, B796;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      723: goto B723;
      733: goto B733;
      737: goto B737;
      742: goto B742;
      746: goto B746;
      751: goto B751;
      755: goto B755;
      764: goto B764;
      767: goto B767;
      772: goto B772;
      791: goto B791;
      796: goto B796;
    else D.Trap('invalid continuation') end;
  B723:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord((Cardinal(0)<32) and Odd(Cardinal(v2) shr (0 and 31)));
    if v3=0 then begin D.Step(737); goto B737 end else begin D.Step(733); goto B733 end;
  B733:
    v1 := D.Check(D.Frame^+5);
    v2 := D.Check(v1);
    D.Words[v2] := D.Words[v2] or (1 shl 0);
    begin D.Step(737); goto B737 end;
  B737:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord((Cardinal(1)<32) and Odd(Cardinal(v1) shr (1 and 31)));
    if v2=0 then begin D.Step(746); goto B746 end else begin D.Step(742); goto B742 end;
  B742:
    v1 := D.Check(D.Frame^+5);
    v2 := D.Check(v1);
    D.Words[v2] := D.Words[v2] or (1 shl 1);
    begin D.Step(746); goto B746 end;
  B746:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord((Cardinal(2)<32) and Odd(Cardinal(v1) shr (2 and 31)));
    if v2=0 then begin D.Step(755); goto B755 end else begin D.Step(751); goto B751 end;
  B751:
    v1 := D.Check(D.Frame^+5);
    v2 := D.Check(v1);
    D.Words[v2] := D.Words[v2] or (1 shl 2);
    begin D.Step(755); goto B755 end;
  B755:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := v1 and not (65535);
    D.Words[D.Check(D.Frame^+4)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 16;
    begin D.Step(764); goto B764 end;
  B764:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(796); goto B796 end else begin D.Step(767); goto B767 end;
  B767:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord((Cardinal(v1)<32) and Odd(Cardinal(v2) shr (v1 and 31)));
    if v3=0 then begin D.Step(791); goto B791 end else begin D.Step(772); goto B772 end;
  B772:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>31) then D.Trap('range');
    v3 := D.Check(v1);
    if Cardinal(v2)>31 then D.Trap('set element');
    D.Words[v3] := D.Words[v3] and not (1 shl v2);
    v4 := D.Check(D.Frame^+5);
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := LongInt(Int64(v5) - (16));
    v7 := LongInt(Int64(v6) + (4));
    if (v7<0) or (v7>31) then D.Trap('range');
    v8 := D.Check(v4);
    if Cardinal(v7)>31 then D.Trap('set element');
    D.Words[v8] := D.Words[v8] or (1 shl v7);
    begin D.Step(791); goto B791 end;
  B791:
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(764); goto B764 end;
  B796:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B798, B805, B810, B816, B822, B824, B829, B832, B837, B841, B844, B850, B851, B856;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      798: goto B798;
      805: goto B805;
      810: goto B810;
      816: goto B816;
      822: goto B822;
      824: goto B824;
      829: goto B829;
      832: goto B832;
      837: goto B837;
      841: goto B841;
      844: goto B844;
      850: goto B850;
      851: goto B851;
      856: goto B856;
    else D.Trap('invalid continuation') end;
  B798:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(805); goto B805 end;
  B805:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(822); goto B822 end else begin D.Step(810); goto B810 end;
  B810:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(v3)];
    D.ResultWord(v2);
    PC := 816;
    D.Enter(19,v4);
    Exit;
  B816:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    begin D.Step(805); goto B805 end;
  B822:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin D.Step(824); goto B824 end;
  B824:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(856); goto B856 end else begin D.Step(829); goto B829 end;
  B829:
    D.ResultWord(64);
    PC := 832;
    D.Enter(9,D.Frame^);
    Exit;
  B832:
    v1 := D.Pool()+5;
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 837;
    D.Enter(13,D.Frame^);
    Exit;
  B837:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.ResultWord(v3);
    PC := 841;
    D.Enter(12,D.Frame^);
    Exit;
  B841:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.ResultWord(v2);
    PC := 844;
    D.Enter(12,D.Frame^);
    Exit;
  B844:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(v3)];
    D.ResultWord(v2);
    PC := 850;
    D.Enter(18,v4);
    Exit;
  B850:
    PC := 851;
    D.Enter(12,D.Frame^);
    Exit;
  B851:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(824); goto B824 end;
  B856:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B857, B864, B869, B875, B881, B883, B888, B891, B897, B901, B904, B909;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      857: goto B857;
      864: goto B864;
      869: goto B869;
      875: goto B875;
      881: goto B881;
      883: goto B883;
      888: goto B888;
      891: goto B891;
      897: goto B897;
      901: goto B901;
      904: goto B904;
      909: goto B909;
    else D.Trap('invalid continuation') end;
  B857:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(864); goto B864 end;
  B864:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(881); goto B881 end else begin D.Step(869); goto B869 end;
  B869:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(v3)];
    D.ResultWord(v2);
    PC := 875;
    D.Enter(19,v4);
    Exit;
  B875:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    begin D.Step(864); goto B864 end;
  B881:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin D.Step(883); goto B883 end;
  B883:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(909); goto B909 end else begin D.Step(888); goto B888 end;
  B888:
    D.ResultWord(65);
    PC := 891;
    D.Enter(9,D.Frame^);
    Exit;
  B891:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(v3)];
    D.ResultWord(v2);
    PC := 897;
    D.Enter(17,v4);
    Exit;
  B897:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.ResultWord(v3);
    PC := 901;
    D.Enter(12,D.Frame^);
    Exit;
  B901:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.ResultWord(v2);
    PC := 904;
    D.Enter(12,D.Frame^);
    Exit;
  B904:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(883); goto B883 end;
  B909:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine22;
  label B910, B927, B928, B933, B938, B950;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      910: goto B910;
      927: goto B927;
      928: goto B928;
      933: goto B933;
      938: goto B938;
      950: goto B950;
    else D.Trap('invalid continuation') end;
  B910:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(928); goto B928 end else begin D.Step(927); goto B927 end;
  B927:
    D.ReturnFrame();
    Exit;
  B928:
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(933); goto B933 end;
  B933:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(950); goto B950 end else begin D.Step(938); goto B938 end;
  B938:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(Int64(v4)+9)];
    D.Words[D.Check(D.Frame^+7)] := v5;
    begin D.Step(933); goto B933 end;
  B950:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine23;
  label B957, B962, B967, B970, B976, B978, B980, B983, B988;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      957: goto B957;
      962: goto B962;
      967: goto B967;
      970: goto B970;
      976: goto B976;
      978: goto B978;
      980: goto B980;
      983: goto B983;
      988: goto B988;
    else D.Trap('invalid continuation') end;
  B957:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    begin D.Step(962); goto B962 end;
  B962:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(988); goto B988 end else begin D.Step(967); goto B967 end;
  B967:
    D.ResultWord(51);
    PC := 970;
    D.Enter(9,D.Frame^);
    Exit;
  B970:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(v3)];
    D.ResultWord(v2);
    PC := 976;
    D.Enter(17,v4);
    Exit;
  B976:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 978;
    D.Enter(12,D.Frame^);
    Exit;
  B978:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 980;
    D.Enter(12,D.Frame^);
    Exit;
  B980:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.ResultWord(v2);
    PC := 983;
    D.Enter(12,D.Frame^);
    Exit;
  B983:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(962); goto B962 end;
  B988:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B989, B1002, B1005, B1014, B1017, B1020, B1022, B1025, B1030, B1035, B1038, B1041, B1044, B1046, B1052, B1055, B1057, B1062, B1068, B1072, B1074, B1076, B1078, B1082, B1085, B1087, B1092, B1097, B1100, B1102, B1104, B1109, B1113, B1115, B1118, B1121, B1123, B1128, B1132, B1134, B1136, B1141, B1145, B1147, B1152, B1154, B1159, B1163, B1165, B1167, B1170, B1173, B1175, B1179, B1185, B1188, B1194, B1196, B1200, B1212, B1218, B1222, B1226, B1229, B1234, B1241;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      989: goto B989;
      1002: goto B1002;
      1005: goto B1005;
      1014: goto B1014;
      1017: goto B1017;
      1020: goto B1020;
      1022: goto B1022;
      1025: goto B1025;
      1030: goto B1030;
      1035: goto B1035;
      1038: goto B1038;
      1041: goto B1041;
      1044: goto B1044;
      1046: goto B1046;
      1052: goto B1052;
      1055: goto B1055;
      1057: goto B1057;
      1062: goto B1062;
      1068: goto B1068;
      1072: goto B1072;
      1074: goto B1074;
      1076: goto B1076;
      1078: goto B1078;
      1082: goto B1082;
      1085: goto B1085;
      1087: goto B1087;
      1092: goto B1092;
      1097: goto B1097;
      1100: goto B1100;
      1102: goto B1102;
      1104: goto B1104;
      1109: goto B1109;
      1113: goto B1113;
      1115: goto B1115;
      1118: goto B1118;
      1121: goto B1121;
      1123: goto B1123;
      1128: goto B1128;
      1132: goto B1132;
      1134: goto B1134;
      1136: goto B1136;
      1141: goto B1141;
      1145: goto B1145;
      1147: goto B1147;
      1152: goto B1152;
      1154: goto B1154;
      1159: goto B1159;
      1163: goto B1163;
      1165: goto B1165;
      1167: goto B1167;
      1170: goto B1170;
      1173: goto B1173;
      1175: goto B1175;
      1179: goto B1179;
      1185: goto B1185;
      1188: goto B1188;
      1194: goto B1194;
      1196: goto B1196;
      1200: goto B1200;
      1212: goto B1212;
      1218: goto B1218;
      1222: goto B1222;
      1226: goto B1226;
      1229: goto B1229;
      1234: goto B1234;
      1241: goto B1241;
    else D.Trap('invalid continuation') end;
  B989:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+6;
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v4 > 0);
    if v5=0 then begin D.Step(1005); goto B1005 end else begin D.Step(1002); goto B1002 end;
  B1002:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  B1005:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := LongInt(Int64(v2) - (8));
    v4 := Ord((v3>=0) and (v3<=10));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(1175); goto B1175 end else begin D.Step(1014); goto B1014 end;
  B1014:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1017:
    D.ResultWord(32);
    PC := 1020;
    D.Enter(9,D.Frame^);
    Exit;
  B1020:
    begin D.Step(1179); goto B1179 end;
  B1022:
    v1 := D.Words[D.Global(7)];
    if v1=0 then begin D.Step(1030); goto B1030 end else begin D.Step(1025); goto B1025 end;
  B1025:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v3);
    PC := 1030;
    D.Enter(15,D.Frame^);
    Exit;
  B1030:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.ResultWord(v3);
    PC := 1035;
    D.Enter(21,D.Frame^);
    Exit;
  B1035:
    D.ResultWord(37);
    PC := 1038;
    D.Enter(9,D.Frame^);
    Exit;
  B1038:
    D.ResultWord(31);
    PC := 1041;
    D.Enter(12,D.Frame^);
    Exit;
  B1041:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 1044;
    D.Enter(12,D.Frame^);
    Exit;
  B1044:
    begin D.Step(1179); goto B1179 end;
  B1046:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1052;
    D.Invoke(D.Target(3),13);
    Exit;
  B1052:
    D.ResultWord(36);
    PC := 1055;
    D.Enter(9,D.Frame^);
    Exit;
  B1055:
    begin D.Step(1179); goto B1179 end;
  B1057:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 1062;
    D.Enter(19,v3);
    Exit;
  B1062:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v3);
    PC := 1068;
    D.Enter(19,v4);
    Exit;
  B1068:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    D.ResultWord(34);
    PC := 1072;
    D.Enter(9,D.Frame^);
    Exit;
  B1072:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 1074;
    D.Enter(12,D.Frame^);
    Exit;
  B1074:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 1076;
    D.Enter(12,D.Frame^);
    Exit;
  B1076:
    begin D.Step(1179); goto B1179 end;
  B1078:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.ResultWord(v2);
    PC := 1082;
    D.Enter(20,D.Frame^);
    Exit;
  B1082:
    D.ResultWord(39);
    PC := 1085;
    D.Enter(9,D.Frame^);
    Exit;
  B1085:
    begin D.Step(1179); goto B1179 end;
  B1087:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 1092;
    D.Enter(19,v3);
    Exit;
  B1092:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    D.ResultWord(v3);
    PC := 1097;
    D.Enter(20,D.Frame^);
    Exit;
  B1097:
    D.ResultWord(40);
    PC := 1100;
    D.Enter(9,D.Frame^);
    Exit;
  B1100:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 1102;
    D.Enter(12,D.Frame^);
    Exit;
  B1102:
    begin D.Step(1179); goto B1179 end;
  B1104:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 1109;
    D.Enter(19,v3);
    Exit;
  B1109:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    D.ResultWord(33);
    PC := 1113;
    D.Enter(9,D.Frame^);
    Exit;
  B1113:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 1115;
    D.Enter(12,D.Frame^);
    Exit;
  B1115:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.ResultWord(v2);
    PC := 1118;
    D.Enter(12,D.Frame^);
    Exit;
  B1118:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 1121;
    D.Enter(12,D.Frame^);
    Exit;
  B1121:
    begin D.Step(1179); goto B1179 end;
  B1123:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 1128;
    D.Enter(19,v3);
    Exit;
  B1128:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    D.ResultWord(35);
    PC := 1132;
    D.Enter(9,D.Frame^);
    Exit;
  B1132:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 1134;
    D.Enter(12,D.Frame^);
    Exit;
  B1134:
    begin D.Step(1179); goto B1179 end;
  B1136:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 1141;
    D.Enter(19,v3);
    Exit;
  B1141:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    D.ResultWord(43);
    PC := 1145;
    D.Enter(9,D.Frame^);
    Exit;
  B1145:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 1147;
    D.Enter(12,D.Frame^);
    Exit;
  B1147:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := LongInt(Int64(v2) - (1));
    D.ResultWord(v3);
    PC := 1152;
    D.Enter(12,D.Frame^);
    Exit;
  B1152:
    begin D.Step(1179); goto B1179 end;
  B1154:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 1159;
    D.Enter(19,v3);
    Exit;
  B1159:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    D.ResultWord(38);
    PC := 1163;
    D.Enter(9,D.Frame^);
    Exit;
  B1163:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 1165;
    D.Enter(12,D.Frame^);
    Exit;
  B1165:
    begin D.Step(1179); goto B1179 end;
  B1167:
    D.ResultWord(41);
    PC := 1170;
    D.Enter(9,D.Frame^);
    Exit;
  B1170:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 1173;
    D.Enter(12,D.Frame^);
    Exit;
  B1173:
    begin D.Step(1179); goto B1179 end;
  B1175:
    v1 := D.Argument();
    D.Trap('TRAP 72');
    Exit;
  B1179:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(1200); goto B1200 end else begin D.Step(1185); goto B1185 end;
  B1185:
    D.ResultWord(54);
    PC := 1188;
    D.Enter(9,D.Frame^);
    Exit;
  B1188:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v3);
    PC := 1194;
    D.Enter(17,v4);
    Exit;
  B1194:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    PC := 1196;
    D.Enter(12,D.Frame^);
    Exit;
  B1196:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    D.ResultWord(v3);
    PC := 1200;
    D.Enter(12,D.Frame^);
    Exit;
  B1200:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(6)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Global(6);
    Inc(D.Words[D.Check(v3)],1);
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := Ord(v5 = 8);
    if v6=0 then begin D.Step(1241); goto B1241 end else begin D.Step(1212); goto B1212 end;
  B1212:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(1222); goto B1222 end else begin D.Step(1218); goto B1218 end;
  B1218:
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(1226); goto B1226 end;
  B1222:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    begin D.Step(1226); goto B1226 end;
  B1226:
    v1 := D.Words[D.Global(7)];
    if v1=0 then begin D.Step(1234); goto B1234 end else begin D.Step(1229); goto B1229 end;
  B1229:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (6));
    D.ResultWord(v2);
    PC := 1234;
    D.Enter(22,D.Frame^);
    Exit;
  B1234:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1241;
    D.Enter(23,D.Frame^);
    Exit;
  B1241:
    v1 := D.Words[D.Global(6)];
    v2 := LongInt(Int64(v1) - (1));
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine24;
  label B1245, B1253, B1257, B1260, B1264, B1267, B1269, B1272, B1277, B1279, B1283, B1286, B1289, B1294, B1297, B1304;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1245: goto B1245;
      1253: goto B1253;
      1257: goto B1257;
      1260: goto B1260;
      1264: goto B1264;
      1267: goto B1267;
      1269: goto B1269;
      1272: goto B1272;
      1277: goto B1277;
      1279: goto B1279;
      1283: goto B1283;
      1286: goto B1286;
      1289: goto B1289;
      1294: goto B1294;
      1297: goto B1297;
      1304: goto B1304;
    else D.Trap('invalid continuation') end;
  B1245:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v3);
    PC := 1253;
    D.Enter(19,v4);
    Exit;
  B1253:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Global(7)];
    if v2=0 then begin D.ResultWord(0); begin D.Step(1260); goto B1260 end end else begin D.Step(1257); goto B1257 end;
  B1257:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2=0);
    D.ResultWord(v3);
    begin D.Step(1260); goto B1260 end;
  B1260:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    if v1=0 then begin D.Step(1269); goto B1269 end else begin D.Step(1264); goto B1264 end;
  B1264:
    D.ResultWord(49);
    PC := 1267;
    D.Enter(9,D.Frame^);
    Exit;
  B1267:
    begin D.Step(1272); goto B1272 end;
  B1269:
    D.ResultWord(50);
    PC := 1272;
    D.Enter(9,D.Frame^);
    Exit;
  B1272:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 1277;
    D.Enter(17,v3);
    Exit;
  B1277:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 1279;
    D.Enter(12,D.Frame^);
    Exit;
  B1279:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := -(v2);
    D.ResultWord(v3);
    PC := 1283;
    D.Enter(12,D.Frame^);
    Exit;
  B1283:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.ResultWord(v2);
    PC := 1286;
    D.Enter(12,D.Frame^);
    Exit;
  B1286:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=0 then begin D.Step(1304); goto B1304 end else begin D.Step(1289); goto B1289 end;
  B1289:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    PC := 1294;
    D.Invoke(D.Target(5),28);
    Exit;
  B1294:
    v1 := D.Argument();
    v2 := LongInt(Cardinal(v1) shl (2 and 31));
    D.ResultWord(v2);
    PC := 1297;
    D.Enter(12,D.Frame^);
    Exit;
  B1297:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Token(0,9);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1304;
    D.Invoke(D.Target(6),81);
    Exit;
  B1304:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine25;
  label B1305, B1319, B1322, B1327, B1329, B1334, B1338, B1343, B1345, B1348, B1349, B1353, B1354, B1359, B1363, B1368, B1370, B1373, B1376, B1381, B1382, B1383, B1389, B1390, B1395, B1399, B1404, B1406, B1409, B1412, B1413, B1416, B1421, B1424, B1425, B1428, B1429, B1430, B1433;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1305: goto B1305;
      1319: goto B1319;
      1322: goto B1322;
      1327: goto B1327;
      1329: goto B1329;
      1334: goto B1334;
      1338: goto B1338;
      1343: goto B1343;
      1345: goto B1345;
      1348: goto B1348;
      1349: goto B1349;
      1353: goto B1353;
      1354: goto B1354;
      1359: goto B1359;
      1363: goto B1363;
      1368: goto B1368;
      1370: goto B1370;
      1373: goto B1373;
      1376: goto B1376;
      1381: goto B1381;
      1382: goto B1382;
      1383: goto B1383;
      1389: goto B1389;
      1390: goto B1390;
      1395: goto B1395;
      1399: goto B1399;
      1404: goto B1404;
      1406: goto B1406;
      1409: goto B1409;
      1412: goto B1412;
      1413: goto B1413;
      1416: goto B1416;
      1421: goto B1421;
      1424: goto B1424;
      1425: goto B1425;
      1428: goto B1428;
      1429: goto B1429;
      1430: goto B1430;
      1433: goto B1433;
    else D.Trap('invalid continuation') end;
  B1305:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+17;
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    v5 := Ord((v4>=0) and (v4<=7));
    D.ResultWord(v4);
    if v5=0 then begin D.Step(1429); goto B1429 end else begin D.Step(1319); goto B1319 end;
  B1319:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1322:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    PC := 1327;
    D.Invoke(D.Target(5),23);
    Exit;
  B1327:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1349); goto B1349 end else begin D.Step(1329); goto B1329 end;
  B1329:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 1334;
    D.Enter(19,v3);
    Exit;
  B1334:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    D.ResultWord(48);
    PC := 1338;
    D.Enter(9,D.Frame^);
    Exit;
  B1338:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 1343;
    D.Enter(17,v3);
    Exit;
  B1343:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 1345;
    D.Enter(12,D.Frame^);
    Exit;
  B1345:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.ResultWord(v2);
    PC := 1348;
    D.Enter(12,D.Frame^);
    Exit;
  B1348:
    D.ReturnFrame();
    Exit;
  B1349:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 1353;
    D.Enter(24,v2);
    Exit;
  B1353:
    D.ReturnFrame();
    Exit;
  B1354:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 1359;
    D.Enter(19,v3);
    Exit;
  B1359:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    D.ResultWord(52);
    PC := 1363;
    D.Enter(9,D.Frame^);
    Exit;
  B1363:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 1368;
    D.Enter(17,v3);
    Exit;
  B1368:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 1370;
    D.Enter(12,D.Frame^);
    Exit;
  B1370:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.ResultWord(v2);
    PC := 1373;
    D.Enter(12,D.Frame^);
    Exit;
  B1373:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.ResultWord(v2);
    PC := 1376;
    D.Enter(12,D.Frame^);
    Exit;
  B1376:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 1381;
    D.Enter(18,v3);
    Exit;
  B1381:
    PC := 1382;
    D.Enter(12,D.Frame^);
    Exit;
  B1382:
    D.ReturnFrame();
    Exit;
  B1383:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord((Cardinal(5)<32) and Odd(Cardinal(v2) shr (5 and 31)));
    if v3=0 then begin D.Step(1390); goto B1390 end else begin D.Step(1389); goto B1389 end;
  B1389:
    D.ReturnFrame();
    Exit;
  B1390:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 1395;
    D.Enter(19,v3);
    Exit;
  B1395:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    D.ResultWord(53);
    PC := 1399;
    D.Enter(9,D.Frame^);
    Exit;
  B1399:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 1404;
    D.Enter(17,v3);
    Exit;
  B1404:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 1406;
    D.Enter(12,D.Frame^);
    Exit;
  B1406:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.ResultWord(v2);
    PC := 1409;
    D.Enter(12,D.Frame^);
    Exit;
  B1409:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.ResultWord(v2);
    PC := 1412;
    D.Enter(12,D.Frame^);
    Exit;
  B1412:
    D.ReturnFrame();
    Exit;
  B1413:
    D.ResultWord(55);
    PC := 1416;
    D.Enter(9,D.Frame^);
    Exit;
  B1416:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 1421;
    D.Enter(17,v3);
    Exit;
  B1421:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.ResultWord(v2);
    PC := 1424;
    D.Enter(12,D.Frame^);
    Exit;
  B1424:
    D.ReturnFrame();
    Exit;
  B1425:
    D.Trap('TRAP 72');
    Exit;
  B1428:
    D.ReturnFrame();
    Exit;
  B1429:
    v1 := D.Argument();
    begin D.Step(1430); goto B1430 end;
  B1430:
    D.Trap('TRAP 72');
    Exit;
  B1433:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B1434, B1453, B1454, B1459, B1467, B1471, B1474, B1479, B1485, B1492, B1496, B1504, B1507, B1511, B1513, B1516, B1521, B1524, B1529, B1535, B1542, B1545, B1550, B1556, B1558, B1562, B1566, B1569, B1571, B1573, B1578, B1586, B1589, B1591, B1599, B1602, B1604, B1607, B1612;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1434: goto B1434;
      1453: goto B1453;
      1454: goto B1454;
      1459: goto B1459;
      1467: goto B1467;
      1471: goto B1471;
      1474: goto B1474;
      1479: goto B1479;
      1485: goto B1485;
      1492: goto B1492;
      1496: goto B1496;
      1504: goto B1504;
      1507: goto B1507;
      1511: goto B1511;
      1513: goto B1513;
      1516: goto B1516;
      1521: goto B1521;
      1524: goto B1524;
      1529: goto B1529;
      1535: goto B1535;
      1542: goto B1542;
      1545: goto B1545;
      1550: goto B1550;
      1556: goto B1556;
      1558: goto B1558;
      1562: goto B1562;
      1566: goto B1566;
      1569: goto B1569;
      1571: goto B1571;
      1573: goto B1573;
      1578: goto B1578;
      1586: goto B1586;
      1589: goto B1589;
      1591: goto B1591;
      1599: goto B1599;
      1602: goto B1602;
      1604: goto B1604;
      1607: goto B1607;
      1612: goto B1612;
    else D.Trap('invalid continuation') end;
  B1434:
    D.Reserve(6);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    v1 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+5)] := v1;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v2 := D.ExternalWord(D.Target(4),11);
    if v2=0 then begin D.Step(1454); goto B1454 end else begin D.Step(1453); goto B1453 end;
  B1453:
    D.ReturnFrame();
    Exit;
  B1454:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 1459;
    D.Invoke(D.Target(3),11);
    Exit;
  B1459:
    v1 := D.ExternalWord(D.Target(5),2);
    v2 := D.Words[D.Check(Int64(v1)+9)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Global(7)];
    if v3=0 then begin D.Step(1471); goto B1471 end else begin D.Step(1467); goto B1467 end;
  B1467:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v2);
    PC := 1471;
    D.Enter(15,D.Frame^);
    Exit;
  B1471:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(1474); goto B1474 end;
  B1474:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1521); goto B1521 end else begin D.Step(1479); goto B1479 end;
  B1479:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := Ord(v2 = 8);
    if v3=0 then begin D.Step(1516); goto B1516 end else begin D.Step(1485); goto B1485 end;
  B1485:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord((Cardinal(8)<32) and Odd(Cardinal(v2) shr (8 and 31)));
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(1516); goto B1516 end else begin D.Step(1492); goto B1492 end;
  B1492:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    PC := 1496;
    D.Enter(19,D.Frame^);
    Exit;
  B1496:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := Ord(v4 <> v5);
    if v6=0 then begin D.Step(1516); goto B1516 end else begin D.Step(1504); goto B1504 end;
  B1504:
    D.ResultWord(54);
    PC := 1507;
    D.Enter(9,D.Frame^);
    Exit;
  B1507:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 1511;
    D.Enter(17,D.Frame^);
    Exit;
  B1511:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 1513;
    D.Enter(12,D.Frame^);
    Exit;
  B1513:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.ResultWord(v2);
    PC := 1516;
    D.Enter(12,D.Frame^);
    Exit;
  B1516:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(1474); goto B1474 end;
  B1521:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(1524); goto B1524 end;
  B1524:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1550); goto B1550 end else begin D.Step(1529); goto B1529 end;
  B1529:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := Ord(v2 <> 8);
    if v3=0 then begin D.Step(1545); goto B1545 end else begin D.Step(1535); goto B1535 end;
  B1535:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord((Cardinal(8)<32) and Odd(Cardinal(v2) shr (8 and 31)));
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(1545); goto B1545 end else begin D.Step(1542); goto B1542 end;
  B1542:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 1545;
    D.Enter(25,D.Frame^);
    Exit;
  B1545:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(1524); goto B1524 end;
  B1550:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1556;
    D.Invoke(D.Target(3),14);
    Exit;
  B1556:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1573); goto B1573 end else begin D.Step(1558); goto B1558 end;
  B1558:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.ResultWord(v2);
    PC := 1562;
    D.Enter(19,D.Frame^);
    Exit;
  B1562:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    D.ResultWord(42);
    PC := 1566;
    D.Enter(9,D.Frame^);
    Exit;
  B1566:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 1569;
    D.Enter(12,D.Frame^);
    Exit;
  B1569:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 1571;
    D.Enter(12,D.Frame^);
    Exit;
  B1571:
    begin D.Step(1550); goto B1550 end;
  B1573:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 1578;
    D.Invoke(D.Target(3),12);
    Exit;
  B1578:
    v1 := D.ExternalWord(D.Target(5),2);
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := Ord(v2 = 5);
    if v3=0 then begin D.Step(1591); goto B1591 end else begin D.Step(1586); goto B1586 end;
  B1586:
    D.ResultWord(85);
    PC := 1589;
    D.Enter(9,D.Frame^);
    Exit;
  B1589:
    begin D.Step(1607); goto B1607 end;
  B1591:
    v1 := D.ExternalWord(D.Target(5),2);
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := Ord(v2 = 7);
    if v3=0 then begin D.Step(1604); goto B1604 end else begin D.Step(1599); goto B1599 end;
  B1599:
    D.ResultWord(84);
    PC := 1602;
    D.Enter(9,D.Frame^);
    Exit;
  B1602:
    begin D.Step(1607); goto B1607 end;
  B1604:
    D.Trap('TRAP 72');
    Exit;
  B1607:
    v1 := D.ExternalWord(D.Target(5),2);
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.ResultWord(v2);
    PC := 1612;
    D.Enter(12,D.Frame^);
    Exit;
  B1612:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine26;
  label B1613;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1613: goto B1613;
    else D.Trap('invalid continuation') end;
  B1613:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Global(3)];
    v4 := D.Words[D.Global(5)];
    v5 := D.Words[D.Global(4)];
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v3,v4)];
    D.Words[D.Check(Int64(v2)+0)] := v6;
    v7 := D.Global(5);
    Inc(D.Words[D.Check(v7)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine27;
  label B1625;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1625: goto B1625;
    else D.Trap('invalid continuation') end;
  B1625:
    v1 := D.Global(5);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(3)];
    v3 := D.Words[D.Global(5)];
    v4 := LongInt(Int64(v3) - (1));
    v5 := D.Words[D.Global(4)];
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v2,v4)];
    D.ResultWord(v6);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine28;
  label B1636;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      1636: goto B1636;
    else D.Trap('invalid continuation') end;
  B1636:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Global(3)];
    v4 := D.Words[D.Global(5)];
    v5 := D.Words[D.Global(4)];
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v3,v4)];
    v7 := D.Words[D.Global(3)];
    v8 := D.Words[D.Global(5)];
    v9 := LongInt(Int64(v8) + (1));
    v10 := D.Words[D.Global(4)];
    if (v9<0) or (v9>v10) then D.Trap('range');
    v11 := D.Bytes[D.ByteIndex(v7,v9)];
    v12 := LongInt(Cardinal(v11) shl (8 and 31));
    v13 := LongInt(Int64(v6) + (v12));
    D.Words[D.Check(Int64(v2)+0)] := v13;
    v14 := D.Global(5);
    Inc(D.Words[D.Check(v14)],2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine29;
  label B1659, B1666, B1670;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1659: goto B1659;
      1666: goto B1666;
      1670: goto B1670;
    else D.Trap('invalid continuation') end;
  B1659:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Check(D.Frame^+6);
    D.ResultWord(v2);
    PC := 1666;
    D.Enter(28,D.Frame^);
    Exit;
  B1666:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 1670;
    D.Enter(28,D.Frame^);
    Exit;
  B1670:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(RolDWord(Cardinal(v3),16 and 31));
    v5 := v2 or (v4);
    D.Words[D.Check(Int64(v1)+0)] := v5;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine30;
  label B1679, B1696, B1704, B1709, B1712, B1713, B1719, B1722, B1728, B1734, B1737, B1738, B1744, B1747, B1748, B1751;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      1679: goto B1679;
      1696: goto B1696;
      1704: goto B1704;
      1709: goto B1709;
      1712: goto B1712;
      1713: goto B1713;
      1719: goto B1719;
      1722: goto B1722;
      1728: goto B1728;
      1734: goto B1734;
      1737: goto B1737;
      1738: goto B1738;
      1744: goto B1744;
      1747: goto B1747;
      1748: goto B1748;
      1751: goto B1751;
    else D.Trap('invalid continuation') end;
  B1679:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Global(3)];
    v4 := D.Words[D.Global(5)];
    v5 := D.Words[D.Global(4)];
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v3,v4)];
    D.Words[D.Check(Int64(v2)+0)] := v6;
    v7 := D.Global(5);
    Inc(D.Words[D.Check(v7)],1);
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    v10 := Ord(v9 >= 8);
    if v10=0 then begin D.Step(1704); goto B1704 end else begin D.Step(1696); goto B1696 end;
  B1696:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) - (128));
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.ReturnFrame();
    Exit;
  B1704:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1713); goto B1713 end else begin D.Step(1709); goto B1709 end;
  B1709:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1712;
    D.Enter(26,D.Frame^);
    Exit;
  B1712:
    D.ReturnFrame();
    Exit;
  B1713:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(1728); goto B1728 end else begin D.Step(1719); goto B1719 end;
  B1719:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1722;
    D.Enter(26,D.Frame^);
    Exit;
  B1722:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := -(v2);
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.ReturnFrame();
    Exit;
  B1728:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(1738); goto B1738 end else begin D.Step(1734); goto B1734 end;
  B1734:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1737;
    D.Enter(28,D.Frame^);
    Exit;
  B1737:
    D.ReturnFrame();
    Exit;
  B1738:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 3);
    if v3=0 then begin D.Step(1748); goto B1748 end else begin D.Step(1744); goto B1744 end;
  B1744:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1747;
    D.Enter(29,D.Frame^);
    Exit;
  B1747:
    D.ReturnFrame();
    Exit;
  B1748:
    D.Trap('TRAP 72');
    Exit;
  B1751:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine31;
  label B1752, B1767, B1772, B1775, B1795, B1798, B1801;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      1752: goto B1752;
      1767: goto B1767;
      1772: goto B1772;
      1775: goto B1775;
      1795: goto B1795;
      1798: goto B1798;
      1801: goto B1801;
    else D.Trap('invalid continuation') end;
  B1752:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 0;
    v3 := D.Words[D.Global(3)];
    v4 := D.Words[D.Global(5)];
    v5 := D.Words[D.Global(4)];
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v3,v4)];
    D.Words[D.Check(D.Frame^+7)] := v6;
    v7 := D.Global(5);
    Inc(D.Words[D.Check(v7)],1);
    begin D.Step(1767); goto B1767 end;
  B1767:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(1795); goto B1795 end else begin D.Step(1772); goto B1772 end;
  B1772:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=0 then begin D.Step(1795); goto B1795 end else begin D.Step(1775); goto B1775 end;
  B1775:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v4);
    v5 := D.Words[D.Global(3)];
    v6 := D.Words[D.Global(5)];
    v7 := D.Words[D.Global(4)];
    if (v6<0) or (v6>v7) then D.Trap('range');
    v8 := D.Bytes[D.ByteIndex(v5,v6)];
    D.Words[D.Check(D.Frame^+7)] := v8;
    v9 := D.Global(5);
    Inc(D.Words[D.Check(v9)],1);
    v10 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v10)],1);
    begin D.Step(1767); goto B1767 end;
  B1795:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=0 then begin D.Step(1801); goto B1801 end else begin D.Step(1798); goto B1798 end;
  B1798:
    D.Trap('TRAP 72');
    Exit;
  B1801:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v4);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine33;
  label B1808, B1821, B1838;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      1808: goto B1808;
      1821: goto B1821;
      1838: goto B1838;
    else D.Trap('invalid continuation') end;
  B1808:
    D.Reserve(2);
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+9)];
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := Ord(v2 <= v4);
    if v5=0 then begin D.Step(1838); goto B1838 end else begin D.Step(1821); goto B1821 end;
  B1821:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+9)];
    if (v3<0) or (v3>v5) then D.Trap('range');
    D.Words[D.Check(Int64(v2)+(v3))] := 2147483520;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := LongInt(Int64(v6) + (1));
    D.Words[D.Check(D.Frame^+4)] := v7;
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := Ord(v7 > v8);
    if v9=0 then begin D.Step(1821); goto B1821 end else begin D.Step(1838); goto B1838 end;
  B1838:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine34;
  label B1839, B1847, B1861, B1864, B1876, B1879;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      1839: goto B1839;
      1847: goto B1847;
      1861: goto B1861;
      1864: goto B1864;
      1876: goto B1876;
      1879: goto B1879;
    else D.Trap('invalid continuation') end;
  B1839:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+10)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+9)];
    v6 := Ord(v3 > v5);
    if v6=0 then begin D.Step(1864); goto B1864 end else begin D.Step(1847); goto B1847 end;
  B1847:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (8));
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := LongInt(Int64(v3) + (9));
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+9)];
    v7 := D.Check(Int64(v6)+129);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v7);
    D.ResultWord(4);
    PC := 1861;
    D.Invoke(D.Target(3),9);
    Exit;
  B1861:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 1864;
    D.Enter(33,v1);
    Exit;
  B1864:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+10)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+9)];
    if (v4<0) or (v4>v6) then D.Trap('range');
    v7 := D.Words[D.Check(Int64(v2)+(v4))];
    v8 := Ord(v7 <> 2147483520);
    if v8=0 then begin D.Step(1879); goto B1879 end else begin D.Step(1876); goto B1876 end;
  B1876:
    D.Trap('TRAP 72');
    Exit;
  B1879:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+10)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+8)];
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+10)];
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := D.Words[D.Check(Int64(v8)+9)];
    if (v7<0) or (v7>v9) then D.Trap('range');
    v10 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v5)+(v7))] := v10;
    v11 := D.Words[D.Check(D.Frame^)];
    v12 := LongInt(Int64(v11) + (10));
    Inc(D.Words[D.Check(v12)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine35;
  label B1897, B1904, B1919, B1922;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      1897: goto B1897;
      1904: goto B1904;
      1919: goto B1919;
      1922: goto B1922;
    else D.Trap('invalid continuation') end;
  B1897:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Check(D.Frame^+5);
    D.ResultWord(v2);
    PC := 1904;
    D.Enter(30,D.Frame^);
    Exit;
  B1904:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+9)];
    if (v4<0) or (v4>v6) then D.Trap('range');
    v7 := D.Words[D.Check(Int64(v3)+(v4))];
    D.Words[D.Check(Int64(v1)+0)] := v7;
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    v10 := Ord(v9 = 2147483520);
    if v10=0 then begin D.Step(1922); goto B1922 end else begin D.Step(1919); goto B1919 end;
  B1919:
    D.Trap('TRAP 72');
    Exit;
  B1922:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine36;
  label B1923, B1930, B1933;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      1923: goto B1923;
      1930: goto B1930;
      1933: goto B1933;
    else D.Trap('invalid continuation') end;
  B1923:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := Ord(v2 >= v4);
    if v5=0 then begin D.Step(1933); goto B1933 end else begin D.Step(1930); goto B1930 end;
  B1930:
    D.Trap('TRAP 72');
    Exit;
  B1933:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    if (v3<0) or (v3>v5) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v2)+(v3))];
    v7 := D.Words[D.Check(Int64(v6)+9)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    D.ResultWord(v8);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine37;
  label B1943, B1968, B1978, B1995, B2012, B2022, B2039;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40: LongInt;
  begin
    case PC of
      1943: goto B1943;
      1968: goto B1968;
      1978: goto B1978;
      1995: goto B1995;
      2012: goto B2012;
      2022: goto B2022;
      2039: goto B2039;
    else D.Trap('invalid continuation') end;
  B1943:
    D.Reserve(2);
    v1 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v1)+10)] := 32;
    v2 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v2)+7)] := 0;
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := LongInt(Int64(v3) + (5));
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := LongInt(Int64(v5) + (6));
    v7 := -(1);
    D.Words[D.Check(Int64(v6)+0)] := v7;
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(32);
    D.ResultWord(4);
    PC := 1968;
    D.Invoke(D.Target(3),9);
    Exit;
  B1968:
    D.Words[D.Check(D.Frame^+4)] := 0;
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(1995); goto B1995 end else begin D.Step(1978); goto B1978 end;
  B1978:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    if (v3<0) or (v3>v5) then D.Trap('range');
    D.Words[D.Check(Int64(v2)+(v3))] := 2147483520;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := LongInt(Int64(v6) + (1));
    D.Words[D.Check(D.Frame^+4)] := v7;
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := Ord(v7 > v8);
    if v9=0 then begin D.Step(1978); goto B1978 end else begin D.Step(1995); goto B1995 end;
  B1995:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (8));
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := LongInt(Int64(v3) + (9));
    v5 := -(1);
    D.Words[D.Check(Int64(v4)+0)] := v5;
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(256);
    D.ResultWord(4);
    PC := 2012;
    D.Invoke(D.Target(3),9);
    Exit;
  B2012:
    D.Words[D.Check(D.Frame^+4)] := 0;
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(2039); goto B2039 end else begin D.Step(2022); goto B2022 end;
  B2022:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+9)];
    if (v3<0) or (v3>v5) then D.Trap('range');
    D.Words[D.Check(Int64(v2)+(v3))] := 2147483520;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := LongInt(Int64(v6) + (1));
    D.Words[D.Check(D.Frame^+4)] := v7;
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := Ord(v7 > v8);
    if v9=0 then begin D.Step(2022); goto B2022 end else begin D.Step(2039); goto B2039 end;
  B2039:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+9)];
    if (1<0) or (1>v4) then D.Trap('range');
    v5 := D.ExternalWord(D.Target(5),14);
    D.Words[D.Check(Int64(v2)+(1))] := v5;
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+8)];
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := D.Words[D.Check(Int64(v8)+9)];
    if (2<0) or (2>v9) then D.Trap('range');
    v10 := D.ExternalWord(D.Target(5),15);
    D.Words[D.Check(Int64(v7)+(2))] := v10;
    v11 := D.Words[D.Check(D.Frame^)];
    v12 := D.Words[D.Check(Int64(v11)+8)];
    v13 := D.Words[D.Check(D.Frame^)];
    v14 := D.Words[D.Check(Int64(v13)+9)];
    if (3<0) or (3>v14) then D.Trap('range');
    v15 := D.ExternalWord(D.Target(5),7);
    D.Words[D.Check(Int64(v12)+(3))] := v15;
    v16 := D.Words[D.Check(D.Frame^)];
    v17 := D.Words[D.Check(Int64(v16)+8)];
    v18 := D.Words[D.Check(D.Frame^)];
    v19 := D.Words[D.Check(Int64(v18)+9)];
    if (4<0) or (4>v19) then D.Trap('range');
    v20 := D.ExternalWord(D.Target(5),8);
    D.Words[D.Check(Int64(v17)+(4))] := v20;
    v21 := D.Words[D.Check(D.Frame^)];
    v22 := D.Words[D.Check(Int64(v21)+8)];
    v23 := D.Words[D.Check(D.Frame^)];
    v24 := D.Words[D.Check(Int64(v23)+9)];
    if (5<0) or (5>v24) then D.Trap('range');
    v25 := D.ExternalWord(D.Target(5),11);
    D.Words[D.Check(Int64(v22)+(5))] := v25;
    v26 := D.Words[D.Check(D.Frame^)];
    v27 := D.Words[D.Check(Int64(v26)+8)];
    v28 := D.Words[D.Check(D.Frame^)];
    v29 := D.Words[D.Check(Int64(v28)+9)];
    if (6<0) or (6>v29) then D.Trap('range');
    v30 := D.ExternalWord(D.Target(5),9);
    D.Words[D.Check(Int64(v27)+(6))] := v30;
    v31 := D.Words[D.Check(D.Frame^)];
    v32 := D.Words[D.Check(Int64(v31)+8)];
    v33 := D.Words[D.Check(D.Frame^)];
    v34 := D.Words[D.Check(Int64(v33)+9)];
    if (7<0) or (7>v34) then D.Trap('range');
    v35 := D.ExternalWord(D.Target(5),12);
    D.Words[D.Check(Int64(v32)+(7))] := v35;
    v36 := D.Words[D.Check(D.Frame^)];
    v37 := D.Words[D.Check(Int64(v36)+8)];
    v38 := D.Words[D.Check(D.Frame^)];
    v39 := D.Words[D.Check(Int64(v38)+9)];
    if (8<0) or (8>v39) then D.Trap('range');
    v40 := D.ExternalWord(D.Target(5),13);
    D.Words[D.Check(Int64(v37)+(8))] := v40;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine38;
  label B2120, B2126, B2133;
  var v1, v2: LongInt;
  begin
    case PC of
      2120: goto B2120;
      2126: goto B2126;
      2133: goto B2133;
    else D.Trap('invalid continuation') end;
  B2120:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    D.ResultWord(v2);
    D.ResultWord(255);
    PC := 2126;
    D.Enter(31,D.Frame^);
    Exit;
  B2126:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    D.ResultWord(v2);
    D.ResultWord(255);
    PC := 2133;
    D.Invoke(D.Target(4),1);
    Exit;
  B2133:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine39;
  label B2134, B2144, B2147, B2150, B2153;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      2134: goto B2134;
      2144: goto B2144;
      2147: goto B2147;
      2150: goto B2150;
      2153: goto B2153;
    else D.Trap('invalid continuation') end;
  B2134:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := Ord(v4 = 10);
    if v5=0 then begin D.ResultWord(0); begin D.Step(2147); goto B2147 end end else begin D.Step(2144); goto B2144 end;
  B2144:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2=0);
    D.ResultWord(v3);
    begin D.Step(2147); goto B2147 end;
  B2147:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2153); goto B2153 end else begin D.Step(2150); goto B2150 end;
  B2150:
    D.Trap('TRAP 72');
    Exit;
  B2153:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+3)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine41;
  label B2157, B2162, B2167, B2178, B2180;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      2157: goto B2157;
      2162: goto B2162;
      2167: goto B2167;
      2178: goto B2178;
      2180: goto B2180;
    else D.Trap('invalid continuation') end;
  B2157:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    begin D.Step(2162); goto B2162 end;
  B2162:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(2180); goto B2180 end else begin D.Step(2167); goto B2167 end;
  B2167:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.Words[D.Check(D.Frame^+4)] := v3;
    v4 := D.Check(D.Frame^+5);
    D.ResultWord(v4);
    D.ResultWord(5);
    PC := 2178;
    D.Invoke(D.Target(3),8);
    Exit;
  B2178:
    begin D.Step(2162); goto B2162 end;
  B2180:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine42;
  label B2181, B2186, B2191, B2200, B2206, B2208;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      2181: goto B2181;
      2186: goto B2186;
      2191: goto B2191;
      2200: goto B2200;
      2206: goto B2206;
      2208: goto B2208;
    else D.Trap('invalid continuation') end;
  B2181:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    begin D.Step(2186); goto B2186 end;
  B2186:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(2208); goto B2208 end else begin D.Step(2191); goto B2191 end;
  B2191:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.Words[D.Check(D.Frame^+4)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v4);
    PC := 2200;
    D.Invoke(D.Target(5),10);
    Exit;
  B2200:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(10);
    PC := 2206;
    D.Invoke(D.Target(3),8);
    Exit;
  B2206:
    begin D.Step(2186); goto B2186 end;
  B2208:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine40;
  label B2209, B2222, B2223, B2241, B2244, B2249, B2256, B2258, B2265, B2272, B2274, B2278, B2280, B2284, B2291, B2293, B2300, B2302, B2306, B2311;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      2209: goto B2209;
      2222: goto B2222;
      2223: goto B2223;
      2241: goto B2241;
      2244: goto B2244;
      2249: goto B2249;
      2256: goto B2256;
      2258: goto B2258;
      2265: goto B2265;
      2272: goto B2272;
      2274: goto B2274;
      2278: goto B2278;
      2280: goto B2280;
      2284: goto B2284;
      2291: goto B2291;
      2293: goto B2293;
      2300: goto B2300;
      2302: goto B2302;
      2306: goto B2306;
      2311: goto B2311;
    else D.Trap('invalid continuation') end;
  B2209:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+25;
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := Ord(v4 = v5);
    if v6=0 then begin D.Step(2223); goto B2223 end else begin D.Step(2222); goto B2222 end;
  B2222:
    D.ReturnFrame();
    Exit;
  B2223:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+9)];
    if (v4<0) or (v4>v6) then D.Trap('range');
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+(v4))] := v7;
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(Int64(v8)+5)];
    v10 := LongInt(Int64(v9) - (8));
    v11 := Ord((v10>=0) and (v10<=10));
    D.ResultWord(v10);
    if v11=0 then begin D.Step(2302); goto B2302 end else begin D.Step(2241); goto B2241 end;
  B2241:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B2244:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.ResultWord(v3);
    PC := 2249;
    D.Enter(42,D.Frame^);
    Exit;
  B2249:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (6));
    D.ResultWord(v2);
    D.ResultWord(6);
    PC := 2256;
    D.Invoke(D.Target(3),8);
    Exit;
  B2256:
    begin D.Step(2306); goto B2306 end;
  B2258:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 2265;
    D.Enter(40,v5);
    Exit;
  B2265:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 2272;
    D.Enter(40,v5);
    Exit;
  B2272:
    begin D.Step(2306); goto B2306 end;
  B2274:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.ResultWord(v2);
    PC := 2278;
    D.Enter(41,D.Frame^);
    Exit;
  B2278:
    begin D.Step(2306); goto B2306 end;
  B2280:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.ResultWord(v2);
    PC := 2284;
    D.Enter(41,D.Frame^);
    Exit;
  B2284:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 2291;
    D.Enter(40,v5);
    Exit;
  B2291:
    begin D.Step(2306); goto B2306 end;
  B2293:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 2300;
    D.Enter(40,v5);
    Exit;
  B2300:
    begin D.Step(2306); goto B2306 end;
  B2302:
    v1 := D.Argument();
    D.Trap('TRAP 72');
    Exit;
  B2306:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 2311;
    D.Invoke(D.Target(5),3);
    Exit;
  B2311:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine43;
  label B2312, B2333, B2336, B2346, B2348, B2356, B2359, B2368, B2376, B2381, B2382, B2392;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      2312: goto B2312;
      2333: goto B2333;
      2336: goto B2336;
      2346: goto B2346;
      2348: goto B2348;
      2356: goto B2356;
      2359: goto B2359;
      2368: goto B2368;
      2376: goto B2376;
      2381: goto B2381;
      2382: goto B2382;
      2392: goto B2392;
    else D.Trap('invalid continuation') end;
  B2312:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+6)];
    if (v5<0) or (v5>v7) then D.Trap('range');
    v8 := D.Words[D.Check(Int64(v4)+(v5))];
    D.Words[D.Check(D.Frame^+6)] := v8;
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := Ord(v9 = 2147483520);
    if v10=0 then begin D.Step(2336); goto B2336 end else begin D.Step(2333); goto B2333 end;
  B2333:
    D.Trap('TRAP 72');
    Exit;
  B2336:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Check(D.Frame^+7);
    D.ResultWord(v2);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 2346;
    D.Invoke(D.Target(5),13);
    Exit;
  B2346:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2382); goto B2382 end else begin D.Step(2348); goto B2348 end;
  B2348:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+8)];
    v6 := Ord(v3 <> v5);
    if v6=0 then begin D.Step(2359); goto B2359 end else begin D.Step(2356); goto B2356 end;
  B2356:
    D.Trap('TRAP 72');
    Exit;
  B2359:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := Ord((Cardinal(v3)<32) and Odd(Cardinal(298) shr (v3 and 31)));
    if v4=0 then begin D.Step(2392); goto B2392 end else begin D.Step(2368); goto B2368 end;
  B2368:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 2376;
    D.Enter(40,v6);
    Exit;
  B2376:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(10);
    PC := 2381;
    D.Invoke(D.Target(3),8);
    Exit;
  B2381:
    D.ReturnFrame();
    Exit;
  B2382:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    D.ResultWord(v2);
    D.ResultWord(v5);
    D.ResultWord(v7);
    PC := 2392;
    D.Invoke(D.Target(5),9);
    Exit;
  B2392:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine44;
  label B2393, B2409, B2428, B2439, B2450;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      2393: goto B2393;
      2409: goto B2409;
      2428: goto B2428;
      2439: goto B2439;
      2450: goto B2450;
    else D.Trap('invalid continuation') end;
  B2393:
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+4)] := 32;
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := Ord(v3 >= 32);
    if v4=0 then begin D.Step(2428); goto B2428 end else begin D.Step(2409); goto B2409 end;
  B2409:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+9)];
    if (v3<0) or (v3>v5) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v2)+(v3))];
    v7 := -(1);
    D.Words[D.Check(Int64(v6)+0)] := v7;
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := LongInt(Int64(v8) + (1));
    D.Words[D.Check(D.Frame^+4)] := v9;
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := Ord(v9 > v10);
    if v11=0 then begin D.Step(2409); goto B2409 end else begin D.Step(2428); goto B2428 end;
  B2428:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (8));
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := LongInt(Int64(v3) + (9));
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(4);
    PC := 2439;
    D.Invoke(D.Target(3),9);
    Exit;
  B2439:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (5));
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := LongInt(Int64(v3) + (6));
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(4);
    PC := 2450;
    D.Invoke(D.Target(3),9);
    Exit;
  B2450:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine46;
  label B2451, B2477, B2486, B2503;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      2451: goto B2451;
      2477: goto B2477;
      2486: goto B2486;
      2503: goto B2503;
    else D.Trap('invalid continuation') end;
  B2451:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(20);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(2);
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+1)] := v4;
    D.Words[D.Check(Int64(v3)+0)] := 79;
    v5 := D.Pool()+36;
    v6 := -(1);
    D.ResultWord(v5);
    D.ResultWord(16);
    D.ResultWord(2147483520);
    D.ResultWord(v6);
    PC := 2477;
    D.Invoke(D.Target(3),3);
    Exit;
  B2477:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(79);
    D.ResultWord(v2);
    PC := 2486;
    D.Invoke(D.Target(3),4);
    Exit;
  B2486:
    v1 := D.Pool()+41;
    v2 := D.Reserve(1);
    D.ResultWord(0);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.SaveValues();
    D.Store(v2);
    v3 := D.Take();
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    D.RestoreValues(v3);
    D.ResultWord(0);
    PC := 2503;
    D.Invoke(D.Target(4),7);
    Exit;
  B2503:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine45;
  label B2506, B2513, B2518, B2524, B2525, B2532, B2546, B2565, B2574, B2593, B2596, B2600, B2605, B2609, B2612, B2613, B2620, B2627, B2636, B2655, B2658, B2666, B2669, B2681, B2685, B2693, B2696;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      2506: goto B2506;
      2513: goto B2513;
      2518: goto B2518;
      2524: goto B2524;
      2525: goto B2525;
      2532: goto B2532;
      2546: goto B2546;
      2565: goto B2565;
      2574: goto B2574;
      2593: goto B2593;
      2596: goto B2596;
      2600: goto B2600;
      2605: goto B2605;
      2609: goto B2609;
      2612: goto B2612;
      2613: goto B2613;
      2620: goto B2620;
      2627: goto B2627;
      2636: goto B2636;
      2655: goto B2655;
      2658: goto B2658;
      2666: goto B2666;
      2669: goto B2669;
      2681: goto B2681;
      2685: goto B2685;
      2693: goto B2693;
      2696: goto B2696;
    else D.Trap('invalid continuation') end;
  B2506:
    D.Reserve(3);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 2513;
    D.Enter(38,v1);
    Exit;
  B2513:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 2518;
    D.Invoke(D.Target(5),19);
    Exit;
  B2518:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := Ord(v2 <> 7);
    if v3=0 then begin D.Step(2525); goto B2525 end else begin D.Step(2524); goto B2524 end;
  B2524:
    D.ReturnFrame();
    Exit;
  B2525:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := Ord(v2 > v4);
    if v5=0 then begin D.Step(2546); goto B2546 end else begin D.Step(2532); goto B2532 end;
  B2532:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (5));
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := LongInt(Int64(v3) + (6));
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+6)];
    v7 := D.Check(Int64(v6)+33);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v7);
    D.ResultWord(4);
    PC := 2546;
    D.Invoke(D.Target(3),9);
    Exit;
  B2546:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+6)];
    if (v4<0) or (v4>v6) then D.Trap('range');
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+(v4))] := v7;
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := LongInt(Int64(v8) + (7));
    Inc(D.Words[D.Check(v9)],1);
    v10 := D.Words[D.Check(D.Frame^)];
    v11 := D.Words[D.Check(Int64(v10)+11)];
    D.ResultWord(v11);
    D.ResultWord(255);
    PC := 2565;
    D.Enter(31,D.Frame^);
    Exit;
  B2565:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    v3 := D.Pool()+2;
    D.CompareText(v2,v3,v4,v5);
    v6 := Ord(v4 <> v5);
    if v6=0 then begin D.Step(2596); goto B2596 end else begin D.Step(2574); goto B2574 end;
  B2574:
    v1 := D.Pool()+42;
    v2 := D.Reserve(1);
    D.ResultWord(62);
    D.ResultWord(v1);
    D.ResultWord(5);
    D.SaveValues();
    D.Store(v2);
    v3 := D.Take();
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+11)];
    D.Words[D.Check(Int64(v3)+0)] := v5;
    D.RestoreValues(v3);
    D.ResultWord(0);
    PC := 2593;
    D.Invoke(D.Target(4),7);
    Exit;
  B2593:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B2596:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 2600;
    D.Enter(30,D.Frame^);
    Exit;
  B2600:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.SaveValues();
    PC := 2605;
    D.Invoke(D.Target(3),5);
    Exit;
  B2605:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := Ord(v3 > v2);
    if v4=0 then begin D.Step(2613); goto B2613 end else begin D.Step(2609); goto B2609 end;
  B2609:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 2612;
    D.Enter(46,D.Frame^);
    Exit;
  B2612:
    D.ReturnFrame();
    Exit;
  B2613:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(2658); goto B2658 end else begin D.Step(2620); goto B2620 end;
  B2620:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(2658); goto B2658 end else begin D.Step(2627); goto B2627 end;
  B2627:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+11)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(255);
    PC := 2636;
    D.Invoke(D.Target(4),2);
    Exit;
  B2636:
    v1 := D.Pool()+44;
    v2 := D.Reserve(1);
    D.ResultWord(78);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.SaveValues();
    D.Store(v2);
    v3 := D.Take();
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+11)];
    D.Words[D.Check(Int64(v3)+0)] := v5;
    D.RestoreValues(v3);
    D.ResultWord(0);
    PC := 2655;
    D.Invoke(D.Target(4),7);
    Exit;
  B2655:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B2658:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+2)] := v3;
    v4 := D.Check(D.Frame^+6);
    D.ResultWord(v4);
    PC := 2666;
    D.Enter(26,D.Frame^);
    Exit;
  B2666:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=0 then begin D.Step(2681); goto B2681 end else begin D.Step(2669); goto B2669 end;
  B2669:
    v1 := D.Pool()+45;
    v2 := -(1);
    D.ResultWord(61);
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2681;
    D.Invoke(D.Target(4),7);
    Exit;
  B2681:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    PC := 2685;
    D.Enter(30,D.Frame^);
    Exit;
  B2685:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := LongInt(Int64(v3) - (1));
    v5 := Ord(v1 <> v4);
    if v5=0 then begin D.Step(2696); goto B2696 end else begin D.Step(2693); goto B2693 end;
  B2693:
    D.Trap('TRAP 72');
    Exit;
  B2696:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine47;
  label B2697, B2711, B2714, B2719, B2722, B2727, B2730, B2736, B2739, B2744, B2761, B2766;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      2697: goto B2697;
      2711: goto B2711;
      2714: goto B2714;
      2719: goto B2719;
      2722: goto B2722;
      2727: goto B2727;
      2730: goto B2730;
      2736: goto B2736;
      2739: goto B2739;
      2744: goto B2744;
      2761: goto B2761;
      2766: goto B2766;
    else D.Trap('invalid continuation') end;
  B2697:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+0)] := 0;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := Ord((Cardinal(0)<32) and Odd(Cardinal(v5) shr (0 and 31)));
    if v6=0 then begin D.Step(2714); goto B2714 end else begin D.Step(2711); goto B2711 end;
  B2711:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Check(v1);
    D.Words[v2] := D.Words[v2] or (1 shl 0);
    begin D.Step(2714); goto B2714 end;
  B2714:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord((Cardinal(1)<32) and Odd(Cardinal(v1) shr (1 and 31)));
    if v2=0 then begin D.Step(2722); goto B2722 end else begin D.Step(2719); goto B2719 end;
  B2719:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Check(v1);
    D.Words[v2] := D.Words[v2] or (1 shl 1);
    begin D.Step(2722); goto B2722 end;
  B2722:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord((Cardinal(2)<32) and Odd(Cardinal(v1) shr (2 and 31)));
    if v2=0 then begin D.Step(2730); goto B2730 end else begin D.Step(2727); goto B2727 end;
  B2727:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Check(v1);
    D.Words[v2] := D.Words[v2] or (1 shl 2);
    begin D.Step(2730); goto B2730 end;
  B2730:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := v1 and not (15);
    D.Words[D.Check(D.Frame^+6)] := v2;
    D.Words[D.Check(D.Frame^+7)] := 4;
    begin D.Step(2736); goto B2736 end;
  B2736:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=0 then begin D.Step(2766); goto B2766 end else begin D.Step(2739); goto B2739 end;
  B2739:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord((Cardinal(v1)<32) and Odd(Cardinal(v2) shr (v1 and 31)));
    if v3=0 then begin D.Step(2761); goto B2761 end else begin D.Step(2744); goto B2744 end;
  B2744:
    v1 := D.Check(D.Frame^+6);
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>31) then D.Trap('range');
    v3 := D.Check(v1);
    if Cardinal(v2)>31 then D.Trap('set element');
    D.Words[v3] := D.Words[v3] and not (1 shl v2);
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := LongInt(Int64(v5) - (4));
    v7 := D.Check(Int64(v6)+16);
    if (v7<0) or (v7>31) then D.Trap('range');
    v8 := D.Check(v4);
    if Cardinal(v7)>31 then D.Trap('set element');
    D.Words[v8] := D.Words[v8] or (1 shl v7);
    begin D.Step(2761); goto B2761 end;
  B2761:
    v1 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(2736); goto B2736 end;
  B2766:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine32;
  label B2767, B2810, B2819, B2839, B2843, B2846, B2851, B2853, B2857, B2861, B2865, B2873, B2875, B2877, B2881, B2885, B2890, B2892, B2894, B2898, B2902, B2904, B2906, B2910, B2914, B2920, B2922, B2924, B2928, B2930, B2932, B2938, B2941, B2943, B2947, B2954, B2957, B2961, B2969, B2972, B2976, B2981, B2985, B2989, B2991, B2993, B2999, B3002, B3004, B3009, B3013, B3018, B3024, B3027, B3029, B3033, B3039, B3043, B3048, B3052, B3057, B3059, B3061, B3065, B3069, B3073, B3076, B3082, B3085, B3087, B3091, B3095, B3098, B3102, B3111, B3118, B3122, B3130, B3133, B3139, B3142, B3144, B3146, B3151, B3155, B3164, B3167, B3169, B3174, B3178, B3182, B3189, B3196, B3207, B3210, B3212;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      2767: goto B2767;
      2810: goto B2810;
      2819: goto B2819;
      2839: goto B2839;
      2843: goto B2843;
      2846: goto B2846;
      2851: goto B2851;
      2853: goto B2853;
      2857: goto B2857;
      2861: goto B2861;
      2865: goto B2865;
      2873: goto B2873;
      2875: goto B2875;
      2877: goto B2877;
      2881: goto B2881;
      2885: goto B2885;
      2890: goto B2890;
      2892: goto B2892;
      2894: goto B2894;
      2898: goto B2898;
      2902: goto B2902;
      2904: goto B2904;
      2906: goto B2906;
      2910: goto B2910;
      2914: goto B2914;
      2920: goto B2920;
      2922: goto B2922;
      2924: goto B2924;
      2928: goto B2928;
      2930: goto B2930;
      2932: goto B2932;
      2938: goto B2938;
      2941: goto B2941;
      2943: goto B2943;
      2947: goto B2947;
      2954: goto B2954;
      2957: goto B2957;
      2961: goto B2961;
      2969: goto B2969;
      2972: goto B2972;
      2976: goto B2976;
      2981: goto B2981;
      2985: goto B2985;
      2989: goto B2989;
      2991: goto B2991;
      2993: goto B2993;
      2999: goto B2999;
      3002: goto B3002;
      3004: goto B3004;
      3009: goto B3009;
      3013: goto B3013;
      3018: goto B3018;
      3024: goto B3024;
      3027: goto B3027;
      3029: goto B3029;
      3033: goto B3033;
      3039: goto B3039;
      3043: goto B3043;
      3048: goto B3048;
      3052: goto B3052;
      3057: goto B3057;
      3059: goto B3059;
      3061: goto B3061;
      3065: goto B3065;
      3069: goto B3069;
      3073: goto B3073;
      3076: goto B3076;
      3082: goto B3082;
      3085: goto B3085;
      3087: goto B3087;
      3091: goto B3091;
      3095: goto B3095;
      3098: goto B3098;
      3102: goto B3102;
      3111: goto B3111;
      3118: goto B3118;
      3122: goto B3122;
      3130: goto B3130;
      3133: goto B3133;
      3139: goto B3139;
      3142: goto B3142;
      3144: goto B3144;
      3146: goto B3146;
      3151: goto B3151;
      3155: goto B3155;
      3164: goto B3164;
      3167: goto B3167;
      3169: goto B3169;
      3174: goto B3174;
      3178: goto B3178;
      3182: goto B3182;
      3189: goto B3189;
      3196: goto B3196;
      3207: goto B3207;
      3210: goto B3210;
      3212: goto B3212;
    else D.Trap('invalid continuation') end;
  B2767:
    D.Reserve(22);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+48;
    D.Words[D.Check(D.Frame^+25)] := v2;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v3 := -(1);
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v4 := -(1);
    D.Words[D.Check(D.Frame^+9)] := v4;
    v5 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+11)] := v5;
    D.Words[D.Check(D.Frame^+13)] := 2147483520;
    D.Words[D.Check(D.Frame^+14)] := 2147483520;
    D.Words[D.Check(D.Frame^+16)] := 2147483520;
    D.Words[D.Check(D.Frame^+21)] := 2147483520;
    D.Words[D.Check(D.Frame^+22)] := 2147483520;
    D.Words[D.Check(D.Frame^+23)] := 2147483520;
    D.Words[D.Check(D.Frame^+24)] := 2147483520;
    PC := 2810;
    D.Enter(37,D.Frame^);
    Exit;
  B2810:
    D.Words[D.Check(D.Frame^+22)] := 2147483520;
    D.Words[D.Check(D.Frame^+23)] := 2147483520;
    D.Words[D.Check(D.Frame^+24)] := 2147483520;
    begin D.Step(2819); goto B2819 end;
  B2819:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Global(5)];
    v3 := D.Words[D.Global(4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    D.Words[D.Check(D.Frame^+12)] := v4;
    v5 := D.Global(5);
    Inc(D.Words[D.Check(v5)],1);
    v6 := D.Words[D.Check(D.Frame^+12)];
    v7 := LongInt(Int64(v6) - (32));
    v8 := Ord((v7>=0) and (v7<=54));
    D.ResultWord(v7);
    if v8=0 then begin PC := 3625; Exit end else begin D.Step(2839); goto B2839 end;
  B2839:
    v1 := D.Words[D.Check(D.Frame^+25)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B2843:
    PC := 2846;
    D.Invoke(D.Target(5),38);
    Exit;
  B2846:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+22)] := v1;
    D.ResultWord(v1);
    PC := 2851;
    D.Enter(34,D.Frame^);
    Exit;
  B2851:
    begin D.Step(2819); goto B2819 end;
  B2853:
    v1 := D.Check(D.Frame^+13);
    D.ResultWord(v1);
    PC := 2857;
    D.Enter(35,D.Frame^);
    Exit;
  B2857:
    v1 := D.Check(D.Frame^+17);
    D.ResultWord(v1);
    PC := 2861;
    D.Enter(30,D.Frame^);
    Exit;
  B2861:
    v1 := D.Check(D.Frame^+18);
    D.ResultWord(v1);
    PC := 2865;
    D.Enter(30,D.Frame^);
    Exit;
  B2865:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+17)];
    v3 := D.Words[D.Check(D.Frame^+18)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2873;
    D.Invoke(D.Target(5),36);
    Exit;
  B2873:
    PC := 2875;
    D.Enter(34,D.Frame^);
    Exit;
  B2875:
    begin D.Step(2819); goto B2819 end;
  B2877:
    v1 := D.Check(D.Frame^+13);
    D.ResultWord(v1);
    PC := 2881;
    D.Enter(35,D.Frame^);
    Exit;
  B2881:
    v1 := D.Check(D.Frame^+14);
    D.ResultWord(v1);
    PC := 2885;
    D.Enter(35,D.Frame^);
    Exit;
  B2885:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2890;
    D.Invoke(D.Target(5),30);
    Exit;
  B2890:
    PC := 2892;
    D.Enter(34,D.Frame^);
    Exit;
  B2892:
    begin D.Step(2819); goto B2819 end;
  B2894:
    v1 := D.Check(D.Frame^+13);
    D.ResultWord(v1);
    PC := 2898;
    D.Enter(35,D.Frame^);
    Exit;
  B2898:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    PC := 2902;
    D.Invoke(D.Target(5),33);
    Exit;
  B2902:
    PC := 2904;
    D.Enter(34,D.Frame^);
    Exit;
  B2904:
    begin D.Step(2819); goto B2819 end;
  B2906:
    v1 := D.Check(D.Frame^+13);
    D.ResultWord(v1);
    PC := 2910;
    D.Enter(35,D.Frame^);
    Exit;
  B2910:
    v1 := D.Check(D.Frame^+17);
    D.ResultWord(v1);
    PC := 2914;
    D.Enter(30,D.Frame^);
    Exit;
  B2914:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+17)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2920;
    D.Invoke(D.Target(5),31);
    Exit;
  B2920:
    PC := 2922;
    D.Enter(34,D.Frame^);
    Exit;
  B2922:
    begin D.Step(2819); goto B2819 end;
  B2924:
    D.ResultWord(0);
    PC := 2928;
    D.Invoke(D.Target(5),35);
    Exit;
  B2928:
    PC := 2930;
    D.Enter(34,D.Frame^);
    Exit;
  B2930:
    begin D.Step(2819); goto B2819 end;
  B2932:
    v1 := D.Words[D.Check(D.Frame^+23)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(2943); goto B2943 end else begin D.Step(2938); goto B2938 end;
  B2938:
    PC := 2941;
    D.Invoke(D.Target(5),40);
    Exit;
  B2941:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+23)] := v1;
    begin D.Step(2943); goto B2943 end;
  B2943:
    v1 := D.Check(D.Frame^+19);
    D.ResultWord(v1);
    PC := 2947;
    D.Enter(30,D.Frame^);
    Exit;
  B2947:
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := Ord(v1 <> 31);
    if v2=0 then begin D.Step(2957); goto B2957 end else begin D.Step(2954); goto B2954 end;
  B2954:
    D.Trap('TRAP 72');
    Exit;
  B2957:
    v1 := D.Check(D.Frame^+17);
    D.ResultWord(v1);
    PC := 2961;
    D.Enter(30,D.Frame^);
    Exit;
  B2961:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Words[D.Check(D.Frame^+23)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := Ord(v1 <> v3);
    if v4=0 then begin D.Step(2972); goto B2972 end else begin D.Step(2969); goto B2969 end;
  B2969:
    D.Trap('TRAP 72');
    Exit;
  B2972:
    v1 := D.Words[D.Check(D.Frame^+23)];
    D.ResultWord(v1);
    PC := 2976;
    D.Enter(34,D.Frame^);
    Exit;
  B2976:
    D.Words[D.Check(D.Frame^+23)] := 2147483520;
    begin D.Step(2819); goto B2819 end;
  B2981:
    v1 := D.Check(D.Frame^+13);
    D.ResultWord(v1);
    PC := 2985;
    D.Enter(35,D.Frame^);
    Exit;
  B2985:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    PC := 2989;
    D.Invoke(D.Target(5),32);
    Exit;
  B2989:
    PC := 2991;
    D.Enter(34,D.Frame^);
    Exit;
  B2991:
    begin D.Step(2819); goto B2819 end;
  B2993:
    v1 := D.Words[D.Check(D.Frame^+24)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(3004); goto B3004 end else begin D.Step(2999); goto B2999 end;
  B2999:
    PC := 3002;
    D.Invoke(D.Target(5),42);
    Exit;
  B3002:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+24)] := v1;
    begin D.Step(3004); goto B3004 end;
  B3004:
    v1 := D.Words[D.Check(D.Frame^+24)];
    D.ResultWord(v1);
    PC := 3009;
    D.Invoke(D.Target(5),44);
    Exit;
  B3009:
    v1 := D.Words[D.Check(D.Frame^+24)];
    D.ResultWord(v1);
    PC := 3013;
    D.Enter(34,D.Frame^);
    Exit;
  B3013:
    D.Words[D.Check(D.Frame^+24)] := 2147483520;
    begin D.Step(2819); goto B2819 end;
  B3018:
    v1 := D.Words[D.Check(D.Frame^+24)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(3029); goto B3029 end else begin D.Step(3024); goto B3024 end;
  B3024:
    PC := 3027;
    D.Invoke(D.Target(5),42);
    Exit;
  B3027:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+24)] := v1;
    begin D.Step(3029); goto B3029 end;
  B3029:
    v1 := D.Check(D.Frame^+13);
    D.ResultWord(v1);
    PC := 3033;
    D.Enter(35,D.Frame^);
    Exit;
  B3033:
    v1 := D.Words[D.Check(D.Frame^+24)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3039;
    D.Invoke(D.Target(5),45);
    Exit;
  B3039:
    v1 := D.Words[D.Check(D.Frame^+24)];
    D.ResultWord(v1);
    PC := 3043;
    D.Enter(34,D.Frame^);
    Exit;
  B3043:
    D.Words[D.Check(D.Frame^+24)] := 2147483520;
    begin D.Step(2819); goto B2819 end;
  B3048:
    v1 := D.Check(D.Frame^+17);
    D.ResultWord(v1);
    PC := 3052;
    D.Enter(30,D.Frame^);
    Exit;
  B3052:
    v1 := D.Words[D.Check(D.Frame^+17)];
    D.ResultWord(v1);
    PC := 3057;
    D.Invoke(D.Target(5),37);
    Exit;
  B3057:
    PC := 3059;
    D.Enter(34,D.Frame^);
    Exit;
  B3059:
    begin D.Step(2819); goto B2819 end;
  B3061:
    v1 := D.Check(D.Frame^+13);
    D.ResultWord(v1);
    PC := 3065;
    D.Enter(35,D.Frame^);
    Exit;
  B3065:
    v1 := D.Check(D.Frame^+14);
    D.ResultWord(v1);
    PC := 3069;
    D.Enter(35,D.Frame^);
    Exit;
  B3069:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3073;
    D.Enter(39,D.Frame^);
    Exit;
  B3073:
    begin D.Step(2819); goto B2819 end;
  B3076:
    v1 := D.Words[D.Check(D.Frame^+24)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(3087); goto B3087 end else begin D.Step(3082); goto B3082 end;
  B3082:
    PC := 3085;
    D.Invoke(D.Target(5),42);
    Exit;
  B3085:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+24)] := v1;
    begin D.Step(3087); goto B3087 end;
  B3087:
    v1 := D.Check(D.Frame^+17);
    D.ResultWord(v1);
    PC := 3091;
    D.Enter(26,D.Frame^);
    Exit;
  B3091:
    v1 := D.Words[D.Check(D.Frame^+17)];
    if v1=0 then begin D.Step(3098); goto B3098 end else begin D.Step(3095); goto B3095 end;
  B3095:
    D.Trap('TRAP 72');
    Exit;
  B3098:
    v1 := D.Check(D.Frame^+13);
    D.ResultWord(v1);
    PC := 3102;
    D.Enter(35,D.Frame^);
    Exit;
  B3102:
    v1 := D.Words[D.Check(D.Frame^+24)];
    v2 := -(1);
    v3 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 3111;
    D.Invoke(D.Target(5),43);
    Exit;
  B3111:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+21)] := v1;
    v2 := LongInt(Int64(v1) + (3));
    D.ResultWord(v2);
    PC := 3118;
    D.Enter(30,D.Frame^);
    Exit;
  B3118:
    v1 := D.Check(D.Frame^+17);
    D.ResultWord(v1);
    PC := 3122;
    D.Enter(30,D.Frame^);
    Exit;
  B3122:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Words[D.Check(D.Frame^+21)];
    v3 := LongInt(Int64(v2) + (2));
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 3130;
    D.Enter(47,D.Frame^);
    Exit;
  B3130:
    begin D.Step(2819); goto B2819 end;
  B3133:
    v1 := D.Words[D.Check(D.Frame^+23)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(3144); goto B3144 end else begin D.Step(3139); goto B3139 end;
  B3139:
    PC := 3142;
    D.Invoke(D.Target(5),40);
    Exit;
  B3142:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+23)] := v1;
    begin D.Step(3144); goto B3144 end;
  B3144:
    PC := 3146;
    D.Enter(38,D.Frame^);
    Exit;
  B3146:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+15)] := v1;
    v2 := D.Check(D.Frame^+13);
    D.ResultWord(v2);
    PC := 3151;
    D.Enter(35,D.Frame^);
    Exit;
  B3151:
    v1 := D.Check(D.Frame^+17);
    D.ResultWord(v1);
    PC := 3155;
    D.Enter(30,D.Frame^);
    Exit;
  B3155:
    v1 := D.Words[D.Check(D.Frame^+23)];
    v2 := D.Words[D.Check(D.Frame^+15)];
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := D.Words[D.Check(D.Frame^+17)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 3164;
    D.Invoke(D.Target(5),41);
    Exit;
  B3164:
    begin D.Step(2819); goto B2819 end;
  B3167:
    PC := 3169;
    D.Enter(38,D.Frame^);
    Exit;
  B3169:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+15)] := v1;
    v2 := D.Check(D.Frame^+13);
    D.ResultWord(v2);
    PC := 3174;
    D.Enter(35,D.Frame^);
    Exit;
  B3174:
    v1 := D.Check(D.Frame^+20);
    D.ResultWord(v1);
    PC := 3178;
    D.Enter(30,D.Frame^);
    Exit;
  B3178:
    v1 := D.Check(D.Frame^+19);
    D.ResultWord(v1);
    PC := 3182;
    D.Enter(30,D.Frame^);
    Exit;
  B3182:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+22)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(2819); goto B2819 end else begin D.Step(3189); goto B3189 end;
  B3189:
    v1 := D.Words[D.Check(D.Frame^+22)];
    v2 := D.Words[D.Check(D.Frame^+19)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3196;
    D.Invoke(D.Target(5),39);
    Exit;
  B3196:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+16)] := v1;
    v2 := D.Words[D.Check(D.Frame^+15)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Check(D.Frame^+16);
    v4 := D.Words[D.Check(D.Frame^+20)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 3207;
    D.Enter(43,D.Frame^);
    Exit;
  B3207:
    begin D.Step(2819); goto B2819 end;
  B3210:
    PC := 3212;
    D.Enter(38,D.Frame^);
    Exit;
  B3212:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+15)] := v1;
    v2 := D.Check(D.Frame^+13);
    D.ResultWord(v2);
    PC := 3217;
    D.Enter(35,D.Frame^);
    Exit;
  end;
  procedure Routine32_1;
  label B3217, B3223, B3229, B3242, B3245, B3247, B3252, B3258, B3270, B3274, B3280, B3284, B3298, B3303, B3306, B3308, B3313, B3319, B3331, B3335, B3341, B3354, B3359, B3362, B3364, B3369, B3375, B3387, B3391, B3394, B3397, B3403, B3407, B3415, B3420, B3426, B3435, B3440, B3443, B3445, B3450, B3456, B3468, B3472, B3475, B3478, B3484, B3490, B3494, B3503, B3508, B3511, B3513, B3518, B3524, B3536, B3543, B3551, B3558, B3567, B3576, B3578, B3581, B3584, B3587, B3591, B3594, B3597, B3600, B3604, B3608, B3615, B3624, B3625, B3626, B3644;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      3217: goto B3217;
      3223: goto B3223;
      3229: goto B3229;
      3242: goto B3242;
      3245: goto B3245;
      3247: goto B3247;
      3252: goto B3252;
      3258: goto B3258;
      3270: goto B3270;
      3274: goto B3274;
      3280: goto B3280;
      3284: goto B3284;
      3298: goto B3298;
      3303: goto B3303;
      3306: goto B3306;
      3308: goto B3308;
      3313: goto B3313;
      3319: goto B3319;
      3331: goto B3331;
      3335: goto B3335;
      3341: goto B3341;
      3354: goto B3354;
      3359: goto B3359;
      3362: goto B3362;
      3364: goto B3364;
      3369: goto B3369;
      3375: goto B3375;
      3387: goto B3387;
      3391: goto B3391;
      3394: goto B3394;
      3397: goto B3397;
      3403: goto B3403;
      3407: goto B3407;
      3415: goto B3415;
      3420: goto B3420;
      3426: goto B3426;
      3435: goto B3435;
      3440: goto B3440;
      3443: goto B3443;
      3445: goto B3445;
      3450: goto B3450;
      3456: goto B3456;
      3468: goto B3468;
      3472: goto B3472;
      3475: goto B3475;
      3478: goto B3478;
      3484: goto B3484;
      3490: goto B3490;
      3494: goto B3494;
      3503: goto B3503;
      3508: goto B3508;
      3511: goto B3511;
      3513: goto B3513;
      3518: goto B3518;
      3524: goto B3524;
      3536: goto B3536;
      3543: goto B3543;
      3551: goto B3551;
      3558: goto B3558;
      3567: goto B3567;
      3576: goto B3576;
      3578: goto B3578;
      3581: goto B3581;
      3584: goto B3584;
      3587: goto B3587;
      3591: goto B3591;
      3594: goto B3594;
      3597: goto B3597;
      3600: goto B3600;
      3604: goto B3604;
      3608: goto B3608;
      3615: goto B3615;
      3624: goto B3624;
      3625: goto B3625;
      3626: goto B3626;
      3644: goto B3644;
    else D.Trap('invalid continuation') end;
  B3217:
    v1 := D.Check(D.Frame^+16);
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 3223;
    D.Invoke(D.Target(5),1);
    Exit;
  B3223:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := LongInt(Int64(v1) + (7));
    D.ResultWord(v2);
    PC := 3229;
    D.Enter(30,D.Frame^);
    Exit;
  B3229:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(D.Frame^+15)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := D.Words[D.Check(D.Frame^+13)];
    D.Words[D.Check(Int64(v3)+5)] := v4;
    v5 := D.Check(D.Frame^+16);
    D.ResultWord(v5);
    D.ResultWord(0);
    PC := 3242;
    D.Enter(43,D.Frame^);
    Exit;
  B3242:
    begin PC := 2819; Exit end;
  B3245:
    PC := 3247;
    D.Enter(38,D.Frame^);
    Exit;
  B3247:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+15)] := v1;
    v2 := D.Check(D.Frame^+13);
    D.ResultWord(v2);
    PC := 3252;
    D.Enter(35,D.Frame^);
    Exit;
  B3252:
    v1 := D.Check(D.Frame^+16);
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 3258;
    D.Invoke(D.Target(5),1);
    Exit;
  B3258:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(D.Frame^+15)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := D.Words[D.Check(D.Frame^+13)];
    D.Words[D.Check(Int64(v3)+5)] := v4;
    v5 := D.Check(D.Frame^+17);
    D.ResultWord(v5);
    PC := 3270;
    D.Enter(30,D.Frame^);
    Exit;
  B3270:
    v1 := D.Words[D.Check(D.Frame^+17)];
    D.ResultWord(v1);
    PC := 3274;
    D.Enter(36,D.Frame^);
    Exit;
  B3274:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+20)] := v1;
    v2 := D.Check(D.Frame^+17);
    D.ResultWord(v2);
    PC := 3280;
    D.Enter(30,D.Frame^);
    Exit;
  B3280:
    v1 := D.Check(D.Frame^+18);
    D.ResultWord(v1);
    PC := 3284;
    D.Enter(30,D.Frame^);
    Exit;
  B3284:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(D.Frame^+20)];
    v3 := D.Words[D.Check(D.Frame^+17)];
    v4 := D.Words[D.Check(D.Frame^+18)];
    v5 := D.Token(0,27);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 3298;
    D.Invoke(D.Target(6),80);
    Exit;
  B3298:
    v1 := D.Check(D.Frame^+16);
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 3303;
    D.Enter(43,D.Frame^);
    Exit;
  B3303:
    begin PC := 2819; Exit end;
  B3306:
    PC := 3308;
    D.Enter(38,D.Frame^);
    Exit;
  B3308:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+15)] := v1;
    v2 := D.Check(D.Frame^+13);
    D.ResultWord(v2);
    PC := 3313;
    D.Enter(35,D.Frame^);
    Exit;
  B3313:
    v1 := D.Check(D.Frame^+16);
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 3319;
    D.Invoke(D.Target(5),1);
    Exit;
  B3319:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(D.Frame^+15)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := D.Words[D.Check(D.Frame^+13)];
    D.Words[D.Check(Int64(v3)+5)] := v4;
    v5 := D.Check(D.Frame^+17);
    D.ResultWord(v5);
    PC := 3331;
    D.Enter(30,D.Frame^);
    Exit;
  B3331:
    v1 := D.Words[D.Check(D.Frame^+17)];
    D.ResultWord(v1);
    PC := 3335;
    D.Enter(36,D.Frame^);
    Exit;
  B3335:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+20)] := v1;
    v2 := D.Check(D.Frame^+17);
    D.ResultWord(v2);
    PC := 3341;
    D.Enter(30,D.Frame^);
    Exit;
  B3341:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(D.Frame^+20)];
    v3 := D.Words[D.Check(D.Frame^+17)];
    v4 := D.Token(0,27);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    D.ResultWord(v4);
    PC := 3354;
    D.Invoke(D.Target(6),80);
    Exit;
  B3354:
    v1 := D.Check(D.Frame^+16);
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 3359;
    D.Enter(43,D.Frame^);
    Exit;
  B3359:
    begin PC := 2819; Exit end;
  B3362:
    PC := 3364;
    D.Enter(38,D.Frame^);
    Exit;
  B3364:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+15)] := v1;
    v2 := D.Check(D.Frame^+13);
    D.ResultWord(v2);
    PC := 3369;
    D.Enter(35,D.Frame^);
    Exit;
  B3369:
    v1 := D.Check(D.Frame^+16);
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 3375;
    D.Invoke(D.Target(5),1);
    Exit;
  B3375:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(D.Frame^+15)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := D.Words[D.Check(D.Frame^+13)];
    D.Words[D.Check(Int64(v3)+5)] := v4;
    v5 := D.Check(D.Frame^+17);
    D.ResultWord(v5);
    PC := 3387;
    D.Enter(30,D.Frame^);
    Exit;
  B3387:
    v1 := D.Words[D.Check(D.Frame^+17)];
    if v1=0 then begin D.Step(3394); goto B3394 end else begin D.Step(3391); goto B3391 end;
  B3391:
    D.Trap('TRAP 72');
    Exit;
  B3394:
    D.ResultWord(0);
    PC := 3397;
    D.Enter(36,D.Frame^);
    Exit;
  B3397:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+20)] := v1;
    v2 := D.Check(D.Frame^+19);
    D.ResultWord(v2);
    PC := 3403;
    D.Enter(30,D.Frame^);
    Exit;
  B3403:
    v1 := D.Check(D.Frame^+17);
    D.ResultWord(v1);
    PC := 3407;
    D.Enter(30,D.Frame^);
    Exit;
  B3407:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Words[D.Check(D.Frame^+16)];
    v3 := LongInt(Int64(v2) + (4));
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 3415;
    D.Enter(47,D.Frame^);
    Exit;
  B3415:
    v1 := D.Words[D.Check(D.Frame^+20)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3426); goto B3426 end else begin D.Step(3420); goto B3420 end;
  B3420:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := D.Check(v2);
    D.Words[v3] := D.Words[v3] and not (1 shl 2);
    begin D.Step(3426); goto B3426 end;
  B3426:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(D.Frame^+20)];
    v3 := D.Words[D.Check(D.Frame^+19)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3435;
    D.Invoke(D.Target(6),79);
    Exit;
  B3435:
    v1 := D.Check(D.Frame^+16);
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 3440;
    D.Enter(43,D.Frame^);
    Exit;
  B3440:
    begin PC := 2819; Exit end;
  B3443:
    PC := 3445;
    D.Enter(38,D.Frame^);
    Exit;
  B3445:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+15)] := v1;
    v2 := D.Check(D.Frame^+13);
    D.ResultWord(v2);
    PC := 3450;
    D.Enter(35,D.Frame^);
    Exit;
  B3450:
    v1 := D.Check(D.Frame^+16);
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 3456;
    D.Invoke(D.Target(5),1);
    Exit;
  B3456:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(D.Frame^+15)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := D.Words[D.Check(D.Frame^+13)];
    D.Words[D.Check(Int64(v3)+5)] := v4;
    v5 := D.Check(D.Frame^+17);
    D.ResultWord(v5);
    PC := 3468;
    D.Enter(30,D.Frame^);
    Exit;
  B3468:
    v1 := D.Words[D.Check(D.Frame^+17)];
    if v1=0 then begin D.Step(3475); goto B3475 end else begin D.Step(3472); goto B3472 end;
  B3472:
    D.Trap('TRAP 72');
    Exit;
  B3475:
    D.ResultWord(0);
    PC := 3478;
    D.Enter(36,D.Frame^);
    Exit;
  B3478:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+20)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3490); goto B3490 end else begin D.Step(3484); goto B3484 end;
  B3484:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := D.Check(v2);
    D.Words[v3] := D.Words[v3] or (1 shl 3);
    begin D.Step(3490); goto B3490 end;
  B3490:
    v1 := D.Check(D.Frame^+17);
    D.ResultWord(v1);
    PC := 3494;
    D.Enter(30,D.Frame^);
    Exit;
  B3494:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(D.Frame^+20)];
    v3 := D.Words[D.Check(D.Frame^+17)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3503;
    D.Invoke(D.Target(6),78);
    Exit;
  B3503:
    v1 := D.Check(D.Frame^+16);
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 3508;
    D.Enter(43,D.Frame^);
    Exit;
  B3508:
    begin PC := 2819; Exit end;
  B3511:
    PC := 3513;
    D.Enter(38,D.Frame^);
    Exit;
  B3513:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+15)] := v1;
    v2 := D.Check(D.Frame^+13);
    D.ResultWord(v2);
    PC := 3518;
    D.Enter(35,D.Frame^);
    Exit;
  B3518:
    v1 := D.Check(D.Frame^+16);
    D.ResultWord(v1);
    D.ResultWord(8);
    PC := 3524;
    D.Invoke(D.Target(5),1);
    Exit;
  B3524:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(D.Frame^+15)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := D.Words[D.Check(D.Frame^+13)];
    D.Words[D.Check(Int64(v3)+5)] := v4;
    v5 := D.Check(D.Frame^+20);
    D.ResultWord(v5);
    PC := 3536;
    D.Enter(30,D.Frame^);
    Exit;
  B3536:
    v1 := D.Words[D.Check(D.Frame^+16)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+20)];
    D.ResultWord(v2);
    PC := 3543;
    D.Enter(36,D.Frame^);
    Exit;
  B3543:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+6)] := v2;
    v4 := D.Check(D.Frame^+16);
    v5 := D.Words[D.Check(D.Frame^+20)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 3551;
    D.Enter(43,D.Frame^);
    Exit;
  B3551:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin PC := 2819; Exit end else begin D.Step(3558); goto B3558 end;
  B3558:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin PC := 2819; Exit end else begin D.Step(3567); goto B3567 end;
  B3567:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+16)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    begin PC := 2819; Exit end;
  B3576:
    PC := 3578;
    D.Enter(45,D.Frame^);
    Exit;
  B3578:
    begin PC := 2819; Exit end;
  B3581:
    D.Trap('TRAP 81');
    Exit;
  B3584:
    begin PC := 2819; Exit end;
  B3587:
    v1 := D.Check(D.Frame^+20);
    D.ResultWord(v1);
    PC := 3591;
    D.Enter(30,D.Frame^);
    Exit;
  B3591:
    begin PC := 2819; Exit end;
  B3594:
    D.ResultWord(0);
    PC := 3597;
    D.Enter(36,D.Frame^);
    Exit;
  B3597:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3615); goto B3615 end else begin D.Step(3600); goto B3600 end;
  B3600:
    v1 := D.Check(D.Frame^+17);
    D.ResultWord(v1);
    PC := 3604;
    D.Enter(30,D.Frame^);
    Exit;
  B3604:
    v1 := D.Check(D.Frame^+18);
    D.ResultWord(v1);
    PC := 3608;
    D.Enter(30,D.Frame^);
    Exit;
  B3608:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Words[D.Check(D.Frame^+18)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3615;
    D.Invoke(D.Target(6),77);
    Exit;
  B3615:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (0<0) or (0>v3) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(0))];
    D.Words[D.Check(Int64(v1)+0)] := v4;
    PC := 3624;
    D.Enter(44,D.Frame^);
    Exit;
  B3624:
    D.ReturnFrame();
    Exit;
  B3625:
    v1 := D.Argument();
    begin D.Step(3626); goto B3626 end;
  B3626:
    v1 := D.Pool()+46;
    v2 := D.Reserve(1);
    D.ResultWord(61);
    D.ResultWord(v1);
    D.ResultWord(7);
    D.SaveValues();
    D.Store(v2);
    v3 := D.Take();
    v4 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    D.RestoreValues(v3);
    D.ResultWord(0);
    PC := 3644;
    D.Invoke(D.Target(4),7);
    Exit;
  B3644:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B3647, B3667, B3681, B3686, B3691, B3710, B3728, B3732, B3738, B3756, B3760, B3767, B3774, B3790, B3795, B3799, B3801, B3819, B3822;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      3647: goto B3647;
      3667: goto B3667;
      3681: goto B3681;
      3686: goto B3686;
      3691: goto B3691;
      3710: goto B3710;
      3728: goto B3728;
      3732: goto B3732;
      3738: goto B3738;
      3756: goto B3756;
      3760: goto B3760;
      3767: goto B3767;
      3774: goto B3774;
      3790: goto B3790;
      3795: goto B3795;
      3799: goto B3799;
      3801: goto B3801;
      3819: goto B3819;
      3822: goto B3822;
    else D.Trap('invalid continuation') end;
  B3647:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+6)] := v2;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(255);
    PC := 3667;
    D.Invoke(D.Target(4),2);
    Exit;
  B3667:
    v1 := D.ExternalWord(D.Target(3),2);
    D.Store(v1);
    v2 := D.Global(2);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Token(4,8);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(255);
    D.ResultWord(4);
    D.ResultWord(v4);
    PC := 3681;
    D.IndirectCall();
    Exit;
  B3681:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(3691); goto B3691 end else begin D.Step(3686); goto B3686 end;
  B3686:
    D.Words[D.ExternalAddress(D.Target(4),4)] := 1;
    D.ReturnFrame();
    Exit;
  B3691:
    v1 := D.Global(3);
    v2 := D.Words[D.Global(2)];
    v3 := LongInt(Int64(v2) + (4));
    D.ForwardWords(v1,v3,2);
    v4 := D.Words[D.Global(3)];
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := Ord(v5 <> 1297699839);
    if v6=0 then begin D.Step(3732); goto B3732 end else begin D.Step(3710); goto B3710 end;
  B3710:
    v1 := D.Pool()+103;
    v2 := D.Reserve(1);
    D.ResultWord(55);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.SaveValues();
    D.Store(v2);
    v3 := D.Take();
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    D.RestoreValues(v3);
    D.ResultWord(0);
    PC := 3728;
    D.Invoke(D.Target(4),7);
    Exit;
  B3728:
    D.Release(1);
    begin D.Step(3767); goto B3767 end;
  B3732:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 <> 3);
    if v3=0 then begin D.Step(3760); goto B3760 end else begin D.Step(3738); goto B3738 end;
  B3738:
    v1 := D.Pool()+105;
    v2 := D.Reserve(1);
    D.ResultWord(56);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.SaveValues();
    D.Store(v2);
    v3 := D.Take();
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    D.RestoreValues(v3);
    D.ResultWord(0);
    PC := 3756;
    D.Invoke(D.Target(4),7);
    Exit;
  B3756:
    D.Release(1);
    begin D.Step(3767); goto B3767 end;
  B3760:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Global(5)] := v2;
    v3 := D.Check(D.Frame^+5);
    D.ResultWord(v3);
    PC := 3767;
    D.Enter(32,D.Frame^);
    Exit;
  B3767:
    v1 := D.ExternalWord(D.Target(3),3);
    D.Store(v1);
    v2 := D.Global(2);
    D.ResultWord(v2);
    PC := 3774;
    D.IndirectCall();
    Exit;
  B3774:
    v1 := D.Global(3);
    v2 := D.Global(4);
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := Ord(v4 = 2147483520);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(3799); goto B3799 end end else begin D.Step(3790); goto B3790 end;
  B3790:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := Ord(v2=0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(3799); goto B3799 end end else begin D.Step(3795); goto B3795 end;
  B3795:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(3799); goto B3799 end;
  B3799:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3822); goto B3822 end else begin D.Step(3801); goto B3801 end;
  B3801:
    v1 := D.Pool()+107;
    v2 := D.Reserve(1);
    D.ResultWord(61);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.SaveValues();
    D.Store(v2);
    v3 := D.Take();
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    D.RestoreValues(v3);
    D.ResultWord(0);
    PC := 3819;
    D.Invoke(D.Target(4),7);
    Exit;
  B3819:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B3822:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := D.Check(v2);
    D.Words[v3] := D.Words[v3] or (1 shl 9);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B3828;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      3828: goto B3828;
    else D.Trap('invalid continuation') end;
  B3828:
    v1 := D.ExternalWord(D.Target(5),14);
    D.Words[D.Check(Int64(v1)+0)] := 1;
    v2 := D.ExternalWord(D.Target(5),15);
    D.Words[D.Check(Int64(v2)+0)] := 2;
    v3 := D.ExternalWord(D.Target(5),7);
    D.Words[D.Check(Int64(v3)+0)] := 3;
    v4 := D.ExternalWord(D.Target(5),8);
    D.Words[D.Check(Int64(v4)+0)] := 4;
    v5 := D.ExternalWord(D.Target(5),11);
    D.Words[D.Check(Int64(v5)+0)] := 5;
    v6 := D.ExternalWord(D.Target(5),9);
    D.Words[D.Check(Int64(v6)+0)] := 6;
    v7 := D.ExternalWord(D.Target(5),12);
    D.Words[D.Check(Int64(v7)+0)] := 7;
    v8 := D.ExternalWord(D.Target(5),13);
    D.Words[D.Check(Int64(v8)+0)] := 8;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B3869;
  begin
    case PC of
      3869: goto B3869;
    else D.Trap('invalid continuation') end;
  B3869:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B3870;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      3870: goto B3870;
    else D.Trap('invalid continuation') end;
  B3870:
    D.Words[D.Global(2)] := 2147483520;
    D.Words[D.Global(3)] := 2147483520;
    v1 := -(1);
    D.Words[D.Global(4)] := v1;
    v2 := D.Global(3);
    v3 := D.Global(4);
    v4 := -(1);
    D.Words[D.Check(Int64(v3)+0)] := v4;
    D.Words[D.Check(Int64(v2)+0)] := 2147483520;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    192..230: Routine8;
    231..240: Routine9;
    250..260: Routine10;
    261..277: Routine11;
    278..352: Routine12;
    353..384: Routine13;
    385..428: Routine14;
    429..469: Routine15;
    476..522: Routine16;
    523..642: Routine2;
    643..694: Routine5;
    695..707: Routine4;
    708..722: Routine17;
    723..796: Routine18;
    798..856: Routine20;
    857..909: Routine21;
    910..950: Routine22;
    957..988: Routine23;
    989..1241: Routine19;
    1245..1304: Routine24;
    1305..1433: Routine25;
    1434..1612: Routine3;
    1613..1613: Routine26;
    1625..1625: Routine27;
    1636..1636: Routine28;
    1659..1670: Routine29;
    1679..1751: Routine30;
    1752..1801: Routine31;
    1808..1838: Routine33;
    1839..1879: Routine34;
    1897..1922: Routine35;
    1923..1933: Routine36;
    1943..2039: Routine37;
    2120..2133: Routine38;
    2134..2153: Routine39;
    2157..2180: Routine41;
    2181..2208: Routine42;
    2209..2311: Routine40;
    2312..2392: Routine43;
    2393..2450: Routine44;
    2451..2503: Routine46;
    2506..2696: Routine45;
    2697..2766: Routine47;
    2767..3212: Routine32;
    3217..3644: Routine32_1;
    3647..3822: Routine1;
    3828..3828: Routine6;
    3869..3869: Routine7;
    3870..3870: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

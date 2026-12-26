unit ExAot297_adaGen;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from ada/adaGen.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init297(var Image: TCodeModule);
procedure Run297(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init297(var Image: TCodeModule);
  const DataBytes: array[0..1067] of Byte = (
    97,100,97,71,101,110,0,0,211,204,201,219,203,207,205,32,194,207,204,216,219,207,197,32,211,205,197,221,197,206,201,197,
    92,110,0,0,211,204,201,219,203,207,205,32,194,207,204,216,219,207,197,32,211,205,197,221,197,206,201,197,92,110,0,0,
    65,5,0,0,62,5,0,0,145,5,0,0,72,5,0,0,68,5,0,0,228,5,0,0,231,5,0,0,206,197,32,210,
    197,193,204,201,218,207,215,193,206,193,32,207,208,197,210,193,195,201,209,32,37,100,0,0,206,197,32,210,197,193,204,201,
    218,207,215,193,206,193,32,213,206,193,210,206,193,209,32,207,208,197,210,193,195,201,209,0,202,7,0,0,212,7,0,0,
    222,7,0,0,226,7,0,0,236,7,0,0,218,196,197,211,216,32,206,197,32,196,207,208,213,211,212,201,205,207,32,205,
    213,204,216,212,201,218,206,193,222,197,206,201,197,0,0,0,206,197,32,210,197,193,204,201,218,207,215,193,206,207,32,222,
    212,197,206,201,197,32,222,213,214,201,200,32,199,204,207,194,193,204,207,215,0,0,0,0,206,197,32,210,197,193,204,201,
    218,207,215,193,206,207,32,118,97,95,114,108,32,37,100,0,206,197,32,210,197,193,204,201,218,207,215,193,206,207,32,115,
    122,62,51,50,32,45,62,32,114,101,103,0,206,197,32,210,197,193,204,201,218,207,215,193,206,207,32,115,122,62,51,50,
    32,45,62,32,114,101,103,0,206,197,32,210,197,193,204,201,218,207,215,193,206,207,32,118,97,108,117,101,95,116,111,95,
    114,101,103,0,96,8,0,0,101,8,0,0,153,8,0,0,134,8,0,0,153,8,0,0,139,8,0,0,206,197,32,210,
    197,193,204,201,218,207,215,193,206,207,0,0,206,197,32,210,197,193,204,201,218,207,215,193,206,207,32,97,100,114,95,116,
    111,95,114,101,103,32,222,213,214,207,199,207,32,199,204,207,194,193,204,193,0,0,0,0,206,197,32,210,197,193,204,201,
    218,207,215,193,206,207,32,118,97,95,114,108,32,37,100,0,206,197,32,210,197,193,204,201,218,207,215,193,206,207,32,97,
    100,114,95,116,111,95,114,101,103,32,208,193,210,193,205,197,212,210,193,32,49,0,0,0,206,197,32,210,197,193,204,201,
    218,207,215,193,206,207,32,112,114,95,114,108,32,37,100,0,206,197,32,210,197,193,204,201,218,207,215,193,206,207,32,97,
    100,114,95,116,111,95,114,101,103,0,0,0,102,11,0,0,116,11,0,0,12,11,0,0,39,11,0,0,61,11,0,0,
    48,11,0,0,53,11,0,0,206,197,32,210,197,193,204,201,218,207,215,193,206,207,32,97,99,99,101,115,115,95,116,111,
    95,114,101,103,0,0,0,0,206,197,32,210,197,193,204,201,218,207,215,193,206,207,32,116,121,112,101,63,32,37,46,0,
    206,197,32,210,197,193,204,201,218,207,215,193,206,207,32,103,101,110,95,99,97,108,95,112,114,111,99,101,100,117,114,101,
    0,0,0,0,206,197,32,210,197,193,204,201,218,207,215,193,206,207,32,103,101,110,95,99,97,108,95,112,114,111,99,101,
    100,117,114,101,0,0,0,0,203,207,206,211,212,193,206,212,193,32,206,197,32,196,207,208,213,211,212,201,205,193,0,0,
    206,197,32,210,197,193,204,201,218,207,215,193,206,207,0,0,206,197,32,210,197,193,204,201,218,207,215,193,206,207,0,0,
    206,197,32,210,197,193,204,201,218,207,215,193,206,207,0,0,203,207,206,211,212,193,206,212,193,32,206,197,32,196,207,208,
    213,211,212,201,205,193,0,0,206,197,32,210,197,193,204,201,218,207,215,193,206,207,0,0,206,197,32,210,197,193,204,201,
    218,207,215,193,206,207,0,0,206,197,32,210,197,193,204,201,218,207,215,193,206,207,0,0,206,197,32,210,197,193,204,201,
    218,207,215,193,206,207,0,0,206,197,32,210,197,193,204,201,218,207,215,193,206,207,0,0,130,19,0,0,28,19,0,0,
    172,0,0,0,225,0,0,0,185,0,0,0,52,1,0,0,2,1,0,0,121,1,0,0,66,1,0,0,138,1,0,0,
    168,1,0,0,244,1,0,0,79,2,0,0,139,2,0,0,230,2,0,0,34,3,0,0,58,3,0,0,129,3,0,0,
    23,4,0,0,95,4,0,0,170,4,0,0,4,5,0,0,148,5,0,0,187,5,0,0,237,5,0,0,50,6,0,0,
    109,6,0,0,167,6,0,0,223,6,0,0,35,8,0,0,238,10,0,0,207,12,0,0,8,12,0,0,249,6,0,0,
    179,9,0,0,92,10,0,0,142,12,0,0,169,12,0,0,22,14,0,0,60,15,0,0,98,18,0,0,122,18,0,0,
    248,18,0,0,3,0,0,0,232,3,0,0);

  begin with Image do begin
    Name := 'adaGen'; Path := Name+'.pas';
    Pool := 222; Procs := 43; Code := Procs;
    Multi := 1; Extra := 1000;
    Globals := 17; SetLength(Imports,5);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 7;
    Imports[1].Target := 296;
    Imports[2].Target := 546;
    Imports[3].Target := 716;
    Imports[4].Target := 547;
  end end;

procedure Run297(var PC: Integer; const D: TDirectContext);
  procedure Routine2;
  label B172;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      172: goto B172;
    else D.Trap('invalid continuation') end;
  B172:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Global(3)];
    v3 := D.Words[D.Global(4)];
    if (v3<0) or (v3>999) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+(v3))] := v4;
    v5 := D.Global(4);
    Inc(D.Words[D.Check(v5)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B185, B186, B191, B194, B195, B197, B201, B206, B208, B214, B219, B224;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      185: goto B185;
      186: goto B186;
      191: goto B191;
      194: goto B194;
      195: goto B195;
      197: goto B197;
      201: goto B201;
      206: goto B206;
      208: goto B208;
      214: goto B214;
      219: goto B219;
      224: goto B224;
    else D.Trap('invalid continuation') end;
  B185:
    v1 := D.Argument();
    D.Store(v1);
    begin D.Step(186); goto B186 end;
  B186:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(224); goto B224 end else begin D.Step(191); goto B191 end;
  B191:
    v1 := D.Words[D.Global(5)];
    if v1=0 then begin D.Step(195); goto B195 end else begin D.Step(194); goto B194 end;
  B194:
    D.ReturnFrame();
    Exit;
  B195:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.ResultWord(v2);
    begin D.Step(197); goto B197 end;
  B197:
    v1 := D.Argument();
    v2 := Ord(v1 = 13);
    if v2=0 then begin D.Step(208); goto B208 end else begin D.Step(201); goto B201 end;
  B201:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 206;
    D.Enter(4,v3);
    Exit;
  B206:
    begin D.Step(219); goto B219 end;
  B208:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 = 15);
    if v3=0 then begin D.Step(219); goto B219 end else begin D.Step(214); goto B214 end;
  B214:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    PC := 219;
    D.IndirectCall();
    Exit;
  B219:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    begin D.Step(186); goto B186 end;
  B224:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B225, B235, B238, B244, B247, B253, B257;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      225: goto B225;
      235: goto B235;
      238: goto B238;
      244: goto B244;
      247: goto B247;
      253: goto B253;
      257: goto B257;
    else D.Trap('invalid continuation') end;
  B225:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := Ord(v4 = 13);
    if v5=0 then begin D.Step(238); goto B238 end else begin D.Step(235); goto B235 end;
  B235:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    D.ResultWord(v2);
    PC := 238;
    D.Enter(4,D.Frame^);
    Exit;
  B238:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 = 10);
    if v3=0 then begin D.Step(247); goto B247 end else begin D.Step(244); goto B244 end;
  B244:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    D.ResultWord(v2);
    PC := 247;
    D.Enter(4,D.Frame^);
    Exit;
  B247:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 = 15);
    if v3=0 then begin D.Step(257); goto B257 end else begin D.Step(253); goto B253 end;
  B253:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+42)];
    D.ResultWord(v2);
    PC := 257;
    D.Enter(4,D.Frame^);
    Exit;
  B257:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B258, B259, B264, B270, B275, B277, B283, B289, B291, B297, B302, B307;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      258: goto B258;
      259: goto B259;
      264: goto B264;
      270: goto B270;
      275: goto B275;
      277: goto B277;
      283: goto B283;
      289: goto B289;
      291: goto B291;
      297: goto B297;
      302: goto B302;
      307: goto B307;
    else D.Trap('invalid continuation') end;
  B258:
    v1 := D.Argument();
    D.Store(v1);
    begin D.Step(259); goto B259 end;
  B259:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(307); goto B307 end else begin D.Step(264); goto B264 end;
  B264:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 = 13);
    if v3=0 then begin D.Step(277); goto B277 end else begin D.Step(270); goto B270 end;
  B270:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 275;
    D.Enter(6,v3);
    Exit;
  B275:
    begin D.Step(302); goto B302 end;
  B277:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 = 15);
    if v3=0 then begin D.Step(291); goto B291 end else begin D.Step(283); goto B283 end;
  B283:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+42)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 289;
    D.Enter(6,v3);
    Exit;
  B289:
    begin D.Step(302); goto B302 end;
  B291:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 = 9);
    if v3=0 then begin D.Step(302); goto B302 end else begin D.Step(297); goto B297 end;
  B297:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    PC := 302;
    D.IndirectCall();
    Exit;
  B302:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    begin D.Step(259); goto B259 end;
  B307:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B308, B318, B321;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      308: goto B308;
      318: goto B318;
      321: goto B321;
    else D.Trap('invalid continuation') end;
  B308:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := Ord(v4 = 10);
    if v5=0 then begin D.Step(321); goto B321 end else begin D.Step(318); goto B318 end;
  B318:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    D.ResultWord(v2);
    PC := 321;
    D.Enter(6,D.Frame^);
    Exit;
  B321:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B322, B323, B328, B334, B339, B341, B347, B352, B357, B359, B365, B371, B376;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      322: goto B322;
      323: goto B323;
      328: goto B328;
      334: goto B334;
      339: goto B339;
      341: goto B341;
      347: goto B347;
      352: goto B352;
      357: goto B357;
      359: goto B359;
      365: goto B365;
      371: goto B371;
      376: goto B376;
    else D.Trap('invalid continuation') end;
  B322:
    v1 := D.Argument();
    D.Store(v1);
    begin D.Step(323); goto B323 end;
  B323:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(376); goto B376 end else begin D.Step(328); goto B328 end;
  B328:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 = 13);
    if v3=0 then begin D.Step(341); goto B341 end else begin D.Step(334); goto B334 end;
  B334:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 339;
    D.Enter(8,v3);
    Exit;
  B339:
    begin D.Step(371); goto B371 end;
  B341:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 = 10);
    if v3=0 then begin D.Step(359); goto B359 end else begin D.Step(347); goto B347 end;
  B347:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 352;
    D.Enter(8,v3);
    Exit;
  B352:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    PC := 357;
    D.IndirectCall();
    Exit;
  B357:
    begin D.Step(371); goto B371 end;
  B359:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 = 15);
    if v3=0 then begin D.Step(371); goto B371 end else begin D.Step(365); goto B365 end;
  B365:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+42)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 371;
    D.Enter(8,v3);
    Exit;
  B371:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    begin D.Step(323); goto B323 end;
  B376:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B377, B387, B390, B393;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      377: goto B377;
      387: goto B387;
      390: goto B390;
      393: goto B393;
    else D.Trap('invalid continuation') end;
  B377:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := Ord(v4 <> 13);
    if v5=0 then begin D.Step(390); goto B390 end else begin D.Step(387); goto B387 end;
  B387:
    D.Trap('TRAP 72');
    Exit;
  B390:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    D.ResultWord(v2);
    PC := 393;
    D.Enter(8,D.Frame^);
    Exit;
  B393:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B394, B400, B403, B409, B411, B417, B419;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      394: goto B394;
      400: goto B400;
      403: goto B403;
      409: goto B409;
      411: goto B411;
      417: goto B417;
      419: goto B419;
    else D.Trap('invalid continuation') end;
  B394:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(403); goto B403 end else begin D.Step(400); goto B400 end;
  B400:
    D.Trap('TRAP 72');
    Exit;
  B403:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 = 10);
    if v3=0 then begin D.Step(411); goto B411 end else begin D.Step(409); goto B409 end;
  B409:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B411:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(419); goto B419 end else begin D.Step(417); goto B417 end;
  B417:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B419:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    begin D.Step(403); goto B403 end;
  end;
  procedure Routine10;
  label B424, B436, B443, B460, B461, B482, B499;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      424: goto B424;
      436: goto B436;
      443: goto B443;
      460: goto B460;
      461: goto B461;
      482: goto B482;
      499: goto B499;
    else D.Trap('invalid continuation') end;
  B424:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := -(4096);
    v5 := Ord(v3 >= v4);
    if v5=0 then begin D.Step(461); goto B461 end else begin D.Step(436); goto B436 end;
  B436:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <= 4095);
    if v2=0 then begin D.Step(461); goto B461 end else begin D.Step(443); goto B443 end;
  B443:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(RolDWord(Cardinal(v1),25 and 31));
    v3 := 532480 or (v2);
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := v4 and (8191);
    v6 := v3 or (v5);
    D.ResultWord(v6);
    PC := 460;
    D.Enter(2,D.Frame^);
    Exit;
  B460:
    D.ReturnFrame();
    Exit;
  B461:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(RolDWord(Cardinal(v1),25 and 31));
    v3 := 1103101952 or (v2);
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(RorDWord(Cardinal(v4),10 and 31));
    v6 := v5 and (4194303);
    v7 := v3 or (v6);
    D.ResultWord(v7);
    PC := 482;
    D.Enter(2,D.Frame^);
    Exit;
  B482:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(RolDWord(Cardinal(v1),25 and 31));
    v3 := 532480 or (v2);
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := v4 and (1023);
    v6 := v3 or (v5);
    D.ResultWord(v6);
    PC := 499;
    D.Enter(2,D.Frame^);
    Exit;
  B499:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B500, B509, B516, B541, B546, B551, B554, B560, B565, B571, B576, B578, B579, B590;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      500: goto B500;
      509: goto B509;
      516: goto B516;
      541: goto B541;
      546: goto B546;
      551: goto B551;
      554: goto B554;
      560: goto B560;
      565: goto B565;
      571: goto B571;
      576: goto B576;
      578: goto B578;
      579: goto B579;
      590: goto B590;
    else D.Trap('invalid continuation') end;
  B500:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := -(4096);
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(579); goto B579 end else begin D.Step(509); goto B509 end;
  B509:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <= 4095);
    if v2=0 then begin D.Step(579); goto B579 end else begin D.Step(516); goto B516 end;
  B516:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(RolDWord(Cardinal(v1),25 and 31));
    v3 := -1073733632 or (v2);
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := LongInt(RolDWord(Cardinal(v4),14 and 31));
    v6 := v3 or (v5);
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := v7 and (8191);
    v9 := v6 or (v8);
    D.Words[D.Check(D.Frame^+9)] := v9;
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := Ord(v10=0);
    if v11=0 then begin D.Step(546); goto B546 end else begin D.Step(541); goto B541 end;
  B541:
    v1 := D.Check(D.Frame^+9);
    v2 := D.Check(v1);
    D.Words[v2] := D.Words[v2] or (1 shl 22);
    begin D.Step(546); goto B546 end;
  B546:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := v1 and (7);
    if v2=0 then begin D.Step(554); goto B554 end else begin D.Step(551); goto B551 end;
  B551:
    D.Trap('TRAP 72');
    Exit;
  B554:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 16);
    if v2=0 then begin D.Step(565); goto B565 end else begin D.Step(560); goto B560 end;
  B560:
    v1 := D.Check(D.Frame^+9);
    v2 := D.Check(v1);
    D.Words[v2] := D.Words[v2] or (1 shl 20);
    begin D.Step(565); goto B565 end;
  B565:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 32);
    if v2=0 then begin D.Step(576); goto B576 end else begin D.Step(571); goto B571 end;
  B571:
    v1 := D.Check(D.Frame^+9);
    v2 := D.Check(v1);
    D.Words[v2] := D.Words[v2] or (1 shl 21);
    begin D.Step(576); goto B576 end;
  B576:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 578;
    D.Enter(2,D.Frame^);
    Exit;
  B578:
    D.ReturnFrame();
    Exit;
  B579:
    v1 := D.Pool()+2;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(26);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 590;
    D.Invoke(D.Target(5),5);
    Exit;
  B590:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B591, B613, B618, B623, B626, B632, B637, B643, B648, B650;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      591: goto B591;
      613: goto B613;
      618: goto B618;
      623: goto B623;
      626: goto B626;
      632: goto B632;
      637: goto B637;
      643: goto B643;
      648: goto B648;
      650: goto B650;
    else D.Trap('invalid continuation') end;
  B591:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(RolDWord(Cardinal(v1),25 and 31));
    v3 := -1073741824 or (v2);
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := LongInt(RolDWord(Cardinal(v4),14 and 31));
    v6 := v3 or (v5);
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := v6 or (v7);
    D.Words[D.Check(D.Frame^+9)] := v8;
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := Ord(v9=0);
    if v10=0 then begin D.Step(618); goto B618 end else begin D.Step(613); goto B613 end;
  B613:
    v1 := D.Check(D.Frame^+9);
    v2 := D.Check(v1);
    D.Words[v2] := D.Words[v2] or (1 shl 22);
    begin D.Step(618); goto B618 end;
  B618:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := v1 and (7);
    if v2=0 then begin D.Step(626); goto B626 end else begin D.Step(623); goto B623 end;
  B623:
    D.Trap('TRAP 72');
    Exit;
  B626:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 16);
    if v2=0 then begin D.Step(637); goto B637 end else begin D.Step(632); goto B632 end;
  B632:
    v1 := D.Check(D.Frame^+9);
    v2 := D.Check(v1);
    D.Words[v2] := D.Words[v2] or (1 shl 20);
    begin D.Step(637); goto B637 end;
  B637:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 32);
    if v2=0 then begin D.Step(648); goto B648 end else begin D.Step(643); goto B643 end;
  B643:
    v1 := D.Check(D.Frame^+9);
    v2 := D.Check(v1);
    D.Words[v2] := D.Words[v2] or (1 shl 21);
    begin D.Step(648); goto B648 end;
  B648:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 650;
    D.Enter(2,D.Frame^);
    Exit;
  B650:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B651, B660, B667, B692, B697, B702, B705, B711, B716, B722, B727, B729, B730, B741;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      651: goto B651;
      660: goto B660;
      667: goto B667;
      692: goto B692;
      697: goto B697;
      702: goto B702;
      705: goto B705;
      711: goto B711;
      716: goto B716;
      722: goto B722;
      727: goto B727;
      729: goto B729;
      730: goto B730;
      741: goto B741;
    else D.Trap('invalid continuation') end;
  B651:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := -(4096);
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(730); goto B730 end else begin D.Step(660); goto B660 end;
  B660:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <= 4095);
    if v2=0 then begin D.Step(730); goto B730 end else begin D.Step(667); goto B667 end;
  B667:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(RolDWord(Cardinal(v1),25 and 31));
    v3 := -1065345024 or (v2);
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := LongInt(RolDWord(Cardinal(v4),14 and 31));
    v6 := v3 or (v5);
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := v7 and (8191);
    v9 := v6 or (v8);
    D.Words[D.Check(D.Frame^+9)] := v9;
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := Ord(v10=0);
    if v11=0 then begin D.Step(697); goto B697 end else begin D.Step(692); goto B692 end;
  B692:
    v1 := D.Check(D.Frame^+9);
    v2 := D.Check(v1);
    D.Words[v2] := D.Words[v2] or (1 shl 22);
    begin D.Step(697); goto B697 end;
  B697:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := v1 and (7);
    if v2=0 then begin D.Step(705); goto B705 end else begin D.Step(702); goto B702 end;
  B702:
    D.Trap('TRAP 72');
    Exit;
  B705:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 16);
    if v2=0 then begin D.Step(716); goto B716 end else begin D.Step(711); goto B711 end;
  B711:
    v1 := D.Check(D.Frame^+9);
    v2 := D.Check(v1);
    D.Words[v2] := D.Words[v2] or (1 shl 20);
    begin D.Step(716); goto B716 end;
  B716:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 32);
    if v2=0 then begin D.Step(727); goto B727 end else begin D.Step(722); goto B722 end;
  B722:
    v1 := D.Check(D.Frame^+9);
    v2 := D.Check(v1);
    D.Words[v2] := D.Words[v2] or (1 shl 21);
    begin D.Step(727); goto B727 end;
  B727:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 729;
    D.Enter(2,D.Frame^);
    Exit;
  B729:
    D.ReturnFrame();
    Exit;
  B730:
    v1 := D.Pool()+9;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(26);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 741;
    D.Invoke(D.Target(5),5);
    Exit;
  B741:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B742, B764, B769, B774, B777, B783, B788, B794, B799, B801;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      742: goto B742;
      764: goto B764;
      769: goto B769;
      774: goto B774;
      777: goto B777;
      783: goto B783;
      788: goto B788;
      794: goto B794;
      799: goto B799;
      801: goto B801;
    else D.Trap('invalid continuation') end;
  B742:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(RolDWord(Cardinal(v1),25 and 31));
    v3 := -1065353216 or (v2);
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := LongInt(RolDWord(Cardinal(v4),14 and 31));
    v6 := v3 or (v5);
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := v6 or (v7);
    D.Words[D.Check(D.Frame^+9)] := v8;
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := Ord(v9=0);
    if v10=0 then begin D.Step(769); goto B769 end else begin D.Step(764); goto B764 end;
  B764:
    v1 := D.Check(D.Frame^+9);
    v2 := D.Check(v1);
    D.Words[v2] := D.Words[v2] or (1 shl 22);
    begin D.Step(769); goto B769 end;
  B769:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := v1 and (7);
    if v2=0 then begin D.Step(777); goto B777 end else begin D.Step(774); goto B774 end;
  B774:
    D.Trap('TRAP 72');
    Exit;
  B777:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 16);
    if v2=0 then begin D.Step(788); goto B788 end else begin D.Step(783); goto B783 end;
  B783:
    v1 := D.Check(D.Frame^+9);
    v2 := D.Check(v1);
    D.Words[v2] := D.Words[v2] or (1 shl 20);
    begin D.Step(788); goto B788 end;
  B788:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 32);
    if v2=0 then begin D.Step(799); goto B799 end else begin D.Step(794); goto B794 end;
  B794:
    v1 := D.Check(D.Frame^+9);
    v2 := D.Check(v1);
    D.Words[v2] := D.Words[v2] or (1 shl 21);
    begin D.Step(799); goto B799 end;
  B799:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 801;
    D.Enter(2,D.Frame^);
    Exit;
  B801:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B802, B811, B812, B825;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      802: goto B802;
      811: goto B811;
      812: goto B812;
      825: goto B825;
    else D.Trap('invalid continuation') end;
  B802:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(812); goto B812 end else begin D.Step(811); goto B811 end;
  B811:
    D.ReturnFrame();
    Exit;
  B812:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(RolDWord(Cardinal(v1),25 and 31));
    v3 := 524288 or (v2);
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := v3 or (v4);
    D.ResultWord(v5);
    PC := 825;
    D.Enter(2,D.Frame^);
    Exit;
  B825:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B826, B835, B838, B839, B847, B854, B875, B876, B879, B896;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      826: goto B826;
      835: goto B835;
      838: goto B838;
      839: goto B839;
      847: goto B847;
      854: goto B854;
      875: goto B875;
      876: goto B876;
      879: goto B879;
      896: goto B896;
    else D.Trap('invalid continuation') end;
  B826:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(839); goto B839 end else begin D.Step(835); goto B835 end;
  B835:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 838;
    D.Enter(15,D.Frame^);
    Exit;
  B838:
    D.ReturnFrame();
    Exit;
  B839:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := -(32768);
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(876); goto B876 end else begin D.Step(847); goto B847 end;
  B847:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 4095);
    if v2=0 then begin D.Step(876); goto B876 end else begin D.Step(854); goto B854 end;
  B854:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(RolDWord(Cardinal(v1),14 and 31));
    v3 := 1581056 or (v2);
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(RolDWord(Cardinal(v4),25 and 31));
    v6 := v3 or (v5);
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := v7 and (8191);
    v9 := v6 or (v8);
    D.ResultWord(v9);
    PC := 875;
    D.Enter(2,D.Frame^);
    Exit;
  B875:
    D.ReturnFrame();
    Exit;
  B876:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 879;
    D.Enter(10,D.Frame^);
    Exit;
  B879:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(RolDWord(Cardinal(v1),14 and 31));
    v3 := 1572864 or (v2);
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(RolDWord(Cardinal(v4),25 and 31));
    v6 := v3 or (v5);
    v7 := D.Words[D.Global(6)];
    v8 := v6 or (v7);
    D.ResultWord(v8);
    PC := 896;
    D.Enter(2,D.Frame^);
    Exit;
  B896:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B897, B907, B910, B915, B918, B919, B926, B931, B939, B946, B949, B953, B955, B972, B974, B979, B985, B987, B1004, B1009, B1012, B1016, B1018, B1035, B1037, B1046;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      897: goto B897;
      907: goto B907;
      910: goto B910;
      915: goto B915;
      918: goto B918;
      919: goto B919;
      926: goto B926;
      931: goto B931;
      939: goto B939;
      946: goto B946;
      949: goto B949;
      953: goto B953;
      955: goto B955;
      972: goto B972;
      974: goto B974;
      979: goto B979;
      985: goto B985;
      987: goto B987;
      1004: goto B1004;
      1009: goto B1009;
      1012: goto B1012;
      1016: goto B1016;
      1018: goto B1018;
      1035: goto B1035;
      1037: goto B1037;
      1046: goto B1046;
    else D.Trap('invalid continuation') end;
  B897:
    D.Reserve(9);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v4 <= 0);
    if v5=0 then begin D.Step(910); goto B910 end else begin D.Step(907); goto B907 end;
  B907:
    D.Trap('TRAP 72');
    Exit;
  B910:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(919); goto B919 end else begin D.Step(915); goto B915 end;
  B915:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 918;
    D.Enter(15,D.Frame^);
    Exit;
  B918:
    D.ReturnFrame();
    Exit;
  B919:
    D.Words[D.Check(D.Frame^+11)] := 1;
    D.Words[D.Check(D.Frame^+10)] := 0;
    D.Words[D.Check(D.Frame^+12)] := 30;
    begin D.Step(926); goto B926 end;
  B926:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord((Cardinal(v1)<32) and Odd(Cardinal(v2) shr (v1 and 31)));
    if v3=0 then begin D.Step(1037); goto B1037 end else begin D.Step(931); goto B931 end;
  B931:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    if Cardinal(v2)>31 then D.Trap('set element');
    v3 := LongInt(Cardinal(1) shl v2);
    v4 := v1 and not (v3);
    D.Words[D.Check(D.Frame^+4)] := v4;
    v5 := D.Words[D.Check(D.Frame^+11)];
    if v5=0 then begin D.Step(974); goto B974 end else begin D.Step(939); goto B939 end;
  B939:
    D.Words[D.Check(D.Frame^+11)] := 0;
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(953); goto B953 end else begin D.Step(946); goto B946 end;
  B946:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(953); goto B953 end else begin D.Step(949); goto B949 end;
  B949:
    v1 := D.Words[D.Global(6)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    begin D.Step(955); goto B955 end;
  B953:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    begin D.Step(955); goto B955 end;
  B955:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(RolDWord(Cardinal(v1),25 and 31));
    v3 := 2629632 or (v2);
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := LongInt(RolDWord(Cardinal(v4),14 and 31));
    v6 := v3 or (v5);
    v7 := D.Words[D.Check(D.Frame^+10)];
    v8 := v6 or (v7);
    D.ResultWord(v8);
    PC := 972;
    D.Enter(2,D.Frame^);
    Exit;
  B972:
    begin D.Step(1037); goto B1037 end;
  B974:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Global(6)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(985); goto B985 end else begin D.Step(979); goto B979 end;
  B979:
    v1 := D.Words[D.Global(6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    begin D.Step(987); goto B987 end;
  B985:
    v1 := D.Words[D.Global(6)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    begin D.Step(987); goto B987 end;
  B987:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(RolDWord(Cardinal(v1),25 and 31));
    v3 := 2629632 or (v2);
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := LongInt(RolDWord(Cardinal(v4),14 and 31));
    v6 := v3 or (v5);
    v7 := D.Words[D.Check(D.Frame^+10)];
    v8 := v6 or (v7);
    D.ResultWord(v8);
    PC := 1004;
    D.Enter(2,D.Frame^);
    Exit;
  B1004:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(1016); goto B1016 end else begin D.Step(1009); goto B1009 end;
  B1009:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(1016); goto B1016 end else begin D.Step(1012); goto B1012 end;
  B1012:
    v1 := D.Words[D.Global(6)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    begin D.Step(1018); goto B1018 end;
  B1016:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    begin D.Step(1018); goto B1018 end;
  B1018:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(RolDWord(Cardinal(v1),25 and 31));
    v3 := 1572864 or (v2);
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := LongInt(RolDWord(Cardinal(v4),14 and 31));
    v6 := v3 or (v5);
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := v6 or (v7);
    D.ResultWord(v8);
    PC := 1035;
    D.Enter(2,D.Frame^);
    Exit;
  B1035:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    begin D.Step(1037); goto B1037 end;
  B1037:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(926); goto B926 end else begin D.Step(1046); goto B1046 end;
  B1046:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B1047, B1069, B1075, B1080, B1086, B1101, B1107, B1112;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      1047: goto B1047;
      1069: goto B1069;
      1075: goto B1075;
      1080: goto B1080;
      1086: goto B1086;
      1101: goto B1101;
      1107: goto B1107;
      1112: goto B1112;
    else D.Trap('invalid continuation') end;
  B1047:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Global(6)];
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Global(6);
    Inc(D.Words[D.Check(v5)],1);
    v6 := D.Words[D.Global(6)];
    D.Words[D.Check(D.Frame^+8)] := v6;
    v7 := D.Global(6);
    Inc(D.Words[D.Check(v7)],1);
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := LongInt(Int64(v8) + (7));
    v10 := SarLongInt(v9,3 and 31);
    v11 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v10);
    D.ResultWord(v11);
    PC := 1069;
    D.Enter(10,D.Frame^);
    Exit;
  B1069:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(v2);
    D.ResultWord(8);
    D.ResultWord(0);
    PC := 1075;
    D.Enter(12,D.Frame^);
    Exit;
  B1075:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 1080;
    D.Enter(16,D.Frame^);
    Exit;
  B1080:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(v2);
    D.ResultWord(8);
    D.ResultWord(0);
    PC := 1086;
    D.Enter(14,D.Frame^);
    Exit;
  B1086:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(RolDWord(Cardinal(v1),25 and 31));
    v3 := 10493953 or (v2);
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := LongInt(RolDWord(Cardinal(v4),14 and 31));
    v6 := v3 or (v5);
    D.ResultWord(v6);
    PC := 1101;
    D.Enter(2,D.Frame^);
    Exit;
  B1101:
    D.ResultWord(1329594364);
    PC := 1107;
    D.Enter(2,D.Frame^);
    Exit;
  B1107:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 1112;
    D.Enter(16,D.Frame^);
    Exit;
  B1112:
    v1 := D.Words[D.Global(4)];
    D.Words[D.Global(9)] := v1;
    v2 := D.Global(6);
    Dec(D.Words[D.Check(v2)],2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B1119, B1127, B1129, B1154, B1169, B1177, B1179, B1192;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1119: goto B1119;
      1127: goto B1127;
      1129: goto B1129;
      1154: goto B1154;
      1169: goto B1169;
      1177: goto B1177;
      1179: goto B1179;
      1192: goto B1192;
    else D.Trap('invalid continuation') end;
  B1119:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(4)];
    v3 := D.Words[D.Global(9)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(1129); goto B1129 end else begin D.Step(1127); goto B1127 end;
  B1127:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1129:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>999) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := v4 and (-1044381696);
    v6 := Ord(v5 = 1103101952);
    if v6<>0 then begin D.ResultWord(1); begin D.Step(1177); goto B1177 end end else begin D.Step(1154); goto B1154 end;
  B1154:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := v1 and (-1065353216);
    v3 := Ord(v2 = -1065353216);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(1177); goto B1177 end end else begin D.Step(1169); goto B1169 end;
  B1169:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := v1 and (-1073741824);
    v3 := Ord(v2=0);
    D.ResultWord(v3);
    begin D.Step(1177); goto B1177 end;
  B1177:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1192); goto B1192 end else begin D.Step(1179); goto B1179 end;
  B1179:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := v2 and (1040187392);
    v4 := LongInt(RorDWord(Cardinal(v3),25 and 31));
    v5 := Ord(v1 = v4);
    D.ResultWord(v5);
    D.ReturnFrame();
    Exit;
  B1192:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B1194, B1206, B1209, B1219, B1222, B1231, B1234, B1249, B1282;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18: LongInt;
  begin
    case PC of
      1194: goto B1194;
      1206: goto B1206;
      1209: goto B1209;
      1219: goto B1219;
      1222: goto B1222;
      1231: goto B1231;
      1234: goto B1234;
      1249: goto B1249;
      1282: goto B1282;
    else D.Trap('invalid continuation') end;
  B1194:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := Ord(v4 <> 8);
    if v5=0 then begin D.Step(1209); goto B1209 end else begin D.Step(1206); goto B1206 end;
  B1206:
    D.Trap('TRAP 72');
    Exit;
  B1209:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := Ord(v5 <> 3);
    if v6=0 then begin D.Step(1222); goto B1222 end else begin D.Step(1219); goto B1219 end;
  B1219:
    D.Trap('TRAP 72');
    Exit;
  B1222:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+41)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := v3 and (7);
    if v4=0 then begin D.Step(1234); goto B1234 end else begin D.Step(1231); goto B1231 end;
  B1231:
    D.Trap('TRAP 72');
    Exit;
  B1234:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+40)];
    v5 := LongInt(Int64(v4) - (1));
    D.Words[D.Check(D.Frame^+9)] := v5;
    v6 := Ord(v2 <= v5);
    if v6=0 then begin D.Step(1282); goto B1282 end else begin D.Step(1249); goto B1249 end;
  B1249:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v2) + (10));
    v4 := D.Words[D.Check(D.Frame^+7)];
    if (v4<0) or (v4>31) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v3)+(v4))];
    v6 := D.Words[D.Check(Int64(v5)+9)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := LongInt(Int64(v7) + (10));
    v9 := D.Words[D.Check(D.Frame^+7)];
    if (v9<0) or (v9>31) then D.Trap('range');
    v10 := D.Words[D.Check(Int64(v8)+(v9))];
    v11 := D.Words[D.Check(Int64(v10)+8)];
    v12 := LongInt(Int64(v6) - (v11));
    v13 := LongInt(Int64(v12) + (1));
    v14 := LongInt(Int64(v1) * (v13));
    D.Words[D.Check(D.Frame^+6)] := v14;
    v15 := D.Words[D.Check(D.Frame^+7)];
    v16 := LongInt(Int64(v15) + (1));
    D.Words[D.Check(D.Frame^+7)] := v16;
    v17 := D.Words[D.Check(D.Frame^+9)];
    v18 := Ord(v16 > v17);
    if v18=0 then begin D.Step(1249); goto B1249 end else begin D.Step(1282); goto B1282 end;
  B1282:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B1284, B1300, B1302, B1308, B1311, B1317, B1319, B1326, B1328, B1339, B1342, B1345, B1348, B1352, B1367, B1381, B1383, B1389, B1392, B1407, B1409, B1418, B1424, B1425;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      1284: goto B1284;
      1300: goto B1300;
      1302: goto B1302;
      1308: goto B1308;
      1311: goto B1311;
      1317: goto B1317;
      1319: goto B1319;
      1326: goto B1326;
      1328: goto B1328;
      1339: goto B1339;
      1342: goto B1342;
      1345: goto B1345;
      1348: goto B1348;
      1352: goto B1352;
      1367: goto B1367;
      1381: goto B1381;
      1383: goto B1383;
      1389: goto B1389;
      1392: goto B1392;
      1407: goto B1407;
      1409: goto B1409;
      1418: goto B1418;
      1424: goto B1424;
      1425: goto B1425;
    else D.Trap('invalid continuation') end;
  B1284:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+16;
    D.Words[D.Check(D.Frame^+9)] := v2;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(1302); goto B1302 end else begin D.Step(1300); goto B1300 end;
  B1300:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1302:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 <> 8);
    if v3=0 then begin D.Step(1311); goto B1311 end else begin D.Step(1308); goto B1308 end;
  B1308:
    D.Trap('TRAP 72');
    Exit;
  B1311:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(1319); goto B1319 end else begin D.Step(1317); goto B1317 end;
  B1317:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1319:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(1328); goto B1328 end else begin D.Step(1326); goto B1326 end;
  B1326:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1328:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := Ord((v4>=0) and (v4<=4));
    D.ResultWord(v4);
    if v5=0 then begin D.Step(1424); goto B1424 end else begin D.Step(1339); goto B1339 end;
  B1339:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1342:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  B1345:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  B1348:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+41)];
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  B1352:
    D.Words[D.Check(D.Frame^+7)] := 1;
    D.Words[D.Check(D.Frame^+8)] := 0;
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+40)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+10)] := v3;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(1418); goto B1418 end else begin D.Step(1367); goto B1367 end;
  B1367:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (10));
    v3 := D.Words[D.Check(D.Frame^+8)];
    if (v3<0) or (v3>31) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := Ord(v4 = 2147483520);
    if v5=0 then begin D.Step(1383); goto B1383 end else begin D.Step(1381); goto B1381 end;
  B1381:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1383:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 <> 8);
    if v3=0 then begin D.Step(1392); goto B1392 end else begin D.Step(1389); goto B1389 end;
  B1389:
    D.Trap('TRAP 72');
    Exit;
  B1392:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    v5 := LongInt(Int64(v2) - (v4));
    v6 := LongInt(Int64(v5) + (1));
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := LongInt(Int64(v6) * (v7));
    D.Words[D.Check(D.Frame^+7)] := v8;
    v9 := Ord(v8 < 0);
    if v9=0 then begin D.Step(1409); goto B1409 end else begin D.Step(1407); goto B1407 end;
  B1407:
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(1409); goto B1409 end;
  B1409:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1367); goto B1367 end else begin D.Step(1418); goto B1418 end;
  B1418:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+41)];
    v4 := LongInt(Int64(v1) * (v3));
    D.ResultWord(v4);
    D.ReturnFrame();
    Exit;
  B1424:
    v1 := D.Argument();
    begin D.Step(1425); goto B1425 end;
  B1425:
    D.ResultWord(32);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine22;
  label B1428, B1434, B1439, B1441, B1446, B1448, B1454, B1457;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1428: goto B1428;
      1434: goto B1434;
      1439: goto B1439;
      1441: goto B1441;
      1446: goto B1446;
      1448: goto B1448;
      1454: goto B1454;
      1457: goto B1457;
    else D.Trap('invalid continuation') end;
  B1428:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 1434;
    D.Enter(21,D.Frame^);
    Exit;
  B1434:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1441); goto B1441 end else begin D.Step(1439); goto B1439 end;
  B1439:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1441:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <= 8);
    if v2=0 then begin D.Step(1448); goto B1448 end else begin D.Step(1446); goto B1446 end;
  B1446:
    D.ResultWord(8);
    D.ReturnFrame();
    Exit;
  B1448:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <= 16);
    if v2=0 then begin D.Step(1457); goto B1457 end else begin D.Step(1454); goto B1454 end;
  B1454:
    D.ResultWord(16);
    D.ReturnFrame();
    Exit;
  B1457:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(32) - (v2));
    v4 := v3 and (31);
    v5 := LongInt(Int64(v1) + (v4));
    D.ResultWord(v5);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine23;
  label B1467, B1482, B1485, B1491, B1494, B1505, B1508, B1511, B1514;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1467: goto B1467;
      1482: goto B1482;
      1485: goto B1485;
      1491: goto B1491;
      1494: goto B1494;
      1505: goto B1505;
      1508: goto B1508;
      1511: goto B1511;
      1514: goto B1514;
    else D.Trap('invalid continuation') end;
  B1467:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+21;
    D.Words[D.Check(D.Frame^+6)] := v2;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := Ord(v4 = 9);
    if v5=0 then begin D.Step(1485); goto B1485 end else begin D.Step(1482); goto B1482 end;
  B1482:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    begin D.Step(1485); goto B1485 end;
  B1485:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 <> 8);
    if v3=0 then begin D.Step(1494); goto B1494 end else begin D.Step(1491); goto B1491 end;
  B1491:
    D.Trap('TRAP 72');
    Exit;
  B1494:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := Ord((v4>=0) and (v4<=1));
    D.ResultWord(v4);
    if v5=0 then begin D.Step(1514); goto B1514 end else begin D.Step(1505); goto B1505 end;
  B1505:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1508:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  B1511:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  B1514:
    v1 := D.Argument();
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine24;
  label B1517, B1527, B1533, B1539, B1545, B1551, B1558, B1565, B1574, B1584;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1517: goto B1517;
      1527: goto B1527;
      1533: goto B1533;
      1539: goto B1539;
      1545: goto B1545;
      1551: goto B1551;
      1558: goto B1558;
      1565: goto B1565;
      1574: goto B1574;
      1584: goto B1584;
    else D.Trap('invalid continuation') end;
  B1517:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := Ord(v4 = 9);
    if v5=0 then begin D.Step(1539); goto B1539 end else begin D.Step(1527); goto B1527 end;
  B1527:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(1539); goto B1539 end else begin D.Step(1533); goto B1533 end;
  B1533:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+12)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1539:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 = 15);
    if v3=0 then begin D.Step(1584); goto B1584 end else begin D.Step(1545); goto B1545 end;
  B1545:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(1558); goto B1558 end else begin D.Step(1551); goto B1551 end;
  B1551:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+41)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1558:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := Ord(v2 = 74);
    if v3=0 then begin D.Step(1584); goto B1584 end else begin D.Step(1565); goto B1565 end;
  B1565:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (8));
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(Int64(v3)+15)];
    v5 := Ord(v4 = 2);
    if v5=0 then begin D.Step(1584); goto B1584 end else begin D.Step(1574); goto B1574 end;
  B1574:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v2) + (8));
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(Int64(v4)+17)];
    D.Words[D.Check(Int64(v1)+0)] := v5;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1584:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine25;
  label B1586, B1595, B1597, B1601, B1604, B1607, B1613, B1619, B1625, B1631, B1637, B1643;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1586: goto B1586;
      1595: goto B1595;
      1597: goto B1597;
      1601: goto B1601;
      1604: goto B1604;
      1607: goto B1607;
      1613: goto B1613;
      1619: goto B1619;
      1625: goto B1625;
      1631: goto B1631;
      1637: goto B1637;
      1643: goto B1643;
    else D.Trap('invalid continuation') end;
  B1586:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Check(D.Frame^+6);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1595;
    D.Enter(24,D.Frame^);
    Exit;
  B1595:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1607); goto B1607 end else begin D.Step(1597); goto B1597 end;
  B1597:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1604); goto B1604 end else begin D.Step(1601); goto B1601 end;
  B1601:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    begin D.Step(1604); goto B1604 end;
  B1604:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1=0);
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  B1607:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 = 9);
    if v3=0 then begin D.Step(1625); goto B1625 end else begin D.Step(1613); goto B1613 end;
  B1613:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    v3 := Ord(v2 = 4);
    if v3=0 then begin D.Step(1643); goto B1643 end else begin D.Step(1619); goto B1619 end;
  B1619:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+13)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1625:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 = 11);
    if v3=0 then begin D.Step(1643); goto B1643 end else begin D.Step(1631); goto B1631 end;
  B1631:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+12)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(1643); goto B1643 end else begin D.Step(1637); goto B1637 end;
  B1637:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+13)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1643:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine26;
  label B1645, B1655, B1661, B1667, B1673, B1678, B1683, B1689, B1695, B1701;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1645: goto B1645;
      1655: goto B1655;
      1661: goto B1661;
      1667: goto B1667;
      1673: goto B1673;
      1678: goto B1678;
      1683: goto B1683;
      1689: goto B1689;
      1695: goto B1695;
      1701: goto B1701;
    else D.Trap('invalid continuation') end;
  B1645:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := Ord(v4 = 9);
    if v5=0 then begin D.Step(1683); goto B1683 end else begin D.Step(1655); goto B1655 end;
  B1655:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    v3 := Ord(v2 = 5);
    if v3=0 then begin D.Step(1667); goto B1667 end else begin D.Step(1661); goto B1661 end;
  B1661:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+13)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1667:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    v3 := Ord(v2 = 6);
    if v3=0 then begin D.Step(1701); goto B1701 end else begin D.Step(1673); goto B1673 end;
  B1673:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+12)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1701); goto B1701 end else begin D.Step(1678); goto B1678 end;
  B1678:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1683:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 = 11);
    if v3=0 then begin D.Step(1701); goto B1701 end else begin D.Step(1689); goto B1689 end;
  B1689:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+12)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(1701); goto B1701 end else begin D.Step(1695); goto B1695 end;
  B1695:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+13)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1701:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine27;
  label B1703, B1713, B1722, B1726, B1727, B1731, B1732, B1738, B1747, B1751, B1752, B1756, B1757;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1703: goto B1703;
      1713: goto B1713;
      1722: goto B1722;
      1726: goto B1726;
      1727: goto B1727;
      1731: goto B1731;
      1732: goto B1732;
      1738: goto B1738;
      1747: goto B1747;
      1751: goto B1751;
      1752: goto B1752;
      1756: goto B1756;
      1757: goto B1757;
    else D.Trap('invalid continuation') end;
  B1703:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := Ord(v4 = 9);
    if v5=0 then begin D.Step(1732); goto B1732 end else begin D.Step(1713); goto B1713 end;
  B1713:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := Ord(v5 = 5);
    if v6=0 then begin D.Step(1727); goto B1727 end else begin D.Step(1722); goto B1722 end;
  B1722:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1726;
    D.Enter(25,D.Frame^);
    Exit;
  B1726:
    D.ReturnFrame();
    Exit;
  B1727:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1731;
    D.Enter(26,D.Frame^);
    Exit;
  B1731:
    D.ReturnFrame();
    Exit;
  B1732:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 = 11);
    if v3=0 then begin D.Step(1757); goto B1757 end else begin D.Step(1738); goto B1738 end;
  B1738:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := Ord(v5 = 5);
    if v6=0 then begin D.Step(1752); goto B1752 end else begin D.Step(1747); goto B1747 end;
  B1747:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1751;
    D.Enter(25,D.Frame^);
    Exit;
  B1751:
    D.ReturnFrame();
    Exit;
  B1752:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1756;
    D.Enter(26,D.Frame^);
    Exit;
  B1756:
    D.ReturnFrame();
    Exit;
  B1757:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine28;
  label B1759, B1767, B1769, B1778, B1784;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1759: goto B1759;
      1767: goto B1767;
      1769: goto B1769;
      1778: goto B1778;
      1784: goto B1784;
    else D.Trap('invalid continuation') end;
  B1759:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1767;
    D.Enter(24,D.Frame^);
    Exit;
  B1767:
    v1 := D.Argument();
    if v1=0 then begin D.ResultWord(0); begin D.Step(1784); goto B1784 end end else begin D.Step(1769); goto B1769 end;
  B1769:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := -(32768);
    v4 := Ord(v2 >= v3);
    if v4=0 then begin D.ResultWord(0); begin D.Step(1784); goto B1784 end end else begin D.Step(1778); goto B1778 end;
  B1778:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <= 4095);
    D.ResultWord(v3);
    begin D.Step(1784); goto B1784 end;
  B1784:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine33;
  label B1785, B1807, B1810, B1819, B1840, B1842, B1859, B1862, B1867, B1871, B1881, B1886, B1888, B1905, B1908, B1913, B1917, B1922, B1925, B1928, B1938, B1940, B1945, B1947, B1952, B1955, B1965, B1991, B1994, B2002, B2004, B2012, B2014, B2016, B2018, B2026, B2028, B2036, B2038, B2063, B2067, B2080;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      1785: goto B1785;
      1807: goto B1807;
      1810: goto B1810;
      1819: goto B1819;
      1840: goto B1840;
      1842: goto B1842;
      1859: goto B1859;
      1862: goto B1862;
      1867: goto B1867;
      1871: goto B1871;
      1881: goto B1881;
      1886: goto B1886;
      1888: goto B1888;
      1905: goto B1905;
      1908: goto B1908;
      1913: goto B1913;
      1917: goto B1917;
      1922: goto B1922;
      1925: goto B1925;
      1928: goto B1928;
      1938: goto B1938;
      1940: goto B1940;
      1945: goto B1945;
      1947: goto B1947;
      1952: goto B1952;
      1955: goto B1955;
      1965: goto B1965;
      1991: goto B1991;
      1994: goto B1994;
      2002: goto B2002;
      2004: goto B2004;
      2012: goto B2012;
      2014: goto B2014;
      2016: goto B2016;
      2018: goto B2018;
      2026: goto B2026;
      2028: goto B2028;
      2036: goto B2036;
      2038: goto B2038;
      2063: goto B2063;
      2067: goto B2067;
      2080: goto B2080;
    else D.Trap('invalid continuation') end;
  B1785:
    D.Reserve(11);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Pool()+38;
    D.Words[D.Check(D.Frame^+14)] := v4;
    D.Words[D.Check(D.Frame^+12)] := 2147483520;
    D.Words[D.Check(D.Frame^+13)] := 2147483520;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := LongInt(Int64(v5) + (8));
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := D.Words[D.Check(Int64(v7)+6)];
    v9 := Ord(v8 <> 10);
    if v9=0 then begin D.Step(1810); goto B1810 end else begin D.Step(1807); goto B1807 end;
  B1807:
    D.Trap('TRAP 72');
    Exit;
  B1810:
    v1 := D.Words[D.Global(6)];
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+40)];
    v4 := Ord(v3 = 3);
    if v4=0 then begin D.Step(2067); goto B2067 end else begin D.Step(1819); goto B1819 end;
  B1819:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (8));
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(D.Frame^+12)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := LongInt(Int64(v4) + (8));
    v6 := D.Words[D.Check(Int64(v5)+2)];
    D.Words[D.Check(D.Frame^+13)] := v6;
    D.Words[D.Check(D.Frame^+11)] := 0;
    D.Words[D.Check(D.Frame^+8)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 0;
    v7 := D.Words[D.Check(D.Frame^+13)];
    v8 := D.Check(D.Frame^+9);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 1840;
    D.Enter(28,D.Frame^);
    Exit;
  B1840:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1871); goto B1871 end else begin D.Step(1842); goto B1842 end;
  B1842:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := v1 or (8192);
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := v3 and (8191);
    v5 := v2 or (v4);
    D.Words[D.Check(D.Frame^+11)] := v5;
    v6 := D.Words[D.Check(D.Frame^+12)];
    v7 := D.Check(D.Frame^+8);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 1859;
    D.Enter(25,D.Frame^);
    Exit;
  B1859:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1965); goto B1965 end else begin D.Step(1862); goto B1862 end;
  B1862:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1867;
    D.Enter(29,D.Frame^);
    Exit;
  B1867:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    begin D.Step(1965); goto B1965 end;
  B1871:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (8));
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(Int64(v3)+16)];
    v5 := Ord(v4 <> 2);
    if v5=0 then begin D.Step(1917); goto B1917 end else begin D.Step(1881); goto B1881 end;
  B1881:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1886;
    D.Enter(28,D.Frame^);
    Exit;
  B1886:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1917); goto B1917 end else begin D.Step(1888); goto B1888 end;
  B1888:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := v1 or (8192);
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := v3 and (8191);
    v5 := v2 or (v4);
    D.Words[D.Check(D.Frame^+11)] := v5;
    v6 := D.Words[D.Check(D.Frame^+13)];
    v7 := D.Check(D.Frame^+8);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 1905;
    D.Enter(25,D.Frame^);
    Exit;
  B1905:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1965); goto B1965 end else begin D.Step(1908); goto B1908 end;
  B1908:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1913;
    D.Enter(29,D.Frame^);
    Exit;
  B1913:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    begin D.Step(1965); goto B1965 end;
  B1917:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1922;
    D.Enter(25,D.Frame^);
    Exit;
  B1922:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1947); goto B1947 end else begin D.Step(1925); goto B1925 end;
  B1925:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(1940); goto B1940 end else begin D.Step(1928); goto B1928 end;
  B1928:
    v1 := D.Words[D.Global(6)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Global(6);
    Inc(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(0);
    PC := 1938;
    D.Enter(29,D.Frame^);
    Exit;
  B1938:
    begin D.Step(1947); goto B1947 end;
  B1940:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1945;
    D.Enter(29,D.Frame^);
    Exit;
  B1945:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    begin D.Step(1947); goto B1947 end;
  B1947:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1952;
    D.Enter(25,D.Frame^);
    Exit;
  B1952:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1965); goto B1965 end else begin D.Step(1955); goto B1955 end;
  B1955:
    v1 := D.Words[D.Global(6)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Global(6);
    Inc(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(0);
    PC := 1965;
    D.Enter(29,D.Frame^);
    Exit;
  B1965:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(RolDWord(Cardinal(v2),25 and 31));
    v4 := v1 or (v3);
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := LongInt(RolDWord(Cardinal(v5),14 and 31));
    v7 := v4 or (v6);
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := v7 or (v8);
    D.Words[D.Check(D.Frame^+11)] := v9;
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := LongInt(Int64(v10) + (8));
    v12 := D.Words[D.Check(Int64(v11)+0)];
    v13 := D.Words[D.Check(Int64(v12)+16)];
    v14 := LongInt(Int64(v13) - (1));
    v15 := Ord((v14>=0) and (v14<=4));
    D.ResultWord(v14);
    if v15=0 then begin D.Step(2038); goto B2038 end else begin D.Step(1991); goto B1991 end;
  B1991:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1994:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := v1 or (1572864);
    D.ResultWord(v2);
    PC := 2002;
    D.Enter(2,D.Frame^);
    Exit;
  B2002:
    begin D.Step(2080); goto B2080 end;
  B2004:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := v1 or (2097152);
    D.ResultWord(v2);
    PC := 2012;
    D.Enter(2,D.Frame^);
    Exit;
  B2012:
    begin D.Step(2080); goto B2080 end;
  B2014:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    PC := 2016;
    D.Enter(2,D.Frame^);
    Exit;
  B2016:
    begin D.Step(2080); goto B2080 end;
  B2018:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := v1 or (524288);
    D.ResultWord(v2);
    PC := 2026;
    D.Enter(2,D.Frame^);
    Exit;
  B2026:
    begin D.Step(2080); goto B2080 end;
  B2028:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := v1 or (1048576);
    D.ResultWord(v2);
    PC := 2036;
    D.Enter(2,D.Frame^);
    Exit;
  B2036:
    begin D.Step(2080); goto B2080 end;
  B2038:
    v1 := D.Argument();
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Pool()+23;
    v5 := D.Reserve(1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(26);
    D.SaveValues();
    D.Store(v5);
    v6 := D.Take();
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := LongInt(Int64(v7) + (8));
    v9 := D.Words[D.Check(Int64(v8)+0)];
    v10 := D.Words[D.Check(Int64(v9)+16)];
    D.Words[D.Check(Int64(v6)+0)] := v10;
    D.RestoreValues(v6);
    D.ResultWord(0);
    PC := 2063;
    D.Invoke(D.Target(2),3);
    Exit;
  B2063:
    D.Release(1);
    begin D.Step(2080); goto B2080 end;
  B2067:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Pool()+30;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(31);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 2080;
    D.Invoke(D.Target(2),3);
    Exit;
  B2080:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Global(6)] := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine29;
  label B2083, B2099, B2101, B2104, B2105, B2111, B2118, B2131, B2132, B2141, B2144, B2148, B2149, B2151, B2155, B2168, B2169, B2179, B2181, B2182, B2186, B2187, B2197, B2199, B2200, B2201, B2221, B2224, B2230, B2237, B2246, B2251, B2252, B2258, B2265, B2278, B2286, B2293, B2306, B2308, B2311, B2314, B2316, B2318, B2329, B2331, B2333, B2336, B2338, B2341, B2343, B2345, B2356, B2358, B2361, B2367, B2373, B2383, B2386, B2398, B2407, B2410, B2430, B2443, B2445, B2448, B2450, B2452, B2464, B2466, B2469, B2482;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      2083: goto B2083;
      2099: goto B2099;
      2101: goto B2101;
      2104: goto B2104;
      2105: goto B2105;
      2111: goto B2111;
      2118: goto B2118;
      2131: goto B2131;
      2132: goto B2132;
      2141: goto B2141;
      2144: goto B2144;
      2148: goto B2148;
      2149: goto B2149;
      2151: goto B2151;
      2155: goto B2155;
      2168: goto B2168;
      2169: goto B2169;
      2179: goto B2179;
      2181: goto B2181;
      2182: goto B2182;
      2186: goto B2186;
      2187: goto B2187;
      2197: goto B2197;
      2199: goto B2199;
      2200: goto B2200;
      2201: goto B2201;
      2221: goto B2221;
      2224: goto B2224;
      2230: goto B2230;
      2237: goto B2237;
      2246: goto B2246;
      2251: goto B2251;
      2252: goto B2252;
      2258: goto B2258;
      2265: goto B2265;
      2278: goto B2278;
      2286: goto B2286;
      2293: goto B2293;
      2306: goto B2306;
      2308: goto B2308;
      2311: goto B2311;
      2314: goto B2314;
      2316: goto B2316;
      2318: goto B2318;
      2329: goto B2329;
      2331: goto B2331;
      2333: goto B2333;
      2336: goto B2336;
      2338: goto B2338;
      2341: goto B2341;
      2343: goto B2343;
      2345: goto B2345;
      2356: goto B2356;
      2358: goto B2358;
      2361: goto B2361;
      2367: goto B2367;
      2373: goto B2373;
      2383: goto B2383;
      2386: goto B2386;
      2398: goto B2398;
      2407: goto B2407;
      2410: goto B2410;
      2430: goto B2430;
      2443: goto B2443;
      2445: goto B2445;
      2448: goto B2448;
      2450: goto B2450;
      2452: goto B2452;
      2464: goto B2464;
      2466: goto B2466;
      2469: goto B2469;
      2482: goto B2482;
    else D.Trap('invalid continuation') end;
  B2083:
    D.Reserve(10);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Pool()+89;
    D.Words[D.Check(D.Frame^+13)] := v4;
    D.Words[D.Check(D.Frame^+11)] := 2147483520;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Check(D.Frame^+10);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 2099;
    D.Enter(24,D.Frame^);
    Exit;
  B2099:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2105); goto B2105 end else begin D.Step(2101); goto B2101 end;
  B2101:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2104;
    D.Enter(10,D.Frame^);
    Exit;
  B2104:
    D.ReturnFrame();
    Exit;
  B2105:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 = 9);
    if v3=0 then begin D.Step(2224); goto B2224 end else begin D.Step(2111); goto B2111 end;
  B2111:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := Ord(v2 > 32);
    if v3=0 then begin D.Step(2132); goto B2132 end else begin D.Step(2118); goto B2118 end;
  B2118:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Pool()+43;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(33);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 2131;
    D.Invoke(D.Target(2),3);
    Exit;
  B2131:
    D.ReturnFrame();
    Exit;
  B2132:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := Ord((v3>=0) and (v3<=5));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(2200); goto B2200 end else begin D.Step(2141); goto B2141 end;
  B2141:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B2144:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+12)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2148;
    D.Enter(10,D.Frame^);
    Exit;
  B2148:
    D.ReturnFrame();
    Exit;
  B2149:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 2151;
    D.Enter(9,D.Frame^);
    Exit;
  B2151:
    v1 := D.Words[D.Global(7)];
    v2 := D.Argument();
    v3 := Ord(v2 <> v1);
    if v3=0 then begin D.Step(2169); goto B2169 end else begin D.Step(2155); goto B2155 end;
  B2155:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Pool()+52;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(36);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 2168;
    D.Invoke(D.Target(2),3);
    Exit;
  B2168:
    D.ReturnFrame();
    Exit;
  B2169:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+12)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+10)];
    D.ResultWord(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v6);
    PC := 2179;
    D.Enter(23,D.Frame^);
    Exit;
  B2179:
    v1 := D.Argument();
    D.RestoreValues(v1);
    PC := 2181;
    D.Enter(11,D.Frame^);
    Exit;
  B2181:
    D.ReturnFrame();
    Exit;
  B2182:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2186;
    D.Enter(15,D.Frame^);
    Exit;
  B2186:
    D.ReturnFrame();
    Exit;
  B2187:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+12)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+10)];
    D.ResultWord(2);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v6);
    PC := 2197;
    D.Enter(23,D.Frame^);
    Exit;
  B2197:
    v1 := D.Argument();
    D.RestoreValues(v1);
    PC := 2199;
    D.Enter(11,D.Frame^);
    Exit;
  B2199:
    D.ReturnFrame();
    Exit;
  B2200:
    v1 := D.Argument();
    begin D.Step(2201); goto B2201 end;
  B2201:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Pool()+62;
    v4 := D.Reserve(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(23);
    D.SaveValues();
    D.Store(v4);
    v5 := D.Take();
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(Int64(v6)+11)];
    D.Words[D.Check(Int64(v5)+0)] := v7;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 2221;
    D.Invoke(D.Target(2),3);
    Exit;
  B2221:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B2224:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 = 15);
    if v3=0 then begin D.Step(2252); goto B2252 end else begin D.Step(2230); goto B2230 end;
  B2230:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := Ord(v2 = 74);
    if v3=0 then begin D.Step(2252); goto B2252 end else begin D.Step(2237); goto B2237 end;
  B2237:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (8));
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(Int64(v3)+15)];
    v5 := Ord(v4 = 1);
    if v5=0 then begin D.Step(2252); goto B2252 end else begin D.Step(2246); goto B2246 end;
  B2246:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2251;
    D.Enter(33,D.Frame^);
    Exit;
  B2251:
    D.ReturnFrame();
    Exit;
  B2252:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 = 15);
    if v3=0 then begin D.Step(2361); goto B2361 end else begin D.Step(2258); goto B2258 end;
  B2258:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := Ord(v2 = 37);
    if v3=0 then begin D.Step(2361); goto B2361 end else begin D.Step(2265); goto B2265 end;
  B2265:
    v1 := D.Words[D.Global(6)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Check(D.Frame^+8);
    v4 := D.Check(D.Frame^+9);
    v5 := D.Check(D.Frame^+12);
    v6 := D.Check(D.Frame^+11);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 2278;
    D.Enter(31,D.Frame^);
    Exit;
  B2278:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+40)];
    v4 := LongInt(Int64(v3) - (1));
    D.ResultWord(v1);
    D.ResultWord(v4);
    PC := 2286;
    D.Enter(20,D.Frame^);
    Exit;
  B2286:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := Ord(v1 > 32);
    if v2=0 then begin D.Step(2308); goto B2308 end else begin D.Step(2293); goto B2293 end;
  B2293:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Pool()+68;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(27);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 2306;
    D.Invoke(D.Target(2),3);
    Exit;
  B2306:
    begin D.Step(2358); goto B2358 end;
  B2308:
    v1 := D.Words[D.Check(D.Frame^+12)];
    if v1=0 then begin D.Step(2333); goto B2333 end else begin D.Step(2311); goto B2311 end;
  B2311:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 2314;
    D.Enter(19,D.Frame^);
    Exit;
  B2314:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2318); goto B2318 end else begin D.Step(2316); goto B2316 end;
  B2316:
    D.ResultWord(0);
    PC := 2318;
    D.Enter(2,D.Frame^);
    Exit;
  B2318:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := D.Words[D.Check(Int64(v6)+7)];
    v8 := D.Words[D.Check(Int64(v7)+7)];
    D.ResultWord(v8);
    PC := 2329;
    D.Enter(23,D.Frame^);
    Exit;
  B2329:
    v1 := D.Argument();
    D.RestoreValues(v1);
    PC := 2331;
    D.Enter(11,D.Frame^);
    Exit;
  B2331:
    begin D.Step(2358); goto B2358 end;
  B2333:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 2336;
    D.Enter(19,D.Frame^);
    Exit;
  B2336:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(2341); goto B2341 end end else begin D.Step(2338); goto B2338 end;
  B2338:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 2341;
    D.Enter(19,D.Frame^);
    Exit;
  B2341:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2345); goto B2345 end else begin D.Step(2343); goto B2343 end;
  B2343:
    D.ResultWord(0);
    PC := 2345;
    D.Enter(2,D.Frame^);
    Exit;
  B2345:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := D.Words[D.Check(Int64(v6)+7)];
    v8 := D.Words[D.Check(Int64(v7)+7)];
    D.ResultWord(v8);
    PC := 2356;
    D.Enter(23,D.Frame^);
    Exit;
  B2356:
    v1 := D.Argument();
    D.RestoreValues(v1);
    PC := 2358;
    D.Enter(12,D.Frame^);
    Exit;
  B2358:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Global(6)] := v1;
    D.ReturnFrame();
    Exit;
  B2361:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 = 15);
    if v3=0 then begin D.Step(2469); goto B2469 end else begin D.Step(2367); goto B2367 end;
  B2367:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := Ord(v2 = 13);
    if v3=0 then begin D.Step(2469); goto B2469 end else begin D.Step(2373); goto B2373 end;
  B2373:
    v1 := D.Words[D.Global(6)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v2) + (8));
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Check(D.Frame^+8);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2383;
    D.Enter(27,D.Frame^);
    Exit;
  B2383:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2398); goto B2398 end else begin D.Step(2386); goto B2386 end;
  B2386:
    v1 := D.Words[D.Global(6)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Global(6);
    Inc(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v3) + (8));
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 2398;
    D.Enter(32,D.Frame^);
    Exit;
  B2398:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (8));
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := Ord(v4 <> 12);
    if v5=0 then begin D.Step(2410); goto B2410 end else begin D.Step(2407); goto B2407 end;
  B2407:
    D.Trap('TRAP 72');
    Exit;
  B2410:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (8));
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(Int64(v3)+9)];
    D.Words[D.Check(D.Frame^+10)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := LongInt(Int64(v5) + (8));
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := D.Words[D.Check(Int64(v7)+10)];
    v9 := SarLongInt(v8,3 and 31);
    D.Words[D.Check(D.Frame^+9)] := v9;
    v10 := D.Words[D.Check(D.Frame^+10)];
    v11 := Ord(v10 > 32);
    if v11=0 then begin D.Step(2445); goto B2445 end else begin D.Step(2430); goto B2430 end;
  B2430:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Pool()+75;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(27);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 2443;
    D.Invoke(D.Target(2),3);
    Exit;
  B2443:
    begin D.Step(2466); goto B2466 end;
  B2445:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 2448;
    D.Enter(19,D.Frame^);
    Exit;
  B2448:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2452); goto B2452 end else begin D.Step(2450); goto B2450 end;
  B2450:
    D.ResultWord(0);
    PC := 2452;
    D.Enter(2,D.Frame^);
    Exit;
  B2452:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := LongInt(Int64(v5) + (8));
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := D.Words[D.Check(Int64(v7)+7)];
    D.ResultWord(v8);
    PC := 2464;
    D.Enter(23,D.Frame^);
    Exit;
  B2464:
    v1 := D.Argument();
    D.RestoreValues(v1);
    PC := 2466;
    D.Enter(11,D.Frame^);
    Exit;
  B2466:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Global(6)] := v1;
    D.ReturnFrame();
    Exit;
  B2469:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Pool()+82;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(27);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 2482;
    D.Invoke(D.Target(2),3);
    Exit;
  B2482:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine34;
  label B2483, B2507, B2510, B2514, B2527, B2533, B2555, B2564, B2568, B2581, B2593, B2596, B2600, B2614, B2639, B2648;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      2483: goto B2483;
      2507: goto B2507;
      2510: goto B2510;
      2514: goto B2514;
      2527: goto B2527;
      2533: goto B2533;
      2555: goto B2555;
      2564: goto B2564;
      2568: goto B2568;
      2581: goto B2581;
      2593: goto B2593;
      2596: goto B2596;
      2600: goto B2600;
      2614: goto B2614;
      2639: goto B2639;
      2648: goto B2648;
    else D.Trap('invalid continuation') end;
  B2483:
    D.Reserve(13);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+13)] := 2147483520;
    D.Words[D.Check(D.Frame^+14)] := 2147483520;
    v3 := D.Words[D.Global(4)];
    D.Words[D.Check(D.Frame^+10)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v4) + (8));
    v6 := D.Words[D.Check(Int64(v5)+0)];
    D.Words[D.Check(D.Frame^+13)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(Int64(v7)+41)];
    D.Words[D.Check(D.Frame^+11)] := v8;
    v9 := D.Words[D.Check(D.Frame^+13)];
    v10 := Ord(v9 = 2147483520);
    if v10=0 then begin D.Step(2510); goto B2510 end else begin D.Step(2507); goto B2507 end;
  B2507:
    D.Trap('TRAP 72');
    Exit;
  B2510:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2514;
    D.Enter(20,D.Frame^);
    Exit;
  B2514:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := LongInt(RorDWord(Cardinal(1),1 and 31));
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Check(Int64(v3)+31);
    v5 := SarLongInt(v4,5 and 31);
    v6 := LongInt(Int64(2) + (v5));
    v7 := v2 or (v6);
    D.ResultWord(v7);
    PC := 2527;
    D.Enter(2,D.Frame^);
    Exit;
  B2527:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(31);
    D.ResultWord(v1);
    D.ResultWord(8);
    PC := 2533;
    D.Enter(16,D.Frame^);
    Exit;
  B2533:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Global(4)];
    if (v2<0) or (v2>999) then D.Trap('range');
    v3 := LongInt(Int64(v1) + (v2));
    D.Words[D.Check(D.Frame^+14)] := v3;
    v4 := D.Global(4);
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Check(Int64(v5)+31);
    v7 := SarLongInt(v6,5 and 31);
    Inc(D.Words[D.Check(v4)],v7);
    v8 := D.Words[D.Check(D.Frame^+13)];
    v9 := D.Words[D.Check(D.Frame^+11)];
    v10 := LongInt(Int64(v9) + (1));
    D.ResultWord(v8);
    D.ResultWord(v10);
    PC := 2555;
    D.Enter(20,D.Frame^);
    Exit;
  B2555:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    D.Words[D.Check(D.Frame^+8)] := 0;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v2 > 32);
    if v3=0 then begin D.Step(2568); goto B2568 end else begin D.Step(2564); goto B2564 end;
  B2564:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Global(4)] := v1;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B2568:
    D.Words[D.Check(D.Frame^+7)] := 1;
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+40)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+15)] := v3;
    v4 := Ord(v3 >= 1);
    if v4=0 then begin D.Step(2648); goto B2648 end else begin D.Step(2581); goto B2581 end;
  B2581:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (8));
    v3 := D.Words[D.Check(D.Frame^+7)];
    if (v3<0) or (v3>31) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    v5 := D.Check(D.Frame^+12);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2593;
    D.Enter(24,D.Frame^);
    Exit;
  B2593:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2600); goto B2600 end else begin D.Step(2596); goto B2596 end;
  B2596:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Global(4)] := v1;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B2600:
    D.Words[D.Check(D.Frame^+9)] := 0;
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := SarLongInt(v1,3 and 31);
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+16)] := v3;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(2639); goto B2639 end else begin D.Step(2614); goto B2614 end;
  B2614:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>65535) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+12)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v3);
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := LongInt(RorDWord(Cardinal(v4),8 and 31));
    D.Words[D.Check(D.Frame^+12)] := v5;
    v6 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v6)],1);
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := LongInt(Int64(v7) + (1));
    D.Words[D.Check(D.Frame^+9)] := v8;
    v9 := D.Words[D.Check(D.Frame^+16)];
    v10 := Ord(v8 > v9);
    if v10=0 then begin D.Step(2614); goto B2614 end else begin D.Step(2639); goto B2639 end;
  B2639:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2581); goto B2581 end else begin D.Step(2648); goto B2648 end;
  B2648:
    v1 := D.Words[D.Global(4)];
    D.Words[D.Global(9)] := v1;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine35;
  label B2652, B2671, B2681, B2686, B2692, B2701, B2713, B2714, B2719, B2722, B2732, B2738, B2741, B2743, B2761, B2773, B2779, B2794;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      2652: goto B2652;
      2671: goto B2671;
      2681: goto B2681;
      2686: goto B2686;
      2692: goto B2692;
      2701: goto B2701;
      2713: goto B2713;
      2714: goto B2714;
      2719: goto B2719;
      2722: goto B2722;
      2732: goto B2732;
      2738: goto B2738;
      2741: goto B2741;
      2743: goto B2743;
      2761: goto B2761;
      2773: goto B2773;
      2779: goto B2779;
      2794: goto B2794;
    else D.Trap('invalid continuation') end;
  B2652:
    D.Reserve(10);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+11)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v3) + (8));
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.Words[D.Check(D.Frame^+11)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(Int64(v6)+41)];
    D.Words[D.Check(D.Frame^+9)] := v7;
    v8 := D.Words[D.Check(D.Frame^+11)];
    v9 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 2671;
    D.Enter(20,D.Frame^);
    Exit;
  B2671:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Check(Int64(v1)+31);
    v3 := SarLongInt(v2,5 and 31);
    D.Words[D.Global(10)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(2);
    D.ResultWord(v4);
    PC := 2681;
    D.Enter(15,D.Frame^);
    Exit;
  B2681:
    v1 := D.Words[D.Global(10)];
    D.ResultWord(2);
    D.ResultWord(2);
    D.ResultWord(v1);
    PC := 2686;
    D.Enter(16,D.Frame^);
    Exit;
  B2686:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 2692;
    D.Enter(20,D.Frame^);
    Exit;
  B2692:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    D.Words[D.Check(D.Frame^+8)] := 0;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v2 > 32);
    if v3=0 then begin D.Step(2714); goto B2714 end else begin D.Step(2701); goto B2701 end;
  B2701:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Pool()+95;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(14);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 2713;
    D.Invoke(D.Target(2),3);
    Exit;
  B2713:
    D.ReturnFrame();
    Exit;
  B2714:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := v1 and (7);
    if v2=0 then begin D.Step(2722); goto B2722 end else begin D.Step(2719); goto B2719 end;
  B2719:
    D.Trap('TRAP 72');
    Exit;
  B2722:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Check(Int64(v3)+9)];
    v5 := LongInt(Int64(v4) - (1));
    v6 := Ord(v2 = v5);
    if v6=0 then begin D.Step(2741); goto B2741 end else begin D.Step(2732); goto B2732 end;
  B2732:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    D.ResultWord(v4);
    PC := 2738;
    D.Enter(23,D.Frame^);
    Exit;
  B2738:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+12)] := v1;
    begin D.Step(2743); goto B2743 end;
  B2741:
    D.Words[D.Check(D.Frame^+12)] := 0;
    begin D.Step(2743); goto B2743 end;
  B2743:
    v1 := D.Words[D.Global(6)];
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Global(6);
    Inc(D.Words[D.Check(v2)],1);
    D.Words[D.Check(D.Frame^+7)] := 1;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+40)];
    v5 := LongInt(Int64(v4) - (1));
    D.Words[D.Check(D.Frame^+13)] := v5;
    v6 := Ord(v5 >= 1);
    if v6=0 then begin D.Step(2794); goto B2794 end else begin D.Step(2761); goto B2761 end;
  B2761:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (8));
    v3 := D.Words[D.Check(D.Frame^+7)];
    if (v3<0) or (v3>31) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    v5 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(0);
    PC := 2773;
    D.Enter(29,D.Frame^);
    Exit;
  B2773:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2779;
    D.Enter(13,D.Frame^);
    Exit;
  B2779:
    v1 := D.Check(D.Frame^+8);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := SarLongInt(v2,3 and 31);
    Inc(D.Words[D.Check(v1)],v3);
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(D.Frame^+7)] := v5;
    v6 := D.Words[D.Check(D.Frame^+13)];
    v7 := Ord(v5 > v6);
    if v7=0 then begin D.Step(2761); goto B2761 end else begin D.Step(2794); goto B2794 end;
  B2794:
    v1 := D.Global(6);
    Dec(D.Words[D.Check(v1)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine30;
  label B2798, B2816, B2825, B2828, B2830, B2834, B2847, B2848, B2854, B2855, B2863, B2864, B2868, B2869, B2875, B2876, B2877, B2897, B2900, B2906, B2915, B2918, B2931, B2932, B2936, B2937, B2958, B2961, B2967, B2973, B2977, B2980, B2984, B2985, B2991, B2997, B3005, B3008, B3017, B3026, B3036, B3040, B3049, B3052, B3060, B3065, B3066, B3079;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      2798: goto B2798;
      2816: goto B2816;
      2825: goto B2825;
      2828: goto B2828;
      2830: goto B2830;
      2834: goto B2834;
      2847: goto B2847;
      2848: goto B2848;
      2854: goto B2854;
      2855: goto B2855;
      2863: goto B2863;
      2864: goto B2864;
      2868: goto B2868;
      2869: goto B2869;
      2875: goto B2875;
      2876: goto B2876;
      2877: goto B2877;
      2897: goto B2897;
      2900: goto B2900;
      2906: goto B2906;
      2915: goto B2915;
      2918: goto B2918;
      2931: goto B2931;
      2932: goto B2932;
      2936: goto B2936;
      2937: goto B2937;
      2958: goto B2958;
      2961: goto B2961;
      2967: goto B2967;
      2973: goto B2973;
      2977: goto B2977;
      2980: goto B2980;
      2984: goto B2984;
      2985: goto B2985;
      2991: goto B2991;
      2997: goto B2997;
      3005: goto B3005;
      3008: goto B3008;
      3017: goto B3017;
      3026: goto B3026;
      3036: goto B3036;
      3040: goto B3040;
      3049: goto B3049;
      3052: goto B3052;
      3060: goto B3060;
      3065: goto B3065;
      3066: goto B3066;
      3079: goto B3079;
    else D.Trap('invalid continuation') end;
  B2798:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+139;
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := D.Pool()+141;
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+6)];
    v7 := Ord(v6 = 9);
    if v7=0 then begin D.Step(2900); goto B2900 end else begin D.Step(2816); goto B2816 end;
  B2816:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    v3 := LongInt(Int64(v2) - (2));
    v4 := Ord((v3>=0) and (v3<=4));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(2876); goto B2876 end else begin D.Step(2825); goto B2825 end;
  B2825:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B2828:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 2830;
    D.Enter(9,D.Frame^);
    Exit;
  B2830:
    v1 := D.Words[D.Global(7)];
    v2 := D.Argument();
    v3 := Ord(v2 <> v1);
    if v3=0 then begin D.Step(2848); goto B2848 end else begin D.Step(2834); goto B2834 end;
  B2834:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Pool()+99;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(40);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 2847;
    D.Invoke(D.Target(2),3);
    Exit;
  B2847:
    D.ReturnFrame();
    Exit;
  B2848:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+12)];
    D.ResultWord(1);
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 2854;
    D.Enter(16,D.Frame^);
    Exit;
  B2854:
    D.ReturnFrame();
    Exit;
  B2855:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+12)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(32);
    D.ResultWord(0);
    PC := 2863;
    D.Enter(11,D.Frame^);
    Exit;
  B2863:
    D.ReturnFrame();
    Exit;
  B2864:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2868;
    D.Enter(15,D.Frame^);
    Exit;
  B2868:
    D.ReturnFrame();
    Exit;
  B2869:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+12)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 2875;
    D.Enter(16,D.Frame^);
    Exit;
  B2875:
    D.ReturnFrame();
    Exit;
  B2876:
    v1 := D.Argument();
    begin D.Step(2877); goto B2877 end;
  B2877:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Pool()+110;
    v4 := D.Reserve(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(23);
    D.SaveValues();
    D.Store(v4);
    v5 := D.Take();
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(Int64(v6)+11)];
    D.Words[D.Check(Int64(v5)+0)] := v7;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 2897;
    D.Invoke(D.Target(2),3);
    Exit;
  B2897:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B2900:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 = 11);
    if v3=0 then begin D.Step(2961); goto B2961 end else begin D.Step(2906); goto B2906 end;
  B2906:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+12)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := Ord((v3>=0) and (v3<=1));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(2937); goto B2937 end else begin D.Step(2915); goto B2915 end;
  B2915:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B2918:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Pool()+116;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(37);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 2931;
    D.Invoke(D.Target(2),3);
    Exit;
  B2931:
    D.ReturnFrame();
    Exit;
  B2932:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2936;
    D.Enter(15,D.Frame^);
    Exit;
  B2936:
    D.ReturnFrame();
    Exit;
  B2937:
    v1 := D.Argument();
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Pool()+126;
    v5 := D.Reserve(1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(23);
    D.SaveValues();
    D.Store(v5);
    v6 := D.Take();
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(Int64(v7)+12)];
    D.Words[D.Check(Int64(v6)+0)] := v8;
    D.RestoreValues(v6);
    D.ResultWord(0);
    PC := 2958;
    D.Invoke(D.Target(2),3);
    Exit;
  B2958:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B2961:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 = 15);
    if v3=0 then begin D.Step(2985); goto B2985 end else begin D.Step(2967); goto B2967 end;
  B2967:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := Ord(v2 = 7);
    if v3=0 then begin D.Step(2985); goto B2985 end else begin D.Step(2973); goto B2973 end;
  B2973:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2977;
    D.Enter(34,D.Frame^);
    Exit;
  B2977:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3079); goto B3079 end else begin D.Step(2980); goto B2980 end;
  B2980:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2984;
    D.Enter(35,D.Frame^);
    Exit;
  B2984:
    D.ReturnFrame();
    Exit;
  B2985:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 = 15);
    if v3=0 then begin D.Step(3066); goto B3066 end else begin D.Step(2991); goto B2991 end;
  B2991:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := Ord(v2 = 13);
    if v3=0 then begin D.Step(3066); goto B3066 end else begin D.Step(2997); goto B2997 end;
  B2997:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (8));
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Check(D.Frame^+6);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 3005;
    D.Enter(27,D.Frame^);
    Exit;
  B3005:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3017); goto B3017 end else begin D.Step(3008); goto B3008 end;
  B3008:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v2) + (8));
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 3017;
    D.Enter(32,D.Frame^);
    Exit;
  B3017:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (8));
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := Ord(v4 = 15);
    if v5=0 then begin D.Step(3040); goto B3040 end else begin D.Step(3026); goto B3026 end;
  B3026:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (8));
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := Ord(v4 = 35);
    if v5=0 then begin D.Step(3040); goto B3040 end else begin D.Step(3036); goto B3036 end;
  B3036:
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(3060); goto B3060 end;
  B3040:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (8));
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := Ord(v4 <> 12);
    if v5=0 then begin D.Step(3052); goto B3052 end else begin D.Step(3049); goto B3049 end;
  B3049:
    D.Trap('TRAP 72');
    Exit;
  B3052:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (8));
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(Int64(v3)+10)];
    v5 := SarLongInt(v4,3 and 31);
    D.Words[D.Check(D.Frame^+7)] := v5;
    begin D.Step(3060); goto B3060 end;
  B3060:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3065;
    D.Enter(16,D.Frame^);
    Exit;
  B3065:
    D.ReturnFrame();
    Exit;
  B3066:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Pool()+132;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(25);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 3079;
    D.Invoke(D.Target(2),3);
    Exit;
  B3079:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine32;
  label B3080, B3092, B3102, B3108, B3118, B3124, B3130, B3139, B3149, B3159, B3168, B3171, B3177, B3186, B3199, B3200, B3203, B3207, B3208, B3213;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      3080: goto B3080;
      3092: goto B3092;
      3102: goto B3102;
      3108: goto B3108;
      3118: goto B3118;
      3124: goto B3124;
      3130: goto B3130;
      3139: goto B3139;
      3149: goto B3149;
      3159: goto B3159;
      3168: goto B3168;
      3171: goto B3171;
      3177: goto B3177;
      3186: goto B3186;
      3199: goto B3199;
      3200: goto B3200;
      3203: goto B3203;
      3207: goto B3207;
      3208: goto B3208;
      3213: goto B3213;
    else D.Trap('invalid continuation') end;
  B3080:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := Ord(v4 = 9);
    if v5=0 then begin D.Step(3102); goto B3102 end else begin D.Step(3092); goto B3092 end;
  B3092:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := Ord(v5 <> 5);
    D.Words[D.Check(D.Frame^+7)] := v6;
    begin D.Step(3200); goto B3200 end;
  B3102:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 = 11);
    if v3=0 then begin D.Step(3118); goto B3118 end else begin D.Step(3108); goto B3108 end;
  B3108:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := Ord(v5 <> 5);
    D.Words[D.Check(D.Frame^+7)] := v6;
    begin D.Step(3200); goto B3200 end;
  B3118:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 = 15);
    if v3=0 then begin D.Step(3186); goto B3186 end else begin D.Step(3124); goto B3124 end;
  B3124:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := Ord(v2 = 13);
    if v3=0 then begin D.Step(3186); goto B3186 end else begin D.Step(3130); goto B3130 end;
  B3130:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (8));
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := Ord(v4 = 15);
    if v5=0 then begin D.Step(3159); goto B3159 end else begin D.Step(3139); goto B3139 end;
  B3139:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (8));
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := Ord(v4 = 35);
    if v5=0 then begin D.Step(3159); goto B3159 end else begin D.Step(3149); goto B3149 end;
  B3149:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (8));
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := LongInt(Int64(v3) + (8));
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.Words[D.Check(D.Frame^+6)] := v5;
    begin D.Step(3177); goto B3177 end;
  B3159:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (8));
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := Ord(v4 <> 12);
    if v5=0 then begin D.Step(3171); goto B3171 end else begin D.Step(3168); goto B3168 end;
  B3168:
    D.Trap('TRAP 72');
    Exit;
  B3171:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (8));
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    D.Words[D.Check(D.Frame^+6)] := v4;
    begin D.Step(3177); goto B3177 end;
  B3177:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := Ord(v4 <> 5);
    D.Words[D.Check(D.Frame^+7)] := v5;
    begin D.Step(3200); goto B3200 end;
  B3186:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Pool()+146;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(28);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 3199;
    D.Invoke(D.Target(2),3);
    Exit;
  B3199:
    D.ReturnFrame();
    Exit;
  B3200:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=0 then begin D.Step(3208); goto B3208 end else begin D.Step(3203); goto B3203 end;
  B3203:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3207;
    D.Enter(30,D.Frame^);
    Exit;
  B3207:
    D.ReturnFrame();
    Exit;
  B3208:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 3213;
    D.Enter(29,D.Frame^);
    Exit;
  B3213:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine36;
  label B3214, B3221, B3224, B3237, B3240;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      3214: goto B3214;
      3221: goto B3221;
      3224: goto B3224;
      3237: goto B3237;
      3240: goto B3240;
    else D.Trap('invalid continuation') end;
  B3214:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := Ord(v3 = 9);
    if v4=0 then begin D.Step(3224); goto B3224 end else begin D.Step(3221); goto B3221 end;
  B3221:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  B3224:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Pool()+154;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(23);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 3237;
    D.Invoke(D.Target(2),3);
    Exit;
  B3237:
    D.Trap('TRAP 70');
    Exit;
  B3240:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine37;
  label B3241, B3253, B3256, B3266, B3269;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      3241: goto B3241;
      3253: goto B3253;
      3256: goto B3256;
      3266: goto B3266;
      3269: goto B3269;
    else D.Trap('invalid continuation') end;
  B3241:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := Ord(v4 <> 8);
    if v5=0 then begin D.Step(3256); goto B3256 end else begin D.Step(3253); goto B3253 end;
  B3253:
    D.Trap('TRAP 72');
    Exit;
  B3256:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := Ord(v5 <> 3);
    if v6=0 then begin D.Step(3269); goto B3269 end else begin D.Step(3266); goto B3266 end;
  B3266:
    D.Trap('TRAP 72');
    Exit;
  B3269:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (10));
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>31) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    v5 := D.Words[D.Check(Int64(v4)+8)];
    D.ResultWord(v5);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine31;
  label B3279, B3288, B3291, B3298, B3301, B3308, B3311, B3318, B3321, B3335, B3343, B3362, B3374, B3376, B3386, B3396, B3404, B3407, B3423, B3425, B3430, B3432, B3441, B3445, B3448, B3457, B3462, B3464, B3473, B3486, B3490, B3500, B3505, B3507, B3524, B3532, B3536, B3546, B3551, B3570, B3573, B3582, B3585, B3588, B3595, B3605;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      3279: goto B3279;
      3288: goto B3288;
      3291: goto B3291;
      3298: goto B3298;
      3301: goto B3301;
      3308: goto B3308;
      3311: goto B3311;
      3318: goto B3318;
      3321: goto B3321;
      3335: goto B3335;
      3343: goto B3343;
      3362: goto B3362;
      3374: goto B3374;
      3376: goto B3376;
      3386: goto B3386;
      3396: goto B3396;
      3404: goto B3404;
      3407: goto B3407;
      3423: goto B3423;
      3425: goto B3425;
      3430: goto B3430;
      3432: goto B3432;
      3441: goto B3441;
      3445: goto B3445;
      3448: goto B3448;
      3457: goto B3457;
      3462: goto B3462;
      3464: goto B3464;
      3473: goto B3473;
      3486: goto B3486;
      3490: goto B3490;
      3500: goto B3500;
      3505: goto B3505;
      3507: goto B3507;
      3524: goto B3524;
      3532: goto B3532;
      3536: goto B3536;
      3546: goto B3546;
      3551: goto B3551;
      3570: goto B3570;
      3573: goto B3573;
      3582: goto B3582;
      3585: goto B3585;
      3588: goto B3588;
      3595: goto B3595;
      3605: goto B3605;
    else D.Trap('invalid continuation') end;
  B3279:
    D.SaveValues();
    D.Reserve(6);
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 <> 15);
    if v3=0 then begin D.Step(3291); goto B3291 end else begin D.Step(3288); goto B3288 end;
  B3288:
    D.Trap('TRAP 72');
    Exit;
  B3291:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := Ord(v2 <> 37);
    if v3=0 then begin D.Step(3301); goto B3301 end else begin D.Step(3298); goto B3298 end;
  B3298:
    D.Trap('TRAP 72');
    Exit;
  B3301:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+40)];
    v3 := Ord(v2 <= 1);
    if v3=0 then begin D.Step(3311); goto B3311 end else begin D.Step(3308); goto B3308 end;
  B3308:
    D.Trap('TRAP 72');
    Exit;
  B3311:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (8));
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 3318;
    D.Enter(26,D.Frame^);
    Exit;
  B3318:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3335); goto B3335 end else begin D.Step(3321); goto B3321 end;
  B3321:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Global(6)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Global(6);
    Inc(D.Words[D.Check(v3)],1);
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := LongInt(Int64(v4) + (8));
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    D.ResultWord(v6);
    D.ResultWord(v8);
    PC := 3335;
    D.Enter(30,D.Frame^);
    Exit;
  B3335:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := LongInt(Int64(v2) + (8));
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.ResultWord(v4);
    PC := 3343;
    D.Enter(36,D.Frame^);
    Exit;
  B3343:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    D.Words[D.Check(D.Frame^+12)] := 0;
    D.Words[D.Check(D.Frame^+14)] := 1;
    D.Words[D.Check(D.Frame^+11)] := 1;
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(Int64(v4)+40)];
    v6 := LongInt(Int64(v5) - (1));
    D.Words[D.Check(D.Frame^+15)] := v6;
    v7 := Ord(v6 >= 1);
    if v7=0 then begin D.Step(3582); goto B3582 end else begin D.Step(3362); goto B3362 end;
  B3362:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (8));
    v3 := D.Words[D.Check(D.Frame^+11)];
    if (v3<0) or (v3>31) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    v5 := D.Check(D.Frame^+13);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 3374;
    D.Enter(24,D.Frame^);
    Exit;
  B3374:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3404); goto B3404 end else begin D.Step(3376); goto B3376 end;
  B3376:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.SaveValues();
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := LongInt(Int64(v5) - (1));
    D.ResultWord(v4);
    D.ResultWord(v6);
    PC := 3386;
    D.Enter(37,D.Frame^);
    Exit;
  B3386:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) - (v2));
    D.ResultWord(v4);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(D.Frame^+11)];
    v8 := LongInt(Int64(v7) - (1));
    D.ResultWord(v6);
    D.ResultWord(v8);
    PC := 3396;
    D.Enter(20,D.Frame^);
    Exit;
  B3396:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := SarLongInt(v2,3 and 31);
    v4 := D.Argument();
    v5 := LongInt(Int64(v4) * (v3));
    v6 := D.Argument();
    v7 := LongInt(Int64(v6) + (v5));
    D.Words[D.Check(D.Frame^+12)] := v7;
    begin D.Step(3573); goto B3573 end;
  B3404:
    v1 := D.Words[D.Check(D.Frame^+14)];
    if v1=0 then begin D.Step(3507); goto B3507 end else begin D.Step(3407); goto B3407 end;
  B3407:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(6)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Global(6);
    Inc(D.Words[D.Check(v3)],1);
    D.Words[D.Check(D.Frame^+14)] := 0;
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := LongInt(Int64(v4) + (8));
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := D.Check(D.Frame^+9);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 3423;
    D.Enter(25,D.Frame^);
    Exit;
  B3423:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3464); goto B3464 end else begin D.Step(3425); goto B3425 end;
  B3425:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 3430;
    D.Enter(37,D.Frame^);
    Exit;
  B3430:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3448); goto B3448 end else begin D.Step(3432); goto B3432 end;
  B3432:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.SaveValues();
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.ResultWord(v5);
    D.ResultWord(0);
    PC := 3441;
    D.Enter(37,D.Frame^);
    Exit;
  B3441:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := -(v2);
    D.ResultWord(v3);
    PC := 3445;
    D.Enter(16,D.Frame^);
    Exit;
  B3445:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    begin D.Step(3448); goto B3448 end;
  B3448:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.SaveValues();
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.ResultWord(v5);
    D.ResultWord(0);
    PC := 3457;
    D.Enter(20,D.Frame^);
    Exit;
  B3457:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := SarLongInt(v2,3 and 31);
    D.ResultWord(v3);
    PC := 3462;
    D.Enter(17,D.Frame^);
    Exit;
  B3462:
    begin D.Step(3573); goto B3573 end;
  B3464:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (8));
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(0);
    PC := 3473;
    D.Enter(29,D.Frame^);
    Exit;
  B3473:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.SaveValues();
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    D.ResultWord(v8);
    D.ResultWord(0);
    PC := 3486;
    D.Enter(37,D.Frame^);
    Exit;
  B3486:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := -(v2);
    D.ResultWord(v3);
    PC := 3490;
    D.Enter(16,D.Frame^);
    Exit;
  B3490:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    D.ResultWord(v6);
    D.ResultWord(0);
    PC := 3500;
    D.Enter(20,D.Frame^);
    Exit;
  B3500:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := SarLongInt(v2,3 and 31);
    D.ResultWord(v3);
    PC := 3505;
    D.Enter(17,D.Frame^);
    Exit;
  B3505:
    begin D.Step(3573); goto B3573 end;
  B3507:
    v1 := D.Words[D.Global(6)];
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Global(6);
    Inc(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := LongInt(Int64(v3) + (8));
    v5 := D.Words[D.Check(D.Frame^+11)];
    if (v5<0) or (v5>31) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v4)+(v5))];
    v7 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(0);
    PC := 3524;
    D.Enter(29,D.Frame^);
    Exit;
  B3524:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 3532;
    D.Enter(37,D.Frame^);
    Exit;
  B3532:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := -(v2);
    D.ResultWord(v3);
    PC := 3536;
    D.Enter(16,D.Frame^);
    Exit;
  B3536:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := LongInt(Int64(v4) - (1));
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 3546;
    D.Enter(20,D.Frame^);
    Exit;
  B3546:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := SarLongInt(v2,3 and 31);
    D.ResultWord(v3);
    PC := 3551;
    D.Enter(17,D.Frame^);
    Exit;
  B3551:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(RolDWord(Cardinal(v2),25 and 31));
    v4 := 1572864 or (v3);
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := LongInt(RolDWord(Cardinal(v6),14 and 31));
    v8 := v4 or (v7);
    v9 := D.Words[D.Check(D.Frame^+10)];
    v10 := v8 or (v9);
    D.ResultWord(v10);
    PC := 3570;
    D.Enter(2,D.Frame^);
    Exit;
  B3570:
    v1 := D.Global(6);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(3573); goto B3573 end;
  B3573:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(3362); goto B3362 end else begin D.Step(3582); goto B3582 end;
  B3582:
    v1 := D.Words[D.Check(D.Frame^+12)];
    if v1=0 then begin D.Step(3595); goto B3595 end else begin D.Step(3585); goto B3585 end;
  B3585:
    v1 := D.Words[D.Check(D.Frame^+14)];
    if v1=0 then begin D.Step(3595); goto B3595 end else begin D.Step(3588); goto B3588 end;
  B3588:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.ReturnFrame();
    Exit;
  B3595:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 3605;
    D.Enter(16,D.Frame^);
    Exit;
  B3605:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine38;
  label B3606, B3626, B3629, B3645, B3650, B3653, B3668, B3672, B3680, B3682, B3688, B3701, B3703, B3716, B3728, B3746, B3762, B3777, B3781, B3787, B3794, B3797, B3803, B3816, B3818, B3824, B3826, B3830, B3842, B3844, B3857, B3859, B3861, B3873, B3875, B3887, B3899;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      3606: goto B3606;
      3626: goto B3626;
      3629: goto B3629;
      3645: goto B3645;
      3650: goto B3650;
      3653: goto B3653;
      3668: goto B3668;
      3672: goto B3672;
      3680: goto B3680;
      3682: goto B3682;
      3688: goto B3688;
      3701: goto B3701;
      3703: goto B3703;
      3716: goto B3716;
      3728: goto B3728;
      3746: goto B3746;
      3762: goto B3762;
      3777: goto B3777;
      3781: goto B3781;
      3787: goto B3787;
      3794: goto B3794;
      3797: goto B3797;
      3803: goto B3803;
      3816: goto B3816;
      3818: goto B3818;
      3824: goto B3824;
      3826: goto B3826;
      3830: goto B3830;
      3842: goto B3842;
      3844: goto B3844;
      3857: goto B3857;
      3859: goto B3859;
      3861: goto B3861;
      3873: goto B3873;
      3875: goto B3875;
      3887: goto B3887;
      3899: goto B3899;
    else D.Trap('invalid continuation') end;
  B3606:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (8));
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(Int64(v5)+6)];
    v7 := Ord(v6 <> 10);
    if v7=0 then begin D.Step(3629); goto B3629 end else begin D.Step(3626); goto B3626 end;
  B3626:
    D.Trap('TRAP 72');
    Exit;
  B3629:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    D.Words[D.Check(D.Frame^+5)] := 1;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+40)];
    v5 := LongInt(Int64(v4) - (1));
    D.Words[D.Check(D.Frame^+9)] := v5;
    v6 := Ord(v5 >= 1);
    if v6=0 then begin D.Step(3728); goto B3728 end else begin D.Step(3645); goto B3645 end;
  B3645:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(3653); goto B3653 end else begin D.Step(3650); goto B3650 end;
  B3650:
    D.Trap('TRAP 72');
    Exit;
  B3653:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (8));
    v3 := D.Words[D.Check(D.Frame^+5)];
    if (v3<0) or (v3>31) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+12)];
    v7 := Ord(v6 = 1);
    if v7=0 then begin D.Step(3682); goto B3682 end else begin D.Step(3668); goto B3668 end;
  B3668:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    if v2=0 then begin D.Step(3716); goto B3716 end else begin D.Step(3672); goto B3672 end;
  B3672:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+13)];
    v4 := D.Check(Int64(v3)+16);
    D.ResultWord(v1);
    D.ResultWord(v4);
    D.ResultWord(0);
    PC := 3680;
    D.Enter(29,D.Frame^);
    Exit;
  B3680:
    begin D.Step(3716); goto B3716 end;
  B3682:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+12)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(3703); goto B3703 end else begin D.Step(3688); goto B3688 end;
  B3688:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Pool()+160;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(32);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 3701;
    D.Invoke(D.Target(2),3);
    Exit;
  B3701:
    begin D.Step(3716); goto B3716 end;
  B3703:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Pool()+169;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(32);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 3716;
    D.Invoke(D.Target(2),3);
    Exit;
  B3716:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(3645); goto B3645 end else begin D.Step(3728); goto B3728 end;
  B3728:
    v1 := LongInt(RorDWord(Cardinal(1),1 and 31));
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+17)];
    v4 := SarLongInt(v3,2 and 31);
    v5 := D.Words[D.Global(4)];
    v6 := LongInt(Int64(v4) - (v5));
    v7 := v6 and (1073741823);
    v8 := v1 or (v7);
    D.ResultWord(v8);
    PC := 3746;
    D.Enter(2,D.Frame^);
    Exit;
  B3746:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    D.Words[D.Check(D.Frame^+5)] := 1;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+40)];
    v5 := LongInt(Int64(v4) - (1));
    D.Words[D.Check(D.Frame^+9)] := v5;
    v6 := Ord(v5 >= 1);
    if v6=0 then begin D.Step(3899); goto B3899 end else begin D.Step(3762); goto B3762 end;
  B3762:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (8));
    v3 := D.Words[D.Check(D.Frame^+5)];
    if (v3<0) or (v3>31) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+12)];
    v7 := Ord(v6 = 1);
    if v7=0 then begin D.Step(3887); goto B3887 end else begin D.Step(3777); goto B3777 end;
  B3777:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    if v2=0 then begin D.Step(3887); goto B3887 end else begin D.Step(3781); goto B3781 end;
  B3781:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 = 9);
    if v3=0 then begin D.Step(3875); goto B3875 end else begin D.Step(3787); goto B3787 end;
  B3787:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := Ord(v2 > 32);
    if v3=0 then begin D.Step(3797); goto B3797 end else begin D.Step(3794); goto B3794 end;
  B3794:
    D.Trap('TRAP 72');
    Exit;
  B3797:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(3818); goto B3818 end else begin D.Step(3803); goto B3803 end;
  B3803:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Pool()+178;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(22);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 3816;
    D.Invoke(D.Target(2),3);
    Exit;
  B3816:
    begin D.Step(3887); goto B3887 end;
  B3818:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(3861); goto B3861 end else begin D.Step(3824); goto B3824 end;
  B3824:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 3826;
    D.Enter(9,D.Frame^);
    Exit;
  B3826:
    v1 := D.Words[D.Global(7)];
    v2 := D.Argument();
    v3 := Ord(v2 <> v1);
    if v3=0 then begin D.Step(3844); goto B3844 end else begin D.Step(3830); goto B3830 end;
  B3830:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Pool()+184;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(14);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 3842;
    D.Invoke(D.Target(2),3);
    Exit;
  B3842:
    begin D.Step(3887); goto B3887 end;
  B3844:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+12)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+13)];
    v5 := D.Check(Int64(v4)+16);
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(Int64(v6)+10)];
    D.ResultWord(1);
    D.ResultWord(v2);
    D.ResultWord(v5);
    D.ResultWord(v7);
    D.SaveValues();
    v8 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v8);
    PC := 3857;
    D.Enter(23,D.Frame^);
    Exit;
  B3857:
    v1 := D.Argument();
    D.RestoreValues(v1);
    PC := 3859;
    D.Enter(13,D.Frame^);
    Exit;
  B3859:
    begin D.Step(3887); goto B3887 end;
  B3861:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Pool()+188;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(14);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 3873;
    D.Invoke(D.Target(2),3);
    Exit;
  B3873:
    begin D.Step(3887); goto B3887 end;
  B3875:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Pool()+192;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(14);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 3887;
    D.Invoke(D.Target(2),3);
    Exit;
  B3887:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(3762); goto B3762 end else begin D.Step(3899); goto B3899 end;
  B3899:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine39;
  label B3900, B3912, B3913, B3919, B3922, B3932, B3947, B3950, B3956, B3963, B3977, B3981, B3987, B3994, B4000, B4013, B4016, B4022, B4024, B4028, B4040, B4043, B4048, B4050, B4060, B4062, B4065, B4075, B4087, B4089, B4095, B4101, B4103, B4107, B4119, B4122, B4128, B4131, B4143, B4146, B4152, B4159, B4172, B4182, B4190, B4194, B4206, B4208, B4230, B4239, B4245, B4247, B4252, B4255, B4265, B4270, B4272, B4276, B4290, B4292, B4294, B4308, B4310, B4315, B4321, B4327, B4337, B4340, B4354, B4363, B4373, B4382, B4389, B4398, B4401, B4417, B4424, B4429, B4436, B4439, B4446, B4455, B4461, B4463, B4468, B4471, B4481, B4485, B4487, B4489, B4504, B4506, B4510, B4522, B4524, B4531;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      3900: goto B3900;
      3912: goto B3912;
      3913: goto B3913;
      3919: goto B3919;
      3922: goto B3922;
      3932: goto B3932;
      3947: goto B3947;
      3950: goto B3950;
      3956: goto B3956;
      3963: goto B3963;
      3977: goto B3977;
      3981: goto B3981;
      3987: goto B3987;
      3994: goto B3994;
      4000: goto B4000;
      4013: goto B4013;
      4016: goto B4016;
      4022: goto B4022;
      4024: goto B4024;
      4028: goto B4028;
      4040: goto B4040;
      4043: goto B4043;
      4048: goto B4048;
      4050: goto B4050;
      4060: goto B4060;
      4062: goto B4062;
      4065: goto B4065;
      4075: goto B4075;
      4087: goto B4087;
      4089: goto B4089;
      4095: goto B4095;
      4101: goto B4101;
      4103: goto B4103;
      4107: goto B4107;
      4119: goto B4119;
      4122: goto B4122;
      4128: goto B4128;
      4131: goto B4131;
      4143: goto B4143;
      4146: goto B4146;
      4152: goto B4152;
      4159: goto B4159;
      4172: goto B4172;
      4182: goto B4182;
      4190: goto B4190;
      4194: goto B4194;
      4206: goto B4206;
      4208: goto B4208;
      4230: goto B4230;
      4239: goto B4239;
      4245: goto B4245;
      4247: goto B4247;
      4252: goto B4252;
      4255: goto B4255;
      4265: goto B4265;
      4270: goto B4270;
      4272: goto B4272;
      4276: goto B4276;
      4290: goto B4290;
      4292: goto B4292;
      4294: goto B4294;
      4308: goto B4308;
      4310: goto B4310;
      4315: goto B4315;
      4321: goto B4321;
      4327: goto B4327;
      4337: goto B4337;
      4340: goto B4340;
      4354: goto B4354;
      4363: goto B4363;
      4373: goto B4373;
      4382: goto B4382;
      4389: goto B4389;
      4398: goto B4398;
      4401: goto B4401;
      4417: goto B4417;
      4424: goto B4424;
      4429: goto B4429;
      4436: goto B4436;
      4439: goto B4439;
      4446: goto B4446;
      4455: goto B4455;
      4461: goto B4461;
      4463: goto B4463;
      4468: goto B4468;
      4471: goto B4471;
      4481: goto B4481;
      4485: goto B4485;
      4487: goto B4487;
      4489: goto B4489;
      4504: goto B4504;
      4506: goto B4506;
      4510: goto B4510;
      4522: goto B4522;
      4524: goto B4524;
      4531: goto B4531;
    else D.Trap('invalid continuation') end;
  B3900:
    D.Reserve(16);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v2 := D.Words[D.Global(5)];
    if v2=0 then begin D.Step(3913); goto B3913 end else begin D.Step(3912); goto B3912 end;
  B3912:
    D.ReturnFrame();
    Exit;
  B3913:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 <> 15);
    if v3=0 then begin D.Step(3922); goto B3922 end else begin D.Step(3919); goto B3919 end;
  B3919:
    D.Trap('TRAP 72');
    Exit;
  B3922:
    D.Words[D.Global(10)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := Ord(v2 = 24);
    if v3=0 then begin D.Step(4524); goto B4524 end else begin D.Step(3932); goto B3932 end;
  B3932:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (8));
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v4) + (8));
    v6 := D.Words[D.Check(Int64(v5)+1)];
    D.Words[D.Check(D.Frame^+6)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := Ord(v7 = 2147483520);
    if v8=0 then begin D.Step(3950); goto B3950 end else begin D.Step(3947); goto B3947 end;
  B3947:
    D.Trap('TRAP 72');
    Exit;
  B3950:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 = 9);
    if v3=0 then begin D.Step(4146); goto B4146 end else begin D.Step(3956); goto B3956 end;
  B3956:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := Ord(v2 > 32);
    if v3=0 then begin D.Step(3994); goto B3994 end else begin D.Step(3963); goto B3963 end;
  B3963:
    v1 := D.Words[D.Global(6)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Global(6);
    Inc(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Global(6)];
    D.Words[D.Check(D.Frame^+10)] := v3;
    v4 := D.Global(6);
    Inc(D.Words[D.Check(v4)],1);
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 3977;
    D.Enter(30,D.Frame^);
    Exit;
  B3977:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3981;
    D.Enter(30,D.Frame^);
    Exit;
  B3981:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+10)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 3987;
    D.Enter(18,D.Frame^);
    Exit;
  B3987:
    v1 := D.Global(6);
    Dec(D.Words[D.Check(v1)],2);
    begin PC := 4694; Exit end;
  B3994:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(4016); goto B4016 end else begin D.Step(4000); goto B4000 end;
  B4000:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Pool()+196;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(22);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 4013;
    D.Invoke(D.Target(2),3);
    Exit;
  B4013:
    begin PC := 4694; Exit end;
  B4016:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(4095); goto B4095 end else begin D.Step(4022); goto B4022 end;
  B4022:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 4024;
    D.Enter(9,D.Frame^);
    Exit;
  B4024:
    v1 := D.Words[D.Global(7)];
    v2 := D.Argument();
    v3 := Ord(v2 <> v1);
    if v3=0 then begin D.Step(4043); goto B4043 end else begin D.Step(4028); goto B4028 end;
  B4028:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Pool()+202;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(14);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 4040;
    D.Invoke(D.Target(2),3);
    Exit;
  B4040:
    begin PC := 4694; Exit end;
  B4043:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4048;
    D.Enter(25,D.Frame^);
    Exit;
  B4048:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4065); goto B4065 end else begin D.Step(4050); goto B4050 end;
  B4050:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+12)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+10)];
    D.ResultWord(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v6);
    PC := 4060;
    D.Enter(23,D.Frame^);
    Exit;
  B4060:
    v1 := D.Argument();
    D.RestoreValues(v1);
    PC := 4062;
    D.Enter(13,D.Frame^);
    Exit;
  B4062:
    begin PC := 4694; Exit end;
  B4065:
    v1 := D.Global(6);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Global(6)];
    v4 := LongInt(Int64(v3) - (1));
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(0);
    PC := 4075;
    D.Enter(29,D.Frame^);
    Exit;
  B4075:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+12)];
    v3 := D.Words[D.Global(6)];
    v4 := LongInt(Int64(v3) - (1));
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+10)];
    D.ResultWord(1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.SaveValues();
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v7);
    PC := 4087;
    D.Enter(23,D.Frame^);
    Exit;
  B4087:
    v1 := D.Argument();
    D.RestoreValues(v1);
    PC := 4089;
    D.Enter(13,D.Frame^);
    Exit;
  B4089:
    v1 := D.Global(6);
    Dec(D.Words[D.Check(v1)],1);
    begin PC := 4694; Exit end;
  B4095:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    v3 := Ord(v2 = 4);
    if v3=0 then begin D.Step(4131); goto B4131 end else begin D.Step(4101); goto B4101 end;
  B4101:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 4103;
    D.Enter(9,D.Frame^);
    Exit;
  B4103:
    v1 := D.Words[D.Global(8)];
    v2 := D.Argument();
    v3 := Ord(v2 <> v1);
    if v3=0 then begin D.Step(4122); goto B4122 end else begin D.Step(4107); goto B4107 end;
  B4107:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Pool()+206;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(14);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 4119;
    D.Invoke(D.Target(2),3);
    Exit;
  B4119:
    begin PC := 4694; Exit end;
  B4122:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+13)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 4128;
    D.Enter(29,D.Frame^);
    Exit;
  B4128:
    begin PC := 4694; Exit end;
  B4131:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Pool()+210;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(14);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 4143;
    D.Invoke(D.Target(2),3);
    Exit;
  B4143:
    begin PC := 4694; Exit end;
  B4146:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 = 15);
    if v3=0 then begin D.Step(4315); goto B4315 end else begin D.Step(4152); goto B4152 end;
  B4152:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := Ord(v2 = 37);
    if v3=0 then begin D.Step(4315); goto B4315 end else begin D.Step(4159); goto B4159 end;
  B4159:
    v1 := D.Words[D.Global(6)];
    D.Words[D.Check(D.Frame^+14)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Check(D.Frame^+17);
    v4 := D.Check(D.Frame^+18);
    v5 := D.Check(D.Frame^+19);
    v6 := D.Check(D.Frame^+7);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 4172;
    D.Enter(31,D.Frame^);
    Exit;
  B4172:
    v1 := D.Words[D.Global(4)];
    D.Words[D.Check(D.Frame^+15)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+40)];
    v5 := LongInt(Int64(v4) - (1));
    D.ResultWord(v2);
    D.ResultWord(v5);
    PC := 4182;
    D.Enter(20,D.Frame^);
    Exit;
  B4182:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+16)] := v1;
    v2 := Ord(v1 > 32);
    if v2=0 then begin D.Step(4247); goto B4247 end else begin D.Step(4190); goto B4190 end;
  B4190:
    v1 := D.Words[D.Check(D.Frame^+19)];
    if v1=0 then begin D.Step(4208); goto B4208 end else begin D.Step(4194); goto B4194 end;
  B4194:
    v1 := D.Words[D.Global(6)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Global(6);
    Inc(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Check(D.Frame^+17)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(D.Frame^+18)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 4206;
    D.Enter(16,D.Frame^);
    Exit;
  B4206:
    begin D.Step(4230); goto B4230 end;
  B4208:
    v1 := D.Words[D.Check(D.Frame^+18)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+17)];
    v3 := LongInt(RolDWord(Cardinal(v2),14 and 31));
    v4 := 1572864 or (v3);
    v5 := D.Words[D.Check(D.Frame^+18)];
    v6 := v4 or (v5);
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := LongInt(RolDWord(Cardinal(v7),25 and 31));
    v9 := v6 or (v8);
    D.ResultWord(v9);
    PC := 4230;
    D.Enter(2,D.Frame^);
    Exit;
  B4230:
    v1 := D.Words[D.Global(6)];
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Global(6);
    Inc(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 4239;
    D.Enter(30,D.Frame^);
    Exit;
  B4239:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(D.Frame^+16)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 4245;
    D.Enter(18,D.Frame^);
    Exit;
  B4245:
    begin D.Step(4310); goto B4310 end;
  B4247:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Check(D.Frame^+10);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4252;
    D.Enter(25,D.Frame^);
    Exit;
  B4252:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4265); goto B4265 end else begin D.Step(4255); goto B4255 end;
  B4255:
    v1 := D.Words[D.Global(6)];
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Global(6);
    Inc(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(0);
    PC := 4265;
    D.Enter(29,D.Frame^);
    Exit;
  B4265:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+15)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(4272); goto B4272 end else begin D.Step(4270); goto B4270 end;
  B4270:
    D.ResultWord(0);
    PC := 4272;
    D.Enter(2,D.Frame^);
    Exit;
  B4272:
    v1 := D.Words[D.Check(D.Frame^+19)];
    if v1=0 then begin D.Step(4294); goto B4294 end else begin D.Step(4276); goto B4276 end;
  B4276:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Words[D.Check(D.Frame^+18)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(D.Frame^+16)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := D.Words[D.Check(Int64(v6)+7)];
    v8 := D.Words[D.Check(Int64(v7)+7)];
    D.ResultWord(v8);
    PC := 4290;
    D.Enter(23,D.Frame^);
    Exit;
  B4290:
    v1 := D.Argument();
    D.RestoreValues(v1);
    PC := 4292;
    D.Enter(13,D.Frame^);
    Exit;
  B4292:
    begin D.Step(4310); goto B4310 end;
  B4294:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Words[D.Check(D.Frame^+18)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(D.Frame^+16)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := D.Words[D.Check(Int64(v6)+7)];
    v8 := D.Words[D.Check(Int64(v7)+7)];
    D.ResultWord(v8);
    PC := 4308;
    D.Enter(23,D.Frame^);
    Exit;
  B4308:
    v1 := D.Argument();
    D.RestoreValues(v1);
    PC := 4310;
    D.Enter(14,D.Frame^);
    Exit;
  B4310:
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Global(6)] := v1;
    begin PC := 4694; Exit end;
  B4315:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 = 15);
    if v3=0 then begin D.Step(4510); goto B4510 end else begin D.Step(4321); goto B4321 end;
  B4321:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := Ord(v2 = 13);
    if v3=0 then begin D.Step(4510); goto B4510 end else begin D.Step(4327); goto B4327 end;
  B4327:
    v1 := D.Words[D.Global(6)];
    D.Words[D.Check(D.Frame^+14)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v2) + (8));
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Check(D.Frame^+17);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 4337;
    D.Enter(27,D.Frame^);
    Exit;
  B4337:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4354); goto B4354 end else begin D.Step(4340); goto B4340 end;
  B4340:
    v1 := D.Words[D.Global(6)];
    D.Words[D.Check(D.Frame^+17)] := v1;
    v2 := D.Global(6);
    Inc(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v3) + (8));
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(D.Frame^+17)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 4354;
    D.Enter(32,D.Frame^);
    Exit;
  B4354:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (8));
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := Ord(v4 = 15);
    if v5=0 then begin D.Step(4389); goto B4389 end else begin D.Step(4363); goto B4363 end;
  B4363:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (8));
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := Ord(v4 = 35);
    if v5=0 then begin D.Step(4389); goto B4389 end else begin D.Step(4373); goto B4373 end;
  B4373:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (8));
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := LongInt(Int64(v3) + (8));
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.ResultWord(v5);
    PC := 4382;
    D.Enter(22,D.Frame^);
    Exit;
  B4382:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+16)] := v1;
    D.Words[D.Check(D.Frame^+18)] := 0;
    begin D.Step(4417); goto B4417 end;
  B4389:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (8));
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := Ord(v4 <> 12);
    if v5=0 then begin D.Step(4401); goto B4401 end else begin D.Step(4398); goto B4398 end;
  B4398:
    D.Trap('TRAP 72');
    Exit;
  B4401:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (8));
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(Int64(v3)+9)];
    D.Words[D.Check(D.Frame^+16)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := LongInt(Int64(v5) + (8));
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := D.Words[D.Check(Int64(v7)+10)];
    v9 := SarLongInt(v8,3 and 31);
    D.Words[D.Check(D.Frame^+18)] := v9;
    begin D.Step(4417); goto B4417 end;
  B4417:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := Ord(v1 > 32);
    if v2=0 then begin D.Step(4463); goto B4463 end else begin D.Step(4424); goto B4424 end;
  B4424:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(4436); goto B4436 end else begin D.Step(4429); goto B4429 end;
  B4429:
    v1 := D.Words[D.Global(6)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Global(6);
    Inc(D.Words[D.Check(v2)],1);
    begin D.Step(4439); goto B4439 end;
  B4436:
    v1 := D.Words[D.Check(D.Frame^+17)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    begin D.Step(4439); goto B4439 end;
  B4439:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+18)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 4446;
    D.Enter(16,D.Frame^);
    Exit;
  B4446:
    v1 := D.Words[D.Global(6)];
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Global(6);
    Inc(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 4455;
    D.Enter(30,D.Frame^);
    Exit;
  B4455:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(D.Frame^+16)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 4461;
    D.Enter(18,D.Frame^);
    Exit;
  B4461:
    begin D.Step(4506); goto B4506 end;
  B4463:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Check(D.Frame^+10);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4468;
    D.Enter(25,D.Frame^);
    Exit;
  B4468:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4481); goto B4481 end else begin D.Step(4471); goto B4471 end;
  B4471:
    v1 := D.Words[D.Global(6)];
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Global(6);
    Inc(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(0);
    PC := 4481;
    D.Enter(29,D.Frame^);
    Exit;
  B4481:
    v1 := D.Words[D.Check(D.Frame^+17)];
    D.ResultWord(v1);
    PC := 4485;
    D.Enter(19,D.Frame^);
    Exit;
  B4485:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4489); goto B4489 end else begin D.Step(4487); goto B4487 end;
  B4487:
    D.ResultWord(0);
    PC := 4489;
    D.Enter(2,D.Frame^);
    Exit;
  B4489:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Words[D.Check(D.Frame^+18)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(D.Frame^+16)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := LongInt(Int64(v5) + (8));
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := D.Words[D.Check(Int64(v7)+7)];
    D.ResultWord(v8);
    PC := 4504;
    D.Enter(23,D.Frame^);
    Exit;
  B4504:
    v1 := D.Argument();
    D.RestoreValues(v1);
    PC := 4506;
    D.Enter(13,D.Frame^);
    Exit;
  B4506:
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Global(6)] := v1;
    begin PC := 4694; Exit end;
  B4510:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Pool()+214;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(14);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 4522;
    D.Invoke(D.Target(2),3);
    Exit;
  B4522:
    begin PC := 4694; Exit end;
  B4524:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := Ord(v2 = 74);
    if v3=0 then begin PC := 4536; Exit end else begin D.Step(4531); goto B4531 end;
  B4531:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 4534;
    D.Enter(38,D.Frame^);
    Exit;
  end;
  procedure Routine39_1;
  label B4534, B4536, B4543, B4551, B4554, B4563, B4566, B4575, B4578, B4613, B4616, B4623, B4631, B4646, B4663, B4668, B4670, B4682, B4694, B4699, B4705;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20: LongInt;
  begin
    case PC of
      4534: goto B4534;
      4536: goto B4536;
      4543: goto B4543;
      4551: goto B4551;
      4554: goto B4554;
      4563: goto B4563;
      4566: goto B4566;
      4575: goto B4575;
      4578: goto B4578;
      4613: goto B4613;
      4616: goto B4616;
      4623: goto B4623;
      4631: goto B4631;
      4646: goto B4646;
      4663: goto B4663;
      4668: goto B4668;
      4670: goto B4670;
      4682: goto B4682;
      4694: goto B4694;
      4699: goto B4699;
      4705: goto B4705;
    else D.Trap('invalid continuation') end;
  B4534:
    begin D.Step(4694); goto B4694 end;
  B4536:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := Ord(v2 = 54);
    if v3=0 then begin D.Step(4682); goto B4682 end else begin D.Step(4543); goto B4543 end;
  B4543:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (8));
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(4554); goto B4554 end else begin D.Step(4551); goto B4551 end;
  B4551:
    D.Trap('TRAP 72');
    Exit;
  B4554:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (8));
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := Ord(v4 <> 9);
    if v5=0 then begin D.Step(4566); goto B4566 end else begin D.Step(4563); goto B4563 end;
  B4563:
    D.Trap('TRAP 72');
    Exit;
  B4566:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (8));
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(Int64(v3)+11)];
    v5 := Ord(v4 <> 4);
    if v5=0 then begin D.Step(4578); goto B4578 end else begin D.Step(4575); goto B4575 end;
  B4575:
    D.Trap('TRAP 72');
    Exit;
  B4578:
    v1 := D.Words[D.Global(6)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Global(6);
    Inc(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Global(6)];
    D.Words[D.Check(D.Frame^+10)] := v3;
    v4 := D.Global(6);
    Inc(D.Words[D.Check(v4)],1);
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := LongInt(Int64(v5) + (8));
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v7)+13)] := v8;
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := LongInt(Int64(v9) + (8));
    v11 := D.Words[D.Check(Int64(v10)+0)];
    v12 := D.Words[D.Check(Int64(v11)+7)];
    v13 := D.Words[D.Check(Int64(v12)+8)];
    D.Words[D.Check(D.Frame^+11)] := v13;
    v14 := D.Words[D.Check(D.Frame^+4)];
    v15 := LongInt(Int64(v14) + (8));
    v16 := D.Words[D.Check(Int64(v15)+0)];
    v17 := D.Words[D.Check(Int64(v16)+7)];
    v18 := D.Words[D.Check(Int64(v17)+9)];
    D.Words[D.Check(D.Frame^+12)] := v18;
    v19 := D.Words[D.Check(D.Frame^+11)];
    v20 := Ord(v18 >= v19);
    if v20=0 then begin D.Step(4670); goto B4670 end else begin D.Step(4613); goto B4613 end;
  B4613:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4616;
    D.Enter(10,D.Frame^);
    Exit;
  B4616:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := LongInt(Int64(v3) + (1));
    v5 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 4623;
    D.Enter(10,D.Frame^);
    Exit;
  B4623:
    v1 := D.Words[D.Global(4)];
    D.Words[D.Check(D.Frame^+16)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Token(0,39);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 4631;
    D.Enter(3,D.Frame^);
    Exit;
  B4631:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(RolDWord(Cardinal(v1),25 and 31));
    v3 := 10493953 or (v2);
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := LongInt(RolDWord(Cardinal(v4),14 and 31));
    v6 := v3 or (v5);
    D.ResultWord(v6);
    PC := 4646;
    D.Enter(2,D.Frame^);
    Exit;
  B4646:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := v3 and (4194303);
    v5 := 1325400064 or (v4);
    D.ResultWord(v5);
    PC := 4663;
    D.Enter(2,D.Frame^);
    Exit;
  B4663:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 4668;
    D.Enter(16,D.Frame^);
    Exit;
  B4668:
    v1 := D.Words[D.Global(4)];
    D.Words[D.Global(9)] := v1;
    begin D.Step(4670); goto B4670 end;
  B4670:
    v1 := D.Global(6);
    Dec(D.Words[D.Check(v1)],2);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (8));
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(Int64(v4)+13)] := 0;
    begin D.Step(4694); goto B4694 end;
  B4682:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Pool()+218;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(14);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 4694;
    D.Invoke(D.Target(2),3);
    Exit;
  B4694:
    v1 := D.Words[D.Global(10)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(4705); goto B4705 end else begin D.Step(4699); goto B4699 end;
  B4699:
    v1 := D.Words[D.Global(10)];
    v2 := -(v1);
    D.ResultWord(2);
    D.ResultWord(2);
    D.ResultWord(v2);
    PC := 4705;
    D.Enter(16,D.Frame^);
    Exit;
  B4705:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine40;
  label B4706, B4713, B4716, B4722, B4729;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      4706: goto B4706;
      4713: goto B4713;
      4716: goto B4716;
      4722: goto B4722;
      4729: goto B4729;
    else D.Trap('invalid continuation') end;
  B4706:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := Ord(v3 <> 9);
    if v4=0 then begin D.Step(4716); goto B4716 end else begin D.Step(4713); goto B4713 end;
  B4713:
    D.Trap('TRAP 72');
    Exit;
  B4716:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    v3 := Ord(v2 = 5);
    if v3=0 then begin D.Step(4729); goto B4729 end else begin D.Step(4722); goto B4722 end;
  B4722:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+13)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+12)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 4729;
    D.Enter(16,D.Frame^);
    Exit;
  B4729:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine41;
  label B4730, B4739, B4740, B4752, B4755, B4761, B4764, B4766, B4767, B4777, B4781, B4791, B4796, B4812, B4814, B4819, B4824, B4828, B4834, B4837, B4839, B4845, B4851, B4855;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      4730: goto B4730;
      4739: goto B4739;
      4740: goto B4740;
      4752: goto B4752;
      4755: goto B4755;
      4761: goto B4761;
      4764: goto B4764;
      4766: goto B4766;
      4767: goto B4767;
      4777: goto B4777;
      4781: goto B4781;
      4791: goto B4791;
      4796: goto B4796;
      4812: goto B4812;
      4814: goto B4814;
      4819: goto B4819;
      4824: goto B4824;
      4828: goto B4828;
      4834: goto B4834;
      4837: goto B4837;
      4839: goto B4839;
      4845: goto B4845;
      4851: goto B4851;
      4855: goto B4855;
    else D.Trap('invalid continuation') end;
  B4730:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+15)];
    v4 := Ord((Cardinal(v3)<32) and Odd(Cardinal(6) shr (v3 and 31)));
    if v4=0 then begin D.Step(4740); goto B4740 end else begin D.Step(4739); goto B4739 end;
  B4739:
    D.ReturnFrame();
    Exit;
  B4740:
    v1 := D.Words[D.Global(4)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+15)];
    v5 := Ord((Cardinal(v4)<32) and Odd(Cardinal(24) shr (v4 and 31)));
    v6 := Ord(v5=0);
    if v6=0 then begin D.Step(4755); goto B4755 end else begin D.Step(4752); goto B4752 end;
  B4752:
    D.Trap('TRAP 72');
    Exit;
  B4755:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Cardinal(v2) shl (2 and 31));
    D.Words[D.Check(Int64(v1)+17)] := v3;
    begin D.Step(4761); goto B4761 end;
  B4761:
    PC := 4764;
    D.Invoke(D.Target(2),5);
    Exit;
  B4764:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4767); goto B4767 end else begin D.Step(4766); goto B4766 end;
  B4766:
    D.ReturnFrame();
    Exit;
  B4767:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(4)] := v1;
    D.Words[D.Global(5)] := 0;
    D.ResultWord(5767168);
    PC := 4777;
    D.Enter(2,D.Frame^);
    Exit;
  B4777:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+12)];
    if v2=0 then begin D.Step(4814); goto B4814 end else begin D.Step(4781); goto B4781 end;
  B4781:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    D.Words[D.Global(2)] := v2;
    v3 := LongInt(Int64(v2) + (1));
    D.Words[D.Global(6)] := v3;
    v4 := D.Words[D.Global(2)];
    D.ResultWord(2);
    D.ResultWord(v4);
    PC := 4791;
    D.Enter(15,D.Frame^);
    Exit;
  B4791:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Token(0,40);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4796;
    D.Enter(5,D.Frame^);
    Exit;
  B4796:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+12)];
    v3 := LongInt(Int64(v2) + (3));
    v4 := SarLongInt(v3,2 and 31);
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := LongInt(Cardinal(v4) shl (2 and 31));
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(2);
    D.ResultWord(2);
    D.ResultWord(v6);
    PC := 4812;
    D.Enter(16,D.Frame^);
    Exit;
  B4812:
    begin D.Step(4819); goto B4819 end;
  B4814:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    D.Words[D.Global(6)] := v2;
    D.Words[D.Global(2)] := 0;
    begin D.Step(4819); goto B4819 end;
  B4819:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Token(0,39);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4824;
    D.Enter(3,D.Frame^);
    Exit;
  B4824:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+12)];
    if v2=0 then begin D.Step(4839); goto B4839 end else begin D.Step(4828); goto B4828 end;
  B4828:
    D.ResultWord(5496840);
    PC := 4834;
    D.Enter(2,D.Frame^);
    Exit;
  B4834:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 4837;
    D.Enter(15,D.Frame^);
    Exit;
  B4837:
    begin D.Step(4845); goto B4845 end;
  B4839:
    D.ResultWord(13885448);
    PC := 4845;
    D.Enter(2,D.Frame^);
    Exit;
  B4845:
    D.ResultWord(14155776);
    PC := 4851;
    D.Enter(2,D.Frame^);
    Exit;
  B4851:
    v1 := D.Words[D.Global(5)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4761); goto B4761 end else begin D.Step(4855); goto B4855 end;
  B4855:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine42;
  label B4856, B4869, B4882, B4891;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      4856: goto B4856;
      4869: goto B4869;
      4882: goto B4882;
      4891: goto B4891;
    else D.Trap('invalid continuation') end;
  B4856:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := Ord(v3 <= v4);
    if v5=0 then begin D.Step(4891); goto B4891 end else begin D.Step(4869); goto B4869 end;
  B4869:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>999) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Cardinal(v4) shl (2 and 31));
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 4882;
    D.Invoke(D.Target(4),2);
    Exit;
  B4882:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(4869); goto B4869 end else begin D.Step(4891); goto B4891 end;
  B4891:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B4892, B4918, B4935, B4944, B4946, B4960, B4965, B4971, B4977, B4980, B4982, B4983, B4987, B4993;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      4892: goto B4892;
      4918: goto B4918;
      4935: goto B4935;
      4944: goto B4944;
      4946: goto B4946;
      4960: goto B4960;
      4965: goto B4965;
      4971: goto B4971;
      4977: goto B4977;
      4980: goto B4980;
      4982: goto B4982;
      4983: goto B4983;
      4987: goto B4987;
      4993: goto B4993;
    else D.Trap('invalid continuation') end;
  B4892:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(7)] := v2;
    D.Words[D.Global(8)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+17)];
    v5 := LongInt(Int64(v4) + (3));
    v6 := SarLongInt(v5,2 and 31);
    D.Words[D.Global(4)] := v6;
    D.Words[D.Check(D.Frame^+5)] := 0;
    v7 := D.Words[D.Global(4)];
    v8 := LongInt(Int64(v7) - (1));
    D.Words[D.Check(D.Frame^+8)] := v8;
    v9 := Ord(v8 >= 0);
    if v9=0 then begin D.Step(4935); goto B4935 end else begin D.Step(4918); goto B4918 end;
  B4918:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>999) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v2))] := 0;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(4918); goto B4918 end else begin D.Step(4935); goto B4935 end;
  B4935:
    v1 := D.Words[D.Global(4)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Global(4)];
    D.Words[D.Global(9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Token(0,41);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 4944;
    D.Enter(7,D.Frame^);
    Exit;
  B4944:
    v1 := D.Words[D.Global(4)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin D.Step(4946); goto B4946 end;
  B4946:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Global(4)] := v1;
    D.Words[D.Global(9)] := v1;
    D.Words[D.Global(5)] := 0;
    D.Words[D.Global(6)] := 8;
    D.ResultWord(5767168);
    PC := 4960;
    D.Enter(2,D.Frame^);
    Exit;
  B4960:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Token(0,39);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4965;
    D.Enter(3,D.Frame^);
    Exit;
  B4965:
    D.ResultWord(13885448);
    PC := 4971;
    D.Enter(2,D.Frame^);
    Exit;
  B4971:
    D.ResultWord(14155776);
    PC := 4977;
    D.Enter(2,D.Frame^);
    Exit;
  B4977:
    PC := 4980;
    D.Invoke(D.Target(2),5);
    Exit;
  B4980:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4983); goto B4983 end else begin D.Step(4982); goto B4982 end;
  B4982:
    D.ReturnFrame();
    Exit;
  B4983:
    v1 := D.Words[D.Global(5)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4946); goto B4946 end else begin D.Step(4987); goto B4987 end;
  B4987:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) - (1));
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 4993;
    D.Enter(42,D.Frame^);
    Exit;
  B4993:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B4994;
  begin
    case PC of
      4994: goto B4994;
    else D.Trap('invalid continuation') end;
  B4994:
    D.Words[D.Global(7)] := 2147483520;
    D.Words[D.Global(8)] := 2147483520;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    172..172: Routine2;
    185..224: Routine4;
    225..257: Routine3;
    258..307: Routine6;
    308..321: Routine5;
    322..376: Routine8;
    377..393: Routine7;
    394..419: Routine9;
    424..499: Routine10;
    500..590: Routine11;
    591..650: Routine12;
    651..741: Routine13;
    742..801: Routine14;
    802..825: Routine15;
    826..896: Routine16;
    897..1046: Routine17;
    1047..1112: Routine18;
    1119..1192: Routine19;
    1194..1282: Routine20;
    1284..1425: Routine21;
    1428..1457: Routine22;
    1467..1514: Routine23;
    1517..1584: Routine24;
    1586..1643: Routine25;
    1645..1701: Routine26;
    1703..1757: Routine27;
    1759..1784: Routine28;
    1785..2080: Routine33;
    2083..2482: Routine29;
    2483..2648: Routine34;
    2652..2794: Routine35;
    2798..3079: Routine30;
    3080..3213: Routine32;
    3214..3240: Routine36;
    3241..3269: Routine37;
    3279..3605: Routine31;
    3606..3899: Routine38;
    3900..4531: Routine39;
    4534..4705: Routine39_1;
    4706..4729: Routine40;
    4730..4855: Routine41;
    4856..4891: Routine42;
    4892..4993: Routine1;
    4994..4994: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

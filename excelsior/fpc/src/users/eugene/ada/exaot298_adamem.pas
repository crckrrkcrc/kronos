unit ExAot298_adaMem;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from ada/adaMem.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init298(var Image: TCodeModule);
procedure Run298(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init298(var Image: TCodeModule);
  const DataBytes: array[0..287] of Byte = (
    97,100,97,77,101,109,0,0,211,204,201,219,203,207,205,32,205,206,207,199,207,32,208,193,210,193,205,197,212,210,207,215,
    0,0,0,0,32,32,102,117,110,99,44,32,114,108,32,37,49,100,44,32,118,97,108,48,32,37,52,100,44,32,118,97,
    108,49,32,37,52,100,44,32,37,115,92,110,0,0,0,0,32,32,118,97,114,44,32,32,114,108,32,37,49,100,44,32,
    118,97,108,48,32,37,52,100,44,32,118,97,108,49,32,37,52,100,44,32,37,115,92,110,0,0,0,0,32,32,112,114,
    109,44,32,32,114,108,32,37,49,100,44,32,118,97,108,48,32,37,52,100,44,32,32,32,32,32,32,32,32,32,32,44,
    32,37,115,92,110,0,0,0,32,32,101,120,112,111,114,116,32,32,32,37,53,100,32,98,121,116,101,115,92,110,0,0,
    32,32,112,114,105,118,97,116,101,32,32,37,53,100,32,98,121,116,101,115,92,110,0,0,175,4,0,0,94,4,0,0,
    130,0,0,0,72,0,0,0,193,0,0,0,149,0,0,0,9,1,0,0,210,0,0,0,70,1,0,0,26,1,0,0,
    87,1,0,0,235,1,0,0,225,1,0,0,137,2,0,0,7,3,0,0,222,3,0,0,241,3,0,0,87,4,0,0);

  begin with Image do begin
    Name := 'adaMem'; Path := Name+'.pas';
    Pool := 54; Procs := 18; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 10; SetLength(Imports,4);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 7;
    Imports[1].Target := 546;
    Imports[2].Target := 716;
    Imports[3].Target := 547;
  end end;

procedure Run298(var PC: Integer; const D: TDirectContext);
  procedure Routine3;
  label B72, B76, B81, B86, B89, B95, B102, B104, B110, B117, B119, B124, B129;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      72: goto B72;
      76: goto B76;
      81: goto B81;
      86: goto B86;
      89: goto B89;
      95: goto B95;
      102: goto B102;
      104: goto B104;
      110: goto B110;
      117: goto B117;
      119: goto B119;
      124: goto B124;
      129: goto B129;
    else D.Trap('invalid continuation') end;
  B72:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(76); goto B76 end;
  B76:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(129); goto B129 end else begin D.Step(81); goto B81 end;
  B81:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(89); goto B89 end else begin D.Step(86); goto B86 end;
  B86:
    D.Trap('TRAP 72');
    Exit;
  B89:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 = 13);
    if v3=0 then begin D.Step(104); goto B104 end else begin D.Step(95); goto B95 end;
  B95:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+10)];
    v5 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 102;
    D.Enter(3,v5);
    Exit;
  B102:
    begin D.Step(124); goto B124 end;
  B104:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 = 15);
    if v3=0 then begin D.Step(119); goto B119 end else begin D.Step(110); goto B110 end;
  B110:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+42)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    D.ResultWord(2147483520);
    PC := 117;
    D.Enter(3,v3);
    Exit;
  B117:
    begin D.Step(124); goto B124 end;
  B119:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    PC := 124;
    D.IndirectCall();
    Exit;
  B124:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(76); goto B76 end;
  B129:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B130, B140, B143, B148;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      130: goto B130;
      140: goto B140;
      143: goto B143;
      148: goto B148;
    else D.Trap('invalid continuation') end;
  B130:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := Ord(v4 <> 13);
    if v5=0 then begin D.Step(143); goto B143 end else begin D.Step(140); goto B140 end;
  B140:
    D.Trap('TRAP 72');
    Exit;
  B143:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+10)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 148;
    D.Enter(3,D.Frame^);
    Exit;
  B148:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B149, B150, B155, B161, B166, B168, B174, B180, B182, B187, B192;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      149: goto B149;
      150: goto B150;
      155: goto B155;
      161: goto B161;
      166: goto B166;
      168: goto B168;
      174: goto B174;
      180: goto B180;
      182: goto B182;
      187: goto B187;
      192: goto B192;
    else D.Trap('invalid continuation') end;
  B149:
    v1 := D.Argument();
    D.Store(v1);
    begin D.Step(150); goto B150 end;
  B150:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(192); goto B192 end else begin D.Step(155); goto B155 end;
  B155:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 = 13);
    if v3=0 then begin D.Step(168); goto B168 end else begin D.Step(161); goto B161 end;
  B161:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 166;
    D.Enter(5,v3);
    Exit;
  B166:
    begin D.Step(187); goto B187 end;
  B168:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 = 15);
    if v3=0 then begin D.Step(182); goto B182 end else begin D.Step(174); goto B174 end;
  B174:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+42)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 180;
    D.Enter(5,v3);
    Exit;
  B180:
    begin D.Step(187); goto B187 end;
  B182:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    PC := 187;
    D.IndirectCall();
    Exit;
  B187:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    begin D.Step(150); goto B150 end;
  B192:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B193, B203, B206, B209;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      193: goto B193;
      203: goto B203;
      206: goto B206;
      209: goto B209;
    else D.Trap('invalid continuation') end;
  B193:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := Ord(v4 <> 13);
    if v5=0 then begin D.Step(206); goto B206 end else begin D.Step(203); goto B203 end;
  B203:
    D.Trap('TRAP 72');
    Exit;
  B206:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    D.ResultWord(v2);
    PC := 209;
    D.Enter(5,D.Frame^);
    Exit;
  B209:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B210, B211, B216, B222, B227, B229, B235, B240, B245, B247, B253, B259, B264;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      210: goto B210;
      211: goto B211;
      216: goto B216;
      222: goto B222;
      227: goto B227;
      229: goto B229;
      235: goto B235;
      240: goto B240;
      245: goto B245;
      247: goto B247;
      253: goto B253;
      259: goto B259;
      264: goto B264;
    else D.Trap('invalid continuation') end;
  B210:
    v1 := D.Argument();
    D.Store(v1);
    begin D.Step(211); goto B211 end;
  B211:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(264); goto B264 end else begin D.Step(216); goto B216 end;
  B216:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 = 13);
    if v3=0 then begin D.Step(229); goto B229 end else begin D.Step(222); goto B222 end;
  B222:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 227;
    D.Enter(7,v3);
    Exit;
  B227:
    begin D.Step(259); goto B259 end;
  B229:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 = 10);
    if v3=0 then begin D.Step(247); goto B247 end else begin D.Step(235); goto B235 end;
  B235:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    PC := 240;
    D.IndirectCall();
    Exit;
  B240:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 245;
    D.Enter(7,v3);
    Exit;
  B245:
    begin D.Step(259); goto B259 end;
  B247:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 = 15);
    if v3=0 then begin D.Step(259); goto B259 end else begin D.Step(253); goto B253 end;
  B253:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+42)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 259;
    D.Enter(7,v3);
    Exit;
  B259:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    begin D.Step(211); goto B211 end;
  B264:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B265, B275, B278, B281;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      265: goto B265;
      275: goto B275;
      278: goto B278;
      281: goto B281;
    else D.Trap('invalid continuation') end;
  B265:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := Ord(v4 <> 13);
    if v5=0 then begin D.Step(278); goto B278 end else begin D.Step(275); goto B275 end;
  B275:
    D.Trap('TRAP 72');
    Exit;
  B278:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    D.ResultWord(v2);
    PC := 281;
    D.Enter(7,D.Frame^);
    Exit;
  B281:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B282, B283, B288, B294, B299, B301, B307, B313, B315, B320, B325;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      282: goto B282;
      283: goto B283;
      288: goto B288;
      294: goto B294;
      299: goto B299;
      301: goto B301;
      307: goto B307;
      313: goto B313;
      315: goto B315;
      320: goto B320;
      325: goto B325;
    else D.Trap('invalid continuation') end;
  B282:
    v1 := D.Argument();
    D.Store(v1);
    begin D.Step(283); goto B283 end;
  B283:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(325); goto B325 end else begin D.Step(288); goto B288 end;
  B288:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 = 13);
    if v3=0 then begin D.Step(301); goto B301 end else begin D.Step(294); goto B294 end;
  B294:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 299;
    D.Enter(9,v3);
    Exit;
  B299:
    begin D.Step(320); goto B320 end;
  B301:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 = 15);
    if v3=0 then begin D.Step(315); goto B315 end else begin D.Step(307); goto B307 end;
  B307:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+42)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 313;
    D.Enter(9,v3);
    Exit;
  B313:
    begin D.Step(320); goto B320 end;
  B315:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    PC := 320;
    D.IndirectCall();
    Exit;
  B320:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    begin D.Step(283); goto B283 end;
  B325:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B326, B336, B339, B342;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      326: goto B326;
      336: goto B336;
      339: goto B339;
      342: goto B342;
    else D.Trap('invalid continuation') end;
  B326:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := Ord(v4 <> 10);
    if v5=0 then begin D.Step(339); goto B339 end else begin D.Step(336); goto B336 end;
  B336:
    D.Trap('TRAP 72');
    Exit;
  B339:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    D.ResultWord(v2);
    PC := 342;
    D.Enter(9,D.Frame^);
    Exit;
  B342:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B343, B350, B355, B375, B381, B386, B393, B412, B419, B445, B451, B470, B480;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      343: goto B343;
      350: goto B350;
      355: goto B355;
      375: goto B375;
      381: goto B381;
      386: goto B386;
      393: goto B393;
      412: goto B412;
      419: goto B419;
      445: goto B445;
      451: goto B451;
      470: goto B470;
      480: goto B480;
    else D.Trap('invalid continuation') end;
  B343:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := Ord(v3 = 10);
    if v4=0 then begin D.Step(375); goto B375 end else begin D.Step(350); goto B350 end;
  B350:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+15)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(375); goto B375 end else begin D.Step(355); goto B355 end;
  B355:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(2)];
    v3 := LongInt(Int64(4) - (v2));
    v4 := v3 and (3);
    v5 := LongInt(Int64(v1) + (v4));
    D.Words[D.Global(2)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v6)+15)] := 3;
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v7)+16)] := v8;
    v9 := D.Global(2);
    Inc(D.Words[D.Check(v9)],4);
    D.ReturnFrame();
    Exit;
  B375:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 = 9);
    if v3=0 then begin D.Step(480); goto B480 end else begin D.Step(381); goto B381 end;
  B381:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(480); goto B480 end else begin D.Step(386); goto B386 end;
  B386:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := Ord(v2 >= 128);
    if v3=0 then begin D.Step(412); goto B412 end else begin D.Step(393); goto B393 end;
  B393:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(2)];
    v3 := LongInt(Int64(4) - (v2));
    v4 := v3 and (3);
    v5 := LongInt(Int64(v1) + (v4));
    D.Words[D.Global(2)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v6)+11)] := 3;
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v7)+12)] := v8;
    v9 := D.Global(2);
    Inc(D.Words[D.Check(v9)],4);
    D.ReturnFrame();
    Exit;
  B412:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := Ord(v2 > 16);
    if v3=0 then begin D.Step(445); goto B445 end else begin D.Step(419); goto B419 end;
  B419:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(2)];
    v3 := LongInt(Int64(4) - (v2));
    v4 := v3 and (3);
    v5 := LongInt(Int64(v1) + (v4));
    D.Words[D.Global(2)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v6)+11)] := 2;
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v7)+12)] := v8;
    v9 := D.Global(2);
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.Words[D.Check(Int64(v10)+10)];
    v12 := D.Check(Int64(v11)+31);
    v13 := SarLongInt(v12,5 and 31);
    v14 := LongInt(Int64(4) * (v13));
    Inc(D.Words[D.Check(v9)],v14);
    D.ReturnFrame();
    Exit;
  B445:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := Ord(v2 > 8);
    if v3=0 then begin D.Step(470); goto B470 end else begin D.Step(451); goto B451 end;
  B451:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(2)];
    v3 := LongInt(Int64(2) - (v2));
    v4 := v3 and (1);
    v5 := LongInt(Int64(v1) + (v4));
    D.Words[D.Global(2)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v6)+11)] := 2;
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v7)+12)] := v8;
    v9 := D.Global(2);
    Inc(D.Words[D.Check(v9)],2);
    D.ReturnFrame();
    Exit;
  B470:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+11)] := 2;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v2)+12)] := v3;
    v4 := D.Global(2);
    Inc(D.Words[D.Check(v4)],1);
    begin D.Step(480); goto B480 end;
  B480:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B481, B485, B486, B490;
  var v1, v2: LongInt;
  begin
    case PC of
      481: goto B481;
      485: goto B485;
      486: goto B486;
      490: goto B490;
    else D.Trap('invalid continuation') end;
  B481:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=0 then begin D.Step(486); goto B486 end else begin D.Step(485); goto B485 end;
  B485:
    D.ReturnFrame();
    Exit;
  B486:
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B490:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B491, B498, B505, B511, B516, B517, B522, B528, B534, B541, B555, B559, B560, B565, B572, B586, B590, B591, B603, B609, B623, B627, B628, B633, B639, B643, B644, B648;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      491: goto B491;
      498: goto B498;
      505: goto B505;
      511: goto B511;
      516: goto B516;
      517: goto B517;
      522: goto B522;
      528: goto B528;
      534: goto B534;
      541: goto B541;
      555: goto B555;
      559: goto B559;
      560: goto B560;
      565: goto B565;
      572: goto B572;
      586: goto B586;
      590: goto B590;
      591: goto B591;
      603: goto B603;
      609: goto B609;
      623: goto B623;
      627: goto B627;
      628: goto B628;
      633: goto B633;
      639: goto B639;
      643: goto B643;
      644: goto B644;
      648: goto B648;
    else D.Trap('invalid continuation') end;
  B491:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := Ord(v3 = 10);
    if v4=0 then begin D.Step(522); goto B522 end else begin D.Step(498); goto B498 end;
  B498:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+15)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(6) shr (v2 and 31)));
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(522); goto B522 end else begin D.Step(505); goto B505 end;
  B505:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+15)];
    v3 := Ord(v2 = 3);
    if v3=0 then begin D.ResultWord(0); begin D.Step(516); goto B516 end end else begin D.Step(511); goto B511 end;
  B511:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+16)];
    v3 := D.Words[D.Global(2)];
    v4 := Ord(v2 = v3);
    D.ResultWord(v4);
    begin D.Step(516); goto B516 end;
  B516:
    PC := 517;
    D.Enter(12,D.Frame^);
    Exit;
  B517:
    v1 := D.Global(2);
    Inc(D.Words[D.Check(v1)],4);
    D.ReturnFrame();
    Exit;
  B522:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 = 9);
    if v3=0 then begin D.Step(648); goto B648 end else begin D.Step(528); goto B528 end;
  B528:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(12) shr (v2 and 31)));
    if v3=0 then begin D.Step(648); goto B648 end else begin D.Step(534); goto B534 end;
  B534:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := Ord(v2 >= 128);
    if v3=0 then begin D.Step(565); goto B565 end else begin D.Step(541); goto B541 end;
  B541:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(2)];
    v3 := LongInt(Int64(4) - (v2));
    v4 := v3 and (3);
    v5 := LongInt(Int64(v1) + (v4));
    D.Words[D.Global(2)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+11)];
    v8 := Ord(v7 = 3);
    if v8=0 then begin D.ResultWord(0); begin D.Step(559); goto B559 end end else begin D.Step(555); goto B555 end;
  B555:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+12)];
    v3 := D.Words[D.Global(2)];
    v4 := Ord(v2 = v3);
    D.ResultWord(v4);
    begin D.Step(559); goto B559 end;
  B559:
    PC := 560;
    D.Enter(12,D.Frame^);
    Exit;
  B560:
    v1 := D.Global(2);
    Inc(D.Words[D.Check(v1)],4);
    D.ReturnFrame();
    Exit;
  B565:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := Ord(v2 > 16);
    if v3=0 then begin D.Step(603); goto B603 end else begin D.Step(572); goto B572 end;
  B572:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(2)];
    v3 := LongInt(Int64(4) - (v2));
    v4 := v3 and (3);
    v5 := LongInt(Int64(v1) + (v4));
    D.Words[D.Global(2)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+11)];
    v8 := Ord(v7 = 2);
    if v8=0 then begin D.ResultWord(0); begin D.Step(590); goto B590 end end else begin D.Step(586); goto B586 end;
  B586:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+12)];
    v3 := D.Words[D.Global(2)];
    v4 := Ord(v2 = v3);
    D.ResultWord(v4);
    begin D.Step(590); goto B590 end;
  B590:
    PC := 591;
    D.Enter(12,D.Frame^);
    Exit;
  B591:
    v1 := D.Global(2);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+10)];
    v4 := D.Check(Int64(v3)+31);
    v5 := SarLongInt(v4,5 and 31);
    v6 := LongInt(Int64(4) * (v5));
    Inc(D.Words[D.Check(v1)],v6);
    D.ReturnFrame();
    Exit;
  B603:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := Ord(v2 > 8);
    if v3=0 then begin D.Step(633); goto B633 end else begin D.Step(609); goto B609 end;
  B609:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(2)];
    v3 := LongInt(Int64(2) - (v2));
    v4 := v3 and (1);
    v5 := LongInt(Int64(v1) + (v4));
    D.Words[D.Global(2)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+11)];
    v8 := Ord(v7 = 2);
    if v8=0 then begin D.ResultWord(0); begin D.Step(627); goto B627 end end else begin D.Step(623); goto B623 end;
  B623:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+12)];
    v3 := D.Words[D.Global(2)];
    v4 := Ord(v2 = v3);
    D.ResultWord(v4);
    begin D.Step(627); goto B627 end;
  B627:
    PC := 628;
    D.Enter(12,D.Frame^);
    Exit;
  B628:
    v1 := D.Global(2);
    Inc(D.Words[D.Check(v1)],2);
    D.ReturnFrame();
    Exit;
  B633:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.ResultWord(0); begin D.Step(643); goto B643 end end else begin D.Step(639); goto B639 end;
  B639:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+12)];
    v3 := D.Words[D.Global(2)];
    v4 := Ord(v2 = v3);
    D.ResultWord(v4);
    begin D.Step(643); goto B643 end;
  B643:
    PC := 644;
    D.Enter(12,D.Frame^);
    Exit;
  B644:
    v1 := D.Global(2);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(648); goto B648 end;
  B648:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B649, B656, B661, B669, B675, B680, B687, B706, B713, B739, B745, B764, B774;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      649: goto B649;
      656: goto B656;
      661: goto B661;
      669: goto B669;
      675: goto B675;
      680: goto B680;
      687: goto B687;
      706: goto B706;
      713: goto B713;
      739: goto B739;
      745: goto B745;
      764: goto B764;
      774: goto B774;
    else D.Trap('invalid continuation') end;
  B649:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := Ord(v3 = 10);
    if v4=0 then begin D.Step(669); goto B669 end else begin D.Step(656); goto B656 end;
  B656:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+15)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(669); goto B669 end else begin D.Step(661); goto B661 end;
  B661:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+15)] := 4;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+16)] := 0;
    D.ReturnFrame();
    Exit;
  B669:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 = 9);
    if v3=0 then begin D.Step(774); goto B774 end else begin D.Step(675); goto B675 end;
  B675:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(774); goto B774 end else begin D.Step(680); goto B680 end;
  B680:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := Ord(v2 >= 128);
    if v3=0 then begin D.Step(706); goto B706 end else begin D.Step(687); goto B687 end;
  B687:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(2)];
    v3 := LongInt(Int64(4) - (v2));
    v4 := v3 and (3);
    v5 := LongInt(Int64(v1) + (v4));
    D.Words[D.Global(2)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v6)+11)] := 3;
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v7)+12)] := v8;
    v9 := D.Global(2);
    Inc(D.Words[D.Check(v9)],4);
    D.ReturnFrame();
    Exit;
  B706:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := Ord(v2 > 16);
    if v3=0 then begin D.Step(739); goto B739 end else begin D.Step(713); goto B713 end;
  B713:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(2)];
    v3 := LongInt(Int64(4) - (v2));
    v4 := v3 and (3);
    v5 := LongInt(Int64(v1) + (v4));
    D.Words[D.Global(2)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v6)+11)] := 2;
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v7)+12)] := v8;
    v9 := D.Global(2);
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.Words[D.Check(Int64(v10)+10)];
    v12 := D.Check(Int64(v11)+31);
    v13 := SarLongInt(v12,5 and 31);
    v14 := LongInt(Int64(4) * (v13));
    Inc(D.Words[D.Check(v9)],v14);
    D.ReturnFrame();
    Exit;
  B739:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := Ord(v2 > 8);
    if v3=0 then begin D.Step(764); goto B764 end else begin D.Step(745); goto B745 end;
  B745:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(2)];
    v3 := LongInt(Int64(2) - (v2));
    v4 := v3 and (1);
    v5 := LongInt(Int64(v1) + (v4));
    D.Words[D.Global(2)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v6)+11)] := 2;
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v7)+12)] := v8;
    v9 := D.Global(2);
    Inc(D.Words[D.Check(v9)],2);
    D.ReturnFrame();
    Exit;
  B764:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+11)] := 2;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v2)+12)] := v3;
    v4 := D.Global(2);
    Inc(D.Words[D.Check(v4)],1);
    begin D.Step(774); goto B774 end;
  B774:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B775, B782, B788, B801, B805, B818, B822, B826, B832, B837, B844, B857, B863, B874, B877, B890, B896, B898, B900, B906, B917, B920, B927, B950, B956, B972, B980, B989;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      775: goto B775;
      782: goto B782;
      788: goto B788;
      801: goto B801;
      805: goto B805;
      818: goto B818;
      822: goto B822;
      826: goto B826;
      832: goto B832;
      837: goto B837;
      844: goto B844;
      857: goto B857;
      863: goto B863;
      874: goto B874;
      877: goto B877;
      890: goto B890;
      896: goto B896;
      898: goto B898;
      900: goto B900;
      906: goto B906;
      917: goto B917;
      920: goto B920;
      927: goto B927;
      950: goto B950;
      956: goto B956;
      972: goto B972;
      980: goto B980;
      989: goto B989;
    else D.Trap('invalid continuation') end;
  B775:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := Ord(v3 = 11);
    if v4=0 then begin D.Step(826); goto B826 end else begin D.Step(782); goto B782 end;
  B782:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1 >= 16);
    if v2=0 then begin D.Step(805); goto B805 end else begin D.Step(788); goto B788 end;
  B788:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Pool()+2;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(24);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 801;
    D.Invoke(D.Target(2),3);
    Exit;
  B801:
    v1 := LongInt(RorDWord(Cardinal(1),1 and 31));
    D.Words[D.Global(3)] := v1;
    begin D.Step(805); goto B805 end;
  B805:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v1)+13)] := v2;
    v3 := D.Global(3);
    Inc(D.Words[D.Check(v3)],1);
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+11)];
    v6 := Ord(v5 > 32);
    if v6=0 then begin D.Step(822); goto B822 end else begin D.Step(818); goto B818 end;
  B818:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+12)] := 2;
    D.ReturnFrame();
    Exit;
  B822:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+12)] := 1;
    D.ReturnFrame();
    Exit;
  B826:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 = 9);
    if v3=0 then begin D.Step(989); goto B989 end else begin D.Step(832); goto B832 end;
  B832:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(989); goto B989 end else begin D.Step(837); goto B837 end;
  B837:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := Ord(v2 > 32);
    if v3=0 then begin D.Step(890); goto B890 end else begin D.Step(844); goto B844 end;
  B844:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(2)];
    v3 := LongInt(Int64(4) - (v2));
    v4 := v3 and (3);
    v5 := LongInt(Int64(v1) + (v4));
    D.Words[D.Global(2)] := v5;
    v6 := Ord(v5 > 0);
    if v6=0 then begin D.Step(874); goto B874 end else begin D.Step(857); goto B857 end;
  B857:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1 < 23);
    if v2=0 then begin D.Step(874); goto B874 end else begin D.Step(863); goto B863 end;
  B863:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+11)] := 5;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v2)+13)] := v3;
    v4 := D.Global(3);
    Inc(D.Words[D.Check(v4)],1);
    begin D.Step(877); goto B877 end;
  B874:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+11)] := 6;
    begin D.Step(877); goto B877 end;
  B877:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v1)+12)] := v2;
    v3 := D.Global(2);
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+10)];
    v6 := LongInt(Int64(v5) + (7));
    v7 := SarLongInt(v6,3 and 31);
    Inc(D.Words[D.Check(v3)],v7);
    D.ReturnFrame();
    Exit;
  B890:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1 >= 23);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(898); goto B898 end end else begin D.Step(896); goto B896 end;
  B896:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    D.ResultWord(v2);
    begin D.Step(898); goto B898 end;
  B898:
    v1 := D.Argument();
    if v1=0 then begin D.Step(980); goto B980 end else begin D.Step(900); goto B900 end;
  B900:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1 < 23);
    if v2=0 then begin D.Step(917); goto B917 end else begin D.Step(906); goto B906 end;
  B906:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+11)] := 5;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v2)+13)] := v3;
    v4 := D.Global(3);
    Inc(D.Words[D.Check(v4)],1);
    begin D.Step(920); goto B920 end;
  B917:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+11)] := 6;
    begin D.Step(920); goto B920 end;
  B920:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := Ord(v2 > 16);
    if v3=0 then begin D.Step(950); goto B950 end else begin D.Step(927); goto B927 end;
  B927:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(2)];
    v3 := LongInt(Int64(4) - (v2));
    v4 := v3 and (3);
    v5 := LongInt(Int64(v1) + (v4));
    D.Words[D.Global(2)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v6)+12)] := v7;
    v8 := D.Global(2);
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Check(Int64(v9)+10)];
    v11 := D.Check(Int64(v10)+31);
    v12 := SarLongInt(v11,5 and 31);
    v13 := LongInt(Int64(4) * (v12));
    Inc(D.Words[D.Check(v8)],v13);
    D.ReturnFrame();
    Exit;
  B950:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := Ord(v2 > 8);
    if v3=0 then begin D.Step(972); goto B972 end else begin D.Step(956); goto B956 end;
  B956:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(2)];
    v3 := LongInt(Int64(2) - (v2));
    v4 := v3 and (1);
    v5 := LongInt(Int64(v1) + (v4));
    D.Words[D.Global(2)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v6)+12)] := v7;
    v8 := D.Global(2);
    Inc(D.Words[D.Check(v8)],2);
    D.ReturnFrame();
    Exit;
  B972:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v1)+12)] := v2;
    v3 := D.Global(2);
    Inc(D.Words[D.Check(v3)],1);
    D.ReturnFrame();
    Exit;
  B980:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+11)] := 4;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v2)+13)] := v3;
    v4 := D.Global(3);
    Inc(D.Words[D.Check(v4)],1);
    begin D.Step(989); goto B989 end;
  B989:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B990, B1002;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      990: goto B990;
      1002: goto B1002;
    else D.Trap('invalid continuation') end;
  B990:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(4)] := v2;
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 8;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Token(0,14);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1002;
    D.Enter(8,D.Frame^);
    Exit;
  B1002:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v1)+12)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v3)+13)] := v4;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B1009, B1016, B1043, B1046, B1052, B1077, B1080, B1086, B1108, B1110;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      1009: goto B1009;
      1016: goto B1016;
      1043: goto B1043;
      1046: goto B1046;
      1052: goto B1052;
      1077: goto B1077;
      1080: goto B1080;
      1086: goto B1086;
      1108: goto B1108;
      1110: goto B1110;
    else D.Trap('invalid continuation') end;
  B1009:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := Ord(v3 = 10);
    if v4=0 then begin D.Step(1046); goto B1046 end else begin D.Step(1016); goto B1016 end;
  B1016:
    v1 := D.Pool()+9;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+15)];
    D.Store(v4);
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+16)];
    D.Store(v6);
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+17)];
    D.Store(v8);
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    v11 := LongInt(Int64(v10) + (4));
    D.Store(v11);
    D.ResultWord(v1);
    D.ResultWord(40);
    D.ResultWord(v2);
    D.ResultWord(3);
    PC := 1043;
    D.Invoke(D.Target(4),5);
    Exit;
  B1043:
    D.Release(4);
    D.ReturnFrame();
    Exit;
  B1046:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 = 9);
    if v3=0 then begin D.Step(1080); goto B1080 end else begin D.Step(1052); goto B1052 end;
  B1052:
    v1 := D.Pool()+20;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+11)];
    D.Store(v4);
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+12)];
    D.Store(v6);
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+13)];
    D.Store(v8);
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    v11 := LongInt(Int64(v10) + (4));
    D.Store(v11);
    D.ResultWord(v1);
    D.ResultWord(40);
    D.ResultWord(v2);
    D.ResultWord(3);
    PC := 1077;
    D.Invoke(D.Target(4),5);
    Exit;
  B1077:
    D.Release(4);
    D.ReturnFrame();
    Exit;
  B1080:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 = 11);
    if v3=0 then begin D.Step(1110); goto B1110 end else begin D.Step(1086); goto B1086 end;
  B1086:
    v1 := D.Pool()+31;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+12)];
    D.Store(v4);
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+13)];
    D.Store(v6);
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := LongInt(Int64(v8) + (4));
    D.Store(v9);
    D.ResultWord(v1);
    D.ResultWord(41);
    D.ResultWord(v2);
    D.ResultWord(2);
    PC := 1108;
    D.Invoke(D.Target(4),5);
    Exit;
  B1108:
    D.Release(3);
    begin D.Step(1110); goto B1110 end;
  B1110:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B1111, B1117;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1111: goto B1111;
      1117: goto B1117;
    else D.Trap('invalid continuation') end;
  B1111:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Token(0,16);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1117;
    D.Enter(8,D.Frame^);
    Exit;
  B1117:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B1118, B1130, B1133, B1139, B1144, B1145, B1150, B1163, B1172, B1187, B1198;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1118: goto B1118;
      1130: goto B1130;
      1133: goto B1133;
      1139: goto B1139;
      1144: goto B1144;
      1145: goto B1145;
      1150: goto B1150;
      1163: goto B1163;
      1172: goto B1172;
      1187: goto B1187;
      1198: goto B1198;
    else D.Trap('invalid continuation') end;
  B1118:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := Ord(v4 <> 13);
    if v5=0 then begin D.Step(1133); goto B1133 end else begin D.Step(1130); goto B1130 end;
  B1130:
    D.Trap('TRAP 72');
    Exit;
  B1133:
    D.Words[D.Global(2)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1145); goto B1145 end else begin D.Step(1139); goto B1139 end;
  B1139:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Token(0,10);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1144;
    D.Enter(2,D.Frame^);
    Exit;
  B1144:
    D.ReturnFrame();
    Exit;
  B1145:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Token(0,11);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1150;
    D.Enter(2,D.Frame^);
    Exit;
  B1150:
    v1 := D.Pool()+42;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(2)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(22);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1163;
    D.Invoke(D.Target(4),5);
    Exit;
  B1163:
    D.Release(1);
    v1 := D.Words[D.Global(2)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Token(0,13);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1172;
    D.Enter(4,D.Frame^);
    Exit;
  B1172:
    v1 := D.Pool()+48;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(2)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := LongInt(Int64(v3) - (v4));
    D.Store(v5);
    D.ResultWord(v1);
    D.ResultWord(22);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1187;
    D.Invoke(D.Target(4),5);
    Exit;
  B1187:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v1)+17)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Token(0,15);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1198;
    D.Enter(6,D.Frame^);
    Exit;
  B1198:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B1199;
  begin
    case PC of
      1199: goto B1199;
    else D.Trap('invalid continuation') end;
  B1199:
    D.Words[D.Global(4)] := 2147483520;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    72..129: Routine3;
    130..148: Routine2;
    149..192: Routine5;
    193..209: Routine4;
    210..264: Routine7;
    265..281: Routine6;
    282..325: Routine9;
    326..342: Routine8;
    343..480: Routine10;
    481..490: Routine12;
    491..648: Routine11;
    649..774: Routine13;
    775..989: Routine14;
    990..1002: Routine15;
    1009..1110: Routine16;
    1111..1117: Routine17;
    1118..1198: Routine1;
    1199..1199: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

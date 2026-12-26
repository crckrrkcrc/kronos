unit ExAot408_cdsHeap;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from ped-exciv/cdsHeap.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init408(var Image: TCodeModule);
procedure Run408(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init408(var Image: TCodeModule);
  const DataBytes: array[0..211] of Byte = (
    99,100,115,72,101,97,112,0,240,197,210,197,208,207,204,206,197,206,193,32,196,201,206,193,205,201,222,197,211,203,193,209,
    32,208,193,205,209,212,216,44,32,207,222,197,206,216,32,214,193,204,216,46,46,46,0,0,251,10,0,0,25,8,0,0,
    125,8,0,0,97,10,0,0,192,8,0,0,36,9,0,0,129,10,0,0,151,10,0,0,167,10,0,0,155,10,0,0,
    140,0,0,0,153,0,0,0,166,0,0,0,24,1,0,0,85,1,0,0,115,1,0,0,242,1,0,0,200,1,0,0,
    85,2,0,0,55,2,0,0,223,6,0,0,94,2,0,0,97,2,0,0,73,3,0,0,51,4,0,0,77,5,0,0,
    173,5,0,0,188,5,0,0,24,6,0,0,252,5,0,0,154,6,0,0,145,6,0,0,36,7,0,0,119,7,0,0,
    103,9,0,0,10,0,0,0,6,0,0,0,9,0,0,0,33,0,0,0);

  begin with Image do begin
    Name := 'cdsHeap'; Path := Name+'.pas';
    Pool := 14; Procs := 35; Code := Procs;
    Multi := 2; Extra := 39;
    Globals := 18; SetLength(Imports,4);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 0;
    Imports[1].Target := 403;
    Imports[2].Target := 55;
    Imports[3].Target := 37;
  end end;

procedure Run408(var PC: Integer; const D: TDirectContext);
  procedure Routine10;
  label B140, B149, B151;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      140: goto B140;
      149: goto B149;
      151: goto B151;
    else D.Trap('invalid continuation') end;
  B140:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v3 < v4);
    if v5=0 then begin D.Step(151); goto B151 end else begin D.Step(149); goto B149 end;
  B149:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B151:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B153, B162, B164;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      153: goto B153;
      162: goto B162;
      164: goto B164;
    else D.Trap('invalid continuation') end;
  B153:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v3 < v4);
    if v5=0 then begin D.Step(164); goto B164 end else begin D.Step(162); goto B162 end;
  B162:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B164:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B166, B176, B182, B187, B191, B194, B195, B200, B206, B211, B212, B223, B229, B232, B233, B238, B240, B261, B266, B275, B279;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      166: goto B166;
      176: goto B176;
      182: goto B182;
      187: goto B187;
      191: goto B191;
      194: goto B194;
      195: goto B195;
      200: goto B200;
      206: goto B206;
      211: goto B211;
      212: goto B212;
      223: goto B223;
      229: goto B229;
      232: goto B232;
      233: goto B233;
      238: goto B238;
      240: goto B240;
      261: goto B261;
      266: goto B266;
      275: goto B275;
      279: goto B279;
    else D.Trap('invalid continuation') end;
  B166:
    D.SaveValues();
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],3);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (3));
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 176;
    D.Enter(11,D.Frame^);
    Exit;
  B176:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Global(8)];
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(195); goto B195 end else begin D.Step(182); goto B182 end;
  B182:
    v1 := D.Words[D.Global(8)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(191); goto B191 end else begin D.Step(187); goto B187 end;
  B187:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    D.ReturnFrame();
    Exit;
  B191:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Global(8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 194;
    D.Enter(10,D.Frame^);
    Exit;
  B194:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    begin D.Step(195); goto B195 end;
  B195:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 200;
    D.Invoke(D.Target(1),1);
    Exit;
  B200:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(240); goto B240 end else begin D.Step(206); goto B206 end;
  B206:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(212); goto B212 end else begin D.Step(211); goto B211 end;
  B211:
    D.ReturnFrame();
    Exit;
  B212:
    v1 := D.Check(D.Frame^+4);
    Dec(D.Words[D.Check(v1)],256);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (3));
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 223;
    D.Enter(11,D.Frame^);
    Exit;
  B223:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Global(8)];
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(233); goto B233 end else begin D.Step(229); goto B229 end;
  B229:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Global(8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 232;
    D.Enter(10,D.Frame^);
    Exit;
  B232:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    begin D.Step(233); goto B233 end;
  B233:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 238;
    D.Invoke(D.Target(1),1);
    Exit;
  B238:
    begin D.Step(200); goto B200 end;
  B240:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := LongInt(Int64(v3) - (3));
    D.Words[D.Check(Int64(v2)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    D.Words[D.Check(Int64(v6)+1)] := v8;
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    D.Words[D.Check(Int64(v10)+2)] := 2147483520;
    v11 := D.Words[D.Check(D.Frame^+7)];
    v12 := D.Words[D.Check(Int64(v11)+0)];
    v13 := Ord(v12 <> 2147483520);
    if v13=0 then begin D.Step(266); goto B266 end else begin D.Step(261); goto B261 end;
  B261:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(Int64(v2)+2)] := v4;
    begin D.Step(266); goto B266 end;
  B266:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Global(8)];
    v5 := Ord(v4 >= 0);
    if v5=0 then begin D.Step(279); goto B279 end else begin D.Step(275); goto B275 end;
  B275:
    v1 := D.Global(8);
    v2 := D.Words[D.Check(D.Frame^+8)];
    Dec(D.Words[D.Check(v1)],v2);
    begin D.Step(279); goto B279 end;
  B279:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B280, B299, B302, B307, B310, B316, B319, B324, B331, B340;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      280: goto B280;
      299: goto B299;
      302: goto B302;
      307: goto B307;
      310: goto B310;
      316: goto B316;
      319: goto B319;
      324: goto B324;
      331: goto B331;
      340: goto B340;
    else D.Trap('invalid continuation') end;
  B280:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    D.Words[D.Check(D.Frame^+7)] := v6;
    v7 := Ord(v6 <> 2147483520);
    if v7=0 then begin D.Step(302); goto B302 end else begin D.Step(299); goto B299 end;
  B299:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    begin D.Step(302); goto B302 end;
  B302:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(310); goto B310 end else begin D.Step(307); goto B307 end;
  B307:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    begin D.Step(310); goto B310 end;
  B310:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(319); goto B319 end else begin D.Step(316); goto B316 end;
  B316:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    begin D.Step(319); goto B319 end;
  B319:
    v1 := D.Words[D.Global(8)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(331); goto B331 end else begin D.Step(324); goto B324 end;
  B324:
    v1 := D.Global(8);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v3) + (3));
    Inc(D.Words[D.Check(v1)],v4);
    begin D.Step(331); goto B331 end;
  B331:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v3) + (3));
    D.ResultWord(v1);
    D.ResultWord(v4);
    PC := 340;
    D.Invoke(D.Target(1),2);
    Exit;
  B340:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B341, B350, B355, B361, B364, B369;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      341: goto B341;
      350: goto B350;
      355: goto B355;
      361: goto B361;
      364: goto B364;
      369: goto B369;
    else D.Trap('invalid continuation') end;
  B341:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(350); goto B350 end;
  B350:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(369); goto B369 end else begin D.Step(355); goto B355 end;
  B355:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v1 > v3);
    if v4=0 then begin D.Step(364); goto B364 end else begin D.Step(361); goto B361 end;
  B361:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(364); goto B364 end;
  B364:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(350); goto B350 end;
  B369:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B371, B388, B393, B410, B419, B425, B442, B444, B448, B450, B454;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      371: goto B371;
      388: goto B388;
      393: goto B393;
      410: goto B410;
      419: goto B419;
      425: goto B425;
      442: goto B442;
      444: goto B444;
      448: goto B448;
      450: goto B450;
      454: goto B454;
    else D.Trap('invalid continuation') end;
  B371:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    D.Words[D.Check(D.Frame^+10)] := 0;
    v2 := D.Words[D.Global(6)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    begin D.Step(388); goto B388 end;
  B388:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(454); goto B454 end else begin D.Step(393); goto B393 end;
  B393:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := LongInt(Int64(v3) + (3));
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(D.Frame^+5)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := Ord((Cardinal(31)<32) and Odd(Cardinal(v7) shr (31 and 31)));
    v9 := Ord(v8=0);
    if v9=0 then begin D.Step(450); goto B450 end else begin D.Step(410); goto B410 end;
  B410:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v4) + (4));
    v6 := Ord(v2 = v5);
    if v6=0 then begin D.Step(450); goto B450 end else begin D.Step(419); goto B419 end;
  B419:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v2 >= v3);
    if v4=0 then begin D.Step(450); goto B450 end else begin D.Step(425); goto B425 end;
  B425:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v5)+1)] := v6;
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v7)+2)] := v8;
    v9 := D.Words[D.Global(2)];
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := Ord(v9 = v10);
    if v11=0 then begin D.Step(444); goto B444 end else begin D.Step(442); goto B442 end;
  B442:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Global(2)] := v1;
    begin D.Step(444); goto B444 end;
  B444:
    v1 := D.Global(6);
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 448;
    D.Enter(13,D.Frame^);
    Exit;
  B448:
    D.Words[D.Check(D.Frame^+10)] := 1;
    begin D.Step(450); goto B450 end;
  B450:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    begin D.Step(388); goto B388 end;
  B454:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B456, B463, B469, B477, B487, B489, B496;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      456: goto B456;
      463: goto B463;
      469: goto B469;
      477: goto B477;
      487: goto B487;
      489: goto B489;
      496: goto B496;
    else D.Trap('invalid continuation') end;
  B456:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Global(7)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    begin D.Step(463); goto B463 end;
  B463:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(496); goto B496 end else begin D.Step(469); goto B469 end;
  B469:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (3));
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(489); goto B489 end else begin D.Step(477); goto B477 end;
  B477:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := LongInt(Int64(v5) + (2));
    v7 := Ord(v3 = v6);
    if v7=0 then begin D.Step(489); goto B489 end else begin D.Step(487); goto B487 end;
  B487:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B489:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    begin D.Step(463); goto B463 end;
  B496:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B498, B510, B523, B528, B534, B539, B541, B552, B556, B563;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      498: goto B498;
      510: goto B510;
      523: goto B523;
      528: goto B528;
      534: goto B534;
      539: goto B539;
      541: goto B541;
      552: goto B552;
      556: goto B556;
      563: goto B563;
    else D.Trap('invalid continuation') end;
  B498:
    D.Reserve(7);
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    D.Words[D.Check(D.Frame^+10)] := 0;
    v1 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    PC := 510;
    D.Enter(14,D.Frame^);
    Exit;
  B510:
    v1 := D.Argument();
    v2 := LongInt(Int64(v1) - (2));
    D.Words[D.Check(D.Frame^+9)] := v2;
    D.Words[D.Check(D.Frame^+4)] := 0;
    v3 := D.Words[D.Global(4)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Check(D.Frame^+4);
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(Int64(v4)+1)];
    D.Words[D.Check(D.Frame^+7)] := v5;
    begin D.Step(523); goto B523 end;
  B523:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(563); goto B563 end else begin D.Step(528); goto B528 end;
  B528:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 >= v3);
    if v4=0 then begin D.Step(556); goto B556 end else begin D.Step(534); goto B534 end;
  B534:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 539;
    D.Enter(17,D.Frame^);
    Exit;
  B539:
    v1 := D.Argument();
    if v1=0 then begin D.Step(556); goto B556 end else begin D.Step(541); goto B541 end;
  B541:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    D.Words[D.Check(D.Frame^+7)] := v5;
    v6 := D.Global(7);
    v7 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 552;
    D.Enter(13,D.Frame^);
    Exit;
  B552:
    D.Words[D.Check(D.Frame^+10)] := 1;
    begin D.Step(523); goto B523 end;
  B556:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(D.Frame^+7)] := v3;
    begin D.Step(523); goto B523 end;
  B563:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B567, B572, B578, B591, B596;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      567: goto B567;
      572: goto B572;
      578: goto B578;
      591: goto B591;
      596: goto B596;
    else D.Trap('invalid continuation') end;
  B567:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    begin D.Step(572); goto B572 end;
  B572:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(596); goto B596 end else begin D.Step(578); goto B578 end;
  B578:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := LongInt(Int64(v6) + (3));
    D.ResultWord(v4);
    D.ResultWord(v7);
    PC := 591;
    D.Invoke(D.Target(1),2);
    Exit;
  B591:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    begin D.Step(572); goto B572 end;
  B596:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B597, B601, B605;
  var v1: LongInt;
  begin
    case PC of
      597: goto B597;
      601: goto B601;
      605: goto B605;
    else D.Trap('invalid continuation') end;
  B597:
    v1 := D.Global(6);
    D.ResultWord(v1);
    PC := 601;
    D.Enter(19,D.Frame^);
    Exit;
  B601:
    v1 := D.Global(7);
    D.ResultWord(v1);
    PC := 605;
    D.Enter(19,D.Frame^);
    Exit;
  B605:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B606, B608;
  begin
    case PC of
      606: goto B606;
      608: goto B608;
    else D.Trap('invalid continuation') end;
  B606:
    PC := 608;
    D.Enter(18,D.Frame^);
    Exit;
  B608:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine22;
  label B609, B625, B632, B640, B649, B654, B656, B658, B667, B672, B676, B742, B750, B790;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34: LongInt;
  begin
    case PC of
      609: goto B609;
      625: goto B625;
      632: goto B632;
      640: goto B640;
      649: goto B649;
      654: goto B654;
      656: goto B656;
      658: goto B658;
      667: goto B667;
      672: goto B672;
      676: goto B676;
      742: goto B742;
      750: goto B750;
      790: goto B790;
    else D.Trap('invalid continuation') end;
  B609:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    v3 := D.Words[D.Global(2)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    begin D.Step(625); goto B625 end;
  B625:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v2 >= v3);
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(742); goto B742 end else begin D.Step(632); goto B632 end;
  B632:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Global(2)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(625); goto B625 end else begin D.Step(640); goto B640 end;
  B640:
    v1 := D.Global(6);
    v2 := D.Check(D.Frame^+10);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) + (4));
    v5 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 649;
    D.Enter(12,D.Frame^);
    Exit;
  B649:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(676); goto B676 end else begin D.Step(654); goto B654 end;
  B654:
    PC := 656;
    D.Enter(20,D.Frame^);
    Exit;
  B656:
    v1 := D.Argument();
    if v1=0 then begin D.Step(667); goto B667 end else begin D.Step(658); goto B658 end;
  B658:
    v1 := D.Global(6);
    v2 := D.Check(D.Frame^+10);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) + (4));
    v5 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 667;
    D.Enter(12,D.Frame^);
    Exit;
  B667:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(676); goto B676 end else begin D.Step(672); goto B672 end;
  B672:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    D.ReturnFrame();
    Exit;
  B676:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(v1) + (3));
    v3 := LongInt(Int64(v2) + (1));
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := LongInt(Int64(v5) - (4));
    D.Words[D.Check(Int64(v3)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := LongInt(RorDWord(Cardinal(1),1 and 31));
    v10 := v8 and not (v9);
    v11 := LongInt(Int64(v7) + (v10));
    v12 := D.Words[D.Check(Int64(v7)+0)];
    D.Words[D.Check(Int64(v11)+1)] := v12;
    v13 := D.Words[D.Check(D.Frame^+6)];
    v14 := LongInt(Int64(v13) - (1));
    D.Words[D.Check(D.Frame^+9)] := v14;
    v15 := LongInt(RorDWord(Cardinal(1),1 and 31));
    v16 := 0 or (v15);
    D.Words[D.Check(Int64(v14)+0)] := v16;
    v17 := D.Words[D.Check(D.Frame^+9)];
    v18 := D.Words[D.Check(D.Frame^+6)];
    v19 := D.Words[D.Check(Int64(v18)+0)];
    v20 := LongInt(Int64(v17) + (v19));
    v21 := LongInt(Int64(v20) + (3));
    D.Words[D.Check(D.Frame^+9)] := v21;
    v22 := LongInt(RorDWord(Cardinal(1),1 and 31));
    v23 := 0 or (v22);
    D.Words[D.Check(Int64(v21)+0)] := v23;
    v24 := D.Words[D.Global(3)];
    v25 := D.Words[D.Check(Int64(v24)+1)];
    D.Words[D.Check(D.Frame^+8)] := v25;
    v26 := D.Words[D.Check(D.Frame^+6)];
    v27 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v26)+2)] := v27;
    v28 := D.Words[D.Check(D.Frame^+6)];
    v29 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v28)+1)] := v29;
    v30 := D.Words[D.Global(3)];
    v31 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v30)+1)] := v31;
    v32 := D.Words[D.Check(D.Frame^+8)];
    v33 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v32)+2)] := v33;
    v34 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Global(2)] := v34;
    begin D.Step(742); goto B742 end;
  B742:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v2) - (v3));
    v5 := Ord(v4 < 4);
    if v5=0 then begin D.Step(790); goto B790 end else begin D.Step(750); goto B750 end;
  B750:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.Words[D.Check(D.Frame^+8)] := v4;
    D.Words[D.Global(2)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v5)+1)] := v6;
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v7)+2)] := v8;
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    v11 := LongInt(RorDWord(Cardinal(1),1 and 31));
    v12 := v10 or (v11);
    D.Words[D.Check(Int64(v9)+0)] := v12;
    v13 := D.Words[D.Check(D.Frame^+6)];
    v14 := D.Words[D.Check(Int64(v13)+0)];
    v15 := LongInt(RorDWord(Cardinal(1),1 and 31));
    v16 := v14 and not (v15);
    v17 := LongInt(Int64(v13) + (v16));
    v18 := D.Words[D.Check(Int64(v13)+0)];
    D.Words[D.Check(Int64(v17)+1)] := v18;
    v19 := D.Words[D.Check(D.Frame^+5)];
    v20 := D.Words[D.Check(D.Frame^+6)];
    v21 := LongInt(Int64(v20) + (1));
    D.Words[D.Check(Int64(v19)+0)] := v21;
    D.ReturnFrame();
    Exit;
  B790:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v3) - (v4));
    D.Words[D.Check(D.Frame^+9)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := LongInt(Int64(v7) + (1));
    D.Words[D.Check(Int64(v6)+0)] := v8;
    v9 := D.Words[D.Check(D.Frame^+9)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := LongInt(RorDWord(Cardinal(1),1 and 31));
    v12 := v10 or (v11);
    D.Words[D.Check(Int64(v9)+0)] := v12;
    v13 := D.Words[D.Check(D.Frame^+9)];
    v14 := D.Words[D.Check(Int64(v13)+0)];
    v15 := LongInt(RorDWord(Cardinal(1),1 and 31));
    v16 := v14 and not (v15);
    v17 := LongInt(Int64(v13) + (v16));
    v18 := D.Words[D.Check(Int64(v13)+0)];
    D.Words[D.Check(Int64(v17)+1)] := v18;
    v19 := D.Words[D.Check(D.Frame^+6)];
    v20 := D.Words[D.Check(D.Frame^+4)];
    v21 := LongInt(Int64(v20) + (2));
    Dec(D.Words[D.Check(v19)],v21);
    v22 := D.Words[D.Check(D.Frame^+6)];
    v23 := D.Words[D.Check(Int64(v22)+0)];
    v24 := LongInt(RorDWord(Cardinal(1),1 and 31));
    v25 := v23 and not (v24);
    v26 := LongInt(Int64(v22) + (v25));
    v27 := D.Words[D.Check(Int64(v22)+0)];
    D.Words[D.Check(Int64(v26)+1)] := v27;
    v28 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Global(2)] := v28;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine23;
  label B841, B869, B872, B888, B891, B910, B925, B962, B984, B992, B1032, B1061, B1069, B1073, B1074;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23: LongInt;
  begin
    case PC of
      841: goto B841;
      869: goto B869;
      872: goto B872;
      888: goto B888;
      891: goto B891;
      910: goto B910;
      925: goto B925;
      962: goto B962;
      984: goto B984;
      992: goto B992;
      1032: goto B1032;
      1061: goto B1061;
      1069: goto B1069;
      1073: goto B1073;
      1074: goto B1074;
    else D.Trap('invalid continuation') end;
  B841:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    D.Words[D.Check(D.Frame^+11)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v3) - (1));
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := Ord((Cardinal(31)<32) and Odd(Cardinal(v6) shr (31 and 31)));
    v8 := Ord(v7=0);
    if v8=0 then begin D.Step(872); goto B872 end else begin D.Step(869); goto B869 end;
  B869:
    D.Trap('TRAP 79');
    Exit;
  B872:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(RorDWord(Cardinal(1),1 and 31));
    v4 := v2 and not (v3);
    D.Words[D.Check(Int64(v1)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := LongInt(Int64(v6) - (v7));
    v9 := Ord(v8 >= 4);
    if v9=0 then begin D.Step(891); goto B891 end else begin D.Step(888); goto B888 end;
  B888:
    D.Trap('TRAP 79');
    Exit;
  B891:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v3) + (v4));
    v6 := LongInt(Int64(v5) + (2));
    D.Words[D.Check(D.Frame^+8)] := v6;
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := Ord((Cardinal(31)<32) and Odd(Cardinal(v8) shr (31 and 31)));
    v10 := Ord(v9=0);
    if v10=0 then begin D.Step(984); goto B984 end else begin D.Step(910); goto B910 end;
  B910:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := LongInt(Int64(v3) - (1));
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := Ord((Cardinal(31)<32) and Odd(Cardinal(v6) shr (31 and 31)));
    v8 := Ord(v7=0);
    if v8=0 then begin D.Step(962); goto B962 end else begin D.Step(925); goto B925 end;
  B925:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    D.Words[D.Check(D.Frame^+11)] := v4;
    v5 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v4)+1)] := v5;
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v6)+2)] := v7;
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    v11 := D.Words[D.Check(D.Frame^+8)];
    v12 := D.Words[D.Check(Int64(v11)+0)];
    v13 := LongInt(Int64(v10) + (v12));
    v14 := LongInt(Int64(v13) + (4));
    Inc(D.Words[D.Check(v8)],v14);
    v15 := D.Words[D.Check(D.Frame^+7)];
    v16 := D.Words[D.Check(Int64(v15)+0)];
    v17 := LongInt(RorDWord(Cardinal(1),1 and 31));
    v18 := v16 and not (v17);
    v19 := LongInt(Int64(v15) + (v18));
    v20 := D.Words[D.Check(Int64(v15)+0)];
    D.Words[D.Check(Int64(v19)+1)] := v20;
    v21 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Global(2)] := v21;
    begin D.Step(1061); goto B1061 end;
  B962:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v3) + (2));
    Inc(D.Words[D.Check(v1)],v4);
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := LongInt(RorDWord(Cardinal(1),1 and 31));
    v8 := v6 and not (v7);
    v9 := LongInt(Int64(v5) + (v8));
    v10 := D.Words[D.Check(Int64(v5)+0)];
    D.Words[D.Check(Int64(v9)+1)] := v10;
    v11 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Global(2)] := v11;
    begin D.Step(1061); goto B1061 end;
  B984:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord((Cardinal(31)<32) and Odd(Cardinal(v2) shr (31 and 31)));
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(1032); goto B1032 end else begin D.Step(992); goto B992 end;
  B992:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    D.Words[D.Check(D.Frame^+11)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v5)+1)] := v6;
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v7)+2)] := v8;
    v9 := D.Words[D.Check(D.Frame^+11)];
    v10 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v9)+1)] := v10;
    v11 := D.Words[D.Check(D.Frame^+10)];
    v12 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v11)+2)] := v12;
    v13 := D.Words[D.Check(D.Frame^+6)];
    v14 := D.Words[D.Check(D.Frame^+8)];
    v15 := D.Words[D.Check(Int64(v14)+0)];
    v16 := LongInt(Int64(v15) + (2));
    Inc(D.Words[D.Check(v13)],v16);
    v17 := D.Words[D.Check(D.Frame^+6)];
    v18 := D.Words[D.Check(Int64(v17)+0)];
    v19 := LongInt(RorDWord(Cardinal(1),1 and 31));
    v20 := v18 and not (v19);
    v21 := LongInt(Int64(v17) + (v20));
    v22 := D.Words[D.Check(Int64(v17)+0)];
    D.Words[D.Check(Int64(v21)+1)] := v22;
    v23 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Global(2)] := v23;
    begin D.Step(1061); goto B1061 end;
  B1032:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(RorDWord(Cardinal(1),1 and 31));
    v4 := v2 and not (v3);
    v5 := LongInt(Int64(v1) + (v4));
    v6 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(Int64(v5)+1)] := v6;
    v7 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Global(2)] := v7;
    v8 := D.Words[D.Global(3)];
    v9 := D.Words[D.Check(Int64(v8)+1)];
    D.Words[D.Check(D.Frame^+9)] := v9;
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v10)+2)] := v11;
    v12 := D.Words[D.Check(D.Frame^+6)];
    v13 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v12)+1)] := v13;
    v14 := D.Words[D.Global(3)];
    v15 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v14)+1)] := v15;
    v16 := D.Words[D.Check(D.Frame^+9)];
    v17 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v16)+2)] := v17;
    begin D.Step(1061); goto B1061 end;
  B1061:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(5)];
    v4 := LongInt(Int64(v3) - (4));
    v5 := Ord(v2 >= v4);
    if v5=0 then begin D.Step(1074); goto B1074 end else begin D.Step(1069); goto B1069 end;
  B1069:
    v1 := D.Words[D.Global(5)];
    v2 := LongInt(Int64(v1) - (4));
    D.ResultWord(v2);
    PC := 1073;
    D.Enter(15,D.Frame^);
    Exit;
  B1073:
    v1 := D.Argument();
    begin D.Step(1074); goto B1074 end;
  B1074:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine24;
  label B1075, B1104, B1109, B1114, B1128, B1138, B1161, B1172, B1174, B1199, B1257, B1259, B1263, B1269, B1271, B1280, B1282, B1289, B1294, B1355;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35: LongInt;
  begin
    case PC of
      1075: goto B1075;
      1104: goto B1104;
      1109: goto B1109;
      1114: goto B1114;
      1128: goto B1128;
      1138: goto B1138;
      1161: goto B1161;
      1172: goto B1172;
      1174: goto B1174;
      1199: goto B1199;
      1257: goto B1257;
      1259: goto B1259;
      1263: goto B1263;
      1269: goto B1269;
      1271: goto B1271;
      1280: goto B1280;
      1282: goto B1282;
      1289: goto B1289;
      1294: goto B1294;
      1355: goto B1355;
    else D.Trap('invalid continuation') end;
  B1075:
    D.SaveValues();
    D.Reserve(6);
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    D.Words[D.Check(D.Frame^+11)] := 2147483520;
    D.Words[D.Check(D.Frame^+12)] := 2147483520;
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(RorDWord(Cardinal(1),1 and 31));
    v5 := v3 and not (v4);
    D.Words[D.Check(D.Frame^+13)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := Ord(v6 < v7);
    if v8=0 then begin D.Step(1282); goto B1282 end else begin D.Step(1104); goto B1104 end;
  B1104:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(1114); goto B1114 end else begin D.Step(1109); goto B1109 end;
  B1109:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1114:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := LongInt(Int64(v3) + (2));
    D.Words[D.Check(D.Frame^+12)] := v4;
    v5 := D.Words[D.Check(D.Frame^+12)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := Ord((Cardinal(31)<32) and Odd(Cardinal(v6) shr (31 and 31)));
    v8 := Ord(v7=0);
    if v8=0 then begin D.Step(1259); goto B1259 end else begin D.Step(1128); goto B1128 end;
  B1128:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := Ord(v5 >= v6);
    if v7=0 then begin D.Step(1259); goto B1259 end else begin D.Step(1138); goto B1138 end;
  B1138:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    D.Words[D.Check(D.Frame^+10)] := v4;
    v5 := D.Words[D.Check(D.Frame^+12)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    D.Words[D.Check(D.Frame^+11)] := v6;
    v7 := D.Words[D.Check(D.Frame^+12)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    D.Words[D.Check(D.Frame^+14)] := v8;
    v9 := D.Words[D.Check(D.Frame^+13)];
    v10 := LongInt(Int64(v9) + (2));
    v11 := D.Words[D.Check(D.Frame^+14)];
    v12 := LongInt(Int64(v10) + (v11));
    v13 := D.Words[D.Check(D.Frame^+5)];
    v14 := LongInt(Int64(v12) - (v13));
    v15 := Ord(v14 < 4);
    if v15=0 then begin D.Step(1199); goto B1199 end else begin D.Step(1161); goto B1161 end;
  B1161:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v3)+2)] := v4;
    v5 := D.Words[D.Global(2)];
    v6 := D.Words[D.Check(D.Frame^+12)];
    v7 := Ord(v5 = v6);
    if v7=0 then begin D.Step(1174); goto B1174 end else begin D.Step(1172); goto B1172 end;
  B1172:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Global(2)] := v1;
    begin D.Step(1174); goto B1174 end;
  B1174:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := LongInt(Int64(v2) + (2));
    v4 := D.Words[D.Check(D.Frame^+14)];
    v5 := LongInt(Int64(v3) + (v4));
    v6 := LongInt(RorDWord(Cardinal(1),1 and 31));
    v7 := v5 or (v6);
    D.Words[D.Check(Int64(v1)+0)] := v7;
    v8 := D.Words[D.Check(D.Frame^+8)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    v10 := LongInt(RorDWord(Cardinal(1),1 and 31));
    v11 := v9 and not (v10);
    v12 := LongInt(Int64(v8) + (v11));
    v13 := D.Words[D.Check(Int64(v8)+0)];
    D.Words[D.Check(Int64(v12)+1)] := v13;
    begin D.Step(1257); goto B1257 end;
  B1199:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := LongInt(Int64(v3) + (2));
    D.Words[D.Check(D.Frame^+9)] := v4;
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := LongInt(RorDWord(Cardinal(1),1 and 31));
    v8 := v6 or (v7);
    D.Words[D.Check(Int64(v5)+0)] := v8;
    v9 := D.Words[D.Check(D.Frame^+8)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    v11 := LongInt(RorDWord(Cardinal(1),1 and 31));
    v12 := v10 and not (v11);
    v13 := LongInt(Int64(v9) + (v12));
    v14 := D.Words[D.Check(Int64(v9)+0)];
    D.Words[D.Check(Int64(v13)+1)] := v14;
    v15 := D.Words[D.Check(D.Frame^+9)];
    v16 := D.Words[D.Check(D.Frame^+13)];
    v17 := D.Words[D.Check(D.Frame^+14)];
    v18 := LongInt(Int64(v16) + (v17));
    v19 := D.Words[D.Check(D.Frame^+5)];
    v20 := LongInt(Int64(v18) - (v19));
    D.Words[D.Check(Int64(v15)+0)] := v20;
    v21 := D.Words[D.Check(D.Frame^+9)];
    v22 := D.Words[D.Check(Int64(v21)+0)];
    v23 := LongInt(RorDWord(Cardinal(1),1 and 31));
    v24 := v22 and not (v23);
    v25 := LongInt(Int64(v21) + (v24));
    v26 := D.Words[D.Check(Int64(v21)+0)];
    D.Words[D.Check(Int64(v25)+1)] := v26;
    v27 := D.Words[D.Check(D.Frame^+10)];
    v28 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v27)+1)] := v28;
    v29 := D.Words[D.Check(D.Frame^+9)];
    v30 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v29)+2)] := v30;
    v31 := D.Words[D.Check(D.Frame^+11)];
    v32 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v31)+2)] := v32;
    v33 := D.Words[D.Check(D.Frame^+9)];
    v34 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v33)+1)] := v34;
    v35 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Global(2)] := v35;
    begin D.Step(1257); goto B1257 end;
  B1257:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1259:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1263;
    D.Enter(22,D.Frame^);
    Exit;
  B1263:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(1271); goto B1271 end else begin D.Step(1269); goto B1269 end;
  B1269:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1271:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ForwardWords(v2,v3,v4);
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 1280;
    D.Enter(23,D.Frame^);
    Exit;
  B1280:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1282:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := Ord(v3 < 4);
    if v4=0 then begin D.Step(1294); goto B1294 end else begin D.Step(1289); goto B1289 end;
  B1289:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1294:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v3) + (v4));
    v6 := LongInt(Int64(v5) + (2));
    D.Words[D.Check(D.Frame^+9)] := v6;
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := LongInt(RorDWord(Cardinal(1),1 and 31));
    v10 := v8 or (v9);
    D.Words[D.Check(Int64(v7)+0)] := v10;
    v11 := D.Words[D.Check(D.Frame^+8)];
    v12 := D.Words[D.Check(Int64(v11)+0)];
    v13 := LongInt(RorDWord(Cardinal(1),1 and 31));
    v14 := v12 and not (v13);
    v15 := LongInt(Int64(v11) + (v14));
    v16 := D.Words[D.Check(Int64(v11)+0)];
    D.Words[D.Check(Int64(v15)+1)] := v16;
    v17 := D.Words[D.Check(D.Frame^+9)];
    v18 := D.Words[D.Check(D.Frame^+13)];
    v19 := D.Words[D.Check(D.Frame^+5)];
    v20 := LongInt(Int64(v18) - (v19));
    v21 := LongInt(Int64(v20) - (2));
    v22 := LongInt(RorDWord(Cardinal(1),1 and 31));
    v23 := v21 or (v22);
    D.Words[D.Check(Int64(v17)+0)] := v23;
    v24 := D.Words[D.Check(D.Frame^+9)];
    v25 := D.Words[D.Check(Int64(v24)+0)];
    v26 := LongInt(RorDWord(Cardinal(1),1 and 31));
    v27 := v25 and not (v26);
    v28 := LongInt(Int64(v24) + (v27));
    v29 := D.Words[D.Check(Int64(v24)+0)];
    D.Words[D.Check(Int64(v28)+1)] := v29;
    v30 := D.Words[D.Check(D.Frame^+9)];
    v31 := LongInt(Int64(v30) + (1));
    v32 := D.Words[D.Check(D.Frame^+13)];
    v33 := D.Words[D.Check(D.Frame^+5)];
    v34 := LongInt(Int64(v32) - (v33));
    v35 := LongInt(Int64(v34) - (2));
    D.ResultWord(v31);
    D.ResultWord(v35);
    PC := 1355;
    D.Enter(23,D.Frame^);
    Exit;
  B1355:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine25;
  label B1357, B1378, B1379, B1390, B1395, B1404, B1409, B1414, B1418, B1425, B1430, B1442, B1449;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      1357: goto B1357;
      1378: goto B1378;
      1379: goto B1379;
      1390: goto B1390;
      1395: goto B1395;
      1404: goto B1404;
      1409: goto B1409;
      1414: goto B1414;
      1418: goto B1418;
      1425: goto B1425;
      1430: goto B1430;
      1442: goto B1442;
      1449: goto B1449;
    else D.Trap('invalid continuation') end;
  B1357:
    D.Reserve(9);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    D.Words[D.Check(D.Frame^+11)] := 2147483520;
    D.Words[D.Check(D.Frame^+12)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(1379); goto B1379 end else begin D.Step(1378); goto B1378 end;
  B1378:
    D.ReturnFrame();
    Exit;
  B1379:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Check(D.Frame^+5);
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.Words[D.Check(D.Frame^+8)] := v5;
    begin D.Step(1390); goto B1390 end;
  B1390:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1449); goto B1449 end else begin D.Step(1395); goto B1395 end;
  B1395:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+11)] := v3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    D.Words[D.Check(D.Frame^+12)] := v5;
    begin D.Step(1404); goto B1404 end;
  B1404:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1425); goto B1425 end else begin D.Step(1409); goto B1409 end;
  B1409:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(1418); goto B1418 end else begin D.Step(1414); goto B1414 end;
  B1414:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    begin D.Step(1418); goto B1418 end;
  B1418:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(D.Frame^+12)] := v3;
    begin D.Step(1404); goto B1404 end;
  B1425:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(1442); goto B1442 end else begin D.Step(1430); goto B1430 end;
  B1430:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v4)+1)] := v5;
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v6)+1)] := v7;
    v8 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(D.Frame^+8)] := v8;
    begin D.Step(1442); goto B1442 end;
  B1442:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(D.Frame^+8)] := v3;
    begin D.Step(1390); goto B1390 end;
  B1449:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine26;
  label B1453, B1461, B1463;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1453: goto B1453;
      1461: goto B1461;
      1463: goto B1463;
    else D.Trap('invalid continuation') end;
  B1453:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord((Cardinal(31)<32) and Odd(Cardinal(v3) shr (31 and 31)));
    if v4=0 then begin D.Step(1463); goto B1463 end else begin D.Step(1461); goto B1461 end;
  B1461:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1463:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (2));
    D.ResultWord(v3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine27;
  label B1468, B1480, B1483, B1496, B1505, B1510, B1515, B1523;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      1468: goto B1468;
      1480: goto B1480;
      1483: goto B1483;
      1496: goto B1496;
      1505: goto B1505;
      1510: goto B1510;
      1515: goto B1515;
      1523: goto B1523;
    else D.Trap('invalid continuation') end;
  B1468:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := LongInt(Int64(v4) + (v5));
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := Ord(v6 = v7);
    if v8=0 then begin D.Step(1510); goto B1510 end else begin D.Step(1480); goto B1480 end;
  B1480:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1483;
    D.Enter(26,D.Frame^);
    Exit;
  B1483:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := LongInt(Int64(v3) + (v4));
    v6 := LongInt(Int64(v5) - (2));
    D.Words[D.Check(Int64(v2)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := Ord(v7 = 1);
    if v8=0 then begin D.Step(1505); goto B1505 end else begin D.Step(1496); goto B1496 end;
  B1496:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(RorDWord(Cardinal(1),1 and 31));
    v5 := v3 and not (v4);
    D.Words[D.Check(Int64(v1)+1)] := v5;
    D.ReturnFrame();
    Exit;
  B1505:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    D.ReturnFrame();
    Exit;
  B1510:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(1523); goto B1523 end else begin D.Step(1515); goto B1515 end;
  B1515:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(RorDWord(Cardinal(1),1 and 31));
    v4 := v2 or (v3);
    D.Words[D.Check(Int64(v1)+0)] := v4;
    D.ReturnFrame();
    Exit;
  B1523:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v2) - (2));
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+1)] := v5;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine29;
  label B1532, B1539, B1548;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      1532: goto B1532;
      1539: goto B1539;
      1548: goto B1548;
    else D.Trap('invalid continuation') end;
  B1532:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := Ord(v3 = 1);
    if v4=0 then begin D.Step(1548); goto B1548 end else begin D.Step(1539); goto B1539 end;
  B1539:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(RorDWord(Cardinal(1),1 and 31));
    v5 := v3 or (v4);
    D.Words[D.Check(Int64(v2)+0)] := v5;
    D.ReturnFrame();
    Exit;
  B1548:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := LongInt(Int64(v4) - (2));
    D.Words[D.Check(Int64(v2)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+5)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v7)+1)] := v8;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine28;
  label B1560, B1575, B1578, B1582, B1588, B1594, B1598, B1608, B1617, B1620, B1625, B1630, B1635, B1640, B1644, B1645, B1654, B1663, B1668, B1671, B1676, B1680;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1560: goto B1560;
      1575: goto B1575;
      1578: goto B1578;
      1582: goto B1582;
      1588: goto B1588;
      1594: goto B1594;
      1598: goto B1598;
      1608: goto B1608;
      1617: goto B1617;
      1620: goto B1620;
      1625: goto B1625;
      1630: goto B1630;
      1635: goto B1635;
      1640: goto B1640;
      1644: goto B1644;
      1645: goto B1645;
      1654: goto B1654;
      1663: goto B1663;
      1668: goto B1668;
      1671: goto B1671;
      1676: goto B1676;
      1680: goto B1680;
    else D.Trap('invalid continuation') end;
  B1560:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := Ord(v5 = 2147483520);
    if v6=0 then begin D.Step(1582); goto B1582 end else begin D.Step(1575); goto B1575 end;
  B1575:
    D.ResultWord(2147483520);
    PC := 1578;
    D.Enter(29,D.Frame^);
    Exit;
  B1578:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ReturnFrame();
    Exit;
  B1582:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v1 < v3);
    if v4=0 then begin D.Step(1598); goto B1598 end else begin D.Step(1588); goto B1588 end;
  B1588:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 1594;
    D.Enter(27,D.Frame^);
    Exit;
  B1594:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ReturnFrame();
    Exit;
  B1598:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord((Cardinal(31)<32) and Odd(Cardinal(v4) shr (31 and 31)));
    if v5=0 then begin D.Step(1617); goto B1617 end else begin D.Step(1608); goto B1608 end;
  B1608:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(RorDWord(Cardinal(1),1 and 31));
    v4 := v2 and not (v3);
    D.Words[D.Check(D.Frame^+8)] := v4;
    begin D.Step(1620); goto B1620 end;
  B1617:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    begin D.Step(1620); goto B1620 end;
  B1620:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1668); goto B1668 end else begin D.Step(1625); goto B1625 end;
  B1625:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(1645); goto B1645 end else begin D.Step(1630); goto B1630 end;
  B1630:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1635;
    D.Enter(27,D.Frame^);
    Exit;
  B1635:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    PC := 1640;
    D.Enter(26,D.Frame^);
    Exit;
  B1640:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    PC := 1644;
    D.Enter(27,D.Frame^);
    Exit;
  B1644:
    D.ReturnFrame();
    Exit;
  B1645:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord((Cardinal(31)<32) and Odd(Cardinal(v3) shr (31 and 31)));
    if v4=0 then begin D.Step(1663); goto B1663 end else begin D.Step(1654); goto B1654 end;
  B1654:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(RorDWord(Cardinal(1),1 and 31));
    v4 := v2 and not (v3);
    D.Words[D.Check(D.Frame^+8)] := v4;
    begin D.Step(1620); goto B1620 end;
  B1663:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    begin D.Step(1620); goto B1620 end;
  B1668:
    D.ResultWord(2147483520);
    PC := 1671;
    D.Enter(29,D.Frame^);
    Exit;
  B1671:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    PC := 1676;
    D.Enter(26,D.Frame^);
    Exit;
  B1676:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    PC := 1680;
    D.Enter(27,D.Frame^);
    Exit;
  B1680:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine31;
  label B1681;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1681: goto B1681;
    else D.Trap('invalid continuation') end;
  B1681:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Global(9)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    v5 := D.Words[D.Global(9)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v5)+1)] := v6;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine30;
  label B1690, B1705, B1706, B1717, B1722, B1731, B1741, B1748, B1755;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1690: goto B1690;
      1705: goto B1705;
      1706: goto B1706;
      1717: goto B1717;
      1722: goto B1722;
      1731: goto B1731;
      1741: goto B1741;
      1748: goto B1748;
      1755: goto B1755;
    else D.Trap('invalid continuation') end;
  B1690:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(1706); goto B1706 end else begin D.Step(1705); goto B1705 end;
  B1705:
    D.ReturnFrame();
    Exit;
  B1706:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Check(D.Frame^+5);
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.Words[D.Check(D.Frame^+8)] := v4;
    begin D.Step(1717); goto B1717 end;
  B1717:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1755); goto B1755 end else begin D.Step(1722); goto B1722 end;
  B1722:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord((Cardinal(31)<32) and Odd(Cardinal(v2) shr (31 and 31)));
    D.Words[D.Check(D.Frame^+10)] := v3;
    if v3=0 then begin D.Step(1748); goto B1748 end else begin D.Step(1731); goto B1731 end;
  B1731:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(RorDWord(Cardinal(1),1 and 31));
    v4 := v2 and not (v3);
    D.Words[D.Check(D.Frame^+9)] := v4;
    v5 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v5);
    PC := 1741;
    D.Enter(31,D.Frame^);
    Exit;
  B1741:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(D.Frame^+8)] := v3;
    begin D.Step(1717); goto B1717 end;
  B1748:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(D.Frame^+8)] := v3;
    begin D.Step(1717); goto B1717 end;
  B1755:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B1759, B1767, B1772, B1777, B1784, B1789, B1798, B1802, B1818, B1822, B1824, B1826, B1827;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1759: goto B1759;
      1767: goto B1767;
      1772: goto B1772;
      1777: goto B1777;
      1784: goto B1784;
      1789: goto B1789;
      1798: goto B1798;
      1802: goto B1802;
      1818: goto B1818;
      1822: goto B1822;
      1824: goto B1824;
      1826: goto B1826;
      1827: goto B1827;
    else D.Trap('invalid continuation') end;
  B1759:
    D.Reserve(5);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.ResultWord(0);
    PC := 1767;
    D.Enter(15,D.Frame^);
    Exit;
  B1767:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Global(4);
    D.ResultWord(v2);
    PC := 1772;
    D.Enter(25,D.Frame^);
    Exit;
  B1772:
    D.Words[D.Check(D.Frame^+6)] := 32;
    D.Words[D.Check(D.Frame^+8)] := 1;
    begin D.Step(1777); goto B1777 end;
  B1777:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>32) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    D.Words[D.Check(D.Frame^+4)] := v3;
    begin D.Step(1784); goto B1784 end;
  B1784:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1802); goto B1802 end else begin D.Step(1789); goto B1789 end;
  B1789:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Global(4);
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1798;
    D.Enter(28,D.Frame^);
    Exit;
  B1798:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    begin D.Step(1784); goto B1784 end;
  B1802:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>32) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v2))] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v3) - (1));
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := Ord(v4 < v5);
    if v6=0 then begin D.Step(1777); goto B1777 end else begin D.Step(1818); goto B1818 end;
  B1818:
    v1 := D.Global(4);
    D.ResultWord(v1);
    PC := 1822;
    D.Enter(30,D.Frame^);
    Exit;
  B1822:
    PC := 1824;
    D.Enter(16,D.Frame^);
    Exit;
  B1824:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(1827); goto B1827 end end else begin D.Step(1826); goto B1826 end;
  B1826:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    begin D.Step(1827); goto B1827 end;
  B1827:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine32;
  label B1828, B1846, B1856, B1898, B1907;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23: LongInt;
  begin
    case PC of
      1828: goto B1828;
      1846: goto B1846;
      1856: goto B1856;
      1898: goto B1898;
      1907: goto B1907;
    else D.Trap('invalid continuation') end;
  B1828:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+6)] := v4;
    D.Words[D.Check(D.Frame^+8)] := 32;
    v5 := Ord(v4 <= 32);
    if v5=0 then begin D.Step(1907); goto B1907 end else begin D.Step(1846); goto B1846 end;
  B1846:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>32) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := Ord(v3 <> 2147483520);
    if v4=0 then begin D.Step(1898); goto B1898 end else begin D.Step(1856); goto B1856 end;
  B1856:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(9)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v3<0) or (v3>32) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    D.Words[D.Check(Int64(v1)+0)] := v4;
    v5 := D.Words[D.Global(9)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    if (v6<0) or (v6>32) then D.Trap('range');
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    D.Words[D.Check(Int64(v5)+(v6))] := v9;
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := D.Words[D.Check(Int64(v10)+0)];
    v12 := D.Words[D.Check(D.Frame^+4)];
    v13 := LongInt(Int64(v11) + (v12));
    D.Words[D.Check(D.Frame^+7)] := v13;
    v14 := D.Words[D.Global(9)];
    v15 := D.Words[D.Check(D.Frame^+6)];
    v16 := D.Words[D.Check(D.Frame^+4)];
    v17 := LongInt(Int64(v15) - (v16));
    if (v17<0) or (v17>32) then D.Trap('range');
    v18 := D.Words[D.Check(Int64(v14)+(v17))];
    D.Words[D.Check(Int64(v13)+0)] := v18;
    v19 := D.Words[D.Global(9)];
    v20 := D.Words[D.Check(D.Frame^+6)];
    v21 := D.Words[D.Check(D.Frame^+4)];
    v22 := LongInt(Int64(v20) - (v21));
    if (v22<0) or (v22>32) then D.Trap('range');
    v23 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v19)+(v22))] := v23;
    D.ReturnFrame();
    Exit;
  B1898:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1846); goto B1846 end else begin D.Step(1907); goto B1907 end;
  B1907:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine33;
  label B1911, B1921, B1927, B1936, B1941, B1944, B1948, B1952, B1958, B1959, B1961, B1966, B1972, B1978, B1991, B1997, B2009, B2024, B2036, B2055, B2056;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      1911: goto B1911;
      1921: goto B1921;
      1927: goto B1927;
      1936: goto B1936;
      1941: goto B1941;
      1944: goto B1944;
      1948: goto B1948;
      1952: goto B1952;
      1958: goto B1958;
      1959: goto B1959;
      1961: goto B1961;
      1966: goto B1966;
      1972: goto B1972;
      1978: goto B1978;
      1991: goto B1991;
      1997: goto B1997;
      2009: goto B2009;
      2024: goto B2024;
      2036: goto B2036;
      2055: goto B2055;
      2056: goto B2056;
    else D.Trap('invalid continuation') end;
  B1911:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+9)] := 0;
    begin D.Step(1921); goto B1921 end;
  B1921:
    v1 := D.Words[D.Global(4)];
    v2 := Ord(v1 <> 2147483520);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1991); goto B1991 end else begin D.Step(1927); goto B1927 end;
  B1927:
    v1 := D.Global(7);
    v2 := D.Check(D.Frame^+7);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Global(5)];
    v5 := SarLongInt(v4,1 and 31);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 1936;
    D.Enter(12,D.Frame^);
    Exit;
  B1936:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(1966); goto B1966 end else begin D.Step(1941); goto B1941 end;
  B1941:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=0 then begin D.Step(1948); goto B1948 end else begin D.Step(1944); goto B1944 end;
  B1944:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    D.ReturnFrame();
    Exit;
  B1948:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1952;
    D.Enter(32,D.Frame^);
    Exit;
  B1952:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(1959); goto B1959 end else begin D.Step(1958); goto B1958 end;
  B1958:
    D.ReturnFrame();
    Exit;
  B1959:
    PC := 1961;
    D.Enter(20,D.Frame^);
    Exit;
  B1961:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := 1;
    begin D.Step(1921); goto B1921 end;
  B1966:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 < 2);
    if v3=0 then begin D.Step(1978); goto B1978 end else begin D.Step(1972); goto B1972 end;
  B1972:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v2) + (3));
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.ReturnFrame();
    Exit;
  B1978:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (3));
    D.Words[D.Global(4)] := v2;
    D.Words[D.Check(Int64(v2)+1)] := 2147483520;
    v3 := D.Words[D.Global(4)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := LongInt(Int64(v5) - (2));
    D.Words[D.Check(Int64(v3)+0)] := v6;
    begin D.Step(1991); goto B1991 end;
  B1991:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v2 >= v3);
    if v4=0 then begin D.Step(2009); goto B2009 end else begin D.Step(1997); goto B1997 end;
  B1997:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    Dec(D.Words[D.Check(v1)],v2);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Global(4)];
    v5 := LongInt(Int64(v4) + (2));
    v6 := D.Words[D.Global(4)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := LongInt(Int64(v5) + (v7));
    D.Words[D.Check(Int64(v3)+0)] := v8;
    D.ReturnFrame();
    Exit;
  B2009:
    v1 := D.Words[D.Global(4)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Global(4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(2) + (v3));
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := D.Words[D.Global(4)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    D.Words[D.Global(4)] := v6;
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := Ord(v7 >= v8);
    if v9=0 then begin D.Step(2056); goto B2056 end else begin D.Step(2024); goto B2024 end;
  B2024:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Check(D.Frame^+8);
    v4 := D.Words[D.Check(D.Frame^+4)];
    Dec(D.Words[D.Check(v3)],v4);
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := Ord(v5 > 0);
    if v6=0 then begin D.Step(2055); goto B2055 end else begin D.Step(2036); goto B2036 end;
  B2036:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) + (v2));
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Global(9)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    if (v5<0) or (v5>32) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v4)+(v5))];
    D.Words[D.Check(Int64(v3)+0)] := v6;
    v7 := D.Words[D.Global(9)];
    v8 := D.Words[D.Check(D.Frame^+8)];
    if (v8<0) or (v8>32) then D.Trap('range');
    v9 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v7)+(v8))] := v9;
    begin D.Step(2055); goto B2055 end;
  B2055:
    D.ReturnFrame();
    Exit;
  B2056:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(9)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    if (v3<0) or (v3>32) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    D.Words[D.Check(Int64(v1)+0)] := v4;
    v5 := D.Words[D.Global(9)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    if (v6<0) or (v6>32) then D.Trap('range');
    v7 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v5)+(v6))] := v7;
    begin D.Step(1921); goto B1921 end;
  end;
  procedure Routine1;
  label B2073, B2084, B2087, B2091, B2095, B2101, B2105, B2111, B2112, B2124, B2125, B2137, B2149, B2153, B2159, B2160, B2172;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      2073: goto B2073;
      2084: goto B2084;
      2087: goto B2087;
      2091: goto B2091;
      2095: goto B2095;
      2101: goto B2101;
      2105: goto B2105;
      2111: goto B2111;
      2112: goto B2112;
      2124: goto B2124;
      2125: goto B2125;
      2137: goto B2137;
      2149: goto B2149;
      2153: goto B2153;
      2159: goto B2159;
      2160: goto B2160;
      2172: goto B2172;
    else D.Trap('invalid continuation') end;
  B2073:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v3 < 0);
    if v4=0 then begin D.Step(2087); goto B2087 end else begin D.Step(2084); goto B2084 end;
  B2084:
    D.Trap('TRAP 79');
    Exit;
  B2087:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2095); goto B2095 end else begin D.Step(2091); goto B2091 end;
  B2091:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    D.ReturnFrame();
    Exit;
  B2095:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 > 32);
    if v2=0 then begin D.Step(2125); goto B2125 end else begin D.Step(2101); goto B2101 end;
  B2101:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2105;
    D.Enter(22,D.Frame^);
    Exit;
  B2105:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(2112); goto B2112 end else begin D.Step(2111); goto B2111 end;
  B2111:
    D.ReturnFrame();
    Exit;
  B2112:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := D.Pool()+2;
    D.ForwardWords(v1,v2,12);
    D.ResultWord(3);
    PC := 2124;
    D.Invoke(D.Target(3),4);
    Exit;
  B2124:
    D.ReturnFrame();
    Exit;
  B2125:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>32) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := Ord(v3 <> 2147483520);
    if v4=0 then begin D.Step(2149); goto B2149 end else begin D.Step(2137); goto B2137 end;
  B2137:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>32) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(Int64(v1)+(v2))] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.ReturnFrame();
    Exit;
  B2149:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2153;
    D.Enter(33,D.Frame^);
    Exit;
  B2153:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(2160); goto B2160 end else begin D.Step(2159); goto B2159 end;
  B2159:
    D.ReturnFrame();
    Exit;
  B2160:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := D.Pool()+2;
    D.ForwardWords(v1,v2,12);
    D.ResultWord(3);
    PC := 2172;
    D.Invoke(D.Target(3),4);
    Exit;
  B2172:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B2173, B2186, B2189, B2193, B2199, B2202, B2203, B2209, B2214, B2218;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      2173: goto B2173;
      2186: goto B2186;
      2189: goto B2189;
      2193: goto B2193;
      2199: goto B2199;
      2202: goto B2202;
      2203: goto B2203;
      2209: goto B2209;
      2214: goto B2214;
      2218: goto B2218;
    else D.Trap('invalid continuation') end;
  B2173:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v3 < 0);
    if v4=0 then begin D.Step(2189); goto B2189 end else begin D.Step(2186); goto B2186 end;
  B2186:
    D.Trap('TRAP 79');
    Exit;
  B2189:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2203); goto B2203 end else begin D.Step(2193); goto B2193 end;
  B2193:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(2202); goto B2202 end else begin D.Step(2199); goto B2199 end;
  B2199:
    D.Trap('TRAP 79');
    Exit;
  B2202:
    D.ReturnFrame();
    Exit;
  B2203:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 > 32);
    if v2=0 then begin D.Step(2218); goto B2218 end else begin D.Step(2209); goto B2209 end;
  B2209:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2214;
    D.Enter(23,D.Frame^);
    Exit;
  B2214:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    D.ReturnFrame();
    Exit;
  B2218:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+0)] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Global(9)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    if (v6<0) or (v6>32) then D.Trap('range');
    v7 := D.Words[D.Check(Int64(v5)+(v6))];
    D.Words[D.Check(Int64(v4)+0)] := v7;
    v8 := D.Words[D.Global(9)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    if (v9<0) or (v9>32) then D.Trap('range');
    v10 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v8)+(v9))] := v10;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B2240, B2251, B2254, B2258, B2262, B2268, B2272, B2278, B2279, B2291, B2292, B2304, B2316, B2320, B2326, B2327, B2339;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      2240: goto B2240;
      2251: goto B2251;
      2254: goto B2254;
      2258: goto B2258;
      2262: goto B2262;
      2268: goto B2268;
      2272: goto B2272;
      2278: goto B2278;
      2279: goto B2279;
      2291: goto B2291;
      2292: goto B2292;
      2304: goto B2304;
      2316: goto B2316;
      2320: goto B2320;
      2326: goto B2326;
      2327: goto B2327;
      2339: goto B2339;
    else D.Trap('invalid continuation') end;
  B2240:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v3 < 0);
    if v4=0 then begin D.Step(2254); goto B2254 end else begin D.Step(2251); goto B2251 end;
  B2251:
    D.Trap('TRAP 79');
    Exit;
  B2254:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2262); goto B2262 end else begin D.Step(2258); goto B2258 end;
  B2258:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    D.ReturnFrame();
    Exit;
  B2262:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 > 32);
    if v2=0 then begin D.Step(2292); goto B2292 end else begin D.Step(2268); goto B2268 end;
  B2268:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2272;
    D.Enter(22,D.Frame^);
    Exit;
  B2272:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(2279); goto B2279 end else begin D.Step(2278); goto B2278 end;
  B2278:
    D.ReturnFrame();
    Exit;
  B2279:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := D.Pool()+2;
    D.ForwardWords(v1,v2,12);
    D.ResultWord(3);
    PC := 2291;
    D.Invoke(D.Target(3),4);
    Exit;
  B2291:
    D.ReturnFrame();
    Exit;
  B2292:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>32) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := Ord(v3 <> 2147483520);
    if v4=0 then begin D.Step(2316); goto B2316 end else begin D.Step(2304); goto B2304 end;
  B2304:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>32) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(Int64(v1)+(v2))] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.ReturnFrame();
    Exit;
  B2316:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2320;
    D.Enter(33,D.Frame^);
    Exit;
  B2320:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(2327); goto B2327 end else begin D.Step(2326); goto B2326 end;
  B2326:
    D.ReturnFrame();
    Exit;
  B2327:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := D.Pool()+2;
    D.ForwardWords(v1,v2,12);
    D.ResultWord(3);
    PC := 2339;
    D.Invoke(D.Target(3),4);
    Exit;
  B2339:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B2340, B2353, B2356, B2360, B2366, B2369, B2370, B2376, B2381, B2385;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      2340: goto B2340;
      2353: goto B2353;
      2356: goto B2356;
      2360: goto B2360;
      2366: goto B2366;
      2369: goto B2369;
      2370: goto B2370;
      2376: goto B2376;
      2381: goto B2381;
      2385: goto B2385;
    else D.Trap('invalid continuation') end;
  B2340:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v3 < 0);
    if v4=0 then begin D.Step(2356); goto B2356 end else begin D.Step(2353); goto B2353 end;
  B2353:
    D.Trap('TRAP 79');
    Exit;
  B2356:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2370); goto B2370 end else begin D.Step(2360); goto B2360 end;
  B2360:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(2369); goto B2369 end else begin D.Step(2366); goto B2366 end;
  B2366:
    D.Trap('TRAP 79');
    Exit;
  B2369:
    D.ReturnFrame();
    Exit;
  B2370:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 > 32);
    if v2=0 then begin D.Step(2385); goto B2385 end else begin D.Step(2376); goto B2376 end;
  B2376:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2381;
    D.Enter(23,D.Frame^);
    Exit;
  B2381:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    D.ReturnFrame();
    Exit;
  B2385:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+0)] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Global(9)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    if (v6<0) or (v6>32) then D.Trap('range');
    v7 := D.Words[D.Check(Int64(v5)+(v6))];
    D.Words[D.Check(Int64(v4)+0)] := v7;
    v8 := D.Words[D.Global(9)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    if (v9<0) or (v9>32) then D.Trap('range');
    v10 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v8)+(v9))] := v10;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine34;
  label B2407, B2419, B2422, B2425, B2428, B2432, B2435, B2441, B2443, B2444, B2448, B2454, B2456, B2461, B2466, B2481, B2484, B2488, B2494, B2496, B2520, B2532, B2545, B2549, B2555, B2557, B2566, B2568, B2571, B2576, B2588, B2601, B2605, B2611, B2613, B2622, B2633, B2650, B2656;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      2407: goto B2407;
      2419: goto B2419;
      2422: goto B2422;
      2425: goto B2425;
      2428: goto B2428;
      2432: goto B2432;
      2435: goto B2435;
      2441: goto B2441;
      2443: goto B2443;
      2444: goto B2444;
      2448: goto B2448;
      2454: goto B2454;
      2456: goto B2456;
      2461: goto B2461;
      2466: goto B2466;
      2481: goto B2481;
      2484: goto B2484;
      2488: goto B2488;
      2494: goto B2494;
      2496: goto B2496;
      2520: goto B2520;
      2532: goto B2532;
      2545: goto B2545;
      2549: goto B2549;
      2555: goto B2555;
      2557: goto B2557;
      2566: goto B2566;
      2568: goto B2568;
      2571: goto B2571;
      2576: goto B2576;
      2588: goto B2588;
      2601: goto B2601;
      2605: goto B2605;
      2611: goto B2611;
      2613: goto B2613;
      2622: goto B2622;
      2633: goto B2633;
      2650: goto B2650;
      2656: goto B2656;
    else D.Trap('invalid continuation') end;
  B2407:
    D.SaveValues();
    D.Reserve(3);
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    D.Words[D.Check(D.Frame^+11)] := 2147483520;
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.ResultWord(0); begin D.Step(2422); goto B2422 end end else begin D.Step(2419); goto B2419 end;
  B2419:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 >= 0);
    D.ResultWord(v2);
    begin D.Step(2422); goto B2422 end;
  B2422:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2428); goto B2428 end else begin D.Step(2425); goto B2425 end;
  B2425:
    D.Trap('TRAP 79');
    Exit;
  B2428:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2444); goto B2444 end else begin D.Step(2432); goto B2432 end;
  B2432:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2435;
    D.Enter(4,D.Frame^);
    Exit;
  B2435:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(2443); goto B2443 end end else begin D.Step(2441); goto B2441 end;
  B2441:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1=0);
    D.ResultWord(v2);
    begin D.Step(2443); goto B2443 end;
  B2443:
    D.ReturnFrame();
    Exit;
  B2444:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2456); goto B2456 end else begin D.Step(2448); goto B2448 end;
  B2448:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2454;
    D.Enter(2,D.Frame^);
    Exit;
  B2454:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B2456:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(2466); goto B2466 end else begin D.Step(2461); goto B2461 end;
  B2461:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B2466:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <= 32);
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v3 <= 32);
    D.Words[D.Check(D.Frame^+9)] := v4;
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := Ord(v5 <> v6);
    if v7=0 then begin D.Step(2568); goto B2568 end else begin D.Step(2481); goto B2481 end;
  B2481:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=0 then begin D.Step(2520); goto B2520 end else begin D.Step(2484); goto B2484 end;
  B2484:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2488;
    D.Enter(22,D.Frame^);
    Exit;
  B2488:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(2496); goto B2496 end else begin D.Step(2494); goto B2494 end;
  B2494:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B2496:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ForwardWords(v2,v3,v4);
    v5 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+10)] := v5;
    v6 := D.Words[D.Global(9)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    if (v7<0) or (v7>32) then D.Trap('range');
    v8 := D.Words[D.Check(Int64(v6)+(v7))];
    D.Words[D.Check(Int64(v5)+0)] := v8;
    v9 := D.Words[D.Global(9)];
    v10 := D.Words[D.Check(D.Frame^+6)];
    if (v10<0) or (v10>32) then D.Trap('range');
    v11 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v9)+(v10))] := v11;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B2520:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>32) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    D.Words[D.Check(D.Frame^+10)] := v3;
    v4 := Ord(v3 <> 2147483520);
    if v4=0 then begin D.Step(2545); goto B2545 end else begin D.Step(2532); goto B2532 end;
  B2532:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>32) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(Int64(v1)+(v2))] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    begin D.Step(2557); goto B2557 end;
  B2545:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2549;
    D.Enter(33,D.Frame^);
    Exit;
  B2549:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(2557); goto B2557 end else begin D.Step(2555); goto B2555 end;
  B2555:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B2557:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ForwardWords(v2,v3,v4);
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 2566;
    D.Enter(23,D.Frame^);
    Exit;
  B2566:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B2568:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=0 then begin D.Step(2650); goto B2650 end else begin D.Step(2571); goto B2571 end;
  B2571:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(2622); goto B2622 end else begin D.Step(2576); goto B2576 end;
  B2576:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>32) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    D.Words[D.Check(D.Frame^+10)] := v3;
    v4 := Ord(v3 <> 2147483520);
    if v4=0 then begin D.Step(2601); goto B2601 end else begin D.Step(2588); goto B2588 end;
  B2588:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>32) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(Int64(v1)+(v2))] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    begin D.Step(2613); goto B2613 end;
  B2601:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2605;
    D.Enter(33,D.Frame^);
    Exit;
  B2605:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(2613); goto B2613 end else begin D.Step(2611); goto B2611 end;
  B2611:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B2613:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ForwardWords(v2,v3,v4);
    v5 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+10)] := v5;
    begin D.Step(2633); goto B2633 end;
  B2622:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v3) + (v4));
    D.Words[D.Check(D.Frame^+10)] := v5;
    v6 := D.Check(D.Frame^+6);
    v7 := D.Words[D.Check(D.Frame^+5)];
    Dec(D.Words[D.Check(v6)],v7);
    begin D.Step(2633); goto B2633 end;
  B2633:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Global(9)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v3<0) or (v3>32) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    D.Words[D.Check(Int64(v1)+0)] := v4;
    v5 := D.Words[D.Global(9)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    if (v6<0) or (v6>32) then D.Trap('range');
    v7 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v5)+(v6))] := v7;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B2650:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2656;
    D.Enter(24,D.Frame^);
    Exit;
  B2656:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B2657, B2670, B2672, B2676, B2688;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      2657: goto B2657;
      2670: goto B2670;
      2672: goto B2672;
      2676: goto B2676;
      2688: goto B2688;
    else D.Trap('invalid continuation') end;
  B2657:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Check(D.Frame^+7);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 2670;
    D.Enter(34,D.Frame^);
    Exit;
  B2670:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2676); goto B2676 end else begin D.Step(2672); goto B2672 end;
  B2672:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ReturnFrame();
    Exit;
  B2676:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := D.Pool()+2;
    D.ForwardWords(v1,v2,12);
    D.ResultWord(3);
    PC := 2688;
    D.Invoke(D.Target(3),4);
    Exit;
  B2688:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B2689, B2702, B2704, B2709;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      2689: goto B2689;
      2702: goto B2702;
      2704: goto B2704;
      2709: goto B2709;
    else D.Trap('invalid continuation') end;
  B2689:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Check(D.Frame^+7);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 2702;
    D.Enter(34,D.Frame^);
    Exit;
  B2702:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2709); goto B2709 end else begin D.Step(2704); goto B2704 end;
  B2704:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B2709:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B2711;
  var v1, v2: LongInt;
  begin
    case PC of
      2711: goto B2711;
    else D.Trap('invalid continuation') end;
  B2711:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(8)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B2715, B2721, B2724;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      2715: goto B2715;
      2721: goto B2721;
      2724: goto B2724;
    else D.Trap('invalid continuation') end;
  B2715:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 < 2);
    if v3=0 then begin D.Step(2724); goto B2724 end else begin D.Step(2721); goto B2721 end;
  B2721:
    D.Trap('TRAP 79');
    Exit;
  B2724:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(5)] := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B2727, B2742, B2755, B2760, B2767, B2772, B2781, B2790, B2792, B2797, B2809;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      2727: goto B2727;
      2742: goto B2742;
      2755: goto B2755;
      2760: goto B2760;
      2767: goto B2767;
      2772: goto B2772;
      2781: goto B2781;
      2790: goto B2790;
      2792: goto B2792;
      2797: goto B2797;
      2809: goto B2809;
    else D.Trap('invalid continuation') end;
  B2727:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    D.Words[D.Check(D.Frame^+5)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Global(2)];
    D.Words[D.Check(D.Frame^+8)] := v3;
    begin D.Step(2742); goto B2742 end;
  B2742:
    v1 := D.Check(D.Frame^+5);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    Inc(D.Words[D.Check(v1)],v3);
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    D.Words[D.Check(D.Frame^+8)] := v5;
    v6 := D.Words[D.Global(2)];
    v7 := Ord(v5 = v6);
    if v7=0 then begin D.Step(2742); goto B2742 end else begin D.Step(2755); goto B2755 end;
  B2755:
    D.Words[D.Check(D.Frame^+6)] := 1;
    D.Words[D.Check(D.Frame^+11)] := 32;
    begin D.Step(2760); goto B2760 end;
  B2760:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>32) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    D.Words[D.Check(D.Frame^+10)] := v3;
    begin D.Step(2767); goto B2767 end;
  B2767:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(2781); goto B2781 end else begin D.Step(2772); goto B2772 end;
  B2772:
    v1 := D.Check(D.Frame^+5);
    v2 := D.Words[D.Check(D.Frame^+6)];
    Inc(D.Words[D.Check(v1)],v2);
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(D.Frame^+10)] := v4;
    begin D.Step(2767); goto B2767 end;
  B2781:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2760); goto B2760 end else begin D.Step(2790); goto B2790 end;
  B2790:
    v1 := D.Words[D.Global(4)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    begin D.Step(2792); goto B2792 end;
  B2792:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(2809); goto B2809 end else begin D.Step(2797); goto B2797 end;
  B2797:
    v1 := D.Check(D.Frame^+5);
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v3) + (2));
    Inc(D.Words[D.Check(v1)],v4);
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    D.Words[D.Check(D.Frame^+9)] := v6;
    begin D.Step(2792); goto B2792 end;
  B2809:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B2811, B2830, B2846, B2851, B2855;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      2811: goto B2811;
      2830: goto B2830;
      2846: goto B2846;
      2851: goto B2851;
      2855: goto B2855;
    else D.Trap('invalid continuation') end;
  B2811:
    D.Words[D.Global(2)] := 2147483520;
    D.Words[D.Global(3)] := 2147483520;
    D.Words[D.Global(4)] := 2147483520;
    D.Words[D.Global(6)] := 2147483520;
    D.Words[D.Global(7)] := 2147483520;
    D.Words[D.Global(6)] := 2147483520;
    D.Words[D.Global(7)] := 2147483520;
    D.Words[D.Global(11)] := 0;
    D.Words[D.Global(12)] := 32;
    begin D.Step(2830); goto B2830 end;
  B2830:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Global(11)];
    if (v2<0) or (v2>32) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v2))] := 2147483520;
    v3 := D.Words[D.Global(11)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Global(11)] := v4;
    v5 := D.Words[D.Global(12)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(2830); goto B2830 end else begin D.Step(2846); goto B2846 end;
  B2846:
    D.Words[D.Global(4)] := 2147483520;
    v1 := -(1);
    D.ResultWord(v1);
    PC := 2851;
    D.Enter(7,D.Frame^);
    Exit;
  B2851:
    D.ResultWord(2048);
    PC := 2855;
    D.Enter(9,D.Frame^);
    Exit;
  B2855:
    v1 := D.Words[D.Global(10)];
    v2 := LongInt(RorDWord(Cardinal(1),1 and 31));
    v3 := 0 or (v2);
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Global(10)];
    v5 := LongInt(RorDWord(Cardinal(1),1 and 31));
    v6 := 0 or (v5);
    D.Words[D.Check(Int64(v4)+5)] := v6;
    v7 := D.Words[D.Global(10)];
    D.Words[D.Check(Int64(v7)+1)] := 0;
    v8 := D.Words[D.Global(10)];
    D.Words[D.Check(Int64(v8)+4)] := 0;
    v9 := D.Words[D.Global(10)];
    v10 := LongInt(Int64(v9) + (1));
    D.Words[D.Global(3)] := v10;
    D.Words[D.Check(Int64(v10)+1)] := v10;
    v11 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v11)+2)] := v11;
    v12 := D.Words[D.Global(3)];
    D.Words[D.Global(2)] := v12;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    140..151: Routine10;
    153..164: Routine11;
    166..279: Routine12;
    280..340: Routine13;
    341..369: Routine14;
    371..454: Routine15;
    456..496: Routine17;
    498..563: Routine16;
    567..596: Routine19;
    597..605: Routine18;
    606..608: Routine21;
    609..790: Routine22;
    841..1074: Routine23;
    1075..1355: Routine24;
    1357..1449: Routine25;
    1453..1463: Routine26;
    1468..1523: Routine27;
    1532..1548: Routine29;
    1560..1680: Routine28;
    1681..1681: Routine31;
    1690..1755: Routine30;
    1759..1827: Routine20;
    1828..1907: Routine32;
    1911..2056: Routine33;
    2073..2172: Routine1;
    2173..2218: Routine2;
    2240..2339: Routine4;
    2340..2385: Routine5;
    2407..2656: Routine34;
    2657..2688: Routine3;
    2689..2709: Routine6;
    2711..2711: Routine7;
    2715..2724: Routine9;
    2727..2809: Routine8;
    2811..2855: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

unit ExAot106_bootQ6mscp;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from drv6/bootQ6mscp.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init106(var Image: TCodeModule);
procedure Run106(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init106(var Image: TCodeModule);
  const DataBytes: array[0..231] of Byte = (
    98,111,111,116,81,54,109,115,99,112,0,0,79,75,32,32,32,0,0,0,102,105,108,101,32,97,98,115,101,110,116,32,
    111,110,32,118,111,108,117,109,101,0,0,0,98,97,100,32,102,105,108,101,32,115,116,114,117,99,116,117,114,101,0,0,
    114,101,97,100,32,101,114,114,111,114,0,0,114,101,97,100,32,102,97,105,108,117,114,101,0,0,0,0,110,111,32,109,
    101,109,111,114,121,32,102,111,114,32,83,89,83,84,69,77,46,66,79,79,84,0,0,0,160,0,0,0,166,0,0,0,
    174,0,0,0,182,0,0,0,189,0,0,0,196,0,0,0,100,107,48,0,66,4,0,0,84,0,0,0,100,0,0,0,
    118,0,0,0,144,0,0,0,240,0,0,0,219,0,0,0,252,0,0,0,15,1,0,0,66,1,0,0,76,1,0,0,
    88,1,0,0,97,1,0,0,120,1,0,0,193,1,0,0,237,1,0,0,86,2,0,0,172,2,0,0,201,2,0,0,
    13,3,0,0,193,3,0,0);

  begin with Image do begin
    Name := 'bootQ6mscp'; Path := Name+'.pas';
    Pool := 37; Procs := 21; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 13; SetLength(Imports,1);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 55;
  end end;

procedure Run106(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B84;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      84: goto B84;
    else D.Trap('invalid continuation') end;
  B84:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+0)] := 0;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v4) + (1));
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := LongInt(Int64(v7) - (1));
    D.ForwardWords(v5,v6,v8);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B100, B101, B109;
  var v1, v2: LongInt;
  begin
    case PC of
      100: goto B100;
      101: goto B101;
      109: goto B109;
    else D.Trap('invalid continuation') end;
  B100:
    v1 := D.Argument();
    D.Store(v1);
    begin D.Step(101); goto B101 end;
  B101:
    v1 := D.Ports[Word(32698)];
    v2 := Ord((Cardinal(7)<32) and Odd(Cardinal(v1) shr (7 and 31)));
    if v2=0 then begin D.Step(101); goto B101 end else begin D.Step(109); goto B109 end;
  B109:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := v1 and (127);
    D.Ports[Word(32699)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B118, B124, B129, B134, B138, B143;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      118: goto B118;
      124: goto B124;
      129: goto B129;
      134: goto B134;
      138: goto B138;
      143: goto B143;
    else D.Trap('invalid continuation') end;
  B118:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(124); goto B124 end;
  B124:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(143); goto B143 end else begin D.Step(129); goto B129 end;
  B129:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    if v3=0 then begin D.Step(143); goto B143 end else begin D.Step(134); goto B134 end;
  B134:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    D.ResultWord(v3);
    PC := 138;
    D.Enter(2,D.Frame^);
    Exit;
  B138:
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(124); goto B124 end;
  B143:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B144, B157, B160, B165, B166, B172, B174, B180, B182, B187, B189, B194, B196, B202, B204, B208, B210, B212, B217, B218;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      144: goto B144;
      157: goto B157;
      160: goto B160;
      165: goto B165;
      166: goto B166;
      172: goto B172;
      174: goto B174;
      180: goto B180;
      182: goto B182;
      187: goto B187;
      189: goto B189;
      194: goto B194;
      196: goto B196;
      202: goto B202;
      204: goto B204;
      208: goto B208;
      210: goto B210;
      212: goto B212;
      217: goto B217;
      218: goto B218;
    else D.Trap('invalid continuation') end;
  B144:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+30;
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord((v3>=0) and (v3<=5));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(204); goto B204 end else begin D.Step(157); goto B157 end;
  B157:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B160:
    v1 := D.Pool()+3;
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 165;
    D.Enter(3,D.Frame^);
    Exit;
  B165:
    D.ReturnFrame();
    Exit;
  B166:
    v1 := D.Pool()+5;
    D.ResultWord(v1);
    D.ResultWord(21);
    PC := 172;
    D.Enter(3,D.Frame^);
    Exit;
  B172:
    begin D.Step(208); goto B208 end;
  B174:
    v1 := D.Pool()+11;
    D.ResultWord(v1);
    D.ResultWord(18);
    PC := 180;
    D.Enter(3,D.Frame^);
    Exit;
  B180:
    begin D.Step(208); goto B208 end;
  B182:
    v1 := D.Pool()+16;
    D.ResultWord(v1);
    D.ResultWord(10);
    PC := 187;
    D.Enter(3,D.Frame^);
    Exit;
  B187:
    begin D.Step(208); goto B208 end;
  B189:
    v1 := D.Pool()+19;
    D.ResultWord(v1);
    D.ResultWord(12);
    PC := 194;
    D.Enter(3,D.Frame^);
    Exit;
  B194:
    begin D.Step(208); goto B208 end;
  B196:
    v1 := D.Pool()+23;
    D.ResultWord(v1);
    D.ResultWord(25);
    PC := 202;
    D.Enter(3,D.Frame^);
    Exit;
  B202:
    begin D.Step(208); goto B208 end;
  B204:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B208:
    D.ResultWord(13);
    PC := 210;
    D.Enter(2,D.Frame^);
    Exit;
  B210:
    D.ResultWord(10);
    PC := 212;
    D.Enter(2,D.Frame^);
    Exit;
  B212:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <> 3);
    if v2=0 then begin D.Step(218); goto B218 end else begin D.Step(217); goto B217 end;
  B217:
    D.Finished^ := True;
    Exit;
  B218:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B219, B222, B235, B239;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      219: goto B219;
      222: goto B222;
      235: goto B235;
      239: goto B239;
    else D.Trap('invalid continuation') end;
  B219:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    begin D.Step(222); goto B222 end;
  B222:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := KronosDivide(v1,10,kdMod);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := KronosDivide(v3,10,kdDiv);
    D.Words[D.Check(D.Frame^+4)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := LongInt(Int64(48) + (v5));
    D.ResultWord(v6);
    PC := 235;
    D.Enter(2,D.Frame^);
    Exit;
  B235:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(222); goto B222 end else begin D.Step(239); goto B239 end;
  B239:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B240, B244, B247, B249, B251;
  var v1: LongInt;
  begin
    case PC of
      240: goto B240;
      244: goto B244;
      247: goto B247;
      249: goto B249;
      251: goto B251;
    else D.Trap('invalid continuation') end;
  B240:
    v1 := D.Argument();
    D.Store(v1);
    D.ResultWord(32);
    PC := 244;
    D.Enter(2,D.Frame^);
    Exit;
  B244:
    D.ResultWord(32);
    PC := 247;
    D.Enter(2,D.Frame^);
    Exit;
  B247:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 249;
    D.Enter(6,D.Frame^);
    Exit;
  B249:
    D.ResultWord(13);
    PC := 251;
    D.Enter(2,D.Frame^);
    Exit;
  B251:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B252, B255, B258, B261, B264, B267, B270;
  begin
    case PC of
      252: goto B252;
      255: goto B255;
      258: goto B258;
      261: goto B261;
      264: goto B264;
      267: goto B267;
      270: goto B270;
    else D.Trap('invalid continuation') end;
  B252:
    D.ResultWord(27);
    PC := 255;
    D.Enter(2,D.Frame^);
    Exit;
  B255:
    D.ResultWord(91);
    PC := 258;
    D.Enter(2,D.Frame^);
    Exit;
  B258:
    D.ResultWord(72);
    PC := 261;
    D.Enter(2,D.Frame^);
    Exit;
  B261:
    D.ResultWord(27);
    PC := 264;
    D.Enter(2,D.Frame^);
    Exit;
  B264:
    D.ResultWord(91);
    PC := 267;
    D.Enter(2,D.Frame^);
    Exit;
  B267:
    D.ResultWord(74);
    PC := 270;
    D.Enter(2,D.Frame^);
    Exit;
  B270:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B271, B277, B312;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      271: goto B271;
      277: goto B277;
      312: goto B312;
    else D.Trap('invalid continuation') end;
  B271:
    D.Reserve(3);
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+6)] := 3;
    begin D.Step(277); goto B277 end;
  B277:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (v1));
    v3 := LongInt(Int64(8519921) + (v2));
    D.Words[D.Check(D.Frame^+5)] := v3;
    D.Words[D.Check(Int64(v3)+0)] := 0;
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v4)+0)] := 0;
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v5)+0)] := 0;
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v6)+0)] := 0;
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v7)+0)] := 64;
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := LongInt(Int64(v8) + (1));
    D.Words[D.Check(D.Frame^+4)] := v9;
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := Ord(v9 > v10);
    if v11=0 then begin D.Step(277); goto B277 end else begin D.Step(312); goto B312 end;
  B312:
    D.Words[D.Check(D.Frame^+5)] := 1564675;
    D.Words[D.Check(Int64(1564675)+0)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B322, B323, B331;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      322: goto B322;
      323: goto B323;
      331: goto B331;
    else D.Trap('invalid continuation') end;
  B322:
    v1 := D.Argument();
    D.Store(v1);
    begin D.Step(323); goto B323 end;
  B323:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Ports[Word(31285)];
    v3 := v1 and (v2);
    if v3=0 then begin D.Step(323); goto B323 end else begin D.Step(331); goto B331 end;
  B331:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B332, B335;
  var v1, v2: LongInt;
  begin
    case PC of
      332: goto B332;
      335: goto B335;
    else D.Trap('invalid continuation') end;
  B332:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 335;
    D.Enter(9,D.Frame^);
    Exit;
  B335:
    v1 := D.Ports[Word(31285)];
    v2 := 32768 and (v1);
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B344;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      344: goto B344;
    else D.Trap('invalid continuation') end;
  B344:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Global(3)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v2) + (v3));
    D.Words[D.Global(3)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := LongInt(Int64(v4) - (v5));
    D.ResultWord(v6);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B353;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      353: goto B353;
    else D.Trap('invalid continuation') end;
  B353:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := LongInt(Int64(v5) + (1));
    v7 := LongInt(Int64(v6) - (4194304));
    v8 := LongInt(Cardinal(v7) shl (2 and 31));
    v9 := LongInt(RorDWord(Cardinal(1),1 and 31));
    v10 := v8 or (v9);
    D.Words[D.Check(Int64(v3)+0)] := v10;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B376, B377, B381, B391, B400, B408, B410, B420, B423, B431, B440;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      376: goto B376;
      377: goto B377;
      381: goto B381;
      391: goto B391;
      400: goto B400;
      408: goto B408;
      410: goto B410;
      420: goto B420;
      423: goto B423;
      431: goto B431;
      440: goto B440;
    else D.Trap('invalid continuation') end;
  B376:
    v1 := D.Argument();
    D.Store(v1);
    begin D.Step(377); goto B377 end;
  B377:
    v1 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    D.ResultWord(17);
    PC := 381;
    D.Enter(1,D.Frame^);
    Exit;
  B381:
    v1 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v1)+0)] := 64;
    v2 := D.Words[D.Global(2)];
    v3 := LongInt(Int64(v2) + (2));
    v4 := D.Global(5);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 391;
    D.Enter(12,D.Frame^);
    Exit;
  B391:
    v1 := LongInt(RorDWord(Cardinal(1),1 and 31));
    v2 := D.Words[D.Global(2)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := v1 and (v3);
    v5 := Ord(v4=0);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(408); goto B408 end end else begin D.Step(400); goto B400 end;
  B400:
    v1 := D.Ports[Word(31285)];
    v2 := 32768 and (v1);
    D.ResultWord(v2);
    begin D.Step(408); goto B408 end;
  B408:
    v1 := D.Argument();
    if v1=0 then begin D.Step(391); goto B391 end else begin D.Step(410); goto B410 end;
  B410:
    v1 := D.Ports[Word(31285)];
    v2 := 32768 and (v1);
    if v2=0 then begin D.Step(423); goto B423 end else begin D.Step(420); goto B420 end;
  B420:
    v1 := -(1);
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B423:
    v1 := D.Words[D.Global(5)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Global(7)];
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(377); goto B377 end else begin D.Step(431); goto B431 end;
  B431:
    v1 := D.Words[D.Global(5)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Bytes[D.ByteIndex(v2,8)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(377); goto B377 end else begin D.Step(440); goto B440 end;
  B440:
    v1 := D.Words[D.Global(5)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Bytes[D.ByteIndex(v2,10)];
    v4 := v3 and (31);
    D.ResultWord(v4);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B449, B457, B483, B491;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      449: goto B449;
      457: goto B457;
      483: goto B483;
      491: goto B491;
    else D.Trap('invalid continuation') end;
  B449:
    v1 := D.Words[D.Global(7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Global(7)] := v2;
    v3 := D.Words[D.Global(4)];
    D.ResultWord(v3);
    D.ResultWord(17);
    PC := 457;
    D.Enter(1,D.Frame^);
    Exit;
  B457:
    v1 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v1)+0)] := 48;
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Global(7)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Global(4)];
    v6 := LongInt(Int64(v5) + (1));
    D.Words[D.Check(Int64(v6)+1)] := 0;
    v7 := D.Words[D.Global(4)];
    v8 := LongInt(Int64(v7) + (1));
    D.Bytes[D.ByteIndex(v8,8)] := Byte(9);
    v9 := D.Words[D.Global(2)];
    v10 := LongInt(Int64(v9) + (3));
    v11 := D.Global(4);
    D.ResultWord(v10);
    D.ResultWord(v11);
    PC := 483;
    D.Enter(12,D.Frame^);
    Exit;
  B483:
    v1 := D.Ports[Word(31284)];
    D.ResultWord(137);
    PC := 491;
    D.Enter(13,D.Frame^);
    Exit;
  B491:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B493, B505, B512, B515, B519, B524, B536, B538, B540, B551, B553, B555, B574, B576, B578, B587, B589, B591, B597;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      493: goto B493;
      505: goto B505;
      512: goto B512;
      515: goto B515;
      519: goto B519;
      524: goto B524;
      536: goto B536;
      538: goto B538;
      540: goto B540;
      551: goto B551;
      553: goto B553;
      555: goto B555;
      574: goto B574;
      576: goto B576;
      578: goto B578;
      587: goto B587;
      589: goto B589;
      591: goto B591;
      597: goto B597;
    else D.Trap('invalid continuation') end;
  B493:
    D.Words[D.Global(3)] := 4194304;
    D.Words[D.Global(7)] := 334;
    D.ResultWord(4);
    PC := 505;
    D.Enter(11,D.Frame^);
    Exit;
  B505:
    v1 := D.Argument();
    D.Words[D.Global(2)] := v1;
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Global(2)];
    D.ResultWord(v2);
    D.ResultWord(4);
    PC := 512;
    D.Enter(1,D.Frame^);
    Exit;
  B512:
    D.ResultWord(17);
    PC := 515;
    D.Enter(11,D.Frame^);
    Exit;
  B515:
    v1 := D.Argument();
    D.Words[D.Global(4)] := v1;
    D.ResultWord(17);
    PC := 519;
    D.Enter(11,D.Frame^);
    Exit;
  B519:
    v1 := D.Argument();
    D.Words[D.Global(5)] := v1;
    D.ResultWord(1024);
    PC := 524;
    D.Enter(11,D.Frame^);
    Exit;
  B524:
    v1 := D.Argument();
    D.Words[D.Global(6)] := v1;
    D.Ports[Word(31284)] := 2048;
    D.ResultWord(2048);
    PC := 536;
    D.Enter(10,D.Frame^);
    Exit;
  B536:
    v1 := D.Argument();
    if v1=0 then begin D.Step(540); goto B540 end else begin D.Step(538); goto B538 end;
  B538:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B540:
    D.Ports[Word(31285)] := 32768;
    D.ResultWord(4096);
    PC := 551;
    D.Enter(10,D.Frame^);
    Exit;
  B551:
    v1 := D.Argument();
    if v1=0 then begin D.Step(555); goto B555 end else begin D.Step(553); goto B553 end;
  B553:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B555:
    v1 := D.Words[D.Global(2)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := LongInt(Int64(v2) - (4194304));
    v4 := LongInt(Cardinal(v3) shl (2 and 31));
    D.Ports[Word(31285)] := v4;
    D.ResultWord(8192);
    PC := 574;
    D.Enter(10,D.Frame^);
    Exit;
  B574:
    v1 := D.Argument();
    if v1=0 then begin D.Step(578); goto B578 end else begin D.Step(576); goto B576 end;
  B576:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B578:
    D.Ports[Word(31285)] := 0;
    D.ResultWord(16384);
    PC := 587;
    D.Enter(10,D.Frame^);
    Exit;
  B587:
    v1 := D.Argument();
    if v1=0 then begin D.Step(591); goto B591 end else begin D.Step(589); goto B589 end;
  B589:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B591:
    D.Ports[Word(31285)] := 1;
    PC := 597;
    D.Enter(14,D.Frame^);
    Exit;
  B597:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B598, B611, B665, B675;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22: LongInt;
  begin
    case PC of
      598: goto B598;
      611: goto B611;
      665: goto B665;
      675: goto B675;
    else D.Trap('invalid continuation') end;
  B598:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Global(7)];
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Global(7)] := v5;
    v6 := D.Words[D.Global(4)];
    D.ResultWord(v6);
    D.ResultWord(17);
    PC := 611;
    D.Enter(1,D.Frame^);
    Exit;
  B611:
    v1 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v1)+0)] := 48;
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Global(7)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Global(4)];
    v6 := LongInt(Int64(v5) + (1));
    D.Words[D.Check(Int64(v6)+1)] := 0;
    v7 := D.Words[D.Global(4)];
    v8 := LongInt(Int64(v7) + (1));
    D.Words[D.Check(Int64(v8)+3)] := 4096;
    v9 := D.Words[D.Global(4)];
    v10 := LongInt(Int64(v9) + (1));
    v11 := D.Words[D.Global(6)];
    v12 := LongInt(Int64(v11) - (4194304));
    v13 := LongInt(Cardinal(v12) shl (2 and 31));
    D.Words[D.Check(Int64(v10)+4)] := v13;
    v14 := D.Words[D.Global(4)];
    v15 := LongInt(Int64(v14) + (1));
    D.Bytes[D.ByteIndex(v15,8)] := Byte(33);
    v16 := D.Words[D.Global(4)];
    v17 := LongInt(Int64(v16) + (1));
    v18 := D.Words[D.Check(D.Frame^+6)];
    v19 := LongInt(Cardinal(v18) shl (3 and 31));
    D.Words[D.Check(Int64(v17)+7)] := v19;
    v20 := D.Words[D.Global(2)];
    v21 := LongInt(Int64(v20) + (3));
    v22 := D.Global(4);
    D.ResultWord(v21);
    D.ResultWord(v22);
    PC := 665;
    D.Enter(12,D.Frame^);
    Exit;
  B665:
    v1 := D.Ports[Word(31284)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.SaveValues();
    D.ResultWord(161);
    PC := 675;
    D.Enter(13,D.Frame^);
    Exit;
  B675:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Global(6)];
    D.ForwardWords(v4,v5,1024);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B684, B689, B693, B698, B705, B706, B707, B709;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      684: goto B684;
      689: goto B689;
      693: goto B693;
      698: goto B698;
      705: goto B705;
      706: goto B706;
      707: goto B707;
      709: goto B709;
    else D.Trap('invalid continuation') end;
  B684:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    begin D.Step(689); goto B689 end;
  B689:
    v1 := D.Words[D.Global(8)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(706); goto B706 end else begin D.Step(693); goto B693 end;
  B693:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 698;
    D.Enter(16,D.Frame^);
    Exit;
  B698:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := -(1);
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.Step(706); goto B706 end else begin D.Step(705); goto B705 end;
  B705:
    D.ReturnFrame();
    Exit;
  B706:
    PC := 707;
    D.Enter(15,D.Frame^);
    Exit;
  B707:
    v1 := D.Argument();
    if v1=0 then begin D.Step(706); goto B706 end else begin D.Step(709); goto B709 end;
  B709:
    D.Words[D.Global(8)] := 0;
    begin D.Step(689); goto B689 end;
  end;
  procedure Routine18;
  label B713, B734, B752, B777;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      713: goto B713;
      734: goto B734;
      752: goto B752;
      777: goto B777;
    else D.Trap('invalid continuation') end;
  B713:
    D.Reserve(1);
    v1 := D.Reserve(0);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(65536) - (v2));
    D.ForwardWords(v1,0,v3);
    D.Words[D.Check(D.Frame^+4)] := 65536;
    begin D.Step(734); goto B734 end;
  B734:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 305419896;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 <> 305419896);
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(777); goto B777 end else begin D.Step(752); goto B752 end;
  B752:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ForwardWords(v1,0,65536);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (65536));
    D.Words[D.Check(D.Frame^+4)] := v3;
    v4 := Ord(v3 >= 1048576);
    if v4=0 then begin D.Step(734); goto B734 end else begin D.Step(777); goto B777 end;
  B777:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (1));
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B781, B797, B800, B802, B835, B837, B844, B849, B851, B857, B863, B865, B872, B875, B877, B894, B899, B908, B910, B915, B917, B923, B926, B928, B930, B953, B958, B960;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      781: goto B781;
      797: goto B797;
      800: goto B800;
      802: goto B802;
      835: goto B835;
      837: goto B837;
      844: goto B844;
      849: goto B849;
      851: goto B851;
      857: goto B857;
      863: goto B863;
      865: goto B865;
      872: goto B872;
      875: goto B875;
      877: goto B877;
      894: goto B894;
      899: goto B899;
      908: goto B908;
      910: goto B910;
      915: goto B915;
      917: goto B917;
      923: goto B923;
      926: goto B926;
      928: goto B928;
      930: goto B930;
      953: goto B953;
      958: goto B958;
      960: goto B960;
    else D.Trap('invalid continuation') end;
  B781:
    D.Reserve(11);
    D.Words[D.Check(D.Frame^+10)] := 15360;
    D.Words[D.Check(D.Frame^+9)] := 14336;
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Check(D.Frame^+12);
    D.ResultWord(2);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 797;
    D.Enter(17,D.Frame^);
    Exit;
  B797:
    v1 := D.Words[D.Check(D.Frame^+12)];
    if v1=0 then begin D.Step(802); goto B802 end else begin D.Step(800); goto B800 end;
  B800:
    D.ResultWord(4);
    PC := 802;
    D.Enter(4,D.Frame^);
    Exit;
  B802:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Check(Int64(v1)+16);
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := LongInt(Int64(v2) + (10));
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(D.Frame^+11)] := v4;
    v5 := LongInt(Int64(v4) + (4095));
    v6 := SarLongInt(v5,12 and 31);
    D.Words[D.Check(D.Frame^+11)] := v6;
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := LongInt(Int64(v7) + (9));
    D.Words[D.Check(D.Frame^+14)] := v8;
    v9 := D.Words[D.Check(D.Frame^+9)];
    v10 := LongInt(Int64(v9) + (8));
    D.Words[D.Check(D.Frame^+13)] := v10;
    v11 := D.Words[D.Check(D.Frame^+14)];
    v12 := D.Words[D.Check(Int64(v11)+0)];
    v13 := Ord(v12 <= 0);
    if v13=0 then begin D.Step(837); goto B837 end else begin D.Step(835); goto B835 end;
  B835:
    D.ResultWord(1);
    PC := 837;
    D.Enter(4,D.Frame^);
    Exit;
  B837:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := 4 and (v2);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(857); goto B857 end else begin D.Step(844); goto B844 end;
  B844:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 > 8);
    if v2=0 then begin D.Step(851); goto B851 end else begin D.Step(849); goto B849 end;
  B849:
    D.ResultWord(2);
    PC := 851;
    D.Enter(4,D.Frame^);
    Exit;
  B851:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    D.ForwardWords(v1,v2,v3);
    begin D.Step(877); goto B877 end;
  B857:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <= 0);
    if v3=0 then begin D.Step(865); goto B865 end else begin D.Step(863); goto B863 end;
  B863:
    D.ResultWord(2);
    PC := 865;
    D.Enter(4,D.Frame^);
    Exit;
  B865:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Check(D.Frame^+12);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 872;
    D.Enter(17,D.Frame^);
    Exit;
  B872:
    v1 := D.Words[D.Check(D.Frame^+12)];
    if v1=0 then begin D.Step(877); goto B877 end else begin D.Step(875); goto B875 end;
  B875:
    D.ResultWord(4);
    PC := 877;
    D.Enter(4,D.Frame^);
    Exit;
  B877:
    D.Words[D.Check(D.Frame^+6)] := 16384;
    v1 := D.Words[D.Global(9)];
    v2 := LongInt(Int64(v1) - (256));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(D.Frame^+8)] := v4;
    D.Words[D.Global(10)] := 0;
    D.Words[D.Check(D.Frame^+4)] := 0;
    begin D.Step(894); goto B894 end;
  B894:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(958); goto B958 end else begin D.Step(899); goto B899 end;
  B899:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1024));
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 >= v3);
    if v4=0 then begin D.Step(910); goto B910 end else begin D.Step(908); goto B908 end;
  B908:
    D.ResultWord(5);
    PC := 910;
    D.Enter(4,D.Frame^);
    Exit;
  B910:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(917); goto B917 end else begin D.Step(915); goto B915 end;
  B915:
    D.ResultWord(2);
    PC := 917;
    D.Enter(4,D.Frame^);
    Exit;
  B917:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Check(D.Frame^+12);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 923;
    D.Enter(17,D.Frame^);
    Exit;
  B923:
    v1 := D.Words[D.Check(D.Frame^+12)];
    if v1=0 then begin D.Step(930); goto B930 end else begin D.Step(926); goto B926 end;
  B926:
    D.ResultWord(4);
    PC := 928;
    D.Enter(4,D.Frame^);
    Exit;
  B928:
    begin D.Step(894); goto B894 end;
  B930:
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],1024);
    v2 := D.Check(D.Frame^+10);
    Inc(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := D.Global(10);
    Inc(D.Words[D.Check(v5)],1024);
    v6 := D.Check(D.Frame^+11);
    Dec(D.Words[D.Check(v6)],1);
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v7);
    PC := 953;
    D.Enter(5,D.Frame^);
    Exit;
  B953:
    v1 := D.Check(D.Frame^+4);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(894); goto B894 end;
  B958:
    D.ResultWord(0);
    PC := 960;
    D.Enter(4,D.Frame^);
    Exit;
  B960:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B961, B965, B968, B1089;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40, v41, v42: LongInt;
  begin
    case PC of
      961: goto B961;
      965: goto B965;
      968: goto B968;
      1089: goto B1089;
    else D.Trap('invalid continuation') end;
  B961:
    D.Reserve(3);
    PC := 965;
    D.Enter(18,D.Frame^);
    Exit;
  B965:
    v1 := D.Argument();
    D.Words[D.Global(9)] := v1;
    PC := 968;
    D.Enter(19,D.Frame^);
    Exit;
  B968:
    D.Words[D.Check(D.Frame^+5)] := 16520;
    v1 := D.Words[D.Global(9)];
    D.Words[D.Check(Int64(16520)+0)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 16521;
    D.Words[D.Check(D.Frame^+6)] := 16521;
    v2 := D.Pool()+36;
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(16521)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Bytes[D.ByteIndex(v4,2)] := Byte(48);
    v5 := D.Words[D.Global(9)];
    v6 := LongInt(Int64(v5) - (256));
    D.Words[D.Check(D.Frame^+5)] := v6;
    D.Words[D.Check(D.Frame^+4)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := LongInt(Int64(v7) + (8));
    D.Words[D.Check(Int64(v6)+0)] := v8;
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := LongInt(Int64(v10) + (10));
    D.Words[D.Check(Int64(v9)+1)] := v11;
    v12 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v12)+3)] := 0;
    v13 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v13)+2)] := 0;
    v14 := D.Words[D.Check(D.Frame^+4)];
    v15 := D.Words[D.Global(9)];
    D.Words[D.Check(Int64(v14)+5)] := v15;
    v16 := D.Words[D.Check(D.Frame^+4)];
    v17 := D.Words[D.Check(D.Frame^+5)];
    v18 := D.Check(Int64(v17)+20);
    D.Words[D.Check(Int64(v16)+4)] := v18;
    v19 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v19)+6)] := 0;
    v20 := D.Words[D.Check(D.Frame^+4)];
    v21 := D.Words[D.Check(Int64(v20)+0)];
    v22 := D.Words[D.Check(D.Frame^+5)];
    v23 := LongInt(Int64(v22) + (9));
    D.Words[D.Check(Int64(v21)+0)] := v23;
    v24 := D.Words[D.Check(D.Frame^+4)];
    v25 := D.Words[D.Check(Int64(v24)+4)];
    D.Words[D.Check(D.Frame^+5)] := v25;
    v26 := D.Check(D.Frame^+5);
    Dec(D.Words[D.Check(v26)],1);
    v27 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v27)+0)] := 5;
    v28 := D.Check(D.Frame^+5);
    Dec(D.Words[D.Check(v28)],1);
    v29 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v29)+0)] := 0;
    v30 := D.Check(D.Frame^+5);
    Dec(D.Words[D.Check(v30)],1);
    v31 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v31)+0)] := 1;
    v32 := D.Check(D.Frame^+5);
    Dec(D.Words[D.Check(v32)],1);
    v33 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v33)+0)] := 0;
    v34 := D.Check(D.Frame^+5);
    Dec(D.Words[D.Check(v34)],1);
    v35 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v35)+0)] := 16384;
    v36 := D.Check(D.Frame^+5);
    Dec(D.Words[D.Check(v36)],1);
    v37 := D.Words[D.Check(D.Frame^+5)];
    v38 := D.Words[D.Global(10)];
    D.Words[D.Check(Int64(v37)+0)] := v38;
    v39 := D.Words[D.Check(D.Frame^+4)];
    v40 := D.Words[D.Check(Int64(v39)+0)];
    v41 := D.Words[D.Check(Int64(v40)+0)];
    D.Words[D.Check(D.Frame^+5)] := v41;
    D.Words[D.Check(Int64(v41)+0)] := 8488384;
    v42 := D.Check(D.Frame^+4);
    D.ResultWord(v42);
    D.ResultWord(v42);
    PC := 1089;
    D.TransferProcess();
    Exit;
  B1089:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B1090, B1093, B1094, B1096;
  begin
    case PC of
      1090: goto B1090;
      1093: goto B1093;
      1094: goto B1094;
      1096: goto B1096;
    else D.Trap('invalid continuation') end;
  B1090:
    D.Words[D.Global(8)] := 1;
    PC := 1093;
    D.Enter(7,D.Frame^);
    Exit;
  B1093:
    PC := 1094;
    D.Enter(8,D.Frame^);
    Exit;
  B1094:
    PC := 1096;
    D.Enter(20,D.Frame^);
    Exit;
  B1096:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    84..84: Routine1;
    100..109: Routine2;
    118..143: Routine3;
    144..218: Routine4;
    219..239: Routine6;
    240..251: Routine5;
    252..270: Routine7;
    271..312: Routine8;
    322..331: Routine9;
    332..335: Routine10;
    344..344: Routine11;
    353..353: Routine12;
    376..440: Routine13;
    449..491: Routine14;
    493..597: Routine15;
    598..675: Routine16;
    684..709: Routine17;
    713..777: Routine18;
    781..960: Routine19;
    961..1089: Routine20;
    1090..1096: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

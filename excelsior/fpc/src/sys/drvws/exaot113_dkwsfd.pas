unit ExAot113_DKwsFD;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from drvws/DKwsFD.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init113(var Image: TCodeModule);
procedure Run113(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init113(var Image: TCodeModule);
  const DataBytes: array[0..231] of Byte = (
    68,75,119,115,70,68,0,0,31,12,0,0,35,12,0,0,56,12,0,0,56,12,0,0,56,12,0,0,43,12,0,0,
    47,12,0,0,60,12,0,0,51,12,0,0,56,12,0,0,39,12,0,0,60,12,0,0,102,100,48,0,102,100,48,0,
    102,100,49,0,102,100,48,0,102,100,48,32,102,100,49,0,205,13,0,0,136,0,0,0,233,0,0,0,15,1,0,0,
    192,1,0,0,136,2,0,0,21,2,0,0,193,2,0,0,246,2,0,0,38,3,0,0,158,3,0,0,148,3,0,0,
    149,3,0,0,95,4,0,0,128,4,0,0,161,4,0,0,187,4,0,0,213,4,0,0,247,4,0,0,27,6,0,0,
    34,7,0,0,125,7,0,0,233,7,0,0,205,7,0,0,46,9,0,0,207,10,0,0,12,11,0,0,145,11,0,0,
    9,12,0,0,61,12,0,0,94,12,0,0,134,12,0,0,23,13,0,0,168,13,0,0,14,0,0,0,22,0,0,0,
    12,0,0,0,4,0,0,0);

  begin with Image do begin
    Name := 'DKwsFD'; Path := Name+'.pas';
    Pool := 20; Procs := 34; Code := Procs;
    Multi := 2; Extra := 26;
    Globals := 26; SetLength(Imports,6);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 46;
    Imports[1].Target := 50;
    Imports[2].Target := 58;
    Imports[3].Target := 56;
    Imports[4].Target := 0;
    Imports[5].Target := 55;
  end end;

procedure Run113(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B136, B148, B155, B172, B176, B178, B184, B186, B191, B195, B197, B207, B209, B214, B218, B226, B231;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      136: goto B136;
      148: goto B148;
      155: goto B155;
      172: goto B172;
      176: goto B176;
      178: goto B178;
      184: goto B184;
      186: goto B186;
      191: goto B191;
      195: goto B195;
      197: goto B197;
      207: goto B207;
      209: goto B209;
      214: goto B214;
      218: goto B218;
      226: goto B226;
      231: goto B231;
    else D.Trap('invalid continuation') end;
  B136:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := v2 and (191);
    v4 := D.Words[D.Global(15)];
    v5 := Ord(v4 <= 0);
    v6 := v3 or (v5);
    v7 := Ord(v6=0);
    if v7=0 then begin D.Step(186); goto B186 end else begin D.Step(148); goto B148 end;
  B148:
    v1 := D.Words[D.Global(6)];
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(15)];
    v3 := Ord(v2 > 1);
    if v3=0 then begin D.Step(178); goto B178 end else begin D.Step(155); goto B155 end;
  B155:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Global(16)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Global(15);
    Dec(D.Words[D.Check(v3)],1);
    v4 := D.Words[D.Global(16)];
    v5 := v4 and (224);
    v6 := Ord(v5 = 128);
    if v6=0 then begin D.Step(226); goto B226 end else begin D.Step(172); goto B172 end;
  B172:
    v1 := D.Words[D.Global(12)];
    D.ResultWord(v1);
    PC := 176;
    D.Invoke(D.Target(2),12);
    Exit;
  B176:
    begin D.Step(226); goto B226 end;
  B178:
    D.Words[D.Global(15)] := 0;
    v1 := D.Words[D.Global(12)];
    D.ResultWord(v1);
    PC := 184;
    D.Invoke(D.Target(2),12);
    Exit;
  B184:
    begin D.Step(226); goto B226 end;
  B186:
    v1 := D.Words[D.Global(15)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(197); goto B197 end else begin D.Step(191); goto B191 end;
  B191:
    v1 := D.Words[D.Global(12)];
    D.ResultWord(v1);
    PC := 195;
    D.Invoke(D.Target(2),12);
    Exit;
  B195:
    begin D.Step(226); goto B226 end;
  B197:
    v1 := D.Words[D.Global(16)];
    v2 := v1 and (224);
    v3 := Ord(v2 = 160);
    if v3=0 then begin D.Step(209); goto B209 end else begin D.Step(207); goto B207 end;
  B207:
    D.Words[D.Global(15)] := 1;
    begin D.Step(209); goto B209 end;
  B209:
    v1 := D.Words[D.Global(15)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(226); goto B226 end else begin D.Step(214); goto B214 end;
  B214:
    v1 := D.Words[D.Global(12)];
    D.ResultWord(v1);
    PC := 218;
    D.Invoke(D.Target(2),12);
    Exit;
  B218:
    v1 := D.Global(15);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(12)];
    v3 := LongInt(Int64(v2) + (2));
    v4 := D.Words[D.Global(15)];
    Inc(D.Words[D.Check(v3)],v4);
    begin D.Step(226); goto B226 end;
  B226:
    v1 := D.Global(11);
    v2 := D.Global(10);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 231;
    D.TransferProcess();
    Exit;
  B231:
    begin D.Step(136); goto B136 end;
  end;
  procedure Routine2;
  label B233, B238, B239, B247, B248;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      233: goto B233;
      238: goto B238;
      239: goto B239;
      247: goto B247;
      248: goto B248;
    else D.Trap('invalid continuation') end;
  B233:
    v1 := D.Words[D.Global(13)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(239); goto B239 end else begin D.Step(238); goto B238 end;
  B238:
    D.ReturnFrame();
    Exit;
  B239:
    v1 := D.Global(13);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(13)];
    v3 := Ord(v2 > 0);
    if v3=0 then begin D.Step(248); goto B248 end else begin D.Step(247); goto B247 end;
  B247:
    D.ReturnFrame();
    Exit;
  B248:
    v1 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    v2 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v2)+0)] := 0;
    v3 := D.Words[D.Global(14)];
    D.Words[D.Check(Int64(v3)+8)] := 0;
    v4 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v4)+0)] := 2;
    v5 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v5)+0)] := 0;
    v6 := D.Words[D.Global(14)];
    D.Words[D.Check(Int64(v6)+19)] := 0;
    v7 := -(1);
    D.Words[D.Global(9)] := v7;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B271, B287, B295, B300, B308, B313, B321, B328, B334, B344, B350, B358, B363, B371, B376, B384, B393, B399, B409, B418, B424, B432, B438, B446;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      271: goto B271;
      287: goto B287;
      295: goto B295;
      300: goto B300;
      308: goto B308;
      313: goto B313;
      321: goto B321;
      328: goto B328;
      334: goto B334;
      344: goto B344;
      350: goto B350;
      358: goto B358;
      363: goto B363;
      371: goto B371;
      376: goto B376;
      384: goto B384;
      393: goto B393;
      399: goto B399;
      409: goto B409;
      418: goto B418;
      424: goto B424;
      432: goto B432;
      438: goto B438;
      446: goto B446;
    else D.Trap('invalid continuation') end;
  B271:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := -2147483647;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := v3 and (128);
    if v4=0 then begin D.Step(295); goto B295 end else begin D.Step(287); goto B287 end;
  B287:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := v1 or (-2147483391);
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(295); goto B295 end;
  B295:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := v1 and (8);
    if v2=0 then begin D.Step(308); goto B308 end else begin D.Step(300); goto B300 end;
  B300:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := v1 or (-2147475455);
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(308); goto B308 end;
  B308:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := v1 and (1);
    if v2=0 then begin D.Step(321); goto B321 end else begin D.Step(313); goto B313 end;
  B313:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := v1 or (-2147483135);
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(321); goto B321 end;
  B321:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := v1 and (128);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(344); goto B344 end else begin D.Step(328); goto B328 end;
  B328:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := v1 and (16);
    if v2=0 then begin D.Step(446); goto B446 end else begin D.Step(334); goto B334 end;
  B334:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := v1 or (-2147481599);
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(446); goto B446 end;
  B344:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := v1 and (16);
    if v2=0 then begin D.Step(358); goto B358 end else begin D.Step(350); goto B350 end;
  B350:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := v1 or (-2147450879);
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(358); goto B358 end;
  B358:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := v1 and (4);
    if v2=0 then begin D.Step(371); goto B371 end else begin D.Step(363); goto B363 end;
  B363:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := v1 or (-2013265919);
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(371); goto B371 end;
  B371:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := v1 and (2);
    if v2=0 then begin D.Step(384); goto B384 end else begin D.Step(376); goto B376 end;
  B376:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := v1 or (-2080374783);
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(384); goto B384 end;
  B384:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := v1 and (128);
    v3 := Ord(v2 = 128);
    if v3=0 then begin D.Step(409); goto B409 end else begin D.Step(393); goto B393 end;
  B393:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := v1 and (32);
    if v2=0 then begin D.Step(446); goto B446 end else begin D.Step(399); goto B399 end;
  B399:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := v1 or (-2146959359);
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(446); goto B446 end;
  B409:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := v1 and (160);
    v3 := Ord(v2 = 160);
    if v3=0 then begin D.Step(446); goto B446 end else begin D.Step(418); goto B418 end;
  B418:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := v1 and (32);
    if v2=0 then begin D.Step(432); goto B432 end else begin D.Step(424); goto B424 end;
  B424:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := v1 or (-2147352575);
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(432); goto B432 end;
  B432:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := v1 and (64);
    if v2=0 then begin D.Step(446); goto B446 end else begin D.Step(438); goto B438 end;
  B438:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := v1 or (-2147482623);
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(446); goto B446 end;
  B446:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B448, B471, B476, B479, B484, B494, B500, B502, B511, B517, B522, B525, B530;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      448: goto B448;
      471: goto B471;
      476: goto B476;
      479: goto B479;
      484: goto B484;
      494: goto B494;
      500: goto B500;
      502: goto B502;
      511: goto B511;
      517: goto B517;
      522: goto B522;
      525: goto B525;
      530: goto B530;
    else D.Trap('invalid continuation') end;
  B448:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Mask^;
    v4 := v3 and not (3);
    D.Mask^ := v4;
    D.Words[D.Check(D.Frame^+8)] := v3;
    v5 := D.Words[D.Global(12)];
    D.Words[D.Check(Int64(v5)+2)] := 0;
    v6 := D.Words[D.Global(3)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v6)+0)] := v7;
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := v8 and (128);
    v10 := Ord(v9=0);
    if v10=0 then begin D.Step(476); goto B476 end else begin D.Step(471); goto B471 end;
  B471:
    D.Words[D.Check(D.Frame^+7)] := 153;
    begin D.Step(479); goto B479 end;
  B476:
    D.Words[D.Check(D.Frame^+7)] := 255;
    begin D.Step(479); goto B479 end;
  B479:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(12)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 484;
    D.Invoke(D.Target(2),16);
    Exit;
  B484:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Global(3)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.Mask^ := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := Ord(v5=0);
    if v6=0 then begin D.Step(502); goto B502 end else begin D.Step(494); goto B494 end;
  B494:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := v1 and (v2);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(502); goto B502 end else begin D.Step(500); goto B500 end;
  B500:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B502:
    v1 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v1)+0)] := 208;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(517); goto B517 end else begin D.Step(511); goto B511 end;
  B511:
    D.Words[D.Check(D.Frame^+6)] := -2147483135;
    begin D.Step(517); goto B517 end;
  B517:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(525); goto B525 end else begin D.Step(522); goto B522 end;
  B522:
    D.Words[D.Check(D.Frame^+6)] := 134;
    begin D.Step(525); goto B525 end;
  B525:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 530;
    D.Enter(3,D.Frame^);
    Exit;
  B530:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := v3 or (v2);
    D.ResultWord(v4);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B533, B550, B563, B583, B592, B614, B617, B618;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      533: goto B533;
      550: goto B550;
      563: goto B563;
      583: goto B583;
      592: goto B592;
      614: goto B614;
      617: goto B617;
      618: goto B618;
    else D.Trap('invalid continuation') end;
  B533:
    D.Reserve(1);
    v1 := D.Words[D.Global(14)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    if (v3<0) or (v3>1) then D.Trap('range');
    v4 := D.Check(Int64(v1)+Int64(v3)*11);
    D.Words[D.Check(D.Frame^+4)] := v4;
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    D.Words[D.Global(9)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+8)];
    if v8=0 then begin D.Step(563); goto B563 end else begin D.Step(550); goto B550 end;
  B550:
    v1 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v1)+0)] := 24;
    v2 := D.Words[D.Global(4)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    if Cardinal(v4)>31 then D.Trap('set element');
    v5 := LongInt(Cardinal(1) shl v4);
    v6 := 152 or (v5);
    D.Words[D.Check(Int64(v2)+0)] := v6;
    D.ReturnFrame();
    Exit;
  B563:
    v1 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v1)+0)] := 144;
    v2 := D.Words[D.Global(4)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    if Cardinal(v4)>31 then D.Trap('set element');
    v5 := LongInt(Cardinal(1) shl v4);
    v6 := 144 or (v5);
    D.Words[D.Check(Int64(v2)+0)] := v6;
    v7 := D.Words[D.Global(3)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := v8 and (128);
    v10 := Ord(v9=0);
    if v10=0 then begin D.Step(592); goto B592 end else begin D.Step(583); goto B583 end;
  B583:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    if Cardinal(v3)>31 then D.Trap('set element');
    v4 := LongInt(Cardinal(1) shl v3);
    v5 := 152 or (v4);
    D.Words[D.Check(Int64(v1)+0)] := v5;
    D.ReturnFrame();
    Exit;
  B592:
    v1 := D.Words[D.Global(12)];
    D.Words[D.Check(Int64(v1)+2)] := 0;
    v2 := D.Words[D.Global(4)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    if Cardinal(v4)>31 then D.Trap('set element');
    v5 := LongInt(Cardinal(1) shl v4);
    v6 := 152 or (v5);
    D.Words[D.Check(Int64(v2)+0)] := v6;
    v7 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v7)+0)] := 209;
    v8 := D.Words[D.Global(12)];
    D.ResultWord(500);
    D.ResultWord(v8);
    PC := 614;
    D.Invoke(D.Target(2),16);
    Exit;
  B614:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(618); goto B618 end else begin D.Step(617); goto B617 end;
  B617:
    D.ReturnFrame();
    Exit;
  B618:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    if Cardinal(v3)>31 then D.Trap('set element');
    v4 := LongInt(Cardinal(1) shl v3);
    D.Words[D.Check(Int64(v1)+0)] := v4;
    v5 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v5)+0)] := 0;
    v6 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v6)+0)] := 208;
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v7)+8)] := 0;
    v8 := -(1);
    D.Words[D.Global(9)] := v8;
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := -(1);
    D.Words[D.Check(Int64(v9)+7)] := v10;
    v11 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v11)+5)] := -2147483391;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B648, B669, B673, B676, B688, B690, B696, B700;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      648: goto B648;
      669: goto B669;
      673: goto B673;
      676: goto B676;
      688: goto B688;
      690: goto B690;
      696: goto B696;
      700: goto B700;
    else D.Trap('invalid continuation') end;
  B648:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Mask^;
    v3 := v2 and not (2);
    D.Mask^ := v3;
    D.Words[D.Check(D.Frame^+6)] := v2;
    D.Words[D.Global(13)] := 0;
    D.Words[D.Global(15)] := 0;
    D.Words[D.Global(16)] := 0;
    v4 := D.Words[D.Global(9)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := Ord(v4 = v5);
    if v6=0 then begin D.Step(673); goto B673 end else begin D.Step(669); goto B669 end;
  B669:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Mask^ := v1;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B673:
    D.Words[D.Check(D.Frame^+5)] := 0;
    PC := 676;
    D.Enter(6,D.Frame^);
    Exit;
  B676:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Mask^ := v1;
    v2 := D.Words[D.Global(14)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>1) then D.Trap('range');
    v4 := D.Check(Int64(v2)+Int64(v3)*11);
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    if v5=0 then begin D.Step(690); goto B690 end else begin D.Step(688); goto B688 end;
  B688:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B690:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(700); goto B700 end else begin D.Step(696); goto B696 end;
  B696:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    begin D.Step(700); goto B700 end;
  B700:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+8)] := 1;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B705, B721, B725, B727, B732, B736, B738, B744, B752;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      705: goto B705;
      721: goto B721;
      725: goto B725;
      727: goto B727;
      732: goto B732;
      736: goto B736;
      738: goto B738;
      744: goto B744;
      752: goto B752;
    else D.Trap('invalid continuation') end;
  B705:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(14)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>1) then D.Trap('range');
    v4 := D.Check(Int64(v2)+Int64(v3)*11);
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := -(1);
    D.Words[D.Check(Int64(v4)+7)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v6);
    PC := 721;
    D.Enter(5,D.Frame^);
    Exit;
  B721:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    if v1=0 then begin D.Step(727); goto B727 end else begin D.Step(725); goto B725 end;
  B725:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B727:
    D.ResultWord(8);
    D.ResultWord(500);
    PC := 732;
    D.Enter(4,D.Frame^);
    Exit;
  B732:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    if v1=0 then begin D.Step(738); goto B738 end else begin D.Step(736); goto B736 end;
  B736:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B738:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := v2 and (4);
    if v3=0 then begin D.Step(752); goto B752 end else begin D.Step(744); goto B744 end;
  B744:
    v1 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+7)] := 0;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B752:
    D.ResultWord(-2147221503);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B758, B763, B767, B769, B774, B778, B780, B796, B798, B803;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      758: goto B758;
      763: goto B763;
      767: goto B767;
      769: goto B769;
      774: goto B774;
      778: goto B778;
      780: goto B780;
      796: goto B796;
      798: goto B798;
      803: goto B803;
    else D.Trap('invalid continuation') end;
  B758:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 763;
    D.Enter(5,D.Frame^);
    Exit;
  B763:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    if v1=0 then begin D.Step(769); goto B769 end else begin D.Step(767); goto B767 end;
  B767:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B769:
    D.ResultWord(91);
    D.ResultWord(50);
    PC := 774;
    D.Enter(4,D.Frame^);
    Exit;
  B774:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    if v1=0 then begin D.Step(780); goto B780 end else begin D.Step(778); goto B778 end;
  B778:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B780:
    v1 := D.Words[D.Global(14)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>1) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*11);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := LongInt(Int64(v3) + (7));
    Inc(D.Words[D.Check(v4)],1);
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+10)];
    v7 := Ord(v6=0);
    if v7=0 then begin D.Step(798); goto B798 end else begin D.Step(796); goto B796 end;
  B796:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B798:
    D.ResultWord(91);
    D.ResultWord(50);
    PC := 803;
    D.Enter(4,D.Frame^);
    Exit;
  B803:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B806, B823, B829, B831, B838, B839, B841, B843, B849, B851, B856, B857, B859, B861, B865, B881, B885, B887, B890, B902, B906, B908;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      806: goto B806;
      823: goto B823;
      829: goto B829;
      831: goto B831;
      838: goto B838;
      839: goto B839;
      841: goto B841;
      843: goto B843;
      849: goto B849;
      851: goto B851;
      856: goto B856;
      857: goto B857;
      859: goto B859;
      861: goto B861;
      865: goto B865;
      881: goto B881;
      885: goto B885;
      887: goto B887;
      890: goto B890;
      902: goto B902;
      906: goto B906;
      908: goto B908;
    else D.Trap('invalid continuation') end;
  B806:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(14)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    if (v4<0) or (v4>1) then D.Trap('range');
    v5 := D.Check(Int64(v3)+Int64(v4)*11);
    D.Words[D.Check(D.Frame^+8)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    v9 := Ord(v6 >= v8);
    if v9=0 then begin D.Step(829); goto B829 end else begin D.Step(823); goto B823 end;
  B823:
    D.ResultWord(-2147481599);
    D.ReturnFrame();
    Exit;
  B829:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 831;
    D.Enter(5,D.Frame^);
    Exit;
  B831:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v3 = v4);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(839); goto B839 end end else begin D.Step(838); goto B838 end;
  B838:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    begin D.Step(839); goto B839 end;
  B839:
    v1 := D.Argument();
    if v1=0 then begin D.Step(843); goto B843 end else begin D.Step(841); goto B841 end;
  B841:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B843:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(861); goto B861 end else begin D.Step(849); goto B849 end;
  B849:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 851;
    D.Enter(7,D.Frame^);
    Exit;
  B851:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2=0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(857); goto B857 end end else begin D.Step(856); goto B856 end;
  B856:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    begin D.Step(857); goto B857 end;
  B857:
    v1 := D.Argument();
    if v1=0 then begin D.Step(861); goto B861 end else begin D.Step(859); goto B859 end;
  B859:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B861:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    if v2=0 then begin D.Step(890); goto B890 end else begin D.Step(865); goto B865 end;
  B865:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := LongInt(Int64(v3) + (v3));
    D.Words[D.Check(Int64(v1)+0)] := v4;
    v5 := D.Words[D.Global(7)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := LongInt(Int64(v6) + (v6));
    D.Words[D.Check(Int64(v5)+0)] := v7;
    D.ResultWord(24);
    D.ResultWord(100);
    PC := 881;
    D.Enter(4,D.Frame^);
    Exit;
  B881:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    if v1=0 then begin D.Step(887); goto B887 end else begin D.Step(885); goto B885 end;
  B885:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B887:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+7)] := v2;
    begin D.Step(890); goto B890 end;
  B890:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Global(7)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    D.ResultWord(28);
    D.ResultWord(100);
    PC := 902;
    D.Enter(4,D.Frame^);
    Exit;
  B902:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    if v1=0 then begin D.Step(908); goto B908 end else begin D.Step(906); goto B906 end;
  B906:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B908:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+7)] := v2;
    v3 := D.Words[D.Global(5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B916;
  begin
    case PC of
      916: goto B916;
    else D.Trap('invalid continuation') end;
  B916:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B917;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      917: goto B917;
    else D.Trap('invalid continuation') end;
  B917:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    if Cardinal(v3)>31 then D.Trap('set element');
    v4 := LongInt(Cardinal(1) shl v3);
    D.Words[D.Check(Int64(v1)+0)] := v4;
    v5 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v5)+0)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B926, B952, B954, B964, B969, B971, B978, B979, B982, B986, B988, B999, B1004, B1006, B1016, B1017, B1020, B1032, B1034, B1044, B1049, B1051, B1058, B1059, B1061, B1069, B1071, B1082, B1087, B1089, B1096, B1097, B1100, B1104, B1113, B1116;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      926: goto B926;
      952: goto B952;
      954: goto B954;
      964: goto B964;
      969: goto B969;
      971: goto B971;
      978: goto B978;
      979: goto B979;
      982: goto B982;
      986: goto B986;
      988: goto B988;
      999: goto B999;
      1004: goto B1004;
      1006: goto B1006;
      1016: goto B1016;
      1017: goto B1017;
      1020: goto B1020;
      1032: goto B1032;
      1034: goto B1034;
      1044: goto B1044;
      1049: goto B1049;
      1051: goto B1051;
      1058: goto B1058;
      1059: goto B1059;
      1061: goto B1061;
      1069: goto B1069;
      1071: goto B1071;
      1082: goto B1082;
      1087: goto B1087;
      1089: goto B1089;
      1096: goto B1096;
      1097: goto B1097;
      1100: goto B1100;
      1104: goto B1104;
      1113: goto B1113;
      1116: goto B1116;
    else D.Trap('invalid continuation') end;
  B926:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v2)+0)] := 16;
    v3 := D.Words[D.Global(4)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    if Cardinal(v4)>31 then D.Trap('set element');
    v5 := LongInt(Cardinal(1) shl v4);
    v6 := 16 or (v5);
    D.Words[D.Check(Int64(v3)+0)] := v6;
    v7 := D.Words[D.Global(4)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    if Cardinal(v8)>31 then D.Trap('set element');
    v9 := LongInt(Cardinal(1) shl v8);
    v10 := 24 or (v9);
    D.Words[D.Check(Int64(v7)+0)] := v10;
    v11 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v11)+0)] := 208;
    PC := 952;
    D.Enter(11,D.Frame^);
    Exit;
  B952:
    D.Words[D.Check(D.Frame^+5)] := 0;
    begin D.Step(954); goto B954 end;
  B954:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(3)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := v3 and (1);
    v5 := Ord(v4=0);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(969); goto B969 end end else begin D.Step(964); goto B964 end;
  B964:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 > 50000);
    D.ResultWord(v2);
    begin D.Step(969); goto B969 end;
  B969:
    v1 := D.Argument();
    if v1=0 then begin D.Step(954); goto B954 end else begin D.Step(971); goto B971 end;
  B971:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 > 50000);
    if v2=0 then begin D.Step(982); goto B982 end else begin D.Step(978); goto B978 end;
  B978:
    PC := 979;
    D.Enter(12,D.Frame^);
    Exit;
  B979:
    D.ResultWord(40);
    D.ReturnFrame();
    Exit;
  B982:
    v1 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v1)+0)] := 8;
    PC := 986;
    D.Enter(11,D.Frame^);
    Exit;
  B986:
    D.Words[D.Check(D.Frame^+5)] := 0;
    begin D.Step(988); goto B988 end;
  B988:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(3)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := v3 and (5);
    v5 := Ord(v4 = 4);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(1004); goto B1004 end end else begin D.Step(999); goto B999 end;
  B999:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 > 50000);
    D.ResultWord(v2);
    begin D.Step(1004); goto B1004 end;
  B1004:
    v1 := D.Argument();
    if v1=0 then begin D.Step(988); goto B988 end else begin D.Step(1006); goto B1006 end;
  B1006:
    v1 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v2 > 50000);
    if v3=0 then begin D.Step(1020); goto B1020 end else begin D.Step(1016); goto B1016 end;
  B1016:
    PC := 1017;
    D.Enter(12,D.Frame^);
    Exit;
  B1017:
    D.ResultWord(40);
    D.ReturnFrame();
    Exit;
  B1020:
    v1 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Global(7)];
    D.Words[D.Check(Int64(v2)+0)] := 79;
    v3 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v3)+0)] := 24;
    PC := 1032;
    D.Enter(11,D.Frame^);
    Exit;
  B1032:
    D.Words[D.Check(D.Frame^+5)] := 0;
    begin D.Step(1034); goto B1034 end;
  B1034:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(3)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := v3 and (1);
    v5 := Ord(v4=0);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(1049); goto B1049 end end else begin D.Step(1044); goto B1044 end;
  B1044:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 > 50000);
    D.ResultWord(v2);
    begin D.Step(1049); goto B1049 end;
  B1049:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1034); goto B1034 end else begin D.Step(1051); goto B1051 end;
  B1051:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 > 50000);
    if v2=0 then begin D.Step(1061); goto B1061 end else begin D.Step(1058); goto B1058 end;
  B1058:
    PC := 1059;
    D.Enter(12,D.Frame^);
    Exit;
  B1059:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1061:
    v1 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v1)+0)] := 79;
    v2 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v2)+0)] := 8;
    PC := 1069;
    D.Enter(11,D.Frame^);
    Exit;
  B1069:
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(1071); goto B1071 end;
  B1071:
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(3)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := v3 and (5);
    v5 := Ord(v4 = 4);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(1087); goto B1087 end end else begin D.Step(1082); goto B1082 end;
  B1082:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 > 50000);
    D.ResultWord(v2);
    begin D.Step(1087); goto B1087 end;
  B1087:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1071); goto B1071 end else begin D.Step(1089); goto B1089 end;
  B1089:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 > 50000);
    if v2=0 then begin D.Step(1100); goto B1100 end else begin D.Step(1096); goto B1096 end;
  B1096:
    PC := 1097;
    D.Enter(12,D.Frame^);
    Exit;
  B1097:
    D.ResultWord(40);
    D.ReturnFrame();
    Exit;
  B1100:
    v1 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    PC := 1104;
    D.Enter(12,D.Frame^);
    Exit;
  B1104:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v2) * (3));
    v4 := SarLongInt(v3,2 and 31);
    v5 := Ord(v1 < v4);
    if v5=0 then begin D.Step(1116); goto B1116 end else begin D.Step(1113); goto B1113 end;
  B1113:
    D.ResultWord(40);
    D.ReturnFrame();
    Exit;
  B1116:
    D.ResultWord(80);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B1119;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      1119: goto B1119;
    else D.Trap('invalid continuation') end;
  B1119:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(8)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(Int64(v3)+8)] := 133;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v4)+2)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := SarLongInt(v7,8 and 31);
    D.Words[D.Check(Int64(v6)+2)] := v8;
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v9)+3)] := v10;
    v11 := D.Words[D.Check(D.Frame^+6)];
    v12 := D.Words[D.Check(D.Frame^+4)];
    v13 := SarLongInt(v12,8 and 31);
    v14 := D.Check(Int64(v13)+64);
    D.Words[D.Check(Int64(v11)+3)] := v14;
    v15 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v15)+8)] := 135;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B1152;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      1152: goto B1152;
    else D.Trap('invalid continuation') end;
  B1152:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(8)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(Int64(v3)+8)] := 133;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v4)+2)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := SarLongInt(v7,8 and 31);
    D.Words[D.Check(Int64(v6)+2)] := v8;
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v9)+3)] := v10;
    v11 := D.Words[D.Check(D.Frame^+6)];
    v12 := D.Words[D.Check(D.Frame^+4)];
    v13 := SarLongInt(v12,8 and 31);
    v14 := D.Check(Int64(v13)+128);
    D.Words[D.Check(Int64(v11)+3)] := v14;
    v15 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v15)+8)] := 135;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B1185;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1185: goto B1185;
    else D.Trap('invalid continuation') end;
  B1185:
    D.Reserve(1);
    v1 := D.Words[D.Global(8)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(Int64(v1)+8)] := 134;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+0)] := 0;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+0)] := 0;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+1)] := 0;
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v5)+1)] := 148;
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v6)+8)] := 135;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B1211;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1211: goto B1211;
    else D.Trap('invalid continuation') end;
  B1211:
    D.Reserve(1);
    v1 := D.Words[D.Global(8)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(Int64(v1)+8)] := 134;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+0)] := 0;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+0)] := 0;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+1)] := 0;
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v5)+1)] := 84;
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v6)+8)] := 135;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B1237;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      1237: goto B1237;
    else D.Trap('invalid continuation') end;
  B1237:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(8)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(Int64(v2)+8)] := 134;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+0)] := 0;
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v4)+0)] := 0;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := v6 and (255);
    D.Words[D.Check(Int64(v5)+1)] := v7;
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := SarLongInt(v9,8 and 31);
    v11 := LongInt(Int64(128) + (v10));
    D.Words[D.Check(Int64(v8)+1)] := v11;
    v12 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v12)+8)] := 135;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B1271, B1329, B1335, B1336, B1340, B1354, B1366, B1375, B1379, B1383, B1389, B1404, B1410, B1414, B1419, B1428, B1432, B1440, B1447, B1477, B1485, B1492, B1499, B1502, B1512, B1520, B1533, B1534, B1545, B1556, B1558, B1562;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39: LongInt;
  begin
    case PC of
      1271: goto B1271;
      1329: goto B1329;
      1335: goto B1335;
      1336: goto B1336;
      1340: goto B1340;
      1354: goto B1354;
      1366: goto B1366;
      1375: goto B1375;
      1379: goto B1379;
      1383: goto B1383;
      1389: goto B1389;
      1404: goto B1404;
      1410: goto B1410;
      1414: goto B1414;
      1419: goto B1419;
      1428: goto B1428;
      1432: goto B1432;
      1440: goto B1440;
      1447: goto B1447;
      1477: goto B1477;
      1485: goto B1485;
      1492: goto B1492;
      1499: goto B1499;
      1502: goto B1502;
      1512: goto B1512;
      1520: goto B1520;
      1533: goto B1533;
      1534: goto B1534;
      1545: goto B1545;
      1556: goto B1556;
      1558: goto B1558;
      1562: goto B1562;
    else D.Trap('invalid continuation') end;
  B1271:
    D.Reserve(12);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(14)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    if (v4<0) or (v4>1) then D.Trap('range');
    v5 := D.Check(Int64(v2)+Int64(v4)*11);
    D.Words[D.Check(D.Frame^+15)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+3)];
    v8 := D.Words[D.Check(D.Frame^+15)];
    v9 := D.Words[D.Check(Int64(v8)+5)];
    v10 := LongInt(Int64(v7) + (v9));
    D.Words[D.Check(D.Frame^+11)] := v10;
    v11 := D.Words[D.Check(D.Frame^+15)];
    v12 := D.Words[D.Check(Int64(v11)+2)];
    v13 := D.Words[D.Check(D.Frame^+15)];
    v14 := D.Words[D.Check(Int64(v13)+1)];
    v15 := LongInt(Int64(v12) - (v14));
    v16 := LongInt(Int64(v15) + (1));
    D.Words[D.Check(D.Frame^+14)] := v16;
    v17 := D.Words[D.Check(D.Frame^+11)];
    v18 := D.Words[D.Check(D.Frame^+14)];
    if v18=0 then D.Trap('division by zero');
    v19 := KronosDivide(v17,v18,kdDiv);
    D.Words[D.Check(D.Frame^+9)] := v19;
    v20 := D.Words[D.Check(D.Frame^+11)];
    v21 := D.Words[D.Check(D.Frame^+14)];
    if v21=0 then D.Trap('division by zero');
    v22 := KronosDivide(v20,v21,kdMod);
    D.Words[D.Check(D.Frame^+11)] := v22;
    v23 := D.Words[D.Check(D.Frame^+9)];
    v24 := D.Words[D.Check(D.Frame^+15)];
    v25 := D.Words[D.Check(Int64(v24)+4)];
    if v25=0 then D.Trap('division by zero');
    v26 := KronosDivide(v23,v25,kdMod);
    D.Words[D.Check(D.Frame^+12)] := v26;
    v27 := D.Words[D.Check(D.Frame^+9)];
    v28 := D.Words[D.Check(D.Frame^+15)];
    v29 := D.Words[D.Check(Int64(v28)+4)];
    if v29=0 then D.Trap('division by zero');
    v30 := KronosDivide(v27,v29,kdDiv);
    D.Words[D.Check(D.Frame^+9)] := v30;
    v31 := D.Words[D.Check(D.Frame^+4)];
    v32 := D.Words[D.Check(Int64(v31)+4)];
    D.Words[D.Check(D.Frame^+10)] := v32;
    v33 := D.Words[D.Check(D.Frame^+4)];
    v34 := D.Words[D.Check(Int64(v33)+6)];
    D.Words[D.Check(D.Frame^+7)] := v34;
    v35 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v35)+6)] := 0;
    v36 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v36);
    D.SaveValues();
    v37 := D.Words[D.Check(D.Frame^+4)];
    v38 := D.Words[D.Check(Int64(v37)+1)];
    v39 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v38);
    D.ResultWord(v39);
    PC := 1329;
    D.Enter(9,D.Frame^);
    Exit;
  B1329:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+2)] := v2;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    if v5=0 then begin D.Step(1336); goto B1336 end else begin D.Step(1335); goto B1335 end;
  B1335:
    D.ReturnFrame();
    Exit;
  B1336:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1354); goto B1354 end else begin D.Step(1340); goto B1340 end;
  B1340:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    if Cardinal(v3)>31 then D.Trap('set element');
    v4 := LongInt(Cardinal(1) shl v3);
    v5 := 152 or (v4);
    D.Words[D.Check(Int64(v1)+0)] := v5;
    D.Words[D.Global(16)] := 128;
    begin D.Step(1366); goto B1366 end;
  B1354:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    if Cardinal(v3)>31 then D.Trap('set element');
    v4 := LongInt(Cardinal(1) shl v3);
    v5 := 156 or (v4);
    D.Words[D.Check(Int64(v1)+0)] := v5;
    D.Words[D.Global(16)] := 136;
    begin D.Step(1366); goto B1366 end;
  B1366:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+13)] := v1;
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := LongInt(Int64(v2) - (v3));
    v5 := Ord(v1 > v4);
    if v5=0 then begin D.Step(1379); goto B1379 end else begin D.Step(1375); goto B1375 end;
  B1375:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := LongInt(Int64(v1) - (v2));
    D.Words[D.Check(D.Frame^+13)] := v3;
    begin D.Step(1379); goto B1379 end;
  B1379:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.Words[D.Global(15)] := v1;
    PC := 1383;
    D.Enter(16,D.Frame^);
    Exit;
  B1383:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+15)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(RolDWord(Cardinal(v1),v3 and 31));
    D.ResultWord(0);
    D.ResultWord(v4);
    PC := 1389;
    D.Enter(14,D.Frame^);
    Exit;
  B1389:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := LongInt(Int64(v2) + (v4));
    D.Words[D.Check(Int64(v1)+0)] := v5;
    v6 := D.Words[D.Global(12)];
    D.Words[D.Check(Int64(v6)+2)] := 0;
    v7 := D.Words[D.Global(3)];
    v8 := D.Words[D.Global(16)];
    D.Words[D.Check(Int64(v7)+0)] := v8;
    v9 := D.Words[D.Check(D.Frame^+13)];
    D.Words[D.Check(D.Frame^+5)] := v9;
    begin D.Step(1404); goto B1404 end;
  B1404:
    v1 := D.Words[D.Global(12)];
    D.ResultWord(50);
    D.ResultWord(v1);
    PC := 1410;
    D.Invoke(D.Target(2),16);
    Exit;
  B1410:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    if v1=0 then begin D.Step(1440); goto B1440 end else begin D.Step(1414); goto B1414 end;
  B1414:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(1428); goto B1428 end else begin D.Step(1419); goto B1419 end;
  B1419:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := -2147483135;
    begin D.Step(1432); goto B1432 end;
  B1428:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := 134;
    begin D.Step(1432); goto B1432 end;
  B1432:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (6));
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v3) - (v4));
    Inc(D.Words[D.Check(v2)],v5);
    D.ReturnFrame();
    Exit;
  B1440:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+15)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := SarLongInt(v3,2 and 31);
    v5 := LongInt(Int64(v1) + (v4));
    D.Words[D.Check(D.Frame^+8)] := v5;
    begin D.Step(1447); goto B1447 end;
  B1447:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Global(2)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(Int64(v2)+0)];
    v5 := D.Words[D.Check(Int64(v2)+0)];
    v6 := D.Words[D.Check(Int64(v2)+0)];
    v7 := LongInt(RolDWord(Cardinal(v6),8 and 31));
    v8 := v5 or (v7);
    v9 := LongInt(RolDWord(Cardinal(v8),8 and 31));
    v10 := v4 or (v9);
    v11 := LongInt(RolDWord(Cardinal(v10),8 and 31));
    v12 := v3 or (v11);
    D.Words[D.Check(Int64(v1)+0)] := v12;
    v13 := D.Check(D.Frame^+10);
    Inc(D.Words[D.Check(v13)],1);
    v14 := D.Words[D.Check(D.Frame^+10)];
    v15 := D.Words[D.Check(D.Frame^+8)];
    v16 := Ord(v14 = v15);
    if v16=0 then begin D.Step(1447); goto B1447 end else begin D.Step(1477); goto B1477 end;
  B1477:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1404); goto B1404 end else begin D.Step(1485); goto B1485 end;
  B1485:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := v2 and (191);
    if v3=0 then begin D.Step(1502); goto B1502 end else begin D.Step(1492); goto B1492 end;
  B1492:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Global(16)];
    v3 := D.Words[D.Global(3)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 1499;
    D.Enter(3,D.Frame^);
    Exit;
  B1499:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+2)] := v2;
    D.ReturnFrame();
    Exit;
  B1502:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Check(D.Frame^+13)];
    v5 := LongInt(Int64(v3) + (v4));
    v6 := LongInt(Int64(v5) + (1));
    v7 := Ord(v2 <> v6);
    if v7=0 then begin D.Step(1520); goto B1520 end else begin D.Step(1512); goto B1512 end;
  B1512:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := -2139095039;
    D.ReturnFrame();
    Exit;
  B1520:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (6));
    v3 := D.Words[D.Check(D.Frame^+13)];
    Inc(D.Words[D.Check(v2)],v3);
    v4 := D.Check(D.Frame^+7);
    v5 := D.Words[D.Check(D.Frame^+13)];
    Dec(D.Words[D.Check(v4)],v5);
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := Ord(v6=0);
    if v7=0 then begin D.Step(1534); goto B1534 end else begin D.Step(1533); goto B1533 end;
  B1533:
    D.ReturnFrame();
    Exit;
  B1534:
    D.Words[D.Check(D.Frame^+11)] := 0;
    v1 := D.Check(D.Frame^+12);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := Ord(v2 = v4);
    if v5=0 then begin D.Step(1558); goto B1558 end else begin D.Step(1545); goto B1545 end;
  B1545:
    D.Words[D.Check(D.Frame^+12)] := 0;
    v1 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.SaveValues();
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1556;
    D.Enter(9,D.Frame^);
    Exit;
  B1556:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+2)] := v2;
    begin D.Step(1558); goto B1558 end;
  B1558:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    if v2=0 then begin D.Step(1336); goto B1336 end else begin D.Step(1562); goto B1562 end;
  B1562:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B1563, B1621, B1627, B1628, B1635, B1643, B1652, B1656, B1662, B1671, B1707, B1708, B1712, B1726, B1738, B1758, B1764, B1765, B1775, B1783, B1796, B1797, B1808, B1819, B1821, B1825;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39: LongInt;
  begin
    case PC of
      1563: goto B1563;
      1621: goto B1621;
      1627: goto B1627;
      1628: goto B1628;
      1635: goto B1635;
      1643: goto B1643;
      1652: goto B1652;
      1656: goto B1656;
      1662: goto B1662;
      1671: goto B1671;
      1707: goto B1707;
      1708: goto B1708;
      1712: goto B1712;
      1726: goto B1726;
      1738: goto B1738;
      1758: goto B1758;
      1764: goto B1764;
      1765: goto B1765;
      1775: goto B1775;
      1783: goto B1783;
      1796: goto B1796;
      1797: goto B1797;
      1808: goto B1808;
      1819: goto B1819;
      1821: goto B1821;
      1825: goto B1825;
    else D.Trap('invalid continuation') end;
  B1563:
    D.Reserve(10);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(14)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    if (v4<0) or (v4>1) then D.Trap('range');
    v5 := D.Check(Int64(v2)+Int64(v4)*11);
    D.Words[D.Check(D.Frame^+13)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+3)];
    v8 := D.Words[D.Check(D.Frame^+13)];
    v9 := D.Words[D.Check(Int64(v8)+5)];
    v10 := LongInt(Int64(v7) + (v9));
    D.Words[D.Check(D.Frame^+11)] := v10;
    v11 := D.Words[D.Check(D.Frame^+13)];
    v12 := D.Words[D.Check(Int64(v11)+2)];
    v13 := D.Words[D.Check(D.Frame^+13)];
    v14 := D.Words[D.Check(Int64(v13)+1)];
    v15 := LongInt(Int64(v12) - (v14));
    v16 := LongInt(Int64(v15) + (1));
    D.Words[D.Check(D.Frame^+12)] := v16;
    v17 := D.Words[D.Check(D.Frame^+11)];
    v18 := D.Words[D.Check(D.Frame^+12)];
    if v18=0 then D.Trap('division by zero');
    v19 := KronosDivide(v17,v18,kdDiv);
    D.Words[D.Check(D.Frame^+9)] := v19;
    v20 := D.Words[D.Check(D.Frame^+11)];
    v21 := D.Words[D.Check(D.Frame^+12)];
    if v21=0 then D.Trap('division by zero');
    v22 := KronosDivide(v20,v21,kdMod);
    D.Words[D.Check(D.Frame^+11)] := v22;
    v23 := D.Words[D.Check(D.Frame^+9)];
    v24 := D.Words[D.Check(D.Frame^+13)];
    v25 := D.Words[D.Check(Int64(v24)+4)];
    if v25=0 then D.Trap('division by zero');
    v26 := KronosDivide(v23,v25,kdMod);
    D.Words[D.Check(D.Frame^+10)] := v26;
    v27 := D.Words[D.Check(D.Frame^+9)];
    v28 := D.Words[D.Check(D.Frame^+13)];
    v29 := D.Words[D.Check(Int64(v28)+4)];
    if v29=0 then D.Trap('division by zero');
    v30 := KronosDivide(v27,v29,kdDiv);
    D.Words[D.Check(D.Frame^+9)] := v30;
    v31 := D.Words[D.Check(D.Frame^+4)];
    v32 := D.Words[D.Check(Int64(v31)+4)];
    D.Words[D.Check(D.Frame^+8)] := v32;
    v33 := D.Words[D.Check(D.Frame^+4)];
    v34 := D.Words[D.Check(Int64(v33)+6)];
    D.Words[D.Check(D.Frame^+7)] := v34;
    v35 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v35)+6)] := 0;
    v36 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v36);
    D.SaveValues();
    v37 := D.Words[D.Check(D.Frame^+4)];
    v38 := D.Words[D.Check(Int64(v37)+1)];
    v39 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v38);
    D.ResultWord(v39);
    PC := 1621;
    D.Enter(9,D.Frame^);
    Exit;
  B1621:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+2)] := v2;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    if v5=0 then begin D.Step(1628); goto B1628 end else begin D.Step(1627); goto B1627 end;
  B1627:
    D.ReturnFrame();
    Exit;
  B1628:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := v2 and (64);
    if v3=0 then begin D.Step(1643); goto B1643 end else begin D.Step(1635); goto B1635 end;
  B1635:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := -2147482623;
    D.ReturnFrame();
    Exit;
  B1643:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := LongInt(Int64(v2) - (v3));
    v5 := Ord(v1 > v4);
    if v5=0 then begin D.Step(1656); goto B1656 end else begin D.Step(1652); goto B1652 end;
  B1652:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := LongInt(Int64(v1) - (v2));
    D.Words[D.Check(D.Frame^+5)] := v3;
    begin D.Step(1656); goto B1656 end;
  B1656:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(RolDWord(Cardinal(v1),v3 and 31));
    D.ResultWord(0);
    D.ResultWord(v4);
    PC := 1662;
    D.Enter(13,D.Frame^);
    Exit;
  B1662:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v4) - (2));
    v6 := LongInt(RolDWord(Cardinal(v2),v5 and 31));
    v7 := LongInt(Int64(v1) + (v6));
    D.Words[D.Check(D.Frame^+6)] := v7;
    begin D.Step(1671); goto B1671 end;
  B1671:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(RolDWord(Cardinal(v2),8 and 31));
    v4 := LongInt(RolDWord(Cardinal(v2),16 and 31));
    v5 := LongInt(RorDWord(Cardinal(v2),8 and 31));
    v6 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v6)+0)] := v2;
    v7 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v7)+0)] := v5;
    v8 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v8)+0)] := v4;
    v9 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v9)+0)] := v3;
    v10 := D.Words[D.Check(D.Frame^+8)];
    v11 := LongInt(Int64(v10) + (1));
    D.Words[D.Check(D.Frame^+8)] := v11;
    v12 := D.Words[D.Check(D.Frame^+6)];
    v13 := Ord(v11 = v12);
    if v13=0 then begin D.Step(1671); goto B1671 end else begin D.Step(1707); goto B1707 end;
  B1707:
    PC := 1708;
    D.Enter(15,D.Frame^);
    Exit;
  B1708:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1726); goto B1726 end else begin D.Step(1712); goto B1712 end;
  B1712:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    if Cardinal(v3)>31 then D.Trap('set element');
    v4 := LongInt(Cardinal(1) shl v3);
    v5 := 152 or (v4);
    D.Words[D.Check(Int64(v1)+0)] := v5;
    D.Words[D.Global(16)] := 160;
    begin D.Step(1738); goto B1738 end;
  B1726:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    if Cardinal(v3)>31 then D.Trap('set element');
    v4 := LongInt(Cardinal(1) shl v3);
    v5 := 156 or (v4);
    D.Words[D.Check(Int64(v1)+0)] := v5;
    D.Words[D.Global(16)] := 168;
    begin D.Step(1738); goto B1738 end;
  B1738:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(15)] := v1;
    v2 := D.Words[D.Global(6)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Check(D.Frame^+13)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := LongInt(Int64(v3) + (v5));
    D.Words[D.Check(Int64(v2)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v7);
    D.SaveValues();
    v8 := D.Words[D.Global(16)];
    v9 := v8 or (4);
    v10 := v9 or (2);
    D.ResultWord(v10);
    D.ResultWord(500);
    PC := 1758;
    D.Enter(4,D.Frame^);
    Exit;
  B1758:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+2)] := v2;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    if v5=0 then begin D.Step(1765); goto B1765 end else begin D.Step(1764); goto B1764 end;
  B1764:
    D.ReturnFrame();
    Exit;
  B1765:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v3) + (v4));
    v6 := LongInt(Int64(v5) + (1));
    v7 := Ord(v2 <> v6);
    if v7=0 then begin D.Step(1783); goto B1783 end else begin D.Step(1775); goto B1775 end;
  B1775:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := -2139095039;
    D.ReturnFrame();
    Exit;
  B1783:
    v1 := D.Check(D.Frame^+7);
    v2 := D.Words[D.Check(D.Frame^+5)];
    Dec(D.Words[D.Check(v1)],v2);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) + (6));
    v5 := D.Words[D.Check(D.Frame^+5)];
    Inc(D.Words[D.Check(v4)],v5);
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := Ord(v6=0);
    if v7=0 then begin D.Step(1797); goto B1797 end else begin D.Step(1796); goto B1796 end;
  B1796:
    D.ReturnFrame();
    Exit;
  B1797:
    D.Words[D.Check(D.Frame^+11)] := 0;
    v1 := D.Check(D.Frame^+10);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := Ord(v2 = v4);
    if v5=0 then begin D.Step(1821); goto B1821 end else begin D.Step(1808); goto B1808 end;
  B1808:
    D.Words[D.Check(D.Frame^+10)] := 0;
    v1 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.SaveValues();
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1819;
    D.Enter(9,D.Frame^);
    Exit;
  B1819:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+2)] := v2;
    begin D.Step(1821); goto B1821 end;
  B1821:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    if v2=0 then begin D.Step(1643); goto B1643 end else begin D.Step(1825); goto B1825 end;
  B1825:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B1826, B1835, B1840, B1848, B1851, B1859, B1861, B1863, B1867, B1877, B1881, B1886, B1891, B1895, B1899, B1916;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      1826: goto B1826;
      1835: goto B1835;
      1840: goto B1840;
      1848: goto B1848;
      1851: goto B1851;
      1859: goto B1859;
      1861: goto B1861;
      1863: goto B1863;
      1867: goto B1867;
      1877: goto B1877;
      1881: goto B1881;
      1886: goto B1886;
      1891: goto B1891;
      1895: goto B1895;
      1899: goto B1899;
      1916: goto B1916;
    else D.Trap('invalid continuation') end;
  B1826:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(1840); goto B1840 end else begin D.Step(1835); goto B1835 end;
  B1835:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := 132;
    D.ReturnFrame();
    Exit;
  B1840:
    D.Words[D.Check(D.Frame^+5)] := 3;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    D.Words[D.Global(17)] := 1;
    begin D.Step(1848); goto B1848 end;
  B1848:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1851;
    D.Enter(18,D.Frame^);
    Exit;
  B1851:
    v1 := D.Check(D.Frame^+5);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3=0);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(1861); goto B1861 end end else begin D.Step(1859); goto B1859 end;
  B1859:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1=0);
    D.ResultWord(v2);
    begin D.Step(1861); goto B1861 end;
  B1861:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1867); goto B1867 end else begin D.Step(1863); goto B1863 end;
  B1863:
    D.Words[D.Global(13)] := 200;
    D.ReturnFrame();
    Exit;
  B1867:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = -2147483391);
    if v3=0 then begin D.Step(1881); goto B1881 end else begin D.Step(1877); goto B1877 end;
  B1877:
    D.Words[D.Global(13)] := 20;
    D.ReturnFrame();
    Exit;
  B1881:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := v1 and (1);
    if v2=0 then begin D.Step(1895); goto B1895 end else begin D.Step(1886); goto B1886 end;
  B1886:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.ResultWord(v3);
    PC := 1891;
    D.Enter(7,D.Frame^);
    Exit;
  B1891:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+2)] := v2;
    begin D.Step(1899); goto B1899 end;
  B1895:
    v1 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v1)+0)] := 208;
    begin D.Step(1899); goto B1899 end;
  B1899:
    v1 := D.Words[D.Global(14)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    if (v3<0) or (v3>1) then D.Trap('range');
    v4 := D.Check(Int64(v1)+Int64(v3)*11);
    v5 := -(1);
    D.Words[D.Check(Int64(v4)+7)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v6)+6)] := v7;
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := Ord(v8=0);
    if v9=0 then begin D.Step(1848); goto B1848 end else begin D.Step(1916); goto B1916 end;
  B1916:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B1917, B1928, B1931, B1939, B1941, B1943, B1947, B1957, B1961, B1966, B1971, B1975, B1979, B1996;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      1917: goto B1917;
      1928: goto B1928;
      1931: goto B1931;
      1939: goto B1939;
      1941: goto B1941;
      1943: goto B1943;
      1947: goto B1947;
      1957: goto B1957;
      1961: goto B1961;
      1966: goto B1966;
      1971: goto B1971;
      1975: goto B1975;
      1979: goto B1979;
      1996: goto B1996;
    else D.Trap('invalid continuation') end;
  B1917:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 3;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Global(17)] := 1;
    begin D.Step(1928); goto B1928 end;
  B1928:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1931;
    D.Enter(19,D.Frame^);
    Exit;
  B1931:
    v1 := D.Check(D.Frame^+5);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3=0);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(1941); goto B1941 end end else begin D.Step(1939); goto B1939 end;
  B1939:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1=0);
    D.ResultWord(v2);
    begin D.Step(1941); goto B1941 end;
  B1941:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1947); goto B1947 end else begin D.Step(1943); goto B1943 end;
  B1943:
    D.Words[D.Global(13)] := 200;
    D.ReturnFrame();
    Exit;
  B1947:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = -2147483391);
    if v3=0 then begin D.Step(1961); goto B1961 end else begin D.Step(1957); goto B1957 end;
  B1957:
    D.Words[D.Global(13)] := 20;
    D.ReturnFrame();
    Exit;
  B1961:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := v1 and (1);
    if v2=0 then begin D.Step(1975); goto B1975 end else begin D.Step(1966); goto B1966 end;
  B1966:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.ResultWord(v3);
    PC := 1971;
    D.Enter(7,D.Frame^);
    Exit;
  B1971:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+2)] := v2;
    begin D.Step(1979); goto B1979 end;
  B1975:
    v1 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v1)+0)] := 208;
    begin D.Step(1979); goto B1979 end;
  B1979:
    v1 := D.Words[D.Global(14)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    if (v3<0) or (v3>1) then D.Trap('range');
    v4 := D.Check(Int64(v1)+Int64(v3)*11);
    v5 := -(1);
    D.Words[D.Check(Int64(v4)+7)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v6)+6)] := v7;
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := Ord(v8=0);
    if v9=0 then begin D.Step(1928); goto B1928 end else begin D.Step(1996); goto B1996 end;
  B1996:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine23;
  label B1997, B2001, B2006, B2024;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      1997: goto B1997;
      2001: goto B2001;
      2006: goto B2006;
      2024: goto B2024;
    else D.Trap('invalid continuation') end;
  B1997:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(2001); goto B2001 end;
  B2001:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(2024); goto B2024 end else begin D.Step(2006); goto B2006 end;
  B2006:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+15)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+6)];
    if (v4<0) or (v4>v6) then D.Trap('range');
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.Bytes[D.ByteIndex(v2,v4)] := Byte(v7);
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := LongInt(Int64(v8) + (15));
    Inc(D.Words[D.Check(v9)],1);
    v10 := D.Check(D.Frame^+4);
    Dec(D.Words[D.Check(v10)],1);
    begin D.Step(2001); goto B2001 end;
  B2024:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine22;
  label B2025, B2068, B2079, B2085, B2090, B2096, B2101, B2106, B2112, B2117, B2131, B2135, B2140, B2145, B2159, B2163, B2167, B2172, B2178, B2182, B2187, B2192, B2199, B2204, B2209, B2219, B2228, B2229, B2236, B2241, B2244, B2249, B2263, B2267, B2272, B2286, B2290, B2294, B2299, B2304, B2308, B2313, B2320, B2325, B2330, B2340, B2349;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      2025: goto B2025;
      2068: goto B2068;
      2079: goto B2079;
      2085: goto B2085;
      2090: goto B2090;
      2096: goto B2096;
      2101: goto B2101;
      2106: goto B2106;
      2112: goto B2112;
      2117: goto B2117;
      2131: goto B2131;
      2135: goto B2135;
      2140: goto B2140;
      2145: goto B2145;
      2159: goto B2159;
      2163: goto B2163;
      2167: goto B2167;
      2172: goto B2172;
      2178: goto B2178;
      2182: goto B2182;
      2187: goto B2187;
      2192: goto B2192;
      2199: goto B2199;
      2204: goto B2204;
      2209: goto B2209;
      2219: goto B2219;
      2228: goto B2228;
      2229: goto B2229;
      2236: goto B2236;
      2241: goto B2241;
      2244: goto B2244;
      2249: goto B2249;
      2263: goto B2263;
      2267: goto B2267;
      2272: goto B2272;
      2286: goto B2286;
      2290: goto B2290;
      2294: goto B2294;
      2299: goto B2299;
      2304: goto B2304;
      2308: goto B2308;
      2313: goto B2313;
      2320: goto B2320;
      2325: goto B2325;
      2330: goto B2330;
      2340: goto B2340;
      2349: goto B2349;
    else D.Trap('invalid continuation') end;
  B2025:
    D.SaveValues();
    D.Reserve(9);
    D.Words[D.Global(17)] := 1;
    D.Words[D.Check(D.Frame^+15)] := 0;
    v1 := D.Words[D.Global(14)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>1) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*11);
    D.Words[D.Check(D.Frame^+17)] := v3;
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v4) - (7));
    D.Words[D.Check(D.Frame^+14)] := v5;
    v6 := D.Words[D.Check(D.Frame^+17)];
    v7 := D.Words[D.Check(Int64(v6)+2)];
    v8 := D.Words[D.Check(D.Frame^+17)];
    v9 := D.Words[D.Check(Int64(v8)+1)];
    v10 := LongInt(Int64(v7) - (v9));
    v11 := LongInt(Int64(v10) + (1));
    D.Words[D.Check(D.Frame^+16)] := v11;
    v12 := D.Words[D.Check(D.Frame^+17)];
    v13 := D.Words[D.Check(Int64(v12)+6)];
    v14 := LongInt(Int64(v11) * (v13));
    v15 := Ord(v14 > 3000);
    if v15=0 then begin D.Step(2229); goto B2229 end else begin D.Step(2068); goto B2068 end;
  B2068:
    D.Words[D.Check(D.Frame^+10)] := 32;
    D.Words[D.Check(D.Frame^+12)] := 32;
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := Ord(v1 = 2);
    if v2=0 then begin D.Step(2101); goto B2101 end else begin D.Step(2079); goto B2079 end;
  B2079:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := Ord(v1 = 8);
    if v2=0 then begin D.Step(2090); goto B2090 end else begin D.Step(2085); goto B2085 end;
  B2085:
    D.Words[D.Check(D.Frame^+10)] := 60;
    begin D.Step(2112); goto B2112 end;
  B2090:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := Ord(v1 = 10);
    if v2=0 then begin D.Step(2112); goto B2112 end else begin D.Step(2096); goto B2096 end;
  B2096:
    D.Words[D.Check(D.Frame^+12)] := 30;
    begin D.Step(2112); goto B2112 end;
  B2101:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := Ord(v1 = 3);
    if v2=0 then begin D.Step(2112); goto B2112 end else begin D.Step(2106); goto B2106 end;
  B2106:
    D.Words[D.Check(D.Frame^+10)] := 48;
    D.Words[D.Check(D.Frame^+12)] := 40;
    begin D.Step(2112); goto B2112 end;
  B2112:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(78);
    D.ResultWord(v1);
    PC := 2117;
    D.Enter(23,D.Frame^);
    Exit;
  B2117:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+13)] := v2;
    v3 := D.Words[D.Check(D.Frame^+17)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    D.Words[D.Check(D.Frame^+18)] := v4;
    v5 := Ord(v2 <= v4);
    if v5=0 then begin D.Step(2219); goto B2219 end else begin D.Step(2131); goto B2131 end;
  B2131:
    D.ResultWord(0);
    D.ResultWord(10);
    PC := 2135;
    D.Enter(23,D.Frame^);
    Exit;
  B2135:
    D.ResultWord(245);
    D.ResultWord(3);
    PC := 2140;
    D.Enter(23,D.Frame^);
    Exit;
  B2140:
    D.ResultWord(254);
    D.ResultWord(1);
    PC := 2145;
    D.Enter(23,D.Frame^);
    Exit;
  B2145:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := D.Words[D.Check(D.Frame^+17)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := LongInt(Int64(v2) - (v4));
    v6 := D.Words[D.Check(D.Frame^+4)];
    if (v5<0) or (v5>v6) then D.Trap('range');
    v7 := D.Words[D.Check(D.Frame^+15)];
    D.Words[D.Check(Int64(v1)+(v5))] := v7;
    D.ResultWord(0);
    D.ResultWord(2);
    PC := 2159;
    D.Enter(23,D.Frame^);
    Exit;
  B2159:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 2163;
    D.Enter(23,D.Frame^);
    Exit;
  B2163:
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 2167;
    D.Enter(23,D.Frame^);
    Exit;
  B2167:
    D.ResultWord(247);
    D.ResultWord(1);
    PC := 2172;
    D.Enter(23,D.Frame^);
    Exit;
  B2172:
    D.ResultWord(78);
    D.ResultWord(22);
    PC := 2178;
    D.Enter(23,D.Frame^);
    Exit;
  B2178:
    D.ResultWord(0);
    D.ResultWord(12);
    PC := 2182;
    D.Enter(23,D.Frame^);
    Exit;
  B2182:
    D.ResultWord(245);
    D.ResultWord(3);
    PC := 2187;
    D.Enter(23,D.Frame^);
    Exit;
  B2187:
    D.ResultWord(251);
    D.ResultWord(1);
    PC := 2192;
    D.Enter(23,D.Frame^);
    Exit;
  B2192:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.ResultWord(229);
    D.ResultWord(v2);
    PC := 2199;
    D.Enter(23,D.Frame^);
    Exit;
  B2199:
    D.ResultWord(247);
    D.ResultWord(1);
    PC := 2204;
    D.Enter(23,D.Frame^);
    Exit;
  B2204:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(78);
    D.ResultWord(v1);
    PC := 2209;
    D.Enter(23,D.Frame^);
    Exit;
  B2209:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+13)] := v2;
    v3 := D.Words[D.Check(D.Frame^+18)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2131); goto B2131 end else begin D.Step(2219); goto B2219 end;
  B2219:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := LongInt(Int64(v2) - (v3));
    D.ResultWord(78);
    D.ResultWord(v4);
    PC := 2228;
    D.Enter(23,D.Frame^);
    Exit;
  B2228:
    D.ReturnFrame();
    Exit;
  B2229:
    D.Words[D.Check(D.Frame^+12)] := 10;
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := Ord(v1 < 2);
    if v2=0 then begin D.Step(2241); goto B2241 end else begin D.Step(2236); goto B2236 end;
  B2236:
    D.Words[D.Check(D.Frame^+10)] := 40;
    begin D.Step(2244); goto B2244 end;
  B2241:
    D.Words[D.Check(D.Frame^+10)] := 20;
    begin D.Step(2244); goto B2244 end;
  B2244:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(255);
    D.ResultWord(v1);
    PC := 2249;
    D.Enter(23,D.Frame^);
    Exit;
  B2249:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+13)] := v2;
    v3 := D.Words[D.Check(D.Frame^+17)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    D.Words[D.Check(D.Frame^+18)] := v4;
    v5 := Ord(v2 <= v4);
    if v5=0 then begin D.Step(2340); goto B2340 end else begin D.Step(2263); goto B2263 end;
  B2263:
    D.ResultWord(0);
    D.ResultWord(6);
    PC := 2267;
    D.Enter(23,D.Frame^);
    Exit;
  B2267:
    D.ResultWord(254);
    D.ResultWord(1);
    PC := 2272;
    D.Enter(23,D.Frame^);
    Exit;
  B2272:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := D.Words[D.Check(D.Frame^+17)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := LongInt(Int64(v2) - (v4));
    v6 := D.Words[D.Check(D.Frame^+4)];
    if (v5<0) or (v5>v6) then D.Trap('range');
    v7 := D.Words[D.Check(D.Frame^+15)];
    D.Words[D.Check(Int64(v1)+(v5))] := v7;
    D.ResultWord(0);
    D.ResultWord(2);
    PC := 2286;
    D.Enter(23,D.Frame^);
    Exit;
  B2286:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 2290;
    D.Enter(23,D.Frame^);
    Exit;
  B2290:
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 2294;
    D.Enter(23,D.Frame^);
    Exit;
  B2294:
    D.ResultWord(247);
    D.ResultWord(1);
    PC := 2299;
    D.Enter(23,D.Frame^);
    Exit;
  B2299:
    D.ResultWord(255);
    D.ResultWord(11);
    PC := 2304;
    D.Enter(23,D.Frame^);
    Exit;
  B2304:
    D.ResultWord(0);
    D.ResultWord(6);
    PC := 2308;
    D.Enter(23,D.Frame^);
    Exit;
  B2308:
    D.ResultWord(251);
    D.ResultWord(1);
    PC := 2313;
    D.Enter(23,D.Frame^);
    Exit;
  B2313:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.ResultWord(229);
    D.ResultWord(v2);
    PC := 2320;
    D.Enter(23,D.Frame^);
    Exit;
  B2320:
    D.ResultWord(247);
    D.ResultWord(1);
    PC := 2325;
    D.Enter(23,D.Frame^);
    Exit;
  B2325:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(255);
    D.ResultWord(v1);
    PC := 2330;
    D.Enter(23,D.Frame^);
    Exit;
  B2330:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+13)] := v2;
    v3 := D.Words[D.Check(D.Frame^+18)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2263); goto B2263 end else begin D.Step(2340); goto B2340 end;
  B2340:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := LongInt(Int64(v2) - (v3));
    D.ResultWord(255);
    D.ResultWord(v4);
    PC := 2349;
    D.Enter(23,D.Frame^);
    Exit;
  B2349:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine24;
  label B2350, B2366, B2372, B2382, B2388, B2394, B2396, B2406, B2444, B2453, B2465, B2476, B2481, B2515, B2520, B2530, B2566, B2569, B2573, B2581, B2587, B2588, B2598, B2603, B2609, B2610, B2620, B2622, B2636, B2641, B2647, B2648, B2655, B2663, B2675, B2683, B2700, B2711, B2727, B2732, B2736, B2746, B2754, B2761;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23: LongInt;
  begin
    case PC of
      2350: goto B2350;
      2366: goto B2366;
      2372: goto B2372;
      2382: goto B2382;
      2388: goto B2388;
      2394: goto B2394;
      2396: goto B2396;
      2406: goto B2406;
      2444: goto B2444;
      2453: goto B2453;
      2465: goto B2465;
      2476: goto B2476;
      2481: goto B2481;
      2515: goto B2515;
      2520: goto B2520;
      2530: goto B2530;
      2566: goto B2566;
      2569: goto B2569;
      2573: goto B2573;
      2581: goto B2581;
      2587: goto B2587;
      2588: goto B2588;
      2598: goto B2598;
      2603: goto B2603;
      2609: goto B2609;
      2610: goto B2610;
      2620: goto B2620;
      2622: goto B2622;
      2636: goto B2636;
      2641: goto B2641;
      2647: goto B2647;
      2648: goto B2648;
      2655: goto B2655;
      2663: goto B2663;
      2675: goto B2675;
      2683: goto B2683;
      2700: goto B2700;
      2711: goto B2711;
      2727: goto B2727;
      2732: goto B2732;
      2736: goto B2736;
      2746: goto B2746;
      2754: goto B2754;
      2761: goto B2761;
    else D.Trap('invalid continuation') end;
  B2350:
    D.Reserve(13);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    v2 := -(1);
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := Ord(v4 < 0);
    if v5=0 then begin D.Step(2382); goto B2382 end else begin D.Step(2366); goto B2366 end;
  B2366:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(2382); goto B2382 end else begin D.Step(2372); goto B2372 end;
  B2372:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+6)] := 16384;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+2)] := 129;
    D.ReturnFrame();
    Exit;
  B2382:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(2394); goto B2394 end end else begin D.Step(2388); goto B2388 end;
  B2388:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 < 12416);
    D.ResultWord(v3);
    begin D.Step(2394); goto B2394 end;
  B2394:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2406); goto B2406 end else begin D.Step(2396); goto B2396 end;
  B2396:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+6)] := 16384;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+2)] := 132;
    D.ReturnFrame();
    Exit;
  B2406:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(Int64(v2)+0)] := 1145467767;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+4)];
    v8 := D.Check(Int64(v7)+32);
    v9 := LongInt(Int64(v8) + (1));
    D.Words[D.Check(D.Frame^+10)] := v9;
    D.Words[D.Check(D.Frame^+11)] := 12287;
    v10 := D.Words[D.Global(14)];
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := D.Words[D.Check(Int64(v11)+1)];
    if (v12<0) or (v12>1) then D.Trap('range');
    v13 := D.Check(Int64(v10)+Int64(v12)*11);
    D.Words[D.Check(D.Frame^+15)] := v13;
    v14 := D.Words[D.Check(D.Frame^+4)];
    v15 := D.Words[D.Check(Int64(v14)+3)];
    v16 := Ord(v15 < 0);
    if v16=0 then begin D.Step(2465); goto B2465 end else begin D.Step(2444); goto B2444 end;
  B2444:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(31);
    PC := 2453;
    D.Enter(22,D.Frame^);
    Exit;
  B2453:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(Int64(v2)+0)] := 1145467767;
    D.Words[D.Global(18)] := 1;
    D.ReturnFrame();
    Exit;
  B2465:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 <> 1145467767);
    if v4=0 then begin D.Step(2481); goto B2481 end else begin D.Step(2476); goto B2476 end;
  B2476:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := 132;
    D.ReturnFrame();
    Exit;
  B2481:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := LongInt(Int64(v2) + (v4));
    D.Words[D.Check(Int64(v1)+3)] := v5;
    v6 := D.Words[D.Check(D.Frame^+15)];
    v7 := D.Words[D.Check(Int64(v6)+2)];
    v8 := D.Words[D.Check(D.Frame^+15)];
    v9 := D.Words[D.Check(Int64(v8)+1)];
    v10 := LongInt(Int64(v7) - (v9));
    v11 := LongInt(Int64(v10) + (1));
    D.Words[D.Check(D.Frame^+12)] := v11;
    v12 := D.Words[D.Check(D.Frame^+4)];
    v13 := D.Words[D.Check(Int64(v12)+3)];
    v14 := D.Words[D.Check(D.Frame^+12)];
    if v14=0 then D.Trap('division by zero');
    v15 := KronosDivide(v13,v14,kdDiv);
    D.Words[D.Check(D.Frame^+13)] := v15;
    v16 := D.Words[D.Check(D.Frame^+15)];
    v17 := D.Words[D.Check(Int64(v16)+4)];
    if v17=0 then D.Trap('division by zero');
    v18 := KronosDivide(v15,v17,kdMod);
    D.Words[D.Check(D.Frame^+14)] := v18;
    v19 := D.Words[D.Check(D.Frame^+13)];
    v20 := D.Words[D.Check(D.Frame^+15)];
    v21 := D.Words[D.Check(Int64(v20)+4)];
    if v21=0 then D.Trap('division by zero');
    v22 := KronosDivide(v19,v21,kdDiv);
    D.Words[D.Check(D.Frame^+13)] := v22;
    v23 := D.Words[D.Global(17)];
    if v23=0 then begin D.Step(2569); goto B2569 end else begin D.Step(2515); goto B2515 end;
  B2515:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(0);
    D.ResultWord(v2);
    PC := 2520;
    D.Enter(13,D.Frame^);
    Exit;
  B2520:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := LongInt(Int64(v2) + (4));
    v4 := SarLongInt(v3,2 and 31);
    v5 := LongInt(Int64(v1) + (v4));
    D.Words[D.Check(D.Frame^+8)] := v5;
    begin D.Step(2530); goto B2530 end;
  B2530:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(RolDWord(Cardinal(v2),8 and 31));
    v4 := LongInt(RolDWord(Cardinal(v2),16 and 31));
    v5 := LongInt(RorDWord(Cardinal(v2),8 and 31));
    v6 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v6)+0)] := v2;
    v7 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v7)+0)] := v5;
    v8 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v8)+0)] := v4;
    v9 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v9)+0)] := v3;
    v10 := D.Words[D.Check(D.Frame^+7)];
    v11 := LongInt(Int64(v10) + (1));
    D.Words[D.Check(D.Frame^+7)] := v11;
    v12 := D.Words[D.Check(D.Frame^+8)];
    v13 := Ord(v11 = v12);
    if v13=0 then begin D.Step(2530); goto B2530 end else begin D.Step(2566); goto B2566 end;
  B2566:
    D.Words[D.Global(17)] := 0;
    begin D.Step(2569); goto B2569 end;
  B2569:
    v1 := D.Words[D.Global(18)];
    if v1=0 then begin D.Step(2622); goto B2622 end else begin D.Step(2573); goto B2573 end;
  B2573:
    D.Words[D.Global(18)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.ResultWord(v3);
    PC := 2581;
    D.Enter(7,D.Frame^);
    Exit;
  B2581:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+2)] := v2;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    if v5=0 then begin D.Step(2588); goto B2588 end else begin D.Step(2587); goto B2587 end;
  B2587:
    D.ReturnFrame();
    Exit;
  B2588:
    D.Words[D.Check(D.Frame^+5)] := 1;
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.Words[D.Check(D.Frame^+16)] := v1;
    v2 := Ord(v1 >= 1);
    if v2=0 then begin D.Step(2648); goto B2648 end else begin D.Step(2598); goto B2598 end;
  B2598:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.ResultWord(v3);
    PC := 2603;
    D.Enter(8,D.Frame^);
    Exit;
  B2603:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+2)] := v2;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    if v5=0 then begin D.Step(2610); goto B2610 end else begin D.Step(2609); goto B2609 end;
  B2609:
    D.ReturnFrame();
    Exit;
  B2610:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2598); goto B2598 end else begin D.Step(2620); goto B2620 end;
  B2620:
    begin D.Step(2648); goto B2648 end;
  B2622:
    v1 := D.Words[D.Global(14)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    if (v3<0) or (v3>1) then D.Trap('range');
    v4 := D.Check(Int64(v1)+Int64(v3)*11);
    v5 := D.Words[D.Check(Int64(v4)+7)];
    v6 := D.Words[D.Check(D.Frame^+13)];
    v7 := LongInt(Int64(v6) - (1));
    v8 := Ord(v5 = v7);
    if v8=0 then begin D.Step(2648); goto B2648 end else begin D.Step(2636); goto B2636 end;
  B2636:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.ResultWord(v3);
    PC := 2641;
    D.Enter(8,D.Frame^);
    Exit;
  B2641:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+2)] := v2;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    if v5=0 then begin D.Step(2648); goto B2648 end else begin D.Step(2647); goto B2647 end;
  B2647:
    D.ReturnFrame();
    Exit;
  B2648:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := 64 and (v2);
    if v3=0 then begin D.Step(2663); goto B2663 end else begin D.Step(2655); goto B2655 end;
  B2655:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := -2147482623;
    D.ReturnFrame();
    Exit;
  B2663:
    v1 := D.Words[D.Global(14)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    if (v3<0) or (v3>1) then D.Trap('range');
    v4 := D.Check(Int64(v1)+Int64(v3)*11);
    v5 := D.Words[D.Check(Int64(v4)+7)];
    v6 := D.Words[D.Check(D.Frame^+13)];
    v7 := Ord(v5 <> v6);
    if v7=0 then begin D.Step(2683); goto B2683 end else begin D.Step(2675); goto B2675 end;
  B2675:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := -2147352575;
    D.ReturnFrame();
    Exit;
  B2683:
    D.Words[D.Global(15)] := 0;
    D.Words[D.Global(16)] := 0;
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    D.Words[D.Check(D.Frame^+16)] := v4;
    v5 := Ord(v2 <= v4);
    if v5=0 then begin D.Step(2727); goto B2727 end else begin D.Step(2700); goto B2700 end;
  B2700:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := LongInt(Int64(v2) - (v4));
    if (v5<0) or (v5>31) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v1)+(v5))];
    D.ResultWord(v6);
    D.ResultWord(2);
    PC := 2711;
    D.Enter(13,D.Frame^);
    Exit;
  B2711:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Global(2)];
    v4 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := LongInt(Int64(v5) + (1));
    D.Words[D.Check(D.Frame^+9)] := v6;
    v7 := D.Words[D.Check(D.Frame^+16)];
    v8 := Ord(v6 > v7);
    if v8=0 then begin D.Step(2700); goto B2700 end else begin D.Step(2727); goto B2727 end;
  B2727:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v2);
    PC := 2732;
    D.Enter(17,D.Frame^);
    Exit;
  B2732:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2746); goto B2746 end else begin D.Step(2736); goto B2736 end;
  B2736:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    if Cardinal(v3)>31 then D.Trap('set element');
    v4 := LongInt(Cardinal(1) shl v3);
    v5 := v4 or (152);
    D.Words[D.Check(Int64(v1)+0)] := v5;
    begin D.Step(2754); goto B2754 end;
  B2746:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    if Cardinal(v3)>31 then D.Trap('set element');
    v4 := LongInt(Cardinal(1) shl v3);
    v5 := v4 or (156);
    D.Words[D.Check(Int64(v1)+0)] := v5;
    begin D.Step(2754); goto B2754 end;
  B2754:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.SaveValues();
    D.ResultWord(244);
    D.ResultWord(100);
    PC := 2761;
    D.Enter(4,D.Frame^);
    Exit;
  B2761:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+2)] := v2;
    D.Words[D.Global(13)] := 200;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine25;
  label B2767;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40, v41: LongInt;
  begin
    case PC of
      2767: goto B2767;
    else D.Trap('invalid continuation') end;
  B2767:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(14)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    if (v4<0) or (v4>1) then D.Trap('range');
    v5 := D.Check(Int64(v2)+Int64(v4)*11);
    D.Words[D.Check(D.Frame^+5)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v6)+3)] := 19;
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    D.Words[D.Check(Int64(v7)+5)] := v9;
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Words[D.Check(Int64(v11)+0)];
    v13 := LongInt(RolDWord(Cardinal(1),v12 and 31));
    D.Words[D.Check(Int64(v10)+6)] := v13;
    v14 := D.Words[D.Check(D.Frame^+4)];
    v15 := D.Words[D.Check(D.Frame^+5)];
    v16 := D.Words[D.Check(Int64(v15)+1)];
    D.Words[D.Check(Int64(v14)+9)] := v16;
    v17 := D.Words[D.Check(D.Frame^+4)];
    v18 := D.Words[D.Check(D.Frame^+5)];
    v19 := D.Words[D.Check(Int64(v18)+2)];
    D.Words[D.Check(Int64(v17)+10)] := v19;
    v20 := D.Words[D.Check(D.Frame^+4)];
    v21 := D.Words[D.Check(D.Frame^+5)];
    v22 := D.Words[D.Check(Int64(v21)+3)];
    D.Words[D.Check(Int64(v20)+7)] := v22;
    v23 := D.Words[D.Check(D.Frame^+4)];
    v24 := D.Words[D.Check(D.Frame^+5)];
    v25 := D.Words[D.Check(Int64(v24)+4)];
    D.Words[D.Check(Int64(v23)+8)] := v25;
    v26 := D.Words[D.Check(D.Frame^+4)];
    v27 := D.Words[D.Check(D.Frame^+5)];
    v28 := D.Words[D.Check(Int64(v27)+5)];
    D.Words[D.Check(Int64(v26)+11)] := v28;
    v29 := D.Words[D.Check(D.Frame^+4)];
    v30 := D.Words[D.Check(D.Frame^+5)];
    v31 := D.Words[D.Check(Int64(v30)+4)];
    v32 := D.Words[D.Check(D.Frame^+5)];
    v33 := D.Words[D.Check(Int64(v32)+3)];
    v34 := LongInt(Int64(v31) * (v33));
    v35 := D.Words[D.Check(D.Frame^+5)];
    v36 := D.Words[D.Check(Int64(v35)+2)];
    v37 := D.Words[D.Check(D.Frame^+5)];
    v38 := D.Words[D.Check(Int64(v37)+1)];
    v39 := LongInt(Int64(v36) - (v38));
    v40 := LongInt(Int64(v39) + (1));
    v41 := LongInt(Int64(v34) * (v40));
    D.Words[D.Check(Int64(v29)+4)] := v41;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine26;
  label B2828, B2844, B2851, B2856, B2863, B2868, B2874, B2878, B2880, B2885, B2892, B2897, B2903, B2908, B2910, B2915, B2953, B2955;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25: LongInt;
  begin
    case PC of
      2828: goto B2828;
      2844: goto B2844;
      2851: goto B2851;
      2856: goto B2856;
      2863: goto B2863;
      2868: goto B2868;
      2874: goto B2874;
      2878: goto B2878;
      2880: goto B2880;
      2885: goto B2885;
      2892: goto B2892;
      2897: goto B2897;
      2903: goto B2903;
      2908: goto B2908;
      2910: goto B2910;
      2915: goto B2915;
      2953: goto B2953;
      2955: goto B2955;
    else D.Trap('invalid continuation') end;
  B2828:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(14)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    if (v4<0) or (v4>1) then D.Trap('range');
    v5 := D.Check(Int64(v2)+Int64(v4)*11);
    D.Words[D.Check(D.Frame^+5)] := v5;
    v6 := D.Words[D.Check(Int64(v5)+9)];
    v7 := Ord(v6=0);
    if v7=0 then begin D.Step(2856); goto B2856 end else begin D.Step(2844); goto B2844 end;
  B2844:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := Ord(v2 > 40);
    if v3=0 then begin D.Step(2856); goto B2856 end else begin D.Step(2851); goto B2851 end;
  B2851:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := 132;
    D.ReturnFrame();
    Exit;
  B2856:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(6) shr (v2 and 31)));
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(2868); goto B2868 end else begin D.Step(2863); goto B2863 end;
  B2863:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := 132;
    D.ReturnFrame();
    Exit;
  B2868:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 < 7);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(2878); goto B2878 end end else begin D.Step(2874); goto B2874 end;
  B2874:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 > 10);
    D.ResultWord(v3);
    begin D.Step(2878); goto B2878 end;
  B2878:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2885); goto B2885 end else begin D.Step(2880); goto B2880 end;
  B2880:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := 132;
    D.ReturnFrame();
    Exit;
  B2885:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    v3 := Ord(v2 > 255);
    if v3=0 then begin D.Step(2897); goto B2897 end else begin D.Step(2892); goto B2892 end;
  B2892:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := 132;
    D.ReturnFrame();
    Exit;
  B2897:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := Ord(v2 < 1);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(2908); goto B2908 end end else begin D.Step(2903); goto B2903 end;
  B2903:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := Ord(v2 > 255);
    D.ResultWord(v3);
    begin D.Step(2908); goto B2908 end;
  B2908:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2915); goto B2915 end else begin D.Step(2910); goto B2910 end;
  B2910:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := 132;
    D.ReturnFrame();
    Exit;
  B2915:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := LongInt(RolDWord(Cardinal(1),v6 and 31));
    D.Words[D.Check(Int64(v4)+6)] := v7;
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Check(Int64(v9)+9)];
    D.Words[D.Check(Int64(v8)+1)] := v10;
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Words[D.Check(D.Frame^+4)];
    v13 := D.Words[D.Check(Int64(v12)+10)];
    D.Words[D.Check(Int64(v11)+2)] := v13;
    v14 := D.Words[D.Check(D.Frame^+5)];
    v15 := D.Words[D.Check(D.Frame^+4)];
    v16 := D.Words[D.Check(Int64(v15)+7)];
    D.Words[D.Check(Int64(v14)+3)] := v16;
    v17 := D.Words[D.Check(D.Frame^+5)];
    v18 := D.Words[D.Check(D.Frame^+4)];
    v19 := D.Words[D.Check(Int64(v18)+8)];
    D.Words[D.Check(Int64(v17)+4)] := v19;
    v20 := D.Words[D.Check(D.Frame^+5)];
    v21 := D.Words[D.Check(D.Frame^+4)];
    v22 := D.Words[D.Check(Int64(v21)+11)];
    D.Words[D.Check(Int64(v20)+5)] := v22;
    v23 := D.Words[D.Check(D.Frame^+5)];
    v24 := D.Words[D.Check(Int64(v23)+3)];
    v25 := Ord(v24 <= 40);
    D.ResultWord(v23);
    if v25=0 then begin D.ResultWord(0); begin D.Step(2955); goto B2955 end end else begin D.Step(2953); goto B2953 end;
  B2953:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    D.ResultWord(v2);
    begin D.Step(2955); goto B2955 end;
  B2955:
    v1 := D.Argument();
    v2 := D.Argument();
    D.Words[D.Check(Int64(v2)+10)] := v1;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := -(1);
    D.Words[D.Check(Int64(v3)+7)] := v4;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine27;
  label B2961, B2984, B2991, B2994, B2998, B2999, B3007, B3015, B3021, B3023, B3024, B3031, B3076;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24: LongInt;
  begin
    case PC of
      2961: goto B2961;
      2984: goto B2984;
      2991: goto B2991;
      2994: goto B2994;
      2998: goto B2998;
      2999: goto B2999;
      3007: goto B3007;
      3015: goto B3015;
      3021: goto B3021;
      3023: goto B3023;
      3024: goto B3024;
      3031: goto B3031;
      3076: goto B3076;
    else D.Trap('invalid continuation') end;
  B2961:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(14);
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v5)+6)] := 1;
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v6)+3)] := 0;
    D.Words[D.Global(17)] := 1;
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v7);
    PC := 2984;
    D.Enter(18,D.Frame^);
    Exit;
  B2984:
    D.Words[D.Global(13)] := 200;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    if v2=0 then begin D.Step(2994); goto B2994 end else begin D.Step(2991); goto B2991 end;
  B2991:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2994;
    D.Enter(18,D.Frame^);
    Exit;
  B2994:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    if v2=0 then begin D.Step(2999); goto B2999 end else begin D.Step(2998); goto B2998 end;
  B2998:
    D.ReturnFrame();
    Exit;
  B2999:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Bytes[D.ByteIndex(v1,8)];
    v3 := Ord(v2 <> 88);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(3021); goto B3021 end end else begin D.Step(3007); goto B3007 end;
  B3007:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Bytes[D.ByteIndex(v1,9)];
    v3 := Ord(v2 <> 68);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(3021); goto B3021 end end else begin D.Step(3015); goto B3015 end;
  B3015:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Bytes[D.ByteIndex(v1,10)];
    v3 := Ord(v2 <> 48);
    D.ResultWord(v3);
    begin D.Step(3021); goto B3021 end;
  B3021:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3024); goto B3024 end else begin D.Step(3023); goto B3023 end;
  B3023:
    D.ReturnFrame();
    Exit;
  B3024:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v4);
    PC := 3031;
    D.Enter(25,D.Frame^);
    Exit;
  B3031:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+2)] := 0;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Bytes[D.ByteIndex(v3,12)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Bytes[D.ByteIndex(v5,13)];
    v7 := LongInt(Cardinal(v6) shl (8 and 31));
    v8 := LongInt(Int64(v4) + (v7));
    D.Words[D.Check(Int64(v2)+7)] := v8;
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := D.Bytes[D.ByteIndex(v10,14)];
    D.Words[D.Check(Int64(v9)+9)] := v11;
    v12 := D.Words[D.Check(D.Frame^+5)];
    v13 := D.Words[D.Check(D.Frame^+6)];
    v14 := D.Bytes[D.ByteIndex(v13,16)];
    D.Words[D.Check(Int64(v12)+8)] := v14;
    v15 := D.Words[D.Check(D.Frame^+5)];
    v16 := D.Words[D.Check(D.Frame^+6)];
    v17 := D.Bytes[D.ByteIndex(v16,15)];
    D.Words[D.Check(Int64(v15)+10)] := v17;
    v18 := D.Words[D.Check(D.Frame^+5)];
    v19 := D.Words[D.Check(D.Frame^+6)];
    v20 := D.Bytes[D.ByteIndex(v19,17)];
    D.Words[D.Check(Int64(v18)+5)] := v20;
    v21 := D.Words[D.Check(D.Frame^+5)];
    v22 := D.Words[D.Check(D.Frame^+6)];
    v23 := D.Bytes[D.ByteIndex(v22,18)];
    D.Words[D.Check(Int64(v21)+11)] := v23;
    v24 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v24);
    PC := 3076;
    D.Enter(26,D.Frame^);
    Exit;
  B3076:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.Words[D.Check(Int64(v1)+2)] := v3;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine28;
  label B3081, B3100, B3103, B3106, B3107, B3110, B3111, B3114, B3115, B3118, B3119, B3122, B3123, B3126, B3127, B3128, B3132;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      3081: goto B3081;
      3100: goto B3100;
      3103: goto B3103;
      3106: goto B3106;
      3107: goto B3107;
      3110: goto B3110;
      3111: goto B3111;
      3114: goto B3114;
      3115: goto B3115;
      3118: goto B3118;
      3119: goto B3119;
      3122: goto B3122;
      3123: goto B3123;
      3126: goto B3126;
      3127: goto B3127;
      3128: goto B3128;
      3132: goto B3132;
    else D.Trap('invalid continuation') end;
  B3081:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+2;
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+2)] := 0;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := LongInt(Int64(v5) - (3));
    v7 := Ord((v6>=0) and (v6<=11));
    D.ResultWord(v6);
    if v7=0 then begin D.Step(3127); goto B3127 end else begin D.Step(3100); goto B3100 end;
  B3100:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B3103:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 3106;
    D.Enter(20,D.Frame^);
    Exit;
  B3106:
    D.ReturnFrame();
    Exit;
  B3107:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 3110;
    D.Enter(21,D.Frame^);
    Exit;
  B3110:
    D.ReturnFrame();
    Exit;
  B3111:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 3114;
    D.Enter(27,D.Frame^);
    Exit;
  B3114:
    D.ReturnFrame();
    Exit;
  B3115:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 3118;
    D.Enter(25,D.Frame^);
    Exit;
  B3118:
    D.ReturnFrame();
    Exit;
  B3119:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 3122;
    D.Enter(26,D.Frame^);
    Exit;
  B3122:
    D.ReturnFrame();
    Exit;
  B3123:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 3126;
    D.Enter(24,D.Frame^);
    Exit;
  B3126:
    D.ReturnFrame();
    Exit;
  B3127:
    v1 := D.Argument();
    begin D.Step(3128); goto B3128 end;
  B3128:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := 133;
    begin D.Step(3132); goto B3132 end;
  B3132:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine29;
  label B3133, B3165;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      3133: goto B3133;
      3165: goto B3165;
    else D.Trap('invalid continuation') end;
  B3133:
    v1 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v1)+0)] := 208;
    v2 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v2)+0)] := 1;
    v3 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v3)+0)] := 0;
    v4 := D.Words[D.Global(14)];
    D.Words[D.Check(Int64(v4)+8)] := 0;
    v5 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v5)+0)] := 2;
    v6 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v6)+0)] := 0;
    v7 := D.Words[D.Global(14)];
    D.Words[D.Check(Int64(v7)+19)] := 0;
    v8 := -(1);
    D.Words[D.Global(9)] := v8;
    v9 := D.Token(0,2);
    D.ResultWord(v9);
    PC := 3165;
    D.Invoke(D.Target(2),23);
    Exit;
  B3165:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine30;
  label B3166;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      3166: goto B3166;
    else D.Trap('invalid continuation') end;
  B3166:
    D.Reserve(1);
    v1 := D.Words[D.Global(8)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(Int64(v1)+8)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+6)] := 0;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+6)] := 0;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+7)] := 255;
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v5)+7)] := 191;
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v6)+4)] := 0;
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v7)+4)] := 0;
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v8)+5)] := 255;
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v9)+5)] := 191;
    v10 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v10)+8)] := 132;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine31;
  label B3206, B3273, B3282, B3287, B3295, B3311, B3317, B3321, B3325, B3327;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      3206: goto B3206;
      3273: goto B3273;
      3282: goto B3282;
      3287: goto B3287;
      3295: goto B3295;
      3311: goto B3311;
      3317: goto B3317;
      3321: goto B3321;
      3325: goto B3325;
      3327: goto B3327;
    else D.Trap('invalid continuation') end;
  B3206:
    D.Reserve(2);
    D.Words[D.Global(8)] := 8650752;
    v1 := -(1);
    D.Words[D.Global(9)] := v1;
    D.Words[D.Global(3)] := 8650768;
    v2 := D.Words[D.Global(14)];
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+7)] := v3;
    D.Words[D.Global(5)] := 8650769;
    v4 := D.Words[D.Global(14)];
    v5 := -(1);
    D.Words[D.Check(Int64(v4)+18)] := v5;
    D.Words[D.Global(6)] := 8650770;
    D.Words[D.Global(7)] := 8650771;
    D.Words[D.Global(4)] := 8650772;
    D.Words[D.Global(2)] := 8716288;
    v6 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v6)+0)] := 208;
    v7 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v7)+0)] := 1;
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 15;
    begin D.Step(3273); goto B3273 end;
  B3273:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(3273); goto B3273 end else begin D.Step(3282); goto B3282 end;
  B3282:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(3295); goto B3295 end else begin D.Step(3287); goto B3287 end;
  B3287:
    D.ResultWord(-2147483391);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B3295:
    v1 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.Words[D.Global(13)] := 0;
    D.Words[D.Global(15)] := 0;
    D.Words[D.Global(16)] := 0;
    v2 := D.Words[D.Global(12)];
    D.ResultWord(v2);
    D.ResultWord(6);
    D.ResultWord(0);
    PC := 3311;
    D.Invoke(D.Target(2),11);
    Exit;
  B3311:
    v1 := D.Token(0,2);
    D.ResultWord(v1);
    PC := 3317;
    D.Invoke(D.Target(2),22);
    Exit;
  B3317:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    if v1=0 then begin D.Step(3325); goto B3325 end else begin D.Step(3321); goto B3321 end;
  B3321:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B3325:
    PC := 3327;
    D.Enter(30,D.Frame^);
    Exit;
  B3327:
    v1 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    v2 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v2)+0)] := 0;
    v3 := D.Words[D.Global(14)];
    D.Words[D.Check(Int64(v3)+8)] := 0;
    v4 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v4)+0)] := 2;
    v5 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v5)+0)] := 0;
    v6 := D.Words[D.Global(14)];
    D.Words[D.Check(Int64(v6)+19)] := 0;
    v7 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v7)+0)] := 208;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine32;
  label B3351, B3355, B3359, B3385, B3411, B3417, B3439, B3445, B3449, B3471, B3477, B3481, B3495;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      3351: goto B3351;
      3355: goto B3355;
      3359: goto B3359;
      3385: goto B3385;
      3411: goto B3411;
      3417: goto B3417;
      3439: goto B3439;
      3445: goto B3445;
      3449: goto B3449;
      3471: goto B3471;
      3477: goto B3477;
      3481: goto B3481;
      3495: goto B3495;
    else D.Trap('invalid continuation') end;
  B3351:
    D.Reserve(3);
    PC := 3355;
    D.Enter(31,D.Frame^);
    Exit;
  B3355:
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 1;
    begin D.Step(3359); goto B3359 end;
  B3359:
    v1 := D.Words[D.Global(14)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>1) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*11);
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(Int64(v3)+5)] := 0;
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v4)+0)] := 10;
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v5)+1)] := 1;
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v6)+4)] := 2;
    v7 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v7)+2)] := 5;
    v8 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v8);
    D.SaveValues();
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v9);
    PC := 3385;
    D.Enter(10,D.Frame^);
    Exit;
  B3385:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+3)] := v2;
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v4)+6)] := 1024;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+3)];
    v7 := Ord(v6 = 80);
    D.Words[D.Check(Int64(v5)+9)] := v7;
    v8 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v8)+10)] := 0;
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := LongInt(Int64(v9) + (1));
    D.Words[D.Check(D.Frame^+4)] := v10;
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := Ord(v10 > v11);
    if v12=0 then begin D.Step(3359); goto B3359 end else begin D.Step(3411); goto B3411 end;
  B3411:
    v1 := D.Token(0,29);
    D.ResultWord(v1);
    PC := 3417;
    D.Invoke(D.Target(6),6);
    Exit;
  B3417:
    v1 := D.Reserve(2);
    v2 := D.Pool()+14;
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 3;
    v3 := D.Pool()+15;
    v4 := D.Token(0,28);
    D.ResultWord(v3);
    D.ResultWord(3);
    D.ResultWord(0);
    D.ResultWord(64);
    D.ResultWord(v4);
    PC := 3439;
    D.Invoke(D.Target(5),33);
    Exit;
  B3439:
    D.Release(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    if v1=0 then begin D.Step(3449); goto B3449 end else begin D.Step(3445); goto B3445 end;
  B3445:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B3449:
    v1 := D.Reserve(2);
    v2 := D.Pool()+16;
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 3;
    v3 := D.Pool()+17;
    v4 := D.Token(0,28);
    D.ResultWord(v3);
    D.ResultWord(3);
    D.ResultWord(1);
    D.ResultWord(64);
    D.ResultWord(v4);
    PC := 3471;
    D.Invoke(D.Target(5),33);
    Exit;
  B3471:
    D.Release(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    if v1=0 then begin D.Step(3481); goto B3481 end else begin D.Step(3477); goto B3477 end;
  B3477:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B3481:
    v1 := D.ExternalWord(D.Target(6),1);
    v2 := D.Check(Int64(v1)+22);
    v3 := D.Pool()+18;
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(v3);
    D.ResultWord(7);
    D.ResultWord(1);
    PC := 3495;
    D.Invoke(D.Target(6),4);
    Exit;
  B3495:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine33;
  label B3496, B3523, B3526, B3531, B3532;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      3496: goto B3496;
      3523: goto B3523;
      3526: goto B3526;
      3531: goto B3531;
      3532: goto B3532;
    else D.Trap('invalid continuation') end;
  B3496:
    D.Reserve(2);
    v1 := D.Mask^;
    v2 := v1 and not (3);
    D.Mask^ := v2;
    D.Words[D.Check(D.Frame^+4)] := v1;
    v3 := D.ProcessBase^;
    D.Words[D.Global(11)] := v3;
    D.Words[D.Check(D.Frame^+5)] := 32;
    v4 := D.Words[D.Global(11)];
    D.Words[D.Check(Int64(32)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := LongInt(Int64(v5) + (1));
    D.Words[D.Check(D.Frame^+5)] := v6;
    v7 := D.Global(10);
    D.Words[D.Check(Int64(v6)+0)] := v7;
    PC := 3523;
    D.Invoke(D.Target(6),8);
    Exit;
  B3523:
    PC := 3526;
    D.Invoke(D.Target(2),1);
    Exit;
  B3526:
    v1 := -(1);
    D.ResultWord(v1);
    PC := 3531;
    D.Invoke(D.Target(2),9);
    Exit;
  B3531:
    PC := 3532;
    D.Enter(1,D.Frame^);
    Exit;
  B3532:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B3533, B3557, B3559;
  begin
    case PC of
      3533: goto B3533;
      3557: goto B3557;
      3559: goto B3559;
    else D.Trap('invalid continuation') end;
  B3533:
    D.Words[D.Global(3)] := 2147483520;
    D.Words[D.Global(4)] := 2147483520;
    D.Words[D.Global(5)] := 2147483520;
    D.Words[D.Global(6)] := 2147483520;
    D.Words[D.Global(7)] := 2147483520;
    D.Words[D.Global(8)] := 2147483520;
    D.Words[D.Global(10)] := 2147483520;
    D.Words[D.Global(11)] := 2147483520;
    D.Words[D.Global(17)] := 1;
    D.Words[D.Global(18)] := 1;
    PC := 3557;
    D.Enter(32,D.Frame^);
    Exit;
  B3557:
    PC := 3559;
    D.Enter(33,D.Frame^);
    Exit;
  B3559:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    136..231: Routine1;
    233..248: Routine2;
    271..446: Routine3;
    448..530: Routine4;
    533..618: Routine6;
    648..700: Routine5;
    705..752: Routine7;
    758..803: Routine8;
    806..908: Routine9;
    916..916: Routine11;
    917..917: Routine12;
    926..1116: Routine10;
    1119..1119: Routine13;
    1152..1152: Routine14;
    1185..1185: Routine15;
    1211..1211: Routine16;
    1237..1237: Routine17;
    1271..1562: Routine18;
    1563..1825: Routine19;
    1826..1916: Routine20;
    1917..1996: Routine21;
    1997..2024: Routine23;
    2025..2349: Routine22;
    2350..2761: Routine24;
    2767..2767: Routine25;
    2828..2955: Routine26;
    2961..3076: Routine27;
    3081..3132: Routine28;
    3133..3165: Routine29;
    3166..3166: Routine30;
    3206..3327: Routine31;
    3351..3495: Routine32;
    3496..3532: Routine33;
    3533..3559: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

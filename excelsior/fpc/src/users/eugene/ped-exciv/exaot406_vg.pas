unit ExAot406_VG;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from ped-exciv/VG.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init406(var Image: TCodeModule);
procedure Run406(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init406(var Image: TCodeModule);
  const DataBytes: array[0..187] of Byte = (
    86,71,0,0,161,11,0,0,188,0,0,0,147,0,0,0,176,0,0,0,203,0,0,0,17,1,0,0,38,1,0,0,
    134,1,0,0,36,2,0,0,193,2,0,0,69,3,0,0,199,3,0,0,253,3,0,0,43,5,0,0,88,4,0,0,
    192,5,0,0,46,8,0,0,36,8,0,0,61,8,0,0,115,8,0,0,57,9,0,0,207,8,0,0,90,9,0,0,
    136,0,0,0,142,9,0,0,242,9,0,0,36,10,0,0,4,10,0,0,230,1,0,0,245,1,0,0,131,2,0,0,
    146,2,0,0,10,3,0,0,184,10,0,0,13,0,0,0,64,0,0,0,12,0,0,0,64,0,0,0,11,0,0,0,
    64,0,0,0,6,0,0,0,16,0,0,0,5,0,0,0,48,0,0,0,2,0,0,0,24,0,0,0);

  begin with Image do begin
    Name := 'VG'; Path := Name+'.pas';
    Pool := 1; Procs := 34; Code := Procs;
    Multi := 6; Extra := 280;
    Globals := 22; SetLength(Imports,6);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 36;
    Imports[1].Target := 41;
    Imports[2].Target := 43;
    Imports[3].Target := 34;
    Imports[4].Target := 55;
    Imports[5].Target := 405;
  end end;

procedure Run406(var PC: Integer; const D: TDirectContext);
  procedure Routine23;
  label B136;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      136: goto B136;
    else D.Trap('invalid continuation') end;
  B136:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.Graphics(2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B147, B153, B156, B159, B162;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      147: goto B147;
      153: goto B153;
      156: goto B156;
      159: goto B159;
      162: goto B162;
    else D.Trap('invalid continuation') end;
  B147:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.ResultWord(0); begin D.Step(156); goto B156 end end else begin D.Step(153); goto B153 end;
  B153:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 > 0);
    D.ResultWord(v2);
    begin D.Step(156); goto B156 end;
  B156:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(162); goto B162 end else begin D.Step(159); goto B159 end;
  B159:
    D.Trap('TRAP 74');
    Exit;
  B162:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v5)+2)] := 16;
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v6)+3)] := v7;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B176;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      176: goto B176;
    else D.Trap('invalid continuation') end;
  B176:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Check(Int64(v3)+31);
    v5 := SarLongInt(v4,5 and 31);
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := LongInt(Int64(v5) * (v6));
    D.ResultWord(v7);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B188;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      188: goto B188;
    else D.Trap('invalid continuation') end;
  B188:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := v4 and (4);
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := v6 and (3);
    v8 := v5 or (v7);
    D.Words[D.Check(Int64(v3)+5)] := v8;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B203, B214, B215, B230, B239, B244, B257, B272;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      203: goto B203;
      214: goto B214;
      215: goto B215;
      230: goto B230;
      239: goto B239;
      244: goto B244;
      257: goto B257;
      272: goto B272;
    else D.Trap('invalid continuation') end;
  B203:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := Ord(v5 <= 0);
    if v6=0 then begin D.Step(215); goto B215 end else begin D.Step(214); goto B214 end;
  B214:
    D.ReturnFrame();
    Exit;
  B215:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := LongInt(Int64(v4) * (v6));
    v8 := LongInt(Int64(v2) + (v7));
    D.Words[D.Check(D.Frame^+9)] := v8;
    D.Words[D.Check(D.Frame^+8)] := 0;
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := LongInt(Int64(v9) + (1));
    D.Words[D.Check(D.Frame^+7)] := v10;
    begin D.Step(230); goto B230 end;
  B230:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := LongInt(Int64(v1) - (v3));
    D.Words[D.Check(D.Frame^+9)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := Ord(v5=0);
    if v6=0 then begin D.Step(244); goto B244 end else begin D.Step(239); goto B239 end;
  B239:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    begin D.Step(257); goto B257 end;
  B244:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v2)+(v3))];
    D.Words[D.Check(Int64(v1)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := LongInt(Int64(v6) + (1));
    v8 := D.Words[D.Check(D.Frame^+7)];
    if v8=0 then D.Trap('division by zero');
    v9 := KronosDivide(v7,v8,kdMod);
    D.Words[D.Check(D.Frame^+8)] := v9;
    begin D.Step(257); goto B257 end;
  B257:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := LongInt(Int64(v5) - (1));
    D.ForwardWords(v2,v3,v6);
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(Int64(v8)+3)];
    v10 := Ord(v7 = v9);
    if v10=0 then begin D.Step(230); goto B230 end else begin D.Step(272); goto B272 end;
  B272:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B273;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      273: goto B273;
    else D.Trap('invalid continuation') end;
  B273:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := v5 and (3);
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Check(Int64(v9)+1)];
    v11 := LongInt(Int64(v10) - (1));
    v12 := D.Words[D.Check(D.Frame^+4)];
    v13 := LongInt(Int64(v11) - (v12));
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v13);
    D.ResultWord(1);
    D.Graphics(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B294, B314, B315, B321, B322, B327, B338, B343, B349, B354, B356, B362, B367, B378, B379;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      294: goto B294;
      314: goto B314;
      315: goto B315;
      321: goto B321;
      322: goto B322;
      327: goto B327;
      338: goto B338;
      343: goto B343;
      349: goto B349;
      354: goto B354;
      356: goto B356;
      362: goto B362;
      367: goto B367;
      378: goto B378;
      379: goto B379;
    else D.Trap('invalid continuation') end;
  B294:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v3) - (v4));
    D.Words[D.Check(D.Frame^+5)] := v5;
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := LongInt(Int64(v7) - (1));
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := LongInt(Int64(v8) - (v9));
    D.Words[D.Check(D.Frame^+4)] := v10;
    v11 := D.Words[D.Check(D.Frame^+6)];
    v12 := Ord(v11 < 0);
    if v12=0 then begin D.Step(315); goto B315 end else begin D.Step(314); goto B314 end;
  B314:
    D.ReturnFrame();
    Exit;
  B315:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v1 >= v3);
    if v4=0 then begin D.Step(322); goto B322 end else begin D.Step(321); goto B321 end;
  B321:
    D.ReturnFrame();
    Exit;
  B322:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(338); goto B338 end else begin D.Step(327); goto B327 end;
  B327:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := v2 and (3);
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(1);
    D.Graphics(1);
    D.ReturnFrame();
    Exit;
  B338:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(349); goto B349 end else begin D.Step(343); goto B343 end;
  B343:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    begin D.Step(349); goto B349 end;
  B349:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(356); goto B356 end else begin D.Step(354); goto B354 end;
  B354:
    D.Words[D.Check(D.Frame^+5)] := 0;
    begin D.Step(356); goto B356 end;
  B356:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := Ord(v1 >= v3);
    if v4=0 then begin D.Step(367); goto B367 end else begin D.Step(362); goto B362 end;
  B362:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+4)] := v3;
    begin D.Step(367); goto B367 end;
  B367:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := Ord(v4 <= 0);
    if v5=0 then begin D.Step(379); goto B379 end else begin D.Step(378); goto B378 end;
  B378:
    D.ReturnFrame();
    Exit;
  B379:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := v2 and (3);
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.Graphics(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B390, B403, B404, B410, B411, B416, B427, B432, B438, B443, B445, B451, B456, B467, B468;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      390: goto B390;
      403: goto B403;
      404: goto B404;
      410: goto B410;
      411: goto B411;
      416: goto B416;
      427: goto B427;
      432: goto B432;
      438: goto B438;
      443: goto B443;
      445: goto B445;
      451: goto B451;
      456: goto B456;
      467: goto B467;
      468: goto B468;
    else D.Trap('invalid continuation') end;
  B390:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v3) - (v4));
    D.Words[D.Check(D.Frame^+5)] := v5;
    v6 := Ord(v5 < 0);
    if v6=0 then begin D.Step(404); goto B404 end else begin D.Step(403); goto B403 end;
  B403:
    D.ReturnFrame();
    Exit;
  B404:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := Ord(v1 >= v3);
    if v4=0 then begin D.Step(411); goto B411 end else begin D.Step(410); goto B410 end;
  B410:
    D.ReturnFrame();
    Exit;
  B411:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(427); goto B427 end else begin D.Step(416); goto B416 end;
  B416:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := v2 and (3);
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(1);
    D.Graphics(1);
    D.ReturnFrame();
    Exit;
  B427:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(438); goto B438 end else begin D.Step(432); goto B432 end;
  B432:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    begin D.Step(438); goto B438 end;
  B438:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(445); goto B445 end else begin D.Step(443); goto B443 end;
  B443:
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(445); goto B445 end;
  B445:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v1 >= v3);
    if v4=0 then begin D.Step(456); goto B456 end else begin D.Step(451); goto B451 end;
  B451:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+4)] := v3;
    begin D.Step(456); goto B456 end;
  B456:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := Ord(v4 <= 0);
    if v5=0 then begin D.Step(468); goto B468 end else begin D.Step(467); goto B467 end;
  B467:
    D.ReturnFrame();
    Exit;
  B468:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := v2 and (3);
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+3)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(Int64(v7)+2)];
    v9 := LongInt(Int64(v6) * (v8));
    v10 := LongInt(Int64(v5) + (v9));
    v11 := D.Words[D.Check(D.Frame^+6)];
    v12 := D.Words[D.Global(12)];
    v13 := D.Words[D.Check(D.Frame^+6)];
    v14 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v3);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(v12);
    D.ResultWord(v13);
    D.ResultWord(v14);
    D.Graphics(2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine28;
  label B486;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      486: goto B486;
    else D.Trap('invalid continuation') end;
  B486:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := v3 and (3);
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+8)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.Graphics(5);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine29;
  label B501, B535, B536, B547;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      501: goto B501;
      535: goto B535;
      536: goto B536;
      547: goto B547;
    else D.Trap('invalid continuation') end;
  B501:
    D.SaveValues();
    D.Reserve(3);
    v1 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+9)] := v1;
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v3)+2)] := v4;
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v5)+1)] := v6;
    v7 := D.Words[D.Check(D.Frame^+11)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v7)+3)] := v8;
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := D.Words[D.Check(Int64(v9)+8)];
    D.Words[D.Check(D.Frame^+12)] := v10;
    v11 := D.Words[D.Check(D.Frame^+9)];
    v12 := D.Words[D.Check(D.Frame^+12)];
    v13 := D.Words[D.Check(Int64(v12)+0)];
    v14 := D.Words[D.Check(D.Frame^+12)];
    v15 := D.Words[D.Check(Int64(v14)+1)];
    D.ResultWord(v11);
    D.ResultWord(v13);
    D.ResultWord(v15);
    D.Graphics(4);
    v16 := D.Argument();
    v17 := Ord(v16=0);
    if v17=0 then begin D.Step(536); goto B536 end else begin D.Step(535); goto B535 end;
  B535:
    D.ReturnFrame();
    Exit;
  B536:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := D.Words[D.Check(D.Frame^+11)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    v9 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    PC := 547;
    D.Enter(28,v9);
    Exit;
  B547:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B548, B562, B567, B568, B573, B578, B579, B596, B608, B616, B624, B630, B631, B640;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      548: goto B548;
      562: goto B562;
      567: goto B567;
      568: goto B568;
      573: goto B573;
      578: goto B578;
      579: goto B579;
      596: goto B596;
      608: goto B608;
      616: goto B616;
      624: goto B624;
      630: goto B630;
      631: goto B631;
      640: goto B640;
    else D.Trap('invalid continuation') end;
  B548:
    D.SaveValues();
    D.Reserve(2);
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(D.Frame^+10)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := Ord(v5 = v6);
    if v7=0 then begin D.Step(568); goto B568 end else begin D.Step(562); goto B562 end;
  B562:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 567;
    D.Enter(6,D.Frame^);
    Exit;
  B567:
    D.ReturnFrame();
    Exit;
  B568:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(579); goto B579 end else begin D.Step(573); goto B573 end;
  B573:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 578;
    D.Enter(7,D.Frame^);
    Exit;
  B578:
    D.ReturnFrame();
    Exit;
  B579:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := LongInt(Int64(v1) - (1));
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v2) - (v3));
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := LongInt(Int64(v5) - (1));
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := LongInt(Int64(v6) - (v7));
    D.Words[D.Check(D.Frame^+4)] := v8;
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(D.Frame^+7)];
    v11 := Ord(v9 < v10);
    if v11=0 then begin D.Step(608); goto B608 end else begin D.Step(596); goto B596 end;
  B596:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+9)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+4)] := v5;
    v6 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(D.Frame^+6)] := v6;
    begin D.Step(608); goto B608 end;
  B608:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.Graphics(0);
    v5 := D.Argument();
    if v5=0 then begin D.Step(631); goto B631 end else begin D.Step(616); goto B616 end;
  B616:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.Graphics(0);
    v5 := D.Argument();
    if v5=0 then begin D.Step(631); goto B631 end else begin D.Step(624); goto B624 end;
  B624:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 630;
    D.Enter(28,D.Frame^);
    Exit;
  B630:
    D.ReturnFrame();
    Exit;
  B631:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 640;
    D.Enter(29,D.Frame^);
    Exit;
  B640:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine30;
  label B643;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      643: goto B643;
    else D.Trap('invalid continuation') end;
  B643:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := v3 and (3);
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+8)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.Graphics(5);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine31;
  label B658, B692, B693, B704;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      658: goto B658;
      692: goto B692;
      693: goto B693;
      704: goto B704;
    else D.Trap('invalid continuation') end;
  B658:
    D.SaveValues();
    D.Reserve(3);
    v1 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+9)] := v1;
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v3)+2)] := v4;
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v5)+1)] := v6;
    v7 := D.Words[D.Check(D.Frame^+11)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v7)+3)] := v8;
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := D.Words[D.Check(Int64(v9)+8)];
    D.Words[D.Check(D.Frame^+12)] := v10;
    v11 := D.Words[D.Check(D.Frame^+9)];
    v12 := D.Words[D.Check(D.Frame^+12)];
    v13 := D.Words[D.Check(Int64(v12)+0)];
    v14 := D.Words[D.Check(D.Frame^+12)];
    v15 := D.Words[D.Check(Int64(v14)+1)];
    D.ResultWord(v11);
    D.ResultWord(v13);
    D.ResultWord(v15);
    D.Graphics(4);
    v16 := D.Argument();
    v17 := Ord(v16=0);
    if v17=0 then begin D.Step(693); goto B693 end else begin D.Step(692); goto B692 end;
  B692:
    D.ReturnFrame();
    Exit;
  B693:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := D.Words[D.Check(D.Frame^+11)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    v9 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    PC := 704;
    D.Enter(30,v9);
    Exit;
  B704:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B705, B731, B743, B751, B759, B765, B766, B775;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      705: goto B705;
      731: goto B731;
      743: goto B743;
      751: goto B751;
      759: goto B759;
      765: goto B765;
      766: goto B766;
      775: goto B775;
    else D.Trap('invalid continuation') end;
  B705:
    D.SaveValues();
    D.Reserve(2);
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(D.Frame^+10)] := v4;
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := LongInt(Int64(v5) - (1));
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := LongInt(Int64(v6) - (v7));
    D.Words[D.Check(D.Frame^+6)] := v8;
    v9 := D.Words[D.Check(D.Frame^+11)];
    v10 := LongInt(Int64(v9) - (1));
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := LongInt(Int64(v10) - (v11));
    D.Words[D.Check(D.Frame^+4)] := v12;
    v13 := D.Words[D.Check(D.Frame^+5)];
    v14 := D.Words[D.Check(D.Frame^+7)];
    v15 := Ord(v13 < v14);
    if v15=0 then begin D.Step(743); goto B743 end else begin D.Step(731); goto B731 end;
  B731:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+9)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+4)] := v5;
    v6 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(D.Frame^+6)] := v6;
    begin D.Step(743); goto B743 end;
  B743:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.Graphics(0);
    v5 := D.Argument();
    if v5=0 then begin D.Step(766); goto B766 end else begin D.Step(751); goto B751 end;
  B751:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.Graphics(0);
    v5 := D.Argument();
    if v5=0 then begin D.Step(766); goto B766 end else begin D.Step(759); goto B759 end;
  B759:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 765;
    D.Enter(30,D.Frame^);
    Exit;
  B765:
    D.ReturnFrame();
    Exit;
  B766:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 775;
    D.Enter(31,D.Frame^);
    Exit;
  B775:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine32;
  label B778, B815, B836;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22: LongInt;
  begin
    case PC of
      778: goto B778;
      815: goto B815;
      836: goto B836;
    else D.Trap('invalid continuation') end;
  B778:
    D.SaveValues();
    D.Reserve(5);
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+12)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := v5 and (31);
    D.Words[D.Check(D.Frame^+11)] := v6;
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+8)];
    D.Words[D.Check(D.Frame^+13)] := v8;
    v9 := D.Words[D.Check(Int64(v8)+2)];
    D.Words[D.Check(D.Frame^+10)] := v9;
    v10 := D.Words[D.Check(D.Frame^+13)];
    v11 := D.Words[D.Check(Int64(v10)+3)];
    v12 := D.Words[D.Check(D.Frame^+6)];
    v13 := D.Words[D.Check(D.Frame^+10)];
    v14 := LongInt(Int64(v12) * (v13));
    v15 := LongInt(Int64(v11) + (v14));
    D.Words[D.Check(D.Frame^+8)] := v15;
    v16 := D.Words[D.Check(D.Frame^+4)];
    v17 := D.Words[D.Check(D.Frame^+6)];
    v18 := LongInt(Int64(v16) - (v17));
    v19 := LongInt(Int64(v18) + (1));
    v20 := D.Words[D.Check(D.Frame^+10)];
    v21 := LongInt(Int64(v19) * (v20));
    v22 := LongInt(Int64(v15) + (v21));
    D.Words[D.Check(D.Frame^+9)] := v22;
    begin D.Step(815); goto B815 end;
  B815:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := v3 and (3);
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Global(12)];
    v8 := D.Words[D.Check(D.Frame^+11)];
    v9 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.Graphics(2);
    v10 := D.Words[D.Check(D.Frame^+8)];
    v11 := D.Words[D.Check(D.Frame^+10)];
    v12 := LongInt(Int64(v10) + (v11));
    D.Words[D.Check(D.Frame^+8)] := v12;
    v13 := D.Words[D.Check(D.Frame^+9)];
    v14 := Ord(v12 >= v13);
    if v14=0 then begin D.Step(815); goto B815 end else begin D.Step(836); goto B836 end;
  B836:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B837, B847, B850, B852, B858, B862, B864, B865, B870, B873, B875, B881, B885, B887, B888, B893, B899, B904, B910, B915, B917, B923, B928, B934, B939, B944, B946, B966;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      837: goto B837;
      847: goto B847;
      850: goto B850;
      852: goto B852;
      858: goto B858;
      862: goto B862;
      864: goto B864;
      865: goto B865;
      870: goto B870;
      873: goto B873;
      875: goto B875;
      881: goto B881;
      885: goto B885;
      887: goto B887;
      888: goto B888;
      893: goto B893;
      899: goto B899;
      904: goto B904;
      910: goto B910;
      915: goto B915;
      917: goto B917;
      923: goto B923;
      928: goto B928;
      934: goto B934;
      939: goto B939;
      944: goto B944;
      946: goto B946;
      966: goto B966;
    else D.Trap('invalid continuation') end;
  B837:
    D.SaveValues();
    D.Reserve(1);
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.ResultWord(0); begin D.Step(850); goto B850 end end else begin D.Step(847); goto B847 end;
  B847:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 < 0);
    D.ResultWord(v2);
    begin D.Step(850); goto B850 end;
  B850:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(862); goto B862 end end else begin D.Step(852); goto B852 end;
  B852:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v1 >= v3);
    if v4=0 then begin D.Step(865); goto B865 end else begin D.Step(858); goto B858 end;
  B858:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v1 >= v3);
    D.ResultWord(v4);
    begin D.Step(862); goto B862 end;
  B862:
    v1 := D.Argument();
    if v1=0 then begin D.Step(865); goto B865 end else begin D.Step(864); goto B864 end;
  B864:
    D.ReturnFrame();
    Exit;
  B865:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.ResultWord(0); begin D.Step(873); goto B873 end end else begin D.Step(870); goto B870 end;
  B870:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 0);
    D.ResultWord(v2);
    begin D.Step(873); goto B873 end;
  B873:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(885); goto B885 end end else begin D.Step(875); goto B875 end;
  B875:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := Ord(v1 >= v3);
    if v4=0 then begin D.Step(888); goto B888 end else begin D.Step(881); goto B881 end;
  B881:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := Ord(v1 >= v3);
    D.ResultWord(v4);
    begin D.Step(885); goto B885 end;
  B885:
    v1 := D.Argument();
    if v1=0 then begin D.Step(888); goto B888 end else begin D.Step(887); goto B887 end;
  B887:
    D.ReturnFrame();
    Exit;
  B888:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(899); goto B899 end else begin D.Step(893); goto B893 end;
  B893:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    begin D.Step(899); goto B899 end;
  B899:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(910); goto B910 end else begin D.Step(904); goto B904 end;
  B904:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(D.Frame^+4)] := v3;
    begin D.Step(910); goto B910 end;
  B910:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(917); goto B917 end else begin D.Step(915); goto B915 end;
  B915:
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(917); goto B917 end;
  B917:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v1 >= v3);
    if v4=0 then begin D.Step(928); goto B928 end else begin D.Step(923); goto B923 end;
  B923:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+5)] := v3;
    begin D.Step(928); goto B928 end;
  B928:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := Ord(v1 >= v3);
    if v4=0 then begin D.Step(939); goto B939 end else begin D.Step(934); goto B934 end;
  B934:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+6)] := v3;
    begin D.Step(939); goto B939 end;
  B939:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(946); goto B946 end else begin D.Step(944); goto B944 end;
  B944:
    D.Words[D.Check(D.Frame^+4)] := 0;
    begin D.Step(946); goto B946 end;
  B946:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := LongInt(Int64(v3) - (v4));
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := LongInt(Int64(v7) - (1));
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := LongInt(Int64(v8) - (v9));
    D.Words[D.Check(D.Frame^+4)] := v10;
    v11 := D.Words[D.Check(D.Frame^+7)];
    v12 := D.Words[D.Check(D.Frame^+6)];
    v13 := D.Words[D.Check(D.Frame^+5)];
    v14 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v11);
    D.ResultWord(v12);
    D.ResultWord(v13);
    D.ResultWord(v14);
    PC := 966;
    D.Enter(32,D.Frame^);
    Exit;
  B966:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B967, B973, B978, B983, B992, B1001, B1002, B1011, B1020;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      967: goto B967;
      973: goto B973;
      978: goto B978;
      983: goto B983;
      992: goto B992;
      1001: goto B1001;
      1002: goto B1002;
      1011: goto B1011;
      1020: goto B1020;
    else D.Trap('invalid continuation') end;
  B967:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 973;
    D.Enter(7,D.Frame^);
    Exit;
  B973:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 978;
    D.Enter(7,D.Frame^);
    Exit;
  B978:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(1002); goto B1002 end else begin D.Step(983); goto B983 end;
  B983:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v3) + (1));
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := LongInt(Int64(v5) - (1));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v6);
    PC := 992;
    D.Enter(6,D.Frame^);
    Exit;
  B992:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v3) + (1));
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := LongInt(Int64(v5) - (1));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v6);
    PC := 1001;
    D.Enter(6,D.Frame^);
    Exit;
  B1001:
    D.ReturnFrame();
    Exit;
  B1002:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) + (1));
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := LongInt(Int64(v5) - (1));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v6);
    PC := 1011;
    D.Enter(6,D.Frame^);
    Exit;
  B1011:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) + (1));
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := LongInt(Int64(v5) - (1));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v6);
    PC := 1020;
    D.Enter(6,D.Frame^);
    Exit;
  B1020:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B1021, B1034, B1041, B1049, B1055, B1057, B1058, B1070, B1081, B1094, B1111;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      1021: goto B1021;
      1034: goto B1034;
      1041: goto B1041;
      1049: goto B1049;
      1055: goto B1055;
      1057: goto B1057;
      1058: goto B1058;
      1070: goto B1070;
      1081: goto B1081;
      1094: goto B1094;
      1111: goto B1111;
    else D.Trap('invalid continuation') end;
  B1021:
    D.SaveValues();
    D.Reserve(1);
    v1 := D.Reserve(3);
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := Ord(v4 < 0);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(1055); goto B1055 end end else begin D.Step(1034); goto B1034 end;
  B1034:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := Ord(v3 < 0);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(1055); goto B1055 end end else begin D.Step(1041); goto B1041 end;
  B1041:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := Ord(v3 >= v5);
    if v6<>0 then begin D.ResultWord(1); begin D.Step(1055); goto B1055 end end else begin D.Step(1049); goto B1049 end;
  B1049:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := Ord(v3 >= v5);
    D.ResultWord(v6);
    begin D.Step(1055); goto B1055 end;
  B1055:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1058); goto B1058 end else begin D.Step(1057); goto B1057 end;
  B1057:
    D.ReturnFrame();
    Exit;
  B1058:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v3) - (v4));
    D.Words[D.Check(D.Frame^+5)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := Ord(v6 < 1);
    if v7=0 then begin D.Step(1081); goto B1081 end else begin D.Step(1070); goto B1070 end;
  B1070:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := v2 and (3);
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(1);
    D.Graphics(1);
    D.ReturnFrame();
    Exit;
  B1081:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v3)+1)] := 0;
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := SarLongInt(v5,1 and 31);
    D.Words[D.Check(Int64(v4)+2)] := v6;
    begin D.Step(1094); goto B1094 end;
  B1094:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := v2 and (3);
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.Graphics(6);
    v8 := D.Words[D.Check(D.Frame^+9)];
    v9 := D.Words[D.Check(Int64(v8)+1)];
    v10 := D.Words[D.Check(D.Frame^+9)];
    v11 := D.Words[D.Check(Int64(v10)+0)];
    v12 := Ord(v9 > v11);
    if v12=0 then begin D.Step(1094); goto B1094 end else begin D.Step(1111); goto B1111 end;
  B1111:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B1112, B1127, B1135, B1145, B1153, B1155, B1156, B1187, B1201, B1305, B1322;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40, v41, v42, v43, v44, v45, v46, v47, v48, v49, v50, v51, v52, v53, v54, v55, v56, v57, v58, v59, v60, v61, v62, v63: LongInt;
  begin
    case PC of
      1112: goto B1112;
      1127: goto B1127;
      1135: goto B1135;
      1145: goto B1145;
      1153: goto B1153;
      1155: goto B1155;
      1156: goto B1156;
      1187: goto B1187;
      1201: goto B1201;
      1305: goto B1305;
      1322: goto B1322;
    else D.Trap('invalid continuation') end;
  B1112:
    D.SaveValues();
    D.Reserve(1);
    v1 := D.Reserve(19);
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^-2)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := Ord(v4 < 0);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(1153); goto B1153 end end else begin D.Step(1127); goto B1127 end;
  B1127:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := Ord(v3 < 0);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(1153); goto B1153 end end else begin D.Step(1135); goto B1135 end;
  B1135:
    v1 := D.Words[D.Check(D.Frame^-2)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := D.Words[D.Check(D.Frame^-3)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := Ord(v3 >= v5);
    if v6<>0 then begin D.ResultWord(1); begin D.Step(1153); goto B1153 end end else begin D.Step(1145); goto B1145 end;
  B1145:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := D.Words[D.Check(D.Frame^-3)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := Ord(v3 >= v5);
    D.ResultWord(v6);
    begin D.Step(1153); goto B1153 end;
  B1153:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1156); goto B1156 end else begin D.Step(1155); goto B1155 end;
  B1155:
    D.ReturnFrame();
    Exit;
  B1156:
    v1 := D.Words[D.Check(D.Frame^-3)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := D.Words[D.Check(D.Frame^-1)];
    v5 := LongInt(Int64(v3) - (v4));
    D.Words[D.Check(D.Frame^-1)] := v5;
    v6 := D.Words[D.Check(D.Frame^-3)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := LongInt(Int64(v7) - (1));
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := LongInt(Int64(v8) - (v9));
    D.Words[D.Check(D.Frame^+7)] := v10;
    v11 := D.Words[D.Check(D.Frame^-3)];
    v12 := D.Words[D.Check(Int64(v11)+1)];
    v13 := LongInt(Int64(v12) - (1));
    v14 := D.Words[D.Check(D.Frame^+5)];
    v15 := LongInt(Int64(v13) - (v14));
    D.Words[D.Check(D.Frame^+5)] := v15;
    v16 := D.Words[D.Check(D.Frame^+4)];
    v17 := Ord(v16 < 1);
    if v17=0 then begin D.Step(1201); goto B1201 end else begin D.Step(1187); goto B1187 end;
  B1187:
    v1 := D.Words[D.Check(D.Frame^-3)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := v2 and (3);
    v4 := D.Words[D.Check(D.Frame^-3)];
    v5 := D.Words[D.Check(D.Frame^-2)];
    v6 := D.Words[D.Check(D.Frame^-1)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(1);
    D.Graphics(1);
    begin D.Step(1201); goto B1201 end;
  B1201:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^-2)];
    v4 := LongInt(Int64(v2) - (v3));
    D.Words[D.Check(Int64(v1)+2)] := v4;
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^-2)];
    v8 := LongInt(Int64(v6) - (v7));
    D.Words[D.Check(Int64(v5)+4)] := v8;
    v9 := D.Words[D.Check(D.Frame^+10)];
    v10 := D.Words[D.Check(D.Frame^-2)];
    D.Words[D.Check(Int64(v9)+0)] := v10;
    v11 := D.Words[D.Check(D.Frame^+10)];
    v12 := D.Words[D.Check(D.Frame^+7)];
    v13 := D.Words[D.Check(D.Frame^-1)];
    v14 := LongInt(Int64(v12) - (v13));
    D.Words[D.Check(Int64(v11)+3)] := v14;
    v15 := D.Words[D.Check(D.Frame^+10)];
    v16 := D.Words[D.Check(D.Frame^+5)];
    v17 := D.Words[D.Check(D.Frame^-1)];
    v18 := LongInt(Int64(v16) - (v17));
    D.Words[D.Check(Int64(v15)+5)] := v18;
    v19 := D.Words[D.Check(D.Frame^+10)];
    v20 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(Int64(v19)+1)] := v20;
    v21 := D.Words[D.Check(D.Frame^+10)];
    v22 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v21)+7)] := v22;
    v23 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v23)+8)] := 0;
    v24 := D.Words[D.Check(D.Frame^+10)];
    v25 := D.Words[D.Check(D.Frame^+4)];
    v26 := SarLongInt(v25,1 and 31);
    D.Words[D.Check(Int64(v24)+9)] := v26;
    v27 := D.Words[D.Check(D.Frame^+10)];
    v28 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v27)+6)] := v28;
    v29 := D.Words[D.Check(D.Frame^+10)];
    v30 := D.Words[D.Check(Int64(v29)+7)];
    v31 := D.Words[D.Check(D.Frame^+10)];
    v32 := D.Words[D.Check(Int64(v31)+3)];
    v33 := LongInt(Int64(v30) * (v32));
    D.Words[D.Check(Int64(v29)+10)] := v33;
    v34 := D.Words[D.Check(D.Frame^+10)];
    v35 := D.Words[D.Check(Int64(v34)+7)];
    v36 := D.Words[D.Check(D.Frame^+10)];
    v37 := D.Words[D.Check(Int64(v36)+2)];
    v38 := LongInt(Int64(v35) * (v37));
    D.Words[D.Check(Int64(v34)+11)] := v38;
    v39 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v39)+14)] := 0;
    v40 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v40)+15)] := 0;
    v41 := D.Words[D.Check(D.Frame^+10)];
    v42 := D.Words[D.Check(Int64(v41)+7)];
    v43 := D.Words[D.Check(D.Frame^+10)];
    v44 := D.Words[D.Check(Int64(v43)+5)];
    v45 := LongInt(Int64(v42) * (v44));
    D.Words[D.Check(Int64(v41)+12)] := v45;
    v46 := D.Words[D.Check(D.Frame^+10)];
    v47 := D.Words[D.Check(Int64(v46)+7)];
    v48 := D.Words[D.Check(D.Frame^+10)];
    v49 := D.Words[D.Check(Int64(v48)+4)];
    v50 := LongInt(Int64(v47) * (v49));
    D.Words[D.Check(Int64(v46)+13)] := v50;
    v51 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v51)+16)] := 0;
    v52 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v52)+17)] := 0;
    v53 := D.Words[D.Check(D.Frame^+10)];
    v54 := D.Words[D.Check(Int64(v53)+5)];
    v55 := D.Words[D.Check(D.Frame^+10)];
    v56 := D.Words[D.Check(Int64(v55)+2)];
    v57 := LongInt(Int64(v54) * (v56));
    v58 := D.Words[D.Check(D.Frame^+10)];
    v59 := D.Words[D.Check(Int64(v58)+4)];
    v60 := D.Words[D.Check(D.Frame^+10)];
    v61 := D.Words[D.Check(Int64(v60)+3)];
    v62 := LongInt(Int64(v59) * (v61));
    v63 := Ord(v57 >= v62);
    D.Words[D.Check(Int64(v53)+18)] := v63;
    begin D.Step(1305); goto B1305 end;
  B1305:
    v1 := D.Words[D.Check(D.Frame^-3)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := v2 and (3);
    v4 := D.Words[D.Check(D.Frame^-3)];
    v5 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.Graphics(7);
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := D.Words[D.Check(Int64(v6)+8)];
    v8 := D.Words[D.Check(D.Frame^+10)];
    v9 := D.Words[D.Check(Int64(v8)+7)];
    v10 := Ord(v7 > v9);
    if v10=0 then begin D.Step(1305); goto B1305 end else begin D.Step(1322); goto B1322 end;
  B1322:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B1323, B1336, B1343, B1351, B1357, B1359, B1360, B1387, B1404, B1418, B1422, B1429, B1436, B1450, B1464, B1471;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19: LongInt;
  begin
    case PC of
      1323: goto B1323;
      1336: goto B1336;
      1343: goto B1343;
      1351: goto B1351;
      1357: goto B1357;
      1359: goto B1359;
      1360: goto B1360;
      1387: goto B1387;
      1404: goto B1404;
      1418: goto B1418;
      1422: goto B1422;
      1429: goto B1429;
      1436: goto B1436;
      1450: goto B1450;
      1464: goto B1464;
      1471: goto B1471;
    else D.Trap('invalid continuation') end;
  B1323:
    D.SaveValues();
    D.Reserve(1);
    v1 := D.Reserve(6);
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := Ord(v4 < 0);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(1357); goto B1357 end end else begin D.Step(1336); goto B1336 end;
  B1336:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := Ord(v3 < 0);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(1357); goto B1357 end end else begin D.Step(1343); goto B1343 end;
  B1343:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := Ord(v3 >= v5);
    if v6<>0 then begin D.ResultWord(1); begin D.Step(1357); goto B1357 end end else begin D.Step(1351); goto B1351 end;
  B1351:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := Ord(v3 >= v5);
    D.ResultWord(v6);
    begin D.Step(1357); goto B1357 end;
  B1357:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1360); goto B1360 end else begin D.Step(1359); goto B1359 end;
  B1359:
    D.ReturnFrame();
    Exit;
  B1360:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v3)+1)] := 0;
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := SarLongInt(v5,1 and 31);
    D.Words[D.Check(Int64(v4)+2)] := v6;
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(D.Frame^+9)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    v11 := LongInt(Int64(v8) - (v10));
    v12 := D.Words[D.Check(D.Frame^+5)];
    v13 := D.Words[D.Check(D.Frame^+9)];
    v14 := D.Words[D.Check(Int64(v13)+1)];
    v15 := LongInt(Int64(v12) + (v14));
    v16 := D.Words[D.Check(D.Frame^+6)];
    v17 := D.Words[D.Check(D.Frame^+9)];
    v18 := D.Words[D.Check(Int64(v17)+0)];
    v19 := LongInt(Int64(v16) + (v18));
    D.ResultWord(v7);
    D.ResultWord(v11);
    D.ResultWord(v15);
    D.ResultWord(v19);
    PC := 1387;
    D.Enter(7,D.Frame^);
    Exit;
  B1387:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.Graphics(9);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := LongInt(Int64(v3) - (v5));
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(D.Frame^+9)];
    v9 := D.Words[D.Check(Int64(v8)+1)];
    v10 := LongInt(Int64(v7) + (v9));
    v11 := D.Words[D.Check(D.Frame^+6)];
    v12 := D.Words[D.Check(D.Frame^+9)];
    v13 := D.Words[D.Check(Int64(v12)+0)];
    v14 := LongInt(Int64(v11) + (v13));
    D.ResultWord(v2);
    D.ResultWord(v6);
    D.ResultWord(v10);
    D.ResultWord(v14);
    PC := 1404;
    D.Enter(7,D.Frame^);
    Exit;
  B1404:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v2) - (v4));
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    v9 := LongInt(Int64(v6) - (v8));
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := D.Words[D.Check(D.Frame^+9)];
    v12 := D.Words[D.Check(Int64(v11)+0)];
    v13 := LongInt(Int64(v10) + (v12));
    D.ResultWord(v1);
    D.ResultWord(v5);
    D.ResultWord(v9);
    D.ResultWord(v13);
    PC := 1418;
    D.Enter(7,D.Frame^);
    Exit;
  B1418:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=0 then begin D.Step(1464); goto B1464 end else begin D.Step(1422); goto B1422 end;
  B1422:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := Ord(v2 <> v4);
    if v5=0 then begin D.Step(1464); goto B1464 end else begin D.Step(1429); goto B1429 end;
  B1429:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v2 <> v4);
    if v5=0 then begin D.Step(1464); goto B1464 end else begin D.Step(1436); goto B1436 end;
  B1436:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := LongInt(Int64(v2) - (v4));
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    v9 := LongInt(Int64(v6) + (v8));
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := D.Words[D.Check(D.Frame^+9)];
    v12 := D.Words[D.Check(Int64(v11)+4)];
    v13 := LongInt(Int64(v10) + (v12));
    D.ResultWord(v1);
    D.ResultWord(v5);
    D.ResultWord(v9);
    D.ResultWord(v13);
    PC := 1450;
    D.Enter(7,D.Frame^);
    Exit;
  B1450:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := LongInt(Int64(v2) - (v4));
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    v9 := LongInt(Int64(v6) - (v8));
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := D.Words[D.Check(D.Frame^+9)];
    v12 := D.Words[D.Check(Int64(v11)+4)];
    v13 := LongInt(Int64(v10) + (v12));
    D.ResultWord(v1);
    D.ResultWord(v5);
    D.ResultWord(v9);
    D.ResultWord(v13);
    PC := 1464;
    D.Enter(7,D.Frame^);
    Exit;
  B1464:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v2 >= v4);
    if v5=0 then begin D.Step(1387); goto B1387 end else begin D.Step(1471); goto B1471 end;
  B1471:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B1472, B1486, B1500, B1505, B1519, B1538, B1550, B1555, B1559, B1561, B1598, B1612, B1618, B1624, B1635, B1638, B1645, B1656, B1665, B1702, B1716, B1722, B1728, B1739, B1742, B1749, B1760, B1769, B1775, B1778, B1784, B1787, B1796, B1803, B1809, B1812, B1818, B1823, B1828, B1829, B1834, B1871, B1885, B1891, B1897, B1908, B1911, B1918, B1929, B1938, B1944, B1949, B1986, B2000, B2006, B2012, B2023, B2026, B2033, B2044, B2053, B2059, B2062, B2077, B2083;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22: LongInt;
  begin
    case PC of
      1472: goto B1472;
      1486: goto B1486;
      1500: goto B1500;
      1505: goto B1505;
      1519: goto B1519;
      1538: goto B1538;
      1550: goto B1550;
      1555: goto B1555;
      1559: goto B1559;
      1561: goto B1561;
      1598: goto B1598;
      1612: goto B1612;
      1618: goto B1618;
      1624: goto B1624;
      1635: goto B1635;
      1638: goto B1638;
      1645: goto B1645;
      1656: goto B1656;
      1665: goto B1665;
      1702: goto B1702;
      1716: goto B1716;
      1722: goto B1722;
      1728: goto B1728;
      1739: goto B1739;
      1742: goto B1742;
      1749: goto B1749;
      1760: goto B1760;
      1769: goto B1769;
      1775: goto B1775;
      1778: goto B1778;
      1784: goto B1784;
      1787: goto B1787;
      1796: goto B1796;
      1803: goto B1803;
      1809: goto B1809;
      1812: goto B1812;
      1818: goto B1818;
      1823: goto B1823;
      1828: goto B1828;
      1829: goto B1829;
      1834: goto B1834;
      1871: goto B1871;
      1885: goto B1885;
      1891: goto B1891;
      1897: goto B1897;
      1908: goto B1908;
      1911: goto B1911;
      1918: goto B1918;
      1929: goto B1929;
      1938: goto B1938;
      1944: goto B1944;
      1949: goto B1949;
      1986: goto B1986;
      2000: goto B2000;
      2006: goto B2006;
      2012: goto B2012;
      2023: goto B2023;
      2026: goto B2026;
      2033: goto B2033;
      2044: goto B2044;
      2053: goto B2053;
      2059: goto B2059;
      2062: goto B2062;
      2077: goto B2077;
      2083: goto B2083;
    else D.Trap('invalid continuation') end;
  B1472:
    D.SaveValues();
    D.Reserve(5);
    v1 := D.Reserve(12);
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Reserve(12);
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := Ord(v3 < v4);
    if v5=0 then begin D.Step(1500); goto B1500 end else begin D.Step(1486); goto B1486 end;
  B1486:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^-1)] := v4;
    v5 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(D.Frame^+7)] := v6;
    begin D.Step(1500); goto B1500 end;
  B1500:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(1519); goto B1519 end else begin D.Step(1505); goto B1505 end;
  B1505:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^-1)] := v4;
    v5 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(D.Frame^+4)] := v5;
    v6 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(D.Frame^+5)] := v6;
    begin D.Step(1519); goto B1519 end;
  B1519:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^-1)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := LongInt(Int64(v4) - (v5));
    v7 := LongInt(Int64(v3) * (v6));
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(D.Frame^-1)];
    v10 := LongInt(Int64(v8) - (v9));
    v11 := D.Words[D.Check(D.Frame^+6)];
    v12 := D.Words[D.Check(D.Frame^+8)];
    v13 := LongInt(Int64(v11) - (v12));
    v14 := LongInt(Int64(v10) * (v13));
    v15 := Ord(v7 > v14);
    if v15=0 then begin D.Step(1550); goto B1550 end else begin D.Step(1538); goto B1538 end;
  B1538:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+4)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(D.Frame^+7)] := v6;
    begin D.Step(1550); goto B1550 end;
  B1550:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(1559); goto B1559 end else begin D.Step(1555); goto B1555 end;
  B1555:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+13)] := v1;
    begin D.Step(1561); goto B1561 end;
  B1559:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+13)] := v1;
    begin D.Step(1561); goto B1561 end;
  B1561:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(D.Frame^+14)] := v1;
    v2 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v3)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^+14)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    D.Words[D.Check(Int64(v5)+3)] := v6;
    v7 := D.Words[D.Check(D.Frame^+14)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    D.Words[D.Check(Int64(v7)+4)] := v8;
    v9 := D.Words[D.Check(D.Frame^+14)];
    v10 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v9)+9)] := v10;
    v11 := D.Words[D.Check(D.Frame^+14)];
    v12 := D.Words[D.Check(D.Frame^+7)];
    v13 := D.Words[D.Check(D.Frame^-1)];
    v14 := LongInt(Int64(v12) - (v13));
    D.Words[D.Check(Int64(v11)+5)] := v14;
    v15 := D.Words[D.Check(D.Frame^+14)];
    v16 := D.Words[D.Check(D.Frame^+6)];
    v17 := D.Words[D.Check(D.Frame^+8)];
    v18 := LongInt(Int64(v16) - (v17));
    D.Words[D.Check(Int64(v15)+6)] := v18;
    v19 := D.Words[D.Check(D.Frame^+14)];
    v20 := D.Words[D.Check(Int64(v19)+5)];
    v21 := Ord(v20 < 0);
    if v21=0 then begin D.Step(1612); goto B1612 end else begin D.Step(1598); goto B1598 end;
  B1598:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := -(v2);
    D.Words[D.Check(Int64(v1)+5)] := v3;
    v4 := D.Words[D.Check(D.Frame^+14)];
    v5 := -(1);
    D.Words[D.Check(Int64(v4)+7)] := v5;
    v6 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(Int64(v6)+11)] := 1;
    begin D.Step(1618); goto B1618 end;
  B1612:
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(Int64(v1)+7)] := 1;
    v2 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(Int64(v2)+11)] := 0;
    begin D.Step(1618); goto B1618 end;
  B1618:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(1635); goto B1635 end else begin D.Step(1624); goto B1624 end;
  B1624:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := -(v2);
    D.Words[D.Check(Int64(v1)+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+14)];
    v5 := -(1);
    D.Words[D.Check(Int64(v4)+8)] := v5;
    begin D.Step(1638); goto B1638 end;
  B1635:
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(Int64(v1)+8)] := 1;
    begin D.Step(1638); goto B1638 end;
  B1638:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := Ord(v2 >= v4);
    if v5=0 then begin D.Step(1656); goto B1656 end else begin D.Step(1645); goto B1645 end;
  B1645:
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(Int64(v1)+10)] := 1;
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := SarLongInt(v3,1 and 31);
    D.Words[D.Check(Int64(v2)+2)] := v4;
    begin D.Step(1665); goto B1665 end;
  B1656:
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(Int64(v1)+10)] := 0;
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := SarLongInt(v3,1 and 31);
    D.Words[D.Check(Int64(v2)+2)] := v4;
    begin D.Step(1665); goto B1665 end;
  B1665:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(D.Frame^+14)] := v1;
    v2 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v3)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^+14)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    D.Words[D.Check(Int64(v5)+3)] := v6;
    v7 := D.Words[D.Check(D.Frame^+14)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    D.Words[D.Check(Int64(v7)+4)] := v8;
    v9 := D.Words[D.Check(D.Frame^+14)];
    v10 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v9)+9)] := v10;
    v11 := D.Words[D.Check(D.Frame^+14)];
    v12 := D.Words[D.Check(D.Frame^+5)];
    v13 := D.Words[D.Check(D.Frame^-1)];
    v14 := LongInt(Int64(v12) - (v13));
    D.Words[D.Check(Int64(v11)+5)] := v14;
    v15 := D.Words[D.Check(D.Frame^+14)];
    v16 := D.Words[D.Check(D.Frame^+4)];
    v17 := D.Words[D.Check(D.Frame^+8)];
    v18 := LongInt(Int64(v16) - (v17));
    D.Words[D.Check(Int64(v15)+6)] := v18;
    v19 := D.Words[D.Check(D.Frame^+14)];
    v20 := D.Words[D.Check(Int64(v19)+5)];
    v21 := Ord(v20 < 0);
    if v21=0 then begin D.Step(1716); goto B1716 end else begin D.Step(1702); goto B1702 end;
  B1702:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := -(v2);
    D.Words[D.Check(Int64(v1)+5)] := v3;
    v4 := D.Words[D.Check(D.Frame^+14)];
    v5 := -(1);
    D.Words[D.Check(Int64(v4)+7)] := v5;
    v6 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(Int64(v6)+11)] := 0;
    begin D.Step(1722); goto B1722 end;
  B1716:
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(Int64(v1)+7)] := 1;
    v2 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(Int64(v2)+11)] := 1;
    begin D.Step(1722); goto B1722 end;
  B1722:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(1739); goto B1739 end else begin D.Step(1728); goto B1728 end;
  B1728:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := -(v2);
    D.Words[D.Check(Int64(v1)+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+14)];
    v5 := -(1);
    D.Words[D.Check(Int64(v4)+8)] := v5;
    begin D.Step(1742); goto B1742 end;
  B1739:
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(Int64(v1)+8)] := 1;
    begin D.Step(1742); goto B1742 end;
  B1742:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := Ord(v2 >= v4);
    if v5=0 then begin D.Step(1760); goto B1760 end else begin D.Step(1749); goto B1749 end;
  B1749:
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(Int64(v1)+10)] := 1;
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := SarLongInt(v3,1 and 31);
    D.Words[D.Check(Int64(v2)+2)] := v4;
    begin D.Step(1769); goto B1769 end;
  B1760:
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(Int64(v1)+10)] := 0;
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := SarLongInt(v3,1 and 31);
    D.Words[D.Check(Int64(v2)+2)] := v4;
    begin D.Step(1769); goto B1769 end;
  B1769:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(1778); goto B1778 end else begin D.Step(1775); goto B1775 end;
  B1775:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.Graphics(8);
    begin D.Step(1778); goto B1778 end;
  B1778:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := Ord(v2 > 0);
    if v3=0 then begin D.Step(1787); goto B1787 end else begin D.Step(1784); goto B1784 end;
  B1784:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.Graphics(8);
    begin D.Step(1787); goto B1787 end;
  B1787:
    v1 := D.Words[D.Check(D.Frame^-2)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := D.Words[D.Check(Int64(v6)+3)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v7);
    PC := 1796;
    D.Enter(7,D.Frame^);
    Exit;
  B1796:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := Ord(v2 = v3);
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(1823); goto B1823 end else begin D.Step(1803); goto B1803 end;
  B1803:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := Ord(v2 > 0);
    if v3=0 then begin D.Step(1812); goto B1812 end else begin D.Step(1809); goto B1809 end;
  B1809:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.Graphics(8);
    begin D.Step(1812); goto B1812 end;
  B1812:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(1769); goto B1769 end else begin D.Step(1818); goto B1818 end;
  B1818:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.Graphics(8);
    begin D.Step(1769); goto B1769 end;
  B1823:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(1829); goto B1829 end else begin D.Step(1828); goto B1828 end;
  B1828:
    D.ReturnFrame();
    Exit;
  B1829:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(1949); goto B1949 end else begin D.Step(1834); goto B1834 end;
  B1834:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+13)] := v1;
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(D.Frame^+14)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+14)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v4)+1)] := v5;
    v6 := D.Words[D.Check(D.Frame^+14)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    D.Words[D.Check(Int64(v6)+3)] := v7;
    v8 := D.Words[D.Check(D.Frame^+14)];
    v9 := D.Words[D.Check(Int64(v8)+1)];
    D.Words[D.Check(Int64(v8)+4)] := v9;
    v10 := D.Words[D.Check(D.Frame^+14)];
    v11 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v10)+9)] := v11;
    v12 := D.Words[D.Check(D.Frame^+14)];
    v13 := D.Words[D.Check(D.Frame^+5)];
    v14 := D.Words[D.Check(D.Frame^+7)];
    v15 := LongInt(Int64(v13) - (v14));
    D.Words[D.Check(Int64(v12)+5)] := v15;
    v16 := D.Words[D.Check(D.Frame^+14)];
    v17 := D.Words[D.Check(D.Frame^+4)];
    v18 := D.Words[D.Check(D.Frame^+6)];
    v19 := LongInt(Int64(v17) - (v18));
    D.Words[D.Check(Int64(v16)+6)] := v19;
    v20 := D.Words[D.Check(D.Frame^+14)];
    v21 := D.Words[D.Check(Int64(v20)+5)];
    v22 := Ord(v21 < 0);
    if v22=0 then begin D.Step(1885); goto B1885 end else begin D.Step(1871); goto B1871 end;
  B1871:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := -(v2);
    D.Words[D.Check(Int64(v1)+5)] := v3;
    v4 := D.Words[D.Check(D.Frame^+14)];
    v5 := -(1);
    D.Words[D.Check(Int64(v4)+7)] := v5;
    v6 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(Int64(v6)+11)] := 1;
    begin D.Step(1891); goto B1891 end;
  B1885:
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(Int64(v1)+7)] := 1;
    v2 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(Int64(v2)+11)] := 0;
    begin D.Step(1891); goto B1891 end;
  B1891:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(1908); goto B1908 end else begin D.Step(1897); goto B1897 end;
  B1897:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := -(v2);
    D.Words[D.Check(Int64(v1)+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+14)];
    v5 := -(1);
    D.Words[D.Check(Int64(v4)+8)] := v5;
    begin D.Step(1911); goto B1911 end;
  B1908:
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(Int64(v1)+8)] := 1;
    begin D.Step(1911); goto B1911 end;
  B1911:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := Ord(v2 >= v4);
    if v5=0 then begin D.Step(1929); goto B1929 end else begin D.Step(1918); goto B1918 end;
  B1918:
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(Int64(v1)+10)] := 1;
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := SarLongInt(v3,1 and 31);
    D.Words[D.Check(Int64(v2)+2)] := v4;
    begin D.Step(1938); goto B1938 end;
  B1929:
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(Int64(v1)+10)] := 0;
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := SarLongInt(v3,1 and 31);
    D.Words[D.Check(Int64(v2)+2)] := v4;
    begin D.Step(1938); goto B1938 end;
  B1938:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(2062); goto B2062 end else begin D.Step(1944); goto B1944 end;
  B1944:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.Graphics(8);
    begin D.Step(2062); goto B2062 end;
  B1949:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+13)] := v1;
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(D.Frame^+14)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+14)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+1)] := v5;
    v6 := D.Words[D.Check(D.Frame^+14)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    D.Words[D.Check(Int64(v6)+3)] := v7;
    v8 := D.Words[D.Check(D.Frame^+14)];
    v9 := D.Words[D.Check(Int64(v8)+1)];
    D.Words[D.Check(Int64(v8)+4)] := v9;
    v10 := D.Words[D.Check(D.Frame^+14)];
    v11 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v10)+9)] := v11;
    v12 := D.Words[D.Check(D.Frame^+14)];
    v13 := D.Words[D.Check(D.Frame^+7)];
    v14 := D.Words[D.Check(D.Frame^+5)];
    v15 := LongInt(Int64(v13) - (v14));
    D.Words[D.Check(Int64(v12)+5)] := v15;
    v16 := D.Words[D.Check(D.Frame^+14)];
    v17 := D.Words[D.Check(D.Frame^+6)];
    v18 := D.Words[D.Check(D.Frame^+4)];
    v19 := LongInt(Int64(v17) - (v18));
    D.Words[D.Check(Int64(v16)+6)] := v19;
    v20 := D.Words[D.Check(D.Frame^+14)];
    v21 := D.Words[D.Check(Int64(v20)+5)];
    v22 := Ord(v21 < 0);
    if v22=0 then begin D.Step(2000); goto B2000 end else begin D.Step(1986); goto B1986 end;
  B1986:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := -(v2);
    D.Words[D.Check(Int64(v1)+5)] := v3;
    v4 := D.Words[D.Check(D.Frame^+14)];
    v5 := -(1);
    D.Words[D.Check(Int64(v4)+7)] := v5;
    v6 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(Int64(v6)+11)] := 0;
    begin D.Step(2006); goto B2006 end;
  B2000:
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(Int64(v1)+7)] := 1;
    v2 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(Int64(v2)+11)] := 1;
    begin D.Step(2006); goto B2006 end;
  B2006:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(2023); goto B2023 end else begin D.Step(2012); goto B2012 end;
  B2012:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := -(v2);
    D.Words[D.Check(Int64(v1)+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+14)];
    v5 := -(1);
    D.Words[D.Check(Int64(v4)+8)] := v5;
    begin D.Step(2026); goto B2026 end;
  B2023:
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(Int64(v1)+8)] := 1;
    begin D.Step(2026); goto B2026 end;
  B2026:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := Ord(v2 >= v4);
    if v5=0 then begin D.Step(2044); goto B2044 end else begin D.Step(2033); goto B2033 end;
  B2033:
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(Int64(v1)+10)] := 1;
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := SarLongInt(v3,1 and 31);
    D.Words[D.Check(Int64(v2)+2)] := v4;
    begin D.Step(2053); goto B2053 end;
  B2044:
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(Int64(v1)+10)] := 0;
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := SarLongInt(v3,1 and 31);
    D.Words[D.Check(Int64(v2)+2)] := v4;
    begin D.Step(2053); goto B2053 end;
  B2053:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := Ord(v2 > 0);
    if v3=0 then begin D.Step(2062); goto B2062 end else begin D.Step(2059); goto B2059 end;
  B2059:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.Graphics(8);
    begin D.Step(2062); goto B2062 end;
  B2062:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.Graphics(8);
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v2);
    D.Graphics(8);
    v3 := D.Words[D.Check(D.Frame^-2)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(Int64(v4)+3)];
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := D.Words[D.Check(Int64(v6)+4)];
    v8 := D.Words[D.Check(D.Frame^+10)];
    v9 := D.Words[D.Check(Int64(v8)+3)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v7);
    D.ResultWord(v9);
    PC := 2077;
    D.Enter(7,D.Frame^);
    Exit;
  B2077:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(2062); goto B2062 end else begin D.Step(2083); goto B2083 end;
  B2083:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B2084;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      2084: goto B2084;
    else D.Trap('invalid continuation') end;
  B2084:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(14)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Global(3)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    D.Words[D.Global(4)] := v6;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B2094;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      2094: goto B2094;
    else D.Trap('invalid continuation') end;
  B2094:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := v4 and not (4);
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := v6 and (4);
    v8 := v5 or (v7);
    D.Words[D.Check(Int64(v3)+5)] := v8;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B2109, B2149, B2150;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27: LongInt;
  begin
    case PC of
      2109: goto B2109;
      2149: goto B2149;
      2150: goto B2150;
    else D.Trap('invalid continuation') end;
  B2109:
    D.SaveValues();
    v1 := D.Words[D.Global(14)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Global(14)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    if (v5<0) or (v5>255) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v4)+(v5))];
    D.Words[D.Check(Int64(v3)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    v9 := LongInt(Int64(v8) - (1));
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := D.Words[D.Global(4)];
    v12 := LongInt(Int64(v10) + (v11));
    v13 := LongInt(Int64(v12) - (1));
    v14 := LongInt(Int64(v9) - (v13));
    D.Words[D.Check(D.Frame^+5)] := v14;
    v15 := D.Words[D.Check(D.Frame^+6)];
    v16 := D.Words[D.Check(D.Frame^+5)];
    v17 := D.Words[D.Check(D.Frame^+7)];
    v18 := D.Words[D.Check(Int64(v17)+0)];
    v19 := D.Words[D.Global(14)];
    v20 := D.Words[D.Check(Int64(v19)+0)];
    v21 := LongInt(Int64(v18) - (v20));
    v22 := D.Words[D.Check(D.Frame^+7)];
    v23 := D.Words[D.Check(Int64(v22)+1)];
    v24 := D.Words[D.Global(4)];
    v25 := LongInt(Int64(v23) - (v24));
    D.ResultWord(v15);
    D.ResultWord(v16);
    D.ResultWord(v21);
    D.ResultWord(v25);
    D.Graphics(0);
    v26 := D.Argument();
    v27 := Ord(v26=0);
    if v27=0 then begin D.Step(2150); goto B2150 end else begin D.Step(2149); goto B2149 end;
  B2149:
    D.ReturnFrame();
    Exit;
  B2150:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Global(14)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.Graphics(3);
    v8 := D.Words[D.Global(14)];
    v9 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v8)+0)] := v9;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B2163, B2196, B2197, B2203, B2208, B2213, B2227, B2236, B2251;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22: LongInt;
  begin
    case PC of
      2163: goto B2163;
      2196: goto B2196;
      2197: goto B2197;
      2203: goto B2203;
      2208: goto B2208;
      2213: goto B2213;
      2227: goto B2227;
      2236: goto B2236;
      2251: goto B2251;
    else D.Trap('invalid continuation') end;
  B2163:
    D.SaveValues();
    D.Reserve(4);
    v1 := D.Words[D.Global(14)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := LongInt(Int64(v4) - (1));
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Global(4)];
    v8 := LongInt(Int64(v6) + (v7));
    v9 := LongInt(Int64(v8) - (1));
    v10 := LongInt(Int64(v5) - (v9));
    D.Words[D.Check(D.Frame^+6)] := v10;
    v11 := D.Words[D.Check(D.Frame^+8)];
    v12 := D.Words[D.Check(Int64(v11)+0)];
    v13 := D.Words[D.Global(3)];
    v14 := LongInt(Int64(v12) - (v13));
    D.Words[D.Check(D.Frame^+10)] := v14;
    v15 := D.Words[D.Check(D.Frame^+8)];
    v16 := D.Words[D.Check(Int64(v15)+1)];
    v17 := D.Words[D.Global(4)];
    v18 := LongInt(Int64(v16) - (v17));
    D.Words[D.Check(D.Frame^+11)] := v18;
    v19 := D.Words[D.Check(D.Frame^+6)];
    v20 := D.Words[D.Check(D.Frame^+11)];
    v21 := Ord((v19>=0) and (v19<=v20));
    v22 := Ord(v21=0);
    if v22=0 then begin D.Step(2197); goto B2197 end else begin D.Step(2196); goto B2196 end;
  B2196:
    D.ReturnFrame();
    Exit;
  B2197:
    D.Words[D.Check(D.Frame^+9)] := 0;
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    D.Words[D.Check(D.Frame^+13)] := v3;
    begin D.Step(2203); goto B2203 end;
  B2203:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(2251); goto B2251 end else begin D.Step(2208); goto B2208 end;
  B2208:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    if v3=0 then begin D.Step(2251); goto B2251 end else begin D.Step(2213); goto B2213 end;
  B2213:
    v1 := D.Words[D.Global(14)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    D.Words[D.Check(Int64(v1)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+10)];
    v8 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.Graphics(0);
    v9 := D.Argument();
    if v9=0 then begin D.Step(2236); goto B2236 end else begin D.Step(2227); goto B2227 end;
  B2227:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Global(14)];
    v7 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.Graphics(3);
    begin D.Step(2236); goto B2236 end;
  B2236:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Global(14)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v1) + (v3));
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := LongInt(Int64(v5) + (1));
    D.Words[D.Check(D.Frame^+9)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(D.Frame^+9)];
    v9 := D.Bytes[D.ByteIndex(v7,v8)];
    D.Words[D.Check(D.Frame^+13)] := v9;
    begin D.Step(2203); goto B2203 end;
  B2251:
    v1 := D.Words[D.Global(14)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B2255, B2291, B2292, B2301, B2306, B2311, B2331, B2342, B2357;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22: LongInt;
  begin
    case PC of
      2255: goto B2255;
      2291: goto B2291;
      2292: goto B2292;
      2301: goto B2301;
      2306: goto B2306;
      2311: goto B2311;
      2331: goto B2331;
      2342: goto B2342;
      2357: goto B2357;
    else D.Trap('invalid continuation') end;
  B2255:
    D.SaveValues();
    D.Reserve(4);
    v1 := D.Words[D.Check(D.Frame^-4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Global(4)];
    v6 := LongInt(Int64(v4) + (v5));
    v7 := LongInt(Int64(v6) - (1));
    v8 := LongInt(Int64(v3) - (v7));
    D.Words[D.Check(D.Frame^+6)] := v8;
    v9 := D.Words[D.Check(D.Frame^-2)];
    v10 := D.Words[D.Check(D.Frame^-3)];
    v11 := LongInt(Int64(v9) - (v10));
    v12 := D.Words[D.Global(3)];
    v13 := LongInt(Int64(v11) - (v12));
    D.Words[D.Check(D.Frame^+11)] := v13;
    v14 := D.Words[D.Check(D.Frame^+8)];
    v15 := D.Words[D.Check(D.Frame^-1)];
    v16 := LongInt(Int64(v14) - (v15));
    v17 := D.Words[D.Global(4)];
    v18 := LongInt(Int64(v16) - (v17));
    D.Words[D.Check(D.Frame^+12)] := v18;
    v19 := D.Words[D.Check(D.Frame^+6)];
    v20 := D.Words[D.Check(D.Frame^+12)];
    v21 := Ord((v19>=0) and (v19<=v20));
    v22 := Ord(v21=0);
    if v22=0 then begin D.Step(2292); goto B2292 end else begin D.Step(2291); goto B2291 end;
  B2291:
    D.ReturnFrame();
    Exit;
  B2292:
    v1 := D.Words[D.Global(14)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+10)] := v2;
    D.Words[D.Check(D.Frame^+9)] := 0;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Bytes[D.ByteIndex(v3,v4)];
    D.Words[D.Check(D.Frame^+13)] := v5;
    begin D.Step(2301); goto B2301 end;
  B2301:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(2357); goto B2357 end else begin D.Step(2306); goto B2306 end;
  B2306:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    if v3=0 then begin D.Step(2357); goto B2357 end else begin D.Step(2311); goto B2311 end;
  B2311:
    v1 := D.Words[D.Global(14)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    D.Words[D.Check(Int64(v1)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^-3)];
    v7 := LongInt(Int64(v5) - (v6));
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(D.Frame^-1)];
    v10 := LongInt(Int64(v8) - (v9));
    v11 := D.Words[D.Check(D.Frame^+11)];
    v12 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v7);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(v12);
    D.Graphics(0);
    v13 := D.Argument();
    if v13=0 then begin D.Step(2342); goto B2342 end else begin D.Step(2331); goto B2331 end;
  B2331:
    v1 := D.Words[D.Check(D.Frame^-4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^-4)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Global(14)];
    v7 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.Graphics(3);
    begin D.Step(2342); goto B2342 end;
  B2342:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Global(14)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v1) + (v3));
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := LongInt(Int64(v5) + (1));
    D.Words[D.Check(D.Frame^+9)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(D.Frame^+9)];
    v9 := D.Bytes[D.ByteIndex(v7,v8)];
    D.Words[D.Check(D.Frame^+13)] := v9;
    begin D.Step(2301); goto B2301 end;
  B2357:
    v1 := D.Words[D.Global(14)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B2361, B2381, B2393;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      2361: goto B2361;
      2381: goto B2381;
      2393: goto B2393;
    else D.Trap('invalid continuation') end;
  B2361:
    D.SaveValues();
    v1 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 255;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 2381;
    D.Invoke(D.Target(3),4);
    Exit;
  B2381:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^-2)];
    v2 := D.Words[D.Check(D.Frame^-1)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(255);
    PC := 2393;
    D.Enter(19,D.Frame^);
    Exit;
  B2393:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine22;
  label B2394, B2414, B2443;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      2394: goto B2394;
      2414: goto B2414;
      2443: goto B2443;
    else D.Trap('invalid continuation') end;
  B2394:
    D.SaveValues();
    v1 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 255;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 2414;
    D.Invoke(D.Target(3),4);
    Exit;
  B2414:
    D.Release(2);
    v1 := D.Reserve(4);
    v2 := D.Words[D.Check(D.Frame^-6)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^-5)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^-4)];
    D.Words[D.Check(Int64(v1)+2)] := v4;
    v5 := D.Words[D.Check(D.Frame^-3)];
    D.Words[D.Check(Int64(v1)+3)] := v5;
    v6 := D.Words[D.Check(D.Frame^-2)];
    v7 := D.Words[D.Check(D.Frame^-1)];
    v8 := D.Words[D.Check(D.Frame^+8)];
    v9 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(255);
    PC := 2443;
    D.Enter(21,D.Frame^);
    Exit;
  B2443:
    D.Release(4);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine24;
  label B2446, B2457, B2520, B2523, B2527, B2534, B2540;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33: LongInt;
  begin
    case PC of
      2446: goto B2446;
      2457: goto B2457;
      2520: goto B2520;
      2523: goto B2523;
      2527: goto B2527;
      2534: goto B2534;
      2540: goto B2540;
    else D.Trap('invalid continuation') end;
  B2446:
    D.Reserve(9);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(16);
    D.Words[D.Check(D.Frame^+10)] := v2;
    D.Words[D.Check(D.Frame^+9)] := 0;
    D.Words[D.Check(D.Frame^+11)] := 15;
    begin D.Step(2457); goto B2457 end;
  B2457:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*3);
    D.Words[D.Check(D.Frame^+12)] := v3;
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := v4 and (15);
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := D.Words[D.Check(D.Frame^+12)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := v7 and (15);
    D.Words[D.Check(D.Frame^+7)] := v8;
    v9 := D.Words[D.Check(D.Frame^+12)];
    v10 := D.Words[D.Check(Int64(v9)+2)];
    v11 := v10 and (15);
    D.Words[D.Check(D.Frame^+8)] := v11;
    v12 := D.Words[D.Global(6)];
    v13 := D.Words[D.Check(D.Frame^+6)];
    if (v13<0) or (v13>15) then D.Trap('range');
    v14 := D.Words[D.Check(Int64(v12)+(v13))];
    D.Words[D.Check(D.Frame^+6)] := v14;
    v15 := D.Words[D.Global(6)];
    v16 := D.Words[D.Check(D.Frame^+7)];
    if (v16<0) or (v16>15) then D.Trap('range');
    v17 := D.Words[D.Check(Int64(v15)+(v16))];
    D.Words[D.Check(D.Frame^+7)] := v17;
    v18 := D.Words[D.Global(6)];
    v19 := D.Words[D.Check(D.Frame^+8)];
    if (v19<0) or (v19>15) then D.Trap('range');
    v20 := D.Words[D.Check(Int64(v18)+(v19))];
    D.Words[D.Check(D.Frame^+8)] := v20;
    v21 := D.Words[D.Check(D.Frame^+10)];
    v22 := D.Words[D.Check(D.Frame^+9)];
    if (v22<0) or (v22>15) then D.Trap('range');
    v23 := D.Words[D.Check(D.Frame^+6)];
    v24 := D.Words[D.Check(D.Frame^+7)];
    v25 := LongInt(Cardinal(v24) shl (4 and 31));
    v26 := LongInt(Int64(v23) + (v25));
    v27 := D.Words[D.Check(D.Frame^+8)];
    v28 := LongInt(Cardinal(v27) shl (8 and 31));
    v29 := LongInt(Int64(v26) + (v28));
    D.Words[D.Check(Int64(v21)+(v22))] := v29;
    v30 := D.Words[D.Check(D.Frame^+9)];
    v31 := LongInt(Int64(v30) + (1));
    D.Words[D.Check(D.Frame^+9)] := v31;
    v32 := D.Words[D.Check(D.Frame^+11)];
    v33 := Ord(v31 > v32);
    if v33=0 then begin D.Step(2457); goto B2457 end else begin D.Step(2520); goto B2520 end;
  B2520:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(2540); goto B2540 end else begin D.Step(2523); goto B2523 end;
  B2523:
    v1 := D.Words[D.Global(10)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2540); goto B2540 end else begin D.Step(2527); goto B2527 end;
  B2527:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := v2 and (1);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(2527); goto B2527 end else begin D.Step(2534); goto B2534 end;
  B2534:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := v2 and (1);
    if v3=0 then begin D.Step(2534); goto B2534 end else begin D.Step(2540); goto B2540 end;
  B2540:
    v1 := D.Words[D.Global(8)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.ForwardWords(v1,v2,16);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine25;
  label B2546;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      2546: goto B2546;
    else D.Trap('invalid continuation') end;
  B2546:
    D.SaveValues();
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*3);
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v5)+1)] := v6;
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v7)+2)] := v8;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine27;
  label B2564, B2570, B2573, B2574, B2578, B2595;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      2564: goto B2564;
      2570: goto B2570;
      2573: goto B2573;
      2574: goto B2574;
      2578: goto B2578;
      2595: goto B2595;
    else D.Trap('invalid continuation') end;
  B2564:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=0 then begin D.Step(2574); goto B2574 end else begin D.Step(2570); goto B2570 end;
  B2570:
    D.ResultWord(1);
    PC := 2573;
    D.Enter(24,D.Frame^);
    Exit;
  B2573:
    D.ReturnFrame();
    Exit;
  B2574:
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+6)] := 15;
    begin D.Step(2578); goto B2578 end;
  B2578:
    v1 := D.Words[D.Global(8)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>15) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v2))] := 4095;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(2578); goto B2578 end else begin D.Step(2595); goto B2595 end;
  B2595:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine26;
  label B2596, B2650, B2656, B2662, B2668, B2674, B2680, B2686, B2692, B2698, B2704, B2710, B2716, B2722, B2728, B2734, B2740, B2743;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      2596: goto B2596;
      2650: goto B2650;
      2656: goto B2656;
      2662: goto B2662;
      2668: goto B2668;
      2674: goto B2674;
      2680: goto B2680;
      2686: goto B2686;
      2692: goto B2692;
      2698: goto B2698;
      2704: goto B2704;
      2710: goto B2710;
      2716: goto B2716;
      2722: goto B2722;
      2728: goto B2728;
      2734: goto B2734;
      2740: goto B2740;
      2743: goto B2743;
    else D.Trap('invalid continuation') end;
  B2596:
    v1 := D.Words[D.Global(6)];
    D.Words[D.Check(Int64(v1)+0)] := 15;
    v2 := D.Words[D.Global(6)];
    D.Words[D.Check(Int64(v2)+1)] := 7;
    v3 := D.Words[D.Global(6)];
    D.Words[D.Check(Int64(v3)+2)] := 11;
    v4 := D.Words[D.Global(6)];
    D.Words[D.Check(Int64(v4)+3)] := 3;
    v5 := D.Words[D.Global(6)];
    D.Words[D.Check(Int64(v5)+4)] := 13;
    v6 := D.Words[D.Global(6)];
    D.Words[D.Check(Int64(v6)+5)] := 5;
    v7 := D.Words[D.Global(6)];
    D.Words[D.Check(Int64(v7)+6)] := 9;
    v8 := D.Words[D.Global(6)];
    D.Words[D.Check(Int64(v8)+7)] := 1;
    v9 := D.Words[D.Global(6)];
    D.Words[D.Check(Int64(v9)+8)] := 14;
    v10 := D.Words[D.Global(6)];
    D.Words[D.Check(Int64(v10)+9)] := 6;
    v11 := D.Words[D.Global(6)];
    D.Words[D.Check(Int64(v11)+10)] := 10;
    v12 := D.Words[D.Global(6)];
    D.Words[D.Check(Int64(v12)+11)] := 2;
    v13 := D.Words[D.Global(6)];
    D.Words[D.Check(Int64(v13)+12)] := 12;
    v14 := D.Words[D.Global(6)];
    D.Words[D.Check(Int64(v14)+13)] := 4;
    v15 := D.Words[D.Global(6)];
    D.Words[D.Check(Int64(v15)+14)] := 8;
    v16 := D.Words[D.Global(6)];
    D.Words[D.Check(Int64(v16)+15)] := 0;
    D.ResultWord(0);
    D.ResultWord(4);
    D.ResultWord(4);
    D.ResultWord(4);
    PC := 2650;
    D.Enter(25,D.Frame^);
    Exit;
  B2650:
    D.ResultWord(1);
    D.ResultWord(14);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 2656;
    D.Enter(25,D.Frame^);
    Exit;
  B2656:
    D.ResultWord(2);
    D.ResultWord(15);
    D.ResultWord(15);
    D.ResultWord(15);
    PC := 2662;
    D.Enter(25,D.Frame^);
    Exit;
  B2662:
    D.ResultWord(3);
    D.ResultWord(12);
    D.ResultWord(7);
    D.ResultWord(0);
    PC := 2668;
    D.Enter(25,D.Frame^);
    Exit;
  B2668:
    D.ResultWord(4);
    D.ResultWord(11);
    D.ResultWord(8);
    D.ResultWord(0);
    PC := 2674;
    D.Enter(25,D.Frame^);
    Exit;
  B2674:
    D.ResultWord(5);
    D.ResultWord(11);
    D.ResultWord(10);
    D.ResultWord(0);
    PC := 2680;
    D.Enter(25,D.Frame^);
    Exit;
  B2680:
    D.ResultWord(6);
    D.ResultWord(15);
    D.ResultWord(15);
    D.ResultWord(15);
    PC := 2686;
    D.Enter(25,D.Frame^);
    Exit;
  B2686:
    D.ResultWord(7);
    D.ResultWord(0);
    D.ResultWord(14);
    D.ResultWord(0);
    PC := 2692;
    D.Enter(25,D.Frame^);
    Exit;
  B2692:
    D.ResultWord(8);
    D.ResultWord(15);
    D.ResultWord(15);
    D.ResultWord(15);
    PC := 2698;
    D.Enter(25,D.Frame^);
    Exit;
  B2698:
    D.ResultWord(9);
    D.ResultWord(0);
    D.ResultWord(7);
    D.ResultWord(10);
    PC := 2704;
    D.Enter(25,D.Frame^);
    Exit;
  B2704:
    D.ResultWord(10);
    D.ResultWord(15);
    D.ResultWord(15);
    D.ResultWord(15);
    PC := 2710;
    D.Enter(25,D.Frame^);
    Exit;
  B2710:
    D.ResultWord(11);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(14);
    PC := 2716;
    D.Enter(25,D.Frame^);
    Exit;
  B2716:
    D.ResultWord(12);
    D.ResultWord(15);
    D.ResultWord(15);
    D.ResultWord(15);
    PC := 2722;
    D.Enter(25,D.Frame^);
    Exit;
  B2722:
    D.ResultWord(13);
    D.ResultWord(9);
    D.ResultWord(7);
    D.ResultWord(9);
    PC := 2728;
    D.Enter(25,D.Frame^);
    Exit;
  B2728:
    D.ResultWord(14);
    D.ResultWord(15);
    D.ResultWord(15);
    D.ResultWord(15);
    PC := 2734;
    D.Enter(25,D.Frame^);
    Exit;
  B2734:
    D.ResultWord(15);
    D.ResultWord(9);
    D.ResultWord(9);
    D.ResultWord(9);
    PC := 2740;
    D.Enter(25,D.Frame^);
    Exit;
  B2740:
    D.ResultWord(1);
    PC := 2743;
    D.Enter(24,D.Frame^);
    Exit;
  B2743:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine33;
  label B2744, B2750, B2751, B2758, B2762, B2768, B2770, B2774, B2782, B2786, B2792, B2796, B2802, B2804, B2808, B2816, B2820, B2822, B2824, B2837, B2852, B2867, B2882, B2886, B2921, B2926, B2931, B2947, B2952, B2969;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      2744: goto B2744;
      2750: goto B2750;
      2751: goto B2751;
      2758: goto B2758;
      2762: goto B2762;
      2768: goto B2768;
      2770: goto B2770;
      2774: goto B2774;
      2782: goto B2782;
      2786: goto B2786;
      2792: goto B2792;
      2796: goto B2796;
      2802: goto B2802;
      2804: goto B2804;
      2808: goto B2808;
      2816: goto B2816;
      2820: goto B2820;
      2822: goto B2822;
      2824: goto B2824;
      2837: goto B2837;
      2852: goto B2852;
      2867: goto B2867;
      2882: goto B2882;
      2886: goto B2886;
      2921: goto B2921;
      2926: goto B2926;
      2931: goto B2931;
      2947: goto B2947;
      2952: goto B2952;
      2969: goto B2969;
    else D.Trap('invalid continuation') end;
  B2744:
    D.Reserve(2);
    D.ResultWord(2);
    PC := 2750;
    D.Invoke(D.Target(4),5);
    Exit;
  B2750:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    begin D.Step(2751); goto B2751 end;
  B2751:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := v2 and (1);
    v4 := Ord(v3=0);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(2768); goto B2768 end end else begin D.Step(2758); goto B2758 end;
  B2758:
    D.ResultWord(2);
    PC := 2762;
    D.Invoke(D.Target(4),5);
    Exit;
  B2762:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Argument();
    v3 := LongInt(Int64(v2) - (v1));
    v4 := Ord(v3 > 1000);
    D.ResultWord(v4);
    begin D.Step(2768); goto B2768 end;
  B2768:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2751); goto B2751 end else begin D.Step(2770); goto B2770 end;
  B2770:
    D.ResultWord(2);
    PC := 2774;
    D.Invoke(D.Target(4),5);
    Exit;
  B2774:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Argument();
    v3 := LongInt(Int64(v2) - (v1));
    v4 := Ord(v3 > 1000);
    if v4=0 then begin D.Step(2786); goto B2786 end else begin D.Step(2782); goto B2782 end;
  B2782:
    D.Words[D.Global(10)] := 1;
    begin D.Step(2822); goto B2822 end;
  B2786:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := v2 and (1);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(2802); goto B2802 end end else begin D.Step(2792); goto B2792 end;
  B2792:
    D.ResultWord(2);
    PC := 2796;
    D.Invoke(D.Target(4),5);
    Exit;
  B2796:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Argument();
    v3 := LongInt(Int64(v2) - (v1));
    v4 := Ord(v3 > 1000);
    D.ResultWord(v4);
    begin D.Step(2802); goto B2802 end;
  B2802:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2786); goto B2786 end else begin D.Step(2804); goto B2804 end;
  B2804:
    D.ResultWord(2);
    PC := 2808;
    D.Invoke(D.Target(4),5);
    Exit;
  B2808:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Argument();
    v3 := LongInt(Int64(v2) - (v1));
    v4 := Ord(v3 > 1000);
    if v4=0 then begin D.Step(2820); goto B2820 end else begin D.Step(2816); goto B2816 end;
  B2816:
    D.Words[D.Global(10)] := 1;
    begin D.Step(2822); goto B2822 end;
  B2820:
    D.Words[D.Global(10)] := 0;
    begin D.Step(2822); goto B2822 end;
  B2822:
    PC := 2824;
    D.Enter(26,D.Frame^);
    Exit;
  B2824:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(480);
    D.ResultWord(360);
    D.ResultWord(2064384);
    PC := 2837;
    D.Enter(2,D.Frame^);
    Exit;
  B2837:
    v1 := D.Words[D.Global(2)];
    v2 := LongInt(Int64(v1) + (6));
    D.ResultWord(v2);
    D.ResultWord(480);
    D.ResultWord(360);
    D.ResultWord(2072576);
    PC := 2852;
    D.Enter(2,D.Frame^);
    Exit;
  B2852:
    v1 := D.Words[D.Global(2)];
    v2 := LongInt(Int64(v1) + (12));
    D.ResultWord(v2);
    D.ResultWord(480);
    D.ResultWord(360);
    D.ResultWord(2080768);
    PC := 2867;
    D.Enter(2,D.Frame^);
    Exit;
  B2867:
    v1 := D.Words[D.Global(2)];
    v2 := D.Check(Int64(v1)+18);
    D.ResultWord(v2);
    D.ResultWord(480);
    D.ResultWord(360);
    D.ResultWord(2088960);
    PC := 2882;
    D.Enter(2,D.Frame^);
    Exit;
  B2882:
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 3;
    begin D.Step(2886); goto B2886 end;
  B2886:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>3) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*6);
    D.Words[D.Check(Int64(v3)+2)] := 16;
    v4 := D.Words[D.Global(2)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    if (v5<0) or (v5>3) then D.Trap('range');
    v6 := D.Check(Int64(v4)+Int64(v5)*6);
    v7 := -(1);
    D.Words[D.Check(Int64(v6)+4)] := v7;
    v8 := D.Words[D.Global(2)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    if (v9<0) or (v9>3) then D.Trap('range');
    v10 := D.Check(Int64(v8)+Int64(v9)*6);
    D.Words[D.Check(Int64(v10)+5)] := 0;
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := LongInt(Int64(v11) + (1));
    D.Words[D.Check(D.Frame^+4)] := v12;
    v13 := D.Words[D.Check(D.Frame^+5)];
    v14 := Ord(v12 > v13);
    if v14=0 then begin D.Step(2886); goto B2886 end else begin D.Step(2921); goto B2921 end;
  B2921:
    v1 := D.ExternalWord(D.Target(1),2);
    D.ResultWord(v1);
    PC := 2926;
    D.Enter(17,D.Frame^);
    Exit;
  B2926:
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 63;
    begin D.Step(2931); goto B2931 end;
  B2931:
    v1 := D.Words[D.Global(13)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>63) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v2))] := 0;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+4)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(2931); goto B2931 end else begin D.Step(2947); goto B2947 end;
  B2947:
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 63;
    begin D.Step(2952); goto B2952 end;
  B2952:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>63) then D.Trap('range');
    v3 := -(1);
    D.Words[D.Check(Int64(v1)+(v2))] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(D.Frame^+4)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := Ord(v5 > v6);
    if v7=0 then begin D.Step(2952); goto B2952 end else begin D.Step(2969); goto B2969 end;
  B2969:
    v1 := D.Words[D.Global(7)];
    D.Words[D.Check(Int64(v1)+0)] := 267911168;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B2977, B3005;
  begin
    case PC of
      2977: goto B2977;
      3005: goto B3005;
    else D.Trap('invalid continuation') end;
  B2977:
    D.Words[D.Global(7)] := 2147483520;
    D.Words[D.Global(8)] := 2147483520;
    D.Words[D.Global(9)] := 2147483520;
    D.Words[D.Global(14)] := 2147483520;
    D.Words[D.Global(7)] := 2031616;
    D.Words[D.Global(9)] := 2031648;
    D.Words[D.Global(8)] := 2031632;
    PC := 3005;
    D.Enter(33,D.Frame^);
    Exit;
  B3005:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    136..136: Routine23;
    147..162: Routine2;
    176..176: Routine3;
    188..188: Routine1;
    203..272: Routine4;
    273..273: Routine5;
    294..379: Routine6;
    390..468: Routine7;
    486..486: Routine28;
    501..547: Routine29;
    548..640: Routine8;
    643..643: Routine30;
    658..704: Routine31;
    705..775: Routine9;
    778..836: Routine32;
    837..966: Routine10;
    967..1020: Routine11;
    1021..1111: Routine12;
    1112..1322: Routine14;
    1323..1471: Routine13;
    1472..2083: Routine15;
    2084..2084: Routine17;
    2094..2094: Routine16;
    2109..2150: Routine18;
    2163..2251: Routine19;
    2255..2357: Routine21;
    2361..2393: Routine20;
    2394..2443: Routine22;
    2446..2540: Routine24;
    2546..2546: Routine25;
    2564..2595: Routine27;
    2596..2743: Routine26;
    2744..2969: Routine33;
    2977..3005: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

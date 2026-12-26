unit ExAot555_Layout;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from cds/Layout.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init555(var Image: TCodeModule);
procedure Run555(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init555(var Image: TCodeModule);
  const DataBytes: array[0..291] of Byte = (
    76,97,121,111,117,116,0,0,227,1,0,0,68,2,0,0,68,2,0,0,68,2,0,0,231,1,0,0,239,1,0,0,
    250,1,0,0,2,2,0,0,13,2,0,0,21,2,0,0,32,2,0,0,40,2,0,0,59,2,0,0,51,2,0,0,
    69,7,0,0,150,6,0,0,150,6,0,0,150,6,0,0,87,6,0,0,92,6,0,0,100,6,0,0,105,6,0,0,
    113,6,0,0,118,6,0,0,126,6,0,0,131,6,0,0,144,6,0,0,139,6,0,0,22,6,0,0,189,5,0,0,
    189,5,0,0,189,5,0,0,126,5,0,0,131,5,0,0,139,5,0,0,144,5,0,0,152,5,0,0,157,5,0,0,
    165,5,0,0,170,5,0,0,183,5,0,0,178,5,0,0,67,114,101,97,116,105,110,103,32,102,114,111,110,116,46,46,
    46,0,0,0,76,97,121,111,117,116,105,110,103,46,46,46,0,0,0,0,67,111,109,101,32,98,97,99,107,46,46,46,
    0,0,0,0,26,9,0,0,138,8,0,0,56,0,0,0,160,0,0,0,166,0,0,0,211,0,0,0,144,1,0,0,
    128,2,0,0,10,4,0,0,16,4,0,0,126,4,0,0,49,5,0,0,110,7,0,0,76,7,0,0,4,0,0,0,
    32,0,0,0);

  begin with Image do begin
    Name := 'Layout'; Path := Name+'.pas';
    Pool := 57; Procs := 14; Code := Procs;
    Multi := 1; Extra := 32;
    Globals := 47; SetLength(Imports,15);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 564;
    Imports[1].Target := 561;
    Imports[2].Target := 559;
    Imports[3].Target := 850;
    Imports[4].Target := 550;
    Imports[5].Target := 560;
    Imports[6].Target := 569;
    Imports[7].Target := 567;
    Imports[8].Target := 568;
    Imports[9].Target := 851;
    Imports[10].Target := 729;
    Imports[11].Target := 846;
    Imports[12].Target := 847;
    Imports[13].Target := 55;
    Imports[14].Target := 556;
  end end;

procedure Run555(var PC: Integer; const D: TDirectContext);
  procedure Routine2;
  label B56, B68, B75, B85, B92, B102, B116, B124, B126, B134, B143, B145, B151, B156, B158;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      56: goto B56;
      68: goto B68;
      75: goto B75;
      85: goto B85;
      92: goto B92;
      102: goto B102;
      116: goto B116;
      124: goto B124;
      126: goto B126;
      134: goto B134;
      143: goto B143;
      145: goto B145;
      151: goto B151;
      156: goto B156;
      158: goto B158;
    else D.Trap('invalid continuation') end;
  B56:
    D.SaveValues();
    D.Reserve(6);
    D.Words[D.Check(D.Frame^+15)] := 2147483520;
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(102); goto B102 end else begin D.Step(68); goto B68 end;
  B68:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(8160) shr (v1 and 31)));
    if v2=0 then begin D.Step(85); goto B85 end else begin D.Step(75); goto B75 end;
  B75:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) - (5));
    v3 := LongInt(Int64(10) - (v2));
    v4 := v3 and (7);
    v5 := LongInt(Int64(v4) + (5));
    D.Words[D.Check(D.Frame^+5)] := v5;
    begin D.Step(85); goto B85 end;
  B85:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(8160) shr (v1 and 31)));
    if v2=0 then begin D.Step(102); goto B102 end else begin D.Step(92); goto B92 end;
  B92:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (5));
    v3 := LongInt(Int64(10) - (v2));
    v4 := v3 and (7);
    v5 := LongInt(Int64(v4) + (5));
    D.Words[D.Check(D.Frame^+4)] := v5;
    begin D.Step(102); goto B102 end;
  B102:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>31) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := Ord((Cardinal(v4)<32) and Odd(Cardinal(24576) shr (v4 and 31)));
    if v5=0 then begin D.Step(134); goto B134 end else begin D.Step(116); goto B116 end;
  B116:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.ExternalWord(D.Target(11),2);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 124;
    D.Invoke(D.Target(11),7);
    Exit;
  B124:
    v1 := D.Argument();
    if v1=0 then begin D.Step(151); goto B151 end else begin D.Step(126); goto B126 end;
  B126:
    v1 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v1)],1000);
    begin D.Step(151); goto B151 end;
  B134:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.ExternalWord(D.Target(11),2);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 143;
    D.Invoke(D.Target(11),6);
    Exit;
  B143:
    v1 := D.Argument();
    if v1=0 then begin D.Step(151); goto B151 end else begin D.Step(145); goto B145 end;
  B145:
    v1 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v1)],1000);
    begin D.Step(151); goto B151 end;
  B151:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(158); goto B158 end else begin D.Step(156); goto B156 end;
  B156:
    D.Words[D.Check(D.Frame^+9)] := 1;
    begin D.Step(158); goto B158 end;
  B158:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B160;
  var v1, v2: LongInt;
  begin
    case PC of
      160: goto B160;
    else D.Trap('invalid continuation') end;
  B160:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B166, B180, B184, B193, B195, B207, B209, B210;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      166: goto B166;
      180: goto B180;
      184: goto B184;
      193: goto B193;
      195: goto B195;
      207: goto B207;
      209: goto B209;
      210: goto B210;
    else D.Trap('invalid continuation') end;
  B166:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.ExternalWord(D.Target(11),2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 180;
    D.Invoke(D.Target(11),1);
    Exit;
  B180:
    v1 := D.Argument();
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(13) shr (v1 and 31)));
    if v2=0 then begin D.ResultWord(0); begin D.Step(210); goto B210 end end else begin D.Step(184); goto B184 end;
  B184:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.ExternalWord(D.Target(11),2);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 193;
    D.Invoke(D.Target(11),6);
    Exit;
  B193:
    v1 := D.Argument();
    if v1=0 then begin D.ResultWord(0); begin D.Step(209); goto B209 end end else begin D.Step(195); goto B195 end;
  B195:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(2) + (v1));
    D.ResultWord(v2);
    D.SaveValues();
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.ExternalWord(D.Target(11),2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 207;
    D.Invoke(D.Target(11),8);
    Exit;
  B207:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := Ord((Cardinal(v3)<32) and Odd(Cardinal(v2) shr (v3 and 31)));
    D.ResultWord(v4);
    begin D.Step(209); goto B209 end;
  B209:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    D.ResultWord(v2);
    begin D.Step(210); goto B210 end;
  B210:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B211, B222, B230, B232, B242, B246, B247, B260, B271, B277, B281, B290, B298, B302, B310, B311, B327, B338, B341, B351, B352, B362, B363, B369, B373, B376, B380, B383, B385, B396, B398, B399;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      211: goto B211;
      222: goto B222;
      230: goto B230;
      232: goto B232;
      242: goto B242;
      246: goto B246;
      247: goto B247;
      260: goto B260;
      271: goto B271;
      277: goto B277;
      281: goto B281;
      290: goto B290;
      298: goto B298;
      302: goto B302;
      310: goto B310;
      311: goto B311;
      327: goto B327;
      338: goto B338;
      341: goto B341;
      351: goto B351;
      352: goto B352;
      362: goto B362;
      363: goto B363;
      369: goto B369;
      373: goto B373;
      376: goto B376;
      380: goto B380;
      383: goto B383;
      385: goto B385;
      396: goto B396;
      398: goto B398;
      399: goto B399;
    else D.Trap('invalid continuation') end;
  B211:
    D.SaveValues();
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(21)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(247); goto B247 end else begin D.Step(222); goto B222 end;
  B222:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.ExternalWord(D.Target(11),2);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 230;
    D.Invoke(D.Target(11),7);
    Exit;
  B230:
    v1 := D.Argument();
    if v1=0 then begin D.Step(247); goto B247 end else begin D.Step(232); goto B232 end;
  B232:
    D.ResultWord(1);
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.ExternalWord(D.Target(11),2);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 242;
    D.Invoke(D.Target(11),8);
    Exit;
  B242:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := Ord((Cardinal(v3)<32) and Odd(Cardinal(v2) shr (v3 and 31)));
    if v4=0 then begin D.Step(247); goto B247 end else begin D.Step(246); goto B246 end;
  B246:
    D.ReturnFrame();
    Exit;
  B247:
    v1 := D.Words[D.Global(22)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Global(19)];
    v3 := D.Words[D.Global(20)];
    v4 := D.Words[D.Global(21)];
    v5 := D.Words[D.Global(23)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 260;
    D.Enter(2,D.Frame^);
    Exit;
  B260:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) + (v2));
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Global(24)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 271;
    D.Invoke(D.Target(10),3);
    Exit;
  B271:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(363); goto B363 end else begin D.Step(277); goto B277 end;
  B277:
    v1 := D.Words[D.Global(25)];
    if v1<>0 then begin D.ResultWord(1); begin D.Step(290); goto B290 end end else begin D.Step(281); goto B281 end;
  B281:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.ExternalWord(D.Target(11),2);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 290;
    D.Invoke(D.Target(11),6);
    Exit;
  B290:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(24576) shr (v2 and 31)));
    if v3=0 then begin D.Step(311); goto B311 end else begin D.Step(298); goto B298 end;
  B298:
    v1 := D.Words[D.Global(25)];
    if v1<>0 then begin D.ResultWord(1); begin D.Step(310); goto B310 end end else begin D.Step(302); goto B302 end;
  B302:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.ExternalWord(D.Target(11),2);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 310;
    D.Invoke(D.Target(11),7);
    Exit;
  B310:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+10)] := v1;
    begin D.Step(311); goto B311 end;
  B311:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Global(24)];
    v8 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 327;
    D.Invoke(D.Target(10),1);
    Exit;
  B327:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.ExternalWord(D.Target(11),2);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 338;
    D.Invoke(D.Target(11),1);
    Exit;
  B338:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(352); goto B352 end else begin D.Step(341); goto B341 end;
  B341:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.ExternalWord(D.Target(11),2);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(2);
    PC := 351;
    D.Invoke(D.Target(11),2);
    Exit;
  B351:
    D.ReturnFrame();
    Exit;
  B352:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.ExternalWord(D.Target(11),2);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(3);
    PC := 362;
    D.Invoke(D.Target(11),2);
    Exit;
  B362:
    D.ReturnFrame();
    Exit;
  B363:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(399); goto B399 end else begin D.Step(369); goto B369 end;
  B369:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    if v2=0 then begin D.Step(376); goto B376 end else begin D.Step(373); goto B373 end;
  B373:
    D.Trap('TRAP 72');
    Exit;
  B376:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    if v2<>0 then begin D.ResultWord(1); begin D.Step(383); goto B383 end end else begin D.Step(380); goto B380 end;
  B380:
    v1 := D.Words[D.Global(25)];
    v2 := Ord(v1=0);
    D.ResultWord(v2);
    begin D.Step(383); goto B383 end;
  B383:
    v1 := D.Argument();
    if v1=0 then begin D.Step(399); goto B399 end else begin D.Step(385); goto B385 end;
  B385:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+3)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+4)] := v4;
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    D.ResultWord(v5);
    if v6<>0 then begin D.ResultWord(1); begin D.Step(398); goto B398 end end else begin D.Step(396); goto B396 end;
  B396:
    v1 := D.Words[D.Global(25)];
    D.ResultWord(v1);
    begin D.Step(398); goto B398 end;
  B398:
    v1 := D.Argument();
    v2 := D.Argument();
    D.Words[D.Check(Int64(v2)+7)] := v1;
    begin D.Step(399); goto B399 end;
  B399:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B400, B412, B415, B418, B421, B449, B452, B468, B472, B480, B483, B487, B495, B506, B514, B525, B533, B544, B552, B563, B571, B579, B580, B583, B595, B601, B612, B618, B621, B624, B638;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      400: goto B400;
      412: goto B412;
      415: goto B415;
      418: goto B418;
      421: goto B421;
      449: goto B449;
      452: goto B452;
      468: goto B468;
      472: goto B472;
      480: goto B480;
      483: goto B483;
      487: goto B487;
      495: goto B495;
      506: goto B506;
      514: goto B514;
      525: goto B525;
      533: goto B533;
      544: goto B544;
      552: goto B552;
      563: goto B563;
      571: goto B571;
      579: goto B579;
      580: goto B580;
      583: goto B583;
      595: goto B595;
      601: goto B601;
      612: goto B612;
      618: goto B618;
      621: goto B621;
      624: goto B624;
      638: goto B638;
    else D.Trap('invalid continuation') end;
  B400:
    D.Reserve(3);
    v1 := D.Pool()+2;
    D.Words[D.Check(D.Frame^+6)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Global(15)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    if v3=0 then begin D.ResultWord(0); begin D.Step(415); goto B415 end end else begin D.Step(412); goto B412 end;
  B412:
    v1 := D.Words[D.Global(16)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.ResultWord(v2);
    begin D.Step(415); goto B415 end;
  B415:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(421); goto B421 end else begin D.Step(418); goto B418 end;
  B418:
    D.Trap('TRAP 72');
    Exit;
  B421:
    v1 := D.Words[D.Global(15)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Words[D.Global(12)] := v2;
    v3 := D.Words[D.Global(15)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Global(19)] := v4;
    v5 := D.Words[D.Global(15)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    D.Words[D.Global(20)] := v6;
    v7 := D.Words[D.Global(15)];
    v8 := D.Words[D.Check(Int64(v7)+2)];
    D.Words[D.Global(21)] := v8;
    v9 := D.Words[D.Global(15)];
    v10 := D.Words[D.Check(Int64(v9)+4)];
    D.Words[D.Global(23)] := v10;
    v11 := D.Words[D.Global(16)];
    v12 := D.Words[D.Check(Int64(v11)+5)];
    D.Words[D.Global(24)] := v12;
    v13 := D.Words[D.Global(15)];
    v14 := D.Words[D.Check(Int64(v13)+7)];
    if v14<>0 then begin D.ResultWord(1); begin D.Step(452); goto B452 end end else begin D.Step(449); goto B449 end;
  B449:
    v1 := D.Words[D.Global(16)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.ResultWord(v2);
    begin D.Step(452); goto B452 end;
  B452:
    v1 := D.Argument();
    D.Words[D.Global(25)] := v1;
    v2 := D.Words[D.Global(19)];
    v3 := D.Words[D.Global(20)];
    v4 := D.Words[D.Global(21)];
    v5 := D.ExternalWord(D.Target(11),2);
    v6 := D.Words[D.Global(23)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 468;
    D.Invoke(D.Target(11),2);
    Exit;
  B468:
    v1 := D.Words[D.Global(16)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    begin D.Step(472); goto B472 end;
  B472:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (1));
    v3 := Ord((v2>=0) and (v2<=13));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(579); goto B579 end else begin D.Step(480); goto B480 end;
  B480:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B483:
    v1 := D.Global(13);
    Dec(D.Words[D.Check(v1)],1);
    D.ReturnFrame();
    Exit;
  B487:
    v1 := D.Global(19);
    Dec(D.Words[D.Check(v1)],1);
    D.Words[D.Global(23)] := 9;
    begin D.Step(583); goto B583 end;
  B495:
    v1 := D.Global(19);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Global(20);
    Dec(D.Words[D.Check(v2)],1);
    D.Words[D.Global(23)] := 10;
    begin D.Step(583); goto B583 end;
  B506:
    v1 := D.Global(20);
    Dec(D.Words[D.Check(v1)],1);
    D.Words[D.Global(23)] := 11;
    begin D.Step(583); goto B583 end;
  B514:
    v1 := D.Global(19);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Global(20);
    Dec(D.Words[D.Check(v2)],1);
    D.Words[D.Global(23)] := 12;
    begin D.Step(583); goto B583 end;
  B525:
    v1 := D.Global(19);
    Inc(D.Words[D.Check(v1)],1);
    D.Words[D.Global(23)] := 5;
    begin D.Step(583); goto B583 end;
  B533:
    v1 := D.Global(19);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Global(20);
    Inc(D.Words[D.Check(v2)],1);
    D.Words[D.Global(23)] := 6;
    begin D.Step(583); goto B583 end;
  B544:
    v1 := D.Global(20);
    Inc(D.Words[D.Check(v1)],1);
    D.Words[D.Global(23)] := 7;
    begin D.Step(583); goto B583 end;
  B552:
    v1 := D.Global(19);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Global(20);
    Inc(D.Words[D.Check(v2)],1);
    D.Words[D.Global(23)] := 8;
    begin D.Step(583); goto B583 end;
  B563:
    v1 := D.Global(21);
    Dec(D.Words[D.Check(v1)],1);
    D.Words[D.Global(23)] := 13;
    begin D.Step(583); goto B583 end;
  B571:
    v1 := D.Global(21);
    Inc(D.Words[D.Check(v1)],1);
    D.Words[D.Global(23)] := 14;
    begin D.Step(583); goto B583 end;
  B579:
    v1 := D.Argument();
    begin D.Step(580); goto B580 end;
  B580:
    D.Trap('TRAP 69');
    Exit;
  B583:
    v1 := D.Words[D.Global(19)];
    v2 := D.Words[D.Global(20)];
    v3 := D.Words[D.Global(21)];
    v4 := D.ExternalWord(D.Target(11),2);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 595;
    D.Invoke(D.Target(11),1);
    Exit;
  B595:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := Ord(v1 = 3);
    if v2=0 then begin D.Step(624); goto B624 end else begin D.Step(601); goto B601 end;
  B601:
    v1 := D.Words[D.Global(19)];
    v2 := D.Words[D.Global(20)];
    v3 := D.Words[D.Global(21)];
    v4 := D.Words[D.Global(24)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 612;
    D.Invoke(D.Target(10),3);
    Exit;
  B612:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(621); goto B621 end else begin D.Step(618); goto B618 end;
  B618:
    D.Trap('TRAP 72');
    Exit;
  B621:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    begin D.Step(624); goto B624 end;
  B624:
    v1 := D.Words[D.Global(19)];
    v2 := D.Words[D.Global(20)];
    v3 := D.Words[D.Global(21)];
    v4 := D.ExternalWord(D.Target(11),2);
    v5 := D.Words[D.Global(23)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 638;
    D.Invoke(D.Target(11),2);
    Exit;
  B638:
    begin D.Step(472); goto B472 end;
  end;
  procedure Routine7;
  label B640, B667, B670, B674, B686, B689, B691, B692, B693, B698, B699, B733, B734, B747, B754, B757, B769, B773, B784, B790, B793, B797, B808, B815, B819, B821, B831, B841, B847, B853, B856, B859, B873, B880, B883, B904, B913, B915, B925, B934, B936, B946, B955, B957, B967, B976, B978, B988, B994, B1000, B1002, B1009, B1015, B1021, B1024, B1031;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      640: goto B640;
      667: goto B667;
      670: goto B670;
      674: goto B674;
      686: goto B686;
      689: goto B689;
      691: goto B691;
      692: goto B692;
      693: goto B693;
      698: goto B698;
      699: goto B699;
      733: goto B733;
      734: goto B734;
      747: goto B747;
      754: goto B754;
      757: goto B757;
      769: goto B769;
      773: goto B773;
      784: goto B784;
      790: goto B790;
      793: goto B793;
      797: goto B797;
      808: goto B808;
      815: goto B815;
      819: goto B819;
      821: goto B821;
      831: goto B831;
      841: goto B841;
      847: goto B847;
      853: goto B853;
      856: goto B856;
      859: goto B859;
      873: goto B873;
      880: goto B880;
      883: goto B883;
      904: goto B904;
      913: goto B913;
      915: goto B915;
      925: goto B925;
      934: goto B934;
      936: goto B936;
      946: goto B946;
      955: goto B955;
      957: goto B957;
      967: goto B967;
      976: goto B976;
      978: goto B978;
      988: goto B988;
      994: goto B994;
      1000: goto B1000;
      1002: goto B1002;
      1009: goto B1009;
      1015: goto B1015;
      1021: goto B1021;
      1024: goto B1024;
      1031: goto B1031;
    else D.Trap('invalid continuation') end;
  B640:
    D.Reserve(7);
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    D.Words[D.Global(14)] := 0;
    D.Words[D.Global(18)] := 100000000;
    v1 := D.ExternalWord(D.Target(11),4);
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.ExternalWord(D.Target(11),5);
    v4 := LongInt(Int64(v3) - (1));
    D.Words[D.Check(D.Frame^+7)] := v4;
    begin D.Step(667); goto B667 end;
  B667:
    PC := 670;
    D.Invoke(D.Target(10),5);
    Exit;
  B670:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Global(14)];
    if v2=0 then begin D.Step(693); goto B693 end else begin D.Step(674); goto B674 end;
  B674:
    v1 := D.Words[D.Global(17)];
    v2 := D.Words[D.Global(18)];
    v3 := D.Words[D.Global(22)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := D.Check(Int64(v4)+100);
    v6 := Ord(v1 < v5);
    if v6<>0 then begin D.ResultWord(1); begin D.Step(689); goto B689 end end else begin D.Step(686); goto B686 end;
  B686:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 = 2147483520);
    D.ResultWord(v2);
    begin D.Step(689); goto B689 end;
  B689:
    v1 := D.Argument();
    if v1=0 then begin D.Step(693); goto B693 end else begin D.Step(691); goto B691 end;
  B691:
    PC := 692;
    D.Enter(6,D.Frame^);
    Exit;
  B692:
    D.ReturnFrame();
    Exit;
  B693:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(699); goto B699 end else begin D.Step(698); goto B698 end;
  B698:
    D.ReturnFrame();
    Exit;
  B699:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Global(19)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.Words[D.Global(20)] := v4;
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    D.Words[D.Global(21)] := v6;
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    D.Words[D.Global(22)] := v8;
    v9 := D.Words[D.Check(D.Frame^+9)];
    v10 := D.Words[D.Check(Int64(v9)+5)];
    D.Words[D.Global(24)] := v10;
    v11 := D.Words[D.Check(D.Frame^+9)];
    v12 := D.Words[D.Check(Int64(v11)+4)];
    D.Words[D.Global(23)] := v12;
    v13 := D.Words[D.Check(D.Frame^+9)];
    v14 := D.Words[D.Check(Int64(v13)+7)];
    D.Words[D.Global(25)] := v14;
    v15 := D.Words[D.Global(22)];
    v16 := D.Words[D.Global(3)];
    v17 := Ord(v15 > v16);
    if v17=0 then begin D.Step(734); goto B734 end else begin D.Step(733); goto B733 end;
  B733:
    D.ReturnFrame();
    Exit;
  B734:
    v1 := D.Words[D.Global(19)];
    v2 := D.Words[D.Global(20)];
    v3 := D.Words[D.Global(21)];
    v4 := D.Words[D.Global(22)];
    v5 := D.Words[D.Global(23)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 747;
    D.Invoke(D.Target(14),2);
    Exit;
  B747:
    v1 := D.Words[D.Global(21)];
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(3) shr (v1 and 31)));
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(757); goto B757 end else begin D.Step(754); goto B754 end;
  B754:
    D.Trap('TRAP 72');
    Exit;
  B757:
    v1 := D.Words[D.Global(19)];
    v2 := D.Words[D.Global(20)];
    v3 := D.Words[D.Global(21)];
    v4 := D.ExternalWord(D.Target(11),2);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 769;
    D.Invoke(D.Target(11),1);
    Exit;
  B769:
    v1 := D.Argument();
    v2 := Ord(v1 = 3);
    if v2=0 then begin D.Step(847); goto B847 end else begin D.Step(773); goto B773 end;
  B773:
    v1 := D.Words[D.Global(19)];
    v2 := D.Words[D.Global(20)];
    v3 := D.Words[D.Global(21)];
    v4 := D.Words[D.Global(24)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 784;
    D.Invoke(D.Target(10),4);
    Exit;
  B784:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(793); goto B793 end else begin D.Step(790); goto B790 end;
  B790:
    D.Trap('TRAP 72');
    Exit;
  B793:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    if v2=0 then begin D.Step(831); goto B831 end else begin D.Step(797); goto B797 end;
  B797:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := LongInt(Int64(v2) + (v4));
    D.ResultWord(v5);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := D.Words[D.Check(Int64(v6)+4)];
    v8 := D.Words[D.Check(D.Frame^+9)];
    v9 := D.Words[D.Check(Int64(v8)+4)];
    D.ResultWord(v7);
    D.ResultWord(v9);
    PC := 808;
    D.Enter(3,D.Frame^);
    Exit;
  B808:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) + (v2));
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := D.Words[D.Global(14)];
    v6 := Ord(v5=0);
    if v6<>0 then begin D.ResultWord(1); begin D.Step(819); goto B819 end end else begin D.Step(815); goto B815 end;
  B815:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Global(17)];
    v3 := Ord(v1 < v2);
    D.ResultWord(v3);
    begin D.Step(819); goto B819 end;
  B819:
    v1 := D.Argument();
    if v1=0 then begin D.Step(831); goto B831 end else begin D.Step(821); goto B821 end;
  B821:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Global(15)] := v1;
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Global(16)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Global(17)] := v3;
    D.Words[D.Global(14)] := 1;
    begin D.Step(831); goto B831 end;
  B831:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v1)+6)] := 1;
    v2 := D.Words[D.Global(18)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := Ord(v2 > v4);
    if v5=0 then begin D.Step(873); goto B873 end else begin D.Step(841); goto B841 end;
  B841:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Global(18)] := v2;
    begin D.Step(873); goto B873 end;
  B847:
    v1 := D.Words[D.Global(23)];
    v2 := Ord(v1 = 3);
    if v2=0 then begin D.Step(856); goto B856 end else begin D.Step(853); goto B853 end;
  B853:
    D.Trap('TRAP 72');
    Exit;
  B856:
    PC := 859;
    D.Invoke(D.Target(10),6);
    Exit;
  B859:
    v1 := D.Words[D.Global(19)];
    v2 := D.Words[D.Global(20)];
    v3 := D.Words[D.Global(21)];
    v4 := D.ExternalWord(D.Target(11),2);
    v5 := D.Words[D.Global(23)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 873;
    D.Invoke(D.Target(11),2);
    Exit;
  B873:
    v1 := D.Words[D.Global(21)];
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(3) shr (v1 and 31)));
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(883); goto B883 end else begin D.Step(880); goto B880 end;
  B880:
    D.Trap('TRAP 72');
    Exit;
  B883:
    v1 := D.Words[D.Global(19)];
    v2 := Ord(v1 > 0);
    v3 := D.Words[D.Global(19)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := Ord(v3 < v4);
    v6 := v2 and (v5);
    v7 := D.Words[D.Global(20)];
    v8 := Ord(v7 > 0);
    v9 := v6 and (v8);
    v10 := D.Words[D.Global(20)];
    v11 := D.Words[D.Check(D.Frame^+7)];
    v12 := Ord(v10 < v11);
    v13 := v9 and (v12);
    if v13=0 then begin D.Step(667); goto B667 end else begin D.Step(904); goto B904 end;
  B904:
    v1 := D.Words[D.Global(19)];
    v2 := LongInt(Int64(v1) - (1));
    v3 := D.Words[D.Global(20)];
    v4 := D.Words[D.Global(21)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 913;
    D.Enter(4,D.Frame^);
    Exit;
  B913:
    v1 := D.Argument();
    if v1=0 then begin D.Step(925); goto B925 end else begin D.Step(915); goto B915 end;
  B915:
    v1 := D.Words[D.Global(19)];
    v2 := LongInt(Int64(v1) - (1));
    v3 := D.Words[D.Global(20)];
    v4 := D.Words[D.Global(21)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(9);
    PC := 925;
    D.Enter(5,D.Frame^);
    Exit;
  B925:
    v1 := D.Words[D.Global(19)];
    v2 := D.Words[D.Global(20)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := D.Words[D.Global(21)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 934;
    D.Enter(4,D.Frame^);
    Exit;
  B934:
    v1 := D.Argument();
    if v1=0 then begin D.Step(946); goto B946 end else begin D.Step(936); goto B936 end;
  B936:
    v1 := D.Words[D.Global(19)];
    v2 := D.Words[D.Global(20)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := D.Words[D.Global(21)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(11);
    PC := 946;
    D.Enter(5,D.Frame^);
    Exit;
  B946:
    v1 := D.Words[D.Global(19)];
    v2 := D.Words[D.Global(20)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Global(21)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 955;
    D.Enter(4,D.Frame^);
    Exit;
  B955:
    v1 := D.Argument();
    if v1=0 then begin D.Step(967); goto B967 end else begin D.Step(957); goto B957 end;
  B957:
    v1 := D.Words[D.Global(19)];
    v2 := D.Words[D.Global(20)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Global(21)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(7);
    PC := 967;
    D.Enter(5,D.Frame^);
    Exit;
  B967:
    v1 := D.Words[D.Global(19)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Global(20)];
    v4 := D.Words[D.Global(21)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 976;
    D.Enter(4,D.Frame^);
    Exit;
  B976:
    v1 := D.Argument();
    if v1=0 then begin D.Step(988); goto B988 end else begin D.Step(978); goto B978 end;
  B978:
    v1 := D.Words[D.Global(19)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Global(20)];
    v4 := D.Words[D.Global(21)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(5);
    PC := 988;
    D.Enter(5,D.Frame^);
    Exit;
  B988:
    v1 := D.Words[D.Global(21)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(1009); goto B1009 end else begin D.Step(994); goto B994 end;
  B994:
    v1 := D.Words[D.Global(19)];
    v2 := D.Words[D.Global(20)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1000;
    D.Enter(4,D.Frame^);
    Exit;
  B1000:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1009); goto B1009 end else begin D.Step(1002); goto B1002 end;
  B1002:
    v1 := D.Words[D.Global(19)];
    v2 := D.Words[D.Global(20)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(13);
    PC := 1009;
    D.Enter(5,D.Frame^);
    Exit;
  B1009:
    v1 := D.Words[D.Global(21)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(667); goto B667 end else begin D.Step(1015); goto B1015 end;
  B1015:
    v1 := D.Words[D.Global(19)];
    v2 := D.Words[D.Global(20)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 1021;
    D.Enter(4,D.Frame^);
    Exit;
  B1021:
    v1 := D.Argument();
    if v1=0 then begin D.Step(667); goto B667 end else begin D.Step(1024); goto B1024 end;
  B1024:
    v1 := D.Words[D.Global(19)];
    v2 := D.Words[D.Global(20)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(1);
    D.ResultWord(14);
    PC := 1031;
    D.Enter(5,D.Frame^);
    Exit;
  B1031:
    begin D.Step(667); goto B667 end;
  end;
  procedure Routine8;
  label B1034;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1034: goto B1034;
    else D.Trap('invalid continuation') end;
  B1034:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B1040, B1047, B1056, B1076, B1092, B1094, B1096, B1114, B1118, B1121, B1127, B1137;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      1040: goto B1040;
      1047: goto B1047;
      1056: goto B1056;
      1076: goto B1076;
      1092: goto B1092;
      1094: goto B1094;
      1096: goto B1096;
      1114: goto B1114;
      1118: goto B1118;
      1121: goto B1121;
      1127: goto B1127;
      1137: goto B1137;
    else D.Trap('invalid continuation') end;
  B1040:
    D.Reserve(2);
    v1 := D.ExternalWord(D.Target(13),9);
    if v1<>0 then begin D.ResultWord(1); begin D.Step(1092); goto B1092 end end else begin D.Step(1047); goto B1047 end;
  B1047:
    v1 := D.ExternalWord(D.Target(13),8);
    v2 := D.Words[D.Global(27)];
    v3 := v1 and (v2);
    v4 := Ord(v3=0);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(1092); goto B1092 end end else begin D.Step(1056); goto B1056 end;
  B1056:
    v1 := D.ExternalWord(D.Target(13),2);
    D.Store(v1);
    v2 := D.ExternalWord(D.Target(13),4);
    v3 := D.ExternalWord(D.Target(13),3);
    v4 := D.ExternalWord(D.Target(13),5);
    v5 := D.Words[D.Global(28)];
    v6 := D.Words[D.Global(29)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 1076;
    D.Invoke(D.Target(9),13);
    Exit;
  B1076:
    D.Release(1);
    v1 := D.Words[D.Global(26)];
    v2 := D.ExternalWord(D.Target(13),6);
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Global(26)];
    v5 := D.ExternalWord(D.Target(13),6);
    v6 := LongInt(Int64(v4) + (v5));
    v7 := LongInt(Int64(v3) * (v6));
    v8 := D.Argument();
    v9 := Ord(v8 > v7);
    D.ResultWord(v9);
    begin D.Step(1092); goto B1092 end;
  B1092:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1096); goto B1096 end else begin D.Step(1094); goto B1094 end;
  B1094:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1096:
    v1 := D.ExternalWord(D.Target(13),13);
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.ExternalWord(D.Target(13),12);
    D.Words[D.Check(D.Frame^+4)] := v3;
    v4 := D.ExternalWord(D.Target(13),13);
    v5 := D.Token(0,8);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1114;
    D.Invoke(D.Target(11),12);
    Exit;
  B1114:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1118;
    D.Invoke(D.Target(13),6);
    Exit;
  B1118:
    PC := 1121;
    D.Invoke(D.Target(9),2);
    Exit;
  B1121:
    v1 := D.Global(30);
    Inc(D.Words[D.Check(v1)],1);
    PC := 1127;
    D.Invoke(D.Target(11),13);
    Exit;
  B1127:
    v1 := D.ExternalWord(D.Target(13),13);
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.ExternalWord(D.Target(13),13);
    D.ResultWord(v2);
    PC := 1137;
    D.Invoke(D.Target(9),12);
    Exit;
  B1137:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+7)] := v2;
    v4 := D.Global(2);
    v5 := D.ExternalWord(D.Target(13),13);
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := LongInt(Int64(v6) - (v7));
    Inc(D.Words[D.Check(v4)],v8);
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B1150, B1164, B1222, B1279, B1328;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25: LongInt;
  begin
    case PC of
      1150: goto B1150;
      1164: goto B1164;
      1222: goto B1222;
      1279: goto B1279;
      1328: goto B1328;
    else D.Trap('invalid continuation') end;
  B1150:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Global(7)];
    v5 := LongInt(Int64(v4) + (8));
    Inc(D.Words[D.Check(v5)],1);
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := Ord(v6 < 0);
    if v7=0 then begin D.Step(1222); goto B1222 end else begin D.Step(1164); goto B1164 end;
  B1164:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) * (24));
    v3 := D.ExternalWord(D.Target(7),2);
    v4 := D.Words[D.Global(5)];
    if (v4<0) or (v4>31) then D.Trap('range');
    v5 := LongInt(Cardinal(v4) shl (3 and 31));
    v6 := LongInt(Int64(v3) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+5)];
    v8 := LongInt(Int64(v2) + (v7));
    D.Words[D.ExternalAddress(D.Target(9),2)] := v8;
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := LongInt(Int64(v9) * (24));
    v11 := D.ExternalWord(D.Target(7),2);
    v12 := D.Words[D.Global(5)];
    if (v12<0) or (v12>31) then D.Trap('range');
    v13 := LongInt(Cardinal(v12) shl (3 and 31));
    v14 := LongInt(Int64(v11) + (v13));
    v15 := D.Words[D.Check(Int64(v14)+6)];
    v16 := LongInt(Int64(v10) + (v15));
    D.Words[D.ExternalAddress(D.Target(9),3)] := v16;
    D.Words[D.Check(D.Frame^+8)] := 3;
    v17 := D.ExternalWord(D.Target(7),2);
    v18 := D.Words[D.Global(5)];
    if (v18<0) or (v18>31) then D.Trap('range');
    v19 := LongInt(Cardinal(v18) shl (3 and 31));
    v20 := LongInt(Int64(v17) + (v19));
    v21 := D.Words[D.Check(Int64(v20)+1)];
    v22 := LongInt(Int64(v21) + (8));
    v23 := LongInt(Int64(v22) + (2));
    D.Words[D.Check(D.Frame^+7)] := v23;
    begin D.Step(1279); goto B1279 end;
  B1222:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) * (24));
    v3 := D.ExternalWord(D.Target(7),2);
    v4 := D.Words[D.Global(5)];
    if (v4<0) or (v4>31) then D.Trap('range');
    v5 := LongInt(Cardinal(v4) shl (3 and 31));
    v6 := LongInt(Int64(v3) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+3)];
    v8 := LongInt(Int64(v2) + (v7));
    D.Words[D.ExternalAddress(D.Target(9),2)] := v8;
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := LongInt(Int64(v9) * (24));
    v11 := D.ExternalWord(D.Target(7),2);
    v12 := D.Words[D.Global(5)];
    if (v12<0) or (v12>31) then D.Trap('range');
    v13 := LongInt(Cardinal(v12) shl (3 and 31));
    v14 := LongInt(Int64(v11) + (v13));
    v15 := D.Words[D.Check(Int64(v14)+4)];
    v16 := LongInt(Int64(v10) + (v15));
    D.Words[D.ExternalAddress(D.Target(9),3)] := v16;
    v17 := D.Words[D.Check(D.Frame^+4)];
    if Cardinal(v17)>31 then D.Trap('set element');
    v18 := LongInt(Cardinal(1) shl v17);
    D.Words[D.Check(D.Frame^+8)] := v18;
    v19 := D.ExternalWord(D.Target(7),2);
    v20 := D.Words[D.Global(5)];
    if (v20<0) or (v20>31) then D.Trap('range');
    v21 := LongInt(Cardinal(v20) shl (3 and 31));
    v22 := LongInt(Int64(v19) + (v21));
    v23 := D.Words[D.Check(Int64(v22)+0)];
    v24 := LongInt(Int64(v23) + (8));
    v25 := LongInt(Int64(v24) + (2));
    D.Words[D.Check(D.Frame^+7)] := v25;
    begin D.Step(1279); goto B1279 end;
  B1279:
    v1 := D.ExternalWord(D.Target(9),2);
    D.Words[D.Global(28)] := v1;
    v2 := D.ExternalWord(D.Target(9),3);
    D.Words[D.Global(29)] := v2;
    v3 := D.ExternalWord(D.Target(9),2);
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := LongInt(Int64(v3) + (v4));
    D.Words[D.ExternalAddress(D.Target(9),4)] := v5;
    v6 := D.ExternalWord(D.Target(9),3);
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := LongInt(Int64(v6) + (v7));
    D.Words[D.ExternalAddress(D.Target(9),5)] := v8;
    v9 := D.ExternalAddress(D.Target(9),2);
    v10 := D.Words[D.Check(D.Frame^+7)];
    Dec(D.Words[D.Check(v9)],v10);
    v11 := D.ExternalAddress(D.Target(9),3);
    v12 := D.Words[D.Check(D.Frame^+7)];
    Dec(D.Words[D.Check(v11)],v12);
    v13 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Global(27)] := v13;
    v14 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Global(26)] := v14;
    v15 := D.Words[D.Global(6)];
    v16 := D.Token(0,9);
    D.ResultWord(v15);
    D.ResultWord(v16);
    PC := 1328;
    D.Invoke(D.Target(9),11);
    Exit;
  B1328:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B1329, B1361, B1379, B1386, B1393, B1401, B1404, B1406, B1411, B1419, B1424, B1432, B1437, B1445, B1450, B1458, B1463, B1468, B1469, B1472, B1484, B1490, B1500, B1504, B1511, B1521, B1523, B1530, B1542, B1544, B1551, B1558, B1564, B1566, B1593, B1596, B1603, B1610, B1618, B1621, B1623, B1628, B1636, B1641, B1649, B1654, B1662, B1667, B1675, B1680, B1685, B1686, B1689, B1701, B1707, B1717, B1721, B1726, B1768, B1802, B1804, B1806, B1840, B1841, B1853, B1861;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18: LongInt;
  begin
    case PC of
      1329: goto B1329;
      1361: goto B1361;
      1379: goto B1379;
      1386: goto B1386;
      1393: goto B1393;
      1401: goto B1401;
      1404: goto B1404;
      1406: goto B1406;
      1411: goto B1411;
      1419: goto B1419;
      1424: goto B1424;
      1432: goto B1432;
      1437: goto B1437;
      1445: goto B1445;
      1450: goto B1450;
      1458: goto B1458;
      1463: goto B1463;
      1468: goto B1468;
      1469: goto B1469;
      1472: goto B1472;
      1484: goto B1484;
      1490: goto B1490;
      1500: goto B1500;
      1504: goto B1504;
      1511: goto B1511;
      1521: goto B1521;
      1523: goto B1523;
      1530: goto B1530;
      1542: goto B1542;
      1544: goto B1544;
      1551: goto B1551;
      1558: goto B1558;
      1564: goto B1564;
      1566: goto B1566;
      1593: goto B1593;
      1596: goto B1596;
      1603: goto B1603;
      1610: goto B1610;
      1618: goto B1618;
      1621: goto B1621;
      1623: goto B1623;
      1628: goto B1628;
      1636: goto B1636;
      1641: goto B1641;
      1649: goto B1649;
      1654: goto B1654;
      1662: goto B1662;
      1667: goto B1667;
      1675: goto B1675;
      1680: goto B1680;
      1685: goto B1685;
      1686: goto B1686;
      1689: goto B1689;
      1701: goto B1701;
      1707: goto B1707;
      1717: goto B1717;
      1721: goto B1721;
      1726: goto B1726;
      1768: goto B1768;
      1802: goto B1802;
      1804: goto B1804;
      1806: goto B1806;
      1840: goto B1840;
      1841: goto B1841;
      1853: goto B1853;
      1861: goto B1861;
    else D.Trap('invalid continuation') end;
  B1329:
    D.Reserve(10);
    v1 := D.Pool()+16;
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := D.Pool()+30;
    D.Words[D.Check(D.Frame^+11)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Words[D.Global(7)];
    v4 := LongInt(Int64(v3) + (6));
    v5 := D.Check(v4);
    D.Words[v5] := D.Words[v5] or (1 shl 1);
    D.Words[D.Global(30)] := 0;
    v6 := D.Words[D.Global(19)];
    v7 := D.Words[D.Global(20)];
    v8 := D.Words[D.Global(21)];
    v9 := D.ExternalWord(D.Target(11),2);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 1361;
    D.Invoke(D.Target(11),1);
    Exit;
  B1361:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(19)];
    v3 := LongInt(Int64(v2) * (24));
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Words[D.Global(20)];
    v5 := LongInt(Int64(v4) * (24));
    D.Words[D.Check(D.Frame^+8)] := v5;
    v6 := D.Words[D.Global(21)];
    D.Words[D.Check(D.Frame^+9)] := v6;
    D.Words[D.Check(D.Frame^+10)] := 0;
    begin D.Step(1379); goto B1379 end;
  B1379:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 > 10000);
    if v2=0 then begin D.Step(1393); goto B1393 end else begin D.Step(1386); goto B1386 end;
  B1386:
    v1 := D.Words[D.Global(7)];
    v2 := LongInt(Int64(v1) + (6));
    v3 := D.Check(v2);
    D.Words[v3] := D.Words[v3] and not (1 shl 1);
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1393:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (1));
    v3 := Ord((v2>=0) and (v2<=13));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(1468); goto B1468 end else begin D.Step(1401); goto B1401 end;
  B1401:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1404:
    begin D.Step(1558); goto B1558 end;
  B1406:
    v1 := D.Global(19);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(1472); goto B1472 end;
  B1411:
    v1 := D.Global(19);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Global(20);
    Dec(D.Words[D.Check(v2)],1);
    begin D.Step(1472); goto B1472 end;
  B1419:
    v1 := D.Global(20);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(1472); goto B1472 end;
  B1424:
    v1 := D.Global(19);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Global(20);
    Dec(D.Words[D.Check(v2)],1);
    begin D.Step(1472); goto B1472 end;
  B1432:
    v1 := D.Global(19);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(1472); goto B1472 end;
  B1437:
    v1 := D.Global(19);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Global(20);
    Inc(D.Words[D.Check(v2)],1);
    begin D.Step(1472); goto B1472 end;
  B1445:
    v1 := D.Global(20);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(1472); goto B1472 end;
  B1450:
    v1 := D.Global(19);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Global(20);
    Inc(D.Words[D.Check(v2)],1);
    begin D.Step(1472); goto B1472 end;
  B1458:
    v1 := D.Global(21);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(1472); goto B1472 end;
  B1463:
    v1 := D.Global(21);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(1472); goto B1472 end;
  B1468:
    v1 := D.Argument();
    begin D.Step(1469); goto B1469 end;
  B1469:
    D.Trap('TRAP 69');
    Exit;
  B1472:
    v1 := D.Words[D.Global(19)];
    v2 := D.Words[D.Global(20)];
    v3 := D.Words[D.Global(21)];
    v4 := D.ExternalWord(D.Target(11),2);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1484;
    D.Invoke(D.Target(11),1);
    Exit;
  B1484:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := Ord(v1 = 3);
    if v2=0 then begin D.Step(1504); goto B1504 end else begin D.Step(1490); goto B1490 end;
  B1490:
    v1 := D.Words[D.Global(19)];
    v2 := D.Words[D.Global(20)];
    v3 := D.Words[D.Global(21)];
    v4 := D.Words[D.Global(12)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1500;
    D.Invoke(D.Target(10),3);
    Exit;
  B1500:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(1504); goto B1504 end;
  B1504:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(24576) shr (v1 and 31)));
    if v2=0 then begin D.Step(1530); goto B1530 end else begin D.Step(1511); goto B1511 end;
  B1511:
    v1 := D.Words[D.Global(19)];
    v2 := D.Words[D.Global(20)];
    v3 := D.ExternalWord(D.Target(11),2);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1521;
    D.Invoke(D.Target(11),7);
    Exit;
  B1521:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1530); goto B1530 end else begin D.Step(1523); goto B1523 end;
  B1523:
    v1 := D.Words[D.Global(19)];
    v2 := D.Words[D.Global(20)];
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1530;
    D.Enter(10,D.Frame^);
    Exit;
  B1530:
    v1 := D.Words[D.Global(19)];
    v2 := D.Words[D.Global(20)];
    v3 := D.Words[D.Global(21)];
    v4 := D.ExternalWord(D.Target(11),2);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1542;
    D.Invoke(D.Target(11),6);
    Exit;
  B1542:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1551); goto B1551 end else begin D.Step(1544); goto B1544 end;
  B1544:
    v1 := D.Words[D.Global(19)];
    v2 := D.Words[D.Global(20)];
    v3 := D.Words[D.Global(21)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1551;
    D.Enter(10,D.Frame^);
    Exit;
  B1551:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Check(D.Frame^+10);
    Inc(D.Words[D.Check(v2)],1);
    begin D.Step(1379); goto B1379 end;
  B1558:
    v1 := D.Words[D.Global(30)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(1566); goto B1566 end else begin D.Step(1564); goto B1564 end;
  B1564:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1566:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := KronosDivide(v1,24,kdDiv);
    D.Words[D.Global(19)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := KronosDivide(v3,24,kdDiv);
    D.Words[D.Global(20)] := v4;
    v5 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Global(21)] := v5;
    v6 := D.Words[D.Global(19)];
    v7 := D.Words[D.Global(20)];
    v8 := D.Words[D.Global(21)];
    v9 := D.ExternalWord(D.Target(11),2);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 1593;
    D.Invoke(D.Target(11),1);
    Exit;
  B1593:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+10)] := 0;
    begin D.Step(1596); goto B1596 end;
  B1596:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 > 10000);
    if v2=0 then begin D.Step(1610); goto B1610 end else begin D.Step(1603); goto B1603 end;
  B1603:
    v1 := D.Words[D.Global(7)];
    v2 := LongInt(Int64(v1) + (6));
    v3 := D.Check(v2);
    D.Words[v3] := D.Words[v3] and not (1 shl 1);
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1610:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (1));
    v3 := Ord((v2>=0) and (v2<=13));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(1685); goto B1685 end else begin D.Step(1618); goto B1618 end;
  B1618:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1621:
    begin D.Step(1861); goto B1861 end;
  B1623:
    v1 := D.Global(19);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(1689); goto B1689 end;
  B1628:
    v1 := D.Global(19);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Global(20);
    Dec(D.Words[D.Check(v2)],1);
    begin D.Step(1689); goto B1689 end;
  B1636:
    v1 := D.Global(20);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(1689); goto B1689 end;
  B1641:
    v1 := D.Global(19);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Global(20);
    Dec(D.Words[D.Check(v2)],1);
    begin D.Step(1689); goto B1689 end;
  B1649:
    v1 := D.Global(19);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(1689); goto B1689 end;
  B1654:
    v1 := D.Global(19);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Global(20);
    Inc(D.Words[D.Check(v2)],1);
    begin D.Step(1689); goto B1689 end;
  B1662:
    v1 := D.Global(20);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(1689); goto B1689 end;
  B1667:
    v1 := D.Global(19);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Global(20);
    Inc(D.Words[D.Check(v2)],1);
    begin D.Step(1689); goto B1689 end;
  B1675:
    v1 := D.Global(21);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(1689); goto B1689 end;
  B1680:
    v1 := D.Global(21);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(1689); goto B1689 end;
  B1685:
    v1 := D.Argument();
    begin D.Step(1686); goto B1686 end;
  B1686:
    D.Trap('TRAP 69');
    Exit;
  B1689:
    v1 := D.Words[D.Global(19)];
    v2 := D.Words[D.Global(20)];
    v3 := D.Words[D.Global(21)];
    v4 := D.ExternalWord(D.Target(11),2);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1701;
    D.Invoke(D.Target(11),1);
    Exit;
  B1701:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := Ord(v1 = 3);
    if v2=0 then begin D.Step(1721); goto B1721 end else begin D.Step(1707); goto B1707 end;
  B1707:
    v1 := D.Words[D.Global(19)];
    v2 := D.Words[D.Global(20)];
    v3 := D.Words[D.Global(21)];
    v4 := D.Words[D.Global(12)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1717;
    D.Invoke(D.Target(10),3);
    Exit;
  B1717:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(1721); goto B1721 end;
  B1721:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(1853); goto B1853 end else begin D.Step(1726); goto B1726 end;
  B1726:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.ExternalAddress(D.Target(9),2)] := v1;
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.ExternalAddress(D.Target(9),3)] := v2;
    v3 := D.Words[D.Global(19)];
    v4 := LongInt(Int64(v3) * (24));
    D.Words[D.ExternalAddress(D.Target(9),4)] := v4;
    v5 := D.Words[D.Global(20)];
    v6 := LongInt(Int64(v5) * (24));
    D.Words[D.ExternalAddress(D.Target(9),5)] := v6;
    v7 := D.ExternalWord(D.Target(7),2);
    v8 := D.Words[D.Global(5)];
    if (v8<0) or (v8>31) then D.Trap('range');
    v9 := LongInt(Cardinal(v8) shl (3 and 31));
    v10 := LongInt(Int64(v7) + (v9));
    D.Words[D.Check(D.Frame^+13)] := v10;
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := Ord((Cardinal(v11)<32) and Odd(Cardinal(24576) shr (v11 and 31)));
    if v12=0 then begin D.Step(1806); goto B1806 end else begin D.Step(1768); goto B1768 end;
  B1768:
    v1 := D.ExternalAddress(D.Target(9),2);
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    Inc(D.Words[D.Check(v1)],v3);
    v4 := D.ExternalAddress(D.Target(9),4);
    v5 := D.Words[D.Check(D.Frame^+13)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    Inc(D.Words[D.Check(v4)],v6);
    v7 := D.ExternalAddress(D.Target(9),3);
    v8 := D.Words[D.Check(D.Frame^+13)];
    v9 := D.Words[D.Check(Int64(v8)+6)];
    Inc(D.Words[D.Check(v7)],v9);
    v10 := D.ExternalAddress(D.Target(9),5);
    v11 := D.Words[D.Check(D.Frame^+13)];
    v12 := D.Words[D.Check(Int64(v11)+6)];
    Inc(D.Words[D.Check(v10)],v12);
    v13 := D.Words[D.Check(D.Frame^+13)];
    v14 := D.Words[D.Check(Int64(v13)+1)];
    v15 := D.Words[D.Check(D.Frame^+13)];
    v16 := D.Words[D.Check(Int64(v15)+2)];
    v17 := D.Words[D.Global(6)];
    v18 := D.Words[D.Global(7)];
    D.ResultWord(v14);
    D.ResultWord(v16);
    D.ResultWord(0);
    D.ResultWord(v17);
    D.ResultWord(v18);
    PC := 1802;
    D.Invoke(D.Target(9),8);
    Exit;
  B1802:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1841); goto B1841 end else begin D.Step(1804); goto B1804 end;
  B1804:
    begin D.Step(1841); goto B1841 end;
  B1806:
    v1 := D.ExternalAddress(D.Target(9),2);
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    Inc(D.Words[D.Check(v1)],v3);
    v4 := D.ExternalAddress(D.Target(9),4);
    v5 := D.Words[D.Check(D.Frame^+13)];
    v6 := D.Words[D.Check(Int64(v5)+3)];
    Inc(D.Words[D.Check(v4)],v6);
    v7 := D.ExternalAddress(D.Target(9),3);
    v8 := D.Words[D.Check(D.Frame^+13)];
    v9 := D.Words[D.Check(Int64(v8)+4)];
    Inc(D.Words[D.Check(v7)],v9);
    v10 := D.ExternalAddress(D.Target(9),5);
    v11 := D.Words[D.Check(D.Frame^+13)];
    v12 := D.Words[D.Check(Int64(v11)+4)];
    Inc(D.Words[D.Check(v10)],v12);
    v13 := D.Words[D.Check(D.Frame^+13)];
    v14 := D.Words[D.Check(Int64(v13)+0)];
    v15 := D.Words[D.Global(21)];
    v16 := D.Words[D.Global(6)];
    v17 := D.Words[D.Global(7)];
    D.ResultWord(v14);
    D.ResultWord(v15);
    D.ResultWord(0);
    D.ResultWord(v16);
    D.ResultWord(v17);
    PC := 1840;
    D.Invoke(D.Target(9),6);
    Exit;
  B1840:
    v1 := D.Argument();
    begin D.Step(1841); goto B1841 end;
  B1841:
    v1 := D.Words[D.Global(19)];
    v2 := LongInt(Int64(v1) * (24));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Global(20)];
    v4 := LongInt(Int64(v3) * (24));
    D.Words[D.Check(D.Frame^+8)] := v4;
    begin D.Step(1853); goto B1853 end;
  B1853:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Check(D.Frame^+10);
    Inc(D.Words[D.Check(v2)],1);
    begin D.Step(1596); goto B1596 end;
  B1861:
    v1 := D.Words[D.Global(7)];
    v2 := LongInt(Int64(v1) + (6));
    v3 := D.Check(v2);
    D.Words[v3] := D.Words[v3] and not (1 shl 1);
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B1868, B1882, B1888, B1889, B1895;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1868: goto B1868;
      1882: goto B1882;
      1888: goto B1888;
      1889: goto B1889;
      1895: goto B1895;
    else D.Trap('invalid continuation') end;
  B1868:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Global(12)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 1882;
    D.Invoke(D.Target(10),4);
    Exit;
  B1882:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(1889); goto B1889 end else begin D.Step(1888); goto B1888 end;
  B1888:
    D.ReturnFrame();
    Exit;
  B1889:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 1895;
    D.Invoke(D.Target(10),7);
    Exit;
  B1895:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Words[D.Global(12)] := v2;
    v3 := D.Global(13);
    Dec(D.Words[D.Check(v3)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B1902, B1932, B1935, B1954, B1966, B1979, B1983, B1991, B2002, B2006, B2012, B2025, B2029, B2037, B2048, B2052, B2058, B2069, B2073, B2079, B2092, B2096, B2104, B2115, B2119, B2125, B2138, B2142, B2150, B2161, B2165, B2175, B2179, B2185;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18: LongInt;
  begin
    case PC of
      1902: goto B1902;
      1932: goto B1932;
      1935: goto B1935;
      1954: goto B1954;
      1966: goto B1966;
      1979: goto B1979;
      1983: goto B1983;
      1991: goto B1991;
      2002: goto B2002;
      2006: goto B2006;
      2012: goto B2012;
      2025: goto B2025;
      2029: goto B2029;
      2037: goto B2037;
      2048: goto B2048;
      2052: goto B2052;
      2058: goto B2058;
      2069: goto B2069;
      2073: goto B2073;
      2079: goto B2079;
      2092: goto B2092;
      2096: goto B2096;
      2104: goto B2104;
      2115: goto B2115;
      2119: goto B2119;
      2125: goto B2125;
      2138: goto B2138;
      2142: goto B2142;
      2150: goto B2150;
      2161: goto B2161;
      2165: goto B2165;
      2175: goto B2175;
      2179: goto B2179;
      2185: goto B2185;
    else D.Trap('invalid continuation') end;
  B1902:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := Ord(v4 > 0);
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.ExternalWord(D.Target(11),4);
    v8 := LongInt(Int64(v7) - (1));
    v9 := Ord(v6 < v8);
    v10 := v5 and (v9);
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := Ord(v11 > 0);
    v13 := v10 and (v12);
    v14 := D.Words[D.Check(D.Frame^+5)];
    v15 := D.ExternalWord(D.Target(11),5);
    v16 := LongInt(Int64(v15) - (1));
    v17 := Ord(v14 < v16);
    v18 := v13 and (v17);
    if v18=0 then begin D.Step(2185); goto B2185 end else begin D.Step(1932); goto B1932 end;
  B1932:
    PC := 1935;
    D.Invoke(D.Target(10),2);
    Exit;
  B1935:
    v1 := D.Argument();
    D.Words[D.Global(12)] := v1;
    v2 := D.Global(13);
    Inc(D.Words[D.Check(v2)],1);
    v3 := D.Reserve(2);
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+1)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Global(12)];
    D.ResultWord(v6);
    D.ResultWord(0);
    D.ResultWord(1);
    D.ResultWord(v7);
    D.ResultWord(0);
    PC := 1954;
    D.Invoke(D.Target(10),1);
    Exit;
  B1954:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.ExternalWord(D.Target(11),2);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(1);
    PC := 1966;
    D.Invoke(D.Target(11),2);
    Exit;
  B1966:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) - (1));
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v3) - (1));
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.ExternalWord(D.Target(11),2);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 1979;
    D.Invoke(D.Target(11),1);
    Exit;
  B1979:
    v1 := D.Argument();
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(1991); goto B1991 end else begin D.Step(1983); goto B1983 end;
  B1983:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) - (1));
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v3) - (1));
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1991;
    D.Enter(13,D.Frame^);
    Exit;
  B1991:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) - (1));
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.ExternalWord(D.Target(11),2);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2002;
    D.Invoke(D.Target(11),1);
    Exit;
  B2002:
    v1 := D.Argument();
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(2012); goto B2012 end else begin D.Step(2006); goto B2006 end;
  B2006:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) - (1));
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2012;
    D.Enter(13,D.Frame^);
    Exit;
  B2012:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) - (1));
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v3) + (1));
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.ExternalWord(D.Target(11),2);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 2025;
    D.Invoke(D.Target(11),1);
    Exit;
  B2025:
    v1 := D.Argument();
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(2037); goto B2037 end else begin D.Step(2029); goto B2029 end;
  B2029:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) - (1));
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v3) + (1));
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2037;
    D.Enter(13,D.Frame^);
    Exit;
  B2037:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.ExternalWord(D.Target(11),2);
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2048;
    D.Invoke(D.Target(11),1);
    Exit;
  B2048:
    v1 := D.Argument();
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(2058); goto B2058 end else begin D.Step(2052); goto B2052 end;
  B2052:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2058;
    D.Enter(13,D.Frame^);
    Exit;
  B2058:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.ExternalWord(D.Target(11),2);
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2069;
    D.Invoke(D.Target(11),1);
    Exit;
  B2069:
    v1 := D.Argument();
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(2079); goto B2079 end else begin D.Step(2073); goto B2073 end;
  B2073:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2079;
    D.Enter(13,D.Frame^);
    Exit;
  B2079:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v3) - (1));
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.ExternalWord(D.Target(11),2);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 2092;
    D.Invoke(D.Target(11),1);
    Exit;
  B2092:
    v1 := D.Argument();
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(2104); goto B2104 end else begin D.Step(2096); goto B2096 end;
  B2096:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v3) - (1));
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2104;
    D.Enter(13,D.Frame^);
    Exit;
  B2104:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.ExternalWord(D.Target(11),2);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2115;
    D.Invoke(D.Target(11),1);
    Exit;
  B2115:
    v1 := D.Argument();
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(2125); goto B2125 end else begin D.Step(2119); goto B2119 end;
  B2119:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2125;
    D.Enter(13,D.Frame^);
    Exit;
  B2125:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v3) + (1));
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.ExternalWord(D.Target(11),2);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 2138;
    D.Invoke(D.Target(11),1);
    Exit;
  B2138:
    v1 := D.Argument();
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(2150); goto B2150 end else begin D.Step(2142); goto B2142 end;
  B2142:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v3) + (1));
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2150;
    D.Enter(13,D.Frame^);
    Exit;
  B2150:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(1) - (v3));
    v5 := D.ExternalWord(D.Target(11),2);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2161;
    D.Invoke(D.Target(11),1);
    Exit;
  B2161:
    v1 := D.Argument();
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(2185); goto B2185 end else begin D.Step(2165); goto B2165 end;
  B2165:
    D.ResultWord(0);
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.ExternalWord(D.Target(11),2);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2175;
    D.Invoke(D.Target(11),8);
    Exit;
  B2175:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := Ord((Cardinal(v3)<32) and Odd(Cardinal(v2) shr (v3 and 31)));
    if v4=0 then begin D.Step(2185); goto B2185 end else begin D.Step(2179); goto B2179 end;
  B2179:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(1) - (v3));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 2185;
    D.Enter(13,D.Frame^);
    Exit;
  B2185:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B2186, B2198, B2199, B2217, B2226, B2230, B2237, B2247, B2251, B2255, B2260, B2264, B2266, B2269, B2271, B2272, B2276, B2281, B2289, B2290, B2295, B2301, B2313, B2316, B2319, B2323, B2329;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      2186: goto B2186;
      2198: goto B2198;
      2199: goto B2199;
      2217: goto B2217;
      2226: goto B2226;
      2230: goto B2230;
      2237: goto B2237;
      2247: goto B2247;
      2251: goto B2251;
      2255: goto B2255;
      2260: goto B2260;
      2264: goto B2264;
      2266: goto B2266;
      2269: goto B2269;
      2271: goto B2271;
      2272: goto B2272;
      2276: goto B2276;
      2281: goto B2281;
      2289: goto B2289;
      2290: goto B2290;
      2295: goto B2295;
      2301: goto B2301;
      2313: goto B2313;
      2316: goto B2316;
      2319: goto B2319;
      2323: goto B2323;
      2329: goto B2329;
    else D.Trap('invalid continuation') end;
  B2186:
    D.SaveValues();
    D.Reserve(4);
    v1 := D.Reserve(11);
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := Ord(v3 = 1);
    if v4=0 then begin D.Step(2199); goto B2199 end else begin D.Step(2198); goto B2198 end;
  B2198:
    D.ReturnFrame();
    Exit;
  B2199:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Global(6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Global(7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Global(5)] := v5;
    v6 := D.Pool()+44;
    D.ResultWord(1);
    D.ResultWord(v6);
    D.ResultWord(17);
    PC := 2217;
    D.Invoke(D.Target(5),5);
    Exit;
  B2217:
    D.Words[D.Global(13)] := 0;
    v1 := D.Words[D.Global(7)];
    v2 := D.Token(0,12);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2226;
    D.Invoke(D.Target(11),12);
    Exit;
  B2226:
    v1 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    PC := 2230;
    D.Invoke(D.Target(14),1);
    Exit;
  B2230:
    D.Words[D.Check(D.Frame^+13)] := 1;
    v1 := D.Words[D.Global(13)];
    v2 := Ord(v1 > 1);
    if v2=0 then begin D.Step(2295); goto B2295 end else begin D.Step(2237); goto B2237 end;
  B2237:
    v1 := D.Words[D.Global(13)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Pool()+49;
    D.ResultWord(1);
    D.ResultWord(v2);
    D.ResultWord(12);
    PC := 2247;
    D.Invoke(D.Target(5),5);
    Exit;
  B2247:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    PC := 2251;
    D.Invoke(D.Target(12),1);
    Exit;
  B2251:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+11)] := v1;
    if v1=0 then begin D.Step(2271); goto B2271 end else begin D.Step(2255); goto B2255 end;
  B2255:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 <> 3);
    if v2=0 then begin D.Step(2266); goto B2266 end else begin D.Step(2260); goto B2260 end;
  B2260:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    PC := 2264;
    D.Invoke(D.Target(12),4);
    Exit;
  B2264:
    begin D.Step(2276); goto B2276 end;
  B2266:
    PC := 2269;
    D.Invoke(D.Target(10),9);
    Exit;
  B2269:
    begin D.Step(2276); goto B2276 end;
  B2271:
    PC := 2272;
    D.Enter(7,D.Frame^);
    Exit;
  B2272:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    PC := 2276;
    D.Invoke(D.Target(12),2);
    Exit;
  B2276:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Global(13)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(2295); goto B2295 end else begin D.Step(2281); goto B2281 end;
  B2281:
    v1 := D.Pool()+53;
    D.ResultWord(1);
    D.ResultWord(v1);
    D.ResultWord(12);
    PC := 2289;
    D.Invoke(D.Target(5),5);
    Exit;
  B2289:
    PC := 2290;
    D.Enter(11,D.Frame^);
    Exit;
  B2290:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+13)] := v1;
    v2 := D.Words[D.Global(7)];
    D.ResultWord(v2);
    PC := 2295;
    D.Invoke(D.Target(15),3);
    Exit;
  B2295:
    v1 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Global(7)];
    D.ResultWord(v2);
    PC := 2301;
    D.Invoke(D.Target(9),12);
    Exit;
  B2301:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+7)] := v2;
    v4 := D.Global(2);
    v5 := D.Words[D.Check(D.Frame^+12)];
    v6 := D.Words[D.Global(7)];
    v7 := D.Words[D.Check(Int64(v6)+7)];
    v8 := LongInt(Int64(v5) - (v7));
    Dec(D.Words[D.Check(v4)],v8);
    PC := 2313;
    D.Invoke(D.Target(10),8);
    Exit;
  B2313:
    PC := 2316;
    D.Invoke(D.Target(11),13);
    Exit;
  B2316:
    PC := 2319;
    D.Invoke(D.Target(14),3);
    Exit;
  B2319:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2329); goto B2329 end else begin D.Step(2323); goto B2323 end;
  B2323:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2329;
    D.Enter(1,D.Frame^);
    Exit;
  B2329:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B2330;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      2330: goto B2330;
    else D.Trap('invalid continuation') end;
  B2330:
    D.Words[D.Global(6)] := 2147483520;
    D.Words[D.Global(7)] := 2147483520;
    D.Words[D.Global(15)] := 2147483520;
    D.Words[D.Global(16)] := 2147483520;
    v1 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v1)+5)] := 1;
    v2 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v2)+6)] := 21;
    v3 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v3)+7)] := 10;
    v4 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v4)+8)] := 21;
    v5 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v5)+9)] := 1;
    v6 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v6)+10)] := 21;
    v7 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v7)+11)] := 10;
    v8 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v8)+12)] := 21;
    v9 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v9)+14)] := 24;
    v10 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v10)+13)] := 24;
    D.Words[D.Global(6)] := 2147483520;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    56..158: Routine2;
    160..160: Routine3;
    166..210: Routine4;
    211..399: Routine5;
    400..638: Routine6;
    640..1031: Routine7;
    1034..1034: Routine8;
    1040..1137: Routine9;
    1150..1328: Routine10;
    1329..1861: Routine11;
    1868..1895: Routine13;
    1902..2185: Routine12;
    2186..2329: Routine1;
    2330..2330: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

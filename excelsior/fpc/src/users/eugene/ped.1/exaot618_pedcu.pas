unit ExAot618_pedCU;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from ped.1/pedCU.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init618(var Image: TCodeModule);
procedure Run618(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init618(var Image: TCodeModule);
  const DataBytes: array[0..123] of Byte = (
    112,101,100,67,85,0,0,0,155,16,0,0,116,0,0,0,246,2,0,0,69,3,0,0,9,2,0,0,189,2,0,0,
    151,4,0,0,248,3,0,0,78,4,0,0,188,7,0,0,248,10,0,0,36,12,0,0,146,9,0,0,42,13,0,0,
    107,13,0,0,9,5,0,0,250,14,0,0,176,5,0,0,28,1,0,0,200,3,0,0,149,7,0,0,170,7,0,0,
    209,10,0,0,230,10,0,0,253,11,0,0,18,12,0,0,43,14,0,0,56,14,0,0,69,14,0,0);

  begin with Image do begin
    Name := 'pedCU'; Path := Name+'.pas';
    Pool := 2; Procs := 29; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 9; SetLength(Imports,5);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 736;
    Imports[1].Target := 854;
    Imports[2].Target := 55;
    Imports[3].Target := 853;
    Imports[4].Target := 620;
  end end;

procedure Run618(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B116, B128, B132, B134, B138, B153, B157, B173, B217, B259;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34: LongInt;
  begin
    case PC of
      116: goto B116;
      128: goto B128;
      132: goto B132;
      134: goto B134;
      138: goto B138;
      153: goto B153;
      157: goto B157;
      173: goto B173;
      217: goto B217;
      259: goto B259;
    else D.Trap('invalid continuation') end;
  B116:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := Ord(v5 < 0);
    if v6<>0 then begin D.ResultWord(1); begin D.Step(132); goto B132 end end else begin D.Step(128); goto B128 end;
  B128:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := Ord(v1 >= v3);
    D.ResultWord(v4);
    begin D.Step(132); goto B132 end;
  B132:
    v1 := D.Argument();
    if v1=0 then begin D.Step(138); goto B138 end else begin D.Step(134); goto B134 end;
  B134:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+4)] := 0;
    D.ReturnFrame();
    Exit;
  B138:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    if (v3<0) or (v3>65535) then D.Trap('range');
    v4 := D.Check(Int64(v2)+Int64(v3)*3);
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := Ord(v5=0);
    if v6=0 then begin D.Step(157); goto B157 end else begin D.Step(153); goto B153 end;
  B153:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+4)] := 0;
    D.ReturnFrame();
    Exit;
  B157:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := LongInt(RolDWord(Cardinal(v3),12 and 31));
    v5 := v4 and (4095);
    D.Words[D.Check(Int64(v1)+4)] := v5;
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(Int64(v6)+2)];
    v8 := Ord((Cardinal(1)<32) and Odd(Cardinal(v7) shr (1 and 31)));
    if v8=0 then begin D.Step(217); goto B217 end else begin D.Step(173); goto B173 end;
  B173:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Global(2)];
    v5 := v3 and (v4);
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(Int64(v6)+4)];
    v8 := LongInt(Int64(v5) + (v7));
    D.Words[D.Check(Int64(v1)+0)] := v8;
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := D.Words[D.Check(D.Frame^+8)];
    v11 := D.Words[D.Check(Int64(v10)+0)];
    v12 := LongInt(RorDWord(Cardinal(v11),16 and 31));
    v13 := D.Words[D.Global(2)];
    v14 := v12 and (v13);
    v15 := D.Words[D.Check(D.Frame^+7)];
    v16 := D.Words[D.Check(Int64(v15)+4)];
    v17 := LongInt(Int64(v14) + (v16));
    D.Words[D.Check(Int64(v9)+1)] := v17;
    v18 := D.Words[D.Check(D.Frame^+7)];
    v19 := D.Words[D.Check(D.Frame^+8)];
    v20 := D.Words[D.Check(Int64(v19)+1)];
    v21 := D.Words[D.Global(2)];
    v22 := v20 and (v21);
    v23 := D.Words[D.Check(D.Frame^+7)];
    v24 := D.Words[D.Check(Int64(v23)+4)];
    v25 := LongInt(Int64(v22) - (v24));
    D.Words[D.Check(Int64(v18)+2)] := v25;
    v26 := D.Words[D.Check(D.Frame^+7)];
    v27 := D.Words[D.Check(D.Frame^+8)];
    v28 := D.Words[D.Check(Int64(v27)+1)];
    v29 := LongInt(RorDWord(Cardinal(v28),16 and 31));
    v30 := D.Words[D.Global(2)];
    v31 := v29 and (v30);
    v32 := D.Words[D.Check(D.Frame^+7)];
    v33 := D.Words[D.Check(Int64(v32)+4)];
    v34 := LongInt(Int64(v31) - (v33));
    D.Words[D.Check(Int64(v26)+3)] := v34;
    begin D.Step(259); goto B259 end;
  B217:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Global(2)];
    v5 := v3 and (v4);
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(Int64(v6)+4)];
    v8 := LongInt(Int64(v5) + (v7));
    D.Words[D.Check(Int64(v1)+0)] := v8;
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := D.Words[D.Check(D.Frame^+8)];
    v11 := D.Words[D.Check(Int64(v10)+0)];
    v12 := LongInt(RorDWord(Cardinal(v11),16 and 31));
    v13 := D.Words[D.Global(2)];
    v14 := v12 and (v13);
    v15 := D.Words[D.Check(D.Frame^+7)];
    v16 := D.Words[D.Check(Int64(v15)+4)];
    v17 := LongInt(Int64(v14) + (v16));
    D.Words[D.Check(Int64(v9)+3)] := v17;
    v18 := D.Words[D.Check(D.Frame^+7)];
    v19 := D.Words[D.Check(D.Frame^+8)];
    v20 := D.Words[D.Check(Int64(v19)+1)];
    v21 := D.Words[D.Global(2)];
    v22 := v20 and (v21);
    v23 := D.Words[D.Check(D.Frame^+7)];
    v24 := D.Words[D.Check(Int64(v23)+4)];
    v25 := LongInt(Int64(v22) - (v24));
    D.Words[D.Check(Int64(v18)+2)] := v25;
    v26 := D.Words[D.Check(D.Frame^+7)];
    v27 := D.Words[D.Check(D.Frame^+8)];
    v28 := D.Words[D.Check(Int64(v27)+1)];
    v29 := LongInt(RorDWord(Cardinal(v28),16 and 31));
    v30 := D.Words[D.Global(2)];
    v31 := v29 and (v30);
    v32 := D.Words[D.Check(D.Frame^+7)];
    v33 := D.Words[D.Check(Int64(v32)+4)];
    v34 := LongInt(Int64(v31) - (v33));
    D.Words[D.Check(Int64(v26)+1)] := v34;
    begin D.Step(259); goto B259 end;
  B259:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := LongInt(RorDWord(Cardinal(v3),12 and 31));
    v5 := v4 and (255);
    D.Words[D.Check(Int64(v1)+5)] := v5;
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(Int64(v7)+2)];
    v9 := LongInt(RorDWord(Cardinal(v8),4 and 31));
    v10 := v9 and (255);
    D.Words[D.Check(Int64(v6)+6)] := v10;
    v11 := D.Words[D.Check(D.Frame^+7)];
    v12 := D.Words[D.Check(D.Frame^+8)];
    v13 := D.Words[D.Check(Int64(v12)+2)];
    v14 := Ord((Cardinal(0)<32) and Odd(Cardinal(v13) shr (0 and 31)));
    D.Words[D.Check(Int64(v11)+7)] := v14;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B284, B300, B319, B339, B353, B372, B386, B404, B409, B411, B416, B418, B423, B425, B430, B432, B439, B443, B450, B454, B461, B465, B472, B476, B480, B486;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23: LongInt;
  begin
    case PC of
      284: goto B284;
      300: goto B300;
      319: goto B319;
      339: goto B339;
      353: goto B353;
      372: goto B372;
      386: goto B386;
      404: goto B404;
      409: goto B409;
      411: goto B411;
      416: goto B416;
      418: goto B418;
      423: goto B423;
      425: goto B425;
      430: goto B430;
      432: goto B432;
      439: goto B439;
      443: goto B443;
      450: goto B450;
      454: goto B454;
      461: goto B461;
      465: goto B465;
      472: goto B472;
      476: goto B476;
      480: goto B480;
      486: goto B486;
    else D.Trap('invalid continuation') end;
  B284:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+10)] := v3;
    D.Words[D.Check(Int64(v3)+2)] := 0;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(Int64(v6)+2)];
    v8 := Ord(v5 > v7);
    if v8=0 then begin D.Step(353); goto B353 end else begin D.Step(300); goto B300 end;
  B300:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := LongInt(Int64(v2) - (v4));
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(Int64(v8)+4)];
    v10 := LongInt(Int64(v7) + (v9));
    D.Words[D.Check(D.Frame^+7)] := v10;
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Words[D.Check(Int64(v11)+1)];
    v13 := D.Words[D.Check(D.Frame^+5)];
    v14 := D.Words[D.Check(Int64(v13)+3)];
    v15 := Ord(v12 > v14);
    if v15=0 then begin D.Step(339); goto B339 end else begin D.Step(319); goto B319 end;
  B319:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := LongInt(Int64(v2) - (v4));
    D.Words[D.Check(D.Frame^+8)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(Int64(v8)+4)];
    v10 := LongInt(Int64(v7) + (v9));
    D.Words[D.Check(D.Frame^+9)] := v10;
    v11 := D.Words[D.Check(D.Frame^+10)];
    v12 := D.Words[D.Check(Int64(v11)+2)];
    v13 := v12 or (2);
    D.Words[D.Check(Int64(v11)+2)] := v13;
    begin D.Step(404); goto B404 end;
  B339:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := LongInt(Int64(v2) - (v4));
    D.Words[D.Check(D.Frame^+8)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(Int64(v6)+3)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(Int64(v8)+4)];
    v10 := LongInt(Int64(v7) + (v9));
    D.Words[D.Check(D.Frame^+9)] := v10;
    begin D.Step(404); goto B404 end;
  B353:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := LongInt(Int64(v2) - (v4));
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(Int64(v6)+2)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(Int64(v8)+4)];
    v10 := LongInt(Int64(v7) + (v9));
    D.Words[D.Check(D.Frame^+7)] := v10;
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Words[D.Check(Int64(v11)+1)];
    v13 := D.Words[D.Check(D.Frame^+5)];
    v14 := D.Words[D.Check(Int64(v13)+3)];
    v15 := Ord(v12 > v14);
    if v15=0 then begin D.Step(386); goto B386 end else begin D.Step(372); goto B372 end;
  B372:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := LongInt(Int64(v2) - (v4));
    D.Words[D.Check(D.Frame^+8)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(Int64(v8)+4)];
    v10 := LongInt(Int64(v7) + (v9));
    D.Words[D.Check(D.Frame^+9)] := v10;
    begin D.Step(404); goto B404 end;
  B386:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := LongInt(Int64(v2) - (v4));
    D.Words[D.Check(D.Frame^+8)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(Int64(v6)+3)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(Int64(v8)+4)];
    v10 := LongInt(Int64(v7) + (v9));
    D.Words[D.Check(D.Frame^+9)] := v10;
    v11 := D.Words[D.Check(D.Frame^+10)];
    v12 := D.Words[D.Check(Int64(v11)+2)];
    v13 := v12 or (2);
    D.Words[D.Check(Int64(v11)+2)] := v13;
    begin D.Step(404); goto B404 end;
  B404:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(411); goto B411 end else begin D.Step(409); goto B409 end;
  B409:
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(411); goto B411 end;
  B411:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(418); goto B418 end else begin D.Step(416); goto B416 end;
  B416:
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(418); goto B418 end;
  B418:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(425); goto B425 end else begin D.Step(423); goto B423 end;
  B423:
    D.Words[D.Check(D.Frame^+8)] := 0;
    begin D.Step(425); goto B425 end;
  B425:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(432); goto B432 end else begin D.Step(430); goto B430 end;
  B430:
    D.Words[D.Check(D.Frame^+9)] := 0;
    begin D.Step(432); goto B432 end;
  B432:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 > 65535);
    if v2=0 then begin D.Step(443); goto B443 end else begin D.Step(439); goto B439 end;
  B439:
    D.Words[D.Check(D.Frame^+6)] := 65535;
    begin D.Step(443); goto B443 end;
  B443:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 > 65535);
    if v2=0 then begin D.Step(454); goto B454 end else begin D.Step(450); goto B450 end;
  B450:
    D.Words[D.Check(D.Frame^+7)] := 65535;
    begin D.Step(454); goto B454 end;
  B454:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 > 65535);
    if v2=0 then begin D.Step(465); goto B465 end else begin D.Step(461); goto B461 end;
  B461:
    D.Words[D.Check(D.Frame^+8)] := 65535;
    begin D.Step(465); goto B465 end;
  B465:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 > 65535);
    if v2=0 then begin D.Step(476); goto B476 end else begin D.Step(472); goto B472 end;
  B472:
    D.Words[D.Check(D.Frame^+9)] := 65535;
    begin D.Step(476); goto B476 end;
  B476:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    if v2=0 then begin D.Step(486); goto B486 end else begin D.Step(480); goto B480 end;
  B480:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := v2 or (1);
    D.Words[D.Check(Int64(v1)+2)] := v3;
    begin D.Step(486); goto B486 end;
  B486:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := LongInt(RorDWord(Cardinal(v4),12 and 31));
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(Int64(v6)+5)];
    v8 := LongInt(RolDWord(Cardinal(v7),12 and 31));
    v9 := LongInt(Int64(v5) + (v8));
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := D.Words[D.Check(Int64(v10)+6)];
    v12 := LongInt(RolDWord(Cardinal(v11),4 and 31));
    v13 := LongInt(Int64(v9) + (v12));
    Inc(D.Words[D.Check(v2)],v13);
    v14 := D.Words[D.Check(D.Frame^+10)];
    v15 := D.Words[D.Check(D.Frame^+6)];
    v16 := D.Words[D.Check(D.Frame^+8)];
    v17 := LongInt(RolDWord(Cardinal(v16),16 and 31));
    v18 := LongInt(Int64(v15) + (v17));
    D.Words[D.Check(Int64(v14)+0)] := v18;
    v19 := D.Words[D.Check(D.Frame^+10)];
    v20 := D.Words[D.Check(D.Frame^+7)];
    v21 := D.Words[D.Check(D.Frame^+9)];
    v22 := LongInt(RolDWord(Cardinal(v21),16 and 31));
    v23 := LongInt(Int64(v20) + (v22));
    D.Words[D.Check(Int64(v19)+1)] := v23;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B521, B532, B539, B546, B566, B570, B572, B586, B595, B606, B616, B631, B650, B660, B668, B686, B700;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      521: goto B521;
      532: goto B532;
      539: goto B539;
      546: goto B546;
      566: goto B566;
      570: goto B570;
      572: goto B572;
      586: goto B586;
      595: goto B595;
      606: goto B606;
      616: goto B616;
      631: goto B631;
      650: goto B650;
      660: goto B660;
      668: goto B668;
      686: goto B686;
      700: goto B700;
    else D.Trap('invalid continuation') end;
  B521:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(570); goto B570 end else begin D.Step(532); goto B532 end;
  B532:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (2));
    D.ResultWord(v2);
    D.ResultWord(12);
    PC := 539;
    D.Invoke(D.Target(4),1);
    Exit;
  B539:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+3)] := 4;
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+9)] := 3;
    begin D.Step(546); goto B546 end;
  B546:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v3<0) or (v3>65535) then D.Trap('range');
    v4 := D.Check(Int64(v2)+Int64(v3)*3);
    D.Words[D.Check(Int64(v4)+2)] := 0;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := LongInt(Int64(v5) + (1));
    D.Words[D.Check(D.Frame^+6)] := v6;
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := Ord(v6 > v7);
    if v8=0 then begin D.Step(546); goto B546 end else begin D.Step(566); goto B566 end;
  B566:
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(668); goto B668 end;
  B570:
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(572); goto B572 end;
  B572:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    if (v3<0) or (v3>65535) then D.Trap('range');
    v4 := D.Check(Int64(v2)+Int64(v3)*3);
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := Ord(v5=0);
    v7 := Ord(v6=0);
    if v7=0 then begin D.Step(668); goto B668 end else begin D.Step(586); goto B586 end;
  B586:
    v1 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := Ord(v2 = v4);
    if v5=0 then begin D.Step(572); goto B572 end else begin D.Step(595); goto B595 end;
  B595:
    v1 := D.Check(D.Frame^+8);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := LongInt(Int64(v3) + (4));
    v5 := LongInt(Int64(3) * (v4));
    D.ResultWord(v1);
    D.ResultWord(v5);
    PC := 606;
    D.Invoke(D.Target(4),1);
    Exit;
  B606:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+3)];
    v6 := LongInt(Int64(3) * (v5));
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v6);
    PC := 616;
    D.Invoke(D.Target(2),1);
    Exit;
  B616:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := LongInt(Int64(v4) + (4));
    v6 := LongInt(Int64(v5) - (1));
    D.Words[D.Check(D.Frame^+9)] := v6;
    v7 := Ord(v2 <= v6);
    if v7=0 then begin D.Step(650); goto B650 end else begin D.Step(631); goto B631 end;
  B631:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>65535) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*3);
    D.Words[D.Check(Int64(v3)+2)] := 0;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := Ord(v5 > v6);
    if v7=0 then begin D.Step(631); goto B631 end else begin D.Step(650); goto B650 end;
  B650:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := LongInt(Int64(3) * (v4));
    D.ResultWord(v2);
    D.ResultWord(v5);
    PC := 660;
    D.Invoke(D.Target(4),3);
    Exit;
  B660:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v3) + (3));
    Inc(D.Words[D.Check(v4)],4);
    begin D.Step(668); goto B668 end;
  B668:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    v9 := D.Words[D.Check(D.Frame^+9)];
    v10 := D.Words[D.Check(Int64(v9)+4)];
    v11 := D.Words[D.Check(D.Frame^+9)];
    v12 := D.Words[D.Check(Int64(v11)+5)];
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(v10);
    D.ResultWord(v12);
    PC := 686;
    D.Invoke(D.Target(5),6);
    Exit;
  B686:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    if (v4<0) or (v4>65535) then D.Trap('range');
    v5 := D.Check(Int64(v3)+Int64(v4)*3);
    D.ResultWord(v1);
    D.ResultWord(v5);
    PC := 700;
    D.Enter(18,D.Frame^);
    Exit;
  B700:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B701, B712, B717, B718, B736;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      701: goto B701;
      712: goto B712;
      717: goto B717;
      718: goto B718;
      736: goto B736;
    else D.Trap('invalid continuation') end;
  B701:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 712;
    D.Enter(1,D.Frame^);
    Exit;
  B712:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(718); goto B718 end else begin D.Step(717); goto B717 end;
  B717:
    D.ReturnFrame();
    Exit;
  B718:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := D.Words[D.Check(Int64(v9)+4)];
    v11 := D.Words[D.Check(D.Frame^+7)];
    v12 := D.Words[D.Check(Int64(v11)+5)];
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(v10);
    D.ResultWord(v12);
    PC := 736;
    D.Invoke(D.Target(5),7);
    Exit;
  B736:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>65535) then D.Trap('range');
    v4 := D.Check(Int64(v2)+Int64(v3)*3);
    D.Words[D.Check(D.Frame^+7)] := v4;
    D.Words[D.Check(Int64(v4)+0)] := 0;
    v5 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v5)+1)] := 0;
    v6 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v6)+2)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B758, B770, B771, B779, B789, B801, B820, B830;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      758: goto B758;
      770: goto B770;
      771: goto B771;
      779: goto B779;
      789: goto B789;
      801: goto B801;
      820: goto B820;
      830: goto B830;
    else D.Trap('invalid continuation') end;
  B758:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := Ord(v4 >= v5);
    if v6=0 then begin D.Step(771); goto B771 end else begin D.Step(770); goto B770 end;
  B770:
    D.ReturnFrame();
    Exit;
  B771:
    v1 := D.Check(D.Frame^+7);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(3) * (v2));
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 779;
    D.Invoke(D.Target(4),1);
    Exit;
  B779:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+3)];
    v6 := LongInt(Int64(v5) * (3));
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v6);
    PC := 789;
    D.Invoke(D.Target(2),1);
    Exit;
  B789:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) - (1));
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := Ord(v2 <= v4);
    if v5=0 then begin D.Step(820); goto B820 end else begin D.Step(801); goto B801 end;
  B801:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>65535) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*3);
    D.Words[D.Check(Int64(v3)+2)] := 0;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := Ord(v5 > v6);
    if v7=0 then begin D.Step(801); goto B801 end else begin D.Step(820); goto B820 end;
  B820:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := LongInt(Int64(v4) * (3));
    D.ResultWord(v2);
    D.ResultWord(v5);
    PC := 830;
    D.Invoke(D.Target(4),3);
    Exit;
  B830:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+3)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v3)+2)] := v4;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B837, B854, B866, B869, B878, B886, B900, B912, B934, B943, B948, B951, B961;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      837: goto B837;
      854: goto B854;
      866: goto B866;
      869: goto B869;
      878: goto B878;
      886: goto B886;
      900: goto B900;
      912: goto B912;
      934: goto B934;
      943: goto B943;
      948: goto B948;
      951: goto B951;
      961: goto B961;
    else D.Trap('invalid continuation') end;
  B837:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    D.Words[D.Check(D.Frame^+5)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := LongInt(Int64(v3) - (1));
    D.Words[D.Check(D.Frame^+9)] := v4;
    v5 := Ord(v4 >= 0);
    if v5=0 then begin D.Step(878); goto B878 end else begin D.Step(854); goto B854 end;
  B854:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    if (v3<0) or (v3>65535) then D.Trap('range');
    v4 := D.Check(Int64(v2)+Int64(v3)*3);
    v5 := D.Words[D.Check(Int64(v4)+2)];
    if v5=0 then begin D.Step(869); goto B869 end else begin D.Step(866); goto B866 end;
  B866:
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(869); goto B869 end;
  B869:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(854); goto B854 end else begin D.Step(878); goto B878 end;
  B878:
    v1 := D.Check(D.Frame^+8);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v2) * (3));
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 886;
    D.Invoke(D.Target(4),1);
    Exit;
  B886:
    D.Words[D.Check(D.Frame^+7)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(943); goto B943 end else begin D.Step(900); goto B900 end;
  B900:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    if (v3<0) or (v3>65535) then D.Trap('range');
    v4 := D.Check(Int64(v2)+Int64(v3)*3);
    v5 := D.Words[D.Check(Int64(v4)+2)];
    if v5=0 then begin D.Step(934); goto B934 end else begin D.Step(912); goto B912 end;
  B912:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>65535) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*3);
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    if (v6<0) or (v6>65535) then D.Trap('range');
    v7 := D.Check(Int64(v5)+Int64(v6)*3);
    D.ForwardWords(v3,v7,3);
    v8 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v8)],1);
    begin D.Step(934); goto B934 end;
  B934:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(900); goto B900 end else begin D.Step(943); goto B943 end;
  B943:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(951); goto B951 end else begin D.Step(948); goto B948 end;
  B948:
    D.Trap('TRAP 72');
    Exit;
  B951:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := LongInt(Int64(v4) * (3));
    D.ResultWord(v2);
    D.ResultWord(v5);
    PC := 961;
    D.Invoke(D.Target(4),3);
    Exit;
  B961:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+3)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v3)+2)] := v4;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B968, B1002, B1015;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26: LongInt;
  begin
    case PC of
      968: goto B968;
      1002: goto B1002;
      1015: goto B1015;
    else D.Trap('invalid continuation') end;
  B968:
    D.SaveValues();
    D.Reserve(1);
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := 3+1;
    v3 := D.Reserve(v2);
    D.Words[D.Check(D.Frame^+8)] := v3;
    D.CopyWords(v3,v1,v2);
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := LongInt(Int64(v5) - (v7));
    D.Words[D.Check(D.Frame^+9)] := v8;
    v9 := D.Words[D.Check(D.Frame^+8)];
    v10 := D.Words[D.Check(Int64(v9)+3)];
    v11 := D.Words[D.Check(D.Frame^+8)];
    v12 := D.Words[D.Check(Int64(v11)+1)];
    v13 := LongInt(Int64(v10) - (v12));
    D.Words[D.Check(D.Frame^+10)] := v13;
    v14 := D.Words[D.Check(D.Frame^+7)];
    v15 := D.Words[D.Check(D.Frame^+8)];
    v16 := D.Words[D.Check(Int64(v15)+0)];
    v17 := LongInt(Int64(v14) - (v16));
    v18 := D.Words[D.Check(D.Frame^+10)];
    v19 := LongInt(Int64(v17) * (v18));
    v20 := D.Words[D.Check(D.Frame^+6)];
    v21 := D.Words[D.Check(D.Frame^+8)];
    v22 := D.Words[D.Check(Int64(v21)+1)];
    v23 := LongInt(Int64(v20) - (v22));
    v24 := D.Words[D.Check(D.Frame^+9)];
    v25 := LongInt(Int64(v23) * (v24));
    v26 := Ord(v19 = v25);
    if v26=0 then begin D.ResultWord(0); begin D.Step(1015); goto B1015 end end else begin D.Step(1002); goto B1002 end;
  B1002:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v1) - (v3));
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := LongInt(Int64(v4) * (v5));
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(D.Frame^+8)];
    v9 := D.Words[D.Check(Int64(v8)+1)];
    v10 := LongInt(Int64(v7) - (v9));
    v11 := D.Words[D.Check(D.Frame^+9)];
    v12 := LongInt(Int64(v10) * (v11));
    v13 := Ord(v6 = v12);
    D.ResultWord(v13);
    begin D.Step(1015); goto B1015 end;
  B1015:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B1016, B1032, B1036, B1042, B1047, B1049, B1051, B1085, B1090, B1092, B1097, B1100;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26: LongInt;
  begin
    case PC of
      1016: goto B1016;
      1032: goto B1032;
      1036: goto B1036;
      1042: goto B1042;
      1047: goto B1047;
      1049: goto B1049;
      1051: goto B1051;
      1085: goto B1085;
      1090: goto B1090;
      1092: goto B1092;
      1097: goto B1097;
      1100: goto B1100;
    else D.Trap('invalid continuation') end;
  B1016:
    D.SaveValues();
    D.Reserve(4);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^-1)];
    v3 := LongInt(Int64(v1) - (v2));
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := LongInt(Int64(v4) - (v5));
    D.Words[D.Check(D.Frame^+10)] := v6;
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := Ord(v7=0);
    if v8=0 then begin D.Step(1051); goto B1051 end else begin D.Step(1032); goto B1032 end;
  B1032:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1051); goto B1051 end else begin D.Step(1036); goto B1036 end;
  B1036:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^-1)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(1049); goto B1049 end else begin D.Step(1042); goto B1042 end;
  B1042:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(1049); goto B1049 end else begin D.Step(1047); goto B1047 end;
  B1047:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1049:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1051:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v1) * (v2));
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := LongInt(Int64(v4) * (v5));
    v7 := LongInt(Int64(v3) + (v6));
    D.Words[D.Check(D.Frame^+13)] := v7;
    v8 := D.Words[D.Check(D.Frame^-1)];
    v9 := D.Words[D.Check(D.Frame^+9)];
    v10 := LongInt(Int64(v8) * (v9));
    v11 := LongInt(Int64(v7) - (v10));
    v12 := D.Words[D.Check(D.Frame^+8)];
    v13 := D.Words[D.Check(D.Frame^+10)];
    v14 := LongInt(Int64(v12) * (v13));
    v15 := LongInt(Int64(v11) - (v14));
    D.Words[D.Check(D.Frame^+11)] := v15;
    v16 := D.Words[D.Check(D.Frame^+7)];
    v17 := D.Words[D.Check(D.Frame^+9)];
    v18 := LongInt(Int64(v16) * (v17));
    v19 := D.Words[D.Check(D.Frame^+6)];
    v20 := D.Words[D.Check(D.Frame^+10)];
    v21 := LongInt(Int64(v19) * (v20));
    v22 := LongInt(Int64(v18) + (v21));
    v23 := D.Words[D.Check(D.Frame^+13)];
    v24 := LongInt(Int64(v22) - (v23));
    D.Words[D.Check(D.Frame^+12)] := v24;
    v25 := D.Words[D.Check(D.Frame^+11)];
    v26 := Ord(v25 >= 0);
    if v26=0 then begin D.Step(1092); goto B1092 end else begin D.Step(1085); goto B1085 end;
  B1085:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(1092); goto B1092 end else begin D.Step(1090); goto B1090 end;
  B1090:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1092:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(1100); goto B1100 end else begin D.Step(1097); goto B1097 end;
  B1097:
    v1 := -(1);
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B1100:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B1102, B1118, B1122, B1124, B1158, B1163, B1165, B1170, B1173;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26: LongInt;
  begin
    case PC of
      1102: goto B1102;
      1118: goto B1118;
      1122: goto B1122;
      1124: goto B1124;
      1158: goto B1158;
      1163: goto B1163;
      1165: goto B1165;
      1170: goto B1170;
      1173: goto B1173;
    else D.Trap('invalid continuation') end;
  B1102:
    D.SaveValues();
    D.Reserve(4);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^-1)];
    v3 := LongInt(Int64(v1) - (v2));
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := LongInt(Int64(v4) - (v5));
    D.Words[D.Check(D.Frame^+10)] := v6;
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := Ord(v7=0);
    if v8=0 then begin D.Step(1124); goto B1124 end else begin D.Step(1118); goto B1118 end;
  B1118:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1124); goto B1124 end else begin D.Step(1122); goto B1122 end;
  B1122:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1124:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v1) * (v2));
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := LongInt(Int64(v4) * (v5));
    v7 := LongInt(Int64(v3) + (v6));
    D.Words[D.Check(D.Frame^+13)] := v7;
    v8 := D.Words[D.Check(D.Frame^-1)];
    v9 := D.Words[D.Check(D.Frame^+9)];
    v10 := LongInt(Int64(v8) * (v9));
    v11 := LongInt(Int64(v7) - (v10));
    v12 := D.Words[D.Check(D.Frame^+8)];
    v13 := D.Words[D.Check(D.Frame^+10)];
    v14 := LongInt(Int64(v12) * (v13));
    v15 := LongInt(Int64(v11) - (v14));
    D.Words[D.Check(D.Frame^+11)] := v15;
    v16 := D.Words[D.Check(D.Frame^+7)];
    v17 := D.Words[D.Check(D.Frame^+9)];
    v18 := LongInt(Int64(v16) * (v17));
    v19 := D.Words[D.Check(D.Frame^+6)];
    v20 := D.Words[D.Check(D.Frame^+10)];
    v21 := LongInt(Int64(v19) * (v20));
    v22 := LongInt(Int64(v18) + (v21));
    v23 := D.Words[D.Check(D.Frame^+13)];
    v24 := LongInt(Int64(v22) - (v23));
    D.Words[D.Check(D.Frame^+12)] := v24;
    v25 := D.Words[D.Check(D.Frame^+11)];
    v26 := Ord(v25 > 0);
    if v26=0 then begin D.Step(1165); goto B1165 end else begin D.Step(1158); goto B1158 end;
  B1158:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(1165); goto B1165 end else begin D.Step(1163); goto B1163 end;
  B1163:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1165:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(1173); goto B1173 end else begin D.Step(1170); goto B1170 end;
  B1170:
    v1 := -(1);
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B1173:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B1175, B1193, B1206, B1215, B1223, B1236, B1241, B1253;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27: LongInt;
  begin
    case PC of
      1175: goto B1175;
      1193: goto B1193;
      1206: goto B1206;
      1215: goto B1215;
      1223: goto B1223;
      1236: goto B1236;
      1241: goto B1241;
      1253: goto B1253;
    else D.Trap('invalid continuation') end;
  B1175:
    D.SaveValues();
    D.Reserve(3);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^-1)];
    v3 := LongInt(Int64(v1) - (v2));
    D.Words[D.Check(D.Frame^+11)] := v3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := LongInt(Int64(v4) - (v5));
    D.Words[D.Check(D.Frame^+10)] := v6;
    v7 := D.Words[D.Check(D.Frame^+11)];
    v8 := v6 or (v7);
    v9 := Ord(v8=0);
    if v9=0 then begin D.Step(1206); goto B1206 end else begin D.Step(1193); goto B1193 end;
  B1193:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := LongInt(Int64(v3) * (v3));
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := LongInt(Int64(v5) - (v6));
    v8 := LongInt(Int64(v7) * (v7));
    v9 := LongInt(Int64(v4) + (v8));
    D.ResultWord(v9);
    D.ReturnFrame();
    Exit;
  B1206:
    v1 := D.Words[D.Check(D.Frame^-1)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 1215;
    D.Enter(7,D.Frame^);
    Exit;
  B1215:
    D.Release(1);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(1236); goto B1236 end else begin D.Step(1223); goto B1223 end;
  B1223:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := LongInt(Int64(v3) * (v3));
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := LongInt(Int64(v5) - (v6));
    v8 := LongInt(Int64(v7) * (v7));
    v9 := LongInt(Int64(v4) + (v8));
    D.ResultWord(v9);
    D.ReturnFrame();
    Exit;
  B1236:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(1253); goto B1253 end else begin D.Step(1241); goto B1241 end;
  B1241:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := LongInt(Int64(v3) * (v3));
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := LongInt(Int64(v5) - (v6));
    v8 := LongInt(Int64(v7) * (v7));
    v9 := LongInt(Int64(v4) + (v8));
    D.ResultWord(v9);
    D.ReturnFrame();
    Exit;
  B1253:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := LongInt(Int64(v1) * (v2));
    v4 := -(v3);
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+11)];
    v7 := LongInt(Int64(v5) * (v6));
    v8 := LongInt(Int64(v4) - (v7));
    D.Words[D.Check(D.Frame^+12)] := v8;
    v9 := D.Words[D.Check(D.Frame^+10)];
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := LongInt(Int64(v9) * (v10));
    v12 := D.Words[D.Check(D.Frame^+11)];
    v13 := D.Words[D.Check(D.Frame^+4)];
    v14 := LongInt(Int64(v12) * (v13));
    v15 := LongInt(Int64(v11) + (v14));
    v16 := D.Words[D.Check(D.Frame^+12)];
    v17 := LongInt(Int64(v15) + (v16));
    v18 := RealBits(v17);
    v19 := RealBits(RealValue(v18) * RealValue(v18));
    v20 := D.Words[D.Check(D.Frame^+10)];
    v21 := LongInt(Int64(v20) * (v20));
    v22 := D.Words[D.Check(D.Frame^+11)];
    v23 := LongInt(Int64(v22) * (v22));
    v24 := LongInt(Int64(v21) + (v23));
    v25 := RealBits(v24);
    if RealValue(v25)=0 then D.Trap('real division by zero');
    v26 := RealBits(RealValue(v19) / RealValue(v25));
    v27 := Trunc(RealValue(v26));
    D.ResultWord(v27);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B1289, B1309, B1319, B1326, B1336, B1360, B1385, B1389, B1424, B1429, B1431, B1432, B1436, B1446, B1455;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29: LongInt;
  begin
    case PC of
      1289: goto B1289;
      1309: goto B1309;
      1319: goto B1319;
      1326: goto B1326;
      1336: goto B1336;
      1360: goto B1360;
      1385: goto B1385;
      1389: goto B1389;
      1424: goto B1424;
      1429: goto B1429;
      1431: goto B1431;
      1432: goto B1432;
      1436: goto B1436;
      1446: goto B1446;
      1455: goto B1455;
    else D.Trap('invalid continuation') end;
  B1289:
    D.Reserve(13);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := 3+1;
    v6 := D.Reserve(v5);
    D.Words[D.Check(D.Frame^+5)] := v6;
    D.CopyWords(v6,v4,v5);
    D.Words[D.Check(D.Frame^+13)] := 2147483520;
    D.Words[D.Check(D.Frame^+14)] := 2147483520;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(Int64(v9)+2)];
    v11 := Ord(v8 > v10);
    if v11=0 then begin D.Step(1319); goto B1319 end else begin D.Step(1309); goto B1309 end;
  B1309:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v5)+2)] := v6;
    begin D.Step(1319); goto B1319 end;
  B1319:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := Ord(v2 > v4);
    if v5=0 then begin D.Step(1336); goto B1336 end else begin D.Step(1326); goto B1326 end;
  B1326:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    D.Words[D.Check(Int64(v3)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v5)+3)] := v6;
    begin D.Step(1336); goto B1336 end;
  B1336:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    D.Words[D.Check(D.Frame^+10)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    D.Words[D.Check(D.Frame^+11)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    D.Words[D.Check(D.Frame^+12)] := v8;
    D.Words[D.Check(D.Frame^+7)] := 0;
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Check(Int64(v9)+1)];
    v11 := LongInt(Int64(v10) - (1));
    D.Words[D.Check(D.Frame^+15)] := v11;
    v12 := Ord(v11 >= 0);
    if v12=0 then begin D.Step(1455); goto B1455 end else begin D.Step(1360); goto B1360 end;
  B1360:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    if (v3<0) or (v3>65535) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    D.Words[D.Check(D.Frame^+14)] := v4;
    v5 := D.Words[D.Check(Int64(v4)+2)];
    D.Words[D.Check(D.Frame^+13)] := v5;
    D.Words[D.Check(D.Frame^+8)] := 0;
    v6 := D.Words[D.Check(D.Frame^+14)];
    v7 := D.Words[D.Check(Int64(v6)+3)];
    v8 := LongInt(Int64(v7) - (1));
    D.Words[D.Check(D.Frame^+16)] := v8;
    v9 := Ord(v8 >= 0);
    if v9=0 then begin D.Step(1446); goto B1446 end else begin D.Step(1385); goto B1385 end;
  B1385:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    if v2=0 then begin D.Step(1436); goto B1436 end else begin D.Step(1389); goto B1389 end;
  B1389:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(2)];
    v4 := v2 and (v3);
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := Ord(v4 <= v5);
    v7 := D.Words[D.Check(D.Frame^+13)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := LongInt(RorDWord(Cardinal(v8),16 and 31));
    v10 := D.Words[D.Global(2)];
    v11 := v9 and (v10);
    v12 := D.Words[D.Check(D.Frame^+12)];
    v13 := Ord(v11 <= v12);
    v14 := v6 and (v13);
    v15 := D.Words[D.Check(D.Frame^+13)];
    v16 := D.Words[D.Check(Int64(v15)+1)];
    v17 := D.Words[D.Global(2)];
    v18 := v16 and (v17);
    v19 := D.Words[D.Check(D.Frame^+9)];
    v20 := Ord(v18 >= v19);
    v21 := v14 and (v20);
    v22 := D.Words[D.Check(D.Frame^+13)];
    v23 := D.Words[D.Check(Int64(v22)+1)];
    v24 := LongInt(RorDWord(Cardinal(v23),16 and 31));
    v25 := D.Words[D.Global(2)];
    v26 := v24 and (v25);
    v27 := D.Words[D.Check(D.Frame^+11)];
    v28 := Ord(v26 >= v27);
    v29 := v21 and (v28);
    if v29=0 then begin D.Step(1432); goto B1432 end else begin D.Step(1424); goto B1424 end;
  B1424:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1429;
    D.IndirectCall();
    Exit;
  B1429:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1432); goto B1432 end else begin D.Step(1431); goto B1431 end;
  B1431:
    D.ReturnFrame();
    Exit;
  B1432:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := LongInt(Int64(v1) + (3));
    D.Words[D.Check(D.Frame^+13)] := v2;
    begin D.Step(1436); goto B1436 end;
  B1436:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1385); goto B1385 end else begin D.Step(1446); goto B1446 end;
  B1446:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1360); goto B1360 end else begin D.Step(1455); goto B1455 end;
  B1455:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B1456, B1486, B1488, B1495, B1507, B1514, B1526, B1578, B1597, B1606, B1627, B1633, B1672, B1679, B1684, B1691, B1758, B1799, B1801, B1817, B1824, B1840, B1847, B1865, B1872, B1890, B1895, B1897, B1907, B1926, B1939;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40, v41, v42, v43, v44, v45, v46, v47, v48: LongInt;
  begin
    case PC of
      1456: goto B1456;
      1486: goto B1486;
      1488: goto B1488;
      1495: goto B1495;
      1507: goto B1507;
      1514: goto B1514;
      1526: goto B1526;
      1578: goto B1578;
      1597: goto B1597;
      1606: goto B1606;
      1627: goto B1627;
      1633: goto B1633;
      1672: goto B1672;
      1679: goto B1679;
      1684: goto B1684;
      1691: goto B1691;
      1758: goto B1758;
      1799: goto B1799;
      1801: goto B1801;
      1817: goto B1817;
      1824: goto B1824;
      1840: goto B1840;
      1847: goto B1847;
      1865: goto B1865;
      1872: goto B1872;
      1890: goto B1890;
      1895: goto B1895;
      1897: goto B1897;
      1907: goto B1907;
      1926: goto B1926;
      1939: goto B1939;
    else D.Trap('invalid continuation') end;
  B1456:
    D.SaveValues();
    D.Reserve(15);
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := 3+1;
    v3 := D.Reserve(v2);
    D.Words[D.Check(D.Frame^+8)] := v3;
    D.CopyWords(v3,v1,v2);
    D.Words[D.Check(D.Frame^+20)] := 2147483520;
    D.Words[D.Check(D.Frame^+21)] := 2147483520;
    v4 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+22)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v5)+0)] := 2147483520;
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v6)+0)] := 0;
    v7 := D.Words[D.Check(D.Frame^-1)];
    v8 := D.Words[D.Check(Int64(v7)+4)];
    v9 := Ord((Cardinal(1)<32) and Odd(Cardinal(v8) shr (1 and 31)));
    if v9=0 then begin D.Step(1488); goto B1488 end else begin D.Step(1486); goto B1486 end;
  B1486:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1488:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := Ord(v2 > v4);
    if v5=0 then begin D.Step(1507); goto B1507 end else begin D.Step(1495); goto B1495 end;
  B1495:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+17)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+17)];
    D.Words[D.Check(Int64(v5)+2)] := v6;
    begin D.Step(1507); goto B1507 end;
  B1507:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := Ord(v2 > v4);
    if v5=0 then begin D.Step(1526); goto B1526 end else begin D.Step(1514); goto B1514 end;
  B1514:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+17)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    D.Words[D.Check(Int64(v3)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+17)];
    D.Words[D.Check(Int64(v5)+3)] := v6;
    begin D.Step(1526); goto B1526 end;
  B1526:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (8));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := LongInt(Int64(v4) - (v5));
    D.Words[D.Check(D.Frame^+9)] := v6;
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(Int64(v7)+2)];
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := LongInt(Int64(v8) + (v9));
    D.Words[D.Check(D.Frame^+11)] := v10;
    v11 := D.Words[D.Check(D.Frame^+8)];
    v12 := D.Words[D.Check(Int64(v11)+1)];
    v13 := D.Words[D.Check(D.Frame^+7)];
    v14 := LongInt(Int64(v12) - (v13));
    D.Words[D.Check(D.Frame^+10)] := v14;
    v15 := D.Words[D.Check(D.Frame^+8)];
    v16 := D.Words[D.Check(Int64(v15)+3)];
    v17 := D.Words[D.Check(D.Frame^+7)];
    v18 := LongInt(Int64(v16) + (v17));
    D.Words[D.Check(D.Frame^+12)] := v18;
    v19 := D.Words[D.Check(D.Frame^+8)];
    v20 := D.Words[D.Check(Int64(v19)+2)];
    v21 := D.Words[D.Check(D.Frame^+8)];
    v22 := D.Words[D.Check(Int64(v21)+0)];
    v23 := LongInt(Int64(v20) - (v22));
    D.Words[D.Check(D.Frame^+13)] := v23;
    v24 := D.Words[D.Check(D.Frame^+8)];
    v25 := D.Words[D.Check(Int64(v24)+3)];
    v26 := D.Words[D.Check(D.Frame^+8)];
    v27 := D.Words[D.Check(Int64(v26)+1)];
    v28 := LongInt(Int64(v25) - (v27));
    D.Words[D.Check(D.Frame^+14)] := v28;
    D.Words[D.Check(D.Frame^+17)] := 0;
    v29 := D.Words[D.Check(D.Frame^-2)];
    v30 := D.Words[D.Check(Int64(v29)+1)];
    v31 := LongInt(Int64(v30) - (1));
    D.Words[D.Check(D.Frame^+23)] := v31;
    v32 := Ord(v31 >= 0);
    if v32=0 then begin D.Step(1939); goto B1939 end else begin D.Step(1578); goto B1578 end;
  B1578:
    v1 := D.Words[D.Check(D.Frame^-2)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+17)];
    if (v3<0) or (v3>65535) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    D.Words[D.Check(D.Frame^+20)] := v4;
    v5 := D.Words[D.Check(D.Frame^-1)];
    v6 := Ord(v4 <> v5);
    if v6=0 then begin D.Step(1926); goto B1926 end else begin D.Step(1597); goto B1597 end;
  B1597:
    v1 := D.Words[D.Check(D.Frame^+20)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord((Cardinal(1)<32) and Odd(Cardinal(v2) shr (1 and 31)));
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(1926); goto B1926 end else begin D.Step(1606); goto B1606 end;
  B1606:
    v1 := D.Words[D.Check(D.Frame^+20)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(D.Frame^+21)] := v2;
    D.Words[D.Check(D.Frame^+18)] := 0;
    v3 := D.Words[D.Check(D.Frame^+20)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := LongInt(Int64(v4) - (1));
    D.Words[D.Check(D.Frame^+24)] := v5;
    v6 := Ord(v5 >= 0);
    if v6=0 then begin D.Step(1926); goto B1926 end else begin D.Step(1627); goto B1627 end;
  B1627:
    v1 := D.Words[D.Check(D.Frame^+21)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    if v2=0 then begin D.Step(1907); goto B1907 end else begin D.Step(1633); goto B1633 end;
  B1633:
    v1 := D.Words[D.Check(D.Frame^+21)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(2)];
    v4 := v2 and (v3);
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := Ord(v4 <= v5);
    v7 := D.Words[D.Check(D.Frame^+21)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := LongInt(RorDWord(Cardinal(v8),16 and 31));
    v10 := D.Words[D.Global(2)];
    v11 := v9 and (v10);
    v12 := D.Words[D.Check(D.Frame^+12)];
    v13 := Ord(v11 <= v12);
    v14 := v6 and (v13);
    v15 := D.Words[D.Check(D.Frame^+21)];
    v16 := D.Words[D.Check(Int64(v15)+1)];
    v17 := D.Words[D.Global(2)];
    v18 := v16 and (v17);
    v19 := D.Words[D.Check(D.Frame^+9)];
    v20 := Ord(v18 >= v19);
    v21 := v14 and (v20);
    v22 := D.Words[D.Check(D.Frame^+21)];
    v23 := D.Words[D.Check(Int64(v22)+1)];
    v24 := LongInt(RorDWord(Cardinal(v23),16 and 31));
    v25 := D.Words[D.Global(2)];
    v26 := v24 and (v25);
    v27 := D.Words[D.Check(D.Frame^+10)];
    v28 := Ord(v26 >= v27);
    v29 := v21 and (v28);
    if v29=0 then begin D.Step(1907); goto B1907 end else begin D.Step(1672); goto B1672 end;
  B1672:
    v1 := D.Words[D.Check(D.Frame^+20)];
    v2 := D.Words[D.Check(D.Frame^+18)];
    v3 := D.Words[D.Check(D.Frame^+22)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1679;
    D.Enter(1,D.Frame^);
    Exit;
  B1679:
    v1 := D.Words[D.Check(D.Frame^+22)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    if v2=0 then begin D.Step(1907); goto B1907 end else begin D.Step(1684); goto B1684 end;
  B1684:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+22)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord((Cardinal(v1)<32) and Odd(Cardinal(v3) shr (v1 and 31)));
    if v4=0 then begin D.Step(1907); goto B1907 end else begin D.Step(1691); goto B1691 end;
  B1691:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+22)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := LongInt(Int64(v1) + (v3));
    v5 := LongInt(Int64(v4) * (v4));
    D.Words[D.Check(D.Frame^+19)] := v5;
    v6 := D.Words[D.Check(D.Frame^+22)];
    v7 := D.Words[D.Check(Int64(v6)+2)];
    v8 := D.Words[D.Check(D.Frame^+22)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    v10 := LongInt(Int64(v7) - (v9));
    D.Words[D.Check(D.Frame^+15)] := v10;
    v11 := D.Words[D.Check(D.Frame^+22)];
    v12 := D.Words[D.Check(Int64(v11)+3)];
    v13 := D.Words[D.Check(D.Frame^+22)];
    v14 := D.Words[D.Check(Int64(v13)+1)];
    v15 := LongInt(Int64(v12) - (v14));
    D.Words[D.Check(D.Frame^+16)] := v15;
    v16 := D.Words[D.Check(D.Frame^+13)];
    v17 := D.Words[D.Check(D.Frame^+22)];
    v18 := D.Words[D.Check(Int64(v17)+1)];
    v19 := D.Words[D.Check(D.Frame^+8)];
    v20 := D.Words[D.Check(Int64(v19)+1)];
    v21 := LongInt(Int64(v18) - (v20));
    v22 := LongInt(Int64(v16) * (v21));
    v23 := D.Words[D.Check(D.Frame^+14)];
    v24 := D.Words[D.Check(D.Frame^+22)];
    v25 := D.Words[D.Check(Int64(v24)+0)];
    v26 := D.Words[D.Check(D.Frame^+8)];
    v27 := D.Words[D.Check(Int64(v26)+0)];
    v28 := LongInt(Int64(v25) - (v27));
    v29 := LongInt(Int64(v23) * (v28));
    v30 := LongInt(Int64(v22) - (v29));
    v31 := Ord(v30 >= 0);
    v32 := D.Words[D.Check(D.Frame^+13)];
    v33 := D.Words[D.Check(D.Frame^+22)];
    v34 := D.Words[D.Check(Int64(v33)+3)];
    v35 := D.Words[D.Check(D.Frame^+8)];
    v36 := D.Words[D.Check(Int64(v35)+1)];
    v37 := LongInt(Int64(v34) - (v36));
    v38 := LongInt(Int64(v32) * (v37));
    v39 := D.Words[D.Check(D.Frame^+14)];
    v40 := D.Words[D.Check(D.Frame^+22)];
    v41 := D.Words[D.Check(Int64(v40)+2)];
    v42 := D.Words[D.Check(D.Frame^+8)];
    v43 := D.Words[D.Check(Int64(v42)+0)];
    v44 := LongInt(Int64(v41) - (v43));
    v45 := LongInt(Int64(v39) * (v44));
    v46 := LongInt(Int64(v38) - (v45));
    v47 := Ord(v46 >= 0);
    v48 := Ord(v31 <> v47);
    if v48=0 then begin D.ResultWord(0); begin D.Step(1799); goto B1799 end end else begin D.Step(1758); goto B1758 end;
  B1758:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(D.Frame^+22)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := LongInt(Int64(v3) - (v5));
    v7 := LongInt(Int64(v1) * (v6));
    v8 := D.Words[D.Check(D.Frame^+16)];
    v9 := D.Words[D.Check(D.Frame^+8)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    v11 := D.Words[D.Check(D.Frame^+22)];
    v12 := D.Words[D.Check(Int64(v11)+0)];
    v13 := LongInt(Int64(v10) - (v12));
    v14 := LongInt(Int64(v8) * (v13));
    v15 := LongInt(Int64(v7) - (v14));
    v16 := Ord(v15 >= 0);
    v17 := D.Words[D.Check(D.Frame^+15)];
    v18 := D.Words[D.Check(D.Frame^+8)];
    v19 := D.Words[D.Check(Int64(v18)+3)];
    v20 := D.Words[D.Check(D.Frame^+22)];
    v21 := D.Words[D.Check(Int64(v20)+1)];
    v22 := LongInt(Int64(v19) - (v21));
    v23 := LongInt(Int64(v17) * (v22));
    v24 := D.Words[D.Check(D.Frame^+16)];
    v25 := D.Words[D.Check(D.Frame^+8)];
    v26 := D.Words[D.Check(Int64(v25)+2)];
    v27 := D.Words[D.Check(D.Frame^+22)];
    v28 := D.Words[D.Check(Int64(v27)+0)];
    v29 := LongInt(Int64(v26) - (v28));
    v30 := LongInt(Int64(v24) * (v29));
    v31 := LongInt(Int64(v23) - (v30));
    v32 := Ord(v31 >= 0);
    v33 := Ord(v16 <> v32);
    D.ResultWord(v33);
    begin D.Step(1799); goto B1799 end;
  B1799:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(1895); goto B1895 end end else begin D.Step(1801); goto B1801 end;
  B1801:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    v9 := D.Words[D.Check(D.Frame^+22)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    v11 := D.Words[D.Check(D.Frame^+22)];
    v12 := D.Words[D.Check(Int64(v11)+1)];
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(v10);
    D.ResultWord(v12);
    PC := 1817;
    D.Enter(6,D.Frame^);
    Exit;
  B1817:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := D.Argument();
    v3 := Ord(v2 < v1);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(1895); goto B1895 end end else begin D.Step(1824); goto B1824 end;
  B1824:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    v9 := D.Words[D.Check(D.Frame^+22)];
    v10 := D.Words[D.Check(Int64(v9)+2)];
    v11 := D.Words[D.Check(D.Frame^+22)];
    v12 := D.Words[D.Check(Int64(v11)+3)];
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(v10);
    D.ResultWord(v12);
    PC := 1840;
    D.Enter(6,D.Frame^);
    Exit;
  B1840:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := D.Argument();
    v3 := Ord(v2 < v1);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(1895); goto B1895 end end else begin D.Step(1847); goto B1847 end;
  B1847:
    v1 := D.Words[D.Check(D.Frame^+22)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+22)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Check(D.Frame^+22)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := D.Words[D.Check(D.Frame^+22)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    v9 := D.Words[D.Check(D.Frame^+8)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    v11 := D.Words[D.Check(D.Frame^+8)];
    v12 := D.Words[D.Check(Int64(v11)+1)];
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(v10);
    D.ResultWord(v12);
    PC := 1865;
    D.Enter(6,D.Frame^);
    Exit;
  B1865:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := D.Argument();
    v3 := Ord(v2 < v1);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(1895); goto B1895 end end else begin D.Step(1872); goto B1872 end;
  B1872:
    v1 := D.Words[D.Check(D.Frame^+22)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+22)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Check(D.Frame^+22)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := D.Words[D.Check(D.Frame^+22)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    v9 := D.Words[D.Check(D.Frame^+8)];
    v10 := D.Words[D.Check(Int64(v9)+2)];
    v11 := D.Words[D.Check(D.Frame^+8)];
    v12 := D.Words[D.Check(Int64(v11)+3)];
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(v10);
    D.ResultWord(v12);
    PC := 1890;
    D.Enter(6,D.Frame^);
    Exit;
  B1890:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := D.Argument();
    v3 := Ord(v2 < v1);
    D.ResultWord(v3);
    begin D.Step(1895); goto B1895 end;
  B1895:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1907); goto B1907 end else begin D.Step(1897); goto B1897 end;
  B1897:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+20)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+18)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1907:
    v1 := D.Words[D.Check(D.Frame^+21)];
    v2 := LongInt(Int64(v1) + (3));
    D.Words[D.Check(D.Frame^+21)] := v2;
    v3 := D.Words[D.Check(D.Frame^+18)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+18)] := v4;
    v5 := D.Words[D.Check(D.Frame^+24)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(1627); goto B1627 end else begin D.Step(1926); goto B1926 end;
  B1926:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+17)] := v2;
    v3 := D.Words[D.Check(D.Frame^+23)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1578); goto B1578 end else begin D.Step(1939); goto B1939 end;
  B1939:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B1941;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      1941: goto B1941;
    else D.Trap('invalid continuation') end;
  B1941:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+9)];
    v5 := SarLongInt(v4,5 and 31);
    if (v5<0) or (v5>499) then D.Trap('range');
    v6 := LongInt(Int64(v2) + (v5));
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+9)];
    v9 := v8 and (31);
    if (v9<0) or (v9>31) then D.Trap('range');
    v10 := D.Check(v6);
    if Cardinal(v9)>31 then D.Trap('set element');
    D.Words[v10] := D.Words[v10] or (1 shl v9);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B1962;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      1962: goto B1962;
    else D.Trap('invalid continuation') end;
  B1962:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := v2 and (31);
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+10)];
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+9)];
    v8 := SarLongInt(v7,5 and 31);
    if (v8<0) or (v8>499) then D.Trap('range');
    v9 := D.Words[D.Check(Int64(v5)+(v8))];
    v10 := Ord((Cardinal(v3)<32) and Odd(Cardinal(v9) shr (v3 and 31)));
    D.ResultWord(v10);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B1980, B2005, B2012, B2014, B2021, B2039, B2041, B2048, B2053, B2061, B2069, B2076, B2083, B2085, B2088, B2103, B2105, B2123, B2144, B2151, B2155, B2162, B2164, B2168, B2175, B2180, B2192, B2202, B2206, B2213, B2218, B2230, B2242, B2246, B2253, B2258, B2270, B2280, B2284, B2291, B2296, B2308, B2320, B2329, B2336, B2338, B2341, B2343, B2348, B2354, B2371, B2375, B2377, B2390, B2392, B2394, B2397, B2407, B2448;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22: LongInt;
  begin
    case PC of
      1980: goto B1980;
      2005: goto B2005;
      2012: goto B2012;
      2014: goto B2014;
      2021: goto B2021;
      2039: goto B2039;
      2041: goto B2041;
      2048: goto B2048;
      2053: goto B2053;
      2061: goto B2061;
      2069: goto B2069;
      2076: goto B2076;
      2083: goto B2083;
      2085: goto B2085;
      2088: goto B2088;
      2103: goto B2103;
      2105: goto B2105;
      2123: goto B2123;
      2144: goto B2144;
      2151: goto B2151;
      2155: goto B2155;
      2162: goto B2162;
      2164: goto B2164;
      2168: goto B2168;
      2175: goto B2175;
      2180: goto B2180;
      2192: goto B2192;
      2202: goto B2202;
      2206: goto B2206;
      2213: goto B2213;
      2218: goto B2218;
      2230: goto B2230;
      2242: goto B2242;
      2246: goto B2246;
      2253: goto B2253;
      2258: goto B2258;
      2270: goto B2270;
      2280: goto B2280;
      2284: goto B2284;
      2291: goto B2291;
      2296: goto B2296;
      2308: goto B2308;
      2320: goto B2320;
      2329: goto B2329;
      2336: goto B2336;
      2338: goto B2338;
      2341: goto B2341;
      2343: goto B2343;
      2348: goto B2348;
      2354: goto B2354;
      2371: goto B2371;
      2375: goto B2375;
      2377: goto B2377;
      2390: goto B2390;
      2392: goto B2392;
      2394: goto B2394;
      2397: goto B2397;
      2407: goto B2407;
      2448: goto B2448;
    else D.Trap('invalid continuation') end;
  B1980:
    D.SaveValues();
    D.Reserve(9);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := 3+1;
    v3 := D.Reserve(v2);
    D.Words[D.Check(D.Frame^+7)] := v3;
    D.CopyWords(v3,v1,v2);
    v4 := D.Reserve(500);
    D.Words[D.Check(D.Frame^+10)] := v4;
    D.Words[D.Check(D.Frame^+15)] := 2147483520;
    v5 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+17)] := v5;
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := D.Words[D.Check(Int64(v8)+2)];
    v10 := Ord(v7 = v9);
    if v10=0 then begin D.Step(2014); goto B2014 end else begin D.Step(2005); goto B2005 end;
  B2005:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := Ord(v2 = v4);
    if v5=0 then begin D.Step(2014); goto B2014 end else begin D.Step(2012); goto B2012 end;
  B2012:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B2014:
    D.Words[D.Check(D.Frame^+14)] := 0;
    D.Words[D.Check(D.Frame^+18)] := 499;
    begin D.Step(2021); goto B2021 end;
  B2021:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    if (v2<0) or (v2>499) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v2))] := 0;
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+14)] := v4;
    v5 := D.Words[D.Check(D.Frame^+18)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(2021); goto B2021 end else begin D.Step(2039); goto B2039 end;
  B2039:
    D.Words[D.Check(D.Frame^+9)] := 0;
    begin D.Step(2041); goto B2041 end;
  B2041:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := Ord(v1 < v3);
    if v4=0 then begin D.Step(2354); goto B2354 end else begin D.Step(2048); goto B2048 end;
  B2048:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+17)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2053;
    D.Enter(1,D.Frame^);
    Exit;
  B2053:
    D.Words[D.Check(D.Frame^+11)] := 0;
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    if v2=0 then begin D.Step(2338); goto B2338 end else begin D.Step(2061); goto B2061 end;
  B2061:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+17)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord((Cardinal(v1)<32) and Odd(Cardinal(v3) shr (v1 and 31)));
    if v4=0 then begin D.Step(2338); goto B2338 end else begin D.Step(2069); goto B2069 end;
  B2069:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(2338); goto B2338 end else begin D.Step(2076); goto B2076 end;
  B2076:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(2338); goto B2338 end else begin D.Step(2083); goto B2083 end;
  B2083:
    PC := 2085;
    D.Enter(21,D.Frame^);
    Exit;
  B2085:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2338); goto B2338 end else begin D.Step(2088); goto B2088 end;
  B2088:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+17)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+17)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := D.Words[D.Check(D.Frame^+17)];
    v7 := D.Words[D.Check(Int64(v6)+2)];
    v8 := D.Words[D.Check(D.Frame^+17)];
    v9 := D.Words[D.Check(Int64(v8)+3)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v7);
    D.ResultWord(v9);
    PC := 2103;
    D.Enter(19,D.Frame^);
    Exit;
  B2103:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2338); goto B2338 end else begin D.Step(2105); goto B2105 end;
  B2105:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+17)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Check(D.Frame^+17)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := D.Words[D.Check(D.Frame^+17)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    v11 := D.Words[D.Check(D.Frame^+7)];
    v12 := D.Words[D.Check(Int64(v11)+1)];
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(v10);
    D.ResultWord(v12);
    PC := 2123;
    D.Enter(7,D.Frame^);
    Exit;
  B2123:
    D.Release(1);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := D.Words[D.Check(D.Frame^+17)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+17)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := D.Words[D.Check(D.Frame^+17)];
    v7 := D.Words[D.Check(Int64(v6)+2)];
    v8 := D.Words[D.Check(D.Frame^+17)];
    v9 := D.Words[D.Check(Int64(v8)+3)];
    v10 := D.Words[D.Check(D.Frame^+7)];
    v11 := D.Words[D.Check(Int64(v10)+2)];
    v12 := D.Words[D.Check(D.Frame^+7)];
    v13 := D.Words[D.Check(Int64(v12)+3)];
    D.ResultWord(v5);
    D.ResultWord(v7);
    D.ResultWord(v9);
    D.ResultWord(v11);
    D.ResultWord(v13);
    PC := 2144;
    D.Enter(7,D.Frame^);
    Exit;
  B2144:
    D.Release(1);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+13)] := v1;
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(2164); goto B2164 end else begin D.Step(2151); goto B2151 end;
  B2151:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2164); goto B2164 end else begin D.Step(2155); goto B2155 end;
  B2155:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 >= v3);
    if v4=0 then begin D.Step(2338); goto B2338 end else begin D.Step(2162); goto B2162 end;
  B2162:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B2164:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2242); goto B2242 end else begin D.Step(2168); goto B2168 end;
  B2168:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(2206); goto B2206 end else begin D.Step(2175); goto B2175 end;
  B2175:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(2192); goto B2192 end else begin D.Step(2180); goto B2180 end;
  B2180:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+17)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+17)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    D.Words[D.Check(Int64(v4)+1)] := v6;
    begin D.Step(2202); goto B2202 end;
  B2192:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+17)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+17)];
    v6 := D.Words[D.Check(Int64(v5)+3)];
    D.Words[D.Check(Int64(v4)+1)] := v6;
    begin D.Step(2202); goto B2202 end;
  B2202:
    D.Words[D.Check(D.Frame^+11)] := 1;
    begin D.Step(2338); goto B2338 end;
  B2206:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2338); goto B2338 end else begin D.Step(2213); goto B2213 end;
  B2213:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(2230); goto B2230 end else begin D.Step(2218); goto B2218 end;
  B2218:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+17)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+17)];
    v6 := D.Words[D.Check(Int64(v5)+3)];
    D.Words[D.Check(Int64(v4)+1)] := v6;
    begin D.Step(2338); goto B2338 end;
  B2230:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+17)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+17)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    D.Words[D.Check(Int64(v4)+1)] := v6;
    begin D.Step(2338); goto B2338 end;
  B2242:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2320); goto B2320 end else begin D.Step(2246); goto B2246 end;
  B2246:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(2284); goto B2284 end else begin D.Step(2253); goto B2253 end;
  B2253:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(2270); goto B2270 end else begin D.Step(2258); goto B2258 end;
  B2258:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+17)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+2)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+17)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    D.Words[D.Check(Int64(v4)+3)] := v6;
    begin D.Step(2280); goto B2280 end;
  B2270:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+17)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.Words[D.Check(Int64(v1)+2)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+17)];
    v6 := D.Words[D.Check(Int64(v5)+3)];
    D.Words[D.Check(Int64(v4)+3)] := v6;
    begin D.Step(2280); goto B2280 end;
  B2280:
    D.Words[D.Check(D.Frame^+11)] := 1;
    begin D.Step(2338); goto B2338 end;
  B2284:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2338); goto B2338 end else begin D.Step(2291); goto B2291 end;
  B2291:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(2308); goto B2308 end else begin D.Step(2296); goto B2296 end;
  B2296:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+17)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+2)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+17)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    D.Words[D.Check(Int64(v4)+3)] := v6;
    begin D.Step(2338); goto B2338 end;
  B2308:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+17)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.Words[D.Check(Int64(v1)+2)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+17)];
    v6 := D.Words[D.Check(Int64(v5)+3)];
    D.Words[D.Check(Int64(v4)+3)] := v6;
    begin D.Step(2338); goto B2338 end;
  B2320:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 < 0);
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := Ord(v3 < 0);
    v5 := Ord(v2 <> v4);
    if v5=0 then begin D.Step(2338); goto B2338 end else begin D.Step(2329); goto B2329 end;
  B2329:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 <= v3);
    if v4=0 then begin D.Step(2338); goto B2338 end else begin D.Step(2336); goto B2336 end;
  B2336:
    D.Words[D.Check(D.Frame^+11)] := 1;
    begin D.Step(2338); goto B2338 end;
  B2338:
    v1 := D.Words[D.Check(D.Frame^+11)];
    if v1=0 then begin D.Step(2348); goto B2348 end else begin D.Step(2341); goto B2341 end;
  B2341:
    PC := 2343;
    D.Enter(20,D.Frame^);
    Exit;
  B2343:
    D.Words[D.Check(D.Frame^+9)] := 0;
    begin D.Step(2041); goto B2041 end;
  B2348:
    v1 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(2041); goto B2041 end;
  B2354:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Check(D.Frame^+15);
    v8 := D.Check(D.Frame^+16);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 2371;
    D.Enter(17,D.Frame^);
    Exit;
  B2371:
    D.Release(2);
    v1 := D.Argument();
    if v1=0 then begin D.Step(2377); goto B2377 end else begin D.Step(2375); goto B2375 end;
  B2375:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B2377:
    D.Words[D.Check(D.Frame^+9)] := 0;
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+18)] := v3;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(2407); goto B2407 end else begin D.Step(2390); goto B2390 end;
  B2390:
    PC := 2392;
    D.Enter(21,D.Frame^);
    Exit;
  B2392:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2397); goto B2397 end else begin D.Step(2394); goto B2394 end;
  B2394:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2397;
    D.Enter(5,D.Frame^);
    Exit;
  B2397:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+18)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2390); goto B2390 end else begin D.Step(2407); goto B2407 end;
  B2407:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+17)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    D.Words[D.Check(Int64(v4)+2)] := v6;
    v7 := D.Words[D.Check(D.Frame^+17)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := D.Words[D.Check(Int64(v8)+1)];
    D.Words[D.Check(Int64(v7)+1)] := v9;
    v10 := D.Words[D.Check(D.Frame^+17)];
    v11 := D.Words[D.Check(D.Frame^+7)];
    v12 := D.Words[D.Check(Int64(v11)+3)];
    D.Words[D.Check(Int64(v10)+3)] := v12;
    v13 := D.Words[D.Check(D.Frame^+17)];
    v14 := D.Words[D.Check(D.Frame^+5)];
    if Cardinal(v14)>31 then D.Trap('set element');
    v15 := LongInt(Cardinal(1) shl v14);
    D.Words[D.Check(Int64(v13)+5)] := v15;
    v16 := D.Words[D.Check(D.Frame^+17)];
    v17 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v16)+4)] := v17;
    v18 := D.Words[D.Check(D.Frame^+17)];
    D.Words[D.Check(Int64(v18)+6)] := 0;
    v19 := D.Words[D.Check(D.Frame^+17)];
    v20 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v19)+7)] := v20;
    v21 := D.Words[D.Check(D.Frame^+8)];
    v22 := D.Words[D.Check(D.Frame^+17)];
    D.ResultWord(v21);
    D.ResultWord(v22);
    PC := 2448;
    D.Enter(4,D.Frame^);
    Exit;
  B2448:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B2450, B2472, B2479, B2480, B2493, B2497, B2502, B2508, B2519, B2521, B2535, B2552, B2559, B2563, B2600, B2607, B2626, B2629, B2631, B2638, B2657, B2660, B2662, B2666, B2671, B2681, B2689, B2692, B2695, B2697, B2701, B2706, B2716, B2724, B2727, B2730, B2732, B2741, B2748, B2753, B2755, B2758, B2768;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29: LongInt;
  begin
    case PC of
      2450: goto B2450;
      2472: goto B2472;
      2479: goto B2479;
      2480: goto B2480;
      2493: goto B2493;
      2497: goto B2497;
      2502: goto B2502;
      2508: goto B2508;
      2519: goto B2519;
      2521: goto B2521;
      2535: goto B2535;
      2552: goto B2552;
      2559: goto B2559;
      2563: goto B2563;
      2600: goto B2600;
      2607: goto B2607;
      2626: goto B2626;
      2629: goto B2629;
      2631: goto B2631;
      2638: goto B2638;
      2657: goto B2657;
      2660: goto B2660;
      2662: goto B2662;
      2666: goto B2666;
      2671: goto B2671;
      2681: goto B2681;
      2689: goto B2689;
      2692: goto B2692;
      2695: goto B2695;
      2697: goto B2697;
      2701: goto B2701;
      2706: goto B2706;
      2716: goto B2716;
      2724: goto B2724;
      2727: goto B2727;
      2730: goto B2730;
      2732: goto B2732;
      2741: goto B2741;
      2748: goto B2748;
      2753: goto B2753;
      2755: goto B2755;
      2758: goto B2758;
      2768: goto B2768;
    else D.Trap('invalid continuation') end;
  B2450:
    D.Reserve(11);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := 3+1;
    v6 := D.Reserve(v5);
    D.Words[D.Check(D.Frame^+5)] := v6;
    D.CopyWords(v6,v4,v5);
    v7 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+7)] := v7;
    v8 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+8)] := v8;
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Words[D.Check(Int64(v11)+2)];
    v13 := Ord(v10 = v12);
    if v13=0 then begin D.Step(2480); goto B2480 end else begin D.Step(2472); goto B2472 end;
  B2472:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := Ord(v2 = v4);
    if v5=0 then begin D.Step(2480); goto B2480 end else begin D.Step(2479); goto B2479 end;
  B2479:
    D.ReturnFrame();
    Exit;
  B2480:
    D.Words[D.Check(D.Frame^+9)] := 0;
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+14)] := v3;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(2768); goto B2768 end else begin D.Step(2493); goto B2493 end;
  B2493:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2497;
    D.Enter(1,D.Frame^);
    Exit;
  B2497:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    if v2=0 then begin D.Step(2758); goto B2758 end else begin D.Step(2502); goto B2502 end;
  B2502:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord((Cardinal(v1)<32) and Odd(Cardinal(v3) shr (v1 and 31)));
    if v4=0 then begin D.Step(2758); goto B2758 end else begin D.Step(2508); goto B2508 end;
  B2508:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(Int64(v6)+2)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := D.Words[D.Check(Int64(v8)+3)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v7);
    D.ResultWord(v9);
    PC := 2519;
    D.Enter(19,D.Frame^);
    Exit;
  B2519:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2758); goto B2758 end else begin D.Step(2521); goto B2521 end;
  B2521:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Words[D.Check(Int64(v11)+1)];
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(v10);
    D.ResultWord(v12);
    PC := 2535;
    D.Enter(8,D.Frame^);
    Exit;
  B2535:
    D.Release(1);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(Int64(v6)+2)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := D.Words[D.Check(Int64(v8)+3)];
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := D.Words[D.Check(Int64(v10)+2)];
    v12 := D.Words[D.Check(D.Frame^+5)];
    v13 := D.Words[D.Check(Int64(v12)+3)];
    D.ResultWord(v5);
    D.ResultWord(v7);
    D.ResultWord(v9);
    D.ResultWord(v11);
    D.ResultWord(v13);
    PC := 2552;
    D.Enter(8,D.Frame^);
    Exit;
  B2552:
    D.Release(1);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+13)] := v1;
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(2662); goto B2662 end else begin D.Step(2559); goto B2559 end;
  B2559:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2662); goto B2662 end else begin D.Step(2563); goto B2563 end;
  B2563:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v2) - (v4));
    v6 := LongInt(Int64(v5) * (v5));
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(Int64(v9)+1)];
    v11 := LongInt(Int64(v8) - (v10));
    v12 := LongInt(Int64(v11) * (v11));
    v13 := LongInt(Int64(v6) + (v12));
    D.Words[D.Check(D.Frame^+10)] := v13;
    v14 := D.Words[D.Check(D.Frame^+7)];
    v15 := D.Words[D.Check(Int64(v14)+0)];
    v16 := D.Words[D.Check(D.Frame^+5)];
    v17 := D.Words[D.Check(Int64(v16)+2)];
    v18 := LongInt(Int64(v15) - (v17));
    v19 := LongInt(Int64(v18) * (v18));
    v20 := D.Words[D.Check(D.Frame^+7)];
    v21 := D.Words[D.Check(Int64(v20)+1)];
    v22 := D.Words[D.Check(D.Frame^+5)];
    v23 := D.Words[D.Check(Int64(v22)+3)];
    v24 := LongInt(Int64(v21) - (v23));
    v25 := LongInt(Int64(v24) * (v24));
    v26 := LongInt(Int64(v19) + (v25));
    D.Words[D.Check(D.Frame^+11)] := v26;
    v27 := D.Words[D.Check(D.Frame^+10)];
    v28 := D.Words[D.Check(D.Frame^+11)];
    v29 := Ord(v27 < v28);
    if v29=0 then begin D.Step(2631); goto B2631 end else begin D.Step(2600); goto B2600 end;
  B2600:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ForwardWords(v1,v2,8);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2607;
    D.Enter(5,D.Frame^);
    Exit;
  B2607:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+2)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    D.Words[D.Check(Int64(v4)+3)] := v6;
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(Int64(v8)+2)];
    D.Words[D.Check(Int64(v7)+0)] := v9;
    v10 := D.Words[D.Check(D.Frame^+8)];
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Words[D.Check(Int64(v11)+3)];
    D.Words[D.Check(Int64(v10)+1)] := v12;
    v13 := D.Words[D.Check(D.Frame^+6)];
    v14 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v13);
    D.ResultWord(v14);
    PC := 2626;
    D.Enter(4,D.Frame^);
    Exit;
  B2626:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2629;
    D.Enter(4,D.Frame^);
    Exit;
  B2629:
    begin D.Step(2758); goto B2758 end;
  B2631:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ForwardWords(v1,v2,8);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2638;
    D.Enter(5,D.Frame^);
    Exit;
  B2638:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.Words[D.Check(Int64(v1)+2)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+3)];
    D.Words[D.Check(Int64(v4)+3)] := v6;
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    D.Words[D.Check(Int64(v7)+0)] := v9;
    v10 := D.Words[D.Check(D.Frame^+8)];
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Words[D.Check(Int64(v11)+1)];
    D.Words[D.Check(Int64(v10)+1)] := v12;
    v13 := D.Words[D.Check(D.Frame^+6)];
    v14 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v13);
    D.ResultWord(v14);
    PC := 2657;
    D.Enter(4,D.Frame^);
    Exit;
  B2657:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2660;
    D.Enter(4,D.Frame^);
    Exit;
  B2660:
    begin D.Step(2758); goto B2758 end;
  B2662:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2697); goto B2697 end else begin D.Step(2666); goto B2666 end;
  B2666:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(2681); goto B2681 end else begin D.Step(2671); goto B2671 end;
  B2671:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+2)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    D.Words[D.Check(Int64(v4)+3)] := v6;
    begin D.Step(2689); goto B2689 end;
  B2681:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    D.Words[D.Check(Int64(v4)+1)] := v6;
    begin D.Step(2689); goto B2689 end;
  B2689:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2692;
    D.Enter(5,D.Frame^);
    Exit;
  B2692:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2695;
    D.Enter(4,D.Frame^);
    Exit;
  B2695:
    begin D.Step(2758); goto B2758 end;
  B2697:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2732); goto B2732 end else begin D.Step(2701); goto B2701 end;
  B2701:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(2716); goto B2716 end else begin D.Step(2706); goto B2706 end;
  B2706:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.Words[D.Check(Int64(v1)+2)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+3)];
    D.Words[D.Check(Int64(v4)+3)] := v6;
    begin D.Step(2724); goto B2724 end;
  B2716:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+3)];
    D.Words[D.Check(Int64(v4)+1)] := v6;
    begin D.Step(2724); goto B2724 end;
  B2724:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2727;
    D.Enter(5,D.Frame^);
    Exit;
  B2727:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2730;
    D.Enter(4,D.Frame^);
    Exit;
  B2730:
    begin D.Step(2758); goto B2758 end;
  B2732:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 < 0);
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := Ord(v3 < 0);
    v5 := Ord(v2 <> v4);
    if v5=0 then begin D.Step(2758); goto B2758 end else begin D.Step(2741); goto B2741 end;
  B2741:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := Ord(v2 <> v4);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(2753); goto B2753 end end else begin D.Step(2748); goto B2748 end;
  B2748:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := Ord(v2 <> v4);
    D.ResultWord(v5);
    begin D.Step(2753); goto B2753 end;
  B2753:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2758); goto B2758 end else begin D.Step(2755); goto B2755 end;
  B2755:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2758;
    D.Enter(5,D.Frame^);
    Exit;
  B2758:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2493); goto B2493 end else begin D.Step(2768); goto B2768 end;
  B2768:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine22;
  label B2769;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      2769: goto B2769;
    else D.Trap('invalid continuation') end;
  B2769:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+9)];
    v5 := SarLongInt(v4,5 and 31);
    if (v5<0) or (v5>499) then D.Trap('range');
    v6 := LongInt(Int64(v2) + (v5));
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+9)];
    v9 := v8 and (31);
    if (v9<0) or (v9>31) then D.Trap('range');
    v10 := D.Check(v6);
    if Cardinal(v9)>31 then D.Trap('set element');
    D.Words[v10] := D.Words[v10] or (1 shl v9);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine23;
  label B2790;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      2790: goto B2790;
    else D.Trap('invalid continuation') end;
  B2790:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := v2 and (31);
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+10)];
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+9)];
    v8 := SarLongInt(v7,5 and 31);
    if (v8<0) or (v8>499) then D.Trap('range');
    v9 := D.Words[D.Check(Int64(v5)+(v8))];
    v10 := Ord((Cardinal(v3)<32) and Odd(Cardinal(v9) shr (v3 and 31)));
    D.ResultWord(v10);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B2808, B2830, B2847, B2854, B2856, B2863, B2868, B2872, B2876, B2878, B2881, B2887, B2893, B2899, B2905, B2911, B2914, B2920, B2923, B2929, B2935, B2941, B2943, B2945, B2949, B2954, B2971, B2976, B2994, B2998, B3000, B3009, B3022, B3024, B3026, B3030, B3039, B3067;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      2808: goto B2808;
      2830: goto B2830;
      2847: goto B2847;
      2854: goto B2854;
      2856: goto B2856;
      2863: goto B2863;
      2868: goto B2868;
      2872: goto B2872;
      2876: goto B2876;
      2878: goto B2878;
      2881: goto B2881;
      2887: goto B2887;
      2893: goto B2893;
      2899: goto B2899;
      2905: goto B2905;
      2911: goto B2911;
      2914: goto B2914;
      2920: goto B2920;
      2923: goto B2923;
      2929: goto B2929;
      2935: goto B2935;
      2941: goto B2941;
      2943: goto B2943;
      2945: goto B2945;
      2949: goto B2949;
      2954: goto B2954;
      2971: goto B2971;
      2976: goto B2976;
      2994: goto B2994;
      2998: goto B2998;
      3000: goto B3000;
      3009: goto B3009;
      3022: goto B3022;
      3024: goto B3024;
      3026: goto B3026;
      3030: goto B3030;
      3039: goto B3039;
      3067: goto B3067;
    else D.Trap('invalid continuation') end;
  B2808:
    D.SaveValues();
    D.Reserve(6);
    v1 := D.Reserve(500);
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+11)] := v2;
    D.Words[D.Check(D.Frame^+12)] := 2147483520;
    v3 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+14)] := v3;
    D.Words[D.Check(D.Frame^+9)] := 0;
    D.Words[D.Check(D.Frame^+15)] := 499;
    begin D.Step(2830); goto B2830 end;
  B2830:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    if (v2<0) or (v2>499) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v2))] := 0;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+9)] := v4;
    v5 := D.Words[D.Check(D.Frame^+15)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(2830); goto B2830 end else begin D.Step(2847); goto B2847 end;
  B2847:
    D.Words[D.Check(D.Frame^+9)] := 0;
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(2856); goto B2856 end else begin D.Step(2854); goto B2854 end;
  B2854:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    begin D.Step(2856); goto B2856 end;
  B2856:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^-1)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := Ord(v1 < v3);
    if v4=0 then begin D.Step(2954); goto B2954 end else begin D.Step(2863); goto B2863 end;
  B2863:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2868;
    D.Enter(1,D.Frame^);
    Exit;
  B2868:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    if v2=0 then begin D.Step(2949); goto B2949 end else begin D.Step(2872); goto B2872 end;
  B2872:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    if v2=0 then begin D.Step(2949); goto B2949 end else begin D.Step(2876); goto B2876 end;
  B2876:
    PC := 2878;
    D.Enter(23,D.Frame^);
    Exit;
  B2878:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2949); goto B2949 end else begin D.Step(2881); goto B2881 end;
  B2881:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(2949); goto B2949 end else begin D.Step(2887); goto B2887 end;
  B2887:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(2949); goto B2949 end else begin D.Step(2893); goto B2893 end;
  B2893:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(2949); goto B2949 end else begin D.Step(2899); goto B2899 end;
  B2899:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(2949); goto B2949 end else begin D.Step(2905); goto B2905 end;
  B2905:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2914); goto B2914 end else begin D.Step(2911); goto B2911 end;
  B2911:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(2914); goto B2914 end;
  B2914:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2923); goto B2923 end else begin D.Step(2920); goto B2920 end;
  B2920:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(2923); goto B2923 end;
  B2923:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(2943); goto B2943 end else begin D.Step(2929); goto B2929 end;
  B2929:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(2943); goto B2943 end else begin D.Step(2935); goto B2935 end;
  B2935:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(2943); goto B2943 end else begin D.Step(2941); goto B2941 end;
  B2941:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B2943:
    PC := 2945;
    D.Enter(22,D.Frame^);
    Exit;
  B2945:
    D.Words[D.Check(D.Frame^+9)] := 0;
    begin D.Step(2856); goto B2856 end;
  B2949:
    v1 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(2856); goto B2856 end;
  B2954:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v3)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^+14)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v5)+2)] := v6;
    v7 := D.Words[D.Check(D.Frame^+14)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v7)+3)] := v8;
    D.Words[D.Check(D.Frame^+9)] := 0;
    D.Words[D.Check(D.Frame^+15)] := 31;
    begin D.Step(2971); goto B2971 end;
  B2971:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord((Cardinal(v1)<32) and Odd(Cardinal(v2) shr (v1 and 31)));
    if v3=0 then begin D.Step(3000); goto B3000 end else begin D.Step(2976); goto B2976 end;
  B2976:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^-2)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+14)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := D.Check(D.Frame^+12);
    v8 := D.Check(D.Frame^+13);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 2994;
    D.Enter(17,D.Frame^);
    Exit;
  B2994:
    D.Release(2);
    v1 := D.Argument();
    if v1=0 then begin D.Step(3000); goto B3000 end else begin D.Step(2998); goto B2998 end;
  B2998:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B3000:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2971); goto B2971 end else begin D.Step(3009); goto B3009 end;
  B3009:
    D.Words[D.Check(D.Frame^+9)] := 0;
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+15)] := v3;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(3039); goto B3039 end else begin D.Step(3022); goto B3022 end;
  B3022:
    PC := 3024;
    D.Enter(23,D.Frame^);
    Exit;
  B3024:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3030); goto B3030 end else begin D.Step(3026); goto B3026 end;
  B3026:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3030;
    D.Enter(5,D.Frame^);
    Exit;
  B3030:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(3022); goto B3022 end else begin D.Step(3039); goto B3039 end;
  B3039:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v3)+2)] := v4;
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v5)+1)] := v6;
    v7 := D.Words[D.Check(D.Frame^+11)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v7)+3)] := v8;
    v9 := D.Words[D.Check(D.Frame^+11)];
    v10 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v9)+4)] := v10;
    v11 := D.Words[D.Check(D.Frame^+11)];
    v12 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v11)+6)] := v12;
    v13 := D.Words[D.Check(D.Frame^+11)];
    v14 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v13)+5)] := v14;
    v15 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v15)+7)] := 1;
    v16 := D.Words[D.Check(D.Frame^-1)];
    v17 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v16);
    D.ResultWord(v17);
    PC := 3067;
    D.Enter(4,D.Frame^);
    Exit;
  B3067:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine24;
  label B3069;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      3069: goto B3069;
    else D.Trap('invalid continuation') end;
  B3069:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+9)];
    v5 := SarLongInt(v4,5 and 31);
    if (v5<0) or (v5>499) then D.Trap('range');
    v6 := LongInt(Int64(v2) + (v5));
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+9)];
    v9 := v8 and (31);
    if (v9<0) or (v9>31) then D.Trap('range');
    v10 := D.Check(v6);
    if Cardinal(v9)>31 then D.Trap('set element');
    D.Words[v10] := D.Words[v10] or (1 shl v9);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine25;
  label B3090;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      3090: goto B3090;
    else D.Trap('invalid continuation') end;
  B3090:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := v2 and (31);
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+10)];
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+9)];
    v8 := SarLongInt(v7,5 and 31);
    if (v8<0) or (v8>499) then D.Trap('range');
    v9 := D.Words[D.Check(Int64(v5)+(v8))];
    v10 := Ord((Cardinal(v3)<32) and Odd(Cardinal(v9) shr (v3 and 31)));
    D.ResultWord(v10);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B3108, B3130, B3147, B3154, B3156, B3163, B3168, B3172, B3177, B3179, B3182, B3188, B3194, B3200, B3206, B3212, B3215, B3221, B3224, B3230, B3236, B3242, B3244, B3246, B3250, B3255, B3272, B3277, B3295, B3299, B3301, B3310, B3323, B3325, B3327, B3331, B3340, B3368;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      3108: goto B3108;
      3130: goto B3130;
      3147: goto B3147;
      3154: goto B3154;
      3156: goto B3156;
      3163: goto B3163;
      3168: goto B3168;
      3172: goto B3172;
      3177: goto B3177;
      3179: goto B3179;
      3182: goto B3182;
      3188: goto B3188;
      3194: goto B3194;
      3200: goto B3200;
      3206: goto B3206;
      3212: goto B3212;
      3215: goto B3215;
      3221: goto B3221;
      3224: goto B3224;
      3230: goto B3230;
      3236: goto B3236;
      3242: goto B3242;
      3244: goto B3244;
      3246: goto B3246;
      3250: goto B3250;
      3255: goto B3255;
      3272: goto B3272;
      3277: goto B3277;
      3295: goto B3295;
      3299: goto B3299;
      3301: goto B3301;
      3310: goto B3310;
      3323: goto B3323;
      3325: goto B3325;
      3327: goto B3327;
      3331: goto B3331;
      3340: goto B3340;
      3368: goto B3368;
    else D.Trap('invalid continuation') end;
  B3108:
    D.SaveValues();
    D.Reserve(6);
    v1 := D.Reserve(500);
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+11)] := v2;
    D.Words[D.Check(D.Frame^+12)] := 2147483520;
    v3 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+14)] := v3;
    D.Words[D.Check(D.Frame^+9)] := 0;
    D.Words[D.Check(D.Frame^+15)] := 499;
    begin D.Step(3130); goto B3130 end;
  B3130:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    if (v2<0) or (v2>499) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v2))] := 0;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+9)] := v4;
    v5 := D.Words[D.Check(D.Frame^+15)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(3130); goto B3130 end else begin D.Step(3147); goto B3147 end;
  B3147:
    D.Words[D.Check(D.Frame^+9)] := 0;
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(3156); goto B3156 end else begin D.Step(3154); goto B3154 end;
  B3154:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    begin D.Step(3156); goto B3156 end;
  B3156:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^-1)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := Ord(v1 < v3);
    if v4=0 then begin D.Step(3255); goto B3255 end else begin D.Step(3163); goto B3163 end;
  B3163:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3168;
    D.Enter(1,D.Frame^);
    Exit;
  B3168:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    if v2=0 then begin D.Step(3250); goto B3250 end else begin D.Step(3172); goto B3172 end;
  B3172:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(3250); goto B3250 end else begin D.Step(3177); goto B3177 end;
  B3177:
    PC := 3179;
    D.Enter(25,D.Frame^);
    Exit;
  B3179:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3250); goto B3250 end else begin D.Step(3182); goto B3182 end;
  B3182:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(3250); goto B3250 end else begin D.Step(3188); goto B3188 end;
  B3188:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(3250); goto B3250 end else begin D.Step(3194); goto B3194 end;
  B3194:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(3250); goto B3250 end else begin D.Step(3200); goto B3200 end;
  B3200:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(3250); goto B3250 end else begin D.Step(3206); goto B3206 end;
  B3206:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(3215); goto B3215 end else begin D.Step(3212); goto B3212 end;
  B3212:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(3215); goto B3215 end;
  B3215:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(3224); goto B3224 end else begin D.Step(3221); goto B3221 end;
  B3221:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(3224); goto B3224 end;
  B3224:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(3244); goto B3244 end else begin D.Step(3230); goto B3230 end;
  B3230:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(3244); goto B3244 end else begin D.Step(3236); goto B3236 end;
  B3236:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(3244); goto B3244 end else begin D.Step(3242); goto B3242 end;
  B3242:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B3244:
    PC := 3246;
    D.Enter(24,D.Frame^);
    Exit;
  B3246:
    D.Words[D.Check(D.Frame^+9)] := 0;
    begin D.Step(3156); goto B3156 end;
  B3250:
    v1 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(3156); goto B3156 end;
  B3255:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v3)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^+14)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v5)+2)] := v6;
    v7 := D.Words[D.Check(D.Frame^+14)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v7)+3)] := v8;
    D.Words[D.Check(D.Frame^+9)] := 0;
    D.Words[D.Check(D.Frame^+15)] := 31;
    begin D.Step(3272); goto B3272 end;
  B3272:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord((Cardinal(v1)<32) and Odd(Cardinal(v2) shr (v1 and 31)));
    if v3=0 then begin D.Step(3301); goto B3301 end else begin D.Step(3277); goto B3277 end;
  B3277:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^-2)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+14)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := D.Check(D.Frame^+12);
    v8 := D.Check(D.Frame^+13);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 3295;
    D.Enter(17,D.Frame^);
    Exit;
  B3295:
    D.Release(2);
    v1 := D.Argument();
    if v1=0 then begin D.Step(3301); goto B3301 end else begin D.Step(3299); goto B3299 end;
  B3299:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B3301:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(3272); goto B3272 end else begin D.Step(3310); goto B3310 end;
  B3310:
    D.Words[D.Check(D.Frame^+9)] := 0;
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+15)] := v3;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(3340); goto B3340 end else begin D.Step(3323); goto B3323 end;
  B3323:
    PC := 3325;
    D.Enter(25,D.Frame^);
    Exit;
  B3325:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3331); goto B3331 end else begin D.Step(3327); goto B3327 end;
  B3327:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3331;
    D.Enter(5,D.Frame^);
    Exit;
  B3331:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(3323); goto B3323 end else begin D.Step(3340); goto B3340 end;
  B3340:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v3)+2)] := v4;
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v5)+1)] := v6;
    v7 := D.Words[D.Check(D.Frame^+11)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v7)+3)] := v8;
    v9 := D.Words[D.Check(D.Frame^+11)];
    v10 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v9)+4)] := v10;
    v11 := D.Words[D.Check(D.Frame^+11)];
    v12 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v11)+6)] := v12;
    v13 := D.Words[D.Check(D.Frame^+11)];
    v14 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v13)+5)] := v14;
    v15 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v15)+7)] := 0;
    v16 := D.Words[D.Check(D.Frame^-1)];
    v17 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v16);
    D.ResultWord(v17);
    PC := 3368;
    D.Enter(4,D.Frame^);
    Exit;
  B3368:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B3370, B3390, B3394, B3398, B3404, B3410, B3416, B3422, B3425, B3434;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      3370: goto B3370;
      3390: goto B3390;
      3394: goto B3394;
      3398: goto B3398;
      3404: goto B3404;
      3410: goto B3410;
      3416: goto B3416;
      3422: goto B3422;
      3425: goto B3425;
      3434: goto B3434;
    else D.Trap('invalid continuation') end;
  B3370:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+8)] := v4;
    D.Words[D.Check(D.Frame^+7)] := 0;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+3)];
    v7 := LongInt(Int64(v6) - (1));
    D.Words[D.Check(D.Frame^+9)] := v7;
    v8 := Ord(v7 >= 0);
    if v8=0 then begin D.Step(3434); goto B3434 end else begin D.Step(3390); goto B3390 end;
  B3390:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3394;
    D.Enter(1,D.Frame^);
    Exit;
  B3394:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    if v2=0 then begin D.Step(3425); goto B3425 end else begin D.Step(3398); goto B3398 end;
  B3398:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(3425); goto B3425 end else begin D.Step(3404); goto B3404 end;
  B3404:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(3425); goto B3425 end else begin D.Step(3410); goto B3410 end;
  B3410:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(3425); goto B3425 end else begin D.Step(3416); goto B3416 end;
  B3416:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(3425); goto B3425 end else begin D.Step(3422); goto B3422 end;
  B3422:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3425;
    D.Enter(5,D.Frame^);
    Exit;
  B3425:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(3390); goto B3390 end else begin D.Step(3434); goto B3434 end;
  B3434:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B3435, B3477, B3493, B3510, B3515, B3554, B3559, B3566, B3582, B3594, B3599, B3615, B3625;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29: LongInt;
  begin
    case PC of
      3435: goto B3435;
      3477: goto B3477;
      3493: goto B3493;
      3510: goto B3510;
      3515: goto B3515;
      3554: goto B3554;
      3559: goto B3559;
      3566: goto B3566;
      3582: goto B3582;
      3594: goto B3594;
      3599: goto B3599;
      3615: goto B3615;
      3625: goto B3625;
    else D.Trap('invalid continuation') end;
  B3435:
    D.SaveValues();
    D.Reserve(10);
    D.Words[D.Check(D.Frame^+15)] := 2147483520;
    v1 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+16)] := v1;
    D.Words[D.Check(D.Frame^+17)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v2) - (v3));
    D.Words[D.Check(D.Frame^+9)] := v4;
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := LongInt(Int64(v5) + (v6));
    D.Words[D.Check(D.Frame^+10)] := v7;
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := LongInt(Int64(v8) - (v9));
    D.Words[D.Check(D.Frame^+11)] := v10;
    v11 := D.Words[D.Check(D.Frame^+7)];
    v12 := D.Words[D.Check(D.Frame^+5)];
    v13 := LongInt(Int64(v11) + (v12));
    D.Words[D.Check(D.Frame^+12)] := v13;
    D.Words[D.Check(D.Frame^+13)] := 0;
    v14 := D.Words[D.Check(D.Frame^-2)];
    v15 := D.Words[D.Check(Int64(v14)+1)];
    v16 := LongInt(Int64(v15) - (1));
    D.Words[D.Check(D.Frame^+18)] := v16;
    v17 := Ord(v16 >= 0);
    if v17=0 then begin D.Step(3625); goto B3625 end else begin D.Step(3477); goto B3477 end;
  B3477:
    v1 := D.Words[D.Check(D.Frame^-2)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+13)];
    if (v3<0) or (v3>65535) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    D.Words[D.Check(D.Frame^+15)] := v4;
    v5 := D.Words[D.Check(D.Frame^-1)];
    v6 := Ord(v4 <> v5);
    if v6=0 then begin D.Step(3615); goto B3615 end else begin D.Step(3493); goto B3493 end;
  B3493:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(D.Frame^+17)] := v2;
    D.Words[D.Check(D.Frame^+14)] := 0;
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := LongInt(Int64(v4) - (1));
    D.Words[D.Check(D.Frame^+19)] := v5;
    v6 := Ord(v5 >= 0);
    if v6=0 then begin D.Step(3615); goto B3615 end else begin D.Step(3510); goto B3510 end;
  B3510:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    if v2=0 then begin D.Step(3599); goto B3599 end else begin D.Step(3515); goto B3515 end;
  B3515:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(2)];
    v4 := v2 and (v3);
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := Ord(v4 <= v5);
    v7 := D.Words[D.Check(D.Frame^+17)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := LongInt(RorDWord(Cardinal(v8),16 and 31));
    v10 := D.Words[D.Global(2)];
    v11 := v9 and (v10);
    v12 := D.Words[D.Check(D.Frame^+12)];
    v13 := Ord(v11 <= v12);
    v14 := v6 and (v13);
    v15 := D.Words[D.Check(D.Frame^+17)];
    v16 := D.Words[D.Check(Int64(v15)+1)];
    v17 := D.Words[D.Global(2)];
    v18 := v16 and (v17);
    v19 := D.Words[D.Check(D.Frame^+9)];
    v20 := Ord(v18 >= v19);
    v21 := v14 and (v20);
    v22 := D.Words[D.Check(D.Frame^+17)];
    v23 := D.Words[D.Check(Int64(v22)+1)];
    v24 := LongInt(RorDWord(Cardinal(v23),16 and 31));
    v25 := D.Words[D.Global(2)];
    v26 := v24 and (v25);
    v27 := D.Words[D.Check(D.Frame^+11)];
    v28 := Ord(v26 >= v27);
    v29 := v21 and (v28);
    if v29=0 then begin D.Step(3599); goto B3599 end else begin D.Step(3554); goto B3554 end;
  B3554:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(D.Frame^+16)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3559;
    D.Enter(1,D.Frame^);
    Exit;
  B3559:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+16)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord((Cardinal(v1)<32) and Odd(Cardinal(v3) shr (v1 and 31)));
    if v4=0 then begin D.Step(3599); goto B3599 end else begin D.Step(3566); goto B3566 end;
  B3566:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Check(D.Frame^+16)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := D.Words[D.Check(D.Frame^+16)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    v9 := D.Words[D.Check(D.Frame^+8)];
    v10 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    PC := 3582;
    D.Enter(6,D.Frame^);
    Exit;
  B3582:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+16)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := LongInt(Int64(v1) + (v3));
    v5 := LongInt(Int64(v4) * (v4));
    v6 := D.Argument();
    v7 := Ord(v6 <= v5);
    if v7=0 then begin D.Step(3599); goto B3599 end else begin D.Step(3594); goto B3594 end;
  B3594:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v3);
    D.ReturnFrame();
    Exit;
  B3599:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := LongInt(Int64(v1) + (3));
    D.Words[D.Check(D.Frame^+17)] := v2;
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+14)] := v4;
    v5 := D.Words[D.Check(D.Frame^+19)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(3510); goto B3510 end else begin D.Step(3615); goto B3615 end;
  B3615:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+13)] := v2;
    v3 := D.Words[D.Check(D.Frame^+18)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(3477); goto B3477 end else begin D.Step(3625); goto B3625 end;
  B3625:
    D.ResultWord(2147483520);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine26;
  label B3627, B3636, B3638;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      3627: goto B3627;
      3636: goto B3636;
      3638: goto B3638;
    else D.Trap('invalid continuation') end;
  B3627:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v3 < v4);
    if v5=0 then begin D.Step(3638); goto B3638 end else begin D.Step(3636); goto B3636 end;
  B3636:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B3638:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine27;
  label B3640, B3649, B3651;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      3640: goto B3640;
      3649: goto B3649;
      3651: goto B3651;
    else D.Trap('invalid continuation') end;
  B3640:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v3 > v4);
    if v5=0 then begin D.Step(3651); goto B3651 end else begin D.Step(3649); goto B3649 end;
  B3649:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B3651:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine28;
  label B3653, B3726, B3759, B3761, B3773, B3779, B3791, B3797, B3811, B3817, B3829, B3833;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40, v41, v42, v43, v44, v45, v46, v47, v48, v49, v50, v51: LongInt;
  begin
    case PC of
      3653: goto B3653;
      3726: goto B3726;
      3759: goto B3759;
      3761: goto B3761;
      3773: goto B3773;
      3779: goto B3779;
      3791: goto B3791;
      3797: goto B3797;
      3811: goto B3811;
      3817: goto B3817;
      3829: goto B3829;
      3833: goto B3833;
    else D.Trap('invalid continuation') end;
  B3653:
    D.SaveValues();
    D.Reserve(5);
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := LongInt(Int64(v4) - (2));
    D.Words[D.Check(D.Frame^+10)] := v5;
    v6 := LongInt(Int64(v5) * (v5));
    D.Words[D.Check(D.Frame^+9)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+6)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Check(Int64(v9)+5)];
    v11 := LongInt(Int64(v8) - (v10));
    D.Words[D.Check(D.Frame^+11)] := v11;
    v12 := D.Words[D.Check(D.Frame^+4)];
    v13 := D.Words[D.Check(Int64(v12)+8)];
    v14 := D.Words[D.Check(D.Frame^+4)];
    v15 := D.Words[D.Check(Int64(v14)+7)];
    v16 := LongInt(Int64(v13) - (v15));
    D.Words[D.Check(D.Frame^+12)] := v16;
    v17 := D.Words[D.Check(D.Frame^+8)];
    v18 := D.Words[D.Check(D.Frame^-2)];
    v19 := LongInt(Int64(v17) - (v18));
    D.Words[D.Check(D.Frame^+13)] := v19;
    v20 := D.Words[D.Check(D.Frame^+7)];
    v21 := D.Words[D.Check(D.Frame^-1)];
    v22 := LongInt(Int64(v20) - (v21));
    D.Words[D.Check(D.Frame^+14)] := v22;
    v23 := D.Words[D.Check(D.Frame^+13)];
    v24 := D.Words[D.Check(D.Frame^+4)];
    v25 := D.Words[D.Check(Int64(v24)+7)];
    v26 := D.Words[D.Check(D.Frame^-1)];
    v27 := LongInt(Int64(v25) - (v26));
    v28 := LongInt(Int64(v23) * (v27));
    v29 := D.Words[D.Check(D.Frame^+14)];
    v30 := D.Words[D.Check(D.Frame^+4)];
    v31 := D.Words[D.Check(Int64(v30)+5)];
    v32 := D.Words[D.Check(D.Frame^-2)];
    v33 := LongInt(Int64(v31) - (v32));
    v34 := LongInt(Int64(v29) * (v33));
    v35 := LongInt(Int64(v28) - (v34));
    v36 := Ord(v35 >= 0);
    v37 := D.Words[D.Check(D.Frame^+13)];
    v38 := D.Words[D.Check(D.Frame^+4)];
    v39 := D.Words[D.Check(Int64(v38)+8)];
    v40 := D.Words[D.Check(D.Frame^-1)];
    v41 := LongInt(Int64(v39) - (v40));
    v42 := LongInt(Int64(v37) * (v41));
    v43 := D.Words[D.Check(D.Frame^+14)];
    v44 := D.Words[D.Check(D.Frame^+4)];
    v45 := D.Words[D.Check(Int64(v44)+6)];
    v46 := D.Words[D.Check(D.Frame^-2)];
    v47 := LongInt(Int64(v45) - (v46));
    v48 := LongInt(Int64(v43) * (v47));
    v49 := LongInt(Int64(v42) - (v48));
    v50 := Ord(v49 >= 0);
    v51 := Ord(v36 <> v50);
    if v51=0 then begin D.ResultWord(0); begin D.Step(3759); goto B3759 end end else begin D.Step(3726); goto B3726 end;
  B3726:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^-1)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := LongInt(Int64(v2) - (v4));
    v6 := LongInt(Int64(v1) * (v5));
    v7 := D.Words[D.Check(D.Frame^+12)];
    v8 := D.Words[D.Check(D.Frame^-2)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Check(Int64(v9)+5)];
    v11 := LongInt(Int64(v8) - (v10));
    v12 := LongInt(Int64(v7) * (v11));
    v13 := LongInt(Int64(v6) - (v12));
    v14 := Ord(v13 >= 0);
    v15 := D.Words[D.Check(D.Frame^+11)];
    v16 := D.Words[D.Check(D.Frame^+7)];
    v17 := D.Words[D.Check(D.Frame^+4)];
    v18 := D.Words[D.Check(Int64(v17)+7)];
    v19 := LongInt(Int64(v16) - (v18));
    v20 := LongInt(Int64(v15) * (v19));
    v21 := D.Words[D.Check(D.Frame^+12)];
    v22 := D.Words[D.Check(D.Frame^+8)];
    v23 := D.Words[D.Check(D.Frame^+4)];
    v24 := D.Words[D.Check(Int64(v23)+5)];
    v25 := LongInt(Int64(v22) - (v24));
    v26 := LongInt(Int64(v21) * (v25));
    v27 := LongInt(Int64(v20) - (v26));
    v28 := Ord(v27 >= 0);
    v29 := Ord(v14 <> v28);
    D.ResultWord(v29);
    begin D.Step(3759); goto B3759 end;
  B3759:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(3833); goto B3833 end end else begin D.Step(3761); goto B3761 end;
  B3761:
    v1 := D.Words[D.Check(D.Frame^-2)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^-1)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+7)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    PC := 3773;
    D.Enter(6,D.Frame^);
    Exit;
  B3773:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Argument();
    v3 := Ord(v2 < v1);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(3833); goto B3833 end end else begin D.Step(3779); goto B3779 end;
  B3779:
    v1 := D.Words[D.Check(D.Frame^-2)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^-1)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+6)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+8)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    PC := 3791;
    D.Enter(6,D.Frame^);
    Exit;
  B3791:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Argument();
    v3 := Ord(v2 < v1);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(3833); goto B3833 end end else begin D.Step(3797); goto B3797 end;
  B3797:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+6)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+8)];
    v9 := D.Words[D.Check(D.Frame^-2)];
    v10 := D.Words[D.Check(D.Frame^-1)];
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    PC := 3811;
    D.Enter(6,D.Frame^);
    Exit;
  B3811:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Argument();
    v3 := Ord(v2 < v1);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(3833); goto B3833 end end else begin D.Step(3817); goto B3817 end;
  B3817:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+6)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+8)];
    v9 := D.Words[D.Check(D.Frame^+8)];
    v10 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    PC := 3829;
    D.Enter(6,D.Frame^);
    Exit;
  B3829:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Argument();
    v3 := Ord(v2 < v1);
    D.ResultWord(v3);
    begin D.Step(3833); goto B3833 end;
  B3833:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B3834, B3868, B3880, B3883, B3893, B3898, B3900, B3908, B3923, B3928, B3933, B3989, B4006, B4023, B4040, B4059, B4069, B4090, B4111, B4116, B4124, B4132, B4140, B4148, B4156, B4162, B4165, B4191, B4195, B4204, B4210, B4213, B4222, B4225, B4231, B4241, B4249;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25: LongInt;
  begin
    case PC of
      3834: goto B3834;
      3868: goto B3868;
      3880: goto B3880;
      3883: goto B3883;
      3893: goto B3893;
      3898: goto B3898;
      3900: goto B3900;
      3908: goto B3908;
      3923: goto B3923;
      3928: goto B3928;
      3933: goto B3933;
      3989: goto B3989;
      4006: goto B4006;
      4023: goto B4023;
      4040: goto B4040;
      4059: goto B4059;
      4069: goto B4069;
      4090: goto B4090;
      4111: goto B4111;
      4116: goto B4116;
      4124: goto B4124;
      4132: goto B4132;
      4140: goto B4140;
      4148: goto B4148;
      4156: goto B4156;
      4162: goto B4162;
      4165: goto B4165;
      4191: goto B4191;
      4195: goto B4195;
      4204: goto B4204;
      4210: goto B4210;
      4213: goto B4213;
      4222: goto B4222;
      4225: goto B4225;
      4231: goto B4231;
      4241: goto B4241;
      4249: goto B4249;
    else D.Trap('invalid continuation') end;
  B3834:
    D.Reserve(15);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+13)] := 2147483520;
    D.Words[D.Check(D.Frame^+14)] := 2147483520;
    D.Words[D.Check(D.Frame^+15)] := 2147483520;
    v2 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+16)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 1;
    D.Words[D.Check(D.Frame^+8)] := 0;
    D.Words[D.Check(D.Frame^+11)] := 0;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := LongInt(Int64(v4) - (1));
    D.Words[D.Check(D.Frame^+17)] := v5;
    v6 := Ord(v5 >= 0);
    if v6=0 then begin D.Step(3893); goto B3893 end else begin D.Step(3868); goto B3868 end;
  B3868:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    if (v3<0) or (v3>65535) then D.Trap('range');
    v4 := D.Check(Int64(v2)+Int64(v3)*3);
    v5 := D.Words[D.Check(Int64(v4)+2)];
    if v5=0 then begin D.Step(3883); goto B3883 end else begin D.Step(3880); goto B3880 end;
  B3880:
    v1 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(3883); goto B3883 end;
  B3883:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := D.Words[D.Check(D.Frame^+17)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(3868); goto B3868 end else begin D.Step(3893); goto B3893 end;
  B3893:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 <= 1);
    if v2=0 then begin D.Step(3900); goto B3900 end else begin D.Step(3898); goto B3898 end;
  B3898:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B3900:
    v1 := D.Check(D.Frame^+5);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := LongInt(Int64(v2) * (11));
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 3908;
    D.Invoke(D.Target(4),1);
    Exit;
  B3908:
    D.Words[D.Check(D.Frame^+12)] := 0;
    D.Words[D.Check(D.Frame^+11)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+17)] := v3;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(4069); goto B4069 end else begin D.Step(3923); goto B3923 end;
  B3923:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(D.Frame^+16)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3928;
    D.Enter(1,D.Frame^);
    Exit;
  B3928:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    if v2=0 then begin D.Step(4059); goto B4059 end else begin D.Step(3933); goto B3933 end;
  B3933:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    if (v2<0) or (v2>65535) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*11);
    D.Words[D.Check(D.Frame^+18)] := v3;
    v4 := D.Words[D.Check(D.Frame^+16)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.Words[D.Check(Int64(v3)+5)] := v5;
    v6 := D.Words[D.Check(D.Frame^+18)];
    v7 := D.Words[D.Check(D.Frame^+16)];
    v8 := D.Words[D.Check(Int64(v7)+2)];
    D.Words[D.Check(Int64(v6)+6)] := v8;
    v9 := D.Words[D.Check(D.Frame^+18)];
    v10 := D.Words[D.Check(D.Frame^+16)];
    v11 := D.Words[D.Check(Int64(v10)+1)];
    D.Words[D.Check(Int64(v9)+7)] := v11;
    v12 := D.Words[D.Check(D.Frame^+18)];
    v13 := D.Words[D.Check(D.Frame^+16)];
    v14 := D.Words[D.Check(Int64(v13)+3)];
    D.Words[D.Check(Int64(v12)+8)] := v14;
    v15 := D.Words[D.Check(D.Frame^+18)];
    v16 := D.Words[D.Check(D.Frame^+16)];
    v17 := D.Words[D.Check(Int64(v16)+4)];
    D.Words[D.Check(Int64(v15)+9)] := v17;
    v18 := D.Words[D.Check(D.Frame^+18)];
    v19 := D.Words[D.Check(D.Frame^+16)];
    v20 := D.Words[D.Check(Int64(v19)+5)];
    D.Words[D.Check(Int64(v18)+10)] := v20;
    v21 := D.Words[D.Check(D.Frame^+18)];
    D.ResultWord(v21);
    D.SaveValues();
    v22 := D.Words[D.Check(D.Frame^+18)];
    v23 := D.Words[D.Check(Int64(v22)+5)];
    v24 := D.Words[D.Check(D.Frame^+18)];
    v25 := D.Words[D.Check(Int64(v24)+6)];
    D.ResultWord(v23);
    D.ResultWord(v25);
    PC := 3989;
    D.Enter(26,D.Frame^);
    Exit;
  B3989:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Words[D.Check(D.Frame^+18)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    v4 := D.Argument();
    v5 := LongInt(Int64(v4) - (v3));
    v6 := D.Argument();
    D.Words[D.Check(Int64(v6)+0)] := v5;
    v7 := D.Words[D.Check(D.Frame^+18)];
    D.ResultWord(v7);
    D.SaveValues();
    v8 := D.Words[D.Check(D.Frame^+18)];
    v9 := D.Words[D.Check(Int64(v8)+5)];
    v10 := D.Words[D.Check(D.Frame^+18)];
    v11 := D.Words[D.Check(Int64(v10)+6)];
    D.ResultWord(v9);
    D.ResultWord(v11);
    PC := 4006;
    D.Enter(27,D.Frame^);
    Exit;
  B4006:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Words[D.Check(D.Frame^+18)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    v4 := D.Argument();
    v5 := LongInt(Int64(v4) + (v3));
    v6 := D.Argument();
    D.Words[D.Check(Int64(v6)+2)] := v5;
    v7 := D.Words[D.Check(D.Frame^+18)];
    D.ResultWord(v7);
    D.SaveValues();
    v8 := D.Words[D.Check(D.Frame^+18)];
    v9 := D.Words[D.Check(Int64(v8)+7)];
    v10 := D.Words[D.Check(D.Frame^+18)];
    v11 := D.Words[D.Check(Int64(v10)+8)];
    D.ResultWord(v9);
    D.ResultWord(v11);
    PC := 4023;
    D.Enter(26,D.Frame^);
    Exit;
  B4023:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Words[D.Check(D.Frame^+18)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    v4 := D.Argument();
    v5 := LongInt(Int64(v4) - (v3));
    v6 := D.Argument();
    D.Words[D.Check(Int64(v6)+1)] := v5;
    v7 := D.Words[D.Check(D.Frame^+18)];
    D.ResultWord(v7);
    D.SaveValues();
    v8 := D.Words[D.Check(D.Frame^+18)];
    v9 := D.Words[D.Check(Int64(v8)+7)];
    v10 := D.Words[D.Check(D.Frame^+18)];
    v11 := D.Words[D.Check(Int64(v10)+8)];
    D.ResultWord(v9);
    D.ResultWord(v11);
    PC := 4040;
    D.Enter(27,D.Frame^);
    Exit;
  B4040:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Words[D.Check(D.Frame^+18)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    v4 := D.Argument();
    v5 := LongInt(Int64(v4) + (v3));
    v6 := D.Argument();
    D.Words[D.Check(Int64(v6)+3)] := v5;
    v7 := D.Words[D.Check(D.Frame^+18)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v7)+4)] := v8;
    v9 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v9)],1);
    v10 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v10)],1);
    v11 := D.Check(D.Frame^+12);
    Inc(D.Words[D.Check(v11)],1);
    begin D.Step(4059); goto B4059 end;
  B4059:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := D.Words[D.Check(D.Frame^+17)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(3923); goto B3923 end else begin D.Step(4069); goto B4069 end;
  B4069:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>65535) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*11);
    D.Words[D.Check(D.Frame^+15)] := v3;
    D.Words[D.Check(D.Frame^+11)] := 0;
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := LongInt(Int64(v4) - (1));
    D.Words[D.Check(D.Frame^+17)] := v5;
    v6 := Ord(v5 >= 0);
    if v6=0 then begin D.Step(4241); goto B4241 end else begin D.Step(4090); goto B4090 end;
  B4090:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    if (v2<0) or (v2>65535) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*11);
    D.Words[D.Check(D.Frame^+18)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := LongInt(Int64(v5) + (1));
    if (v6<0) or (v6>65535) then D.Trap('range');
    v7 := D.Check(Int64(v4)+Int64(v6)*11);
    D.Words[D.Check(D.Frame^+13)] := v7;
    begin D.Step(4111); goto B4111 end;
  B4111:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+15)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(4231); goto B4231 end else begin D.Step(4116); goto B4116 end;
  B4116:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := Ord(v2 <> v4);
    if v5=0 then begin D.Step(4225); goto B4225 end else begin D.Step(4124); goto B4124 end;
  B4124:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := D.Words[D.Check(Int64(v3)+10)];
    v5 := v2 and (v4);
    if v5=0 then begin D.Step(4225); goto B4225 end else begin D.Step(4132); goto B4132 end;
  B4132:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := Ord(v2 >= v4);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(4162); goto B4162 end end else begin D.Step(4140); goto B4140 end;
  B4140:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+18)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := Ord(v2 >= v4);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(4162); goto B4162 end end else begin D.Step(4148); goto B4148 end;
  B4148:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := Ord(v2 >= v4);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(4162); goto B4162 end end else begin D.Step(4156); goto B4156 end;
  B4156:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+18)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := Ord(v2 >= v4);
    D.ResultWord(v5);
    begin D.Step(4162); goto B4162 end;
  B4162:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4225); goto B4225 end else begin D.Step(4165); goto B4165 end;
  B4165:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+18)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+18)];
    v5 := D.Words[D.Check(Int64(v4)+7)];
    D.Words[D.Check(Int64(v1)+1)] := v5;
    v6 := D.Words[D.Check(D.Frame^+18)];
    v7 := D.Words[D.Check(Int64(v6)+6)];
    v8 := D.Words[D.Check(D.Frame^+18)];
    v9 := D.Words[D.Check(Int64(v8)+8)];
    v10 := D.Words[D.Check(D.Frame^+18)];
    v11 := D.Words[D.Check(Int64(v10)+9)];
    v12 := D.Words[D.Check(D.Frame^+18)];
    v13 := D.Words[D.Check(Int64(v12)+10)];
    v14 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v7);
    D.ResultWord(v9);
    D.ResultWord(v11);
    D.ResultWord(v13);
    D.ResultWord(v14);
    PC := 4191;
    D.Enter(28,D.Frame^);
    Exit;
  B4191:
    D.Release(2);
    v1 := D.Argument();
    if v1=0 then begin D.Step(4225); goto B4225 end else begin D.Step(4195); goto B4195 end;
  B4195:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.Words[D.Check(D.Frame^+10)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+14)] := v5;
    begin D.Step(4204); goto B4204 end;
  B4204:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(4213); goto B4213 end else begin D.Step(4210); goto B4210 end;
  B4210:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v1)+4)] := v2;
    begin D.Step(4213); goto B4213 end;
  B4213:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := LongInt(Int64(v1) + (11));
    D.Words[D.Check(D.Frame^+14)] := v2;
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := Ord(v2 >= v3);
    if v4=0 then begin D.Step(4204); goto B4204 end else begin D.Step(4222); goto B4222 end;
  B4222:
    v1 := D.Check(D.Frame^+6);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(4225); goto B4225 end;
  B4225:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := LongInt(Int64(v1) + (11));
    D.Words[D.Check(D.Frame^+13)] := v2;
    begin D.Step(4111); goto B4111 end;
  B4231:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := D.Words[D.Check(D.Frame^+17)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(4090); goto B4090 end else begin D.Step(4241); goto B4241 end;
  B4241:
    v1 := D.Check(D.Frame^+5);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := LongInt(Int64(v2) * (11));
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 4249;
    D.Invoke(D.Target(4),3);
    Exit;
  B4249:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B4251;
  begin
    case PC of
      4251: goto B4251;
    else D.Trap('invalid continuation') end;
  B4251:
    D.Words[D.Global(2)] := 65535;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    116..259: Routine1;
    284..486: Routine18;
    521..700: Routine4;
    701..736: Routine5;
    758..830: Routine2;
    837..961: Routine3;
    968..1015: Routine19;
    1016..1100: Routine7;
    1102..1173: Routine8;
    1175..1253: Routine6;
    1289..1455: Routine15;
    1456..1939: Routine17;
    1941..1941: Routine20;
    1962..1962: Routine21;
    1980..2448: Routine9;
    2450..2768: Routine12;
    2769..2769: Routine22;
    2790..2790: Routine23;
    2808..3067: Routine10;
    3069..3069: Routine24;
    3090..3090: Routine25;
    3108..3368: Routine11;
    3370..3434: Routine13;
    3435..3625: Routine14;
    3627..3638: Routine26;
    3640..3651: Routine27;
    3653..3833: Routine28;
    3834..4249: Routine16;
    4251..4251: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

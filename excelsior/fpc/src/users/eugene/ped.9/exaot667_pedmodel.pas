unit ExAot667_pedModel;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from ped.9/pedModel.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init667(var Image: TCodeModule);
procedure Run667(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init667(var Image: TCodeModule);
  const DataBytes: array[0..111] of Byte = (
    112,101,100,77,111,100,101,108,0,0,0,0,46,46,46,46,46,0,0,0,226,10,0,0,93,7,0,0,145,7,0,0,
    234,7,0,0,180,8,0,0,87,9,0,0,255,9,0,0,208,1,0,0,249,5,0,0,111,4,0,0,76,0,0,0,
    93,0,0,0,158,0,0,0,207,0,0,0,16,1,0,0,55,1,0,0,93,1,0,0,98,1,0,0,153,1,0,0,
    4,0,0,0,0,4,0,0,3,0,0,0,8,0,0,0);

  begin with Image do begin
    Name := 'pedModel'; Path := Name+'.pas';
    Pool := 5; Procs := 19; Code := Procs;
    Multi := 2; Extra := 1032;
    Globals := 12; SetLength(Imports,4);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 854;
    Imports[1].Target := 853;
    Imports[2].Target := 844;
    Imports[3].Target := 843;
  end end;

procedure Run667(var PC: Integer; const D: TDirectContext);
  procedure Routine10;
  label B76, B88, B92;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      76: goto B76;
      88: goto B88;
      92: goto B92;
    else D.Trap('invalid continuation') end;
  B76:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := v5 div 4+1;
    v7 := D.Reserve(v6);
    D.Words[D.Check(D.Frame^+5)] := v7;
    D.CopyWords(v7,v4,v6);
    v8 := D.Words[D.Check(D.Frame^+6)];
    if v8=0 then begin D.Step(92); goto B92 end else begin D.Step(88); goto B88 end;
  B88:
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B92:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B93, B108, B115, B129, B133, B157;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      93: goto B93;
      108: goto B108;
      115: goto B115;
      129: goto B129;
      133: goto B133;
      157: goto B157;
    else D.Trap('invalid continuation') end;
  B93:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 0;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) - (1));
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := Ord(v4 >= 0);
    if v5=0 then begin D.Step(157); goto B157 end else begin D.Step(108); goto B108 end;
  B108:
    v1 := D.Words[D.Global(5)];
    v2 := Ord(v1 = 1024);
    if v2=0 then begin D.Step(133); goto B133 end else begin D.Step(115); goto B115 end;
  B115:
    D.Words[D.Global(5)] := 0;
    v1 := D.Global(6);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(2)];
    v3 := D.Words[D.Global(6)];
    v4 := D.Words[D.Global(4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(4096);
    PC := 129;
    D.Invoke(D.Target(1),11);
    Exit;
  B129:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(31);
    PC := 133;
    D.Enter(10,D.Frame^);
    Exit;
  B133:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(4)];
    v3 := D.Words[D.Global(5)];
    if (v3<0) or (v3>1023) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    D.Words[D.Check(Int64(v1)+0)] := v4;
    v5 := D.Global(5);
    Inc(D.Words[D.Check(v5)],1);
    v6 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v6)],1);
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := LongInt(Int64(v7) + (1));
    D.Words[D.Check(D.Frame^+6)] := v8;
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := Ord(v8 > v9);
    if v10=0 then begin D.Step(108); goto B108 end else begin D.Step(157); goto B157 end;
  B157:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B158, B170, B186, B193, B202, B206;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      158: goto B158;
      170: goto B170;
      186: goto B186;
      193: goto B193;
      202: goto B202;
      206: goto B206;
    else D.Trap('invalid continuation') end;
  B158:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Global(5);
    v3 := D.Words[D.Check(D.Frame^+4)];
    Inc(D.Words[D.Check(v2)],v3);
    v4 := D.Words[D.Global(5)];
    v5 := Ord(v4 > 1024);
    if v5=0 then begin D.Step(206); goto B206 end else begin D.Step(170); goto B170 end;
  B170:
    v1 := D.Global(5);
    Dec(D.Words[D.Check(v1)],1024);
    v2 := D.Global(6);
    Inc(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Global(5)];
    v4 := Ord(v3 <= 1024);
    if v4=0 then begin D.Step(170); goto B170 end else begin D.Step(186); goto B186 end;
  B186:
    v1 := D.Words[D.Global(5)];
    v2 := Ord(v1 < 1024);
    if v2=0 then begin D.Step(206); goto B206 end else begin D.Step(193); goto B193 end;
  B193:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(6)];
    v3 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(4096);
    PC := 202;
    D.Invoke(D.Target(1),11);
    Exit;
  B202:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(31);
    PC := 206;
    D.Enter(10,D.Frame^);
    Exit;
  B206:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B207, B222, B229, B238, B242, B247, B271;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      207: goto B207;
      222: goto B222;
      229: goto B229;
      238: goto B238;
      242: goto B242;
      247: goto B247;
      271: goto B271;
    else D.Trap('invalid continuation') end;
  B207:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 0;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) - (1));
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := Ord(v4 >= 0);
    if v5=0 then begin D.Step(271); goto B271 end else begin D.Step(222); goto B222 end;
  B222:
    v1 := D.Words[D.Global(5)];
    v2 := Ord(v1 = 1024);
    if v2=0 then begin D.Step(247); goto B247 end else begin D.Step(229); goto B229 end;
  B229:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(6)];
    v3 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(4096);
    PC := 238;
    D.Invoke(D.Target(1),12);
    Exit;
  B238:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(31);
    PC := 242;
    D.Enter(10,D.Frame^);
    Exit;
  B242:
    D.Words[D.Global(5)] := 0;
    v1 := D.Global(6);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(247); goto B247 end;
  B247:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Global(5)];
    if (v2<0) or (v2>1023) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(Int64(v1)+(v2))] := v4;
    v5 := D.Global(5);
    Inc(D.Words[D.Check(v5)],1);
    v6 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v6)],1);
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := LongInt(Int64(v7) + (1));
    D.Words[D.Check(D.Frame^+6)] := v8;
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := Ord(v8 > v9);
    if v10=0 then begin D.Step(222); goto B222 end else begin D.Step(271); goto B271 end;
  B271:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B272, B280, B294, B298;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      272: goto B272;
      280: goto B280;
      294: goto B294;
      298: goto B298;
    else D.Trap('invalid continuation') end;
  B272:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Global(5)];
    v3 := Ord(v2 = 1024);
    if v3=0 then begin D.Step(298); goto B298 end else begin D.Step(280); goto B280 end;
  B280:
    D.Words[D.Global(5)] := 0;
    v1 := D.Global(6);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(2)];
    v3 := D.Words[D.Global(6)];
    v4 := D.Words[D.Global(4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(4096);
    PC := 294;
    D.Invoke(D.Target(1),11);
    Exit;
  B294:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(31);
    PC := 298;
    D.Enter(10,D.Frame^);
    Exit;
  B298:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(4)];
    v3 := D.Words[D.Global(5)];
    if (v3<0) or (v3>1023) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    D.Words[D.Check(Int64(v1)+0)] := v4;
    v5 := D.Global(5);
    Inc(D.Words[D.Check(v5)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B311, B319, B328, B332, B337;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      311: goto B311;
      319: goto B319;
      328: goto B328;
      332: goto B332;
      337: goto B337;
    else D.Trap('invalid continuation') end;
  B311:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Global(5)];
    v3 := Ord(v2 = 1024);
    if v3=0 then begin D.Step(337); goto B337 end else begin D.Step(319); goto B319 end;
  B319:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(6)];
    v3 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(4096);
    PC := 328;
    D.Invoke(D.Target(1),12);
    Exit;
  B328:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(31);
    PC := 332;
    D.Enter(10,D.Frame^);
    Exit;
  B332:
    D.Words[D.Global(5)] := 0;
    v1 := D.Global(6);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(337); goto B337 end;
  B337:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Global(5)];
    if (v2<0) or (v2>1023) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+(v2))] := v3;
    v4 := D.Global(5);
    Inc(D.Words[D.Check(v4)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B349, B353;
  begin
    case PC of
      349: goto B349;
      353: goto B353;
    else D.Trap('invalid continuation') end;
  B349:
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B353:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B354, B370, B384, B394, B403, B405, B408;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      354: goto B354;
      370: goto B370;
      384: goto B384;
      394: goto B394;
      403: goto B403;
      405: goto B405;
      408: goto B408;
    else D.Trap('invalid continuation') end;
  B354:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 0;
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := LongInt(Int64(v4) - (1));
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := Ord(v5 >= 0);
    if v6=0 then begin D.Step(403); goto B403 end else begin D.Step(370); goto B370 end;
  B370:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    if (v4<0) or (v4>65535) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v3)+(v4))];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := Ord(v6 = v7);
    if v8=0 then begin D.Step(394); goto B394 end else begin D.Step(384); goto B384 end;
  B384:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    if (v4<0) or (v4>65535) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v3)+(v4))];
    D.ResultWord(v5);
    D.ReturnFrame();
    Exit;
  B394:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(370); goto B370 end else begin D.Step(403); goto B403 end;
  B403:
    PC := 405;
    D.Enter(16,D.Frame^);
    Exit;
  B405:
    D.Trap('TRAP 70');
    Exit;
  B408:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B409, B425, B439, B449, B458, B460, B463;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      409: goto B409;
      425: goto B425;
      439: goto B439;
      449: goto B449;
      458: goto B458;
      460: goto B460;
      463: goto B463;
    else D.Trap('invalid continuation') end;
  B409:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 0;
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := LongInt(Int64(v4) - (1));
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := Ord(v5 >= 0);
    if v6=0 then begin D.Step(458); goto B458 end else begin D.Step(425); goto B425 end;
  B425:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    if (v4<0) or (v4>65535) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v3)+(v4))];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := Ord(v6 = v7);
    if v8=0 then begin D.Step(449); goto B449 end else begin D.Step(439); goto B439 end;
  B439:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    if (v4<0) or (v4>65535) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v3)+(v4))];
    D.ResultWord(v5);
    D.ReturnFrame();
    Exit;
  B449:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(425); goto B425 end else begin D.Step(458); goto B458 end;
  B458:
    PC := 460;
    D.Enter(16,D.Frame^);
    Exit;
  B460:
    D.Trap('TRAP 70');
    Exit;
  B463:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B464, B503, B511, B515, B525, B532, B534, B540, B545, B549, B553, B557, B560, B566, B568, B572, B580, B593, B596, B602, B616, B618, B622, B626, B630, B634, B638, B648, B650, B667, B669, B673, B677, B681, B691, B698, B712, B722, B725, B732, B734, B738, B744, B757, B763, B777, B781, B785, B789, B793, B797, B807, B814, B824, B827, B834, B836, B840, B848, B861, B864, B870, B884, B887, B892, B898, B902, B906, B910, B920, B922, B939, B948, B953, B974, B984, B988, B992, B1005, B1025, B1045, B1058, B1080, B1123, B1133;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18: LongInt;
  begin
    case PC of
      464: goto B464;
      503: goto B503;
      511: goto B511;
      515: goto B515;
      525: goto B525;
      532: goto B532;
      534: goto B534;
      540: goto B540;
      545: goto B545;
      549: goto B549;
      553: goto B553;
      557: goto B557;
      560: goto B560;
      566: goto B566;
      568: goto B568;
      572: goto B572;
      580: goto B580;
      593: goto B593;
      596: goto B596;
      602: goto B602;
      616: goto B616;
      618: goto B618;
      622: goto B622;
      626: goto B626;
      630: goto B630;
      634: goto B634;
      638: goto B638;
      648: goto B648;
      650: goto B650;
      667: goto B667;
      669: goto B669;
      673: goto B673;
      677: goto B677;
      681: goto B681;
      691: goto B691;
      698: goto B698;
      712: goto B712;
      722: goto B722;
      725: goto B725;
      732: goto B732;
      734: goto B734;
      738: goto B738;
      744: goto B744;
      757: goto B757;
      763: goto B763;
      777: goto B777;
      781: goto B781;
      785: goto B785;
      789: goto B789;
      793: goto B793;
      797: goto B797;
      807: goto B807;
      814: goto B814;
      824: goto B824;
      827: goto B827;
      834: goto B834;
      836: goto B836;
      840: goto B840;
      848: goto B848;
      861: goto B861;
      864: goto B864;
      870: goto B870;
      884: goto B884;
      887: goto B887;
      892: goto B892;
      898: goto B898;
      902: goto B902;
      906: goto B906;
      910: goto B910;
      920: goto B920;
      922: goto B922;
      939: goto B939;
      948: goto B948;
      953: goto B953;
      974: goto B974;
      984: goto B984;
      988: goto B988;
      992: goto B992;
      1005: goto B1005;
      1025: goto B1025;
      1045: goto B1045;
      1058: goto B1058;
      1080: goto B1080;
      1123: goto B1123;
      1133: goto B1133;
    else D.Trap('invalid continuation') end;
  B464:
    D.Reserve(14);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := v4 div 4+1;
    v6 := D.Reserve(v5);
    D.Words[D.Check(D.Frame^+5)] := v6;
    D.CopyWords(v6,v3,v5);
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    D.Words[D.Check(D.Frame^+11)] := 2147483520;
    v7 := D.Words[D.Global(3)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    if (v9<0) or (v9>31) then D.Trap('range');
    v10 := LongInt(Int64(v9) + (4));
    v11 := SarLongInt(v10,2 and 31);
    D.ForwardWords(v7,v8,v11);
    v12 := D.Words[D.Global(3)];
    D.Bytes[D.ByteIndex(v12,31)] := Byte(0);
    PC := 503;
    D.Invoke(D.Target(1),1);
    Exit;
  B503:
    v1 := D.Global(2);
    v2 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(31);
    PC := 511;
    D.Invoke(D.Target(1),4);
    Exit;
  B511:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(31);
    PC := 515;
    D.Enter(10,D.Frame^);
    Exit;
  B515:
    D.Words[D.Global(5)] := 1024;
    v1 := -(1);
    D.Words[D.Global(6)] := v1;
    v2 := D.Check(D.Frame^+14);
    D.ResultWord(v2);
    PC := 525;
    D.Enter(14,D.Frame^);
    Exit;
  B525:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := Ord(v1 <> 334);
    if v2=0 then begin D.Step(534); goto B534 end else begin D.Step(532); goto B532 end;
  B532:
    PC := 534;
    D.Enter(16,D.Frame^);
    Exit;
  B534:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(13);
    PC := 540;
    D.Invoke(D.Target(4),1);
    Exit;
  B540:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (6));
    D.ResultWord(v2);
    D.ResultWord(4);
    PC := 545;
    D.Enter(11,D.Frame^);
    Exit;
  B545:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (10));
    D.ResultWord(v2);
    PC := 549;
    D.Enter(14,D.Frame^);
    Exit;
  B549:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (11));
    D.ResultWord(v2);
    PC := 553;
    D.Enter(14,D.Frame^);
    Exit;
  B553:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (12));
    D.ResultWord(v2);
    PC := 557;
    D.Enter(14,D.Frame^);
    Exit;
  B557:
    v1 := D.Check(D.Frame^+14);
    D.ResultWord(v1);
    PC := 560;
    D.Enter(14,D.Frame^);
    Exit;
  B560:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := Ord(v1 <> 145);
    if v2=0 then begin D.Step(568); goto B568 end else begin D.Step(566); goto B566 end;
  B566:
    PC := 568;
    D.Enter(16,D.Frame^);
    Exit;
  B568:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (5));
    D.ResultWord(v2);
    PC := 572;
    D.Enter(14,D.Frame^);
    Exit;
  B572:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 580;
    D.Invoke(D.Target(4),1);
    Exit;
  B580:
    D.Words[D.Check(D.Frame^+12)] := 0;
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+16)] := v3;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(722); goto B722 end else begin D.Step(593); goto B593 end;
  B593:
    v1 := D.Check(D.Frame^+14);
    D.ResultWord(v1);
    PC := 596;
    D.Enter(14,D.Frame^);
    Exit;
  B596:
    v1 := D.Check(D.Frame^+9);
    v2 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 602;
    D.Invoke(D.Target(4),1);
    Exit;
  B602:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    if (v3<0) or (v3>65535) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v2)+(v3))] := v4;
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := LongInt(Int64(v5) + (3));
    D.ResultWord(v6);
    D.ResultWord(4);
    PC := 616;
    D.Enter(11,D.Frame^);
    Exit;
  B616:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 618;
    D.Enter(14,D.Frame^);
    Exit;
  B618:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v2);
    PC := 622;
    D.Enter(14,D.Frame^);
    Exit;
  B622:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (2));
    D.ResultWord(v2);
    PC := 626;
    D.Enter(14,D.Frame^);
    Exit;
  B626:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (7));
    D.ResultWord(v2);
    PC := 630;
    D.Enter(14,D.Frame^);
    Exit;
  B630:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (8));
    D.ResultWord(v2);
    PC := 634;
    D.Enter(14,D.Frame^);
    Exit;
  B634:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (9));
    D.ResultWord(v2);
    PC := 638;
    D.Enter(14,D.Frame^);
    Exit;
  B638:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := LongInt(Int64(v2) * (5));
    v4 := LongInt(Int64(v3) + (10));
    v5 := D.Words[D.Check(D.Frame^+14)];
    v6 := Ord(v4 <> v5);
    if v6=0 then begin D.Step(650); goto B650 end else begin D.Step(648); goto B648 end;
  B648:
    PC := 650;
    D.Enter(16,D.Frame^);
    Exit;
  B650:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (10));
    D.Words[D.Check(D.Frame^+7)] := v2;
    D.Words[D.Check(D.Frame^+13)] := 0;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(Int64(v3)+9)];
    v5 := LongInt(Int64(v4) - (1));
    D.Words[D.Check(D.Frame^+17)] := v5;
    v6 := Ord(v5 >= 0);
    if v6=0 then begin D.Step(712); goto B712 end else begin D.Step(667); goto B667 end;
  B667:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 669;
    D.Enter(14,D.Frame^);
    Exit;
  B669:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v2);
    PC := 673;
    D.Enter(14,D.Frame^);
    Exit;
  B673:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (4));
    D.ResultWord(v2);
    PC := 677;
    D.Enter(14,D.Frame^);
    Exit;
  B677:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (3));
    D.ResultWord(v2);
    PC := 681;
    D.Enter(14,D.Frame^);
    Exit;
  B681:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := LongInt(Int64(v4) * (3));
    D.ResultWord(v2);
    D.ResultWord(v5);
    PC := 691;
    D.Invoke(D.Target(4),1);
    Exit;
  B691:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := LongInt(Int64(v4) * (3));
    D.ResultWord(v2);
    D.ResultWord(v5);
    PC := 698;
    D.Enter(11,D.Frame^);
    Exit;
  B698:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (5));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+13)] := v4;
    v5 := D.Words[D.Check(D.Frame^+17)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(667); goto B667 end else begin D.Step(712); goto B712 end;
  B712:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(593); goto B593 end else begin D.Step(722); goto B722 end;
  B722:
    v1 := D.Check(D.Frame^+14);
    D.ResultWord(v1);
    PC := 725;
    D.Enter(14,D.Frame^);
    Exit;
  B725:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := Ord(v1 <> 789);
    if v2=0 then begin D.Step(734); goto B734 end else begin D.Step(732); goto B732 end;
  B732:
    PC := 734;
    D.Enter(16,D.Frame^);
    Exit;
  B734:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v2);
    PC := 738;
    D.Enter(14,D.Frame^);
    Exit;
  B738:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 744;
    D.Invoke(D.Target(4),1);
    Exit;
  B744:
    D.Words[D.Check(D.Frame^+12)] := 0;
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+16)] := v3;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(824); goto B824 end else begin D.Step(757); goto B757 end;
  B757:
    v1 := D.Check(D.Frame^+10);
    D.ResultWord(v1);
    D.ResultWord(11);
    PC := 763;
    D.Invoke(D.Target(4),1);
    Exit;
  B763:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    if (v3<0) or (v3>65535) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v2)+(v3))] := v4;
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := LongInt(Int64(v5) + (7));
    D.ResultWord(v6);
    D.ResultWord(4);
    PC := 777;
    D.Enter(11,D.Frame^);
    Exit;
  B777:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(v1) + (4));
    D.ResultWord(v2);
    PC := 781;
    D.Enter(14,D.Frame^);
    Exit;
  B781:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(v1) + (5));
    D.ResultWord(v2);
    PC := 785;
    D.Enter(14,D.Frame^);
    Exit;
  B785:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v2);
    PC := 789;
    D.Enter(14,D.Frame^);
    Exit;
  B789:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(v1) + (6));
    D.ResultWord(v2);
    PC := 793;
    D.Enter(14,D.Frame^);
    Exit;
  B793:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(v1) + (3));
    D.ResultWord(v2);
    PC := 797;
    D.Enter(14,D.Frame^);
    Exit;
  B797:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := LongInt(Int64(v4) * (3));
    D.ResultWord(v2);
    D.ResultWord(v5);
    PC := 807;
    D.Invoke(D.Target(4),1);
    Exit;
  B807:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := LongInt(Int64(v4) * (3));
    D.ResultWord(v2);
    D.ResultWord(v5);
    PC := 814;
    D.Enter(11,D.Frame^);
    Exit;
  B814:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(757); goto B757 end else begin D.Step(824); goto B824 end;
  B824:
    v1 := D.Check(D.Frame^+14);
    D.ResultWord(v1);
    PC := 827;
    D.Enter(14,D.Frame^);
    Exit;
  B827:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := Ord(v1 <> 666);
    if v2=0 then begin D.Step(836); goto B836 end else begin D.Step(834); goto B834 end;
  B834:
    PC := 836;
    D.Enter(16,D.Frame^);
    Exit;
  B836:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (3));
    D.ResultWord(v2);
    PC := 840;
    D.Enter(14,D.Frame^);
    Exit;
  B840:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 848;
    D.Invoke(D.Target(4),1);
    Exit;
  B848:
    D.Words[D.Check(D.Frame^+12)] := 0;
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+16)] := v3;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(984); goto B984 end else begin D.Step(861); goto B861 end;
  B861:
    v1 := D.Check(D.Frame^+14);
    D.ResultWord(v1);
    PC := 864;
    D.Enter(14,D.Frame^);
    Exit;
  B864:
    v1 := D.Check(D.Frame^+11);
    v2 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 870;
    D.Invoke(D.Target(4),1);
    Exit;
  B870:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    if (v3<0) or (v3>65535) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v2)+(v3))] := v4;
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := LongInt(Int64(v5) + (4));
    D.ResultWord(v6);
    D.ResultWord(4);
    PC := 884;
    D.Enter(11,D.Frame^);
    Exit;
  B884:
    v1 := D.Check(D.Frame^+15);
    D.ResultWord(v1);
    PC := 887;
    D.Enter(14,D.Frame^);
    Exit;
  B887:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v2);
    PC := 892;
    D.Enter(18,D.Frame^);
    Exit;
  B892:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := LongInt(Int64(v4) + (1));
    D.ResultWord(v5);
    PC := 898;
    D.Enter(14,D.Frame^);
    Exit;
  B898:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := LongInt(Int64(v1) + (2));
    D.ResultWord(v2);
    PC := 902;
    D.Enter(14,D.Frame^);
    Exit;
  B902:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := LongInt(Int64(v1) + (3));
    D.ResultWord(v2);
    PC := 906;
    D.Enter(14,D.Frame^);
    Exit;
  B906:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := LongInt(Int64(v1) + (8));
    D.ResultWord(v2);
    PC := 910;
    D.Enter(14,D.Frame^);
    Exit;
  B910:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := LongInt(Int64(v2) * (3));
    v4 := LongInt(Int64(v3) + (9));
    v5 := D.Words[D.Check(D.Frame^+14)];
    v6 := Ord(v4 <> v5);
    if v6=0 then begin D.Step(922); goto B922 end else begin D.Step(920); goto B920 end;
  B920:
    PC := 922;
    D.Enter(16,D.Frame^);
    Exit;
  B922:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := LongInt(Int64(v1) + (9));
    D.Words[D.Check(D.Frame^+8)] := v2;
    D.Words[D.Check(D.Frame^+13)] := 0;
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    v5 := LongInt(Int64(v4) - (1));
    D.Words[D.Check(D.Frame^+17)] := v5;
    v6 := Ord(v5 >= 0);
    if v6=0 then begin D.Step(974); goto B974 end else begin D.Step(939); goto B939 end;
  B939:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+13)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Check(D.Frame^+15);
    D.ResultWord(v5);
    PC := 948;
    D.Enter(14,D.Frame^);
    Exit;
  B948:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v2);
    PC := 953;
    D.Enter(17,D.Frame^);
    Exit;
  B953:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+1)] := v2;
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := LongInt(Int64(v5) + (1));
    Inc(D.Words[D.Check(v6)],1);
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := LongInt(Int64(v7) + (3));
    D.Words[D.Check(D.Frame^+8)] := v8;
    v9 := D.Words[D.Check(D.Frame^+13)];
    v10 := LongInt(Int64(v9) + (1));
    D.Words[D.Check(D.Frame^+13)] := v10;
    v11 := D.Words[D.Check(D.Frame^+17)];
    v12 := Ord(v10 > v11);
    if v12=0 then begin D.Step(939); goto B939 end else begin D.Step(974); goto B974 end;
  B974:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(861); goto B861 end else begin D.Step(984); goto B984 end;
  B984:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    PC := 988;
    D.Invoke(D.Target(1),2);
    Exit;
  B988:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(31);
    PC := 992;
    D.Enter(10,D.Frame^);
    Exit;
  B992:
    D.Words[D.Check(D.Frame^+12)] := 0;
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+16)] := v3;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(1045); goto B1045 end else begin D.Step(1005); goto B1005 end;
  B1005:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    if (v3<0) or (v3>65535) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(D.Frame^+12)];
    if (v7<0) or (v7>65535) then D.Trap('range');
    v8 := D.Words[D.Check(Int64(v6)+(v7))];
    v9 := D.Words[D.Check(Int64(v8)+1)];
    D.ResultWord(v4);
    D.ResultWord(v9);
    PC := 1025;
    D.Invoke(D.Target(4),1);
    Exit;
  B1025:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    if (v3<0) or (v3>65535) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    D.Words[D.Check(Int64(v4)+1)] := 0;
    v5 := D.Words[D.Check(D.Frame^+12)];
    v6 := LongInt(Int64(v5) + (1));
    D.Words[D.Check(D.Frame^+12)] := v6;
    v7 := D.Words[D.Check(D.Frame^+16)];
    v8 := Ord(v6 > v7);
    if v8=0 then begin D.Step(1005); goto B1005 end else begin D.Step(1045); goto B1045 end;
  B1045:
    D.Words[D.Check(D.Frame^+12)] := 0;
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+16)] := v3;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(1133); goto B1133 end else begin D.Step(1058); goto B1058 end;
  B1058:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    if (v3<0) or (v3>65535) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    D.Words[D.Check(D.Frame^+11)] := v4;
    D.Words[D.Check(D.Frame^+13)] := 0;
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := D.Words[D.Check(Int64(v5)+8)];
    v7 := LongInt(Int64(v6) - (1));
    D.Words[D.Check(D.Frame^+17)] := v7;
    v8 := Ord(v7 >= 0);
    if v8=0 then begin D.Step(1123); goto B1123 end else begin D.Step(1080); goto B1080 end;
  B1080:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := LongInt(Int64(v1) + (9));
    v3 := D.Words[D.Check(D.Frame^+13)];
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := D.Check(Int64(v2)+Int64(v3)*3);
    v5 := D.Words[D.Check(Int64(v4)+1)];
    D.Words[D.Check(D.Frame^+10)] := v5;
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(D.Frame^+10)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    if (v8<0) or (v8>65535) then D.Trap('range');
    v9 := D.Words[D.Check(D.Frame^+11)];
    v10 := LongInt(Int64(v9) + (9));
    v11 := D.Words[D.Check(D.Frame^+13)];
    if (v11<0) or (v11>255) then D.Trap('range');
    v12 := D.Check(Int64(v10)+Int64(v11)*3);
    D.Words[D.Check(Int64(v6)+(v8))] := v12;
    v13 := D.Words[D.Check(D.Frame^+10)];
    v14 := LongInt(Int64(v13) + (1));
    Inc(D.Words[D.Check(v14)],1);
    v15 := D.Words[D.Check(D.Frame^+13)];
    v16 := LongInt(Int64(v15) + (1));
    D.Words[D.Check(D.Frame^+13)] := v16;
    v17 := D.Words[D.Check(D.Frame^+17)];
    v18 := Ord(v16 > v17);
    if v18=0 then begin D.Step(1080); goto B1080 end else begin D.Step(1123); goto B1123 end;
  B1123:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1058); goto B1058 end else begin D.Step(1133); goto B1133 end;
  B1133:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B1135, B1175, B1179, B1187, B1192, B1195, B1198, B1201, B1204, B1207, B1219, B1235, B1240, B1242, B1245, B1248, B1251, B1254, B1257, B1274, B1277, B1280, B1283, B1286, B1293, B1307, B1316, B1320, B1323, B1335, B1349, B1352, B1354, B1357, B1360, B1363, B1370, B1379, B1383, B1386, B1398, B1414, B1419, B1422, B1425, B1428, B1431, B1434, B1451, B1454, B1468, B1477, B1482, B1491, B1495, B1506, B1509, B1516, B1520, B1524, B1528;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      1135: goto B1135;
      1175: goto B1175;
      1179: goto B1179;
      1187: goto B1187;
      1192: goto B1192;
      1195: goto B1195;
      1198: goto B1198;
      1201: goto B1201;
      1204: goto B1204;
      1207: goto B1207;
      1219: goto B1219;
      1235: goto B1235;
      1240: goto B1240;
      1242: goto B1242;
      1245: goto B1245;
      1248: goto B1248;
      1251: goto B1251;
      1254: goto B1254;
      1257: goto B1257;
      1274: goto B1274;
      1277: goto B1277;
      1280: goto B1280;
      1283: goto B1283;
      1286: goto B1286;
      1293: goto B1293;
      1307: goto B1307;
      1316: goto B1316;
      1320: goto B1320;
      1323: goto B1323;
      1335: goto B1335;
      1349: goto B1349;
      1352: goto B1352;
      1354: goto B1354;
      1357: goto B1357;
      1360: goto B1360;
      1363: goto B1363;
      1370: goto B1370;
      1379: goto B1379;
      1383: goto B1383;
      1386: goto B1386;
      1398: goto B1398;
      1414: goto B1414;
      1419: goto B1419;
      1422: goto B1422;
      1425: goto B1425;
      1428: goto B1428;
      1431: goto B1431;
      1434: goto B1434;
      1451: goto B1451;
      1454: goto B1454;
      1468: goto B1468;
      1477: goto B1477;
      1482: goto B1482;
      1491: goto B1491;
      1495: goto B1495;
      1506: goto B1506;
      1509: goto B1509;
      1516: goto B1516;
      1520: goto B1520;
      1524: goto B1524;
      1528: goto B1528;
    else D.Trap('invalid continuation') end;
  B1135:
    D.Reserve(13);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := v5 div 4+1;
    v7 := D.Reserve(v6);
    D.Words[D.Check(D.Frame^+6)] := v7;
    D.CopyWords(v7,v4,v6);
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    D.Words[D.Check(D.Frame^+11)] := 2147483520;
    v8 := D.Words[D.Global(3)];
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Check(D.Frame^+5)];
    if (v10<0) or (v10>31) then D.Trap('range');
    v11 := LongInt(Int64(v10) + (4));
    v12 := SarLongInt(v11,2 and 31);
    D.ForwardWords(v8,v9,v12);
    v13 := D.Words[D.Global(3)];
    D.Bytes[D.ByteIndex(v13,31)] := Byte(0);
    v14 := D.Global(2);
    D.ResultWord(v14);
    PC := 1175;
    D.Invoke(D.Target(1),3);
    Exit;
  B1175:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(31);
    PC := 1179;
    D.Enter(10,D.Frame^);
    Exit;
  B1179:
    D.Words[D.Global(5)] := 0;
    D.Words[D.Global(6)] := 0;
    D.ResultWord(334);
    PC := 1187;
    D.Enter(15,D.Frame^);
    Exit;
  B1187:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (6));
    D.ResultWord(v2);
    D.ResultWord(4);
    PC := 1192;
    D.Enter(13,D.Frame^);
    Exit;
  B1192:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    D.ResultWord(v2);
    PC := 1195;
    D.Enter(15,D.Frame^);
    Exit;
  B1195:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    D.ResultWord(v2);
    PC := 1198;
    D.Enter(15,D.Frame^);
    Exit;
  B1198:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+12)];
    D.ResultWord(v2);
    PC := 1201;
    D.Enter(15,D.Frame^);
    Exit;
  B1201:
    D.ResultWord(145);
    PC := 1204;
    D.Enter(15,D.Frame^);
    Exit;
  B1204:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    PC := 1207;
    D.Enter(15,D.Frame^);
    Exit;
  B1207:
    D.Words[D.Check(D.Frame^+12)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+15)] := v3;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(1316); goto B1316 end else begin D.Step(1219); goto B1219 end;
  B1219:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    if (v3<0) or (v3>65535) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    D.Words[D.Check(D.Frame^+9)] := v4;
    v5 := D.Words[D.Check(Int64(v4)+9)];
    v6 := LongInt(Int64(v5) * (5));
    v7 := LongInt(Int64(v6) + (10));
    D.ResultWord(v7);
    PC := 1235;
    D.Enter(15,D.Frame^);
    Exit;
  B1235:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (3));
    D.ResultWord(v2);
    D.ResultWord(4);
    PC := 1240;
    D.Enter(13,D.Frame^);
    Exit;
  B1240:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 1242;
    D.Enter(15,D.Frame^);
    Exit;
  B1242:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 1245;
    D.Enter(15,D.Frame^);
    Exit;
  B1245:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.ResultWord(v2);
    PC := 1248;
    D.Enter(15,D.Frame^);
    Exit;
  B1248:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.ResultWord(v2);
    PC := 1251;
    D.Enter(15,D.Frame^);
    Exit;
  B1251:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    D.ResultWord(v2);
    PC := 1254;
    D.Enter(15,D.Frame^);
    Exit;
  B1254:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    D.ResultWord(v2);
    PC := 1257;
    D.Enter(15,D.Frame^);
    Exit;
  B1257:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (10));
    D.Words[D.Check(D.Frame^+7)] := v2;
    D.Words[D.Check(D.Frame^+13)] := 0;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(Int64(v3)+9)];
    v5 := LongInt(Int64(v4) - (1));
    D.Words[D.Check(D.Frame^+16)] := v5;
    v6 := Ord(v5 >= 0);
    if v6=0 then begin D.Step(1307); goto B1307 end else begin D.Step(1274); goto B1274 end;
  B1274:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 1277;
    D.Enter(15,D.Frame^);
    Exit;
  B1277:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 1280;
    D.Enter(15,D.Frame^);
    Exit;
  B1280:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 1283;
    D.Enter(15,D.Frame^);
    Exit;
  B1283:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.ResultWord(v2);
    PC := 1286;
    D.Enter(15,D.Frame^);
    Exit;
  B1286:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := LongInt(Int64(v4) * (3));
    D.ResultWord(v2);
    D.ResultWord(v5);
    PC := 1293;
    D.Enter(13,D.Frame^);
    Exit;
  B1293:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (5));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+13)] := v4;
    v5 := D.Words[D.Check(D.Frame^+16)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(1274); goto B1274 end else begin D.Step(1307); goto B1307 end;
  B1307:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1219); goto B1219 end else begin D.Step(1316); goto B1316 end;
  B1316:
    D.ResultWord(789);
    PC := 1320;
    D.Enter(15,D.Frame^);
    Exit;
  B1320:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 1323;
    D.Enter(15,D.Frame^);
    Exit;
  B1323:
    D.Words[D.Check(D.Frame^+12)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+15)] := v3;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(1379); goto B1379 end else begin D.Step(1335); goto B1335 end;
  B1335:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    if (v3<0) or (v3>65535) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    D.Words[D.Check(D.Frame^+10)] := v4;
    v5 := LongInt(Int64(v4) + (7));
    D.ResultWord(v5);
    D.ResultWord(4);
    PC := 1349;
    D.Enter(13,D.Frame^);
    Exit;
  B1349:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 1352;
    D.Enter(15,D.Frame^);
    Exit;
  B1352:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    PC := 1354;
    D.Enter(15,D.Frame^);
    Exit;
  B1354:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 1357;
    D.Enter(15,D.Frame^);
    Exit;
  B1357:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.ResultWord(v2);
    PC := 1360;
    D.Enter(15,D.Frame^);
    Exit;
  B1360:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.ResultWord(v2);
    PC := 1363;
    D.Enter(15,D.Frame^);
    Exit;
  B1363:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := LongInt(Int64(v4) * (3));
    D.ResultWord(v2);
    D.ResultWord(v5);
    PC := 1370;
    D.Enter(13,D.Frame^);
    Exit;
  B1370:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1335); goto B1335 end else begin D.Step(1379); goto B1379 end;
  B1379:
    D.ResultWord(666);
    PC := 1383;
    D.Enter(15,D.Frame^);
    Exit;
  B1383:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.ResultWord(v2);
    PC := 1386;
    D.Enter(15,D.Frame^);
    Exit;
  B1386:
    D.Words[D.Check(D.Frame^+12)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+15)] := v3;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(1477); goto B1477 end else begin D.Step(1398); goto B1398 end;
  B1398:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    if (v3<0) or (v3>65535) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    D.Words[D.Check(D.Frame^+11)] := v4;
    v5 := D.Words[D.Check(Int64(v4)+8)];
    v6 := LongInt(Int64(v5) * (3));
    v7 := LongInt(Int64(v6) + (9));
    D.ResultWord(v7);
    PC := 1414;
    D.Enter(15,D.Frame^);
    Exit;
  B1414:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := LongInt(Int64(v1) + (4));
    D.ResultWord(v2);
    D.ResultWord(4);
    PC := 1419;
    D.Enter(13,D.Frame^);
    Exit;
  B1419:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 1422;
    D.Enter(15,D.Frame^);
    Exit;
  B1422:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 1425;
    D.Enter(15,D.Frame^);
    Exit;
  B1425:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.ResultWord(v2);
    PC := 1428;
    D.Enter(15,D.Frame^);
    Exit;
  B1428:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.ResultWord(v2);
    PC := 1431;
    D.Enter(15,D.Frame^);
    Exit;
  B1431:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    D.ResultWord(v2);
    PC := 1434;
    D.Enter(15,D.Frame^);
    Exit;
  B1434:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := LongInt(Int64(v1) + (9));
    D.Words[D.Check(D.Frame^+8)] := v2;
    D.Words[D.Check(D.Frame^+13)] := 0;
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    v5 := LongInt(Int64(v4) - (1));
    D.Words[D.Check(D.Frame^+16)] := v5;
    v6 := Ord(v5 >= 0);
    if v6=0 then begin D.Step(1468); goto B1468 end else begin D.Step(1451); goto B1451 end;
  B1451:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 1454;
    D.Enter(15,D.Frame^);
    Exit;
  B1454:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (3));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+13)] := v4;
    v5 := D.Words[D.Check(D.Frame^+16)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(1451); goto B1451 end else begin D.Step(1468); goto B1468 end;
  B1468:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1398); goto B1398 end else begin D.Step(1477); goto B1477 end;
  B1477:
    v1 := D.Words[D.Global(5)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(1495); goto B1495 end else begin D.Step(1482); goto B1482 end;
  B1482:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(6)];
    v3 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(4096);
    PC := 1491;
    D.Invoke(D.Target(1),12);
    Exit;
  B1491:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(31);
    PC := 1495;
    D.Enter(10,D.Frame^);
    Exit;
  B1495:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(6)];
    v3 := LongInt(Cardinal(v2) shl (12 and 31));
    v4 := D.Words[D.Global(5)];
    v5 := LongInt(Cardinal(v4) shl (2 and 31));
    v6 := LongInt(Int64(v3) + (v5));
    D.ResultWord(v1);
    D.ResultWord(v6);
    PC := 1506;
    D.Invoke(D.Target(1),10);
    Exit;
  B1506:
    PC := 1509;
    D.Invoke(D.Target(1),1);
    Exit;
  B1509:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(31);
    D.ResultWord(v2);
    PC := 1516;
    D.Invoke(D.Target(1),6);
    Exit;
  B1516:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(31);
    PC := 1520;
    D.Enter(10,D.Frame^);
    Exit;
  B1520:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    PC := 1524;
    D.Invoke(D.Target(1),2);
    Exit;
  B1524:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(31);
    PC := 1528;
    D.Enter(10,D.Frame^);
    Exit;
  B1528:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B1529, B1565, B1573, B1577, B1587, B1594, B1596, B1598, B1601, B1607, B1609, B1612, B1624, B1627, B1633, B1638, B1640, B1644, B1648, B1652, B1656, B1664, B1668, B1678, B1680, B1697, B1699, B1703, B1707, B1711, B1721, B1728, B1742, B1746, B1750, B1759, B1767, B1784, B1793, B1797, B1807, B1809, B1826, B1828, B1832, B1836, B1840, B1845, B1859, B1865, B1875, B1879, B1883;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      1529: goto B1529;
      1565: goto B1565;
      1573: goto B1573;
      1577: goto B1577;
      1587: goto B1587;
      1594: goto B1594;
      1596: goto B1596;
      1598: goto B1598;
      1601: goto B1601;
      1607: goto B1607;
      1609: goto B1609;
      1612: goto B1612;
      1624: goto B1624;
      1627: goto B1627;
      1633: goto B1633;
      1638: goto B1638;
      1640: goto B1640;
      1644: goto B1644;
      1648: goto B1648;
      1652: goto B1652;
      1656: goto B1656;
      1664: goto B1664;
      1668: goto B1668;
      1678: goto B1678;
      1680: goto B1680;
      1697: goto B1697;
      1699: goto B1699;
      1703: goto B1703;
      1707: goto B1707;
      1711: goto B1711;
      1721: goto B1721;
      1728: goto B1728;
      1742: goto B1742;
      1746: goto B1746;
      1750: goto B1750;
      1759: goto B1759;
      1767: goto B1767;
      1784: goto B1784;
      1793: goto B1793;
      1797: goto B1797;
      1807: goto B1807;
      1809: goto B1809;
      1826: goto B1826;
      1828: goto B1828;
      1832: goto B1832;
      1836: goto B1836;
      1840: goto B1840;
      1845: goto B1845;
      1859: goto B1859;
      1865: goto B1865;
      1875: goto B1875;
      1879: goto B1879;
      1883: goto B1883;
    else D.Trap('invalid continuation') end;
  B1529:
    D.SaveValues();
    D.Reserve(9);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := v2 div 4+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+7)] := v4;
    D.CopyWords(v4,v1,v3);
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := 3+1;
    v7 := D.Reserve(v6);
    D.Words[D.Check(D.Frame^+5)] := v7;
    D.CopyWords(v7,v5,v6);
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    v8 := D.Words[D.Global(3)];
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := D.Words[D.Check(D.Frame^+6)];
    if (v10<0) or (v10>31) then D.Trap('range');
    v11 := LongInt(Int64(v10) + (4));
    v12 := SarLongInt(v11,2 and 31);
    D.ForwardWords(v8,v9,v12);
    v13 := D.Words[D.Global(3)];
    D.Bytes[D.ByteIndex(v13,31)] := Byte(0);
    PC := 1565;
    D.Invoke(D.Target(1),1);
    Exit;
  B1565:
    v1 := D.Global(2);
    v2 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(31);
    PC := 1573;
    D.Invoke(D.Target(1),4);
    Exit;
  B1573:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(31);
    PC := 1577;
    D.Enter(10,D.Frame^);
    Exit;
  B1577:
    D.Words[D.Global(5)] := 1024;
    v1 := -(1);
    D.Words[D.Global(6)] := v1;
    v2 := D.Check(D.Frame^+13);
    D.ResultWord(v2);
    PC := 1587;
    D.Enter(14,D.Frame^);
    Exit;
  B1587:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := Ord(v1 <> 334);
    if v2=0 then begin D.Step(1596); goto B1596 end else begin D.Step(1594); goto B1594 end;
  B1594:
    PC := 1596;
    D.Enter(16,D.Frame^);
    Exit;
  B1596:
    D.ResultWord(7);
    PC := 1598;
    D.Enter(12,D.Frame^);
    Exit;
  B1598:
    v1 := D.Check(D.Frame^+13);
    D.ResultWord(v1);
    PC := 1601;
    D.Enter(14,D.Frame^);
    Exit;
  B1601:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := Ord(v1 <> 145);
    if v2=0 then begin D.Step(1609); goto B1609 end else begin D.Step(1607); goto B1607 end;
  B1607:
    PC := 1609;
    D.Enter(16,D.Frame^);
    Exit;
  B1609:
    v1 := D.Check(D.Frame^+15);
    D.ResultWord(v1);
    PC := 1612;
    D.Enter(14,D.Frame^);
    Exit;
  B1612:
    D.Words[D.Check(D.Frame^+11)] := 0;
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+16)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(1875); goto B1875 end else begin D.Step(1624); goto B1624 end;
  B1624:
    v1 := D.Check(D.Frame^+13);
    D.ResultWord(v1);
    PC := 1627;
    D.Enter(14,D.Frame^);
    Exit;
  B1627:
    v1 := D.Check(D.Frame^+9);
    v2 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1633;
    D.Invoke(D.Target(4),1);
    Exit;
  B1633:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (3));
    D.ResultWord(v2);
    D.ResultWord(4);
    PC := 1638;
    D.Enter(11,D.Frame^);
    Exit;
  B1638:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 1640;
    D.Enter(14,D.Frame^);
    Exit;
  B1640:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v2);
    PC := 1644;
    D.Enter(14,D.Frame^);
    Exit;
  B1644:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (2));
    D.ResultWord(v2);
    PC := 1648;
    D.Enter(14,D.Frame^);
    Exit;
  B1648:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (7));
    D.ResultWord(v2);
    PC := 1652;
    D.Enter(14,D.Frame^);
    Exit;
  B1652:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (8));
    D.ResultWord(v2);
    PC := 1656;
    D.Enter(14,D.Frame^);
    Exit;
  B1656:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (3));
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.CompareText(v2,v3,v4,v5);
    v6 := Ord(v4 = v5);
    if v6=0 then begin D.Step(1793); goto B1793 end else begin D.Step(1664); goto B1664 end;
  B1664:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (9));
    D.ResultWord(v2);
    PC := 1668;
    D.Enter(14,D.Frame^);
    Exit;
  B1668:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := LongInt(Int64(v2) * (5));
    v4 := LongInt(Int64(v3) + (10));
    v5 := D.Words[D.Check(D.Frame^+13)];
    v6 := Ord(v4 <> v5);
    if v6=0 then begin D.Step(1680); goto B1680 end else begin D.Step(1678); goto B1678 end;
  B1678:
    PC := 1680;
    D.Enter(16,D.Frame^);
    Exit;
  B1680:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (10));
    D.Words[D.Check(D.Frame^+8)] := v2;
    D.Words[D.Check(D.Frame^+12)] := 0;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(Int64(v3)+9)];
    v5 := LongInt(Int64(v4) - (1));
    D.Words[D.Check(D.Frame^+17)] := v5;
    v6 := Ord(v5 >= 0);
    if v6=0 then begin D.Step(1742); goto B1742 end else begin D.Step(1697); goto B1697 end;
  B1697:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 1699;
    D.Enter(14,D.Frame^);
    Exit;
  B1699:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v2);
    PC := 1703;
    D.Enter(14,D.Frame^);
    Exit;
  B1703:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (4));
    D.ResultWord(v2);
    PC := 1707;
    D.Enter(14,D.Frame^);
    Exit;
  B1707:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (3));
    D.ResultWord(v2);
    PC := 1711;
    D.Enter(14,D.Frame^);
    Exit;
  B1711:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := LongInt(Int64(v4) * (3));
    D.ResultWord(v2);
    D.ResultWord(v5);
    PC := 1721;
    D.Invoke(D.Target(4),1);
    Exit;
  B1721:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := LongInt(Int64(v4) * (3));
    D.ResultWord(v2);
    D.ResultWord(v5);
    PC := 1728;
    D.Enter(11,D.Frame^);
    Exit;
  B1728:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (5));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+12)] := v4;
    v5 := D.Words[D.Check(D.Frame^+17)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(1697); goto B1697 end else begin D.Step(1742); goto B1742 end;
  B1742:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    PC := 1746;
    D.Invoke(D.Target(1),2);
    Exit;
  B1746:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(31);
    PC := 1750;
    D.Enter(10,D.Frame^);
    Exit;
  B1750:
    v1 := D.Check(D.Frame^+10);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := LongInt(Int64(v3) + (1));
    D.ResultWord(v1);
    D.ResultWord(v4);
    PC := 1759;
    D.Invoke(D.Target(4),1);
    Exit;
  B1759:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 1767;
    D.Invoke(D.Target(3),1);
    Exit;
  B1767:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    if (v3<0) or (v3>65535) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v1)+(v3))] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := LongInt(Int64(v5) + (4));
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+5)];
    D.ResultWord(v6);
    D.ResultWord(v8);
    PC := 1784;
    D.Invoke(D.Target(4),3);
    Exit;
  B1784:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v1)+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) + (5));
    Inc(D.Words[D.Check(v4)],1);
    v5 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v5);
    D.ReturnFrame();
    Exit;
  B1793:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (9));
    D.ResultWord(v2);
    PC := 1797;
    D.Enter(14,D.Frame^);
    Exit;
  B1797:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := LongInt(Int64(v2) * (5));
    v4 := LongInt(Int64(v3) + (10));
    v5 := D.Words[D.Check(D.Frame^+13)];
    v6 := Ord(v4 <> v5);
    if v6=0 then begin D.Step(1809); goto B1809 end else begin D.Step(1807); goto B1807 end;
  B1807:
    PC := 1809;
    D.Enter(16,D.Frame^);
    Exit;
  B1809:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (10));
    D.Words[D.Check(D.Frame^+8)] := v2;
    D.Words[D.Check(D.Frame^+12)] := 0;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(Int64(v3)+9)];
    v5 := LongInt(Int64(v4) - (1));
    D.Words[D.Check(D.Frame^+17)] := v5;
    v6 := Ord(v5 >= 0);
    if v6=0 then begin D.Step(1859); goto B1859 end else begin D.Step(1826); goto B1826 end;
  B1826:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 1828;
    D.Enter(14,D.Frame^);
    Exit;
  B1828:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v2);
    PC := 1832;
    D.Enter(14,D.Frame^);
    Exit;
  B1832:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (4));
    D.ResultWord(v2);
    PC := 1836;
    D.Enter(14,D.Frame^);
    Exit;
  B1836:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (3));
    D.ResultWord(v2);
    PC := 1840;
    D.Enter(14,D.Frame^);
    Exit;
  B1840:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := LongInt(Int64(v2) * (3));
    D.ResultWord(v3);
    PC := 1845;
    D.Enter(12,D.Frame^);
    Exit;
  B1845:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (5));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+12)] := v4;
    v5 := D.Words[D.Check(D.Frame^+17)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(1826); goto B1826 end else begin D.Step(1859); goto B1859 end;
  B1859:
    v1 := D.Check(D.Frame^+9);
    v2 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1865;
    D.Invoke(D.Target(4),3);
    Exit;
  B1865:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1624); goto B1624 end else begin D.Step(1875); goto B1875 end;
  B1875:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    PC := 1879;
    D.Invoke(D.Target(1),2);
    Exit;
  B1879:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(31);
    PC := 1883;
    D.Enter(10,D.Frame^);
    Exit;
  B1883:
    D.ResultWord(2147483520);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B1885, B1891;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22: LongInt;
  begin
    case PC of
      1885: goto B1885;
      1891: goto B1891;
    else D.Trap('invalid continuation') end;
  B1885:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(13);
    PC := 1891;
    D.Invoke(D.Target(4),1);
    Exit;
  B1891:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(Int64(v2)+1)] := 0;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(Int64(v4)+0)] := 2147483520;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    D.Words[D.Check(Int64(v6)+3)] := 0;
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    D.Words[D.Check(Int64(v8)+2)] := 2147483520;
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    D.Words[D.Check(Int64(v10)+5)] := 0;
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := D.Words[D.Check(Int64(v11)+0)];
    D.Words[D.Check(Int64(v12)+4)] := 2147483520;
    v13 := D.Words[D.Check(D.Frame^+4)];
    v14 := D.Words[D.Check(Int64(v13)+0)];
    D.Words[D.Check(Int64(v14)+10)] := 0;
    v15 := D.Words[D.Check(D.Frame^+4)];
    v16 := D.Words[D.Check(Int64(v15)+0)];
    D.Words[D.Check(Int64(v16)+11)] := 0;
    v17 := D.Words[D.Check(D.Frame^+4)];
    v18 := D.Words[D.Check(Int64(v17)+0)];
    D.Words[D.Check(Int64(v18)+12)] := 0;
    v19 := D.Words[D.Check(D.Frame^+4)];
    v20 := D.Words[D.Check(Int64(v19)+0)];
    v21 := LongInt(Int64(v20) + (6));
    v22 := D.Pool()+3;
    D.ForwardWords(v21,v22,2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B1937, B1948, B1994, B2002, B2018;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22: LongInt;
  begin
    case PC of
      1937: goto B1937;
      1948: goto B1948;
      1994: goto B1994;
      2002: goto B2002;
      2018: goto B2018;
    else D.Trap('invalid continuation') end;
  B1937:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(11);
    PC := 1948;
    D.Invoke(D.Target(4),1);
    Exit;
  B1948:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(Int64(v2)+1)] := 0;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(Int64(v4)+0)] := 2147483520;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    D.Words[D.Check(Int64(v6)+3)] := 0;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    D.Words[D.Check(Int64(v8)+2)] := 2147483520;
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    D.Words[D.Check(Int64(v10)+4)] := 0;
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Words[D.Check(Int64(v11)+0)];
    D.Words[D.Check(Int64(v12)+5)] := 0;
    v13 := D.Words[D.Check(D.Frame^+5)];
    v14 := D.Words[D.Check(Int64(v13)+0)];
    D.Words[D.Check(Int64(v14)+6)] := 0;
    v15 := D.Words[D.Check(D.Frame^+5)];
    v16 := D.Words[D.Check(Int64(v15)+0)];
    v17 := LongInt(Int64(v16) + (7));
    v18 := D.Pool()+3;
    D.ForwardWords(v17,v18,2);
    v19 := D.Check(D.Frame^+6);
    v20 := D.Words[D.Check(D.Frame^+4)];
    v21 := D.Words[D.Check(Int64(v20)+1)];
    v22 := LongInt(Int64(v21) + (1));
    D.ResultWord(v19);
    D.ResultWord(v22);
    PC := 1994;
    D.Invoke(D.Target(4),1);
    Exit;
  B1994:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 2002;
    D.Invoke(D.Target(3),1);
    Exit;
  B2002:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    if (v3<0) or (v3>65535) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.Words[D.Check(Int64(v1)+(v3))] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 2018;
    D.Invoke(D.Target(4),3);
    Exit;
  B2018:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) + (1));
    Inc(D.Words[D.Check(v4)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B2026, B2043, B2055, B2072, B2089, B2092, B2097, B2103, B2121, B2129, B2147, B2160, B2168, B2171, B2189, B2198, B2203, B2211, B2214, B2220;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      2026: goto B2026;
      2043: goto B2043;
      2055: goto B2055;
      2072: goto B2072;
      2089: goto B2089;
      2092: goto B2092;
      2097: goto B2097;
      2103: goto B2103;
      2121: goto B2121;
      2129: goto B2129;
      2147: goto B2147;
      2160: goto B2160;
      2168: goto B2168;
      2171: goto B2171;
      2189: goto B2189;
      2198: goto B2198;
      2203: goto B2203;
      2211: goto B2211;
      2214: goto B2214;
      2220: goto B2220;
    else D.Trap('invalid continuation') end;
  B2026:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v3 := D.Check(D.Frame^+6);
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := LongInt(Int64(v5) - (1));
    D.ResultWord(v3);
    D.ResultWord(v6);
    PC := 2043;
    D.Invoke(D.Target(4),1);
    Exit;
  B2043:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (2));
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(Int64(v5)+3)];
    v7 := LongInt(Int64(v6) * (3));
    D.ResultWord(v3);
    D.ResultWord(v7);
    PC := 2055;
    D.Invoke(D.Target(4),3);
    Exit;
  B2055:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(Int64(v2)+3)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 0;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := LongInt(Int64(v5) - (1));
    D.Words[D.Check(D.Frame^+10)] := v6;
    v7 := Ord(v6 >= 0);
    if v7=0 then begin D.Step(2121); goto B2121 end else begin D.Step(2072); goto B2072 end;
  B2072:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    if (v4<0) or (v4>65535) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v3)+(v4))];
    D.Words[D.Check(D.Frame^+9)] := v5;
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    v10 := Ord(v7 <> v9);
    if v10=0 then begin D.Step(2092); goto B2092 end else begin D.Step(2089); goto B2089 end;
  B2089:
    D.Trap('TRAP 72');
    Exit;
  B2092:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2097;
    D.Enter(2,D.Frame^);
    Exit;
  B2097:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 2103;
    D.Invoke(D.Target(4),1);
    Exit;
  B2103:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(Int64(v2)+1)] := 1;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := LongInt(Int64(v7) + (1));
    D.Words[D.Check(D.Frame^+7)] := v8;
    v9 := D.Words[D.Check(D.Frame^+10)];
    v10 := Ord(v8 > v9);
    if v10=0 then begin D.Step(2072); goto B2072 end else begin D.Step(2121); goto B2121 end;
  B2121:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    D.ResultWord(v2);
    D.ResultWord(v5);
    PC := 2129;
    D.Invoke(D.Target(4),3);
    Exit;
  B2129:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(Int64(v2)+1)] := 0;
    D.Words[D.Check(D.Frame^+8)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 0;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := LongInt(Int64(v4) - (1));
    D.Words[D.Check(D.Frame^+10)] := v5;
    v6 := Ord(v5 >= 0);
    if v6=0 then begin D.Step(2198); goto B2198 end else begin D.Step(2147); goto B2147 end;
  B2147:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    if (v3<0) or (v3>65535) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := Ord(v4 <> v6);
    if v7=0 then begin D.Step(2189); goto B2189 end else begin D.Step(2160); goto B2160 end;
  B2160:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := LongInt(Int64(v3) - (1));
    v5 := Ord(v1 >= v4);
    if v5=0 then begin D.Step(2171); goto B2171 end else begin D.Step(2168); goto B2168 end;
  B2168:
    D.Trap('TRAP 72');
    Exit;
  B2171:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>65535) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    if (v5<0) or (v5>65535) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v4)+(v5))];
    D.Words[D.Check(Int64(v1)+(v2))] := v6;
    v7 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v7)],1);
    begin D.Step(2189); goto B2189 end;
  B2189:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2147); goto B2147 end else begin D.Step(2198); goto B2198 end;
  B2198:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(11);
    PC := 2203;
    D.Invoke(D.Target(4),3);
    Exit;
  B2203:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := LongInt(Int64(v3) - (1));
    v5 := Ord(v1 <> v4);
    if v5=0 then begin D.Step(2214); goto B2214 end else begin D.Step(2211); goto B2211 end;
  B2211:
    D.Trap('TRAP 72');
    Exit;
  B2214:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2220;
    D.Invoke(D.Target(4),3);
    Exit;
  B2220:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) + (1));
    Dec(D.Words[D.Check(v4)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B2228, B2249, B2292, B2333, B2339, B2348, B2357, B2365, B2383;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22: LongInt;
  begin
    case PC of
      2228: goto B2228;
      2249: goto B2249;
      2292: goto B2292;
      2333: goto B2333;
      2339: goto B2339;
      2348: goto B2348;
      2357: goto B2357;
      2365: goto B2365;
      2383: goto B2383;
    else D.Trap('invalid continuation') end;
  B2228:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+9)];
    v6 := LongInt(Int64(3) * (v5));
    v7 := LongInt(Int64(9) + (v6));
    D.Words[D.Check(D.Frame^+10)] := v7;
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 2249;
    D.Invoke(D.Target(4),1);
    Exit;
  B2249:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.Words[D.Check(Int64(v5)+1)] := 0;
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    D.Words[D.Check(Int64(v7)+2)] := 0;
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    D.Words[D.Check(Int64(v9)+3)] := 0;
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := D.Words[D.Check(Int64(v10)+0)];
    v12 := LongInt(Int64(v11) + (4));
    v13 := D.Pool()+3;
    D.ForwardWords(v12,v13,2);
    v14 := D.Words[D.Check(D.Frame^+6)];
    v15 := D.Words[D.Check(Int64(v14)+0)];
    v16 := D.Words[D.Check(D.Frame^+4)];
    v17 := D.Words[D.Check(Int64(v16)+9)];
    D.Words[D.Check(Int64(v15)+8)] := v17;
    D.Words[D.Check(D.Frame^+9)] := 0;
    v18 := D.Words[D.Check(D.Frame^+6)];
    v19 := D.Words[D.Check(Int64(v18)+0)];
    v20 := D.Words[D.Check(Int64(v19)+8)];
    v21 := LongInt(Int64(v20) - (1));
    D.Words[D.Check(D.Frame^+11)] := v21;
    v22 := Ord(v21 >= 0);
    if v22=0 then begin D.Step(2348); goto B2348 end else begin D.Step(2292); goto B2292 end;
  B2292:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (9));
    v4 := D.Words[D.Check(D.Frame^+9)];
    if (v4<0) or (v4>255) then D.Trap('range');
    v5 := D.Check(Int64(v3)+Int64(v4)*3);
    v6 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := LongInt(Int64(v8) + (9));
    v10 := D.Words[D.Check(D.Frame^+9)];
    if (v10<0) or (v10>255) then D.Trap('range');
    v11 := D.Check(Int64(v9)+Int64(v10)*3);
    v12 := D.Words[D.Check(D.Frame^+6)];
    v13 := D.Words[D.Check(Int64(v12)+0)];
    D.Words[D.Check(Int64(v11)+2)] := v13;
    v14 := D.Words[D.Check(D.Frame^+6)];
    v15 := D.Words[D.Check(Int64(v14)+0)];
    v16 := LongInt(Int64(v15) + (9));
    v17 := D.Words[D.Check(D.Frame^+9)];
    if (v17<0) or (v17>255) then D.Trap('range');
    v18 := D.Check(Int64(v16)+Int64(v17)*3);
    D.Words[D.Check(Int64(v18)+1)] := 2147483520;
    v19 := D.Check(D.Frame^+8);
    v20 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v19);
    D.ResultWord(v20);
    PC := 2333;
    D.Enter(2,D.Frame^);
    Exit;
  B2333:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2339;
    D.Enter(6,D.Frame^);
    Exit;
  B2339:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2292); goto B2292 end else begin D.Step(2348); goto B2348 end;
  B2348:
    v1 := D.Check(D.Frame^+7);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := LongInt(Int64(v3) + (1));
    D.ResultWord(v1);
    D.ResultWord(v4);
    PC := 2357;
    D.Invoke(D.Target(4),1);
    Exit;
  B2357:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+3)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 2365;
    D.Invoke(D.Target(3),1);
    Exit;
  B2365:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    if (v3<0) or (v3>65535) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.Words[D.Check(Int64(v1)+(v3))] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := LongInt(Int64(v6) + (2));
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(Int64(v8)+3)];
    D.ResultWord(v7);
    D.ResultWord(v9);
    PC := 2383;
    D.Invoke(D.Target(4),3);
    Exit;
  B2383:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v3) + (3));
    Inc(D.Words[D.Check(v4)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B2391, B2407, B2416, B2453, B2471, B2489, B2558;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29: LongInt;
  begin
    case PC of
      2391: goto B2391;
      2407: goto B2407;
      2416: goto B2416;
      2453: goto B2453;
      2471: goto B2471;
      2489: goto B2489;
      2558: goto B2558;
    else D.Trap('invalid continuation') end;
  B2391:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := LongInt(Int64(v5) * (5));
    v7 := LongInt(Int64(10) + (v6));
    D.ResultWord(v4);
    D.ResultWord(v7);
    PC := 2407;
    D.Invoke(D.Target(4),1);
    Exit;
  B2407:
    v1 := D.Check(D.Frame^+7);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := LongInt(Int64(v3) + (1));
    D.ResultWord(v1);
    D.ResultWord(v4);
    PC := 2416;
    D.Invoke(D.Target(4),1);
    Exit;
  B2416:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(Int64(v2)+1)] := 0;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(Int64(v4)+2)] := 0;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := LongInt(Int64(v6) + (3));
    v8 := D.Pool()+3;
    D.ForwardWords(v7,v8,2);
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    D.Words[D.Check(Int64(v10)+7)] := 0;
    v11 := D.Words[D.Check(D.Frame^+6)];
    v12 := D.Words[D.Check(Int64(v11)+0)];
    D.Words[D.Check(Int64(v12)+8)] := 0;
    v13 := D.Words[D.Check(D.Frame^+6)];
    v14 := D.Words[D.Check(Int64(v13)+0)];
    v15 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v14)+9)] := v15;
    v16 := D.Words[D.Check(D.Frame^+7)];
    v17 := D.Words[D.Check(D.Frame^+4)];
    v18 := D.Words[D.Check(Int64(v17)+4)];
    v19 := D.Words[D.Check(D.Frame^+4)];
    v20 := D.Words[D.Check(Int64(v19)+5)];
    D.ResultWord(v16);
    D.ResultWord(v18);
    D.ResultWord(v20);
    PC := 2453;
    D.Invoke(D.Target(3),1);
    Exit;
  B2453:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    if (v3<0) or (v3>65535) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.Words[D.Check(Int64(v1)+(v3))] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := LongInt(Int64(v6) + (4));
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(Int64(v8)+5)];
    D.ResultWord(v7);
    D.ResultWord(v9);
    PC := 2471;
    D.Invoke(D.Target(4),3);
    Exit;
  B2471:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) + (5));
    Inc(D.Words[D.Check(v4)],1);
    D.Words[D.Check(D.Frame^+8)] := 0;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := LongInt(Int64(v5) - (1));
    D.Words[D.Check(D.Frame^+9)] := v6;
    v7 := Ord(v6 >= 0);
    if v7=0 then begin D.Step(2558); goto B2558 end else begin D.Step(2489); goto B2489 end;
  B2489:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (10));
    v4 := D.Words[D.Check(D.Frame^+8)];
    if (v4<0) or (v4>255) then D.Trap('range');
    v5 := D.Check(Int64(v3)+Int64(v4)*5);
    D.Words[D.Check(Int64(v5)+0)] := 0;
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := LongInt(Int64(v7) + (10));
    v9 := D.Words[D.Check(D.Frame^+8)];
    if (v9<0) or (v9>255) then D.Trap('range');
    v10 := D.Check(Int64(v8)+Int64(v9)*5);
    D.Words[D.Check(Int64(v10)+1)] := 0;
    v11 := D.Words[D.Check(D.Frame^+6)];
    v12 := D.Words[D.Check(Int64(v11)+0)];
    v13 := LongInt(Int64(v12) + (10));
    v14 := D.Words[D.Check(D.Frame^+8)];
    if (v14<0) or (v14>255) then D.Trap('range');
    v15 := D.Check(Int64(v13)+Int64(v14)*5);
    D.Words[D.Check(Int64(v15)+2)] := 2147483520;
    v16 := D.Words[D.Check(D.Frame^+6)];
    v17 := D.Words[D.Check(Int64(v16)+0)];
    v18 := LongInt(Int64(v17) + (10));
    v19 := D.Words[D.Check(D.Frame^+8)];
    if (v19<0) or (v19>255) then D.Trap('range');
    v20 := D.Check(Int64(v18)+Int64(v19)*5);
    D.Words[D.Check(Int64(v20)+3)] := 0;
    v21 := D.Words[D.Check(D.Frame^+6)];
    v22 := D.Words[D.Check(Int64(v21)+0)];
    v23 := LongInt(Int64(v22) + (10));
    v24 := D.Words[D.Check(D.Frame^+8)];
    if (v24<0) or (v24>255) then D.Trap('range');
    v25 := D.Check(Int64(v23)+Int64(v24)*5);
    D.Words[D.Check(Int64(v25)+4)] := 0;
    v26 := D.Words[D.Check(D.Frame^+8)];
    v27 := LongInt(Int64(v26) + (1));
    D.Words[D.Check(D.Frame^+8)] := v27;
    v28 := D.Words[D.Check(D.Frame^+9)];
    v29 := Ord(v27 > v28);
    if v29=0 then begin D.Step(2489); goto B2489 end else begin D.Step(2558); goto B2558 end;
  B2558:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B2559, B2575, B2578, B2584, B2587, B2603, B2606, B2612, B2615, B2624, B2632, B2637, B2638, B2644, B2647, B2656, B2670, B2682, B2690, B2693, B2711, B2720, B2726, B2738, B2748, B2752, B2763, B2778;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      2559: goto B2559;
      2575: goto B2575;
      2578: goto B2578;
      2584: goto B2584;
      2587: goto B2587;
      2603: goto B2603;
      2606: goto B2606;
      2612: goto B2612;
      2615: goto B2615;
      2624: goto B2624;
      2632: goto B2632;
      2637: goto B2637;
      2638: goto B2638;
      2644: goto B2644;
      2647: goto B2647;
      2656: goto B2656;
      2670: goto B2670;
      2682: goto B2682;
      2690: goto B2690;
      2693: goto B2693;
      2711: goto B2711;
      2720: goto B2720;
      2726: goto B2726;
      2738: goto B2738;
      2748: goto B2748;
      2752: goto B2752;
      2763: goto B2763;
      2778: goto B2778;
    else D.Trap('invalid continuation') end;
  B2559:
    D.SaveValues();
    D.Reserve(6);
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    D.Words[D.Check(D.Frame^+11)] := 2147483520;
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(2578); goto B2578 end else begin D.Step(2575); goto B2575 end;
  B2575:
    D.Trap('TRAP 72');
    Exit;
  B2578:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := Ord(v1 >= v3);
    if v4=0 then begin D.Step(2587); goto B2587 end else begin D.Step(2584); goto B2584 end;
  B2584:
    D.Trap('TRAP 72');
    Exit;
  B2587:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (9));
    v3 := D.Words[D.Check(D.Frame^+5)];
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := D.Check(Int64(v2)+Int64(v3)*3);
    D.Words[D.Check(D.Frame^+10)] := v4;
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := Ord(v6 <> v7);
    if v8=0 then begin D.Step(2606); goto B2606 end else begin D.Step(2603); goto B2603 end;
  B2603:
    D.Trap('TRAP 72');
    Exit;
  B2606:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.Step(2615); goto B2615 end else begin D.Step(2612); goto B2612 end;
  B2612:
    D.Trap('TRAP 72');
    Exit;
  B2615:
    v1 := D.Check(D.Frame^+9);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := LongInt(Int64(v3) + (1));
    D.ResultWord(v1);
    D.ResultWord(v4);
    PC := 2624;
    D.Invoke(D.Target(4),1);
    Exit;
  B2624:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(2752); goto B2752 end else begin D.Step(2632); goto B2632 end;
  B2632:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(2638); goto B2638 end else begin D.Step(2637); goto B2637 end;
  B2637:
    D.ReturnFrame();
    Exit;
  B2638:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 <= 0);
    if v3=0 then begin D.Step(2647); goto B2647 end else begin D.Step(2644); goto B2644 end;
  B2644:
    D.Trap('TRAP 72');
    Exit;
  B2647:
    v1 := D.Check(D.Frame^+8);
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := LongInt(Int64(v3) - (1));
    D.ResultWord(v1);
    D.ResultWord(v4);
    PC := 2656;
    D.Invoke(D.Target(4),1);
    Exit;
  B2656:
    D.Words[D.Check(D.Frame^+13)] := 0;
    D.Words[D.Check(D.Frame^+12)] := 0;
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+14)] := v3;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(2720); goto B2720 end else begin D.Step(2670); goto B2670 end;
  B2670:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    if (v3<0) or (v3>65535) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := Ord(v4 <> v5);
    if v6=0 then begin D.Step(2711); goto B2711 end else begin D.Step(2682); goto B2682 end;
  B2682:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := LongInt(Int64(v3) - (1));
    v5 := Ord(v1 >= v4);
    if v5=0 then begin D.Step(2693); goto B2693 end else begin D.Step(2690); goto B2690 end;
  B2690:
    D.Trap('TRAP 72');
    Exit;
  B2693:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    if (v2<0) or (v2>65535) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(D.Frame^+12)];
    if (v5<0) or (v5>65535) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v4)+(v5))];
    D.Words[D.Check(Int64(v1)+(v2))] := v6;
    v7 := D.Check(D.Frame^+13);
    Inc(D.Words[D.Check(v7)],1);
    begin D.Step(2711); goto B2711 end;
  B2711:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2670); goto B2670 end else begin D.Step(2720); goto B2720 end;
  B2720:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2726;
    D.Invoke(D.Target(4),3);
    Exit;
  B2726:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := LongInt(Int64(v3) + (1));
    Dec(D.Words[D.Check(v4)],1);
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := Ord(v6=0);
    if v7=0 then begin D.Step(2752); goto B2752 end else begin D.Step(2738); goto B2738 end;
  B2738:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := LongInt(Int64(v1) + (7));
    v3 := D.Pool()+3;
    D.CompareText(v2,v3,v4,v5);
    v6 := Ord(v4 = v5);
    if v6=0 then begin D.Step(2752); goto B2752 end else begin D.Step(2748); goto B2748 end;
  B2748:
    v1 := D.Check(D.Frame^+11);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2752;
    D.Enter(3,D.Frame^);
    Exit;
  B2752:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v7);
    PC := 2763;
    D.Invoke(D.Target(3),1);
    Exit;
  B2763:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    if (v3<0) or (v3>65535) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v1)+(v3))] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 2778;
    D.Invoke(D.Target(4),3);
    Exit;
  B2778:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Int64(v3) + (1));
    Inc(D.Words[D.Check(v4)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B2786;
  begin
    case PC of
      2786: goto B2786;
    else D.Trap('invalid continuation') end;
  B2786:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    76..92: Routine10;
    93..157: Routine11;
    158..206: Routine12;
    207..271: Routine13;
    272..298: Routine14;
    311..337: Routine15;
    349..353: Routine16;
    354..408: Routine17;
    409..463: Routine18;
    464..1133: Routine7;
    1135..1528: Routine9;
    1529..1883: Routine8;
    1885..1891: Routine1;
    1937..2018: Routine2;
    2026..2220: Routine3;
    2228..2383: Routine4;
    2391..2558: Routine5;
    2559..2778: Routine6;
    2786..2786: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

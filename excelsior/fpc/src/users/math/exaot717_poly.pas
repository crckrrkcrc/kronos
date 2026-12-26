unit ExAot717_Poly;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from math/Poly.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init717(var Image: TCodeModule);
procedure Run717(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init717(var Image: TCodeModule);
  const DataBytes: array[0..135] of Byte = (
    80,111,108,121,0,0,0,0,37,103,0,0,37,100,0,0,92,110,37,100,32,97,108,108,111,99,97,116,105,111,110,115,
    92,110,0,0,152,5,0,0,221,1,0,0,19,1,0,0,27,1,0,0,131,1,0,0,38,1,0,0,97,1,0,0,
    237,1,0,0,107,2,0,0,28,3,0,0,104,3,0,0,175,3,0,0,247,3,0,0,17,4,0,0,9,5,0,0,
    100,0,0,0,122,0,0,0,158,0,0,0,202,0,0,0,238,0,0,0,233,2,0,0,183,4,0,0,68,4,0,0,
    9,5,0,0,136,5,0,0);

  begin with Image do begin
    Name := 'Poly'; Path := Name+'.pas';
    Pool := 9; Procs := 25; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 10; SetLength(Imports,5);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 847;
    Imports[1].Target := 856;
    Imports[2].Target := 846;
    Imports[3].Target := 852;
    Imports[4].Target := 37;
  end end;

procedure Run717(var PC: Integer; const D: TDirectContext);
  procedure Routine15;
  label B100, B106, B115, B118, B121;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      100: goto B100;
      106: goto B106;
      115: goto B115;
      118: goto B118;
      121: goto B121;
    else D.Trap('invalid continuation') end;
  B100:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.ResultWord(0); begin D.Step(115); goto B115 end end else begin D.Step(106); goto B106 end;
  B106:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Abs(v2);
    v4 := Ord(v3 = 123456789);
    D.ResultWord(v4);
    begin D.Step(115); goto B115 end;
  B115:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(121); goto B121 end else begin D.Step(118); goto B118 end;
  B118:
    D.Trap('TRAP 72');
    Exit;
  B121:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B122, B128, B133, B139, B142, B147, B153;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      122: goto B122;
      128: goto B128;
      133: goto B133;
      139: goto B139;
      142: goto B142;
      147: goto B147;
      153: goto B153;
    else D.Trap('invalid continuation') end;
  B122:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Global(2)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(147); goto B147 end else begin D.Step(128); goto B128 end;
  B128:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 133;
    D.Invoke(D.Target(1),1);
    Exit;
  B133:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(142); goto B142 end else begin D.Step(139); goto B139 end;
  B139:
    D.Trap('TRAP 72');
    Exit;
  B142:
    v1 := D.Global(3);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(153); goto B153 end;
  B147:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Global(2)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Global(2)] := v4;
    begin D.Step(153); goto B153 end;
  B153:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(Int64(v2)+0)] := 2147483520;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B158, B164, B169, B175, B178, B183, B189;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      158: goto B158;
      164: goto B164;
      169: goto B169;
      175: goto B175;
      178: goto B178;
      183: goto B183;
      189: goto B189;
    else D.Trap('invalid continuation') end;
  B158:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Global(2)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(183); goto B183 end else begin D.Step(164); goto B164 end;
  B164:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 169;
    D.Invoke(D.Target(1),1);
    Exit;
  B169:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(178); goto B178 end else begin D.Step(175); goto B175 end;
  B175:
    D.Trap('TRAP 72');
    Exit;
  B178:
    v1 := D.Global(3);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(189); goto B189 end;
  B183:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Global(2)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Global(2)] := v4;
    begin D.Step(189); goto B189 end;
  B189:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(Int64(v2)+0)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(Int64(v4)+2)] := 123456789;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B202, B213, B214, B217, B223, B228;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      202: goto B202;
      213: goto B213;
      214: goto B214;
      217: goto B217;
      223: goto B223;
      228: goto B228;
    else D.Trap('invalid continuation') end;
  B202:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(214); goto B214 end else begin D.Step(213); goto B213 end;
  B213:
    D.ReturnFrame();
    Exit;
  B214:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(217); goto B217 end;
  B217:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(228); goto B228 end else begin D.Step(223); goto B223 end;
  B223:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(217); goto B217 end;
  B228:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Global(2)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v5)+0)] := 2147483520;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B238, B250, B251, B254, B260, B265;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      238: goto B238;
      250: goto B250;
      251: goto B251;
      254: goto B254;
      260: goto B260;
      265: goto B265;
    else D.Trap('invalid continuation') end;
  B238:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := Ord(v4 < 0);
    if v5=0 then begin D.Step(251); goto B251 end else begin D.Step(250); goto B250 end;
  B250:
    D.ReturnFrame();
    Exit;
  B251:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(254); goto B254 end;
  B254:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(265); goto B265 end else begin D.Step(260); goto B260 end;
  B260:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(254); goto B254 end;
  B265:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Global(2)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v5)+0)] := 2147483520;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B275, B279, B282;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      275: goto B275;
      279: goto B279;
      282: goto B282;
    else D.Trap('invalid continuation') end;
  B275:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.ResultWord(v3);
    PC := 279;
    D.Enter(15,D.Frame^);
    Exit;
  B279:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 282;
    D.Enter(18,D.Frame^);
    Exit;
  B282:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B283, B286;
  var v1, v2: LongInt;
  begin
    case PC of
      283: goto B283;
      286: goto B286;
    else D.Trap('invalid continuation') end;
  B283:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 286;
    D.Enter(15,D.Frame^);
    Exit;
  B286:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := 123456789;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B294, B306, B312, B317, B327, B330, B343, B351;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      294: goto B294;
      306: goto B306;
      312: goto B312;
      317: goto B317;
      327: goto B327;
      330: goto B330;
      343: goto B343;
      351: goto B351;
    else D.Trap('invalid continuation') end;
  B294:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v3 := D.Check(D.Frame^+6);
    D.ResultWord(v3);
    PC := 306;
    D.Enter(17,D.Frame^);
    Exit;
  B306:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    D.Words[D.Check(D.Frame^+8)] := 0;
    begin D.Step(312); goto B312 end;
  B312:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(351); goto B351 end else begin D.Step(317); goto B317 end;
  B317:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v2))];
    v5 := Ord(((v4 and $7fffffff)<=$7f800000) and True and (RealValue(v4)>RealValue(0)));
    v6 := Ord(((v4 and $7fffffff)<=$7f800000) and True and (RealValue(v4)<RealValue(0)));
    v7 := Ord(v5 <> v6);
    if v7=0 then begin D.Step(343); goto B343 end else begin D.Step(327); goto B327 end;
  B327:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 330;
    D.Enter(16,D.Frame^);
    Exit;
  B330:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    if (v6<0) or (v6>v7) then D.Trap('range');
    v8 := D.Words[D.Check(Int64(v5)+(v6))];
    D.Words[D.Check(Int64(v4)+2)] := v8;
    begin D.Step(343); goto B343 end;
  B343:
    v1 := D.Check(D.Frame^+7);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v2)],1);
    begin D.Step(312); goto B312 end;
  B351:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B353, B363, B369, B374, B377, B385;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      353: goto B353;
      363: goto B363;
      369: goto B369;
      374: goto B374;
      377: goto B377;
      385: goto B385;
    else D.Trap('invalid continuation') end;
  B353:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Check(D.Frame^+6);
    D.ResultWord(v3);
    PC := 363;
    D.Enter(17,D.Frame^);
    Exit;
  B363:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(((v1 and $7fffffff)<=$7f800000) and True and (RealValue(v1)>RealValue(0)));
    v3 := Ord(((v1 and $7fffffff)<=$7f800000) and True and (RealValue(v1)<RealValue(0)));
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.Step(385); goto B385 end else begin D.Step(369); goto B369 end;
  B369:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(385); goto B385 end else begin D.Step(374); goto B374 end;
  B374:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 377;
    D.Enter(16,D.Frame^);
    Exit;
  B377:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v5)+2)] := v6;
    begin D.Step(385); goto B385 end;
  B385:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B387, B398, B400, B410, B413, B425, B439, B444, B450, B453, B469, B472, B476;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      387: goto B387;
      398: goto B398;
      400: goto B400;
      410: goto B410;
      413: goto B413;
      425: goto B425;
      439: goto B439;
      444: goto B444;
      450: goto B450;
      453: goto B453;
      469: goto B469;
      472: goto B472;
      476: goto B476;
    else D.Trap('invalid continuation') end;
  B387:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.ResultWord(v4);
    PC := 398;
    D.Enter(15,D.Frame^);
    Exit;
  B398:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 400;
    D.Enter(15,D.Frame^);
    Exit;
  B400:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 123456789);
    if v3=0 then begin D.Step(425); goto B425 end else begin D.Step(410); goto B410 end;
  B410:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 413;
    D.Enter(18,D.Frame^);
    Exit;
  B413:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(Int64(v4)+2)] := -123456789;
    D.ReturnFrame();
    Exit;
  B425:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(Int64(v2)+2)] := -123456789;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    D.Words[D.Check(D.Frame^+7)] := v6;
    begin D.Step(439); goto B439 end;
  B439:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(469); goto B469 end else begin D.Step(444); goto B444 end;
  B444:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(453); goto B453 end else begin D.Step(450); goto B450 end;
  B450:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 453;
    D.Enter(16,D.Frame^);
    Exit;
  B453:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.Words[D.Check(Int64(v2)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(Int64(v6)+2)];
    D.Words[D.Check(Int64(v5)+2)] := v7;
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    D.Words[D.Check(D.Frame^+7)] := v9;
    begin D.Step(439); goto B439 end;
  B469:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 472;
    D.Enter(18,D.Frame^);
    Exit;
  B472:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 476;
    D.Enter(19,D.Frame^);
    Exit;
  B476:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B477, B485, B490, B492;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      477: goto B477;
      485: goto B485;
      490: goto B490;
      492: goto B492;
    else D.Trap('invalid continuation') end;
  B477:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v4);
    PC := 485;
    D.Enter(17,D.Frame^);
    Exit;
  B485:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 490;
    D.Enter(5,D.Frame^);
    Exit;
  B490:
    v1 := D.Argument();
    D.RestoreValues(v1);
    PC := 492;
    D.Enter(4,D.Frame^);
    Exit;
  B492:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B493, B507, B509, B513, B521, B526, B529, B531, B536, B541, B545, B550, B555, B559, B566, B574, B579, B589, B595, B598, B609, B613, B617;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      493: goto B493;
      507: goto B507;
      509: goto B509;
      513: goto B513;
      521: goto B521;
      526: goto B526;
      529: goto B529;
      531: goto B531;
      536: goto B536;
      541: goto B541;
      545: goto B545;
      550: goto B550;
      555: goto B555;
      559: goto B559;
      566: goto B566;
      574: goto B574;
      579: goto B579;
      589: goto B589;
      595: goto B595;
      598: goto B598;
      609: goto B609;
      613: goto B613;
      617: goto B617;
    else D.Trap('invalid continuation') end;
  B493:
    D.Reserve(10);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    PC := 507;
    D.Enter(15,D.Frame^);
    Exit;
  B507:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 509;
    D.Enter(15,D.Frame^);
    Exit;
  B509:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    PC := 513;
    D.Enter(17,D.Frame^);
    Exit;
  B513:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(D.Frame^+9)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+7)] := v5;
    begin D.Step(521); goto B521 end;
  B521:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 <> 2147483520);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(529); goto B529 end end else begin D.Step(526); goto B526 end;
  B526:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 <> 2147483520);
    D.ResultWord(v2);
    begin D.Step(529); goto B529 end;
  B529:
    v1 := D.Argument();
    if v1=0 then begin D.Step(609); goto B609 end else begin D.Step(531); goto B531 end;
  B531:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(541); goto B541 end else begin D.Step(536); goto B536 end;
  B536:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+11)] := v2;
    begin D.Step(545); goto B545 end;
  B541:
    v1 := LongInt(RorDWord(Cardinal(1),1 and 31));
    D.Words[D.Check(D.Frame^+11)] := v1;
    begin D.Step(545); goto B545 end;
  B545:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(555); goto B555 end else begin D.Step(550); goto B550 end;
  B550:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+12)] := v2;
    begin D.Step(559); goto B559 end;
  B555:
    v1 := LongInt(RorDWord(Cardinal(1),1 and 31));
    D.Words[D.Check(D.Frame^+12)] := v1;
    begin D.Step(559); goto B559 end;
  B559:
    D.Words[D.Check(D.Frame^+13)] := 0;
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(574); goto B574 end else begin D.Step(566); goto B566 end;
  B566:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(D.Frame^+13)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(D.Frame^+10)] := v5;
    begin D.Step(574); goto B574 end;
  B574:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(589); goto B589 end else begin D.Step(579); goto B579 end;
  B579:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := RealBits(RealValue(v1) + RealValue(v3));
    D.Words[D.Check(D.Frame^+13)] := v4;
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    D.Words[D.Check(D.Frame^+9)] := v6;
    v7 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(D.Frame^+10)] := v7;
    begin D.Step(589); goto B589 end;
  B589:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := Ord(((v1 and $7fffffff)<=$7f800000) and True and (RealValue(v1)>RealValue(0)));
    v3 := Ord(((v1 and $7fffffff)<=$7f800000) and True and (RealValue(v1)<RealValue(0)));
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.Step(521); goto B521 end else begin D.Step(595); goto B595 end;
  B595:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 598;
    D.Enter(16,D.Frame^);
    Exit;
  B598:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+13)];
    D.Words[D.Check(Int64(v4)+2)] := v5;
    begin D.Step(521); goto B521 end;
  B609:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 613;
    D.Enter(19,D.Frame^);
    Exit;
  B613:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 617;
    D.Enter(19,D.Frame^);
    Exit;
  B617:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B619, B633, B635, B639, B647, B652, B655, B657, B662, B667, B671, B676, B681, B685, B692, B700, B705, B715, B721, B724, B735, B739, B743;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      619: goto B619;
      633: goto B633;
      635: goto B635;
      639: goto B639;
      647: goto B647;
      652: goto B652;
      655: goto B655;
      657: goto B657;
      662: goto B662;
      667: goto B667;
      671: goto B671;
      676: goto B676;
      681: goto B681;
      685: goto B685;
      692: goto B692;
      700: goto B700;
      705: goto B705;
      715: goto B715;
      721: goto B721;
      724: goto B724;
      735: goto B735;
      739: goto B739;
      743: goto B743;
    else D.Trap('invalid continuation') end;
  B619:
    D.Reserve(10);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    PC := 633;
    D.Enter(15,D.Frame^);
    Exit;
  B633:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 635;
    D.Enter(15,D.Frame^);
    Exit;
  B635:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    PC := 639;
    D.Enter(17,D.Frame^);
    Exit;
  B639:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(D.Frame^+9)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+7)] := v5;
    begin D.Step(647); goto B647 end;
  B647:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 <> 2147483520);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(655); goto B655 end end else begin D.Step(652); goto B652 end;
  B652:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 <> 2147483520);
    D.ResultWord(v2);
    begin D.Step(655); goto B655 end;
  B655:
    v1 := D.Argument();
    if v1=0 then begin D.Step(735); goto B735 end else begin D.Step(657); goto B657 end;
  B657:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(667); goto B667 end else begin D.Step(662); goto B662 end;
  B662:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+11)] := v2;
    begin D.Step(671); goto B671 end;
  B667:
    v1 := LongInt(RorDWord(Cardinal(1),1 and 31));
    D.Words[D.Check(D.Frame^+11)] := v1;
    begin D.Step(671); goto B671 end;
  B671:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(681); goto B681 end else begin D.Step(676); goto B676 end;
  B676:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+12)] := v2;
    begin D.Step(685); goto B685 end;
  B681:
    v1 := LongInt(RorDWord(Cardinal(1),1 and 31));
    D.Words[D.Check(D.Frame^+12)] := v1;
    begin D.Step(685); goto B685 end;
  B685:
    D.Words[D.Check(D.Frame^+13)] := 0;
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(700); goto B700 end else begin D.Step(692); goto B692 end;
  B692:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(D.Frame^+13)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(D.Frame^+10)] := v5;
    begin D.Step(700); goto B700 end;
  B700:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(715); goto B715 end else begin D.Step(705); goto B705 end;
  B705:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := RealBits(RealValue(v1) - RealValue(v3));
    D.Words[D.Check(D.Frame^+13)] := v4;
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    D.Words[D.Check(D.Frame^+9)] := v6;
    v7 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(D.Frame^+10)] := v7;
    begin D.Step(715); goto B715 end;
  B715:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := Ord(((v1 and $7fffffff)<=$7f800000) and True and (RealValue(v1)>RealValue(0)));
    v3 := Ord(((v1 and $7fffffff)<=$7f800000) and True and (RealValue(v1)<RealValue(0)));
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.Step(647); goto B647 end else begin D.Step(721); goto B721 end;
  B721:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 724;
    D.Enter(16,D.Frame^);
    Exit;
  B724:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+13)];
    D.Words[D.Check(Int64(v4)+2)] := v5;
    begin D.Step(647); goto B647 end;
  B735:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 739;
    D.Enter(19,D.Frame^);
    Exit;
  B739:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 743;
    D.Enter(19,D.Frame^);
    Exit;
  B743:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B745, B759, B764, B769, B772, B794;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      745: goto B745;
      759: goto B759;
      764: goto B764;
      769: goto B769;
      772: goto B772;
      794: goto B794;
    else D.Trap('invalid continuation') end;
  B745:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v3 := D.Check(D.Frame^+6);
    D.ResultWord(v3);
    PC := 759;
    D.Enter(17,D.Frame^);
    Exit;
  B759:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(D.Frame^+8)] := v3;
    begin D.Step(764); goto B764 end;
  B764:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(794); goto B794 end else begin D.Step(769); goto B769 end;
  B769:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 772;
    D.Enter(16,D.Frame^);
    Exit;
  B772:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := LongInt(Int64(v4) + (v6));
    D.Words[D.Check(Int64(v2)+1)] := v7;
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := D.Words[D.Check(D.Frame^+8)];
    v10 := D.Words[D.Check(Int64(v9)+2)];
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := D.Words[D.Check(Int64(v11)+2)];
    v13 := RealBits(RealValue(v10) * RealValue(v12));
    D.Words[D.Check(Int64(v8)+2)] := v13;
    v14 := D.Words[D.Check(D.Frame^+8)];
    v15 := D.Words[D.Check(Int64(v14)+0)];
    D.Words[D.Check(D.Frame^+8)] := v15;
    begin D.Step(764); goto B764 end;
  B794:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B796, B806, B808, B812, B825, B831, B834, B843, B845, B847, B855, B866, B870;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      796: goto B796;
      806: goto B806;
      808: goto B808;
      812: goto B812;
      825: goto B825;
      831: goto B831;
      834: goto B834;
      843: goto B843;
      845: goto B845;
      847: goto B847;
      855: goto B855;
      866: goto B866;
      870: goto B870;
    else D.Trap('invalid continuation') end;
  B796:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    PC := 806;
    D.Enter(15,D.Frame^);
    Exit;
  B806:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 808;
    D.Enter(15,D.Frame^);
    Exit;
  B808:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    PC := 812;
    D.Enter(17,D.Frame^);
    Exit;
  B812:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+2)] := -123456789;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 <> 2147483520);
    if v4=0 then begin D.Step(855); goto B855 end else begin D.Step(825); goto B825 end;
  B825:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(855); goto B855 end else begin D.Step(831); goto B831 end;
  B831:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(834); goto B834 end;
  B834:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.SaveValues();
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 843;
    D.Enter(20,D.Frame^);
    Exit;
  B843:
    v1 := D.Argument();
    D.RestoreValues(v1);
    PC := 845;
    D.Enter(7,D.Frame^);
    Exit;
  B845:
    v1 := D.Argument();
    D.RestoreValues(v1);
    PC := 847;
    D.Enter(4,D.Frame^);
    Exit;
  B847:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(834); goto B834 end else begin D.Step(855); goto B855 end;
  B855:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+2)] := 123456789;
    v2 := D.Check(D.Frame^+5);
    D.ResultWord(v2);
    PC := 866;
    D.Enter(19,D.Frame^);
    Exit;
  B866:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 870;
    D.Enter(19,D.Frame^);
    Exit;
  B870:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B872, B882, B884, B890, B895, B898, B900, B906, B913, B919, B921, B925, B933, B937, B941;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      872: goto B872;
      882: goto B882;
      884: goto B884;
      890: goto B890;
      895: goto B895;
      898: goto B898;
      900: goto B900;
      906: goto B906;
      913: goto B913;
      919: goto B919;
      921: goto B921;
      925: goto B925;
      933: goto B933;
      937: goto B937;
      941: goto B941;
    else D.Trap('invalid continuation') end;
  B872:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    PC := 882;
    D.Enter(15,D.Frame^);
    Exit;
  B882:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 884;
    D.Enter(15,D.Frame^);
    Exit;
  B884:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(D.Frame^+8)] := v4;
    begin D.Step(890); goto B890 end;
  B890:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 2147483520);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(898); goto B898 end end else begin D.Step(895); goto B895 end;
  B895:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 = 2147483520);
    D.ResultWord(v2);
    begin D.Step(898); goto B898 end;
  B898:
    v1 := D.Argument();
    if v1=0 then begin D.Step(906); goto B906 end else begin D.Step(900); goto B900 end;
  B900:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := Ord(v1 = v2);
    D.Words[D.Check(D.Frame^+6)] := v3;
    begin D.Step(933); goto B933 end;
  B906:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := Ord(v2 <> v4);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(919); goto B919 end end else begin D.Step(913); goto B913 end;
  B913:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := Ord(((v2 and $7fffffff)<=$7f800000) and ((v4 and $7fffffff)<=$7f800000) and (RealValue(v2)>RealValue(v4)));
    v6 := Ord(((v2 and $7fffffff)<=$7f800000) and ((v4 and $7fffffff)<=$7f800000) and (RealValue(v2)<RealValue(v4)));
    v7 := Ord(v5 <> v6);
    D.ResultWord(v7);
    begin D.Step(919); goto B919 end;
  B919:
    v1 := D.Argument();
    if v1=0 then begin D.Step(925); goto B925 end else begin D.Step(921); goto B921 end;
  B921:
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(933); goto B933 end;
  B925:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(D.Frame^+8)] := v4;
    begin D.Step(890); goto B890 end;
  B933:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 937;
    D.Enter(19,D.Frame^);
    Exit;
  B937:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 941;
    D.Enter(19,D.Frame^);
    Exit;
  B941:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B943, B951, B959, B963, B965, B970, B983, B987, B990, B995, B1004, B1009, B1013;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      943: goto B943;
      951: goto B951;
      959: goto B959;
      963: goto B963;
      965: goto B965;
      970: goto B970;
      983: goto B983;
      987: goto B987;
      990: goto B990;
      995: goto B995;
      1004: goto B1004;
      1009: goto B1009;
      1013: goto B1013;
    else D.Trap('invalid continuation') end;
  B943:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    PC := 951;
    D.Enter(15,D.Frame^);
    Exit;
  B951:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(965); goto B965 end else begin D.Step(959); goto B959 end;
  B959:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 963;
    D.Enter(19,D.Frame^);
    Exit;
  B963:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B965:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    D.Words[D.Check(D.Frame^+8)] := 0;
    begin D.Step(970); goto B970 end;
  B970:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := RealBits(RealValue(v1) + RealValue(v3));
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    D.Words[D.Check(D.Frame^+9)] := v6;
    v7 := Ord(v6 = 2147483520);
    if v7=0 then begin D.Step(987); goto B987 end else begin D.Step(983); goto B983 end;
  B983:
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(990); goto B990 end;
  B987:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(990); goto B990 end;
  B990:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(1004); goto B1004 end else begin D.Step(995); goto B995 end;
  B995:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := RealBits(RealValue(v1) * RealValue(v2));
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Check(D.Frame^+6);
    Dec(D.Words[D.Check(v4)],1);
    begin D.Step(990); goto B990 end;
  B1004:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(970); goto B970 end else begin D.Step(1009); goto B1009 end;
  B1009:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 1013;
    D.Enter(19,D.Frame^);
    Exit;
  B1013:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B1015, B1020, B1026, B1031, B1035, B1039;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1015: goto B1015;
      1020: goto B1020;
      1026: goto B1026;
      1031: goto B1031;
      1035: goto B1035;
      1039: goto B1039;
    else D.Trap('invalid continuation') end;
  B1015:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 1020;
    D.Enter(15,D.Frame^);
    Exit;
  B1020:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(1031); goto B1031 end else begin D.Step(1026); goto B1026 end;
  B1026:
    v1 := -(1);
    D.Words[D.Check(D.Frame^+5)] := v1;
    begin D.Step(1035); goto B1035 end;
  B1031:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    begin D.Step(1035); goto B1035 end;
  B1035:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 1039;
    D.Enter(19,D.Frame^);
    Exit;
  B1039:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B1041, B1049, B1052, B1057, B1063, B1068, B1073, B1077, B1079, B1083, B1086, B1090;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1041: goto B1041;
      1049: goto B1049;
      1052: goto B1052;
      1057: goto B1057;
      1063: goto B1063;
      1068: goto B1068;
      1073: goto B1073;
      1077: goto B1077;
      1079: goto B1079;
      1083: goto B1083;
      1086: goto B1086;
      1090: goto B1090;
    else D.Trap('invalid continuation') end;
  B1041:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    PC := 1049;
    D.Enter(15,D.Frame^);
    Exit;
  B1049:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(1052); goto B1052 end;
  B1052:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1068); goto B1068 end else begin D.Step(1057); goto B1057 end;
  B1057:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := Ord(v1 < v3);
    if v4=0 then begin D.Step(1068); goto B1068 end else begin D.Step(1063); goto B1063 end;
  B1063:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(1052); goto B1052 end;
  B1068:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 2147483520);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1077); goto B1077 end end else begin D.Step(1073); goto B1073 end;
  B1073:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := Ord(v1 <> v3);
    D.ResultWord(v4);
    begin D.Step(1077); goto B1077 end;
  B1077:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1083); goto B1083 end else begin D.Step(1079); goto B1079 end;
  B1079:
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(1086); goto B1086 end;
  B1083:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(1086); goto B1086 end;
  B1086:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 1090;
    D.Enter(19,D.Frame^);
    Exit;
  B1090:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine22;
  label B1092, B1107, B1110, B1112, B1140, B1142, B1146, B1155, B1161, B1168, B1177, B1204, B1206;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      1092: goto B1092;
      1107: goto B1107;
      1110: goto B1110;
      1112: goto B1112;
      1140: goto B1140;
      1142: goto B1142;
      1146: goto B1146;
      1155: goto B1155;
      1161: goto B1161;
      1168: goto B1168;
      1177: goto B1177;
      1204: goto B1204;
      1206: goto B1206;
    else D.Trap('invalid continuation') end;
  B1092:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := RealBits(Abs(RealValue(v3)));
    v5 := Ord(((v4 and $7fffffff)<=$7f800000) and True and (RealValue(v4)>RealValue(1065353216)));
    v6 := Ord(((v4 and $7fffffff)<=$7f800000) and True and (RealValue(v4)<RealValue(1065353216)));
    v7 := Ord(v5 <> v6);
    if v7<>0 then begin D.ResultWord(1); begin D.Step(1110); goto B1110 end end else begin D.Step(1107); goto B1107 end;
  B1107:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2=0);
    D.ResultWord(v3);
    begin D.Step(1110); goto B1110 end;
  B1110:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1142); goto B1142 end else begin D.Step(1112); goto B1112 end;
  B1112:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    D.Words[D.Check(Int64(v2)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    D.Words[D.Check(Int64(v2)+0)] := v6;
    v7 := D.Pool()+2;
    D.ResultWord(v7);
    D.ResultWord(2);
    D.SaveValues();
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Check(Int64(v9)+2)];
    v11 := RealBits(Abs(RealValue(v10)));
    D.Words[D.Check(Int64(v8)+0)] := v11;
    D.RestoreValues(v8);
    D.ResultWord(0);
    PC := 1140;
    D.Invoke(D.Target(3),2);
    Exit;
  B1140:
    D.Release(3);
    begin D.Step(1142); goto B1142 end;
  B1142:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    if v2=0 then begin D.Step(1155); goto B1155 end else begin D.Step(1146); goto B1146 end;
  B1146:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+6)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v6);
    PC := 1155;
    D.Invoke(D.Target(2),6);
    Exit;
  B1155:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 > 1);
    if v3=0 then begin D.Step(1206); goto B1206 end else begin D.Step(1161); goto B1161 end;
  B1161:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 <> 32);
    if v3=0 then begin D.Step(1177); goto B1177 end else begin D.Step(1168); goto B1168 end;
  B1168:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v6);
    PC := 1177;
    D.Invoke(D.Target(2),6);
    Exit;
  B1177:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    D.Words[D.Check(Int64(v2)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    D.Words[D.Check(Int64(v2)+0)] := v6;
    v7 := D.Pool()+3;
    D.ResultWord(v7);
    D.ResultWord(2);
    D.SaveValues();
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Check(Int64(v9)+1)];
    D.Words[D.Check(Int64(v8)+0)] := v10;
    D.RestoreValues(v8);
    D.ResultWord(0);
    PC := 1204;
    D.Invoke(D.Target(3),2);
    Exit;
  B1204:
    D.Release(3);
    begin D.Step(1206); goto B1206 end;
  B1206:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B1207, B1212, B1220, B1227, B1229, B1236, B1243, B1248, B1251, B1259, B1266, B1273, B1275, B1282, B1284, B1288;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1207: goto B1207;
      1212: goto B1212;
      1220: goto B1220;
      1227: goto B1227;
      1229: goto B1229;
      1236: goto B1236;
      1243: goto B1243;
      1248: goto B1248;
      1251: goto B1251;
      1259: goto B1259;
      1266: goto B1266;
      1273: goto B1273;
      1275: goto B1275;
      1282: goto B1282;
      1284: goto B1284;
      1288: goto B1288;
    else D.Trap('invalid continuation') end;
  B1207:
    D.SaveValues();
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1212;
    D.Enter(15,D.Frame^);
    Exit;
  B1212:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(1229); goto B1229 end else begin D.Step(1220); goto B1220 end;
  B1220:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(48);
    PC := 1227;
    D.Invoke(D.Target(2),6);
    Exit;
  B1227:
    begin D.Step(1243); goto B1243 end;
  B1229:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(((v2 and $7fffffff)<=$7f800000) and True and (RealValue(v2)>RealValue(0)));
    v4 := Ord(((v2 and $7fffffff)<=$7f800000) and True and (RealValue(v2)<RealValue(0)));
    v5 := Ord(v3 < v4);
    if v5=0 then begin D.Step(1243); goto B1243 end else begin D.Step(1236); goto B1236 end;
  B1236:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(45);
    PC := 1243;
    D.Invoke(D.Target(2),6);
    Exit;
  B1243:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1284); goto B1284 end else begin D.Step(1248); goto B1248 end;
  B1248:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 1251;
    D.Enter(22,D.Frame^);
    Exit;
  B1251:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(1243); goto B1243 end else begin D.Step(1259); goto B1259 end;
  B1259:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(((v2 and $7fffffff)<=$7f800000) and True and (RealValue(v2)>RealValue(0)));
    v4 := Ord(((v2 and $7fffffff)<=$7f800000) and True and (RealValue(v2)<RealValue(0)));
    v5 := Ord(v3 > v4);
    if v5=0 then begin D.Step(1275); goto B1275 end else begin D.Step(1266); goto B1266 end;
  B1266:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(43);
    PC := 1273;
    D.Invoke(D.Target(2),6);
    Exit;
  B1273:
    begin D.Step(1243); goto B1243 end;
  B1275:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(45);
    PC := 1282;
    D.Invoke(D.Target(2),6);
    Exit;
  B1282:
    begin D.Step(1243); goto B1243 end;
  B1284:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 1288;
    D.Enter(19,D.Frame^);
    Exit;
  B1288:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine23;
  label B1289, B1300, B1305, B1312, B1324, B1339, B1348, B1353, B1359, B1370, B1384, B1397, B1402, B1410, B1415;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      1289: goto B1289;
      1300: goto B1300;
      1305: goto B1305;
      1312: goto B1312;
      1324: goto B1324;
      1339: goto B1339;
      1348: goto B1348;
      1353: goto B1353;
      1359: goto B1359;
      1370: goto B1370;
      1384: goto B1384;
      1397: goto B1397;
      1402: goto B1402;
      1410: goto B1410;
      1415: goto B1415;
    else D.Trap('invalid continuation') end;
  B1289:
    D.SaveValues();
    D.Reserve(4);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := v2 div 4+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+7)] := v4;
    D.CopyWords(v4,v1,v3);
    D.Words[D.Check(D.Frame^+8)] := 0;
    D.Words[D.Check(D.Frame^+9)] := 0;
    begin D.Step(1300); goto B1300 end;
  B1300:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(1415); goto B1415 end else begin D.Step(1305); goto B1305 end;
  B1305:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    if v4=0 then begin D.Step(1415); goto B1415 end else begin D.Step(1312); goto B1312 end;
  B1312:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    D.Words[D.Check(D.Frame^+12)] := v4;
    v5 := Ord(v4 = 37);
    if v5=0 then begin D.Step(1402); goto B1402 end else begin D.Step(1324); goto B1324 end;
  B1324:
    v1 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v2,v3)];
    D.Words[D.Check(D.Frame^+12)] := v5;
    v6 := Ord(v5 = 37);
    if v6=0 then begin D.Step(1353); goto B1353 end else begin D.Step(1339); goto B1339 end;
  B1339:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^-2)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(37);
    PC := 1348;
    D.Invoke(D.Target(2),6);
    Exit;
  B1348:
    v1 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(1300); goto B1300 end;
  B1353:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 = 112);
    if v2=0 then begin D.Step(1370); goto B1370 end else begin D.Step(1359); goto B1359 end;
  B1359:
    D.Words[D.Check(D.Frame^+10)] := 120;
    D.Words[D.Check(D.Frame^+11)] := 94;
    v1 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(1384); goto B1384 end;
  B1370:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := LongInt(Int64(v3) + (1));
    v5 := D.Words[D.Check(D.Frame^+6)];
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v2,v4)];
    D.Words[D.Check(D.Frame^+10)] := v6;
    v7 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v7)],3);
    begin D.Step(1384); goto B1384 end;
  B1384:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^-2)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    if (v6<0) or (v6>v7) then D.Trap('range');
    v8 := D.Words[D.Check(Int64(v5)+(v6))];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v8);
    PC := 1397;
    D.Enter(21,D.Frame^);
    Exit;
  B1397:
    v1 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(1300); goto B1300 end;
  B1402:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^-2)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1410;
    D.Invoke(D.Target(2),6);
    Exit;
  B1410:
    v1 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(1300); goto B1300 end;
  B1415:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine24;
  label B1416, B1429;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1416: goto B1416;
      1429: goto B1429;
    else D.Trap('invalid continuation') end;
  B1416:
    v1 := D.Pool()+4;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(3)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(18);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1429;
    D.Invoke(D.Target(5),1);
    Exit;
  B1429:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B1432, B1444;
  var v1: LongInt;
  begin
    case PC of
      1432: goto B1432;
      1444: goto B1444;
    else D.Trap('invalid continuation') end;
  B1432:
    D.Words[D.Global(2)] := 2147483520;
    D.Words[D.Global(2)] := 2147483520;
    D.Words[D.Global(3)] := 0;
    v1 := D.Token(0,24);
    D.ResultWord(v1);
    PC := 1444;
    D.Invoke(D.Target(4),1);
    Exit;
  B1444:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    100..121: Routine15;
    122..153: Routine16;
    158..189: Routine17;
    202..228: Routine18;
    238..265: Routine19;
    275..282: Routine2;
    283..286: Routine3;
    294..351: Routine5;
    353..385: Routine6;
    387..476: Routine4;
    477..492: Routine1;
    493..617: Routine7;
    619..743: Routine8;
    745..794: Routine20;
    796..870: Routine9;
    872..941: Routine10;
    943..1013: Routine11;
    1015..1039: Routine12;
    1041..1090: Routine13;
    1092..1206: Routine22;
    1207..1288: Routine21;
    1289..1415: Routine23;
    1416..1429: Routine24;
    1432..1444: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

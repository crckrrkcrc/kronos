unit ExAot299_adaType;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from ada/adaType.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init299(var Image: TCodeModule);
procedure Run299(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init299(var Image: TCodeModule);
  const DataBytes: array[0..563] of Byte = (
    97,100,97,84,121,112,101,0,212,201,208,217,32,206,197,32,211,207,215,205,197,211,212,201,205,217,0,0,196,207,204,214,
    197,206,32,194,217,212,216,32,207,199,210,193,206,201,222,197,206,206,217,202,32,212,201,208,0,0,0,0,196,207,204,214,
    197,206,32,194,217,212,216,32,205,193,211,211,201,215,0,0,196,207,204,214,197,206,32,194,217,212,216,32,193,199,210,197,
    199,193,212,32,205,193,211,211,201,215,193,0,206,197,32,211,207,215,208,193,196,193,197,212,32,203,207,204,201,222,197,211,
    212,215,207,32,203,207,205,208,207,206,197,206,212,0,0,0,212,201,208,217,32,206,197,32,207,196,206,207,218,206,193,222,
    206,217,0,0,212,201,208,217,32,206,197,32,207,196,206,207,218,206,193,222,206,217,0,0,196,207,204,214,197,206,32,194,
    217,212,216,32,205,193,211,211,201,215,0,0,206,197,208,210,193,215,201,204,216,206,207,197,32,222,201,204,207,32,201,206,
    196,197,203,211,207,215,0,0,212,201,208,217,32,206,197,32,207,196,206,207,218,206,193,222,206,217,0,0,196,207,204,214,
    197,206,32,194,217,212,216,32,213,203,193,218,193,212,197,204,216,0,0,0,196,207,204,214,206,193,32,194,217,212,216,32,
    218,193,208,201,211,216,32,201,204,201,32,213,203,193,218,193,212,197,204,216,32,206,193,32,218,193,208,201,211,216,0,0,
    206,197,212,32,212,193,203,207,199,207,32,208,207,204,209,0,212,201,208,217,32,206,197,32,211,207,215,205,197,211,212,201,
    205,217,0,0,212,201,208,217,32,206,197,32,207,196,206,207,218,206,193,222,206,217,0,0,12,3,0,0,234,2,0,0,
    60,5,0,0,251,2,0,0,60,5,0,0,60,5,0,0,60,5,0,0,14,3,0,0,212,201,208,217,32,206,197,32,
    207,196,206,207,218,206,193,222,206,217,0,0,212,201,208,217,32,206,197,32,207,196,206,207,218,206,193,222,206,217,0,0,
    212,201,208,217,32,206,197,32,207,196,206,207,218,206,193,222,206,217,0,0,2,6,0,0,102,5,0,0,2,6,0,0,
    2,6,0,0,87,5,0,0,2,6,0,0,117,5,0,0,206,197,207,196,206,207,218,206,193,222,206,207,211,212,216,32,
    212,201,208,207,215,0,0,0,100,6,0,0,3,6,0,0,18,6,0,0,206,2,0,0,58,0,0,0,44,0,0,0,
    178,0,0,0,35,1,0,0,129,1,0,0,193,1,0,0,62,5,0,0);

  begin with Image do begin
    Name := 'adaType'; Path := Name+'.pas';
    Pool := 130; Procs := 11; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 8; SetLength(Imports,4);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 7;
    Imports[1].Target := 546;
    Imports[2].Target := 716;
    Imports[3].Target := 547;
  end end;

procedure Run299(var PC: Integer; const D: TDirectContext);
  procedure Routine5;
  label B44, B57;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      44: goto B44;
      57: goto B57;
    else D.Trap('invalid continuation') end;
  B44:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Pool()+2;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(18);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 57;
    D.Invoke(D.Target(2),3);
    Exit;
  B57:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B58, B68, B71, B73, B74, B75, B81, B84, B90, B93, B98, B99, B106, B107, B121, B127, B131, B133, B135, B136, B141, B146, B150, B152, B154, B155, B161, B167, B171, B173, B175, B176, B177;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      58: goto B58;
      68: goto B68;
      71: goto B71;
      73: goto B73;
      74: goto B74;
      75: goto B75;
      81: goto B81;
      84: goto B84;
      90: goto B90;
      93: goto B93;
      98: goto B98;
      99: goto B99;
      106: goto B106;
      107: goto B107;
      121: goto B121;
      127: goto B127;
      131: goto B131;
      133: goto B133;
      135: goto B135;
      136: goto B136;
      141: goto B141;
      146: goto B146;
      150: goto B150;
      152: goto B152;
      154: goto B154;
      155: goto B155;
      161: goto B161;
      167: goto B167;
      171: goto B171;
      173: goto B173;
      175: goto B175;
      176: goto B176;
      177: goto B177;
    else D.Trap('invalid continuation') end;
  B58:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := Ord(v4 = 2147483520);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(71); goto B71 end end else begin D.Step(68); goto B68 end;
  B68:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 2147483520);
    D.ResultWord(v2);
    begin D.Step(71); goto B71 end;
  B71:
    v1 := D.Argument();
    if v1=0 then begin D.Step(75); goto B75 end else begin D.Step(73); goto B73 end;
  B73:
    PC := 74;
    D.Enter(5,D.Frame^);
    Exit;
  B74:
    D.ReturnFrame();
    Exit;
  B75:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 <> 8);
    if v3=0 then begin D.Step(84); goto B84 end else begin D.Step(81); goto B81 end;
  B81:
    D.Trap('TRAP 72');
    Exit;
  B84:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 <> 8);
    if v3=0 then begin D.Step(93); goto B93 end else begin D.Step(90); goto B90 end;
  B90:
    D.Trap('TRAP 72');
    Exit;
  B93:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(99); goto B99 end else begin D.Step(98); goto B98 end;
  B98:
    D.ReturnFrame();
    Exit;
  B99:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := Ord(v2 = v4);
    if v5=0 then begin D.Step(107); goto B107 end else begin D.Step(106); goto B106 end;
  B106:
    D.ReturnFrame();
    Exit;
  B107:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+7)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    D.Words[D.Check(D.Frame^+5)] := v6;
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(Int64(v7)+6)];
    v9 := Ord(v8 = 1);
    if v9=0 then begin D.Step(136); goto B136 end else begin D.Step(121); goto B121 end;
  B121:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(136); goto B136 end else begin D.Step(127); goto B127 end;
  B127:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    if v2<>0 then begin D.ResultWord(1); begin D.Step(133); goto B133 end end else begin D.Step(131); goto B131 end;
  B131:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    D.ResultWord(v2);
    begin D.Step(133); goto B133 end;
  B133:
    v1 := D.Argument();
    if v1=0 then begin D.Step(136); goto B136 end else begin D.Step(135); goto B135 end;
  B135:
    D.ReturnFrame();
    Exit;
  B136:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(155); goto B155 end else begin D.Step(141); goto B141 end;
  B141:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(155); goto B155 end else begin D.Step(146); goto B146 end;
  B146:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    if v2<>0 then begin D.ResultWord(1); begin D.Step(152); goto B152 end end else begin D.Step(150); goto B150 end;
  B150:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    D.ResultWord(v2);
    begin D.Step(152); goto B152 end;
  B152:
    v1 := D.Argument();
    if v1=0 then begin D.Step(155); goto B155 end else begin D.Step(154); goto B154 end;
  B154:
    D.ReturnFrame();
    Exit;
  B155:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 = 5);
    if v3=0 then begin D.Step(176); goto B176 end else begin D.Step(161); goto B161 end;
  B161:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 = 5);
    if v3=0 then begin D.Step(176); goto B176 end else begin D.Step(167); goto B167 end;
  B167:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    if v2<>0 then begin D.ResultWord(1); begin D.Step(173); goto B173 end end else begin D.Step(171); goto B171 end;
  B171:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    D.ResultWord(v2);
    begin D.Step(173); goto B173 end;
  B173:
    v1 := D.Argument();
    if v1=0 then begin D.Step(176); goto B176 end else begin D.Step(175); goto B175 end;
  B175:
    D.ReturnFrame();
    Exit;
  B176:
    PC := 177;
    D.Enter(5,D.Frame^);
    Exit;
  B177:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B178, B187, B190, B192, B194, B200, B203, B209, B212, B215, B217, B219, B226, B228, B237, B239, B253, B259, B263, B265, B267, B269, B274, B279, B283, B285, B287, B289;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      178: goto B178;
      187: goto B187;
      190: goto B190;
      192: goto B192;
      194: goto B194;
      200: goto B200;
      203: goto B203;
      209: goto B209;
      212: goto B212;
      215: goto B215;
      217: goto B217;
      219: goto B219;
      226: goto B226;
      228: goto B228;
      237: goto B237;
      239: goto B239;
      253: goto B253;
      259: goto B259;
      263: goto B263;
      265: goto B265;
      267: goto B267;
      269: goto B269;
      274: goto B274;
      279: goto B279;
      283: goto B283;
      285: goto B285;
      287: goto B287;
      289: goto B289;
    else D.Trap('invalid continuation') end;
  B178:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v3 = 2147483520);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(190); goto B190 end end else begin D.Step(187); goto B187 end;
  B187:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 2147483520);
    D.ResultWord(v2);
    begin D.Step(190); goto B190 end;
  B190:
    v1 := D.Argument();
    if v1=0 then begin D.Step(194); goto B194 end else begin D.Step(192); goto B192 end;
  B192:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B194:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 <> 8);
    if v3=0 then begin D.Step(203); goto B203 end else begin D.Step(200); goto B200 end;
  B200:
    D.Trap('TRAP 72');
    Exit;
  B203:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 <> 8);
    if v3=0 then begin D.Step(212); goto B212 end else begin D.Step(209); goto B209 end;
  B209:
    D.Trap('TRAP 72');
    Exit;
  B212:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 = v2);
    D.ResultWord(v3);
    begin D.Step(215); goto B215 end;
  B215:
    v1 := D.Argument();
    if v1=0 then begin D.Step(219); goto B219 end else begin D.Step(217); goto B217 end;
  B217:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B219:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := Ord(v2 = v4);
    if v5=0 then begin D.Step(228); goto B228 end else begin D.Step(226); goto B226 end;
  B226:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B228:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+7)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := Ord(v3 = v6);
    if v7=0 then begin D.Step(239); goto B239 end else begin D.Step(237); goto B237 end;
  B237:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B239:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+7)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    D.Words[D.Check(D.Frame^+4)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(Int64(v7)+6)];
    v9 := Ord(v8 = 1);
    if v9=0 then begin D.Step(269); goto B269 end else begin D.Step(253); goto B253 end;
  B253:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(269); goto B269 end else begin D.Step(259); goto B259 end;
  B259:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    if v2<>0 then begin D.ResultWord(1); begin D.Step(265); goto B265 end end else begin D.Step(263); goto B263 end;
  B263:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    D.ResultWord(v2);
    begin D.Step(265); goto B265 end;
  B265:
    v1 := D.Argument();
    if v1=0 then begin D.Step(269); goto B269 end else begin D.Step(267); goto B267 end;
  B267:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B269:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(289); goto B289 end else begin D.Step(274); goto B274 end;
  B274:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(289); goto B289 end else begin D.Step(279); goto B279 end;
  B279:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    if v2<>0 then begin D.ResultWord(1); begin D.Step(285); goto B285 end end else begin D.Step(283); goto B283 end;
  B283:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    D.ResultWord(v2);
    begin D.Step(285); goto B285 end;
  B285:
    v1 := D.Argument();
    if v1=0 then begin D.Step(289); goto B289 end else begin D.Step(287); goto B287 end;
  B287:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B289:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B291, B297, B299, B305, B308, B314, B321, B326, B328, B330, B340, B346, B353, B360, B368, B374, B376, B378, B383;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      291: goto B291;
      297: goto B297;
      299: goto B299;
      305: goto B305;
      308: goto B308;
      314: goto B314;
      321: goto B321;
      326: goto B326;
      328: goto B328;
      330: goto B330;
      340: goto B340;
      346: goto B346;
      353: goto B353;
      360: goto B360;
      368: goto B368;
      374: goto B374;
      376: goto B376;
      378: goto B378;
      383: goto B383;
    else D.Trap('invalid continuation') end;
  B291:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(299); goto B299 end else begin D.Step(297); goto B297 end;
  B297:
    D.ResultWord(2147483520);
    D.ReturnFrame();
    Exit;
  B299:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 <> 8);
    if v3=0 then begin D.Step(308); goto B308 end else begin D.Step(305); goto B305 end;
  B305:
    D.Trap('TRAP 72');
    Exit;
  B308:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(326); goto B326 end end else begin D.Step(314); goto B314 end;
  B314:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := Ord(v3 <> 7);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(326); goto B326 end end else begin D.Step(321); goto B321 end;
  B321:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := Ord(v3 = 2147483520);
    D.ResultWord(v4);
    begin D.Step(326); goto B326 end;
  B326:
    v1 := D.Argument();
    if v1=0 then begin D.Step(330); goto B330 end else begin D.Step(328); goto B328 end;
  B328:
    D.ResultWord(2147483520);
    D.ReturnFrame();
    Exit;
  B330:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    D.Words[D.Check(D.Frame^+4)] := v3;
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := Ord(v4 = 5);
    if v5=0 then begin D.Step(383); goto B383 end else begin D.Step(340); goto B340 end;
  B340:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(374); goto B374 end end else begin D.Step(346); goto B346 end;
  B346:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := Ord(v3 <> 8);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(374); goto B374 end end else begin D.Step(353); goto B353 end;
  B353:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := Ord(v3 = 2147483520);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(374); goto B374 end end else begin D.Step(360); goto B360 end;
  B360:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := Ord(v4 <> 7);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(374); goto B374 end end else begin D.Step(368); goto B368 end;
  B368:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := Ord(v4 = 2147483520);
    D.ResultWord(v5);
    begin D.Step(374); goto B374 end;
  B374:
    v1 := D.Argument();
    if v1=0 then begin D.Step(378); goto B378 end else begin D.Step(376); goto B376 end;
  B376:
    D.ResultWord(2147483520);
    D.ReturnFrame();
    Exit;
  B378:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    D.Words[D.Check(D.Frame^+4)] := v4;
    begin D.Step(383); goto B383 end;
  B383:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B385, B401, B414, B426, B438, B439, B448;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      385: goto B385;
      401: goto B401;
      414: goto B414;
      426: goto B426;
      438: goto B438;
      439: goto B439;
      448: goto B448;
    else D.Trap('invalid continuation') end;
  B385:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.Words[D.Check(Int64(v4)+7)];
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := D.Words[D.Check(Int64(v5)+6)];
    v7 := Ord(v6 = 3);
    if v7=0 then begin D.Step(448); goto B448 end else begin D.Step(401); goto B401 end;
  B401:
    D.Words[D.Check(D.Frame^+7)] := 0;
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+40)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(448); goto B448 end else begin D.Step(414); goto B414 end;
  B414:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (10));
    v3 := D.Words[D.Check(D.Frame^+7)];
    if (v3<0) or (v3>31) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    v5 := Ord(v4 = 2147483520);
    if v5=0 then begin D.Step(439); goto B439 end else begin D.Step(426); goto B426 end;
  B426:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+7;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(28);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 438;
    D.Invoke(D.Target(2),3);
    Exit;
  B438:
    D.ReturnFrame();
    Exit;
  B439:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(414); goto B414 end else begin D.Step(448); goto B448 end;
  B448:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B449, B463, B466, B471, B474, B482, B495, B496, B502, B506, B508, B521, B522, B562, B564, B573, B586, B587, B597, B606, B619, B628, B629, B639, B642, B653, B665, B668, B682, B688, B701, B703, B708, B717;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20: LongInt;
  begin
    case PC of
      449: goto B449;
      463: goto B463;
      466: goto B466;
      471: goto B471;
      474: goto B474;
      482: goto B482;
      495: goto B495;
      496: goto B496;
      502: goto B502;
      506: goto B506;
      508: goto B508;
      521: goto B521;
      522: goto B522;
      562: goto B562;
      564: goto B564;
      573: goto B573;
      586: goto B586;
      587: goto B587;
      597: goto B597;
      606: goto B606;
      619: goto B619;
      628: goto B628;
      629: goto B629;
      639: goto B639;
      642: goto B642;
      653: goto B653;
      665: goto B665;
      668: goto B668;
      682: goto B682;
      688: goto B688;
      701: goto B701;
      703: goto B703;
      708: goto B708;
      717: goto B717;
    else D.Trap('invalid continuation') end;
  B449:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := Ord(v4 = 2147483520);
    if v5=0 then begin D.Step(466); goto B466 end else begin D.Step(463); goto B463 end;
  B463:
    D.Trap('TRAP 72');
    Exit;
  B466:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(474); goto B474 end else begin D.Step(471); goto B471 end;
  B471:
    D.Trap('TRAP 72');
    Exit;
  B474:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := Ord(v4 <> 3);
    if v5=0 then begin D.Step(496); goto B496 end else begin D.Step(482); goto B482 end;
  B482:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Pool()+15;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(18);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 495;
    D.Invoke(D.Target(2),3);
    Exit;
  B495:
    D.ReturnFrame();
    Exit;
  B496:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 <> 15);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(506); goto B506 end end else begin D.Step(502); goto B502 end;
  B502:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := Ord(v2 <> 7);
    D.ResultWord(v3);
    begin D.Step(506); goto B506 end;
  B506:
    v1 := D.Argument();
    if v1=0 then begin D.Step(522); goto B522 end else begin D.Step(508); goto B508 end;
  B508:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Pool()+20;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(27);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 521;
    D.Invoke(D.Target(2),3);
    Exit;
  B521:
    D.ReturnFrame();
    Exit;
  B522:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (8));
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+41)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := LongInt(Int64(v6) + (10));
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := LongInt(Int64(v8) + (1));
    if (v9<0) or (v9>31) then D.Trap('range');
    v10 := D.Words[D.Check(Int64(v7)+(v9))];
    v11 := D.Words[D.Check(Int64(v10)+9)];
    v12 := D.Words[D.Check(D.Frame^+5)];
    v13 := LongInt(Int64(v12) + (10));
    v14 := D.Words[D.Check(D.Frame^+4)];
    v15 := LongInt(Int64(v14) + (1));
    if (v15<0) or (v15>31) then D.Trap('range');
    v16 := D.Words[D.Check(Int64(v13)+(v15))];
    v17 := D.Words[D.Check(Int64(v16)+8)];
    v18 := LongInt(Int64(v11) - (v17));
    v19 := LongInt(Int64(v18) + (1));
    D.Words[D.Check(D.Frame^+10)] := v19;
    v20 := Ord(v19 < 0);
    if v20=0 then begin D.Step(564); goto B564 end else begin D.Step(562); goto B562 end;
  B562:
    D.Words[D.Check(D.Frame^+10)] := 0;
    begin D.Step(564); goto B564 end;
  B564:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+40)];
    v4 := LongInt(Int64(v3) - (1));
    v5 := Ord(v1 <> v4);
    if v5=0 then begin D.Step(587); goto B587 end else begin D.Step(573); goto B573 end;
  B573:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Pool()+27;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(33);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 586;
    D.Invoke(D.Target(2),3);
    Exit;
  B586:
    D.ReturnFrame();
    Exit;
  B587:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+9)];
    v5 := LongInt(Int64(v4) - (1));
    v6 := Ord(v2 < v5);
    if v6=0 then begin D.Step(629); goto B629 end else begin D.Step(597); goto B597 end;
  B597:
    D.Words[D.Check(D.Frame^+9)] := 1;
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := Ord(v1 >= 1);
    if v2=0 then begin D.Step(717); goto B717 end else begin D.Step(606); goto B606 end;
  B606:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (8));
    v3 := D.Words[D.Check(D.Frame^+9)];
    if (v3<0) or (v3>31) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := LongInt(Int64(v6) + (1));
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v7);
    PC := 619;
    D.Enter(9,D.Frame^);
    Exit;
  B619:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(606); goto B606 end else begin D.Step(628); goto B628 end;
  B628:
    D.ReturnFrame();
    Exit;
  B629:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := Ord(v5 = 2147483520);
    if v6=0 then begin D.Step(642); goto B642 end else begin D.Step(639); goto B639 end;
  B639:
    D.Trap('TRAP 72');
    Exit;
  B642:
    D.Words[D.Check(D.Frame^+9)] := 0;
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(717); goto B717 end else begin D.Step(653); goto B653 end;
  B653:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (8));
    v3 := D.Words[D.Check(D.Frame^+9)];
    if (v3<0) or (v3>31) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    v5 := Ord(v4 = 2147483520);
    if v5=0 then begin D.Step(668); goto B668 end else begin D.Step(665); goto B665 end;
  B665:
    D.Trap('TRAP 72');
    Exit;
  B668:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (8));
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := LongInt(Int64(v3) + (1));
    if (v4<0) or (v4>31) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v2)+(v4))];
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(Int64(v7)+5)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v8);
    PC := 682;
    D.Enter(3,D.Frame^);
    Exit;
  B682:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(703); goto B703 end else begin D.Step(688); goto B688 end;
  B688:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Pool()+36;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(18);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 701;
    D.Invoke(D.Target(2),3);
    Exit;
  B701:
    begin D.Step(708); goto B708 end;
  B703:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 708;
    D.Enter(4,D.Frame^);
    Exit;
  B708:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(653); goto B653 end else begin D.Step(717); goto B717 end;
  B717:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B718, B743, B746, B750, B755, B760, B763, B767, B772, B777, B780, B782, B789, B797, B803, B816, B818, B820, B826, B830, B832, B845, B848, B859, B872, B875, B880, B885, B898, B919, B929, B932, B938, B945, B948, B956, B959, B965, B978, B980, B989, B999, B1007, B1020, B1022, B1037, B1043, B1056, B1058, B1066, B1071, B1078, B1083, B1088, B1100, B1102, B1112, B1117, B1120, B1126, B1131, B1135, B1137, B1144, B1154, B1159, B1164, B1174, B1179, B1183, B1185, B1190, B1192, B1194, B1200, B1205, B1217, B1219, B1224, B1227, B1248, B1258, B1270, B1273, B1286, B1287, B1292, B1305, B1317, B1319, B1325, B1330, B1332, B1337, B1339, B1340;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      718: goto B718;
      743: goto B743;
      746: goto B746;
      750: goto B750;
      755: goto B755;
      760: goto B760;
      763: goto B763;
      767: goto B767;
      772: goto B772;
      777: goto B777;
      780: goto B780;
      782: goto B782;
      789: goto B789;
      797: goto B797;
      803: goto B803;
      816: goto B816;
      818: goto B818;
      820: goto B820;
      826: goto B826;
      830: goto B830;
      832: goto B832;
      845: goto B845;
      848: goto B848;
      859: goto B859;
      872: goto B872;
      875: goto B875;
      880: goto B880;
      885: goto B885;
      898: goto B898;
      919: goto B919;
      929: goto B929;
      932: goto B932;
      938: goto B938;
      945: goto B945;
      948: goto B948;
      956: goto B956;
      959: goto B959;
      965: goto B965;
      978: goto B978;
      980: goto B980;
      989: goto B989;
      999: goto B999;
      1007: goto B1007;
      1020: goto B1020;
      1022: goto B1022;
      1037: goto B1037;
      1043: goto B1043;
      1056: goto B1056;
      1058: goto B1058;
      1066: goto B1066;
      1071: goto B1071;
      1078: goto B1078;
      1083: goto B1083;
      1088: goto B1088;
      1100: goto B1100;
      1102: goto B1102;
      1112: goto B1112;
      1117: goto B1117;
      1120: goto B1120;
      1126: goto B1126;
      1131: goto B1131;
      1135: goto B1135;
      1137: goto B1137;
      1144: goto B1144;
      1154: goto B1154;
      1159: goto B1159;
      1164: goto B1164;
      1174: goto B1174;
      1179: goto B1179;
      1183: goto B1183;
      1185: goto B1185;
      1190: goto B1190;
      1192: goto B1192;
      1194: goto B1194;
      1200: goto B1200;
      1205: goto B1205;
      1217: goto B1217;
      1219: goto B1219;
      1224: goto B1224;
      1227: goto B1227;
      1248: goto B1248;
      1258: goto B1258;
      1270: goto B1270;
      1273: goto B1273;
      1286: goto B1286;
      1287: goto B1287;
      1292: goto B1292;
      1305: goto B1305;
      1317: goto B1317;
      1319: goto B1319;
      1325: goto B1325;
      1330: goto B1330;
      1332: goto B1332;
      1337: goto B1337;
      1339: goto B1339;
      1340: goto B1340;
    else D.Trap('invalid continuation') end;
  B718:
    D.Reserve(10);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Pool()+94;
    D.Words[D.Check(D.Frame^+12)] := v4;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+6)];
    v7 := LongInt(Int64(v6) - (8));
    v8 := Ord((v7>=0) and (v7<=7));
    D.ResultWord(v7);
    if v8=0 then begin D.Step(1339); goto B1339 end else begin D.Step(743); goto B743 end;
  B743:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B746:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 750;
    D.Enter(8,D.Frame^);
    Exit;
  B750:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(760); goto B760 end else begin D.Step(755); goto B755 end;
  B755:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 760;
    D.Enter(4,D.Frame^);
    Exit;
  B760:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  B763:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 767;
    D.Enter(8,D.Frame^);
    Exit;
  B767:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(777); goto B777 end else begin D.Step(772); goto B772 end;
  B772:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 777;
    D.Enter(4,D.Frame^);
    Exit;
  B777:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  B780:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B782:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := Ord(v2 = 37);
    if v3=0 then begin D.Step(932); goto B932 end else begin D.Step(789); goto B789 end;
  B789:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (8));
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    D.ResultWord(v3);
    D.ResultWord(2147483520);
    D.ResultWord(v5);
    PC := 797;
    D.Enter(3,D.Frame^);
    Exit;
  B797:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(818); goto B818 end else begin D.Step(803); goto B803 end;
  B803:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Pool()+41;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(18);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 816;
    D.Invoke(D.Target(2),3);
    Exit;
  B816:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B818:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 820;
    D.Enter(7,D.Frame^);
    Exit;
  B820:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := Ord(v1 = 2147483520);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(830); goto B830 end end else begin D.Step(826); goto B826 end;
  B826:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 <> 3);
    D.ResultWord(v3);
    begin D.Step(830); goto B830 end;
  B830:
    v1 := D.Argument();
    if v1=0 then begin D.Step(848); goto B848 end else begin D.Step(832); goto B832 end;
  B832:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Pool()+46;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(18);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 845;
    D.Invoke(D.Target(2),3);
    Exit;
  B845:
    begin D.Step(1340); goto B1340 end;
  B848:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+40)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+40)];
    v5 := LongInt(Int64(v4) - (1));
    v6 := Ord(v2 <> v5);
    if v6=0 then begin D.Step(875); goto B875 end else begin D.Step(859); goto B859 end;
  B859:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Pool()+51;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(26);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 872;
    D.Invoke(D.Target(2),3);
    Exit;
  B872:
    begin D.Step(1340); goto B1340 end;
  B875:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(885); goto B885 end else begin D.Step(880); goto B880 end;
  B880:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 885;
    D.Enter(4,D.Frame^);
    Exit;
  B885:
    D.Words[D.Check(D.Frame^+10)] := 1;
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+40)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+13)] := v3;
    v4 := Ord(v3 >= 1);
    if v4=0 then begin D.Step(929); goto B929 end else begin D.Step(898); goto B898 end;
  B898:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (8));
    v3 := D.Words[D.Check(D.Frame^+10)];
    if (v3<0) or (v3>31) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := LongInt(Int64(v5) + (8));
    v7 := D.Words[D.Check(D.Frame^+10)];
    v8 := LongInt(Int64(v7) - (1));
    if (v8<0) or (v8>31) then D.Trap('range');
    v9 := D.Words[D.Check(Int64(v6)+(v8))];
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := D.Words[D.Check(Int64(v10)+5)];
    D.ResultWord(v4);
    D.ResultWord(v9);
    D.ResultWord(v11);
    PC := 919;
    D.Enter(3,D.Frame^);
    Exit;
  B919:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := LongInt(Int64(v2) + (1));
    D.Words[D.Check(D.Frame^+10)] := v3;
    v4 := D.Words[D.Check(D.Frame^+13)];
    v5 := Ord(v3 > v4);
    if v5=0 then begin D.Step(898); goto B898 end else begin D.Step(929); goto B929 end;
  B929:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  B932:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := Ord(v2 = 13);
    if v3=0 then begin D.Step(1120); goto B1120 end else begin D.Step(938); goto B938 end;
  B938:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+40)];
    v3 := Ord(v2 <> 2);
    if v3=0 then begin D.Step(948); goto B948 end else begin D.Step(945); goto B945 end;
  B945:
    D.Trap('TRAP 72');
    Exit;
  B948:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (8));
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    D.ResultWord(v3);
    D.ResultWord(2147483520);
    D.ResultWord(v5);
    PC := 956;
    D.Enter(3,D.Frame^);
    Exit;
  B956:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    D.ResultWord(v1);
    PC := 959;
    D.Enter(7,D.Frame^);
    Exit;
  B959:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(980); goto B980 end else begin D.Step(965); goto B965 end;
  B965:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Pool()+58;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(18);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 978;
    D.Invoke(D.Target(2),3);
    Exit;
  B978:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B980:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (8));
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := Ord(v4 = 15);
    if v5=0 then begin D.Step(1037); goto B1037 end else begin D.Step(989); goto B989 end;
  B989:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (8));
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := Ord(v4 = 35);
    if v5=0 then begin D.Step(1037); goto B1037 end else begin D.Step(999); goto B999 end;
  B999:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := Ord(v4 <> 5);
    if v5=0 then begin D.Step(1022); goto B1022 end else begin D.Step(1007); goto B1007 end;
  B1007:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Pool()+63;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(21);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 1020;
    D.Invoke(D.Target(2),3);
    Exit;
  B1020:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B1022:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := LongInt(Int64(v5) + (8));
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := LongInt(Int64(v7) + (8));
    v9 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v8)+0)] := v9;
    v10 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v10);
    D.ReturnFrame();
    Exit;
  B1037:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 <> 4);
    if v3=0 then begin D.Step(1058); goto B1058 end else begin D.Step(1043); goto B1043 end;
  B1043:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Pool()+69;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(42);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 1056;
    D.Invoke(D.Target(2),3);
    Exit;
  B1056:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B1058:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (8));
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(Int64(v4)+7)];
    D.Words[D.Check(D.Frame^+9)] := v5;
    begin D.Step(1066); goto B1066 end;
  B1066:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1083); goto B1083 end else begin D.Step(1071); goto B1071 end;
  B1071:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v2 <> v4);
    if v5=0 then begin D.Step(1083); goto B1083 end else begin D.Step(1078); goto B1078 end;
  B1078:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    begin D.Step(1066); goto B1066 end;
  B1083:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(1102); goto B1102 end else begin D.Step(1088); goto B1088 end;
  B1088:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Pool()+80;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(15);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 1100;
    D.Invoke(D.Target(2),3);
    Exit;
  B1100:
    begin D.Step(1340); goto B1340 end;
  B1102:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (8));
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := Ord(v4 <> 2147483520);
    if v5=0 then begin D.Step(1117); goto B1117 end else begin D.Step(1112); goto B1112 end;
  B1112:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1117;
    D.Enter(4,D.Frame^);
    Exit;
  B1117:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  B1120:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(1137); goto B1137 end else begin D.Step(1126); goto B1126 end;
  B1126:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1135); goto B1135 end else begin D.Step(1131); goto B1131 end;
  B1131:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(2)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1135;
    D.Enter(4,D.Frame^);
    Exit;
  B1135:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B1137:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := Ord(v2 = 74);
    if v3=0 then begin D.Step(1319); goto B1319 end else begin D.Step(1144); goto B1144 end;
  B1144:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (8));
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    D.ResultWord(v4);
    D.ResultWord(v6);
    PC := 1154;
    D.Invoke(D.Target(1),12);
    Exit;
  B1154:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    D.Words[D.Check(D.Frame^+8)] := v1;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    begin D.Step(1159); goto B1159 end;
  B1159:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1200); goto B1200 end else begin D.Step(1164); goto B1164 end;
  B1164:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+40)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(Int64(v4)+11)];
    v6 := Ord(v3 = v5);
    if v6=0 then begin D.Step(1194); goto B1194 end else begin D.Step(1174); goto B1174 end;
  B1174:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 2147483520);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1183); goto B1183 end end else begin D.Step(1179); goto B1179 end;
  B1179:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 1183;
    D.Enter(6,D.Frame^);
    Exit;
  B1183:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1194); goto B1194 end else begin D.Step(1185); goto B1185 end;
  B1185:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1192); goto B1192 end else begin D.Step(1190); goto B1190 end;
  B1190:
    D.ResultWord(2147483520);
    D.ReturnFrame();
    Exit;
  B1192:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    begin D.Step(1194); goto B1194 end;
  B1194:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+18)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    begin D.Step(1159); goto B1159 end;
  B1200:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(1219); goto B1219 end else begin D.Step(1205); goto B1205 end;
  B1205:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+84;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(18);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 1217;
    D.Invoke(D.Target(2),3);
    Exit;
  B1217:
    begin D.Step(1340); goto B1340 end;
  B1219:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(1227); goto B1227 end else begin D.Step(1224); goto B1224 end;
  B1224:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(1227); goto B1227 end;
  B1227:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (8));
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(Int64(v4)+10)];
    D.Words[D.Check(D.Frame^+8)] := v5;
    D.Words[D.Check(D.Frame^+10)] := 1;
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(Int64(v6)+40)];
    v8 := LongInt(Int64(v7) - (1));
    D.Words[D.Check(D.Frame^+13)] := v8;
    v9 := Ord(v8 >= 1);
    if v9=0 then begin D.Step(1317); goto B1317 end else begin D.Step(1248); goto B1248 end;
  B1248:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(Int64(v4)+7)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := D.Words[D.Check(Int64(v6)+7)];
    v8 := Ord(v3 = v7);
    if v8=0 then begin D.Step(1273); goto B1273 end else begin D.Step(1258); goto B1258 end;
  B1258:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (8));
    v3 := D.Words[D.Check(D.Frame^+10)];
    if (v3<0) or (v3>31) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(Int64(v6)+5)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v7);
    PC := 1270;
    D.Enter(3,D.Frame^);
    Exit;
  B1270:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    begin D.Step(1287); goto B1287 end;
  B1273:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (8));
    v3 := D.Words[D.Check(D.Frame^+10)];
    if (v3<0) or (v3>31) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(Int64(v7)+5)];
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    PC := 1286;
    D.Enter(3,D.Frame^);
    Exit;
  B1286:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    begin D.Step(1287); goto B1287 end;
  B1287:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(1305); goto B1305 end else begin D.Step(1292); goto B1292 end;
  B1292:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Pool()+89;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(18);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 1305;
    D.Invoke(D.Target(2),3);
    Exit;
  B1305:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+10)] := v4;
    v5 := D.Words[D.Check(D.Frame^+13)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(1248); goto B1248 end else begin D.Step(1317); goto B1317 end;
  B1317:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B1319:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := Ord(v2 = 7);
    if v3=0 then begin D.Step(1340); goto B1340 end else begin D.Step(1325); goto B1325 end;
  B1325:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(1332); goto B1332 end else begin D.Step(1330); goto B1330 end;
  B1330:
    D.ResultWord(2147483520);
    D.ReturnFrame();
    Exit;
  B1332:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1337;
    D.Enter(9,D.Frame^);
    Exit;
  B1337:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B1339:
    v1 := D.Argument();
    begin D.Step(1340); goto B1340 end;
  B1340:
    D.ResultWord(2147483520);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B1342, B1364, B1367, B1370, B1375, B1377, B1382, B1385, B1390, B1392, B1397, B1404, B1412, B1418, B1426, B1432, B1445, B1446, B1451, B1452, B1460, B1466, B1474, B1480, B1493, B1494, B1499, B1500, B1513, B1514, B1521, B1525, B1530, B1532, B1537, B1538;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1342: goto B1342;
      1364: goto B1364;
      1367: goto B1367;
      1370: goto B1370;
      1375: goto B1375;
      1377: goto B1377;
      1382: goto B1382;
      1385: goto B1385;
      1390: goto B1390;
      1392: goto B1392;
      1397: goto B1397;
      1404: goto B1404;
      1412: goto B1412;
      1418: goto B1418;
      1426: goto B1426;
      1432: goto B1432;
      1445: goto B1445;
      1446: goto B1446;
      1451: goto B1451;
      1452: goto B1452;
      1460: goto B1460;
      1466: goto B1466;
      1474: goto B1474;
      1480: goto B1480;
      1493: goto B1493;
      1494: goto B1494;
      1499: goto B1499;
      1500: goto B1500;
      1513: goto B1513;
      1514: goto B1514;
      1521: goto B1521;
      1525: goto B1525;
      1530: goto B1530;
      1532: goto B1532;
      1537: goto B1537;
      1538: goto B1538;
    else D.Trap('invalid continuation') end;
  B1342:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+117;
    D.Words[D.Check(D.Frame^+8)] := v2;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := LongInt(Int64(v4) - (9));
    v6 := Ord((v5>=0) and (v5<=6));
    D.ResultWord(v5);
    if v6=0 then begin D.Step(1537); goto B1537 end else begin D.Step(1364); goto B1364 end;
  B1364:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1367:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(1370); goto B1370 end;
  B1370:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1538); goto B1538 end else begin D.Step(1375); goto B1375 end;
  B1375:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 1377;
    D.Enter(10,D.Frame^);
    Exit;
  B1377:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(1370); goto B1370 end;
  B1382:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(1385); goto B1385 end;
  B1385:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1538); goto B1538 end else begin D.Step(1390); goto B1390 end;
  B1390:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 1392;
    D.Enter(10,D.Frame^);
    Exit;
  B1392:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(1385); goto B1385 end;
  B1397:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := Ord(v2 = 24);
    if v3=0 then begin D.Step(1514); goto B1514 end else begin D.Step(1404); goto B1404 end;
  B1404:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (8));
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    D.ResultWord(v3);
    D.ResultWord(2147483520);
    D.ResultWord(v5);
    PC := 1412;
    D.Enter(3,D.Frame^);
    Exit;
  B1412:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1452); goto B1452 end else begin D.Step(1418); goto B1418 end;
  B1418:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (8));
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v6);
    PC := 1426;
    D.Enter(3,D.Frame^);
    Exit;
  B1426:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(1446); goto B1446 end else begin D.Step(1432); goto B1432 end;
  B1432:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Pool()+102;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(18);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 1445;
    D.Invoke(D.Target(2),3);
    Exit;
  B1445:
    D.ReturnFrame();
    Exit;
  B1446:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 1451;
    D.Enter(4,D.Frame^);
    Exit;
  B1451:
    D.ReturnFrame();
    Exit;
  B1452:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (8));
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    D.ResultWord(v3);
    D.ResultWord(2147483520);
    D.ResultWord(v5);
    PC := 1460;
    D.Enter(3,D.Frame^);
    Exit;
  B1460:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1500); goto B1500 end else begin D.Step(1466); goto B1466 end;
  B1466:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (8));
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v6);
    PC := 1474;
    D.Enter(3,D.Frame^);
    Exit;
  B1474:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(1494); goto B1494 end else begin D.Step(1480); goto B1480 end;
  B1480:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Pool()+107;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(18);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 1493;
    D.Invoke(D.Target(2),3);
    Exit;
  B1493:
    D.ReturnFrame();
    Exit;
  B1494:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 1499;
    D.Enter(4,D.Frame^);
    Exit;
  B1499:
    D.ReturnFrame();
    Exit;
  B1500:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Pool()+112;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(18);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 1513;
    D.Invoke(D.Target(2),3);
    Exit;
  B1513:
    D.ReturnFrame();
    Exit;
  B1514:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := Ord(v2 = 54);
    if v3=0 then begin D.Step(1538); goto B1538 end else begin D.Step(1521); goto B1521 end;
  B1521:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+42)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(1525); goto B1525 end;
  B1525:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1538); goto B1538 end else begin D.Step(1530); goto B1530 end;
  B1530:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 1532;
    D.Enter(10,D.Frame^);
    Exit;
  B1532:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(1525); goto B1525 end;
  B1537:
    v1 := D.Argument();
    begin D.Step(1538); goto B1538 end;
  B1538:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B1539, B1548, B1551, B1553;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1539: goto B1539;
      1548: goto B1548;
      1551: goto B1551;
      1553: goto B1553;
    else D.Trap('invalid continuation') end;
  B1539:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+13)];
    D.Words[D.Global(2)] := v3;
    v4 := D.Words[D.Global(2)];
    v5 := Ord(v4 = 2147483520);
    if v5=0 then begin D.Step(1551); goto B1551 end else begin D.Step(1548); goto B1548 end;
  B1548:
    D.Trap('TRAP 72');
    Exit;
  B1551:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1553;
    D.Enter(10,D.Frame^);
    Exit;
  B1553:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B1554, B1565, B1567, B1568, B1573, B1576, B1578, B1584, B1589, B1595, B1598, B1606, B1609, B1615, B1621, B1635;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1554: goto B1554;
      1565: goto B1565;
      1567: goto B1567;
      1568: goto B1568;
      1573: goto B1573;
      1576: goto B1576;
      1578: goto B1578;
      1584: goto B1584;
      1589: goto B1589;
      1595: goto B1595;
      1598: goto B1598;
      1606: goto B1606;
      1609: goto B1609;
      1615: goto B1615;
      1621: goto B1621;
      1635: goto B1635;
    else D.Trap('invalid continuation') end;
  B1554:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    PC := 1565;
    D.Invoke(D.Target(2),5);
    Exit;
  B1565:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1568); goto B1568 end else begin D.Step(1567); goto B1567 end;
  B1567:
    D.ReturnFrame();
    Exit;
  B1568:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(1576); goto B1576 end else begin D.Step(1573); goto B1573 end;
  B1573:
    D.Trap('TRAP 72');
    Exit;
  B1576:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin D.Step(1578); goto B1578 end;
  B1578:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(1589); goto B1589 end else begin D.Step(1584); goto B1584 end;
  B1584:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(1578); goto B1578 end;
  B1589:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 <> 13);
    if v3=0 then begin D.Step(1598); goto B1598 end else begin D.Step(1595); goto B1595 end;
  B1595:
    D.Trap('TRAP 72');
    Exit;
  B1598:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    D.Words[D.Global(2)] := v2;
    v3 := D.Words[D.Global(2)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(1609); goto B1609 end else begin D.Step(1606); goto B1606 end;
  B1606:
    D.Trap('TRAP 72');
    Exit;
  B1609:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.ExternalWord(D.Target(2),3);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1615;
    D.Enter(3,D.Frame^);
    Exit;
  B1615:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(1635); goto B1635 end else begin D.Step(1621); goto B1621 end;
  B1621:
    v1 := D.ExternalWord(D.Target(2),3);
    v2 := D.Pool()+124;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(21);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 1635;
    D.Invoke(D.Target(2),3);
    Exit;
  B1635:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B1636;
  begin
    case PC of
      1636: goto B1636;
    else D.Trap('invalid continuation') end;
  B1636:
    D.Words[D.Global(2)] := 2147483520;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    44..57: Routine5;
    58..177: Routine4;
    178..289: Routine6;
    291..383: Routine7;
    385..448: Routine8;
    449..717: Routine9;
    718..1340: Routine3;
    1342..1538: Routine10;
    1539..1553: Routine1;
    1554..1635: Routine2;
    1636..1636: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

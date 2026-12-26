unit ExAot21_ex;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from ex/ex.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init21(var Image: TCodeModule);
procedure Run21(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init21(var Image: TCodeModule);
  const DataBytes: array[0..1619] of Byte = (
    101,120,0,0,62,0,0,0,111,0,0,0,111,0,0,0,111,0,0,0,111,0,0,0,111,0,0,0,111,0,0,0,
    111,0,0,0,111,0,0,0,111,0,0,0,111,0,0,0,111,0,0,0,111,0,0,0,111,0,0,0,111,0,0,0,
    111,0,0,0,111,0,0,0,111,0,0,0,96,0,0,0,111,0,0,0,111,0,0,0,111,0,0,0,111,0,0,0,
    111,0,0,0,111,0,0,0,111,0,0,0,111,0,0,0,111,0,0,0,111,0,0,0,111,0,0,0,111,0,0,0,
    111,0,0,0,111,0,0,0,111,0,0,0,111,0,0,0,111,0,0,0,111,0,0,0,111,0,0,0,111,0,0,0,
    111,0,0,0,111,0,0,0,111,0,0,0,111,0,0,0,111,0,0,0,111,0,0,0,111,0,0,0,111,0,0,0,
    111,0,0,0,111,0,0,0,111,0,0,0,111,0,0,0,111,0,0,0,111,0,0,0,111,0,0,0,111,0,0,0,
    111,0,0,0,111,0,0,0,111,0,0,0,111,0,0,0,111,0,0,0,111,0,0,0,111,0,0,0,111,0,0,0,
    111,0,0,0,111,0,0,0,111,0,0,0,111,0,0,0,111,0,0,0,111,0,0,0,111,0,0,0,111,0,0,0,
    111,0,0,0,111,0,0,0,111,0,0,0,111,0,0,0,111,0,0,0,111,0,0,0,111,0,0,0,111,0,0,0,
    111,0,0,0,111,0,0,0,111,0,0,0,111,0,0,0,111,0,0,0,111,0,0,0,111,0,0,0,111,0,0,0,
    111,0,0,0,111,0,0,0,111,0,0,0,111,0,0,0,111,0,0,0,111,0,0,0,111,0,0,0,111,0,0,0,
    111,0,0,0,111,0,0,0,111,0,0,0,111,0,0,0,111,0,0,0,111,0,0,0,111,0,0,0,111,0,0,0,
    111,0,0,0,111,0,0,0,111,0,0,0,111,0,0,0,111,0,0,0,111,0,0,0,111,0,0,0,111,0,0,0,
    111,0,0,0,111,0,0,0,111,0,0,0,111,0,0,0,111,0,0,0,111,0,0,0,111,0,0,0,111,0,0,0,
    111,0,0,0,70,0,0,0,74,0,0,0,54,0,0,0,50,0,0,0,42,0,0,0,46,0,0,0,111,0,0,0,
    111,0,0,0,58,0,0,0,111,0,0,0,111,0,0,0,111,0,0,0,111,0,0,0,111,0,0,0,111,0,0,0,
    111,0,0,0,92,0,0,0,106,0,0,0,85,0,0,0,78,0,0,0,111,0,0,0,111,0,0,0,66,0,0,0,
    111,0,0,0,111,0,0,0,102,0,0,0,57,1,0,0,89,1,0,0,89,1,0,0,89,1,0,0,89,1,0,0,
    74,1,0,0,89,1,0,0,62,1,0,0,66,1,0,0,89,1,0,0,78,1,0,0,89,1,0,0,83,1,0,0,
    41,1,0,0,89,1,0,0,89,1,0,0,53,1,0,0,57,1,0,0,89,1,0,0,89,1,0,0,89,1,0,0,
    89,1,0,0,89,1,0,0,89,1,0,0,89,1,0,0,89,1,0,0,89,1,0,0,62,1,0,0,89,1,0,0,
    66,1,0,0,89,1,0,0,53,1,0,0,89,1,0,0,89,1,0,0,89,1,0,0,89,1,0,0,89,1,0,0,
    89,1,0,0,89,1,0,0,89,1,0,0,89,1,0,0,89,1,0,0,89,1,0,0,89,1,0,0,89,1,0,0,
    89,1,0,0,89,1,0,0,89,1,0,0,89,1,0,0,89,1,0,0,89,1,0,0,89,1,0,0,89,1,0,0,
    89,1,0,0,49,1,0,0,89,1,0,0,89,1,0,0,89,1,0,0,33,1,0,0,89,1,0,0,37,1,0,0,
    89,1,0,0,89,1,0,0,89,1,0,0,89,1,0,0,89,1,0,0,89,1,0,0,89,1,0,0,89,1,0,0,
    89,1,0,0,89,1,0,0,89,1,0,0,89,1,0,0,89,1,0,0,89,1,0,0,89,1,0,0,89,1,0,0,
    89,1,0,0,89,1,0,0,89,1,0,0,89,1,0,0,89,1,0,0,89,1,0,0,89,1,0,0,89,1,0,0,
    89,1,0,0,49,1,0,0,89,1,0,0,89,1,0,0,89,1,0,0,89,1,0,0,70,1,0,0,89,1,0,0,
    89,1,0,0,89,1,0,0,25,1,0,0,29,1,0,0,45,1,0,0,89,1,0,0,89,1,0,0,21,1,0,0,
    230,1,0,0,11,2,0,0,30,2,0,0,30,2,0,0,246,1,0,0,163,1,0,0,23,2,0,0,30,2,0,0,
    30,2,0,0,17,2,0,0,30,2,0,0,30,2,0,0,30,2,0,0,30,2,0,0,30,2,0,0,30,2,0,0,
    30,2,0,0,30,2,0,0,30,2,0,0,225,1,0,0,30,2,0,0,30,2,0,0,235,1,0,0,30,2,0,0,
    30,2,0,0,30,2,0,0,30,2,0,0,30,2,0,0,30,2,0,0,30,2,0,0,30,2,0,0,30,2,0,0,
    30,2,0,0,30,2,0,0,30,2,0,0,30,2,0,0,30,2,0,0,30,2,0,0,30,2,0,0,30,2,0,0,
    30,2,0,0,30,2,0,0,30,2,0,0,30,2,0,0,30,2,0,0,30,2,0,0,30,2,0,0,30,2,0,0,
    30,2,0,0,30,2,0,0,30,2,0,0,30,2,0,0,30,2,0,0,30,2,0,0,30,2,0,0,30,2,0,0,
    30,2,0,0,30,2,0,0,30,2,0,0,30,2,0,0,30,2,0,0,30,2,0,0,30,2,0,0,30,2,0,0,
    30,2,0,0,30,2,0,0,30,2,0,0,30,2,0,0,30,2,0,0,30,2,0,0,30,2,0,0,30,2,0,0,
    30,2,0,0,30,2,0,0,30,2,0,0,30,2,0,0,30,2,0,0,30,2,0,0,30,2,0,0,30,2,0,0,
    30,2,0,0,30,2,0,0,30,2,0,0,30,2,0,0,30,2,0,0,30,2,0,0,30,2,0,0,30,2,0,0,
    30,2,0,0,30,2,0,0,30,2,0,0,30,2,0,0,30,2,0,0,30,2,0,0,30,2,0,0,30,2,0,0,
    30,2,0,0,30,2,0,0,30,2,0,0,30,2,0,0,30,2,0,0,30,2,0,0,30,2,0,0,30,2,0,0,
    30,2,0,0,30,2,0,0,30,2,0,0,30,2,0,0,30,2,0,0,30,2,0,0,30,2,0,0,30,2,0,0,
    30,2,0,0,30,2,0,0,30,2,0,0,30,2,0,0,30,2,0,0,30,2,0,0,30,2,0,0,30,2,0,0,
    30,2,0,0,30,2,0,0,30,2,0,0,30,2,0,0,116,1,0,0,122,1,0,0,134,1,0,0,128,1,0,0,
    213,1,0,0,219,1,0,0,146,1,0,0,158,1,0,0,208,1,0,0,201,1,0,0,140,1,0,0,252,1,0,0,
    30,2,0,0,30,2,0,0,30,2,0,0,30,2,0,0,2,2,0,0,8,2,0,0,188,1,0,0,181,1,0,0,
    169,1,0,0,175,1,0,0,195,1,0,0,241,1,0,0,30,2,0,0,5,2,0,0,0,0,0,0,0,0,0,0,
    36,2,0,0,20,0,0,0,150,0,0,0,254,0,0,0,94,1,0,0);

  begin with Image do begin
    Name := 'ex'; Path := Name+'.pas';
    Pool := 400; Procs := 5; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 9; SetLength(Imports,6);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 32;
    Imports[1].Target := 44;
    Imports[2].Target := 19;
    Imports[3].Target := 6;
    Imports[4].Target := 20;
    Imports[5].Target := 45;
  end end;

procedure Run21(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B20, B29, B39, B42, B45, B46, B49, B50, B53, B54, B57, B58, B61, B62, B65, B66, B69, B70, B73, B74, B77, B78, B84, B85, B91, B92, B95, B96, B101, B102, B105, B106, B109, B110, B111, B117, B121, B122, B128, B133, B134, B140, B143, B144, B149;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      20: goto B20;
      29: goto B29;
      39: goto B39;
      42: goto B42;
      45: goto B45;
      46: goto B46;
      49: goto B49;
      50: goto B50;
      53: goto B53;
      54: goto B54;
      57: goto B57;
      58: goto B58;
      61: goto B61;
      62: goto B62;
      65: goto B65;
      66: goto B66;
      69: goto B69;
      70: goto B70;
      73: goto B73;
      74: goto B74;
      77: goto B77;
      78: goto B78;
      84: goto B84;
      85: goto B85;
      91: goto B91;
      92: goto B92;
      95: goto B95;
      96: goto B96;
      101: goto B101;
      102: goto B102;
      105: goto B105;
      106: goto B106;
      109: goto B109;
      110: goto B110;
      111: goto B111;
      117: goto B117;
      121: goto B121;
      122: goto B122;
      128: goto B128;
      133: goto B133;
      134: goto B134;
      140: goto B140;
      143: goto B143;
      144: goto B144;
      149: goto B149;
    else D.Trap('invalid continuation') end;
  B20:
    D.Reserve(2);
    v1 := D.Pool()+1;
    D.Words[D.Check(D.Frame^+5)] := v1;
    PC := 29;
    D.Invoke(D.Target(2),4);
    Exit;
  B29:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := LongInt(Int64(v1) - (8));
    v3 := Ord((v2>=0) and (v2<=145));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(110); goto B110 end else begin D.Step(39); goto B39 end;
  B39:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B42:
    PC := 45;
    D.Invoke(D.Target(2),40);
    Exit;
  B45:
    D.ReturnFrame();
    Exit;
  B46:
    PC := 49;
    D.Invoke(D.Target(2),41);
    Exit;
  B49:
    D.ReturnFrame();
    Exit;
  B50:
    PC := 53;
    D.Invoke(D.Target(2),42);
    Exit;
  B53:
    D.ReturnFrame();
    Exit;
  B54:
    PC := 57;
    D.Invoke(D.Target(2),43);
    Exit;
  B57:
    D.ReturnFrame();
    Exit;
  B58:
    PC := 61;
    D.Invoke(D.Target(2),35);
    Exit;
  B61:
    D.ReturnFrame();
    Exit;
  B62:
    PC := 65;
    D.Invoke(D.Target(2),36);
    Exit;
  B65:
    D.ReturnFrame();
    Exit;
  B66:
    PC := 69;
    D.Invoke(D.Target(2),17);
    Exit;
  B69:
    D.ReturnFrame();
    Exit;
  B70:
    PC := 73;
    D.Invoke(D.Target(2),37);
    Exit;
  B73:
    D.ReturnFrame();
    Exit;
  B74:
    PC := 77;
    D.Invoke(D.Target(2),38);
    Exit;
  B77:
    D.ReturnFrame();
    Exit;
  B78:
    D.ResultWord(147);
    D.ResultWord(1);
    PC := 84;
    D.Invoke(D.Target(2),14);
    Exit;
  B84:
    D.ReturnFrame();
    Exit;
  B85:
    D.ResultWord(146);
    D.ResultWord(1);
    PC := 91;
    D.Invoke(D.Target(2),15);
    Exit;
  B91:
    D.ReturnFrame();
    Exit;
  B92:
    PC := 95;
    D.Invoke(D.Target(4),7);
    Exit;
  B95:
    D.ReturnFrame();
    Exit;
  B96:
    v1 := -(1);
    D.ResultWord(v1);
    PC := 101;
    D.Invoke(D.Target(2),39);
    Exit;
  B101:
    D.ReturnFrame();
    Exit;
  B102:
    PC := 105;
    D.Invoke(D.Target(2),1);
    Exit;
  B105:
    D.ReturnFrame();
    Exit;
  B106:
    PC := 109;
    D.Invoke(D.Target(2),77);
    Exit;
  B109:
    D.ReturnFrame();
    Exit;
  B110:
    v1 := D.Argument();
    begin D.Step(111); goto B111 end;
  B111:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 123);
    if v2=0 then begin D.Step(122); goto B122 end else begin D.Step(117); goto B117 end;
  B117:
    D.ResultWord(1);
    PC := 121;
    D.Invoke(D.Target(2),44);
    Exit;
  B121:
    D.ReturnFrame();
    Exit;
  B122:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 125);
    if v2=0 then begin D.Step(134); goto B134 end else begin D.Step(128); goto B128 end;
  B128:
    D.ResultWord(1);
    D.ResultWord(2);
    PC := 133;
    D.Invoke(D.Target(2),45);
    Exit;
  B133:
    D.ReturnFrame();
    Exit;
  B134:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 38);
    if v2=0 then begin D.Step(144); goto B144 end else begin D.Step(140); goto B140 end;
  B140:
    PC := 143;
    D.Invoke(D.Target(2),73);
    Exit;
  B143:
    D.ReturnFrame();
    Exit;
  B144:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(1);
    D.ResultWord(v1);
    PC := 149;
    D.Invoke(D.Target(2),46);
    Exit;
  B149:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B150, B155, B162, B165, B166, B172, B176, B177, B183, B188, B189, B195, B198, B199, B205, B208, B209, B215, B218, B219, B225, B228, B229, B235, B238, B239, B244, B247, B248, B253;
  var v1, v2: LongInt;
  begin
    case PC of
      150: goto B150;
      155: goto B155;
      162: goto B162;
      165: goto B165;
      166: goto B166;
      172: goto B172;
      176: goto B176;
      177: goto B177;
      183: goto B183;
      188: goto B188;
      189: goto B189;
      195: goto B195;
      198: goto B198;
      199: goto B199;
      205: goto B205;
      208: goto B208;
      209: goto B209;
      215: goto B215;
      218: goto B218;
      219: goto B219;
      225: goto B225;
      228: goto B228;
      229: goto B229;
      235: goto B235;
      238: goto B238;
      239: goto B239;
      244: goto B244;
      247: goto B247;
      248: goto B248;
      253: goto B253;
    else D.Trap('invalid continuation') end;
  B150:
    D.Reserve(1);
    PC := 155;
    D.Invoke(D.Target(2),4);
    Exit;
  B155:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := Ord(v1 = 144);
    if v2=0 then begin D.Step(166); goto B166 end else begin D.Step(162); goto B162 end;
  B162:
    PC := 165;
    D.Invoke(D.Target(2),76);
    Exit;
  B165:
    D.ReturnFrame();
    Exit;
  B166:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 123);
    if v2=0 then begin D.Step(177); goto B177 end else begin D.Step(172); goto B172 end;
  B172:
    D.ResultWord(0);
    PC := 176;
    D.Invoke(D.Target(2),44);
    Exit;
  B176:
    D.ReturnFrame();
    Exit;
  B177:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 125);
    if v2=0 then begin D.Step(189); goto B189 end else begin D.Step(183); goto B183 end;
  B183:
    D.ResultWord(0);
    D.ResultWord(2);
    PC := 188;
    D.Invoke(D.Target(2),45);
    Exit;
  B188:
    D.ReturnFrame();
    Exit;
  B189:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 128);
    if v2=0 then begin D.Step(199); goto B199 end else begin D.Step(195); goto B195 end;
  B195:
    PC := 198;
    D.Invoke(D.Target(2),33);
    Exit;
  B198:
    D.ReturnFrame();
    Exit;
  B199:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 129);
    if v2=0 then begin D.Step(209); goto B209 end else begin D.Step(205); goto B205 end;
  B205:
    PC := 208;
    D.Invoke(D.Target(2),34);
    Exit;
  B208:
    D.ReturnFrame();
    Exit;
  B209:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 131);
    if v2=0 then begin D.Step(219); goto B219 end else begin D.Step(215); goto B215 end;
  B215:
    PC := 218;
    D.Invoke(D.Target(2),33);
    Exit;
  B218:
    D.ReturnFrame();
    Exit;
  B219:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 130);
    if v2=0 then begin D.Step(229); goto B229 end else begin D.Step(225); goto B225 end;
  B225:
    PC := 228;
    D.Invoke(D.Target(2),34);
    Exit;
  B228:
    D.ReturnFrame();
    Exit;
  B229:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 136);
    if v2=0 then begin D.Step(239); goto B239 end else begin D.Step(235); goto B235 end;
  B235:
    PC := 238;
    D.Invoke(D.Target(2),31);
    Exit;
  B238:
    D.ReturnFrame();
    Exit;
  B239:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 8);
    if v2=0 then begin D.Step(248); goto B248 end else begin D.Step(244); goto B244 end;
  B244:
    PC := 247;
    D.Invoke(D.Target(2),32);
    Exit;
  B247:
    D.ReturnFrame();
    Exit;
  B248:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(0);
    D.ResultWord(v1);
    PC := 253;
    D.Invoke(D.Target(2),46);
    Exit;
  B253:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B254, B263, B274, B277, B280, B281, B284, B285, B288, B289, B292, B293, B296, B297, B300, B301, B304, B305, B308, B309, B312, B313, B317, B318, B321, B322, B325, B326, B329, B330, B333, B334, B338, B339, B343, B344, B345, B349;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      254: goto B254;
      263: goto B263;
      274: goto B274;
      277: goto B277;
      280: goto B280;
      281: goto B281;
      284: goto B284;
      285: goto B285;
      288: goto B288;
      289: goto B289;
      292: goto B292;
      293: goto B293;
      296: goto B296;
      297: goto B297;
      300: goto B300;
      301: goto B301;
      304: goto B304;
      305: goto B305;
      308: goto B308;
      309: goto B309;
      312: goto B312;
      313: goto B313;
      317: goto B317;
      318: goto B318;
      321: goto B321;
      322: goto B322;
      325: goto B325;
      326: goto B326;
      329: goto B329;
      330: goto B330;
      333: goto B333;
      334: goto B334;
      338: goto B338;
      339: goto B339;
      343: goto B343;
      344: goto B344;
      345: goto B345;
      349: goto B349;
    else D.Trap('invalid continuation') end;
  B254:
    D.Reserve(2);
    v1 := D.Pool()+147;
    D.Words[D.Check(D.Frame^+5)] := v1;
    PC := 263;
    D.Invoke(D.Target(2),4);
    Exit;
  B263:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := LongInt(Int64(v1) - (33));
    v3 := Ord((v2>=0) and (v2<=100));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(344); goto B344 end else begin D.Step(274); goto B274 end;
  B274:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B277:
    PC := 280;
    D.Invoke(D.Target(4),1);
    Exit;
  B280:
    D.ReturnFrame();
    Exit;
  B281:
    PC := 284;
    D.Invoke(D.Target(2),54);
    Exit;
  B284:
    D.ReturnFrame();
    Exit;
  B285:
    PC := 288;
    D.Invoke(D.Target(2),55);
    Exit;
  B288:
    D.ReturnFrame();
    Exit;
  B289:
    PC := 292;
    D.Invoke(D.Target(2),51);
    Exit;
  B292:
    D.ReturnFrame();
    Exit;
  B293:
    PC := 296;
    D.Invoke(D.Target(2),52);
    Exit;
  B296:
    D.ReturnFrame();
    Exit;
  B297:
    PC := 300;
    D.Invoke(D.Target(2),53);
    Exit;
  B300:
    D.ReturnFrame();
    Exit;
  B301:
    PC := 304;
    D.Invoke(D.Target(4),8);
    Exit;
  B304:
    D.ReturnFrame();
    Exit;
  B305:
    PC := 308;
    D.Invoke(D.Target(4),6);
    Exit;
  B308:
    D.ReturnFrame();
    Exit;
  B309:
    PC := 312;
    D.Invoke(D.Target(2),67);
    Exit;
  B312:
    D.ReturnFrame();
    Exit;
  B313:
    D.ResultWord(0);
    PC := 317;
    D.Invoke(D.Target(2),66);
    Exit;
  B317:
    D.ReturnFrame();
    Exit;
  B318:
    PC := 321;
    D.Invoke(D.Target(2),68);
    Exit;
  B321:
    D.ReturnFrame();
    Exit;
  B322:
    PC := 325;
    D.Invoke(D.Target(2),69);
    Exit;
  B325:
    D.ReturnFrame();
    Exit;
  B326:
    PC := 329;
    D.Invoke(D.Target(2),70);
    Exit;
  B329:
    D.ReturnFrame();
    Exit;
  B330:
    PC := 333;
    D.Invoke(D.Target(2),73);
    Exit;
  B333:
    D.ReturnFrame();
    Exit;
  B334:
    D.ResultWord(0);
    PC := 338;
    D.Invoke(D.Target(4),11);
    Exit;
  B338:
    D.ReturnFrame();
    Exit;
  B339:
    D.ResultWord(1);
    PC := 343;
    D.Invoke(D.Target(4),11);
    Exit;
  B343:
    D.ReturnFrame();
    Exit;
  B344:
    v1 := D.Argument();
    begin D.Step(345); goto B345 end;
  B345:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 349;
    D.Invoke(D.Target(4),10);
    Exit;
  B349:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B350, B356, B359, B369, B372, B376, B378, B382, B384, B388, B390, B394, B396, B400, B402, B407, B412, B414, B417, B419, B423, B425, B429, B431, B435, B437, B442, B444, B449, B451, B455, B457, B462, B464, B467, B469, B473, B475, B479, B481, B484, B486, B489, B491, B495, B497, B500, B502, B506, B508, B512, B514, B515, B517, B518, B520, B521, B523, B526, B528, B529, B533, B535, B539, B541, B542, B546;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      350: goto B350;
      356: goto B356;
      359: goto B359;
      369: goto B369;
      372: goto B372;
      376: goto B376;
      378: goto B378;
      382: goto B382;
      384: goto B384;
      388: goto B388;
      390: goto B390;
      394: goto B394;
      396: goto B396;
      400: goto B400;
      402: goto B402;
      407: goto B407;
      412: goto B412;
      414: goto B414;
      417: goto B417;
      419: goto B419;
      423: goto B423;
      425: goto B425;
      429: goto B429;
      431: goto B431;
      435: goto B435;
      437: goto B437;
      442: goto B442;
      444: goto B444;
      449: goto B449;
      451: goto B451;
      455: goto B455;
      457: goto B457;
      462: goto B462;
      464: goto B464;
      467: goto B467;
      469: goto B469;
      473: goto B473;
      475: goto B475;
      479: goto B479;
      481: goto B481;
      484: goto B484;
      486: goto B486;
      489: goto B489;
      491: goto B491;
      495: goto B495;
      497: goto B497;
      500: goto B500;
      502: goto B502;
      506: goto B506;
      508: goto B508;
      512: goto B512;
      514: goto B514;
      515: goto B515;
      517: goto B517;
      518: goto B518;
      520: goto B520;
      521: goto B521;
      523: goto B523;
      526: goto B526;
      528: goto B528;
      529: goto B529;
      533: goto B533;
      535: goto B535;
      539: goto B539;
      541: goto B541;
      542: goto B542;
      546: goto B546;
    else D.Trap('invalid continuation') end;
  B350:
    D.Reserve(2);
    v1 := D.Pool()+248;
    D.Words[D.Check(D.Frame^+5)] := v1;
    begin D.Step(356); goto B356 end;
  B356:
    PC := 359;
    D.Invoke(D.Target(2),4);
    Exit;
  B359:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := LongInt(Int64(v1) - (4));
    v3 := Ord((v2>=0) and (v2<=149));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(541); goto B541 end else begin D.Step(369); goto B369 end;
  B369:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B372:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 376;
    D.Invoke(D.Target(2),12);
    Exit;
  B376:
    begin D.Step(356); goto B356 end;
  B378:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 382;
    D.Invoke(D.Target(2),13);
    Exit;
  B382:
    begin D.Step(356); goto B356 end;
  B384:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 388;
    D.Invoke(D.Target(2),7);
    Exit;
  B388:
    begin D.Step(356); goto B356 end;
  B390:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 394;
    D.Invoke(D.Target(2),8);
    Exit;
  B394:
    begin D.Step(356); goto B356 end;
  B396:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 400;
    D.Invoke(D.Target(2),10);
    Exit;
  B400:
    begin D.Step(356); goto B356 end;
  B402:
    D.ResultWord(134);
    PC := 407;
    D.Invoke(D.Target(2),26);
    Exit;
  B407:
    D.ResultWord(134);
    PC := 412;
    D.Invoke(D.Target(2),12);
    Exit;
  B412:
    begin D.Step(356); goto B356 end;
  B414:
    PC := 417;
    D.Invoke(D.Target(2),43);
    Exit;
  B417:
    begin D.Step(356); goto B356 end;
  B419:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 423;
    D.Invoke(D.Target(2),9);
    Exit;
  B423:
    begin D.Step(356); goto B356 end;
  B425:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 429;
    D.Invoke(D.Target(2),18);
    Exit;
  B429:
    begin D.Step(356); goto B356 end;
  B431:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 435;
    D.Invoke(D.Target(2),19);
    Exit;
  B435:
    begin D.Step(356); goto B356 end;
  B437:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 442;
    D.Invoke(D.Target(2),14);
    Exit;
  B442:
    begin D.Step(356); goto B356 end;
  B444:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 449;
    D.Invoke(D.Target(2),15);
    Exit;
  B449:
    begin D.Step(356); goto B356 end;
  B451:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 455;
    D.Invoke(D.Target(2),16);
    Exit;
  B455:
    begin D.Step(356); goto B356 end;
  B457:
    D.ResultWord(32);
    PC := 462;
    D.Invoke(D.Target(2),29);
    Exit;
  B462:
    begin D.Step(356); goto B356 end;
  B464:
    PC := 467;
    D.Invoke(D.Target(2),30);
    Exit;
  B467:
    begin D.Step(356); goto B356 end;
  B469:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 473;
    D.Invoke(D.Target(2),22);
    Exit;
  B473:
    begin D.Step(356); goto B356 end;
  B475:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 479;
    D.Invoke(D.Target(2),23);
    Exit;
  B479:
    begin D.Step(356); goto B356 end;
  B481:
    PC := 484;
    D.Invoke(D.Target(2),20);
    Exit;
  B484:
    begin D.Step(356); goto B356 end;
  B486:
    PC := 489;
    D.Invoke(D.Target(2),21);
    Exit;
  B489:
    begin D.Step(356); goto B356 end;
  B491:
    D.ResultWord(0);
    PC := 495;
    D.Invoke(D.Target(2),39);
    Exit;
  B495:
    begin D.Step(356); goto B356 end;
  B497:
    PC := 500;
    D.Invoke(D.Target(2),27);
    Exit;
  B500:
    begin D.Step(356); goto B356 end;
  B502:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 506;
    D.Invoke(D.Target(2),11);
    Exit;
  B506:
    begin D.Step(356); goto B356 end;
  B508:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 512;
    D.Invoke(D.Target(2),26);
    Exit;
  B512:
    begin D.Step(356); goto B356 end;
  B514:
    PC := 515;
    D.Enter(1,D.Frame^);
    Exit;
  B515:
    begin D.Step(356); goto B356 end;
  B517:
    PC := 518;
    D.Enter(3,D.Frame^);
    Exit;
  B518:
    begin D.Step(356); goto B356 end;
  B520:
    PC := 521;
    D.Enter(2,D.Frame^);
    Exit;
  B521:
    begin D.Step(356); goto B356 end;
  B523:
    PC := 526;
    D.Invoke(D.Target(4),5);
    Exit;
  B526:
    v1 := D.Argument();
    if v1=0 then begin D.Step(356); goto B356 end else begin D.Step(528); goto B528 end;
  B528:
    D.ReturnFrame();
    Exit;
  B529:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 533;
    D.Invoke(D.Target(2),24);
    Exit;
  B533:
    begin D.Step(356); goto B356 end;
  B535:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 539;
    D.Invoke(D.Target(2),25);
    Exit;
  B539:
    begin D.Step(356); goto B356 end;
  B541:
    v1 := D.Argument();
    begin D.Step(542); goto B542 end;
  B542:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 546;
    D.Invoke(D.Target(2),28);
    Exit;
  B546:
    begin D.Step(356); goto B356 end;
  end;
  procedure Routine0;
  label B548, B555, B562, B564, B582, B585, B589, B593, B597, B604, B606, B613, B616, B621, B625, B626, B629;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      548: goto B548;
      555: goto B555;
      562: goto B562;
      564: goto B564;
      582: goto B582;
      585: goto B585;
      589: goto B589;
      593: goto B593;
      597: goto B597;
      604: goto B604;
      606: goto B606;
      613: goto B613;
      616: goto B616;
      621: goto B621;
      625: goto B625;
      626: goto B626;
      629: goto B629;
    else D.Trap('invalid continuation') end;
  B548:
    v1 := D.ExternalWord(D.Target(1),3);
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(564); goto B564 end else begin D.Step(555); goto B555 end;
  B555:
    v1 := D.Pool()+398;
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 562;
    D.Invoke(D.Target(4),2);
    Exit;
  B562:
    begin D.Step(582); goto B582 end;
  B564:
    v1 := D.ExternalWord(D.Target(1),2);
    v2 := D.ExternalWord(D.Target(1),3);
    if (0<0) or (0>v2) then D.Trap('range');
    v3 := LongInt(Int64(0) + (0));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(Int64(v4)+1)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 582;
    D.Invoke(D.Target(4),2);
    Exit;
  B582:
    PC := 585;
    D.Invoke(D.Target(4),3);
    Exit;
  B585:
    D.ResultWord(1);
    PC := 589;
    D.Invoke(D.Target(2),80);
    Exit;
  B589:
    D.ResultWord(1);
    PC := 593;
    D.Invoke(D.Target(2),81);
    Exit;
  B593:
    D.ResultWord(0);
    PC := 597;
    D.Invoke(D.Target(3),11);
    Exit;
  B597:
    D.ResultWord(45);
    D.ResultWord(119);
    PC := 604;
    D.Invoke(D.Target(1),3);
    Exit;
  B604:
    v1 := D.Argument();
    if v1=0 then begin D.Step(613); goto B613 end else begin D.Step(606); goto B606 end;
  B606:
    v1 := D.Pool()+399;
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 613;
    D.Invoke(D.Target(4),2);
    Exit;
  B613:
    PC := 616;
    D.Invoke(D.Target(4),12);
    Exit;
  B616:
    v1 := D.ExternalWord(D.Target(5),21);
    D.Store(v1);
    PC := 621;
    D.IndirectCall();
    Exit;
  B621:
    D.ResultWord(0);
    PC := 625;
    D.Invoke(D.Target(4),11);
    Exit;
  B625:
    PC := 626;
    D.Enter(4,D.Frame^);
    Exit;
  B626:
    PC := 629;
    D.Invoke(D.Target(2),74);
    Exit;
  B629:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    20..149: Routine1;
    150..253: Routine2;
    254..349: Routine3;
    350..546: Routine4;
    548..629: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

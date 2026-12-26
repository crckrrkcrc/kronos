unit ExAot511_mcScan;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from pc/mcScan.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init511(var Image: TCodeModule);
procedure Run511(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init511(var Image: TCodeModule);
  const DataBytes: array[0..2055] of Byte = (
    109,99,83,99,97,110,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,
    0,0,0,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,1,1,1,1,1,1,1,
    1,1,0,0,0,0,0,1,0,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,
    1,1,1,0,0,0,0,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,
    1,1,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,
    0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,
    0,0,0,0,0,0,0,0,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,
    1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,
    1,1,1,1,1,1,1,0,37,100,0,0,36,42,42,42,42,42,42,36,0,0,0,0,116,111,111,32,109,97,110,121,
    32,105,100,101,110,116,105,102,105,101,114,115,0,0,0,0,36,73,68,69,78,84,36,0,60,61,0,0,62,61,0,0,
    60,60,0,0,62,62,0,0,46,46,0,0,58,61,0,0,117,110,107,110,111,119,110,32,115,121,109,98,111,108,32,35,
    37,100,0,0,166,6,0,0,182,7,0,0,182,7,0,0,182,7,0,0,182,7,0,0,179,6,0,0,188,6,0,0,
    197,6,0,0,206,6,0,0,215,6,0,0,228,6,0,0,241,6,0,0,250,6,0,0,3,7,0,0,12,7,0,0,
    21,7,0,0,34,7,0,0,56,7,0,0,47,7,0,0,65,7,0,0,74,7,0,0,83,7,0,0,92,7,0,0,
    101,7,0,0,110,7,0,0,119,7,0,0,128,7,0,0,137,7,0,0,146,7,0,0,168,7,0,0,155,7,0,0,
    0,0,0,0,80,9,0,0,84,9,0,0,84,9,0,0,84,9,0,0,84,9,0,0,84,9,0,0,84,9,0,0,
    84,9,0,0,84,9,0,0,84,9,0,0,84,9,0,0,84,9,0,0,84,9,0,0,84,9,0,0,84,9,0,0,
    84,9,0,0,84,9,0,0,84,9,0,0,84,9,0,0,84,9,0,0,84,9,0,0,84,9,0,0,84,9,0,0,
    84,9,0,0,84,9,0,0,84,9,0,0,84,9,0,0,84,9,0,0,84,9,0,0,84,9,0,0,70,9,0,0,
    84,9,0,0,86,9,0,0,226,8,0,0,12,8,0,0,81,8,0,0,84,9,0,0,84,9,0,0,52,8,0,0,
    12,8,0,0,209,8,0,0,72,8,0,0,19,8,0,0,15,8,0,0,67,8,0,0,85,8,0,0,122,8,0,0,
    23,8,0,0,9,8,0,0,9,8,0,0,9,8,0,0,9,8,0,0,9,8,0,0,9,8,0,0,9,8,0,0,
    9,8,0,0,9,8,0,0,9,8,0,0,104,8,0,0,62,8,0,0,169,8,0,0,77,8,0,0,140,8,0,0,
    226,8,0,0,84,9,0,0,226,8,0,0,226,8,0,0,226,8,0,0,226,8,0,0,226,8,0,0,226,8,0,0,
    226,8,0,0,226,8,0,0,226,8,0,0,226,8,0,0,226,8,0,0,226,8,0,0,226,8,0,0,226,8,0,0,
    226,8,0,0,226,8,0,0,226,8,0,0,226,8,0,0,226,8,0,0,226,8,0,0,226,8,0,0,226,8,0,0,
    226,8,0,0,226,8,0,0,226,8,0,0,226,8,0,0,27,8,0,0,84,9,0,0,32,8,0,0,47,8,0,0,
    226,8,0,0,84,9,0,0,226,8,0,0,226,8,0,0,226,8,0,0,226,8,0,0,226,8,0,0,226,8,0,0,
    226,8,0,0,226,8,0,0,226,8,0,0,226,8,0,0,226,8,0,0,226,8,0,0,226,8,0,0,226,8,0,0,
    226,8,0,0,226,8,0,0,226,8,0,0,226,8,0,0,226,8,0,0,226,8,0,0,226,8,0,0,226,8,0,0,
    226,8,0,0,226,8,0,0,226,8,0,0,226,8,0,0,37,8,0,0,57,8,0,0,42,8,0,0,84,9,0,0,
    84,9,0,0,84,9,0,0,84,9,0,0,84,9,0,0,84,9,0,0,84,9,0,0,84,9,0,0,84,9,0,0,
    84,9,0,0,84,9,0,0,84,9,0,0,84,9,0,0,84,9,0,0,84,9,0,0,84,9,0,0,84,9,0,0,
    84,9,0,0,84,9,0,0,84,9,0,0,84,9,0,0,84,9,0,0,84,9,0,0,84,9,0,0,84,9,0,0,
    84,9,0,0,84,9,0,0,84,9,0,0,84,9,0,0,84,9,0,0,84,9,0,0,84,9,0,0,84,9,0,0,
    84,9,0,0,84,9,0,0,84,9,0,0,84,9,0,0,84,9,0,0,84,9,0,0,84,9,0,0,84,9,0,0,
    84,9,0,0,84,9,0,0,84,9,0,0,84,9,0,0,84,9,0,0,84,9,0,0,84,9,0,0,84,9,0,0,
    84,9,0,0,84,9,0,0,84,9,0,0,84,9,0,0,84,9,0,0,84,9,0,0,84,9,0,0,84,9,0,0,
    84,9,0,0,84,9,0,0,84,9,0,0,84,9,0,0,84,9,0,0,84,9,0,0,84,9,0,0,84,9,0,0,
    84,9,0,0,226,8,0,0,226,8,0,0,226,8,0,0,226,8,0,0,226,8,0,0,226,8,0,0,226,8,0,0,
    226,8,0,0,226,8,0,0,226,8,0,0,226,8,0,0,226,8,0,0,226,8,0,0,226,8,0,0,226,8,0,0,
    226,8,0,0,226,8,0,0,226,8,0,0,226,8,0,0,226,8,0,0,226,8,0,0,226,8,0,0,226,8,0,0,
    226,8,0,0,226,8,0,0,226,8,0,0,226,8,0,0,226,8,0,0,226,8,0,0,226,8,0,0,84,9,0,0,
    84,9,0,0,226,8,0,0,226,8,0,0,226,8,0,0,226,8,0,0,226,8,0,0,226,8,0,0,226,8,0,0,
    226,8,0,0,226,8,0,0,226,8,0,0,226,8,0,0,226,8,0,0,226,8,0,0,226,8,0,0,226,8,0,0,
    226,8,0,0,226,8,0,0,226,8,0,0,226,8,0,0,226,8,0,0,226,8,0,0,226,8,0,0,226,8,0,0,
    226,8,0,0,226,8,0,0,226,8,0,0,226,8,0,0,226,8,0,0,226,8,0,0,226,8,0,0,66,89,0,0,
    73,70,0,0,68,79,0,0,79,70,0,0,73,78,0,0,84,79,0,0,79,82,0,0,67,79,68,69,0,0,0,0,
    70,79,82,0,68,73,86,0,69,78,68,0,77,79,68,0,78,79,84,0,83,69,84,0,86,65,82,0,67,65,83,69,
    0,0,0,0,69,76,83,69,0,0,0,0,69,88,73,84,0,0,0,0,70,82,79,77,0,0,0,0,76,79,79,80,
    0,0,0,0,84,72,69,78,0,0,0,0,84,89,80,69,0,0,0,0,87,73,84,72,0,0,0,0,65,82,82,65,
    89,0,0,0,66,69,71,73,78,0,0,0,67,79,78,83,84,0,0,0,69,76,83,73,70,0,0,0,85,78,84,73,
    76,0,0,0,87,72,73,76,69,0,0,0,69,88,80,79,82,84,0,0,73,77,80,79,82,84,0,0,77,79,68,85,
    76,69,0,0,82,69,67,79,82,68,0,0,82,69,80,69,65,84,0,0,80,79,73,78,84,69,82,0,82,69,84,85,
    82,78,0,0,80,82,79,67,69,68,85,82,69,0,0,0,70,79,82,87,65,82,68,0,81,85,65,76,73,70,73,69,
    68,0,0,0,68,69,70,73,78,73,84,73,79,78,0,0,65,78,68,0,83,69,81,0,86,65,76,0,73,77,80,76,
    69,77,69,78,84,65,84,73,79,78,0,0,68,89,78,65,82,82,0,0,82,69,77,0,80,65,67,75,69,68,0,0,
    42,49,0,0,42,50,0,0,37,115,32,37,115,0,0,0,239,244,236,225,228,235,225,46,0,0,0,0,32,45,45,32,
    34,37,115,34,0,0,0,0,0,0,0,0,0,0,0,0,32,37,115,0,230,225,244,225,236,248,238,239,46,32,235,207,
    205,208,201,204,209,195,201,209,32,208,210,197,210,215,193,206,193,0,0,0,255,12,0,0,253,5,0,0,244,4,0,0,
    232,7,0,0,210,7,0,0,10,12,0,0,46,12,0,0,27,12,0,0,107,12,0,0,120,12,0,0,148,12,0,0,
    87,6,0,0,156,12,0,0,202,12,0,0,124,0,0,0,192,0,0,0,210,0,0,0,234,0,0,0,218,1,0,0,
    3,3,0,0,187,3,0,0,36,4,0,0,79,5,0,0,54,6,0,0,90,9,0,0,103,9,0,0,246,10,0,0,
    80,11,0,0,107,11,0,0,108,11,0,0,214,11,0,0,32,0,0,0,64,0,0,0,29,0,0,0,78,0,0,0,
    7,0,0,0,64,0,0,0);

  begin with Image do begin
    Name := 'mcScan'; Path := Name+'.pas';
    Pool := 477; Procs := 31; Code := Procs;
    Multi := 3; Extra := 206;
    Globals := 42; SetLength(Imports,5);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 515;
    Imports[1].Target := 514;
    Imports[2].Target := 35;
    Imports[3].Target := 516;
    Imports[4].Target := 52;
  end end;

procedure Run511(var PC: Integer; const D: TDirectContext);
  procedure Routine14;
  label B124, B127, B132, B136, B145, B150, B156, B169, B174, B191;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      124: goto B124;
      127: goto B127;
      132: goto B132;
      136: goto B136;
      145: goto B145;
      150: goto B150;
      156: goto B156;
      169: goto B169;
      174: goto B174;
      191: goto B191;
    else D.Trap('invalid continuation') end;
  B124:
    D.Words[D.Global(20)] := 0;
    begin D.Step(127); goto B127 end;
  B127:
    v1 := D.Words[D.Global(15)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Store(v2);
    v3 := D.Words[D.Global(15)];
    D.ResultWord(v3);
    PC := 132;
    D.IndirectCall();
    Exit;
  B132:
    v1 := D.Words[D.Global(15)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    if v2=0 then begin D.Step(145); goto B145 end else begin D.Step(136); goto B136 end;
  B136:
    v1 := D.Global(18);
    v2 := D.Words[D.Global(15)];
    v3 := LongInt(Int64(v2) + (4));
    D.ForwardWords(v1,v3,2);
    begin D.Step(150); goto B150 end;
  B145:
    D.Words[D.Global(16)] := 30;
    D.ReturnFrame();
    Exit;
  B150:
    v1 := D.Global(23);
    Inc(D.Words[D.Check(v1)],1);
    D.Words[D.Global(22)] := 0;
    begin D.Step(156); goto B156 end;
  B156:
    v1 := D.Words[D.Global(18)];
    v2 := D.Words[D.Global(22)];
    v3 := D.Words[D.Global(19)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 = 32);
    if v5=0 then begin D.Step(174); goto B174 end else begin D.Step(169); goto B169 end;
  B169:
    v1 := D.Global(22);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(156); goto B156 end;
  B174:
    v1 := D.Words[D.Global(18)];
    v2 := D.Words[D.Global(22)];
    v3 := D.Words[D.Global(19)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    D.Words[D.Global(16)] := v4;
    v5 := D.Global(22);
    Inc(D.Words[D.Check(v5)],1);
    v6 := D.Words[D.Global(16)];
    if v6=0 then begin D.Step(127); goto B127 end else begin D.Step(191); goto B191 end;
  B191:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B192;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      192: goto B192;
    else D.Trap('invalid continuation') end;
  B192:
    v1 := D.Words[D.Global(16)];
    D.Words[D.Global(17)] := v1;
    v2 := D.Words[D.Global(18)];
    v3 := D.Words[D.Global(22)];
    v4 := D.Words[D.Global(19)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v2,v3)];
    D.Words[D.Global(16)] := v5;
    v6 := D.Global(22);
    Inc(D.Words[D.Check(v6)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B210, B232, B233;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      210: goto B210;
      232: goto B232;
      233: goto B233;
    else D.Trap('invalid continuation') end;
  B210:
    v1 := D.Words[D.Global(16)];
    D.Words[D.Global(17)] := v1;
    v2 := D.Words[D.Global(18)];
    v3 := D.Words[D.Global(22)];
    v4 := D.Words[D.Global(19)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v2,v3)];
    D.Words[D.Global(16)] := v5;
    v6 := D.Global(22);
    Inc(D.Words[D.Check(v6)],1);
    v7 := D.Words[D.Global(17)];
    v8 := Ord(v7=0);
    if v8=0 then begin D.Step(233); goto B233 end else begin D.Step(232); goto B232 end;
  B232:
    PC := 233;
    D.Enter(14,D.Frame^);
    Exit;
  B233:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B234, B244, B247, B248, B256, B257, B262, B274, B286, B298, B309, B321, B337, B349, B361, B362, B364, B374, B375, B384, B388, B390, B397, B398, B400, B411, B417, B427, B428, B430, B435, B440, B452, B454, B466, B471;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      234: goto B234;
      244: goto B244;
      247: goto B247;
      248: goto B248;
      256: goto B256;
      257: goto B257;
      262: goto B262;
      274: goto B274;
      286: goto B286;
      298: goto B298;
      309: goto B309;
      321: goto B321;
      337: goto B337;
      349: goto B349;
      361: goto B361;
      362: goto B362;
      364: goto B364;
      374: goto B374;
      375: goto B375;
      384: goto B384;
      388: goto B388;
      390: goto B390;
      397: goto B397;
      398: goto B398;
      400: goto B400;
      411: goto B411;
      417: goto B417;
      427: goto B427;
      428: goto B428;
      430: goto B430;
      435: goto B435;
      440: goto B440;
      452: goto B452;
      454: goto B454;
      466: goto B466;
      471: goto B471;
    else D.Trap('invalid continuation') end;
  B234:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(17)];
    v3 := Ord(v2 <> 46);
    if v3=0 then begin D.Step(247); goto B247 end else begin D.Step(244); goto B244 end;
  B244:
    D.Trap('TRAP 72');
    Exit;
  B247:
    PC := 248;
    D.Enter(15,D.Frame^);
    Exit;
  B248:
    D.Words[D.Global(2)] := 2;
    v1 := D.ExternalWord(D.Target(5),7);
    D.Store(v1);
    D.ResultWord(64);
    begin D.Step(256); goto B256 end;
  B256:
    D.ResultWord(14);
    begin D.Step(257); goto B257 end;
  B257:
    v1 := D.Global(6);
    D.ResultWord(1);
    D.ResultWord(0);
    D.ResultWord(v1);
    PC := 262;
    D.IndirectCall();
    Exit;
  B262:
    v1 := D.ExternalWord(D.Target(5),7);
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Check(D.Frame^+5);
    D.ResultWord(64);
    D.ResultWord(14);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(v3);
    PC := 274;
    D.IndirectCall();
    Exit;
  B274:
    v1 := D.ExternalWord(D.Target(5),7);
    D.Store(v1);
    v2 := D.Check(D.Frame^+6);
    D.ResultWord(64);
    D.ResultWord(14);
    D.ResultWord(1);
    D.ResultWord(0);
    D.ResultWord(v2);
    PC := 286;
    D.IndirectCall();
    Exit;
  B286:
    v1 := D.ExternalWord(D.Target(5),7);
    D.Store(v1);
    v2 := D.Check(D.Frame^+7);
    D.ResultWord(64);
    D.ResultWord(14);
    D.ResultWord(10);
    D.ResultWord(0);
    D.ResultWord(v2);
    PC := 298;
    D.IndirectCall();
    Exit;
  B298:
    v1 := D.Words[D.Global(17)];
    v2 := LongInt(Int64(v1) - (48));
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(1023) shr (v2 and 31)));
    if v3=0 then begin D.Step(364); goto B364 end else begin D.Step(309); goto B309 end;
  B309:
    v1 := D.ExternalWord(D.Target(5),7);
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Check(D.Frame^+6);
    D.ResultWord(54);
    D.ResultWord(14);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 321;
    D.IndirectCall();
    Exit;
  B321:
    v1 := D.ExternalWord(D.Target(5),7);
    D.Store(v1);
    v2 := D.Words[D.Global(17)];
    v3 := LongInt(Int64(v2) - (48));
    v4 := D.Check(D.Frame^+8);
    D.ResultWord(64);
    D.ResultWord(14);
    D.ResultWord(v3);
    D.ResultWord(0);
    D.ResultWord(v4);
    PC := 337;
    D.IndirectCall();
    Exit;
  B337:
    v1 := D.ExternalWord(D.Target(5),7);
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Check(D.Frame^+8);
    D.ResultWord(53);
    D.ResultWord(14);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 349;
    D.IndirectCall();
    Exit;
  B349:
    v1 := D.ExternalWord(D.Target(5),7);
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Check(D.Frame^+5);
    D.ResultWord(51);
    D.ResultWord(14);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 361;
    D.IndirectCall();
    Exit;
  B361:
    PC := 362;
    D.Enter(15,D.Frame^);
    Exit;
  B362:
    begin D.Step(298); goto B298 end;
  B364:
    v1 := D.Words[D.Global(17)];
    v2 := v1 and not (32);
    v3 := Ord(v2 = 69);
    if v3=0 then begin D.Step(471); goto B471 end else begin D.Step(374); goto B374 end;
  B374:
    PC := 375;
    D.Enter(15,D.Frame^);
    Exit;
  B375:
    D.Words[D.Check(D.Frame^+10)] := 1;
    v1 := D.Words[D.Global(17)];
    v2 := Ord(v1 = 45);
    if v2=0 then begin D.Step(390); goto B390 end else begin D.Step(384); goto B384 end;
  B384:
    v1 := -(1);
    D.Words[D.Check(D.Frame^+10)] := v1;
    PC := 388;
    D.Enter(15,D.Frame^);
    Exit;
  B388:
    begin D.Step(398); goto B398 end;
  B390:
    v1 := D.Words[D.Global(17)];
    v2 := Ord(v1 = 43);
    if v2=0 then begin D.Step(398); goto B398 end else begin D.Step(397); goto B397 end;
  B397:
    PC := 398;
    D.Enter(15,D.Frame^);
    Exit;
  B398:
    D.Words[D.Check(D.Frame^+9)] := 0;
    begin D.Step(400); goto B400 end;
  B400:
    v1 := D.Words[D.Global(17)];
    v2 := LongInt(Int64(v1) - (48));
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(1023) shr (v2 and 31)));
    if v3=0 then begin D.Step(430); goto B430 end else begin D.Step(411); goto B411 end;
  B411:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 < 255);
    if v2=0 then begin D.Step(427); goto B427 end else begin D.Step(417); goto B417 end;
  B417:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) * (10));
    v3 := D.Words[D.Global(17)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := LongInt(Int64(v4) - (48));
    D.Words[D.Check(D.Frame^+9)] := v5;
    begin D.Step(427); goto B427 end;
  B427:
    PC := 428;
    D.Enter(15,D.Frame^);
    Exit;
  B428:
    begin D.Step(400); goto B400 end;
  B430:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(471); goto B471 end else begin D.Step(435); goto B435 end;
  B435:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(454); goto B454 end else begin D.Step(440); goto B440 end;
  B440:
    v1 := D.ExternalWord(D.Target(5),7);
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Check(D.Frame^+5);
    D.ResultWord(53);
    D.ResultWord(14);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 452;
    D.IndirectCall();
    Exit;
  B452:
    begin D.Step(466); goto B466 end;
  B454:
    v1 := D.ExternalWord(D.Target(5),7);
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Check(D.Frame^+5);
    D.ResultWord(54);
    D.ResultWord(14);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 466;
    D.IndirectCall();
    Exit;
  B466:
    v1 := D.Check(D.Frame^+9);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(430); goto B430 end;
  B471:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(6)] := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B474, B490, B509, B513, B520, B526, B538, B542, B551, B552, B555, B564, B568, B572, B581, B587, B591, B593, B610, B619, B623, B625, B629, B637, B640, B652, B656, B662, B665, B674, B678, B684, B693, B696, B703, B706, B707, B713, B714, B717, B720, B722, B723, B729, B733, B735, B736, B739, B743, B745, B751, B754, B757, B760, B763, B765, B768, B770;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      474: goto B474;
      490: goto B490;
      509: goto B509;
      513: goto B513;
      520: goto B520;
      526: goto B526;
      538: goto B538;
      542: goto B542;
      551: goto B551;
      552: goto B552;
      555: goto B555;
      564: goto B564;
      568: goto B568;
      572: goto B572;
      581: goto B581;
      587: goto B587;
      591: goto B591;
      593: goto B593;
      610: goto B610;
      619: goto B619;
      623: goto B623;
      625: goto B625;
      629: goto B629;
      637: goto B637;
      640: goto B640;
      652: goto B652;
      656: goto B656;
      662: goto B662;
      665: goto B665;
      674: goto B674;
      678: goto B678;
      684: goto B684;
      693: goto B693;
      696: goto B696;
      703: goto B703;
      706: goto B706;
      707: goto B707;
      713: goto B713;
      714: goto B714;
      717: goto B717;
      720: goto B720;
      722: goto B722;
      723: goto B723;
      729: goto B729;
      733: goto B733;
      735: goto B735;
      736: goto B736;
      739: goto B739;
      743: goto B743;
      745: goto B745;
      751: goto B751;
      754: goto B754;
      757: goto B757;
      760: goto B760;
      763: goto B763;
      765: goto B765;
      768: goto B768;
      770: goto B770;
    else D.Trap('invalid continuation') end;
  B474:
    D.Reserve(9);
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+9)] := 1;
    D.Words[D.Check(D.Frame^+10)] := 1;
    D.Words[D.Check(D.Frame^+11)] := 1;
    D.Words[D.Global(2)] := 1;
    begin D.Step(490); goto B490 end;
  B490:
    v1 := D.Words[D.Global(17)];
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := LongInt(Int64(v1) - (48));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := v3 and not (32);
    D.Words[D.Check(D.Frame^+12)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := Ord((Cardinal(v5)<32) and Odd(Cardinal(255) shr (v5 and 31)));
    if v6=0 then begin D.Step(513); goto B513 end else begin D.Step(509); goto B509 end;
  B509:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    begin D.Step(542); goto B542 end;
  B513:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(768) shr (v1 and 31)));
    if v2=0 then begin D.Step(526); goto B526 end else begin D.Step(520); goto B520 end;
  B520:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    D.Words[D.Check(D.Frame^+10)] := 0;
    begin D.Step(542); goto B542 end;
  B526:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := LongInt(Int64(v1) - (55));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(64512) shr (v2 and 31)));
    if v3=0 then begin D.Step(542); goto B542 end else begin D.Step(538); goto B538 end;
  B538:
    D.Words[D.Check(D.Frame^+10)] := 0;
    D.Words[D.Check(D.Frame^+11)] := 0;
    begin D.Step(542); goto B542 end;
  B542:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(65535) shr (v1 and 31)));
    v3 := Ord(v2=0);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(684); goto B684 end else begin D.Step(551); goto B551 end;
  B551:
    PC := 552;
    D.Enter(15,D.Frame^);
    Exit;
  B552:
    v1 := D.Words[D.Check(D.Frame^+10)];
    if v1=0 then begin D.Step(637); goto B637 end else begin D.Step(555); goto B555 end;
  B555:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(RolDWord(Cardinal(v1),3 and 31));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := v2 and (7);
    if v3=0 then begin D.Step(568); goto B568 end else begin D.Step(564); goto B564 end;
  B564:
    D.Words[D.Check(D.Frame^+10)] := 0;
    begin D.Step(572); goto B572 end;
  B568:
    v1 := D.Check(D.Frame^+6);
    v2 := D.Words[D.Check(D.Frame^+7)];
    Inc(D.Words[D.Check(v1)],v2);
    begin D.Step(572); goto B572 end;
  B572:
    v1 := D.Words[D.Global(17)];
    v2 := v1 and not (32);
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    if v3=0 then begin D.Step(637); goto B637 end else begin D.Step(581); goto B581 end;
  B581:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 = 66);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(591); goto B591 end end else begin D.Step(587); goto B587 end;
  B587:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 = 67);
    D.ResultWord(v2);
    begin D.Step(591); goto B591 end;
  B591:
    v1 := D.Argument();
    if v1=0 then begin D.Step(637); goto B637 end else begin D.Step(593); goto B593 end;
  B593:
    v1 := D.Words[D.Global(16)];
    v2 := v1 and not (32);
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := D.Words[D.Global(16)];
    v4 := LongInt(Int64(v3) - (48));
    v5 := Ord((Cardinal(v4)<32) and Odd(Cardinal(1023) shr (v4 and 31)));
    if v5<>0 then begin D.ResultWord(1); begin D.Step(623); goto B623 end end else begin D.Step(610); goto B610 end;
  B610:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := LongInt(Int64(v1) - (65));
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(63) shr (v2 and 31)));
    if v3<>0 then begin D.ResultWord(1); begin D.Step(623); goto B623 end end else begin D.Step(619); goto B619 end;
  B619:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 = 72);
    D.ResultWord(v2);
    begin D.Step(623); goto B623 end;
  B623:
    v1 := D.Argument();
    if v1=0 then begin D.Step(629); goto B629 end else begin D.Step(625); goto B625 end;
  B625:
    D.Words[D.Check(D.Frame^+10)] := 0;
    begin D.Step(637); goto B637 end;
  B629:
    v1 := D.Words[D.Global(17)];
    v2 := v1 and not (32);
    D.Words[D.Check(D.Frame^+12)] := v2;
    begin D.Step(684); goto B684 end;
  B637:
    v1 := D.Words[D.Check(D.Frame^+11)];
    if v1=0 then begin D.Step(662); goto B662 end else begin D.Step(640); goto B640 end;
  B640:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := -(2);
    v3 := LongInt(RorDWord(Cardinal(v2),1 and 31));
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := LongInt(Int64(v3) - (v4));
    v6 := KronosDivide(v5,10,kdDiv);
    v7 := Ord(v1 > v6);
    if v7=0 then begin D.Step(656); goto B656 end else begin D.Step(652); goto B652 end;
  B652:
    D.Words[D.Check(D.Frame^+11)] := 0;
    begin D.Step(662); goto B662 end;
  B656:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) * (10));
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Int64(v2) + (v3));
    D.Words[D.Check(D.Frame^+4)] := v4;
    begin D.Step(662); goto B662 end;
  B662:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=0 then begin D.Step(490); goto B490 end else begin D.Step(665); goto B665 end;
  B665:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(RolDWord(Cardinal(v1),4 and 31));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := v2 and (15);
    if v3=0 then begin D.Step(678); goto B678 end else begin D.Step(674); goto B674 end;
  B674:
    D.Words[D.Check(D.Frame^+9)] := 0;
    begin D.Step(490); goto B490 end;
  B678:
    v1 := D.Check(D.Frame^+5);
    v2 := D.Words[D.Check(D.Frame^+8)];
    Inc(D.Words[D.Check(v1)],v2);
    begin D.Step(490); goto B490 end;
  B684:
    D.Words[D.Global(6)] := 1;
    v1 := D.Words[D.Global(17)];
    v2 := Ord(v1 = 46);
    if v2=0 then begin D.Step(707); goto B707 end else begin D.Step(693); goto B693 end;
  B693:
    v1 := D.Words[D.Check(D.Frame^+11)];
    if v1=0 then begin D.Step(707); goto B707 end else begin D.Step(696); goto B696 end;
  B696:
    v1 := D.Words[D.Global(16)];
    v2 := Ord(v1 <> 46);
    if v2=0 then begin D.Step(707); goto B707 end else begin D.Step(703); goto B703 end;
  B703:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 706;
    D.Enter(17,D.Frame^);
    Exit;
  B706:
    D.ReturnFrame();
    Exit;
  B707:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 = 72);
    if v2=0 then begin D.Step(723); goto B723 end else begin D.Step(713); goto B713 end;
  B713:
    PC := 714;
    D.Enter(15,D.Frame^);
    Exit;
  B714:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=0 then begin D.Step(720); goto B720 end else begin D.Step(717); goto B717 end;
  B717:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(6)] := v1;
    D.ReturnFrame();
    Exit;
  B720:
    D.ResultWord(12);
    PC := 722;
    D.Enter(5,D.Frame^);
    Exit;
  B722:
    D.ReturnFrame();
    Exit;
  B723:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 = 66);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(733); goto B733 end end else begin D.Step(729); goto B729 end;
  B729:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 = 67);
    D.ResultWord(v2);
    begin D.Step(733); goto B733 end;
  B733:
    v1 := D.Argument();
    if v1=0 then begin D.Step(754); goto B754 end else begin D.Step(735); goto B735 end;
  B735:
    PC := 736;
    D.Enter(15,D.Frame^);
    Exit;
  B736:
    v1 := D.Words[D.Check(D.Frame^+10)];
    if v1=0 then begin D.Step(743); goto B743 end else begin D.Step(739); goto B739 end;
  B739:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Global(6)] := v1;
    begin D.Step(745); goto B745 end;
  B743:
    D.ResultWord(12);
    PC := 745;
    D.Enter(5,D.Frame^);
    Exit;
  B745:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 = 67);
    if v2=0 then begin D.Step(770); goto B770 end else begin D.Step(751); goto B751 end;
  B751:
    D.Words[D.Global(2)] := 3;
    D.ReturnFrame();
    Exit;
  B754:
    v1 := D.Words[D.Check(D.Frame^+11)];
    if v1=0 then begin D.Step(760); goto B760 end else begin D.Step(757); goto B757 end;
  B757:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(6)] := v1;
    D.ReturnFrame();
    Exit;
  B760:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=0 then begin D.Step(768); goto B768 end else begin D.Step(763); goto B763 end;
  B763:
    D.ResultWord(3);
    PC := 765;
    D.Enter(5,D.Frame^);
    Exit;
  B765:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(6)] := v1;
    D.ReturnFrame();
    Exit;
  B768:
    D.ResultWord(12);
    PC := 770;
    D.Enter(5,D.Frame^);
    Exit;
  B770:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B771, B780, B783, B785, B798, B800, B805, B807, B814, B816, B822, B825, B829, B836, B838, B843, B848, B852, B859, B861, B863, B870, B877, B889, B891, B897, B903, B909, B911, B918, B920, B932, B939, B941, B953, B954;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      771: goto B771;
      780: goto B780;
      783: goto B783;
      785: goto B785;
      798: goto B798;
      800: goto B800;
      805: goto B805;
      807: goto B807;
      814: goto B814;
      816: goto B816;
      822: goto B822;
      825: goto B825;
      829: goto B829;
      836: goto B836;
      838: goto B838;
      843: goto B843;
      848: goto B848;
      852: goto B852;
      859: goto B859;
      861: goto B861;
      863: goto B863;
      870: goto B870;
      877: goto B877;
      889: goto B889;
      891: goto B891;
      897: goto B897;
      903: goto B903;
      909: goto B909;
      911: goto B911;
      918: goto B918;
      920: goto B920;
      932: goto B932;
      939: goto B939;
      941: goto B941;
      953: goto B953;
      954: goto B954;
    else D.Trap('invalid continuation') end;
  B771:
    D.Reserve(2);
    v1 := D.Words[D.Global(17)];
    v2 := Ord(v1 <> 36);
    if v2=0 then begin D.Step(783); goto B783 end else begin D.Step(780); goto B780 end;
  B780:
    D.Trap('TRAP 72');
    Exit;
  B783:
    PC := 785;
    D.Enter(16,D.Frame^);
    Exit;
  B785:
    v1 := D.Words[D.Global(17)];
    v2 := v1 and not (32);
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Global(17)];
    v4 := Ord(v3 = 60);
    if v4=0 then begin D.Step(807); goto B807 end else begin D.Step(798); goto B798 end;
  B798:
    PC := 800;
    D.Enter(16,D.Frame^);
    Exit;
  B800:
    v1 := D.Words[D.Global(14)];
    v2 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 805;
    D.Invoke(D.Target(4),15);
    Exit;
  B805:
    begin D.Step(785); goto B785 end;
  B807:
    v1 := D.Words[D.Global(17)];
    v2 := Ord(v1 = 62);
    if v2=0 then begin D.Step(829); goto B829 end else begin D.Step(814); goto B814 end;
  B814:
    PC := 816;
    D.Enter(16,D.Frame^);
    Exit;
  B816:
    v1 := D.Words[D.Global(14)];
    v2 := D.Global(3);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 822;
    D.Invoke(D.Target(4),16);
    Exit;
  B822:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(785); goto B785 end else begin D.Step(825); goto B825 end;
  B825:
    v1 := D.Words[D.Global(13)];
    D.Words[D.Global(3)] := v1;
    begin D.Step(785); goto B785 end;
  B829:
    v1 := D.Words[D.Global(17)];
    v2 := Ord(v1 = 33);
    if v2=0 then begin D.Step(852); goto B852 end else begin D.Step(836); goto B836 end;
  B836:
    PC := 838;
    D.Enter(16,D.Frame^);
    Exit;
  B838:
    v1 := D.Global(14);
    D.ResultWord(v1);
    PC := 843;
    D.Invoke(D.Target(4),14);
    Exit;
  B843:
    v1 := D.Global(14);
    D.ResultWord(v1);
    PC := 848;
    D.Invoke(D.Target(4),12);
    Exit;
  B848:
    v1 := D.Words[D.Global(13)];
    D.Words[D.Global(3)] := v1;
    begin D.Step(785); goto B785 end;
  B852:
    v1 := D.Words[D.Global(17)];
    v2 := Ord(v1 = 43);
    if v2=0 then begin D.Step(897); goto B897 end else begin D.Step(859); goto B859 end;
  B859:
    PC := 861;
    D.Enter(16,D.Frame^);
    Exit;
  B861:
    D.Words[D.Check(D.Frame^+5)] := 0;
    begin D.Step(863); goto B863 end;
  B863:
    v1 := D.Words[D.Global(17)];
    v2 := Ord(v1 >= 48);
    if v2=0 then begin D.Step(891); goto B891 end else begin D.Step(870); goto B870 end;
  B870:
    v1 := D.Words[D.Global(17)];
    v2 := Ord(v1 <= 57);
    if v2=0 then begin D.Step(891); goto B891 end else begin D.Step(877); goto B877 end;
  B877:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) * (10));
    v3 := D.Words[D.Global(17)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := LongInt(Int64(v4) - (48));
    D.Words[D.Check(D.Frame^+5)] := v5;
    PC := 889;
    D.Enter(16,D.Frame^);
    Exit;
  B889:
    begin D.Step(863); goto B863 end;
  B891:
    v1 := D.Global(12);
    v2 := D.Words[D.Check(D.Frame^+5)];
    Inc(D.Words[D.Check(v1)],v2);
    begin D.Step(785); goto B785 end;
  B897:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 >= 65);
    if v2=0 then begin D.Step(954); goto B954 end else begin D.Step(903); goto B903 end;
  B903:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 90);
    if v2=0 then begin D.Step(954); goto B954 end else begin D.Step(909); goto B909 end;
  B909:
    PC := 911;
    D.Enter(16,D.Frame^);
    Exit;
  B911:
    v1 := D.Words[D.Global(17)];
    v2 := Ord(v1 = 43);
    if v2=0 then begin D.Step(932); goto B932 end else begin D.Step(918); goto B918 end;
  B918:
    PC := 920;
    D.Enter(16,D.Frame^);
    Exit;
  B920:
    v1 := D.Global(3);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) - (65));
    if (v3<0) or (v3>31) then D.Trap('range');
    v4 := D.Check(v1);
    if Cardinal(v3)>31 then D.Trap('set element');
    D.Words[v4] := D.Words[v4] or (1 shl v3);
    begin D.Step(785); goto B785 end;
  B932:
    v1 := D.Words[D.Global(17)];
    v2 := Ord(v1 = 45);
    if v2=0 then begin D.Step(953); goto B953 end else begin D.Step(939); goto B939 end;
  B939:
    PC := 941;
    D.Enter(16,D.Frame^);
    Exit;
  B941:
    v1 := D.Global(3);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) - (65));
    if (v3<0) or (v3>31) then D.Trap('range');
    v4 := D.Check(v1);
    if Cardinal(v3)>31 then D.Trap('set element');
    D.Words[v4] := D.Words[v4] and not (1 shl v3);
    begin D.Step(785); goto B785 end;
  B953:
    D.ReturnFrame();
    Exit;
  B954:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B955, B970, B973, B975, B982, B984, B991, B995, B1002, B1004, B1011, B1013, B1015, B1022, B1024, B1026, B1033, B1049, B1052, B1055, B1056, B1058;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      955: goto B955;
      970: goto B970;
      973: goto B973;
      975: goto B975;
      982: goto B982;
      984: goto B984;
      991: goto B991;
      995: goto B995;
      1002: goto B1002;
      1004: goto B1004;
      1011: goto B1011;
      1013: goto B1013;
      1015: goto B1015;
      1022: goto B1022;
      1024: goto B1024;
      1026: goto B1026;
      1033: goto B1033;
      1049: goto B1049;
      1052: goto B1052;
      1055: goto B1055;
      1056: goto B1056;
      1058: goto B1058;
    else D.Trap('invalid continuation') end;
  B955:
    D.Reserve(1);
    v1 := D.Words[D.Global(21)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(9)];
    D.Words[D.Global(21)] := v2;
    v3 := D.Words[D.Global(17)];
    v4 := Ord(v3 <> 42);
    if v4=0 then begin D.Step(973); goto B973 end else begin D.Step(970); goto B970 end;
  B970:
    D.Trap('TRAP 72');
    Exit;
  B973:
    PC := 975;
    D.Enter(16,D.Frame^);
    Exit;
  B975:
    v1 := D.Words[D.Global(17)];
    v2 := Ord(v1 = 42);
    if v2=0 then begin D.Step(995); goto B995 end else begin D.Step(982); goto B982 end;
  B982:
    PC := 984;
    D.Enter(16,D.Frame^);
    Exit;
  B984:
    v1 := D.Words[D.Global(17)];
    v2 := Ord(v1 = 41);
    if v2=0 then begin D.Step(975); goto B975 end else begin D.Step(991); goto B991 end;
  B991:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(21)] := v1;
    D.ReturnFrame();
    Exit;
  B995:
    v1 := D.Words[D.Global(17)];
    v2 := Ord(v1 = 40);
    if v2=0 then begin D.Step(1015); goto B1015 end else begin D.Step(1002); goto B1002 end;
  B1002:
    PC := 1004;
    D.Enter(16,D.Frame^);
    Exit;
  B1004:
    v1 := D.Words[D.Global(17)];
    v2 := Ord(v1 = 42);
    if v2=0 then begin D.Step(975); goto B975 end else begin D.Step(1011); goto B1011 end;
  B1011:
    PC := 1013;
    D.Enter(20,D.Frame^);
    Exit;
  B1013:
    begin D.Step(975); goto B975 end;
  B1015:
    v1 := D.Words[D.Global(17)];
    v2 := Ord(v1 = 36);
    if v2=0 then begin D.Step(1026); goto B1026 end else begin D.Step(1022); goto B1022 end;
  B1022:
    PC := 1024;
    D.Enter(19,D.Frame^);
    Exit;
  B1024:
    begin D.Step(975); goto B975 end;
  B1026:
    v1 := D.Words[D.Global(17)];
    v2 := Ord(v1 = 30);
    if v2=0 then begin D.Step(1052); goto B1052 end else begin D.Step(1033); goto B1033 end;
  B1033:
    v1 := D.Pool()+66;
    v2 := D.Reserve(1);
    D.ResultWord(2);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.SaveValues();
    D.Store(v2);
    v3 := D.Take();
    v4 := D.Words[D.Global(21)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    D.RestoreValues(v3);
    D.ResultWord(0);
    PC := 1049;
    D.Enter(9,D.Frame^);
    Exit;
  B1049:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B1052:
    v1 := D.Words[D.Global(4)];
    if v1=0 then begin D.Step(1056); goto B1056 end else begin D.Step(1055); goto B1055 end;
  B1055:
    D.ReturnFrame();
    Exit;
  B1056:
    PC := 1058;
    D.Enter(16,D.Frame^);
    Exit;
  B1058:
    begin D.Step(975); goto B975 end;
  end;
  procedure Routine21;
  label B1060, B1064, B1068, B1072, B1078, B1084, B1095, B1096, B1098, B1103, B1109, B1111, B1113, B1118, B1119, B1121, B1128, B1131, B1133, B1135, B1137, B1144, B1151, B1152, B1157, B1159, B1165, B1175, B1180, B1181, B1188, B1191, B1193, B1195, B1197, B1204, B1211, B1223, B1229, B1231, B1233, B1238, B1245, B1251, B1267;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1060: goto B1060;
      1064: goto B1064;
      1068: goto B1068;
      1072: goto B1072;
      1078: goto B1078;
      1084: goto B1084;
      1095: goto B1095;
      1096: goto B1096;
      1098: goto B1098;
      1103: goto B1103;
      1109: goto B1109;
      1111: goto B1111;
      1113: goto B1113;
      1118: goto B1118;
      1119: goto B1119;
      1121: goto B1121;
      1128: goto B1128;
      1131: goto B1131;
      1133: goto B1133;
      1135: goto B1135;
      1137: goto B1137;
      1144: goto B1144;
      1151: goto B1151;
      1152: goto B1152;
      1157: goto B1157;
      1159: goto B1159;
      1165: goto B1165;
      1175: goto B1175;
      1180: goto B1180;
      1181: goto B1181;
      1188: goto B1188;
      1191: goto B1191;
      1193: goto B1193;
      1195: goto B1195;
      1197: goto B1197;
      1204: goto B1204;
      1211: goto B1211;
      1223: goto B1223;
      1229: goto B1229;
      1231: goto B1231;
      1233: goto B1233;
      1238: goto B1238;
      1245: goto B1245;
      1251: goto B1251;
      1267: goto B1267;
    else D.Trap('invalid continuation') end;
  B1060:
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+4)] := 0;
    begin D.Step(1064); goto B1064 end;
  B1064:
    v1 := D.Words[D.Global(17)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    PC := 1068;
    D.Enter(15,D.Frame^);
    Exit;
  B1068:
    v1 := D.Words[D.Global(17)];
    if v1=0 then begin D.Step(1098); goto B1098 end else begin D.Step(1072); goto B1072 end;
  B1072:
    v1 := D.Words[D.Global(17)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(1098); goto B1098 end else begin D.Step(1078); goto B1078 end;
  B1078:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 255);
    if v2=0 then begin D.Step(1095); goto B1095 end else begin D.Step(1084); goto B1084 end;
  B1084:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Words[D.Global(17)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v3);
    v4 := D.Check(D.Frame^+4);
    Inc(D.Words[D.Check(v4)],1);
    begin D.Step(1095); goto B1095 end;
  B1095:
    PC := 1096;
    D.Enter(15,D.Frame^);
    Exit;
  B1096:
    begin D.Step(1068); goto B1068 end;
  B1098:
    v1 := D.Words[D.Global(17)];
    v2 := Ord(v1=0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1109); goto B1109 end end else begin D.Step(1103); goto B1103 end;
  B1103:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := Ord(v2 >= 255);
    D.ResultWord(v3);
    begin D.Step(1109); goto B1109 end;
  B1109:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1113); goto B1113 end else begin D.Step(1111); goto B1111 end;
  B1111:
    D.ResultWord(4);
    PC := 1113;
    D.Enter(5,D.Frame^);
    Exit;
  B1113:
    v1 := D.Words[D.Global(17)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1119); goto B1119 end else begin D.Step(1118); goto B1118 end;
  B1118:
    PC := 1119;
    D.Enter(14,D.Frame^);
    Exit;
  B1119:
    PC := 1121;
    D.Enter(16,D.Frame^);
    Exit;
  B1121:
    v1 := D.Words[D.Global(17)];
    v2 := Ord(v1 = 32);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1131); goto B1131 end end else begin D.Step(1128); goto B1128 end;
  B1128:
    v1 := D.Words[D.Global(17)];
    v2 := Ord(v1=0);
    D.ResultWord(v2);
    begin D.Step(1131); goto B1131 end;
  B1131:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1137); goto B1137 end else begin D.Step(1133); goto B1133 end;
  B1133:
    PC := 1135;
    D.Enter(16,D.Frame^);
    Exit;
  B1135:
    begin D.Step(1121); goto B1121 end;
  B1137:
    v1 := D.Words[D.Global(17)];
    v2 := Ord(v1 >= 48);
    if v2=0 then begin D.Step(1197); goto B1197 end else begin D.Step(1144); goto B1144 end;
  B1144:
    v1 := D.Words[D.Global(17)];
    v2 := Ord(v1 <= 57);
    if v2=0 then begin D.Step(1197); goto B1197 end else begin D.Step(1151); goto B1151 end;
  B1151:
    PC := 1152;
    D.Enter(3,D.Frame^);
    Exit;
  B1152:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1 <> 3);
    if v2=0 then begin D.Step(1159); goto B1159 end else begin D.Step(1157); goto B1157 end;
  B1157:
    D.ResultWord(4);
    PC := 1159;
    D.Enter(5,D.Frame^);
    Exit;
  B1159:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 255);
    if v2=0 then begin D.Step(1175); goto B1175 end else begin D.Step(1165); goto B1165 end;
  B1165:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Words[D.Global(6)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v3);
    v4 := D.Check(D.Frame^+4);
    Inc(D.Words[D.Check(v4)],1);
    begin D.Step(1175); goto B1175 end;
  B1175:
    v1 := D.Words[D.Global(17)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1181); goto B1181 end else begin D.Step(1180); goto B1180 end;
  B1180:
    PC := 1181;
    D.Enter(14,D.Frame^);
    Exit;
  B1181:
    v1 := D.Words[D.Global(17)];
    v2 := Ord(v1 = 32);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1191); goto B1191 end end else begin D.Step(1188); goto B1188 end;
  B1188:
    v1 := D.Words[D.Global(17)];
    v2 := Ord(v1=0);
    D.ResultWord(v2);
    begin D.Step(1191); goto B1191 end;
  B1191:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1137); goto B1137 end else begin D.Step(1193); goto B1193 end;
  B1193:
    PC := 1195;
    D.Enter(16,D.Frame^);
    Exit;
  B1195:
    begin D.Step(1181); goto B1181 end;
  B1197:
    v1 := D.Words[D.Global(17)];
    v2 := Ord(v1 <> 34);
    if v2=0 then begin D.Step(1064); goto B1064 end else begin D.Step(1204); goto B1204 end;
  B1204:
    v1 := D.Words[D.Global(17)];
    v2 := Ord(v1 <> 39);
    if v2=0 then begin D.Step(1064); goto B1064 end else begin D.Step(1211); goto B1211 end;
  B1211:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>255) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    v3 := D.Words[D.Global(17)];
    v4 := Ord(v3=0);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(1229); goto B1229 end end else begin D.Step(1223); goto B1223 end;
  B1223:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := Ord(v2 >= 255);
    D.ResultWord(v3);
    begin D.Step(1229); goto B1229 end;
  B1229:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1233); goto B1233 end else begin D.Step(1231); goto B1231 end;
  B1231:
    D.ResultWord(4);
    PC := 1233;
    D.Enter(5,D.Frame^);
    Exit;
  B1233:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(1245); goto B1245 end else begin D.Step(1238); goto B1238 end;
  B1238:
    D.Words[D.Global(2)] := 3;
    v1 := D.Words[D.Global(7)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    D.Words[D.Global(6)] := v2;
    D.ReturnFrame();
    Exit;
  B1245:
    D.Words[D.Global(2)] := 4;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Global(8)] := v2;
    begin D.Step(1251); goto B1251 end;
  B1251:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>255) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    v3 := D.Check(D.Frame^+4);
    Inc(D.Words[D.Check(v3)],1);
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := v4 and (3);
    v6 := Ord(v5=0);
    if v6=0 then begin D.Step(1251); goto B1251 end else begin D.Step(1267); goto B1267 end;
  B1267:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B1268, B1288, B1307, B1312, B1321, B1323, B1328, B1336, B1352;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      1268: goto B1268;
      1288: goto B1288;
      1307: goto B1307;
      1312: goto B1312;
      1321: goto B1321;
      1323: goto B1323;
      1328: goto B1328;
      1336: goto B1336;
      1352: goto B1352;
    else D.Trap('invalid continuation') end;
  B1268:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v4 := D.Words[D.Global(27)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Global(28)];
    if (v5<0) or (v5>v6) then D.Trap('range');
    v7 := D.Words[D.Check(Int64(v4)+(v5))];
    D.Words[D.Check(D.Frame^+8)] := v7;
    v8 := Ord(v7 = 2147483520);
    if v8=0 then begin D.Step(1307); goto B1307 end else begin D.Step(1288); goto B1288 end;
  B1288:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+67;
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (8<0) or (8>v3) then D.Trap('range');
    v4 := LongInt(Int64(8) + (4));
    v5 := SarLongInt(v4,2 and 31);
    D.ForwardWords(v1,v2,v5);
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    if (1<0) or (1>v7) then D.Trap('range');
    D.Bytes[D.ByteIndex(v6,1)] := Byte(0);
    D.ReturnFrame();
    Exit;
  B1307:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(1321); goto B1321 end else begin D.Step(1312); goto B1312 end;
  B1312:
    v1 := D.Words[D.Global(29)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := Abs(v2);
    if (v3<0) or (v3>77) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    D.Words[D.Check(D.Frame^+8)] := v4;
    begin D.Step(1321); goto B1321 end;
  B1321:
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(1323); goto B1323 end;
  B1323:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(1352); goto B1352 end else begin D.Step(1328); goto B1328 end;
  B1328:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    if v3=0 then begin D.Step(1352); goto B1352 end else begin D.Step(1336); goto B1336 end;
  B1336:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    if (v5<0) or (v5>255) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v4,v5)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v6);
    v7 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v7)],1);
    begin D.Step(1323); goto B1323 end;
  B1352:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine22;
  label B1359, B1372, B1385, B1401, B1408, B1416, B1419, B1447, B1457, B1468, B1470, B1475, B1492, B1499, B1505, B1507;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      1359: goto B1359;
      1372: goto B1372;
      1385: goto B1385;
      1401: goto B1401;
      1408: goto B1408;
      1416: goto B1416;
      1419: goto B1419;
      1447: goto B1447;
      1457: goto B1457;
      1468: goto B1468;
      1470: goto B1470;
      1475: goto B1475;
      1492: goto B1492;
      1499: goto B1499;
      1505: goto B1505;
      1507: goto B1507;
    else D.Trap('invalid continuation') end;
  B1359:
    D.SaveValues();
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := v1 and (2047);
    D.Words[D.Check(D.Frame^+4)] := v2;
    D.Words[D.Check(D.Frame^+9)] := 1;
    begin D.Step(1372); goto B1372 end;
  B1372:
    v1 := D.Words[D.Global(27)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Global(28)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v2))];
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := Ord(v4 = 2147483520);
    if v5=0 then begin D.Step(1470); goto B1470 end else begin D.Step(1385); goto B1385 end;
  B1385:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (3));
    v3 := SarLongInt(v2,2 and 31);
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Global(26)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := LongInt(Int64(v4) + (v5));
    v7 := Ord(v6 > 1023);
    if v7=0 then begin D.Step(1419); goto B1419 end else begin D.Step(1401); goto B1401 end;
  B1401:
    v1 := D.Words[D.Global(25)];
    v2 := D.Words[D.Global(24)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1408;
    D.Invoke(D.Target(4),15);
    Exit;
  B1408:
    v1 := D.Global(24);
    D.ResultWord(v1);
    D.ResultWord(1024);
    PC := 1416;
    D.Invoke(D.Target(4),8);
    Exit;
  B1416:
    D.Words[D.Global(26)] := 0;
    begin D.Step(1419); goto B1419 end;
  B1419:
    v1 := D.Words[D.Global(24)];
    v2 := D.Words[D.Global(26)];
    if (v2<0) or (v2>1023) then D.Trap('range');
    v3 := LongInt(Int64(v1) + (v2));
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Words[D.Global(27)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Global(28)];
    if (v5<0) or (v5>v6) then D.Trap('range');
    v7 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v4)+(v5))] := v7;
    v8 := D.Global(26);
    v9 := D.Words[D.Check(D.Frame^+5)];
    Inc(D.Words[D.Check(v8)],v9);
    v10 := D.Words[D.Check(D.Frame^+8)];
    v11 := D.Words[D.Check(D.Frame^+7)];
    v12 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(v12);
    PC := 1447;
    D.Invoke(D.Target(3),1);
    Exit;
  B1447:
    v1 := D.Global(30);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(30)];
    v3 := D.Words[D.Global(31)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1468); goto B1468 end else begin D.Step(1457); goto B1457 end;
  B1457:
    v1 := D.Pool()+70;
    v2 := -(1);
    D.ResultWord(63);
    D.ResultWord(v1);
    D.ResultWord(20);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1468;
    D.Enter(9,D.Frame^);
    Exit;
  B1468:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B1470:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(1499); goto B1499 end else begin D.Step(1475); goto B1475 end;
  B1475:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Abs(v1);
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Words[D.Global(29)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    if (v4<0) or (v4>77) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v3)+(v4))];
    D.Words[D.Check(D.Frame^+8)] := v5;
    v6 := D.Words[D.Check(D.Frame^+7)];
    D.CompareText(v5,v6,v7,v8);
    v9 := Ord(v7 = v8);
    if v9=0 then begin D.Step(1507); goto B1507 end else begin D.Step(1492); goto B1492 end;
  B1492:
    v1 := D.Words[D.Check(D.Frame^+10)];
    if (v1<0) or (v1>77) then D.Trap('range');
    D.Words[D.Global(2)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  B1499:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(1507); goto B1507 end else begin D.Step(1505); goto B1505 end;
  B1505:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B1507:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (v1));
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := LongInt(Int64(v2) + (v2));
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := LongInt(Int64(v3) + (v4));
    v6 := v5 and (8191);
    D.Words[D.Check(D.Frame^+9)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(D.Frame^+9)];
    v9 := SarLongInt(v8,2 and 31);
    v10 := LongInt(Int64(v7) + (v9));
    v11 := v10 and (2047);
    D.Words[D.Check(D.Frame^+4)] := v11;
    begin D.Step(1372); goto B1372 end;
  end;
  procedure Routine1;
  label B1533, B1547, B1550, B1571, B1589;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      1533: goto B1533;
      1547: goto B1547;
      1550: goto B1550;
      1571: goto B1571;
      1589: goto B1589;
    else D.Trap('invalid continuation') end;
  B1533:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+7)] := 0;
    D.Words[D.Check(D.Frame^+6)] := 0;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    if (0<0) or (0>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v3,0)];
    D.Words[D.Check(D.Frame^+8)] := v5;
    begin D.Step(1547); goto B1547 end;
  B1547:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=0 then begin D.Step(1571); goto B1571 end else begin D.Step(1550); goto B1550 end;
  B1550:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(RolDWord(Cardinal(v1),3 and 31));
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := LongInt(Cardinal(v3) shl (4 and 31));
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := LongInt(Int64(v4) + (v5));
    v7 := v2 xor (v6);
    D.Words[D.Check(D.Frame^+6)] := v7;
    v8 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v8)],1);
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(D.Frame^+7)];
    v11 := D.Words[D.Check(D.Frame^+4)];
    if (v10<0) or (v10>v11) then D.Trap('range');
    v12 := D.Bytes[D.ByteIndex(v9,v10)];
    D.Words[D.Check(D.Frame^+8)] := v12;
    begin D.Step(1547); goto B1547 end;
  B1571:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(RorDWord(Cardinal(v1),8 and 31));
    v3 := v1 xor (v2);
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := LongInt(RolDWord(Cardinal(v4),8 and 31));
    v6 := v3 xor (v5);
    D.Words[D.Check(D.Frame^+6)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := LongInt(Int64(v9) + (1));
    v11 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v10);
    D.ResultWord(v11);
    PC := 1589;
    D.Enter(22,D.Frame^);
    Exit;
  B1589:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine23;
  label B1590, B1598;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      1590: goto B1590;
      1598: goto B1598;
    else D.Trap('invalid continuation') end;
  B1590:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1598;
    D.Enter(1,D.Frame^);
    Exit;
  B1598:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Global(29)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v3<0) or (v3>77) then D.Trap('range');
    v4 := D.Words[D.Global(27)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Global(28)];
    if (v5<0) or (v5>v6) then D.Trap('range');
    v7 := D.Words[D.Check(Int64(v4)+(v5))];
    D.Words[D.Check(Int64(v2)+(v3))] := v7;
    v8 := D.Words[D.Global(27)];
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := D.Words[D.Global(28)];
    if (v9<0) or (v9>v10) then D.Trap('range');
    v11 := D.Words[D.Check(D.Frame^+6)];
    v12 := -(v11);
    D.Words[D.Check(Int64(v8)+(v9))] := v12;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B1623, B1645, B1655, B1660, B1668, B1684, B1691, B1699, B1702, B1715, B1724, B1733, B1742, B1751, B1764, B1777, B1786, B1795, B1804, B1813, B1826, B1839, B1848, B1857, B1866, B1875, B1884, B1893, B1902, B1911, B1920, B1929, B1938, B1947, B1960, B1973, B1974, B1999;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      1623: goto B1623;
      1645: goto B1645;
      1655: goto B1655;
      1660: goto B1660;
      1668: goto B1668;
      1684: goto B1684;
      1691: goto B1691;
      1699: goto B1699;
      1702: goto B1702;
      1715: goto B1715;
      1724: goto B1724;
      1733: goto B1733;
      1742: goto B1742;
      1751: goto B1751;
      1764: goto B1764;
      1777: goto B1777;
      1786: goto B1786;
      1795: goto B1795;
      1804: goto B1804;
      1813: goto B1813;
      1826: goto B1826;
      1839: goto B1839;
      1848: goto B1848;
      1857: goto B1857;
      1866: goto B1866;
      1875: goto B1875;
      1884: goto B1884;
      1893: goto B1893;
      1902: goto B1902;
      1911: goto B1911;
      1920: goto B1920;
      1929: goto B1929;
      1938: goto B1938;
      1947: goto B1947;
      1960: goto B1960;
      1973: goto B1973;
      1974: goto B1974;
      1999: goto B1999;
    else D.Trap('invalid continuation') end;
  B1623:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Pool()+89;
    D.Words[D.Check(D.Frame^+9)] := v4;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v5 := D.Words[D.Global(29)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    if (v6<0) or (v6>77) then D.Trap('range');
    v7 := D.Words[D.Check(Int64(v5)+(v6))];
    v8 := Ord(v7 <> 2147483520);
    if v8=0 then begin D.Step(1691); goto B1691 end else begin D.Step(1645); goto B1645 end;
  B1645:
    v1 := D.Words[D.Global(29)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>77) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    D.Words[D.Check(D.Frame^+8)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(1655); goto B1655 end;
  B1655:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(1684); goto B1684 end else begin D.Step(1660); goto B1660 end;
  B1660:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    if v3=0 then begin D.Step(1684); goto B1684 end else begin D.Step(1668); goto B1668 end;
  B1668:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    if (v5<0) or (v5>255) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v4,v5)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v6);
    v7 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v7)],1);
    begin D.Step(1655); goto B1655 end;
  B1684:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    D.ReturnFrame();
    Exit;
  B1691:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord((v1>=0) and (v1<=30));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(1973); goto B1973 end else begin D.Step(1699); goto B1699 end;
  B1699:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1702:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+76;
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (7<0) or (7>v3) then D.Trap('range');
    v4 := LongInt(Int64(7) + (4));
    v5 := SarLongInt(v4,2 and 31);
    D.ForwardWords(v1,v2,v5);
    D.ReturnFrame();
    Exit;
  B1715:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (0<0) or (0>v2) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+0)] := 61;
    D.ReturnFrame();
    Exit;
  B1724:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (0<0) or (0>v2) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+0)] := 35;
    D.ReturnFrame();
    Exit;
  B1733:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (0<0) or (0>v2) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+0)] := 60;
    D.ReturnFrame();
    Exit;
  B1742:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (0<0) or (0>v2) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+0)] := 62;
    D.ReturnFrame();
    Exit;
  B1751:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+78;
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (2<0) or (2>v3) then D.Trap('range');
    v4 := LongInt(Int64(2) + (4));
    v5 := SarLongInt(v4,2 and 31);
    D.ForwardWords(v1,v2,v5);
    D.ReturnFrame();
    Exit;
  B1764:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+79;
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (2<0) or (2>v3) then D.Trap('range');
    v4 := LongInt(Int64(2) + (4));
    v5 := SarLongInt(v4,2 and 31);
    D.ForwardWords(v1,v2,v5);
    D.ReturnFrame();
    Exit;
  B1777:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (0<0) or (0>v2) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+0)] := 42;
    D.ReturnFrame();
    Exit;
  B1786:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (0<0) or (0>v2) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+0)] := 47;
    D.ReturnFrame();
    Exit;
  B1795:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (0<0) or (0>v2) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+0)] := 45;
    D.ReturnFrame();
    Exit;
  B1804:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (0<0) or (0>v2) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+0)] := 43;
    D.ReturnFrame();
    Exit;
  B1813:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+80;
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (2<0) or (2>v3) then D.Trap('range');
    v4 := LongInt(Int64(2) + (4));
    v5 := SarLongInt(v4,2 and 31);
    D.ForwardWords(v1,v2,v5);
    D.ReturnFrame();
    Exit;
  B1826:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+81;
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (2<0) or (2>v3) then D.Trap('range');
    v4 := LongInt(Int64(2) + (4));
    v5 := SarLongInt(v4,2 and 31);
    D.ForwardWords(v1,v2,v5);
    D.ReturnFrame();
    Exit;
  B1839:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (0<0) or (0>v2) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+0)] := 59;
    D.ReturnFrame();
    Exit;
  B1848:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (0<0) or (0>v2) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+0)] := 124;
    D.ReturnFrame();
    Exit;
  B1857:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (0<0) or (0>v2) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+0)] := 94;
    D.ReturnFrame();
    Exit;
  B1866:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (0<0) or (0>v2) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+0)] := 46;
    D.ReturnFrame();
    Exit;
  B1875:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (0<0) or (0>v2) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+0)] := 58;
    D.ReturnFrame();
    Exit;
  B1884:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (0<0) or (0>v2) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+0)] := 91;
    D.ReturnFrame();
    Exit;
  B1893:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (0<0) or (0>v2) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+0)] := 93;
    D.ReturnFrame();
    Exit;
  B1902:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (0<0) or (0>v2) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+0)] := 40;
    D.ReturnFrame();
    Exit;
  B1911:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (0<0) or (0>v2) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+0)] := 41;
    D.ReturnFrame();
    Exit;
  B1920:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (0<0) or (0>v2) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+0)] := 123;
    D.ReturnFrame();
    Exit;
  B1929:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (0<0) or (0>v2) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+0)] := 125;
    D.ReturnFrame();
    Exit;
  B1938:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (0<0) or (0>v2) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+0)] := 44;
    D.ReturnFrame();
    Exit;
  B1947:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+82;
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (2<0) or (2>v3) then D.Trap('range');
    v4 := LongInt(Int64(2) + (4));
    v5 := SarLongInt(v4,2 and 31);
    D.ForwardWords(v1,v2,v5);
    D.ReturnFrame();
    Exit;
  B1960:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+83;
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (2<0) or (2>v3) then D.Trap('range');
    v4 := LongInt(Int64(2) + (4));
    v5 := SarLongInt(v4,2 and 31);
    D.ForwardWords(v1,v2,v5);
    D.ReturnFrame();
    Exit;
  B1973:
    v1 := D.Argument();
    begin D.Step(1974); goto B1974 end;
  B1974:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    v5 := D.Pool()+84;
    D.ResultWord(v5);
    D.ResultWord(18);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v6)+0)] := v7;
    D.RestoreValues(v6);
    D.ResultWord(0);
    PC := 1999;
    D.Invoke(D.Target(4),3);
    Exit;
  B1999:
    D.Release(3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B2002, B2017, B2018, B2022;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      2002: goto B2002;
      2017: goto B2017;
      2018: goto B2018;
      2022: goto B2022;
    else D.Trap('invalid continuation') end;
  B2002:
    D.Reserve(1);
    v1 := D.Words[D.Global(22)];
    v2 := LongInt(Int64(v1) - (2));
    D.Words[D.Global(10)] := v2;
    v3 := D.Words[D.Global(23)];
    D.Words[D.Global(9)] := v3;
    v4 := D.Words[D.Global(17)];
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(2018); goto B2018 end else begin D.Step(2017); goto B2017 end;
  B2017:
    PC := 2018;
    D.Enter(14,D.Frame^);
    Exit;
  B2018:
    v1 := D.Words[D.Global(17)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    PC := 2022;
    D.Enter(15,D.Frame^);
    Exit;
  B2022:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B2024, B2033, B2037, B2045, B2054, B2057, B2059, B2060, B2062, B2063, B2066, B2067, B2070, B2071, B2074, B2075, B2079, B2080, B2084, B2085, B2089, B2090, B2094, B2095, B2099, B2100, B2104, B2105, B2109, B2110, B2114, B2115, B2119, B2120, B2124, B2125, B2128, B2129, B2132, B2133, B2140, B2141, B2146, B2148, B2151, B2152, B2159, B2160, B2165, B2168, B2169, B2170, B2177, B2178, B2183, B2186, B2187, B2188, B2195, B2196, B2200, B2207, B2208, B2213, B2215, B2216, B2217, B2224, B2225, B2229, B2236, B2237, B2241, B2248, B2249, B2253, B2255, B2256, B2257, B2264, B2265, B2267, B2269, B2273, B2274, B2282, B2338, B2372, B2374, B2383, B2384, B2385, B2387, B2388, B2390, B2391;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21: LongInt;
  begin
    case PC of
      2024: goto B2024;
      2033: goto B2033;
      2037: goto B2037;
      2045: goto B2045;
      2054: goto B2054;
      2057: goto B2057;
      2059: goto B2059;
      2060: goto B2060;
      2062: goto B2062;
      2063: goto B2063;
      2066: goto B2066;
      2067: goto B2067;
      2070: goto B2070;
      2071: goto B2071;
      2074: goto B2074;
      2075: goto B2075;
      2079: goto B2079;
      2080: goto B2080;
      2084: goto B2084;
      2085: goto B2085;
      2089: goto B2089;
      2090: goto B2090;
      2094: goto B2094;
      2095: goto B2095;
      2099: goto B2099;
      2100: goto B2100;
      2104: goto B2104;
      2105: goto B2105;
      2109: goto B2109;
      2110: goto B2110;
      2114: goto B2114;
      2115: goto B2115;
      2119: goto B2119;
      2120: goto B2120;
      2124: goto B2124;
      2125: goto B2125;
      2128: goto B2128;
      2129: goto B2129;
      2132: goto B2132;
      2133: goto B2133;
      2140: goto B2140;
      2141: goto B2141;
      2146: goto B2146;
      2148: goto B2148;
      2151: goto B2151;
      2152: goto B2152;
      2159: goto B2159;
      2160: goto B2160;
      2165: goto B2165;
      2168: goto B2168;
      2169: goto B2169;
      2170: goto B2170;
      2177: goto B2177;
      2178: goto B2178;
      2183: goto B2183;
      2186: goto B2186;
      2187: goto B2187;
      2188: goto B2188;
      2195: goto B2195;
      2196: goto B2196;
      2200: goto B2200;
      2207: goto B2207;
      2208: goto B2208;
      2213: goto B2213;
      2215: goto B2215;
      2216: goto B2216;
      2217: goto B2217;
      2224: goto B2224;
      2225: goto B2225;
      2229: goto B2229;
      2236: goto B2236;
      2237: goto B2237;
      2241: goto B2241;
      2248: goto B2248;
      2249: goto B2249;
      2253: goto B2253;
      2255: goto B2255;
      2256: goto B2256;
      2257: goto B2257;
      2264: goto B2264;
      2265: goto B2265;
      2267: goto B2267;
      2269: goto B2269;
      2273: goto B2273;
      2274: goto B2274;
      2282: goto B2282;
      2338: goto B2338;
      2372: goto B2372;
      2374: goto B2374;
      2383: goto B2383;
      2384: goto B2384;
      2385: goto B2385;
      2387: goto B2387;
      2388: goto B2388;
      2390: goto B2390;
      2391: goto B2391;
    else D.Trap('invalid continuation') end;
  B2024:
    D.Reserve(1);
    v1 := D.Pool()+121;
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(4)];
    if v2=0 then begin D.Step(2037); goto B2037 end else begin D.Step(2033); goto B2033 end;
  B2033:
    D.Words[D.Global(2)] := 44;
    D.ReturnFrame();
    Exit;
  B2037:
    v1 := D.Words[D.Global(22)];
    v2 := LongInt(Int64(v1) - (2));
    D.Words[D.Global(10)] := v2;
    v3 := D.Words[D.Global(23)];
    D.Words[D.Global(9)] := v3;
    begin D.Step(2045); goto B2045 end;
  B2045:
    v1 := D.Words[D.Global(17)];
    v2 := Ord((v1>=0) and (v1<=253));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(2387); goto B2387 end else begin D.Step(2054); goto B2054 end;
  B2054:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B2057:
    PC := 2059;
    D.Enter(18,D.Frame^);
    Exit;
  B2059:
    D.ReturnFrame();
    Exit;
  B2060:
    PC := 2062;
    D.Enter(21,D.Frame^);
    Exit;
  B2062:
    D.ReturnFrame();
    Exit;
  B2063:
    D.Words[D.Global(2)] := 14;
    PC := 2066;
    D.Enter(15,D.Frame^);
    Exit;
  B2066:
    D.ReturnFrame();
    Exit;
  B2067:
    D.Words[D.Global(2)] := 11;
    PC := 2070;
    D.Enter(15,D.Frame^);
    Exit;
  B2070:
    D.ReturnFrame();
    Exit;
  B2071:
    D.Words[D.Global(2)] := 12;
    PC := 2074;
    D.Enter(15,D.Frame^);
    Exit;
  B2074:
    D.ReturnFrame();
    Exit;
  B2075:
    D.Words[D.Global(2)] := 22;
    PC := 2079;
    D.Enter(15,D.Frame^);
    Exit;
  B2079:
    D.ReturnFrame();
    Exit;
  B2080:
    D.Words[D.Global(2)] := 23;
    PC := 2084;
    D.Enter(15,D.Frame^);
    Exit;
  B2084:
    D.ReturnFrame();
    Exit;
  B2085:
    D.Words[D.Global(2)] := 26;
    PC := 2089;
    D.Enter(15,D.Frame^);
    Exit;
  B2089:
    D.ReturnFrame();
    Exit;
  B2090:
    D.Words[D.Global(2)] := 27;
    PC := 2094;
    D.Enter(15,D.Frame^);
    Exit;
  B2094:
    D.ReturnFrame();
    Exit;
  B2095:
    D.Words[D.Global(2)] := 19;
    PC := 2099;
    D.Enter(15,D.Frame^);
    Exit;
  B2099:
    D.ReturnFrame();
    Exit;
  B2100:
    D.Words[D.Global(2)] := 31;
    PC := 2104;
    D.Enter(15,D.Frame^);
    Exit;
  B2104:
    D.ReturnFrame();
    Exit;
  B2105:
    D.Words[D.Global(2)] := 17;
    PC := 2109;
    D.Enter(15,D.Frame^);
    Exit;
  B2109:
    D.ReturnFrame();
    Exit;
  B2110:
    D.Words[D.Global(2)] := 18;
    PC := 2114;
    D.Enter(15,D.Frame^);
    Exit;
  B2114:
    D.ReturnFrame();
    Exit;
  B2115:
    D.Words[D.Global(2)] := 28;
    PC := 2119;
    D.Enter(15,D.Frame^);
    Exit;
  B2119:
    D.ReturnFrame();
    Exit;
  B2120:
    D.Words[D.Global(2)] := 25;
    PC := 2124;
    D.Enter(15,D.Frame^);
    Exit;
  B2124:
    D.ReturnFrame();
    Exit;
  B2125:
    D.Words[D.Global(2)] := 5;
    PC := 2128;
    D.Enter(15,D.Frame^);
    Exit;
  B2128:
    D.ReturnFrame();
    Exit;
  B2129:
    D.Words[D.Global(2)] := 6;
    PC := 2132;
    D.Enter(15,D.Frame^);
    Exit;
  B2132:
    D.ReturnFrame();
    Exit;
  B2133:
    v1 := D.Words[D.Global(16)];
    v2 := Ord(v1 = 45);
    if v2=0 then begin D.Step(2148); goto B2148 end else begin D.Step(2140); goto B2140 end;
  B2140:
    PC := 2141;
    D.Enter(15,D.Frame^);
    Exit;
  B2141:
    v1 := D.Words[D.Global(16)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2140); goto B2140 end else begin D.Step(2146); goto B2146 end;
  B2146:
    begin D.Step(2390); goto B2390 end;
  B2148:
    D.Words[D.Global(2)] := 13;
    PC := 2151;
    D.Enter(15,D.Frame^);
    Exit;
  B2151:
    D.ReturnFrame();
    Exit;
  B2152:
    v1 := D.Words[D.Global(16)];
    v2 := Ord(v1 = 61);
    if v2=0 then begin D.Step(2165); goto B2165 end else begin D.Step(2159); goto B2159 end;
  B2159:
    PC := 2160;
    D.Enter(15,D.Frame^);
    Exit;
  B2160:
    D.Words[D.Global(2)] := 29;
    begin D.Step(2168); goto B2168 end;
  B2165:
    D.Words[D.Global(2)] := 21;
    begin D.Step(2168); goto B2168 end;
  B2168:
    PC := 2169;
    D.Enter(15,D.Frame^);
    Exit;
  B2169:
    D.ReturnFrame();
    Exit;
  B2170:
    v1 := D.Words[D.Global(16)];
    v2 := Ord(v1 = 46);
    if v2=0 then begin D.Step(2183); goto B2183 end else begin D.Step(2177); goto B2177 end;
  B2177:
    PC := 2178;
    D.Enter(15,D.Frame^);
    Exit;
  B2178:
    D.Words[D.Global(2)] := 30;
    begin D.Step(2186); goto B2186 end;
  B2183:
    D.Words[D.Global(2)] := 20;
    begin D.Step(2186); goto B2186 end;
  B2186:
    PC := 2187;
    D.Enter(15,D.Frame^);
    Exit;
  B2187:
    D.ReturnFrame();
    Exit;
  B2188:
    v1 := D.Words[D.Global(16)];
    v2 := Ord(v1 = 61);
    if v2=0 then begin D.Step(2200); goto B2200 end else begin D.Step(2195); goto B2195 end;
  B2195:
    PC := 2196;
    D.Enter(15,D.Frame^);
    Exit;
  B2196:
    D.Words[D.Global(2)] := 10;
    begin D.Step(2215); goto B2215 end;
  B2200:
    v1 := D.Words[D.Global(16)];
    v2 := Ord(v1 = 62);
    if v2=0 then begin D.Step(2213); goto B2213 end else begin D.Step(2207); goto B2207 end;
  B2207:
    PC := 2208;
    D.Enter(15,D.Frame^);
    Exit;
  B2208:
    D.Words[D.Global(2)] := 16;
    begin D.Step(2215); goto B2215 end;
  B2213:
    D.Words[D.Global(2)] := 8;
    begin D.Step(2215); goto B2215 end;
  B2215:
    PC := 2216;
    D.Enter(15,D.Frame^);
    Exit;
  B2216:
    D.ReturnFrame();
    Exit;
  B2217:
    v1 := D.Words[D.Global(16)];
    v2 := Ord(v1 = 61);
    if v2=0 then begin D.Step(2229); goto B2229 end else begin D.Step(2224); goto B2224 end;
  B2224:
    PC := 2225;
    D.Enter(15,D.Frame^);
    Exit;
  B2225:
    D.Words[D.Global(2)] := 9;
    begin D.Step(2255); goto B2255 end;
  B2229:
    v1 := D.Words[D.Global(16)];
    v2 := Ord(v1 = 62);
    if v2=0 then begin D.Step(2241); goto B2241 end else begin D.Step(2236); goto B2236 end;
  B2236:
    PC := 2237;
    D.Enter(15,D.Frame^);
    Exit;
  B2237:
    D.Words[D.Global(2)] := 6;
    begin D.Step(2255); goto B2255 end;
  B2241:
    v1 := D.Words[D.Global(16)];
    v2 := Ord(v1 = 60);
    if v2=0 then begin D.Step(2253); goto B2253 end else begin D.Step(2248); goto B2248 end;
  B2248:
    PC := 2249;
    D.Enter(15,D.Frame^);
    Exit;
  B2249:
    D.Words[D.Global(2)] := 15;
    begin D.Step(2255); goto B2255 end;
  B2253:
    D.Words[D.Global(2)] := 7;
    begin D.Step(2255); goto B2255 end;
  B2255:
    PC := 2256;
    D.Enter(15,D.Frame^);
    Exit;
  B2256:
    D.ReturnFrame();
    Exit;
  B2257:
    v1 := D.Words[D.Global(16)];
    v2 := Ord(v1 = 42);
    if v2=0 then begin D.Step(2269); goto B2269 end else begin D.Step(2264); goto B2264 end;
  B2264:
    PC := 2265;
    D.Enter(15,D.Frame^);
    Exit;
  B2265:
    PC := 2267;
    D.Enter(20,D.Frame^);
    Exit;
  B2267:
    begin D.Step(2390); goto B2390 end;
  B2269:
    D.Words[D.Global(2)] := 24;
    PC := 2273;
    D.Enter(15,D.Frame^);
    Exit;
  B2273:
    D.ReturnFrame();
    Exit;
  B2274:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(34)] := 0;
    D.Words[D.Global(33)] := 0;
    begin D.Step(2282); goto B2282 end;
  B2282:
    v1 := D.Words[D.Global(33)];
    v2 := LongInt(RolDWord(Cardinal(v1),3 and 31));
    v3 := D.Words[D.Global(17)];
    v4 := LongInt(Cardinal(v3) shl (4 and 31));
    v5 := D.Words[D.Global(34)];
    v6 := LongInt(Int64(v4) + (v5));
    v7 := v2 xor (v6);
    D.Words[D.Global(33)] := v7;
    v8 := D.Words[D.Global(32)];
    v9 := D.Words[D.Global(34)];
    if (v9<0) or (v9>255) then D.Trap('range');
    v10 := D.Words[D.Global(17)];
    D.Bytes[D.ByteIndex(v8,v9)] := Byte(v10);
    v11 := D.Global(34);
    Inc(D.Words[D.Check(v11)],1);
    v12 := D.Words[D.Global(16)];
    D.Words[D.Global(17)] := v12;
    v13 := D.Words[D.Global(18)];
    v14 := D.Words[D.Global(22)];
    v15 := D.Words[D.Global(19)];
    if (v14<0) or (v14>v15) then D.Trap('range');
    v16 := D.Bytes[D.ByteIndex(v13,v14)];
    D.Words[D.Global(16)] := v16;
    v17 := D.Global(22);
    Inc(D.Words[D.Check(v17)],1);
    v18 := D.Pool()+2;
    v19 := D.Words[D.Global(17)];
    if (v19<0) or (v19>255) then D.Trap('range');
    v20 := D.Bytes[D.ByteIndex(v18,v19)];
    v21 := Ord(v20=0);
    if v21=0 then begin D.Step(2282); goto B2282 end else begin D.Step(2338); goto B2338 end;
  B2338:
    v1 := D.Words[D.Global(32)];
    v2 := D.Words[D.Global(34)];
    if (v2<0) or (v2>255) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    v3 := D.Words[D.Global(33)];
    v4 := LongInt(RorDWord(Cardinal(v3),8 and 31));
    v5 := v3 xor (v4);
    v6 := D.Words[D.Global(33)];
    v7 := LongInt(RolDWord(Cardinal(v6),8 and 31));
    v8 := v5 xor (v7);
    D.Words[D.Global(33)] := v8;
    v9 := D.Words[D.Global(32)];
    v10 := D.Words[D.Global(34)];
    v11 := LongInt(Int64(v10) + (1));
    v12 := D.Words[D.Global(33)];
    D.ResultWord(v9);
    D.ResultWord(255);
    D.ResultWord(v11);
    D.ResultWord(v12);
    PC := 2372;
    D.Enter(22,D.Frame^);
    Exit;
  B2372:
    v1 := D.Argument();
    D.Words[D.Global(5)] := v1;
    D.ReturnFrame();
    Exit;
  B2374:
    v1 := D.Pool()+120;
    v2 := -(1);
    D.ResultWord(9);
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2383;
    D.Enter(9,D.Frame^);
    Exit;
  B2383:
    D.ReturnFrame();
    Exit;
  B2384:
    PC := 2385;
    D.Enter(14,D.Frame^);
    Exit;
  B2385:
    begin D.Step(2390); goto B2390 end;
  B2387:
    v1 := D.Argument();
    begin D.Step(2388); goto B2388 end;
  B2388:
    D.ResultWord(1);
    PC := 2390;
    D.Enter(5,D.Frame^);
    Exit;
  B2390:
    PC := 2391;
    D.Enter(15,D.Frame^);
    Exit;
  B2391:
    begin D.Step(2045); goto B2045 end;
  end;
  procedure Routine24;
  label B2394, B2401, B2406;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      2394: goto B2394;
      2401: goto B2401;
      2406: goto B2406;
    else D.Trap('invalid continuation') end;
  B2394:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2401;
    D.Enter(23,D.Frame^);
    Exit;
  B2401:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2406;
    D.Enter(23,D.Frame^);
    Exit;
  B2406:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine25;
  label B2407, B2422, B2439, B2456, B2473, B2490, B2507, B2524, B2541, B2558, B2575, B2592, B2609, B2626, B2643, B2660, B2677, B2694, B2711, B2728, B2745, B2762, B2779, B2789, B2797, B2805;
  var v1, v2: LongInt;
  begin
    case PC of
      2407: goto B2407;
      2422: goto B2422;
      2439: goto B2439;
      2456: goto B2456;
      2473: goto B2473;
      2490: goto B2490;
      2507: goto B2507;
      2524: goto B2524;
      2541: goto B2541;
      2558: goto B2558;
      2575: goto B2575;
      2592: goto B2592;
      2609: goto B2609;
      2626: goto B2626;
      2643: goto B2643;
      2660: goto B2660;
      2677: goto B2677;
      2694: goto B2694;
      2711: goto B2711;
      2728: goto B2728;
      2745: goto B2745;
      2762: goto B2762;
      2779: goto B2779;
      2789: goto B2789;
      2797: goto B2797;
      2805: goto B2805;
    else D.Trap('invalid continuation') end;
  B2407:
    D.Store(34);
    v1 := D.Pool()+375;
    v2 := D.Pool()+376;
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(50);
    D.ResultWord(v2);
    D.ResultWord(2);
    PC := 2422;
    D.Enter(24,D.Frame^);
    Exit;
  B2422:
    D.Release(1);
    D.Store(40);
    v1 := D.Pool()+377;
    v2 := D.Pool()+378;
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(58);
    D.ResultWord(v2);
    D.ResultWord(2);
    PC := 2439;
    D.Enter(24,D.Frame^);
    Exit;
  B2439:
    D.Release(1);
    D.Store(53);
    v1 := D.Pool()+379;
    v2 := D.Pool()+380;
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(68);
    D.ResultWord(v2);
    D.ResultWord(2);
    PC := 2456;
    D.Enter(24,D.Frame^);
    Exit;
  B2456:
    D.Release(1);
    D.Store(59);
    v1 := D.Pool()+381;
    v2 := D.Pool()+382;
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(36);
    D.ResultWord(v2);
    D.ResultWord(4);
    PC := 2473;
    D.Enter(24,D.Frame^);
    Exit;
  B2473:
    D.Release(1);
    D.Store(47);
    v1 := D.Pool()+384;
    v2 := D.Pool()+385;
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(39);
    D.ResultWord(v2);
    D.ResultWord(3);
    PC := 2490;
    D.Enter(24,D.Frame^);
    Exit;
  B2490:
    D.Release(1);
    D.Store(44);
    v1 := D.Pool()+386;
    v2 := D.Pool()+387;
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(55);
    D.ResultWord(v2);
    D.ResultWord(3);
    PC := 2507;
    D.Enter(24,D.Frame^);
    Exit;
  B2507:
    D.Release(1);
    D.Store(57);
    v1 := D.Pool()+388;
    v2 := D.Pool()+389;
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(70);
    D.ResultWord(v2);
    D.ResultWord(3);
    PC := 2524;
    D.Enter(24,D.Frame^);
    Exit;
  B2524:
    D.Release(1);
    D.Store(73);
    v1 := D.Pool()+390;
    v2 := D.Pool()+391;
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(35);
    D.ResultWord(v2);
    D.ResultWord(4);
    PC := 2541;
    D.Enter(24,D.Frame^);
    Exit;
  B2541:
    D.Release(1);
    D.Store(42);
    v1 := D.Pool()+393;
    v2 := D.Pool()+395;
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(45);
    D.ResultWord(v2);
    D.ResultWord(4);
    PC := 2558;
    D.Enter(24,D.Frame^);
    Exit;
  B2558:
    D.Release(1);
    D.Store(49);
    v1 := D.Pool()+397;
    v2 := D.Pool()+399;
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(54);
    D.ResultWord(v2);
    D.ResultWord(4);
    PC := 2575;
    D.Enter(24,D.Frame^);
    Exit;
  B2575:
    D.Release(1);
    D.Store(76);
    v1 := D.Pool()+401;
    v2 := D.Pool()+403;
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(77);
    D.ResultWord(v2);
    D.ResultWord(4);
    PC := 2592;
    D.Enter(24,D.Frame^);
    Exit;
  B2592:
    D.Release(1);
    D.Store(75);
    v1 := D.Pool()+405;
    v2 := D.Pool()+407;
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(32);
    D.ResultWord(v2);
    D.ResultWord(5);
    PC := 2609;
    D.Enter(24,D.Frame^);
    Exit;
  B2609:
    D.Release(1);
    D.Store(33);
    v1 := D.Pool()+409;
    v2 := D.Pool()+411;
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(37);
    D.ResultWord(v2);
    D.ResultWord(5);
    PC := 2626;
    D.Enter(24,D.Frame^);
    Exit;
  B2626:
    D.Release(1);
    D.Store(43);
    v1 := D.Pool()+413;
    v2 := D.Pool()+415;
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(71);
    D.ResultWord(v2);
    D.ResultWord(5);
    PC := 2643;
    D.Enter(24,D.Frame^);
    Exit;
  B2643:
    D.Release(1);
    D.Store(74);
    v1 := D.Pool()+417;
    v2 := D.Pool()+419;
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(46);
    D.ResultWord(v2);
    D.ResultWord(6);
    PC := 2660;
    D.Enter(24,D.Frame^);
    Exit;
  B2660:
    D.Release(1);
    D.Store(52);
    v1 := D.Pool()+421;
    v2 := D.Pool()+423;
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(56);
    D.ResultWord(v2);
    D.ResultWord(6);
    PC := 2677;
    D.Enter(24,D.Frame^);
    Exit;
  B2677:
    D.Release(1);
    D.Store(64);
    v1 := D.Pool()+425;
    v2 := D.Pool()+427;
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(66);
    D.ResultWord(v2);
    D.ResultWord(6);
    PC := 2694;
    D.Enter(24,D.Frame^);
    Exit;
  B2694:
    D.Release(1);
    D.Store(61);
    v1 := D.Pool()+429;
    v2 := D.Pool()+431;
    D.ResultWord(v1);
    D.ResultWord(7);
    D.ResultWord(67);
    D.ResultWord(v2);
    D.ResultWord(6);
    PC := 2711;
    D.Enter(24,D.Frame^);
    Exit;
  B2711:
    D.Release(1);
    D.Store(62);
    v1 := D.Pool()+433;
    v2 := D.Pool()+436;
    D.ResultWord(v1);
    D.ResultWord(9);
    D.ResultWord(48);
    D.ResultWord(v2);
    D.ResultWord(7);
    PC := 2728;
    D.Enter(24,D.Frame^);
    Exit;
  B2728:
    D.Release(1);
    D.Store(63);
    v1 := D.Pool()+438;
    v2 := D.Pool()+441;
    D.ResultWord(v1);
    D.ResultWord(9);
    D.ResultWord(38);
    D.ResultWord(v2);
    D.ResultWord(10);
    PC := 2745;
    D.Enter(24,D.Frame^);
    Exit;
  B2745:
    D.Release(1);
    D.Store(31);
    v1 := D.Pool()+444;
    v2 := D.Pool()+445;
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(69);
    D.ResultWord(v2);
    D.ResultWord(3);
    PC := 2762;
    D.Enter(24,D.Frame^);
    Exit;
  B2762:
    D.Release(1);
    D.Store(72);
    v1 := D.Pool()+446;
    v2 := D.Pool()+447;
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(51);
    D.ResultWord(v2);
    D.ResultWord(14);
    PC := 2779;
    D.Enter(24,D.Frame^);
    Exit;
  B2779:
    D.Release(1);
    v1 := D.Pool()+451;
    D.ResultWord(41);
    D.ResultWord(v1);
    D.ResultWord(6);
    PC := 2789;
    D.Enter(23,D.Frame^);
    Exit;
  B2789:
    v1 := D.Pool()+453;
    D.ResultWord(65);
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 2797;
    D.Enter(23,D.Frame^);
    Exit;
  B2797:
    v1 := D.Pool()+454;
    D.ResultWord(60);
    D.ResultWord(v1);
    D.ResultWord(6);
    PC := 2805;
    D.Enter(23,D.Frame^);
    Exit;
  B2805:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine26;
  label B2806, B2818, B2835, B2840, B2857, B2875, B2881, B2895;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      2806: goto B2806;
      2818: goto B2818;
      2835: goto B2835;
      2840: goto B2840;
      2857: goto B2857;
      2875: goto B2875;
      2881: goto B2881;
      2895: goto B2895;
    else D.Trap('invalid continuation') end;
  B2806:
    D.Reserve(3);
    D.Words[D.Check(D.Frame^+4)] := 0;
    v1 := D.Words[D.Global(28)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(2835); goto B2835 end else begin D.Step(2818); goto B2818 end;
  B2818:
    v1 := D.Words[D.Global(27)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Global(28)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v2))] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(D.Frame^+4)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := Ord(v5 > v6);
    if v7=0 then begin D.Step(2818); goto B2818 end else begin D.Step(2835); goto B2835 end;
  B2835:
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+6)] := 77;
    begin D.Step(2840); goto B2840 end;
  B2840:
    v1 := D.Words[D.Global(29)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>77) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v2))] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(2840); goto B2840 end else begin D.Step(2857); goto B2857 end;
  B2857:
    D.Words[D.Global(26)] := 0;
    D.Words[D.Global(5)] := 0;
    D.Words[D.Global(30)] := 0;
    D.Words[D.Global(31)] := 1755;
    v1 := D.Pool()+456;
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 2875;
    D.Enter(1,D.Frame^);
    Exit;
  B2875:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+457;
    D.ResultWord(v2);
    D.ResultWord(2);
    PC := 2881;
    D.Enter(1,D.Frame^);
    Exit;
  B2881:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(27)];
    v3 := D.Words[D.Global(28)];
    if (0<0) or (0>v3) then D.Trap('range');
    v4 := D.Words[D.Global(24)];
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(Int64(v2)+(0))] := v5;
    PC := 2895;
    D.Enter(25,D.Frame^);
    Exit;
  B2895:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine27;
  label B2896, B2905, B2920, B2921, B2922;
  var v1: LongInt;
  begin
    case PC of
      2896: goto B2896;
      2905: goto B2905;
      2920: goto B2920;
      2921: goto B2921;
      2922: goto B2922;
    else D.Trap('invalid continuation') end;
  B2896:
    D.Words[D.Global(20)] := 0;
    D.Words[D.Global(11)] := 0;
    D.Words[D.Global(4)] := 0;
    PC := 2905;
    D.Enter(26,D.Frame^);
    Exit;
  B2905:
    v1 := -(1);
    D.Words[D.Global(23)] := v1;
    D.Words[D.Global(22)] := 0;
    D.Words[D.Global(9)] := 0;
    D.Words[D.Global(10)] := 0;
    D.Words[D.Global(16)] := 0;
    PC := 2920;
    D.Enter(14,D.Frame^);
    Exit;
  B2920:
    PC := 2921;
    D.Enter(15,D.Frame^);
    Exit;
  B2921:
    PC := 2922;
    D.Enter(3,D.Frame^);
    Exit;
  B2922:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine28;
  label B2923;
  begin
    case PC of
      2923: goto B2923;
    else D.Trap('invalid continuation') end;
  B2923:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine29;
  label B2924, B2950, B2959, B3000, B3010, B3022, B3026;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      2924: goto B2924;
      2950: goto B2950;
      2959: goto B2959;
      3000: goto B3000;
      3010: goto B3010;
      3022: goto B3022;
      3026: goto B3026;
    else D.Trap('invalid continuation') end;
  B2924:
    D.SaveValues();
    D.Reserve(2);
    v1 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Reserve(2);
    v4 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v3)+1)] := v4;
    D.Words[D.Check(Int64(v3)+0)] := 255;
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 2950;
    D.Invoke(D.Target(4),3);
    Exit;
  B2950:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(255);
    PC := 2959;
    D.Invoke(D.Target(4),5);
    Exit;
  B2959:
    v1 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Reserve(4);
    v3 := D.Words[D.Global(23)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Global(22)];
    v5 := LongInt(Int64(v4) - (2));
    D.Words[D.Check(Int64(v2)+1)] := v5;
    v6 := D.Words[D.Global(18)];
    D.Words[D.Check(Int64(v2)+3)] := v6;
    v7 := D.Words[D.Global(19)];
    D.Words[D.Check(Int64(v2)+2)] := v7;
    v8 := D.Pool()+458;
    D.ResultWord(v8);
    D.ResultWord(5);
    D.SaveValues();
    v9 := D.Words[D.Check(D.Frame^+11)];
    v10 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v9)+0)] := v10;
    v11 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v9)+1)] := v11;
    D.RestoreValues(v9);
    v12 := D.ExternalWord(D.Target(4),4);
    D.Store(v12);
    D.ResultWord(1);
    PC := 3000;
    D.IndirectCall();
    Exit;
  B3000:
    D.Release(6);
    v1 := D.Global(11);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(3)];
    v3 := Ord((Cardinal(5)<32) and Odd(Cardinal(v2) shr (5 and 31)));
    if v3=0 then begin D.Step(3026); goto B3026 end else begin D.Step(3010); goto B3010 end;
  B3010:
    v1 := D.Pool()+460;
    v2 := -(1);
    v3 := D.ExternalWord(D.Target(4),5);
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 3022;
    D.IndirectCall();
    Exit;
  B3022:
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B3026:
    D.Words[D.Global(20)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine30;
  label B3030, B3041, B3042, B3047, B3052, B3068, B3071, B3081;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      3030: goto B3030;
      3041: goto B3041;
      3042: goto B3042;
      3047: goto B3047;
      3052: goto B3052;
      3068: goto B3068;
      3071: goto B3071;
      3081: goto B3081;
    else D.Trap('invalid continuation') end;
  B3030:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Global(4)];
    if v4=0 then begin D.Step(3042); goto B3042 end else begin D.Step(3041); goto B3041 end;
  B3041:
    D.ReturnFrame();
    Exit;
  B3042:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(3071); goto B3071 end else begin D.Step(3047); goto B3047 end;
  B3047:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(255);
    PC := 3052;
    D.Enter(2,D.Frame^);
    Exit;
  B3052:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+463;
    v3 := D.Reserve(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(8);
    D.SaveValues();
    D.Store(v3);
    v4 := D.Take();
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    D.RestoreValues(v4);
    D.ResultWord(0);
    PC := 3068;
    D.Enter(29,D.Frame^);
    Exit;
  B3068:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B3071:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+466;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 3081;
    D.Enter(29,D.Frame^);
    Exit;
  B3081:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B3082, B3088, B3091, B3093, B3098;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      3082: goto B3082;
      3088: goto B3088;
      3091: goto B3091;
      3093: goto B3093;
      3098: goto B3098;
    else D.Trap('invalid continuation') end;
  B3082:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Global(20)];
    v3 := Ord(v2=0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(3091); goto B3091 end end else begin D.Step(3088); goto B3088 end;
  B3088:
    v1 := D.Words[D.Global(3)];
    v2 := Ord((Cardinal(0)<32) and Odd(Cardinal(v1) shr (0 and 31)));
    D.ResultWord(v2);
    begin D.Step(3091); goto B3091 end;
  B3091:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3098); goto B3098 end else begin D.Step(3093); goto B3093 end;
  B3093:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3098;
    D.Enter(30,D.Frame^);
    Exit;
  B3098:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B3099, B3108, B3111, B3113, B3117;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      3099: goto B3099;
      3108: goto B3108;
      3111: goto B3111;
      3113: goto B3113;
      3117: goto B3117;
    else D.Trap('invalid continuation') end;
  B3099:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(20)];
    v4 := Ord(v3=0);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(3111); goto B3111 end end else begin D.Step(3108); goto B3108 end;
  B3108:
    v1 := D.Words[D.Global(3)];
    v2 := Ord((Cardinal(0)<32) and Odd(Cardinal(v1) shr (0 and 31)));
    D.ResultWord(v2);
    begin D.Step(3111); goto B3111 end;
  B3111:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3117); goto B3117 end else begin D.Step(3113); goto B3113 end;
  B3113:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3117;
    D.Enter(30,D.Frame^);
    Exit;
  B3117:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B3118, B3128, B3129, B3133, B3139, B3140, B3144, B3154, B3155, B3160, B3176;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      3118: goto B3118;
      3128: goto B3128;
      3129: goto B3129;
      3133: goto B3133;
      3139: goto B3139;
      3140: goto B3140;
      3144: goto B3144;
      3154: goto B3154;
      3155: goto B3155;
      3160: goto B3160;
      3176: goto B3176;
    else D.Trap('invalid continuation') end;
  B3118:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(20);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(4)];
    if v3=0 then begin D.Step(3129); goto B3129 end else begin D.Step(3128); goto B3128 end;
  B3128:
    D.ReturnFrame();
    Exit;
  B3129:
    v1 := D.Words[D.Global(20)];
    if v1=0 then begin D.Step(3140); goto B3140 end else begin D.Step(3133); goto B3133 end;
  B3133:
    v1 := D.Words[D.Global(3)];
    v2 := Ord((Cardinal(0)<32) and Odd(Cardinal(v1) shr (0 and 31)));
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(3140); goto B3140 end else begin D.Step(3139); goto B3139 end;
  B3139:
    D.ReturnFrame();
    Exit;
  B3140:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3155); goto B3155 end else begin D.Step(3144); goto B3144 end;
  B3144:
    v1 := D.Pool()+467;
    v2 := -(1);
    D.ResultWord(10);
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 3154;
    D.Enter(29,D.Frame^);
    Exit;
  B3154:
    D.ReturnFrame();
    Exit;
  B3155:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(79);
    PC := 3160;
    D.Enter(11,D.Frame^);
    Exit;
  B3160:
    v1 := D.Pool()+468;
    v2 := D.Reserve(1);
    D.ResultWord(11);
    D.ResultWord(v1);
    D.ResultWord(3);
    D.SaveValues();
    D.Store(v2);
    v3 := D.Take();
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    D.RestoreValues(v3);
    D.ResultWord(0);
    PC := 3176;
    D.Enter(29,D.Frame^);
    Exit;
  B3176:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B3179, B3183, B3184, B3191;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      3179: goto B3179;
      3183: goto B3183;
      3184: goto B3184;
      3191: goto B3191;
    else D.Trap('invalid continuation') end;
  B3179:
    D.SaveValues();
    v1 := D.Words[D.Global(4)];
    if v1=0 then begin D.Step(3184); goto B3184 end else begin D.Step(3183); goto B3183 end;
  B3183:
    D.ReturnFrame();
    Exit;
  B3184:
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
    PC := 3191;
    D.Enter(29,D.Frame^);
    Exit;
  B3191:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B3192, B3196, B3197, B3206, B3219;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      3192: goto B3192;
      3196: goto B3196;
      3197: goto B3197;
      3206: goto B3206;
      3219: goto B3219;
    else D.Trap('invalid continuation') end;
  B3192:
    D.SaveValues();
    v1 := D.Words[D.Global(4)];
    if v1=0 then begin D.Step(3197); goto B3197 end else begin D.Step(3196); goto B3196 end;
  B3196:
    D.ReturnFrame();
    Exit;
  B3197:
    D.Words[D.Global(4)] := 1;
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
    PC := 3206;
    D.Enter(29,D.Frame^);
    Exit;
  B3206:
    v1 := D.Pool()+469;
    v2 := -(1);
    v3 := D.ExternalWord(D.Target(4),5);
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(29);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 3219;
    D.IndirectCall();
    Exit;
  B3219:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B3220, B3227;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      3220: goto B3220;
      3227: goto B3227;
    else D.Trap('invalid continuation') end;
  B3220:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(0);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 3227;
    D.Enter(9,D.Frame^);
    Exit;
  B3227:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B3228, B3234, B3239, B3263, B3271, B3273;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      3228: goto B3228;
      3234: goto B3234;
      3239: goto B3239;
      3263: goto B3263;
      3271: goto B3271;
      3273: goto B3273;
    else D.Trap('invalid continuation') end;
  B3228:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Global(25);
    D.ResultWord(v2);
    PC := 3234;
    D.Invoke(D.Target(4),13);
    Exit;
  B3234:
    v1 := D.Global(14);
    D.ResultWord(v1);
    PC := 3239;
    D.Invoke(D.Target(4),12);
    Exit;
  B3239:
    v1 := D.Words[D.Global(3)];
    D.Words[D.Global(13)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(15)] := v2;
    v3 := D.Token(0,10);
    D.Words[D.Check(Int64(v2)+3)] := v3;
    v4 := D.Global(27);
    v5 := D.Global(28);
    v6 := -(1);
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(2048);
    D.ResultWord(4);
    PC := 3263;
    D.Invoke(D.Target(4),10);
    Exit;
  B3263:
    v1 := D.Global(24);
    D.ResultWord(v1);
    D.ResultWord(1024);
    PC := 3271;
    D.Invoke(D.Target(4),8);
    Exit;
  B3271:
    PC := 3273;
    D.Enter(27,D.Frame^);
    Exit;
  B3273:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B3274, B3280, B3289, B3297, B3304, B3306, B3314, B3316, B3321, B3326;
  var v1, v2: LongInt;
  begin
    case PC of
      3274: goto B3274;
      3280: goto B3280;
      3289: goto B3289;
      3297: goto B3297;
      3304: goto B3304;
      3306: goto B3306;
      3314: goto B3314;
      3316: goto B3316;
      3321: goto B3321;
      3326: goto B3326;
    else D.Trap('invalid continuation') end;
  B3274:
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    PC := 3280;
    D.Enter(28,D.Frame^);
    Exit;
  B3280:
    v1 := D.Global(27);
    v2 := D.Global(28);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(4);
    PC := 3289;
    D.Invoke(D.Target(4),10);
    Exit;
  B3289:
    v1 := D.Global(24);
    D.ResultWord(v1);
    D.ResultWord(1024);
    PC := 3297;
    D.Invoke(D.Target(4),9);
    Exit;
  B3297:
    v1 := D.Words[D.Global(25)];
    v2 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3304;
    D.Invoke(D.Target(4),16);
    Exit;
  B3304:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3316); goto B3316 end else begin D.Step(3306); goto B3306 end;
  B3306:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    D.ResultWord(1024);
    PC := 3314;
    D.Invoke(D.Target(4),9);
    Exit;
  B3314:
    begin D.Step(3297); goto B3297 end;
  B3316:
    v1 := D.Global(25);
    D.ResultWord(v1);
    PC := 3321;
    D.Invoke(D.Target(4),14);
    Exit;
  B3321:
    v1 := D.Global(14);
    D.ResultWord(v1);
    PC := 3326;
    D.Invoke(D.Target(4),14);
    Exit;
  B3326:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B3327;
  var v1, v2: LongInt;
  begin
    case PC of
      3327: goto B3327;
    else D.Trap('invalid continuation') end;
  B3327:
    D.Words[D.Global(14)] := 2147483520;
    D.Words[D.Global(15)] := 2147483520;
    D.Words[D.Global(18)] := 2147483520;
    v1 := -(1);
    D.Words[D.Global(19)] := v1;
    D.Words[D.Global(24)] := 2147483520;
    D.Words[D.Global(25)] := 2147483520;
    D.Words[D.Global(27)] := 2147483520;
    v2 := -(1);
    D.Words[D.Global(28)] := v2;
    D.Words[D.Global(9)] := 0;
    D.Words[D.Global(4)] := 0;
    D.Words[D.Global(12)] := 0;
    D.Words[D.Global(15)] := 2147483520;
    D.Words[D.Global(3)] := 0;
    D.Words[D.Global(13)] := 0;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    124..191: Routine14;
    192..192: Routine15;
    210..233: Routine16;
    234..471: Routine17;
    474..770: Routine18;
    771..954: Routine19;
    955..1058: Routine20;
    1060..1267: Routine21;
    1268..1352: Routine2;
    1359..1507: Routine22;
    1533..1589: Routine1;
    1590..1598: Routine23;
    1623..1999: Routine11;
    2002..2022: Routine4;
    2024..2391: Routine3;
    2394..2406: Routine24;
    2407..2805: Routine25;
    2806..2895: Routine26;
    2896..2922: Routine27;
    2923..2923: Routine28;
    2924..3026: Routine29;
    3030..3081: Routine30;
    3082..3098: Routine5;
    3099..3117: Routine7;
    3118..3176: Routine6;
    3179..3191: Routine8;
    3192..3219: Routine9;
    3220..3227: Routine10;
    3228..3273: Routine12;
    3274..3326: Routine13;
    3327..3327: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

unit ExAot225_mcVis;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from m86a/mcVis.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init225(var Image: TCodeModule);
procedure Run225(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init225(var Image: TCodeModule);
  const DataBytes: array[0..1487] of Byte = (
    109,99,86,105,115,0,0,0,32,32,0,0,45,62,37,36,53,104,92,110,0,0,0,0,32,32,34,37,115,34,0,0,
    92,110,0,0,32,32,0,0,37,36,53,104,32,0,0,0,109,111,100,117,108,101,92,110,0,0,0,0,112,114,111,99,
    101,100,117,114,101,0,0,0,105,110,108,105,110,101,0,0,112,114,111,99,95,98,111,100,121,92,110,0,99,111,100,101,
    95,98,111,100,121,92,110,0,118,97,114,32,32,32,0,0,86,65,82,0,86,65,76,0,117,115,97,103,101,32,92,110,
    0,0,0,0,101,110,117,109,101,114,97,116,105,111,110,92,110,0,0,0,99,111,110,115,116,32,0,0,105,110,116,101,
    103,101,114,92,110,0,0,0,98,111,111,108,101,97,110,92,110,0,0,0,100,121,110,97,114,114,32,92,110,0,0,0,
    112,97,99,107,101,100,95,100,121,110,97,114,114,32,92,110,0,0,0,0,112,97,114,114,97,121,95,111,102,32,92,110,
    0,0,0,0,97,114,114,97,121,95,111,102,32,92,110,0,97,114,114,97,121,32,92,110,0,0,0,0,112,97,99,107,
    101,100,32,97,114,114,97,121,32,92,110,0,114,101,97,108,32,32,92,110,0,0,0,0,99,104,97,114,32,32,92,110,
    0,0,0,0,115,101,116,32,32,32,92,110,0,0,0,0,114,101,99,111,114,100,92,110,0,0,0,0,112,97,99,107,
    101,100,95,114,101,99,111,114,100,92,110,0,112,111,105,110,116,101,114,92,110,0,0,0,112,114,111,102,105,108,101,92,
    110,0,0,0,98,108,111,99,107,32,92,110,0,0,0,0,97,115,115,105,103,110,92,110,0,0,0,0,99,97,108,108,
    32,32,92,110,0,0,0,0,115,101,108,101,99,116,92,110,0,0,0,0,105,102,92,110,0,0,0,0,99,97,115,101,
    32,32,92,110,0,0,0,0,108,111,111,112,92,110,0,0,101,120,105,116,32,32,92,110,0,0,0,0,114,101,116,117,
    114,110,92,110,0,0,0,0,61,32,32,32,32,32,92,110,0,0,0,0,35,32,32,32,32,32,92,110,0,0,0,0,
    60,32,32,32,32,32,92,110,0,0,0,0,60,61,32,32,32,32,92,110,0,0,0,0,62,32,32,32,32,32,92,110,
    0,0,0,0,62,61,32,32,32,32,92,110,0,0,0,0,105,110,32,32,32,32,92,110,0,0,0,0,43,32,32,32,
    32,32,92,110,0,0,0,0,45,32,32,32,32,32,92,110,0,0,0,0,42,32,32,32,32,32,92,110,0,0,0,0,
    47,32,32,32,32,32,92,110,0,0,0,0,100,105,118,32,32,32,92,110,0,0,0,0,109,111,100,32,32,32,92,110,
    0,0,0,0,114,101,109,32,32,32,92,110,0,0,0,0,105,110,100,101,120,32,92,110,0,0,0,0,102,105,101,108,
    100,32,92,110,0,0,0,0,97,103,103,114,101,103,97,116,101,92,110,0,114,97,110,103,101,32,92,110,0,0,0,0,
    115,117,98,116,121,112,101,92,110,0,0,0,110,117,109,98,101,114,32,37,36,56,104,92,110,0,0,0,110,105,108,92,
    110,0,0,0,115,116,114,105,110,103,92,110,0,0,0,0,119,111,114,100,101,114,92,110,0,0,0,0,116,114,117,110,
    99,32,92,110,0,0,0,0,102,108,111,97,116,32,92,110,0,0,0,0,109,105,110,32,32,32,92,110,0,0,0,0,
    109,97,120,32,32,32,92,110,0,0,0,0,115,105,122,101,95,99,104,101,99,107,92,110,0,0,0,0,114,97,110,103,
    101,95,99,104,101,99,107,92,110,0,0,0,99,111,110,115,116,95,99,104,101,99,107,92,110,0,0,0,97,100,114,32,
    32,32,92,110,0,0,0,0,115,105,122,101,32,32,92,110,0,0,0,0,98,121,116,101,115,32,92,110,0,0,0,0,
    98,105,116,115,32,32,92,110,0,0,0,0,104,105,103,104,32,32,92,110,0,0,0,0,108,101,110,32,32,32,92,110,
    0,0,0,0,97,115,115,101,114,116,92,110,0,0,0,0,112,114,111,103,114,97,109,95,99,104,101,99,107,92,110,0,
    105,110,99,108,32,32,92,110,0,0,0,0,101,120,99,108,32,32,92,110,0,0,0,0,94,32,32,32,32,32,92,110,
    0,0,0,0,114,111,108,32,32,32,92,110,0,0,0,0,114,111,114,32,32,32,92,110,0,0,0,0,110,111,116,32,
    32,32,92,110,0,0,0,0,103,111,116,111,92,110,0,0,99,111,110,116,105,110,117,101,92,110,0,0,105,110,99,32,
    32,32,92,110,0,0,0,0,105,110,99,32,32,32,92,110,0,0,0,0,110,101,119,92,110,0,0,0,100,105,115,112,
    111,115,101,92,110,0,0,0,114,101,115,105,122,101,92,110,0,0,0,0,42,42,42,32,37,100,32,42,42,42,92,110,
    0,0,0,0,37,5,0,0,16,5,0,0,50,5,0,0,115,1,0,0,229,0,0,0,247,0,0,0,47,1,0,0,
    147,1,0,0,134,1,0,0,183,1,0,0,56,2,0,0,226,4,0,0,249,4,0,0,170,1,0,0,43,2,0,0,
    69,2,0,0,5,2,0,0,196,1,0,0,154,7,0,0,245,1,0,0,85,2,0,0,24,2,0,0,212,1,0,0,
    229,1,0,0,101,2,0,0,117,2,0,0,133,2,0,0,154,7,0,0,154,7,0,0,209,5,0,0,167,5,0,0,
    188,5,0,0,154,7,0,0,58,6,0,0,154,7,0,0,79,6,0,0,37,6,0,0,129,5,0,0,148,5,0,0,
    230,5,0,0,251,5,0,0,16,6,0,0,154,7,0,0,154,7,0,0,154,7,0,0,92,3,0,0,115,3,0,0,
    138,3,0,0,161,3,0,0,184,3,0,0,207,3,0,0,230,3,0,0,253,3,0,0,20,4,0,0,43,4,0,0,
    66,4,0,0,89,4,0,0,112,4,0,0,135,4,0,0,211,6,0,0,223,6,0,0,235,6,0,0,158,4,0,0,
    184,4,0,0,87,5,0,0,108,5,0,0,66,5,0,0,191,6,0,0,207,4,0,0,213,0,0,0,9,1,0,0,
    28,1,0,0,154,2,0,0,170,2,0,0,193,2,0,0,214,2,0,0,233,2,0,0,10,3,0,0,34,3,0,0,
    58,3,0,0,74,3,0,0,146,6,0,0,169,6,0,0,252,6,0,0,21,7,0,0,33,7,0,0,55,7,0,0,
    123,6,0,0,100,6,0,0,154,7,0,0,77,7,0,0,104,7,0,0,126,7,0,0,182,7,0,0,174,7,0,0,
    137,0,0,0,24,0,0,0,41,0,0,0,91,0,0,0);

  begin with Image do begin
    Name := 'mcVis'; Path := Name+'.pas';
    Pool := 366; Procs := 6; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 8; SetLength(Imports,5);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 234;
    Imports[1].Target := 231;
    Imports[2].Target := 223;
    Imports[3].Target := 7;
    Imports[4].Target := 227;
  end end;

procedure Run225(var PC: Integer; const D: TDirectContext);
  procedure Routine3;
  label B24, B25, B30, B35, B40;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      24: goto B24;
      25: goto B25;
      30: goto B30;
      35: goto B35;
      40: goto B40;
    else D.Trap('invalid continuation') end;
  B24:
    v1 := D.Argument();
    D.Store(v1);
    begin D.Step(25); goto B25 end;
  B25:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(40); goto B40 end else begin D.Step(30); goto B30 end;
  B30:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(v2)];
    D.ResultWord(v1);
    PC := 35;
    D.Enter(2,v3);
    Exit;
  B35:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    begin D.Step(25); goto B25 end;
  B40:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B41, B57, B67, B76, B88;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      41: goto B41;
      57: goto B57;
      67: goto B67;
      76: goto B76;
      88: goto B88;
    else D.Trap('invalid continuation') end;
  B41:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 0;
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(v2)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := LongInt(Int64(v4) - (1));
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := Ord(v5 >= 0);
    if v6=0 then begin D.Step(76); goto B76 end else begin D.Step(57); goto B57 end;
  B57:
    v1 := D.Pool()+2;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 67;
    D.Invoke(D.Target(2),5);
    Exit;
  B67:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(57); goto B57 end else begin D.Step(76); goto B76 end;
  B76:
    v1 := D.Pool()+3;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 88;
    D.Invoke(D.Target(2),5);
    Exit;
  B88:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B91, B101, B104, B112, B115, B124, B126, B136;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      91: goto B91;
      101: goto B101;
      104: goto B104;
      112: goto B112;
      115: goto B115;
      124: goto B124;
      126: goto B126;
      136: goto B136;
    else D.Trap('invalid continuation') end;
  B91:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(16);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.ResultWord(v4);
    D.ResultWord(0);
    begin D.Step(101); goto B101 end;
  B101:
    v1 := D.Argument();
    v2 := D.Argument();
    v3 := Ord(v2 > v1);
    if v3=0 then begin D.Step(126); goto B126 end else begin D.Step(104); goto B104 end;
  B104:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(63);
    PC := 112;
    D.Invoke(D.Target(3),2);
    Exit;
  B112:
    v1 := D.Pool()+6;
    D.ResultWord(v1);
    begin D.Step(115); goto B115 end;
  B115:
    v1 := D.Reserve(0);
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v2);
    D.ResultWord(6);
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 124;
    D.Invoke(D.Target(2),5);
    Exit;
  B124:
    D.Release(1);
    begin D.Step(126); goto B126 end;
  B126:
    v1 := D.Pool()+8;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 136;
    D.Invoke(D.Target(2),5);
    Exit;
  B136:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B137, B151, B152, B164, B174, B183, B199, B210, B213, B223, B226, B229, B239, B241, B244, B247, B257, B259, B262, B265, B275, B278, B281, B284, B294, B297, B300, B303, B313, B321, B331, B337, B345, B355, B361, B364, B366, B368, B371, B381, B384, B387, B390, B400, B403, B413, B415, B420, B423, B426, B436, B439, B449, B452, B462, B465, B468, B479, B482, B485, B495, B498, B501, B511, B514, B517, B527, B530, B533, B536, B546, B549, B552, B555, B565, B568, B578, B581, B591, B594, B597, B607, B610, B613, B623, B626, B629, B639, B642, B645, B655, B658, B663, B666, B676, B679;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      137: goto B137;
      151: goto B151;
      152: goto B152;
      164: goto B164;
      174: goto B174;
      183: goto B183;
      199: goto B199;
      210: goto B210;
      213: goto B213;
      223: goto B223;
      226: goto B226;
      229: goto B229;
      239: goto B239;
      241: goto B241;
      244: goto B244;
      247: goto B247;
      257: goto B257;
      259: goto B259;
      262: goto B262;
      265: goto B265;
      275: goto B275;
      278: goto B278;
      281: goto B281;
      284: goto B284;
      294: goto B294;
      297: goto B297;
      300: goto B300;
      303: goto B303;
      313: goto B313;
      321: goto B321;
      331: goto B331;
      337: goto B337;
      345: goto B345;
      355: goto B355;
      361: goto B361;
      364: goto B364;
      366: goto B366;
      368: goto B368;
      371: goto B371;
      381: goto B381;
      384: goto B384;
      387: goto B387;
      390: goto B390;
      400: goto B400;
      403: goto B403;
      413: goto B413;
      415: goto B415;
      420: goto B420;
      423: goto B423;
      426: goto B426;
      436: goto B436;
      439: goto B439;
      449: goto B449;
      452: goto B452;
      462: goto B462;
      465: goto B465;
      468: goto B468;
      479: goto B479;
      482: goto B482;
      485: goto B485;
      495: goto B495;
      498: goto B498;
      501: goto B501;
      511: goto B511;
      514: goto B514;
      517: goto B517;
      527: goto B527;
      530: goto B530;
      533: goto B533;
      536: goto B536;
      546: goto B546;
      549: goto B549;
      552: goto B552;
      555: goto B555;
      565: goto B565;
      568: goto B568;
      578: goto B578;
      581: goto B581;
      591: goto B591;
      594: goto B594;
      597: goto B597;
      607: goto B607;
      610: goto B610;
      613: goto B613;
      623: goto B623;
      626: goto B626;
      629: goto B629;
      639: goto B639;
      642: goto B642;
      645: goto B645;
      655: goto B655;
      658: goto B658;
      663: goto B663;
      666: goto B666;
      676: goto B676;
      679: goto B679;
    else D.Trap('invalid continuation') end;
  B137:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+273;
    D.Words[D.Check(D.Frame^+8)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(152); goto B152 end else begin D.Step(151); goto B151 end;
  B151:
    D.ReturnFrame();
    Exit;
  B152:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(183); goto B183 end else begin D.Step(164); goto B164 end;
  B164:
    v1 := D.Pool()+9;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 174;
    D.Invoke(D.Target(2),5);
    Exit;
  B174:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(164); goto B164 end else begin D.Step(183); goto B183 end;
  B183:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (5));
    Inc(D.Words[D.Check(v2)],1);
    v3 := D.Pool()+10;
    v4 := D.Reserve(0);
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v5);
    D.ResultWord(v3);
    D.ResultWord(5);
    D.ResultWord(v4);
    D.ResultWord(0);
    PC := 199;
    D.Invoke(D.Target(2),5);
    Exit;
  B199:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord((v2>=0) and (v2<=92));
    D.ResultWord(v2);
    if v3=0 then begin PC := 1945; Exit end else begin D.Step(210); goto B210 end;
  B210:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B213:
    v1 := D.Pool()+12;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 223;
    D.Invoke(D.Target(2),5);
    Exit;
  B223:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 226;
    D.Enter(3,D.Frame^);
    Exit;
  B226:
    begin PC := 1961; Exit end;
  B229:
    v1 := D.Pool()+15;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(9);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 239;
    D.Invoke(D.Target(2),5);
    Exit;
  B239:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 241;
    D.Enter(5,D.Frame^);
    Exit;
  B241:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    PC := 244;
    D.Enter(4,D.Frame^);
    Exit;
  B244:
    begin PC := 1961; Exit end;
  B247:
    v1 := D.Pool()+18;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 257;
    D.Invoke(D.Target(2),5);
    Exit;
  B257:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 259;
    D.Enter(5,D.Frame^);
    Exit;
  B259:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    PC := 262;
    D.Enter(4,D.Frame^);
    Exit;
  B262:
    begin PC := 1961; Exit end;
  B265:
    v1 := D.Pool()+20;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(11);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 275;
    D.Invoke(D.Target(2),5);
    Exit;
  B275:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    PC := 278;
    D.Enter(4,D.Frame^);
    Exit;
  B278:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 281;
    D.Enter(3,D.Frame^);
    Exit;
  B281:
    begin PC := 1961; Exit end;
  B284:
    v1 := D.Pool()+23;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(11);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 294;
    D.Invoke(D.Target(2),5);
    Exit;
  B294:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    PC := 297;
    D.Enter(4,D.Frame^);
    Exit;
  B297:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 300;
    D.Enter(3,D.Frame^);
    Exit;
  B300:
    begin PC := 1961; Exit end;
  B303:
    v1 := D.Pool()+26;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 313;
    D.Invoke(D.Target(2),5);
    Exit;
  B313:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 = 28);
    if v4=0 then begin D.Step(337); goto B337 end else begin D.Step(321); goto B321 end;
  B321:
    v1 := D.Pool()+28;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 331;
    D.Invoke(D.Target(2),5);
    Exit;
  B331:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    begin D.Step(364); goto B364 end;
  B337:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 = 28);
    if v4=0 then begin D.Step(361); goto B361 end else begin D.Step(345); goto B345 end;
  B345:
    v1 := D.Pool()+29;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 355;
    D.Invoke(D.Target(2),5);
    Exit;
  B355:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    begin D.Step(364); goto B364 end;
  B361:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(364); goto B364 end;
  B364:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 366;
    D.Enter(5,D.Frame^);
    Exit;
  B366:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 368;
    D.Enter(4,D.Frame^);
    Exit;
  B368:
    begin PC := 1961; Exit end;
  B371:
    v1 := D.Pool()+30;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 381;
    D.Invoke(D.Target(2),5);
    Exit;
  B381:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 384;
    D.Enter(4,D.Frame^);
    Exit;
  B384:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.ResultWord(v2);
    PC := 387;
    D.Enter(4,D.Frame^);
    Exit;
  B387:
    begin PC := 1961; Exit end;
  B390:
    v1 := D.Pool()+33;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(13);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 400;
    D.Invoke(D.Target(2),5);
    Exit;
  B400:
    begin PC := 1961; Exit end;
  B403:
    v1 := D.Pool()+37;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 413;
    D.Invoke(D.Target(2),5);
    Exit;
  B413:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 415;
    D.Enter(5,D.Frame^);
    Exit;
  B415:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 420;
    D.Enter(2,v3);
    Exit;
  B420:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    PC := 423;
    D.Enter(4,D.Frame^);
    Exit;
  B423:
    begin PC := 1961; Exit end;
  B426:
    v1 := D.Pool()+39;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(9);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 436;
    D.Invoke(D.Target(2),5);
    Exit;
  B436:
    begin PC := 1961; Exit end;
  B439:
    v1 := D.Pool()+42;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(9);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 449;
    D.Invoke(D.Target(2),5);
    Exit;
  B449:
    begin PC := 1961; Exit end;
  B452:
    v1 := D.Pool()+45;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(9);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 462;
    D.Invoke(D.Target(2),5);
    Exit;
  B462:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.ResultWord(v2);
    PC := 465;
    D.Enter(4,D.Frame^);
    Exit;
  B465:
    begin PC := 1961; Exit end;
  B468:
    v1 := D.Pool()+48;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(16);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 479;
    D.Invoke(D.Target(2),5);
    Exit;
  B479:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.ResultWord(v2);
    PC := 482;
    D.Enter(4,D.Frame^);
    Exit;
  B482:
    begin PC := 1961; Exit end;
  B485:
    v1 := D.Pool()+53;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(12);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 495;
    D.Invoke(D.Target(2),5);
    Exit;
  B495:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.ResultWord(v2);
    PC := 498;
    D.Enter(4,D.Frame^);
    Exit;
  B498:
    begin PC := 1961; Exit end;
  B501:
    v1 := D.Pool()+57;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(11);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 511;
    D.Invoke(D.Target(2),5);
    Exit;
  B511:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.ResultWord(v2);
    PC := 514;
    D.Enter(4,D.Frame^);
    Exit;
  B514:
    begin PC := 1961; Exit end;
  B517:
    v1 := D.Pool()+60;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 527;
    D.Invoke(D.Target(2),5);
    Exit;
  B527:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    PC := 530;
    D.Enter(4,D.Frame^);
    Exit;
  B530:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.ResultWord(v2);
    PC := 533;
    D.Enter(4,D.Frame^);
    Exit;
  B533:
    begin PC := 1961; Exit end;
  B536:
    v1 := D.Pool()+63;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(15);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 546;
    D.Invoke(D.Target(2),5);
    Exit;
  B546:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    PC := 549;
    D.Enter(4,D.Frame^);
    Exit;
  B549:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.ResultWord(v2);
    PC := 552;
    D.Enter(4,D.Frame^);
    Exit;
  B552:
    begin PC := 1961; Exit end;
  B555:
    v1 := D.Pool()+67;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 565;
    D.Invoke(D.Target(2),5);
    Exit;
  B565:
    begin PC := 1961; Exit end;
  B568:
    v1 := D.Pool()+70;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 578;
    D.Invoke(D.Target(2),5);
    Exit;
  B578:
    begin PC := 1961; Exit end;
  B581:
    v1 := D.Pool()+73;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 591;
    D.Invoke(D.Target(2),5);
    Exit;
  B591:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 594;
    D.Enter(4,D.Frame^);
    Exit;
  B594:
    begin PC := 1961; Exit end;
  B597:
    v1 := D.Pool()+76;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 607;
    D.Invoke(D.Target(2),5);
    Exit;
  B607:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 610;
    D.Enter(3,D.Frame^);
    Exit;
  B610:
    begin PC := 1961; Exit end;
  B613:
    v1 := D.Pool()+79;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(15);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 623;
    D.Invoke(D.Target(2),5);
    Exit;
  B623:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 626;
    D.Enter(3,D.Frame^);
    Exit;
  B626:
    begin PC := 1961; Exit end;
  B629:
    v1 := D.Pool()+83;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(9);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 639;
    D.Invoke(D.Target(2),5);
    Exit;
  B639:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 642;
    D.Enter(4,D.Frame^);
    Exit;
  B642:
    begin PC := 1961; Exit end;
  B645:
    v1 := D.Pool()+86;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(9);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 655;
    D.Invoke(D.Target(2),5);
    Exit;
  B655:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 658;
    D.Enter(3,D.Frame^);
    Exit;
  B658:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 663;
    D.Enter(2,v3);
    Exit;
  B663:
    begin PC := 1961; Exit end;
  B666:
    v1 := D.Pool()+89;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 676;
    D.Invoke(D.Target(2),5);
    Exit;
  B676:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 679;
    D.Enter(3,D.Frame^);
    Exit;
  B679:
    begin PC := 1961; Exit end;
  end;
  procedure Routine2_1;
  label B682, B692, B697, B702, B705, B715, B720, B723, B726, B736, B739, B742, B745, B755, B761, B764, B769, B772, B775, B778, B788, B793, B796, B799, B802, B812, B815, B820, B823, B826, B836, B839, B842, B852, B857, B860, B870, B875, B880, B883, B893, B898, B903, B906, B916, B921, B926, B929, B939, B944, B949, B952, B962, B967, B972, B975, B985, B990, B995, B998, B1008, B1013, B1018, B1021, B1031, B1036, B1041, B1044, B1054, B1059, B1064, B1067, B1077, B1082, B1087, B1090, B1100, B1105, B1110, B1113, B1123, B1128, B1133, B1136, B1146, B1151, B1156, B1159, B1169, B1174, B1179, B1182, B1192, B1195, B1200, B1205;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      682: goto B682;
      692: goto B692;
      697: goto B697;
      702: goto B702;
      705: goto B705;
      715: goto B715;
      720: goto B720;
      723: goto B723;
      726: goto B726;
      736: goto B736;
      739: goto B739;
      742: goto B742;
      745: goto B745;
      755: goto B755;
      761: goto B761;
      764: goto B764;
      769: goto B769;
      772: goto B772;
      775: goto B775;
      778: goto B778;
      788: goto B788;
      793: goto B793;
      796: goto B796;
      799: goto B799;
      802: goto B802;
      812: goto B812;
      815: goto B815;
      820: goto B820;
      823: goto B823;
      826: goto B826;
      836: goto B836;
      839: goto B839;
      842: goto B842;
      852: goto B852;
      857: goto B857;
      860: goto B860;
      870: goto B870;
      875: goto B875;
      880: goto B880;
      883: goto B883;
      893: goto B893;
      898: goto B898;
      903: goto B903;
      906: goto B906;
      916: goto B916;
      921: goto B921;
      926: goto B926;
      929: goto B929;
      939: goto B939;
      944: goto B944;
      949: goto B949;
      952: goto B952;
      962: goto B962;
      967: goto B967;
      972: goto B972;
      975: goto B975;
      985: goto B985;
      990: goto B990;
      995: goto B995;
      998: goto B998;
      1008: goto B1008;
      1013: goto B1013;
      1018: goto B1018;
      1021: goto B1021;
      1031: goto B1031;
      1036: goto B1036;
      1041: goto B1041;
      1044: goto B1044;
      1054: goto B1054;
      1059: goto B1059;
      1064: goto B1064;
      1067: goto B1067;
      1077: goto B1077;
      1082: goto B1082;
      1087: goto B1087;
      1090: goto B1090;
      1100: goto B1100;
      1105: goto B1105;
      1110: goto B1110;
      1113: goto B1113;
      1123: goto B1123;
      1128: goto B1128;
      1133: goto B1133;
      1136: goto B1136;
      1146: goto B1146;
      1151: goto B1151;
      1156: goto B1156;
      1159: goto B1159;
      1169: goto B1169;
      1174: goto B1174;
      1179: goto B1179;
      1182: goto B1182;
      1192: goto B1192;
      1195: goto B1195;
      1200: goto B1200;
      1205: goto B1205;
    else D.Trap('invalid continuation') end;
  B682:
    v1 := D.Pool()+92;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 692;
    D.Invoke(D.Target(2),5);
    Exit;
  B692:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 697;
    D.Enter(2,v3);
    Exit;
  B697:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 702;
    D.Enter(2,v3);
    Exit;
  B702:
    begin PC := 1961; Exit end;
  B705:
    v1 := D.Pool()+95;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 715;
    D.Invoke(D.Target(2),5);
    Exit;
  B715:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 720;
    D.Enter(2,v3);
    Exit;
  B720:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.ResultWord(v2);
    PC := 723;
    D.Enter(3,D.Frame^);
    Exit;
  B723:
    begin PC := 1961; Exit end;
  B726:
    v1 := D.Pool()+98;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 736;
    D.Invoke(D.Target(2),5);
    Exit;
  B736:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    PC := 739;
    D.Enter(3,D.Frame^);
    Exit;
  B739:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.ResultWord(v2);
    PC := 742;
    D.Enter(3,D.Frame^);
    Exit;
  B742:
    begin PC := 1961; Exit end;
  B745:
    v1 := D.Pool()+101;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 755;
    D.Invoke(D.Target(2),5);
    Exit;
  B755:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(764); goto B764 end else begin D.Step(761); goto B761 end;
  B761:
    D.Trap('TRAP 72');
    Exit;
  B764:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 769;
    D.Enter(2,v3);
    Exit;
  B769:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    PC := 772;
    D.Enter(3,D.Frame^);
    Exit;
  B772:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.ResultWord(v2);
    PC := 775;
    D.Enter(3,D.Frame^);
    Exit;
  B775:
    begin PC := 1961; Exit end;
  B778:
    v1 := D.Pool()+103;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 788;
    D.Invoke(D.Target(2),5);
    Exit;
  B788:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 793;
    D.Enter(2,v3);
    Exit;
  B793:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.ResultWord(v2);
    PC := 796;
    D.Enter(3,D.Frame^);
    Exit;
  B796:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    PC := 799;
    D.Enter(3,D.Frame^);
    Exit;
  B799:
    begin PC := 1961; Exit end;
  B802:
    v1 := D.Pool()+106;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 812;
    D.Invoke(D.Target(2),5);
    Exit;
  B812:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    PC := 815;
    D.Enter(3,D.Frame^);
    Exit;
  B815:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 820;
    D.Enter(2,v3);
    Exit;
  B820:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 823;
    D.Enter(3,D.Frame^);
    Exit;
  B823:
    begin PC := 1961; Exit end;
  B826:
    v1 := D.Pool()+108;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 836;
    D.Invoke(D.Target(2),5);
    Exit;
  B836:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 839;
    D.Enter(4,D.Frame^);
    Exit;
  B839:
    begin PC := 1961; Exit end;
  B842:
    v1 := D.Pool()+111;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 852;
    D.Invoke(D.Target(2),5);
    Exit;
  B852:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 857;
    D.Enter(2,v3);
    Exit;
  B857:
    begin PC := 1961; Exit end;
  B860:
    v1 := D.Pool()+114;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 870;
    D.Invoke(D.Target(2),5);
    Exit;
  B870:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 875;
    D.Enter(2,v3);
    Exit;
  B875:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 880;
    D.Enter(2,v3);
    Exit;
  B880:
    begin PC := 1961; Exit end;
  B883:
    v1 := D.Pool()+117;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 893;
    D.Invoke(D.Target(2),5);
    Exit;
  B893:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 898;
    D.Enter(2,v3);
    Exit;
  B898:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 903;
    D.Enter(2,v3);
    Exit;
  B903:
    begin PC := 1961; Exit end;
  B906:
    v1 := D.Pool()+120;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 916;
    D.Invoke(D.Target(2),5);
    Exit;
  B916:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 921;
    D.Enter(2,v3);
    Exit;
  B921:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 926;
    D.Enter(2,v3);
    Exit;
  B926:
    begin PC := 1961; Exit end;
  B929:
    v1 := D.Pool()+123;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 939;
    D.Invoke(D.Target(2),5);
    Exit;
  B939:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 944;
    D.Enter(2,v3);
    Exit;
  B944:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 949;
    D.Enter(2,v3);
    Exit;
  B949:
    begin PC := 1961; Exit end;
  B952:
    v1 := D.Pool()+126;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 962;
    D.Invoke(D.Target(2),5);
    Exit;
  B962:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 967;
    D.Enter(2,v3);
    Exit;
  B967:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 972;
    D.Enter(2,v3);
    Exit;
  B972:
    begin PC := 1961; Exit end;
  B975:
    v1 := D.Pool()+129;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 985;
    D.Invoke(D.Target(2),5);
    Exit;
  B985:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 990;
    D.Enter(2,v3);
    Exit;
  B990:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 995;
    D.Enter(2,v3);
    Exit;
  B995:
    begin PC := 1961; Exit end;
  B998:
    v1 := D.Pool()+132;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1008;
    D.Invoke(D.Target(2),5);
    Exit;
  B1008:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 1013;
    D.Enter(2,v3);
    Exit;
  B1013:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 1018;
    D.Enter(2,v3);
    Exit;
  B1018:
    begin PC := 1961; Exit end;
  B1021:
    v1 := D.Pool()+135;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1031;
    D.Invoke(D.Target(2),5);
    Exit;
  B1031:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 1036;
    D.Enter(2,v3);
    Exit;
  B1036:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 1041;
    D.Enter(2,v3);
    Exit;
  B1041:
    begin PC := 1961; Exit end;
  B1044:
    v1 := D.Pool()+138;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1054;
    D.Invoke(D.Target(2),5);
    Exit;
  B1054:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 1059;
    D.Enter(2,v3);
    Exit;
  B1059:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 1064;
    D.Enter(2,v3);
    Exit;
  B1064:
    begin PC := 1961; Exit end;
  B1067:
    v1 := D.Pool()+141;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1077;
    D.Invoke(D.Target(2),5);
    Exit;
  B1077:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 1082;
    D.Enter(2,v3);
    Exit;
  B1082:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 1087;
    D.Enter(2,v3);
    Exit;
  B1087:
    begin PC := 1961; Exit end;
  B1090:
    v1 := D.Pool()+144;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1100;
    D.Invoke(D.Target(2),5);
    Exit;
  B1100:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 1105;
    D.Enter(2,v3);
    Exit;
  B1105:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 1110;
    D.Enter(2,v3);
    Exit;
  B1110:
    begin PC := 1961; Exit end;
  B1113:
    v1 := D.Pool()+147;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1123;
    D.Invoke(D.Target(2),5);
    Exit;
  B1123:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 1128;
    D.Enter(2,v3);
    Exit;
  B1128:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 1133;
    D.Enter(2,v3);
    Exit;
  B1133:
    begin PC := 1961; Exit end;
  B1136:
    v1 := D.Pool()+150;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1146;
    D.Invoke(D.Target(2),5);
    Exit;
  B1146:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 1151;
    D.Enter(2,v3);
    Exit;
  B1151:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 1156;
    D.Enter(2,v3);
    Exit;
  B1156:
    begin PC := 1961; Exit end;
  B1159:
    v1 := D.Pool()+153;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1169;
    D.Invoke(D.Target(2),5);
    Exit;
  B1169:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 1174;
    D.Enter(2,v3);
    Exit;
  B1174:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 1179;
    D.Enter(2,v3);
    Exit;
  B1179:
    begin PC := 1961; Exit end;
  B1182:
    v1 := D.Pool()+156;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1192;
    D.Invoke(D.Target(2),5);
    Exit;
  B1192:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 1195;
    D.Enter(4,D.Frame^);
    Exit;
  B1195:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 1200;
    D.Enter(2,v3);
    Exit;
  B1200:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 1205;
    D.Enter(2,v3);
    Exit;
  B1205:
    begin PC := 1961; Exit end;
  end;
  procedure Routine2_2;
  label B1208, B1218, B1223, B1228, B1231, B1241, B1244, B1247, B1250, B1260, B1265, B1270, B1273, B1283, B1288, B1293, B1296, B1309, B1314, B1317, B1327, B1330, B1340, B1343, B1346, B1356, B1359, B1364, B1367, B1377, B1380, B1385, B1388, B1398, B1401, B1406, B1409, B1419, B1422, B1425, B1428, B1438, B1441, B1444, B1447, B1457, B1460, B1465, B1468, B1478, B1481, B1486, B1489, B1499, B1502, B1507, B1510, B1520, B1523, B1528, B1531, B1541, B1544, B1549, B1552, B1562, B1565, B1570, B1573, B1583, B1586, B1591, B1594, B1604, B1607, B1612, B1615, B1625, B1628, B1633, B1636, B1646, B1651, B1656, B1659, B1669, B1674, B1679, B1682, B1692, B1697, B1702, B1705, B1715, B1720, B1725;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1208: goto B1208;
      1218: goto B1218;
      1223: goto B1223;
      1228: goto B1228;
      1231: goto B1231;
      1241: goto B1241;
      1244: goto B1244;
      1247: goto B1247;
      1250: goto B1250;
      1260: goto B1260;
      1265: goto B1265;
      1270: goto B1270;
      1273: goto B1273;
      1283: goto B1283;
      1288: goto B1288;
      1293: goto B1293;
      1296: goto B1296;
      1309: goto B1309;
      1314: goto B1314;
      1317: goto B1317;
      1327: goto B1327;
      1330: goto B1330;
      1340: goto B1340;
      1343: goto B1343;
      1346: goto B1346;
      1356: goto B1356;
      1359: goto B1359;
      1364: goto B1364;
      1367: goto B1367;
      1377: goto B1377;
      1380: goto B1380;
      1385: goto B1385;
      1388: goto B1388;
      1398: goto B1398;
      1401: goto B1401;
      1406: goto B1406;
      1409: goto B1409;
      1419: goto B1419;
      1422: goto B1422;
      1425: goto B1425;
      1428: goto B1428;
      1438: goto B1438;
      1441: goto B1441;
      1444: goto B1444;
      1447: goto B1447;
      1457: goto B1457;
      1460: goto B1460;
      1465: goto B1465;
      1468: goto B1468;
      1478: goto B1478;
      1481: goto B1481;
      1486: goto B1486;
      1489: goto B1489;
      1499: goto B1499;
      1502: goto B1502;
      1507: goto B1507;
      1510: goto B1510;
      1520: goto B1520;
      1523: goto B1523;
      1528: goto B1528;
      1531: goto B1531;
      1541: goto B1541;
      1544: goto B1544;
      1549: goto B1549;
      1552: goto B1552;
      1562: goto B1562;
      1565: goto B1565;
      1570: goto B1570;
      1573: goto B1573;
      1583: goto B1583;
      1586: goto B1586;
      1591: goto B1591;
      1594: goto B1594;
      1604: goto B1604;
      1607: goto B1607;
      1612: goto B1612;
      1615: goto B1615;
      1625: goto B1625;
      1628: goto B1628;
      1633: goto B1633;
      1636: goto B1636;
      1646: goto B1646;
      1651: goto B1651;
      1656: goto B1656;
      1659: goto B1659;
      1669: goto B1669;
      1674: goto B1674;
      1679: goto B1679;
      1682: goto B1682;
      1692: goto B1692;
      1697: goto B1697;
      1702: goto B1702;
      1705: goto B1705;
      1715: goto B1715;
      1720: goto B1720;
      1725: goto B1725;
    else D.Trap('invalid continuation') end;
  B1208:
    v1 := D.Pool()+159;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1218;
    D.Invoke(D.Target(2),5);
    Exit;
  B1218:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 1223;
    D.Enter(2,v3);
    Exit;
  B1223:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 1228;
    D.Enter(2,v3);
    Exit;
  B1228:
    begin PC := 1961; Exit end;
  B1231:
    v1 := D.Pool()+162;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(11);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1241;
    D.Invoke(D.Target(2),5);
    Exit;
  B1241:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    PC := 1244;
    D.Enter(4,D.Frame^);
    Exit;
  B1244:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.ResultWord(v2);
    PC := 1247;
    D.Enter(3,D.Frame^);
    Exit;
  B1247:
    begin PC := 1961; Exit end;
  B1250:
    v1 := D.Pool()+165;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1260;
    D.Invoke(D.Target(2),5);
    Exit;
  B1260:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 1265;
    D.Enter(2,v3);
    Exit;
  B1265:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 1270;
    D.Enter(2,v3);
    Exit;
  B1270:
    begin PC := 1961; Exit end;
  B1273:
    v1 := D.Pool()+168;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(9);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1283;
    D.Invoke(D.Target(2),5);
    Exit;
  B1283:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 1288;
    D.Enter(2,v3);
    Exit;
  B1288:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 1293;
    D.Enter(2,v3);
    Exit;
  B1293:
    begin PC := 1961; Exit end;
  B1296:
    v1 := D.Pool()+171;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(13);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1309;
    D.Invoke(D.Target(2),5);
    Exit;
  B1309:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 1314;
    D.Enter(4,D.Frame^);
    Exit;
  B1314:
    begin PC := 1961; Exit end;
  B1317:
    v1 := D.Pool()+175;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1327;
    D.Invoke(D.Target(2),5);
    Exit;
  B1327:
    begin PC := 1961; Exit end;
  B1330:
    v1 := D.Pool()+177;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1340;
    D.Invoke(D.Target(2),5);
    Exit;
  B1340:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 1343;
    D.Enter(4,D.Frame^);
    Exit;
  B1343:
    begin PC := 1961; Exit end;
  B1346:
    v1 := D.Pool()+180;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1356;
    D.Invoke(D.Target(2),5);
    Exit;
  B1356:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 1359;
    D.Enter(4,D.Frame^);
    Exit;
  B1359:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 1364;
    D.Enter(2,v3);
    Exit;
  B1364:
    begin PC := 1961; Exit end;
  B1367:
    v1 := D.Pool()+183;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1377;
    D.Invoke(D.Target(2),5);
    Exit;
  B1377:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 1380;
    D.Enter(4,D.Frame^);
    Exit;
  B1380:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 1385;
    D.Enter(2,v3);
    Exit;
  B1385:
    begin PC := 1961; Exit end;
  B1388:
    v1 := D.Pool()+186;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1398;
    D.Invoke(D.Target(2),5);
    Exit;
  B1398:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 1401;
    D.Enter(4,D.Frame^);
    Exit;
  B1401:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 1406;
    D.Enter(2,v3);
    Exit;
  B1406:
    begin PC := 1961; Exit end;
  B1409:
    v1 := D.Pool()+189;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1419;
    D.Invoke(D.Target(2),5);
    Exit;
  B1419:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 1422;
    D.Enter(4,D.Frame^);
    Exit;
  B1422:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.ResultWord(v2);
    PC := 1425;
    D.Enter(4,D.Frame^);
    Exit;
  B1425:
    begin PC := 1961; Exit end;
  B1428:
    v1 := D.Pool()+192;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1438;
    D.Invoke(D.Target(2),5);
    Exit;
  B1438:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 1441;
    D.Enter(4,D.Frame^);
    Exit;
  B1441:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.ResultWord(v2);
    PC := 1444;
    D.Enter(4,D.Frame^);
    Exit;
  B1444:
    begin PC := 1961; Exit end;
  B1447:
    v1 := D.Pool()+195;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(12);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1457;
    D.Invoke(D.Target(2),5);
    Exit;
  B1457:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 1460;
    D.Enter(4,D.Frame^);
    Exit;
  B1460:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 1465;
    D.Enter(2,v3);
    Exit;
  B1465:
    begin PC := 1961; Exit end;
  B1468:
    v1 := D.Pool()+199;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(13);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1478;
    D.Invoke(D.Target(2),5);
    Exit;
  B1478:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 1481;
    D.Enter(4,D.Frame^);
    Exit;
  B1481:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 1486;
    D.Enter(2,v3);
    Exit;
  B1486:
    begin PC := 1961; Exit end;
  B1489:
    v1 := D.Pool()+203;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(13);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1499;
    D.Invoke(D.Target(2),5);
    Exit;
  B1499:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 1502;
    D.Enter(4,D.Frame^);
    Exit;
  B1502:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 1507;
    D.Enter(2,v3);
    Exit;
  B1507:
    begin PC := 1961; Exit end;
  B1510:
    v1 := D.Pool()+207;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1520;
    D.Invoke(D.Target(2),5);
    Exit;
  B1520:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 1523;
    D.Enter(4,D.Frame^);
    Exit;
  B1523:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 1528;
    D.Enter(2,v3);
    Exit;
  B1528:
    begin PC := 1961; Exit end;
  B1531:
    v1 := D.Pool()+210;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1541;
    D.Invoke(D.Target(2),5);
    Exit;
  B1541:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 1544;
    D.Enter(4,D.Frame^);
    Exit;
  B1544:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 1549;
    D.Enter(2,v3);
    Exit;
  B1549:
    begin PC := 1961; Exit end;
  B1552:
    v1 := D.Pool()+213;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1562;
    D.Invoke(D.Target(2),5);
    Exit;
  B1562:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 1565;
    D.Enter(4,D.Frame^);
    Exit;
  B1565:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 1570;
    D.Enter(2,v3);
    Exit;
  B1570:
    begin PC := 1961; Exit end;
  B1573:
    v1 := D.Pool()+216;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1583;
    D.Invoke(D.Target(2),5);
    Exit;
  B1583:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 1586;
    D.Enter(4,D.Frame^);
    Exit;
  B1586:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 1591;
    D.Enter(2,v3);
    Exit;
  B1591:
    begin PC := 1961; Exit end;
  B1594:
    v1 := D.Pool()+219;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1604;
    D.Invoke(D.Target(2),5);
    Exit;
  B1604:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 1607;
    D.Enter(4,D.Frame^);
    Exit;
  B1607:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 1612;
    D.Enter(2,v3);
    Exit;
  B1612:
    begin PC := 1961; Exit end;
  B1615:
    v1 := D.Pool()+222;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1625;
    D.Invoke(D.Target(2),5);
    Exit;
  B1625:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 1628;
    D.Enter(4,D.Frame^);
    Exit;
  B1628:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 1633;
    D.Enter(2,v3);
    Exit;
  B1633:
    begin PC := 1961; Exit end;
  B1636:
    v1 := D.Pool()+225;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1646;
    D.Invoke(D.Target(2),5);
    Exit;
  B1646:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 1651;
    D.Enter(2,v3);
    Exit;
  B1651:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 1656;
    D.Enter(2,v3);
    Exit;
  B1656:
    begin PC := 1961; Exit end;
  B1659:
    v1 := D.Pool()+228;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(15);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1669;
    D.Invoke(D.Target(2),5);
    Exit;
  B1669:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 1674;
    D.Enter(2,v3);
    Exit;
  B1674:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 1679;
    D.Enter(2,v3);
    Exit;
  B1679:
    begin PC := 1961; Exit end;
  B1682:
    v1 := D.Pool()+232;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1692;
    D.Invoke(D.Target(2),5);
    Exit;
  B1692:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 1697;
    D.Enter(2,v3);
    Exit;
  B1697:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 1702;
    D.Enter(2,v3);
    Exit;
  B1702:
    begin PC := 1961; Exit end;
  B1705:
    v1 := D.Pool()+235;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1715;
    D.Invoke(D.Target(2),5);
    Exit;
  B1715:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 1720;
    D.Enter(2,v3);
    Exit;
  B1720:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 1725;
    D.Enter(2,v3);
    Exit;
  B1725:
    begin PC := 1961; Exit end;
  end;
  procedure Routine2_3;
  label B1727, B1737, B1740, B1745, B1747, B1757, B1759, B1769, B1771, B1781, B1786, B1788, B1798, B1801, B1806, B1811, B1813, B1823, B1825, B1835, B1840, B1845, B1847, B1857, B1862, B1867, B1869, B1879, B1884, B1889, B1894, B1896, B1906, B1911, B1916, B1918, B1928, B1933, B1938, B1943, B1945, B1946, B1959, B1961;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1727: goto B1727;
      1737: goto B1737;
      1740: goto B1740;
      1745: goto B1745;
      1747: goto B1747;
      1757: goto B1757;
      1759: goto B1759;
      1769: goto B1769;
      1771: goto B1771;
      1781: goto B1781;
      1786: goto B1786;
      1788: goto B1788;
      1798: goto B1798;
      1801: goto B1801;
      1806: goto B1806;
      1811: goto B1811;
      1813: goto B1813;
      1823: goto B1823;
      1825: goto B1825;
      1835: goto B1835;
      1840: goto B1840;
      1845: goto B1845;
      1847: goto B1847;
      1857: goto B1857;
      1862: goto B1862;
      1867: goto B1867;
      1869: goto B1869;
      1879: goto B1879;
      1884: goto B1884;
      1889: goto B1889;
      1894: goto B1894;
      1896: goto B1896;
      1906: goto B1906;
      1911: goto B1911;
      1916: goto B1916;
      1918: goto B1918;
      1928: goto B1928;
      1933: goto B1933;
      1938: goto B1938;
      1943: goto B1943;
      1945: goto B1945;
      1946: goto B1946;
      1959: goto B1959;
      1961: goto B1961;
    else D.Trap('invalid continuation') end;
  B1727:
    v1 := D.Pool()+238;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1737;
    D.Invoke(D.Target(2),5);
    Exit;
  B1737:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 1740;
    D.Enter(4,D.Frame^);
    Exit;
  B1740:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 1745;
    D.Enter(2,v3);
    Exit;
  B1745:
    begin D.Step(1961); goto B1961 end;
  B1747:
    v1 := D.Pool()+241;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1757;
    D.Invoke(D.Target(2),5);
    Exit;
  B1757:
    begin D.Step(1961); goto B1961 end;
  B1759:
    v1 := D.Pool()+244;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1769;
    D.Invoke(D.Target(2),5);
    Exit;
  B1769:
    begin D.Step(1961); goto B1961 end;
  B1771:
    v1 := D.Pool()+247;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1781;
    D.Invoke(D.Target(2),5);
    Exit;
  B1781:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 1786;
    D.Enter(2,v3);
    Exit;
  B1786:
    begin D.Step(1961); goto B1961 end;
  B1788:
    v1 := D.Pool()+250;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1798;
    D.Invoke(D.Target(2),5);
    Exit;
  B1798:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 1801;
    D.Enter(4,D.Frame^);
    Exit;
  B1801:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 1806;
    D.Enter(2,v3);
    Exit;
  B1806:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 1811;
    D.Enter(2,v3);
    Exit;
  B1811:
    begin D.Step(1961); goto B1961 end;
  B1813:
    v1 := D.Pool()+252;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(10);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1823;
    D.Invoke(D.Target(2),5);
    Exit;
  B1823:
    begin D.Step(1961); goto B1961 end;
  B1825:
    v1 := D.Pool()+255;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1835;
    D.Invoke(D.Target(2),5);
    Exit;
  B1835:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 1840;
    D.Enter(2,v3);
    Exit;
  B1840:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 1845;
    D.Enter(2,v3);
    Exit;
  B1845:
    begin D.Step(1961); goto B1961 end;
  B1847:
    v1 := D.Pool()+258;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1857;
    D.Invoke(D.Target(2),5);
    Exit;
  B1857:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 1862;
    D.Enter(2,v3);
    Exit;
  B1862:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 1867;
    D.Enter(2,v3);
    Exit;
  B1867:
    begin D.Step(1961); goto B1961 end;
  B1869:
    v1 := D.Pool()+261;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1879;
    D.Invoke(D.Target(2),5);
    Exit;
  B1879:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 1884;
    D.Enter(2,v3);
    Exit;
  B1884:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 1889;
    D.Enter(2,v3);
    Exit;
  B1889:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 1894;
    D.Enter(2,v3);
    Exit;
  B1894:
    begin D.Step(1961); goto B1961 end;
  B1896:
    v1 := D.Pool()+263;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(9);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1906;
    D.Invoke(D.Target(2),5);
    Exit;
  B1906:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 1911;
    D.Enter(2,v3);
    Exit;
  B1911:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 1916;
    D.Enter(2,v3);
    Exit;
  B1916:
    begin D.Step(1961); goto B1961 end;
  B1918:
    v1 := D.Pool()+266;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1928;
    D.Invoke(D.Target(2),5);
    Exit;
  B1928:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 1933;
    D.Enter(2,v3);
    Exit;
  B1933:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 1938;
    D.Enter(2,v3);
    Exit;
  B1938:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 1943;
    D.Enter(2,v3);
    Exit;
  B1943:
    begin D.Step(1961); goto B1961 end;
  B1945:
    v1 := D.Argument();
    begin D.Step(1946); goto B1946 end;
  B1946:
    v1 := D.Pool()+269;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(12);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1959;
    D.Invoke(D.Target(2),5);
    Exit;
  B1959:
    D.Release(1);
    begin D.Step(1961); goto B1961 end;
  B1961:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (5));
    Dec(D.Words[D.Check(v2)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B1966, B1973;
  var v1, v2: LongInt;
  begin
    case PC of
      1966: goto B1966;
      1973: goto B1973;
    else D.Trap('invalid continuation') end;
  B1966:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 1973;
    D.Enter(2,D.Frame^);
    Exit;
  B1973:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B1974;
  begin
    case PC of
      1974: goto B1974;
    else D.Trap('invalid continuation') end;
  B1974:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    24..40: Routine3;
    41..88: Routine4;
    91..136: Routine5;
    137..679: Routine2;
    682..1205: Routine2_1;
    1208..1725: Routine2_2;
    1727..1961: Routine2_3;
    1966..1973: Routine1;
    1974..1974: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

unit ExAot226_pcSystem;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from m86a/pcSystem.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init226(var Image: TCodeModule);
procedure Run226(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init226(var Image: TCodeModule);
  const DataBytes: array[0..1847] of Byte = (
    112,99,83,121,115,116,101,109,0,0,0,0,37,36,50,100,45,37,36,50,100,45,37,36,50,100,32,32,37,36,50,100,
    58,37,36,50,100,46,37,36,50,100,0,0,0,0,0,0,85,110,101,120,112,101,99,116,101,100,32,101,110,100,32,111,
    102,32,116,101,120,116,0,0,39,104,39,32,101,120,112,101,99,116,101,100,32,97,102,116,101,114,32,104,101,120,97,100,
    101,99,105,109,97,108,32,110,117,109,98,101,114,0,0,0,84,111,111,32,108,111,110,103,32,115,116,114,105,110,103,0,
    73,108,108,101,103,97,108,32,99,104,97,114,0,0,0,0,73,110,118,97,108,105,100,32,114,97,110,103,101,0,0,0,
    73,110,118,97,108,105,100,32,99,111,109,109,101,110,116,32,102,114,111,109,32,108,105,110,101,0,0,0,73,110,118,97,
    108,105,100,32,116,121,112,101,32,99,111,110,115,116,114,117,99,116,111,114,0,0,0,0,73,110,118,97,108,105,100,32,
    101,120,112,114,101,115,115,105,111,110,0,0,73,110,118,97,108,105,100,32,100,101,99,108,97,114,97,116,105,111,110,0,
    73,110,118,97,108,105,100,32,109,111,100,117,108,101,32,104,101,97,100,101,114,0,0,0,73,100,101,110,116,105,102,105,
    101,114,32,101,120,112,101,99,116,101,100,0,69,120,112,101,99,116,101,100,32,115,121,109,98,111,108,0,66,108,111,99,
    107,32,110,97,109,101,32,101,120,112,101,99,116,101,100,0,85,110,100,101,99,108,97,114,101,100,32,111,98,106,101,99,
    116,0,0,0,65,108,114,101,97,100,121,32,100,101,99,108,97,114,101,100,32,111,98,106,101,99,116,0,82,101,99,117,
    114,115,105,118,101,32,111,98,106,101,99,116,32,100,101,99,108,97,114,97,116,105,111,110,0,0,0,0,69,120,112,111,
    114,116,32,105,109,112,111,115,115,105,98,108,101,0,0,0,68,117,112,108,105,99,97,116,101,32,102,111,114,119,97,114,
    100,0,0,0,84,121,112,101,32,101,120,112,101,99,116,101,100,0,0,0,77,117,115,116,32,98,101,32,115,99,97,108,
    97,114,32,116,121,112,101,0,77,117,115,116,32,98,101,32,115,105,109,112,108,101,32,116,121,112,101,0,84,121,112,101,
    115,32,105,110,99,111,109,112,97,116,105,98,108,101,0,0,73,108,108,101,103,97,108,32,116,121,112,101,32,116,114,97,
    110,115,102,101,114,0,0,0,73,108,108,101,103,97,108,32,114,101,97,108,105,122,97,116,105,111,110,32,111,102,32,104,
    105,100,100,101,110,32,116,121,112,101,0,0,86,65,76,32,110,111,116,32,97,108,108,111,119,101,100,32,105,110,32,112,
    114,111,99,101,100,117,114,101,32,116,121,112,101,0,0,0,78,117,109,98,101,114,32,111,102,32,112,97,114,97,109,101,
    116,101,114,115,32,109,105,115,109,97,116,99,104,0,0,0,73,108,108,101,103,97,108,32,112,97,114,97,109,101,116,101,
    114,32,115,112,101,99,105,102,105,99,97,116,105,111,110,0,84,121,112,101,32,115,105,122,101,32,105,115,32,116,111,111,
    32,108,97,114,103,101,0,0,77,117,115,116,32,98,101,32,118,97,114,105,97,98,108,101,0,0,0,0,77,117,115,116,
    32,98,101,32,112,114,111,99,101,100,117,114,101,0,0,0,77,117,115,116,32,98,101,32,109,111,100,117,108,101,0,0,
    77,117,115,116,32,98,101,32,97,114,114,97,121,0,0,0,77,117,115,116,32,98,101,32,114,101,99,111,114,100,0,0,
    77,117,115,116,32,98,101,32,112,111,105,110,116,101,114,0,77,117,115,116,32,98,101,32,83,69,84,0,72,97,115,32,
    110,111,32,97,100,100,114,101,115,115,0,0,72,97,115,32,110,111,32,118,97,108,117,101,0,0,0,0,78,111,116,32,
    97,108,108,111,119,101,100,32,105,110,32,100,101,102,105,110,105,116,105,111,110,32,109,111,100,117,108,101,0,0,0,0,
    65,108,108,111,119,101,100,32,105,110,32,100,101,102,105,110,105,116,105,111,110,32,109,111,100,117,108,101,32,111,110,108,
    121,0,0,0,65,108,108,111,119,101,100,32,97,116,32,108,101,118,101,108,32,48,32,111,110,108,121,0,80,114,111,99,
    101,100,117,114,101,32,99,97,108,108,32,105,110,32,101,120,112,114,101,115,115,105,111,110,0,0,0,0,70,117,110,99,
    116,105,111,110,32,99,97,108,108,32,105,110,115,116,101,97,100,32,115,116,97,116,101,109,101,110,116,0,73,110,100,101,
    120,32,111,117,116,32,111,102,32,114,97,110,103,101,0,0,83,117,99,104,32,108,97,98,101,108,32,97,108,114,101,97,
    100,121,32,101,120,105,115,116,0,0,0,0,69,88,73,84,32,111,117,116,115,105,122,101,32,76,79,79,80,0,0,0,
    65,115,115,105,103,110,32,116,111,32,114,101,97,100,32,111,110,108,121,32,118,97,114,105,97,98,108,101,0,0,0,0,
    101,109,112,116,121,32,67,65,83,69,0,0,77,117,115,116,32,98,101,32,108,111,99,97,108,32,118,97,114,105,97,98,
    108,101,0,0,77,117,115,116,32,98,101,32,99,111,110,115,116,97,110,116,32,101,120,112,114,101,115,115,105,111,110,0,
    79,118,101,114,102,108,111,119,32,105,110,32,99,111,110,115,116,97,110,116,32,101,120,112,114,101,115,115,105,111,110,0,
    77,117,115,116,32,98,101,32,115,116,97,116,101,109,101,110,116,0,0,0,85,110,114,101,97,108,105,122,101,100,32,112,
    114,111,99,101,100,117,114,101,0,0,0,0,73,110,118,105,115,105,98,108,101,32,82,84,83,32,112,114,111,99,101,100,
    117,114,101,0,73,110,118,97,108,105,100,32,115,121,109,46,32,102,105,108,101,32,104,101,97,100,101,114,0,0,0,0,
    73,110,118,97,108,105,100,32,115,121,109,46,32,102,105,108,101,32,118,101,114,115,105,111,110,0,0,0,73,110,118,97,
    108,105,100,32,115,121,109,46,32,102,105,108,101,32,100,97,116,97,0,0,73,110,118,97,108,105,100,32,115,121,109,46,
    32,102,105,108,101,32,100,97,116,97,0,0,86,101,114,115,105,111,110,32,99,111,110,102,108,105,99,116,0,0,0,0,
    82,101,115,116,114,105,99,116,105,111,110,32,111,102,32,99,111,109,112,105,108,101,114,0,85,110,105,109,112,108,101,109,
    101,110,116,101,100,0,0,0,85,110,100,101,102,105,110,101,100,32,101,114,114,111,114,32,37,100,0,0,241,0,0,0,
    27,1,0,0,47,1,0,0,6,1,0,0,17,1,0,0,69,1,0,0,80,1,0,0,58,1,0,0,91,1,0,0,
    251,0,0,0,102,1,0,0,113,1,0,0,9,3,0,0,130,3,0,0,134,1,0,0,156,1,0,0,145,1,0,0,
    167,1,0,0,178,1,0,0,221,1,0,0,189,1,0,0,199,1,0,0,210,1,0,0,232,1,0,0,130,3,0,0,
    243,1,0,0,31,2,0,0,9,2,0,0,20,2,0,0,20,3,0,0,254,2,0,0,53,3,0,0,64,3,0,0,
    75,3,0,0,86,3,0,0,97,3,0,0,130,3,0,0,123,1,0,0,31,3,0,0,178,2,0,0,167,2,0,0,
    254,1,0,0,134,2,0,0,145,2,0,0,156,2,0,0,119,3,0,0,114,2,0,0,124,2,0,0,74,2,0,0,
    84,2,0,0,94,2,0,0,104,2,0,0,42,2,0,0,53,2,0,0,64,2,0,0,189,2,0,0,222,2,0,0,
    37,1,0,0,211,2,0,0,200,2,0,0,233,2,0,0,243,2,0,0,42,3,0,0,108,3,0,0,37,51,100,58,
    32,37,100,92,110,0,0,0,105,6,0,0,88,0,0,0,181,0,0,0,201,0,0,0,107,0,0,0,221,0,0,0,
    103,0,0,0,97,0,0,0,8,4,0,0,54,4,0,0,100,4,0,0,82,5,0,0,156,5,0,0,162,5,0,0,
    168,5,0,0,215,5,0,0,16,6,0,0,158,3,0,0,23,5,0,0,136,5,0,0,55,6,0,0,101,6,0,0,
    11,0,0,0,3,0,0,0,8,0,0,0,32,0,0,0,7,0,0,0,32,0,0,0);

  begin with Image do begin
    Name := 'pcSystem'; Path := Name+'.pas';
    Pool := 434; Procs := 22; Code := Procs;
    Multi := 3; Extra := 67;
    Globals := 20; SetLength(Imports,7);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 37;
    Imports[1].Target := 43;
    Imports[2].Target := 7;
    Imports[3].Target := 46;
    Imports[4].Target := 34;
    Imports[5].Target := 234;
    Imports[6].Target := 231;
  end end;

procedure Run226(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B88, B96;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      88: goto B88;
      96: goto B96;
    else D.Trap('invalid continuation') end;
  B88:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 96;
    D.Invoke(D.Target(5),5);
    Exit;
  B96:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B97, B102;
  var v1, v2: LongInt;
  begin
    case PC of
      97: goto B97;
      102: goto B102;
    else D.Trap('invalid continuation') end;
  B97:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 102;
    D.Invoke(D.Target(4),6);
    Exit;
  B102:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B103, B106;
  begin
    case PC of
      103: goto B103;
      106: goto B106;
    else D.Trap('invalid continuation') end;
  B103:
    PC := 106;
    D.Invoke(D.Target(6),1);
    Exit;
  B106:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B107, B110, B114, B116, B133, B178;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      107: goto B107;
      110: goto B110;
      114: goto B114;
      116: goto B116;
      133: goto B133;
      178: goto B178;
    else D.Trap('invalid continuation') end;
  B107:
    D.Reserve(10);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    begin D.Step(110); goto B110 end;
  B110:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Reserve(2);
    D.ResultWord(v3);
    begin D.Step(114); goto B114 end;
  B114:
    v1 := D.Argument();
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    begin D.Step(116); goto B116 end;
  B116:
    v1 := D.Argument();
    v2 := D.Argument();
    D.Words[D.Check(Int64(v2)+0)] := v1;
    v3 := D.Check(D.Frame^+7);
    v4 := D.Argument();
    D.Words[D.Check(Int64(v4)+1)] := v3;
    v5 := D.Check(D.Frame^+8);
    v6 := D.Check(D.Frame^+9);
    v7 := D.Check(D.Frame^+10);
    v8 := D.Check(D.Frame^+11);
    v9 := D.Check(D.Frame^+12);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 133;
    D.Invoke(D.Target(6),9);
    Exit;
  B133:
    D.Release(2);
    v1 := D.Reserve(6);
    D.Words[D.Check(D.Frame^+13)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    v5 := D.Pool()+3;
    D.ResultWord(v5);
    D.ResultWord(30);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+13)];
    v7 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v6)+0)] := v7;
    v8 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v6)+1)] := v8;
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := KronosDivide(v9,100,kdDiv);
    D.Words[D.Check(Int64(v6)+2)] := v10;
    v11 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v6)+3)] := v11;
    v12 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v6)+4)] := v12;
    v13 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v6)+5)] := v13;
    D.RestoreValues(v6);
    D.ResultWord(5);
    PC := 178;
    D.Invoke(D.Target(3),5);
    Exit;
  B178:
    D.Release(8);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B181, B198;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      181: goto B181;
      198: goto B198;
    else D.Trap('invalid continuation') end;
  B181:
    D.SaveValues();
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^-2)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 198;
    D.Invoke(D.Target(3),5);
    Exit;
  B198:
    D.Release(2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B201, B218;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      201: goto B201;
      218: goto B218;
    else D.Trap('invalid continuation') end;
  B201:
    D.SaveValues();
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^-2)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 218;
    D.Invoke(D.Target(3),4);
    Exit;
  B218:
    D.Release(2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B221, B238, B241, B250, B251, B261, B262, B272, B273, B282, B283, B292, B293, B302, B303, B313, B314, B324, B325, B335, B336, B346, B347, B357, B358, B368, B369, B378, B379, B389, B390, B400, B401, B411, B412, B422, B423, B433, B434, B444, B445, B454, B455, B465, B466, B476, B477, B487, B488, B498, B499, B509, B510, B520, B521, B531, B532, B542, B543, B553, B554, B564, B565, B575, B576, B585, B586, B595, B596, B605, B606, B615, B616, B625, B626, B635, B636, B645, B646, B656, B657, B667, B668, B678, B679, B689, B690, B700, B701, B711, B712, B722, B723, B733, B734, B744;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      221: goto B221;
      238: goto B238;
      241: goto B241;
      250: goto B250;
      251: goto B251;
      261: goto B261;
      262: goto B262;
      272: goto B272;
      273: goto B273;
      282: goto B282;
      283: goto B283;
      292: goto B292;
      293: goto B293;
      302: goto B302;
      303: goto B303;
      313: goto B313;
      314: goto B314;
      324: goto B324;
      325: goto B325;
      335: goto B335;
      336: goto B336;
      346: goto B346;
      347: goto B347;
      357: goto B357;
      358: goto B358;
      368: goto B368;
      369: goto B369;
      378: goto B378;
      379: goto B379;
      389: goto B389;
      390: goto B390;
      400: goto B400;
      401: goto B401;
      411: goto B411;
      412: goto B412;
      422: goto B422;
      423: goto B423;
      433: goto B433;
      434: goto B434;
      444: goto B444;
      445: goto B445;
      454: goto B454;
      455: goto B455;
      465: goto B465;
      466: goto B466;
      476: goto B476;
      477: goto B477;
      487: goto B487;
      488: goto B488;
      498: goto B498;
      499: goto B499;
      509: goto B509;
      510: goto B510;
      520: goto B520;
      521: goto B521;
      531: goto B531;
      532: goto B532;
      542: goto B542;
      543: goto B543;
      553: goto B553;
      554: goto B554;
      564: goto B564;
      565: goto B565;
      575: goto B575;
      576: goto B576;
      585: goto B585;
      586: goto B586;
      595: goto B595;
      596: goto B596;
      605: goto B605;
      606: goto B606;
      615: goto B615;
      616: goto B616;
      625: goto B625;
      626: goto B626;
      635: goto B635;
      636: goto B636;
      645: goto B645;
      646: goto B646;
      656: goto B656;
      657: goto B657;
      667: goto B667;
      668: goto B668;
      678: goto B678;
      679: goto B679;
      689: goto B689;
      690: goto B690;
      700: goto B700;
      701: goto B701;
      711: goto B711;
      712: goto B712;
      722: goto B722;
      723: goto B723;
      733: goto B733;
      734: goto B734;
      744: goto B744;
    else D.Trap('invalid continuation') end;
  B221:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Pool()+367;
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := Ord((v5>=0) and (v5<=63));
    D.ResultWord(v5);
    if v6=0 then begin PC := 897; Exit end else begin D.Step(238); goto B238 end;
  B238:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B241:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Pool()+11;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 250;
    D.Invoke(D.Target(3),3);
    Exit;
  B250:
    D.ReturnFrame();
    Exit;
  B251:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Pool()+12;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(22);
    PC := 261;
    D.Invoke(D.Target(3),3);
    Exit;
  B261:
    D.ReturnFrame();
    Exit;
  B262:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Pool()+18;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(37);
    PC := 272;
    D.Invoke(D.Target(3),3);
    Exit;
  B272:
    D.ReturnFrame();
    Exit;
  B273:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Pool()+28;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(15);
    PC := 282;
    D.Invoke(D.Target(3),3);
    Exit;
  B282:
    D.ReturnFrame();
    Exit;
  B283:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Pool()+32;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(12);
    PC := 292;
    D.Invoke(D.Target(3),3);
    Exit;
  B292:
    D.ReturnFrame();
    Exit;
  B293:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Pool()+36;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(13);
    PC := 302;
    D.Invoke(D.Target(3),3);
    Exit;
  B302:
    D.ReturnFrame();
    Exit;
  B303:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Pool()+40;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(25);
    PC := 313;
    D.Invoke(D.Target(3),3);
    Exit;
  B313:
    D.ReturnFrame();
    Exit;
  B314:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Pool()+47;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(24);
    PC := 324;
    D.Invoke(D.Target(3),3);
    Exit;
  B324:
    D.ReturnFrame();
    Exit;
  B325:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Pool()+54;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(18);
    PC := 335;
    D.Invoke(D.Target(3),3);
    Exit;
  B335:
    D.ReturnFrame();
    Exit;
  B336:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Pool()+59;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(19);
    PC := 346;
    D.Invoke(D.Target(3),3);
    Exit;
  B346:
    D.ReturnFrame();
    Exit;
  B347:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Pool()+64;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(21);
    PC := 357;
    D.Invoke(D.Target(3),3);
    Exit;
  B357:
    D.ReturnFrame();
    Exit;
  B358:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Pool()+70;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(19);
    PC := 368;
    D.Invoke(D.Target(3),3);
    Exit;
  B368:
    D.ReturnFrame();
    Exit;
  B369:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Pool()+75;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(15);
    PC := 378;
    D.Invoke(D.Target(3),3);
    Exit;
  B378:
    D.ReturnFrame();
    Exit;
  B379:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Pool()+79;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(19);
    PC := 389;
    D.Invoke(D.Target(3),3);
    Exit;
  B389:
    D.ReturnFrame();
    Exit;
  B390:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Pool()+84;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(17);
    PC := 400;
    D.Invoke(D.Target(3),3);
    Exit;
  B400:
    D.ReturnFrame();
    Exit;
  B401:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Pool()+89;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(23);
    PC := 411;
    D.Invoke(D.Target(3),3);
    Exit;
  B411:
    D.ReturnFrame();
    Exit;
  B412:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Pool()+95;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(28);
    PC := 422;
    D.Invoke(D.Target(3),3);
    Exit;
  B422:
    D.ReturnFrame();
    Exit;
  B423:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Pool()+103;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(17);
    PC := 433;
    D.Invoke(D.Target(3),3);
    Exit;
  B433:
    D.ReturnFrame();
    Exit;
  B434:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Pool()+108;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(17);
    PC := 444;
    D.Invoke(D.Target(3),3);
    Exit;
  B444:
    D.ReturnFrame();
    Exit;
  B445:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Pool()+113;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(13);
    PC := 454;
    D.Invoke(D.Target(3),3);
    Exit;
  B454:
    D.ReturnFrame();
    Exit;
  B455:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Pool()+117;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(19);
    PC := 465;
    D.Invoke(D.Target(3),3);
    Exit;
  B465:
    D.ReturnFrame();
    Exit;
  B466:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Pool()+122;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(19);
    PC := 476;
    D.Invoke(D.Target(3),3);
    Exit;
  B476:
    D.ReturnFrame();
    Exit;
  B477:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Pool()+127;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(18);
    PC := 487;
    D.Invoke(D.Target(3),3);
    Exit;
  B487:
    D.ReturnFrame();
    Exit;
  B488:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Pool()+132;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(21);
    PC := 498;
    D.Invoke(D.Target(3),3);
    Exit;
  B498:
    D.ReturnFrame();
    Exit;
  B499:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Pool()+138;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(34);
    PC := 509;
    D.Invoke(D.Target(3),3);
    Exit;
  B509:
    D.ReturnFrame();
    Exit;
  B510:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Pool()+147;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(33);
    PC := 520;
    D.Invoke(D.Target(3),3);
    Exit;
  B520:
    D.ReturnFrame();
    Exit;
  B521:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Pool()+156;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(29);
    PC := 531;
    D.Invoke(D.Target(3),3);
    Exit;
  B531:
    D.ReturnFrame();
    Exit;
  B532:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Pool()+164;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(31);
    PC := 542;
    D.Invoke(D.Target(3),3);
    Exit;
  B542:
    D.ReturnFrame();
    Exit;
  B543:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Pool()+172;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(22);
    PC := 553;
    D.Invoke(D.Target(3),3);
    Exit;
  B553:
    D.ReturnFrame();
    Exit;
  B554:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Pool()+178;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(16);
    PC := 564;
    D.Invoke(D.Target(3),3);
    Exit;
  B564:
    D.ReturnFrame();
    Exit;
  B565:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Pool()+183;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(17);
    PC := 575;
    D.Invoke(D.Target(3),3);
    Exit;
  B575:
    D.ReturnFrame();
    Exit;
  B576:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Pool()+188;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(14);
    PC := 585;
    D.Invoke(D.Target(3),3);
    Exit;
  B585:
    D.ReturnFrame();
    Exit;
  B586:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Pool()+192;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(13);
    PC := 595;
    D.Invoke(D.Target(3),3);
    Exit;
  B595:
    D.ReturnFrame();
    Exit;
  B596:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Pool()+196;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(14);
    PC := 605;
    D.Invoke(D.Target(3),3);
    Exit;
  B605:
    D.ReturnFrame();
    Exit;
  B606:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Pool()+200;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(15);
    PC := 615;
    D.Invoke(D.Target(3),3);
    Exit;
  B615:
    D.ReturnFrame();
    Exit;
  B616:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Pool()+204;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(11);
    PC := 625;
    D.Invoke(D.Target(3),3);
    Exit;
  B625:
    D.ReturnFrame();
    Exit;
  B626:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Pool()+207;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(14);
    PC := 635;
    D.Invoke(D.Target(3),3);
    Exit;
  B635:
    D.ReturnFrame();
    Exit;
  B636:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Pool()+211;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(12);
    PC := 645;
    D.Invoke(D.Target(3),3);
    Exit;
  B645:
    D.ReturnFrame();
    Exit;
  B646:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Pool()+215;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(32);
    PC := 656;
    D.Invoke(D.Target(3),3);
    Exit;
  B656:
    D.ReturnFrame();
    Exit;
  B657:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Pool()+224;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(33);
    PC := 667;
    D.Invoke(D.Target(3),3);
    Exit;
  B667:
    D.ReturnFrame();
    Exit;
  B668:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Pool()+233;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(23);
    PC := 678;
    D.Invoke(D.Target(3),3);
    Exit;
  B678:
    D.ReturnFrame();
    Exit;
  B679:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Pool()+239;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(28);
    PC := 689;
    D.Invoke(D.Target(3),3);
    Exit;
  B689:
    D.ReturnFrame();
    Exit;
  B690:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Pool()+247;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(31);
    PC := 700;
    D.Invoke(D.Target(3),3);
    Exit;
  B700:
    D.ReturnFrame();
    Exit;
  B701:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Pool()+255;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(18);
    PC := 711;
    D.Invoke(D.Target(3),3);
    Exit;
  B711:
    D.ReturnFrame();
    Exit;
  B712:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Pool()+260;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(24);
    PC := 722;
    D.Invoke(D.Target(3),3);
    Exit;
  B722:
    D.ReturnFrame();
    Exit;
  B723:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Pool()+267;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(17);
    PC := 733;
    D.Invoke(D.Target(3),3);
    Exit;
  B733:
    D.ReturnFrame();
    Exit;
  B734:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Pool()+272;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(28);
    PC := 744;
    D.Invoke(D.Target(3),3);
    Exit;
  B744:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5_1;
  label B745, B754, B755, B765, B766, B776, B777, B787, B788, B798, B799, B809, B810, B820, B821, B831, B832, B842, B843, B853, B854, B864, B865, B875, B876, B886, B887, B896, B897, B898, B923;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      745: goto B745;
      754: goto B754;
      755: goto B755;
      765: goto B765;
      766: goto B766;
      776: goto B776;
      777: goto B777;
      787: goto B787;
      788: goto B788;
      798: goto B798;
      799: goto B799;
      809: goto B809;
      810: goto B810;
      820: goto B820;
      821: goto B821;
      831: goto B831;
      832: goto B832;
      842: goto B842;
      843: goto B843;
      853: goto B853;
      854: goto B854;
      864: goto B864;
      865: goto B865;
      875: goto B875;
      876: goto B876;
      886: goto B886;
      887: goto B887;
      896: goto B896;
      897: goto B897;
      898: goto B898;
      923: goto B923;
    else D.Trap('invalid continuation') end;
  B745:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Pool()+280;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(10);
    PC := 754;
    D.Invoke(D.Target(3),3);
    Exit;
  B754:
    D.ReturnFrame();
    Exit;
  B755:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Pool()+283;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(22);
    PC := 765;
    D.Invoke(D.Target(3),3);
    Exit;
  B765:
    D.ReturnFrame();
    Exit;
  B766:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Pool()+289;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(27);
    PC := 776;
    D.Invoke(D.Target(3),3);
    Exit;
  B776:
    D.ReturnFrame();
    Exit;
  B777:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Pool()+296;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(31);
    PC := 787;
    D.Invoke(D.Target(3),3);
    Exit;
  B787:
    D.ReturnFrame();
    Exit;
  B788:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Pool()+304;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(17);
    PC := 798;
    D.Invoke(D.Target(3),3);
    Exit;
  B798:
    D.ReturnFrame();
    Exit;
  B799:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Pool()+309;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(20);
    PC := 809;
    D.Invoke(D.Target(3),3);
    Exit;
  B809:
    D.ReturnFrame();
    Exit;
  B810:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Pool()+315;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(23);
    PC := 820;
    D.Invoke(D.Target(3),3);
    Exit;
  B820:
    D.ReturnFrame();
    Exit;
  B821:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Pool()+321;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(24);
    PC := 831;
    D.Invoke(D.Target(3),3);
    Exit;
  B831:
    D.ReturnFrame();
    Exit;
  B832:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Pool()+328;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(25);
    PC := 842;
    D.Invoke(D.Target(3),3);
    Exit;
  B842:
    D.ReturnFrame();
    Exit;
  B843:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Pool()+335;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(22);
    PC := 853;
    D.Invoke(D.Target(3),3);
    Exit;
  B853:
    D.ReturnFrame();
    Exit;
  B854:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Pool()+341;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(22);
    PC := 864;
    D.Invoke(D.Target(3),3);
    Exit;
  B864:
    D.ReturnFrame();
    Exit;
  B865:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Pool()+347;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(16);
    PC := 875;
    D.Invoke(D.Target(3),3);
    Exit;
  B875:
    D.ReturnFrame();
    Exit;
  B876:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Pool()+352;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(23);
    PC := 886;
    D.Invoke(D.Target(3),3);
    Exit;
  B886:
    D.ReturnFrame();
    Exit;
  B887:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Pool()+358;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(13);
    PC := 896;
    D.Invoke(D.Target(3),3);
    Exit;
  B896:
    D.ReturnFrame();
    Exit;
  B897:
    v1 := D.Argument();
    begin D.Step(898); goto B898 end;
  B898:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    v5 := D.Pool()+362;
    D.ResultWord(v5);
    D.ResultWord(18);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v6)+0)] := v7;
    D.RestoreValues(v6);
    D.ResultWord(0);
    PC := 923;
    D.Invoke(D.Target(3),4);
    Exit;
  B923:
    D.Release(3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B926, B942, B955, B957, B969, B988, B1006, B1024, B1031;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      926: goto B926;
      942: goto B942;
      955: goto B955;
      957: goto B957;
      969: goto B969;
      988: goto B988;
      1006: goto B1006;
      1024: goto B1024;
      1031: goto B1031;
    else D.Trap('invalid continuation') end;
  B926:
    D.Reserve(9);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v3 <= 31);
    if v4=0 then begin D.Step(955); goto B955 end else begin D.Step(942); goto B942 end;
  B942:
    D.Words[D.Check(D.Frame^+9)] := 32;
    v1 := D.Words[D.Global(8)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>31) then D.Trap('range');
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Check(D.Frame^+9)];
    Inc(D.Words[D.Check(v3)],v4);
    begin D.Step(957); goto B957 end;
  B955:
    D.Words[D.Check(D.Frame^+9)] := 1;
    begin D.Step(957); goto B957 end;
  B957:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v1) * (v2));
    v4 := LongInt(Int64(v3) + (2));
    D.Words[D.Check(D.Frame^+11)] := v4;
    v5 := D.Check(D.Frame^+8);
    v6 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 969;
    D.Invoke(D.Target(7),1);
    Exit;
  B969:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Global(9)];
    D.Words[D.Check(Int64(v3)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Global(9)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := LongInt(Int64(v7) + (2));
    D.Words[D.Check(Int64(v6)+0)] := v8;
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := Ord(v9 <= 31);
    if v10=0 then begin D.Step(1031); goto B1031 end else begin D.Step(988); goto B988 end;
  B988:
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v2) + (v3));
    D.Words[D.Check(D.Frame^+6)] := v4;
    D.Words[D.Check(D.Frame^+10)] := 0;
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := LongInt(Int64(v5) - (2));
    D.Words[D.Check(D.Frame^+12)] := v6;
    v7 := Ord(v6 >= 0);
    if v7=0 then begin D.Step(1024); goto B1024 end else begin D.Step(1006); goto B1006 end;
  B1006:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := LongInt(Int64(v4) + (v5));
    D.Words[D.Check(D.Frame^+6)] := v6;
    v7 := D.Words[D.Check(D.Frame^+10)];
    v8 := LongInt(Int64(v7) + (1));
    D.Words[D.Check(D.Frame^+10)] := v8;
    v9 := D.Words[D.Check(D.Frame^+12)];
    v10 := Ord(v8 > v9);
    if v10=0 then begin D.Step(1006); goto B1006 end else begin D.Step(1024); goto B1024 end;
  B1024:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>31) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+(v2))] := v3;
    begin D.Step(1031); goto B1031 end;
  B1031:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B1032, B1044, B1054, B1073, B1077;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      1032: goto B1032;
      1044: goto B1044;
      1054: goto B1054;
      1073: goto B1073;
      1077: goto B1077;
    else D.Trap('invalid continuation') end;
  B1032:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v3 <= 31);
    if v4=0 then begin D.Step(1073); goto B1073 end else begin D.Step(1044); goto B1044 end;
  B1044:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>31) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := Ord(v3 <> 2147483520);
    if v4=0 then begin D.Step(1073); goto B1073 end else begin D.Step(1054); goto B1054 end;
  B1054:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>31) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Global(7)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    if (v5<0) or (v5>31) then D.Trap('range');
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    D.Words[D.Check(Int64(v4)+(v5))] := v7;
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v8)+0)] := v9;
    D.ReturnFrame();
    Exit;
  B1073:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1077;
    D.Enter(17,D.Frame^);
    Exit;
  B1077:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B1078, B1090, B1093, B1095, B1096, B1102, B1120;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      1078: goto B1078;
      1090: goto B1090;
      1093: goto B1093;
      1095: goto B1095;
      1096: goto B1096;
      1102: goto B1102;
      1120: goto B1120;
    else D.Trap('invalid continuation') end;
  B1078:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v4 = 2147483520);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(1093); goto B1093 end end else begin D.Step(1090); goto B1090 end;
  B1090:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 0);
    D.ResultWord(v2);
    begin D.Step(1093); goto B1093 end;
  B1093:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1096); goto B1096 end else begin D.Step(1095); goto B1095 end;
  B1095:
    D.ReturnFrame();
    Exit;
  B1096:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 31);
    if v2=0 then begin D.Step(1120); goto B1120 end else begin D.Step(1102); goto B1102 end;
  B1102:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Global(7)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    if (v4<0) or (v4>31) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v3)+(v4))];
    D.Words[D.Check(Int64(v2)+0)] := v5;
    v6 := D.Words[D.Global(7)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    if (v7<0) or (v7>31) then D.Trap('range');
    v8 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v6)+(v7))] := v8;
    begin D.Step(1120); goto B1120 end;
  B1120:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B1124, B1141, B1147, B1151, B1157, B1160, B1184, B1192, B1198, B1202, B1206, B1213, B1246, B1257, B1263, B1281;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21: LongInt;
  begin
    case PC of
      1124: goto B1124;
      1141: goto B1141;
      1147: goto B1147;
      1151: goto B1151;
      1157: goto B1157;
      1160: goto B1160;
      1184: goto B1184;
      1192: goto B1192;
      1198: goto B1198;
      1202: goto B1202;
      1206: goto B1206;
      1213: goto B1213;
      1246: goto B1246;
      1257: goto B1257;
      1263: goto B1263;
      1281: goto B1281;
    else D.Trap('invalid continuation') end;
  B1124:
    D.SaveValues();
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) * (v2));
    v4 := LongInt(Int64(v3) + (3));
    v5 := SarLongInt(v4,2 and 31);
    D.Words[D.Check(D.Frame^+9)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := Ord(v6=0);
    if v7=0 then begin D.Step(1192); goto B1192 end else begin D.Step(1141); goto B1141 end;
  B1141:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(1151); goto B1151 end else begin D.Step(1147); goto B1147 end;
  B1147:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    D.ReturnFrame();
    Exit;
  B1151:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(1160); goto B1160 end else begin D.Step(1157); goto B1157 end;
  B1157:
    D.Trap('TRAP 72');
    Exit;
  B1160:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) - (3));
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    D.Words[D.Check(Int64(v4)+1)] := v6;
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    v9 := D.Words[D.Check(D.Frame^+8)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    D.Words[D.Check(Int64(v8)+0)] := v10;
    v11 := D.Check(D.Frame^+8);
    v12 := D.Words[D.Check(D.Frame^+8)];
    v13 := D.Words[D.Check(Int64(v12)+2)];
    v14 := LongInt(Int64(v13) + (3));
    D.ResultWord(v11);
    D.ResultWord(v14);
    PC := 1184;
    D.Invoke(D.Target(7),2);
    Exit;
  B1184:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.ReturnFrame();
    Exit;
  B1192:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(1246); goto B1246 end else begin D.Step(1198); goto B1198 end;
  B1198:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1206); goto B1206 end else begin D.Step(1202); goto B1202 end;
  B1202:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    D.ReturnFrame();
    Exit;
  B1206:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(3) + (v2));
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 1213;
    D.Invoke(D.Target(7),1);
    Exit;
  B1213:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v4) + (3));
    D.Words[D.Check(Int64(v3)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := LongInt(Int64(v7) - (1));
    D.Words[D.Check(Int64(v6)+0)] := v8;
    v9 := D.Words[D.Check(D.Frame^+8)];
    v10 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v9)+2)] := v10;
    v11 := D.Words[D.Check(D.Frame^+8)];
    v12 := D.Words[D.Global(10)];
    D.Words[D.Check(Int64(v11)+0)] := v12;
    v13 := D.Words[D.Check(D.Frame^+8)];
    v14 := D.Words[D.Global(10)];
    v15 := D.Words[D.Check(Int64(v14)+1)];
    D.Words[D.Check(Int64(v13)+1)] := v15;
    v16 := D.Words[D.Check(D.Frame^+8)];
    v17 := D.Words[D.Check(Int64(v16)+0)];
    v18 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v17)+1)] := v18;
    v19 := D.Words[D.Check(D.Frame^+8)];
    v20 := D.Words[D.Check(Int64(v19)+1)];
    v21 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v20)+0)] := v21;
    D.ReturnFrame();
    Exit;
  B1246:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) - (3));
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := Ord(v4 >= v5);
    if v6=0 then begin D.Step(1263); goto B1263 end else begin D.Step(1257); goto B1257 end;
  B1257:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.ReturnFrame();
    Exit;
  B1263:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(v2) + (3));
    v4 := LongInt(Int64(v3) - (1));
    D.Words[D.Check(D.Frame^+10)] := v4;
    v5 := D.Check(D.Frame^+8);
    v6 := D.Check(D.Frame^+10);
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := LongInt(Int64(v7) + (3));
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(4);
    PC := 1281;
    D.Invoke(D.Target(7),3);
    Exit;
  B1281:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v4)+1)] := v5;
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v7)+0)] := v8;
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := D.Words[D.Check(D.Frame^+8)];
    v11 := LongInt(Int64(v10) + (3));
    D.Words[D.Check(Int64(v9)+0)] := v11;
    v12 := D.Words[D.Check(D.Frame^+6)];
    v13 := D.Words[D.Check(D.Frame^+5)];
    v14 := LongInt(Int64(v13) - (1));
    D.Words[D.Check(Int64(v12)+0)] := v14;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B1303, B1324, B1340, B1345, B1361;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1303: goto B1303;
      1324: goto B1324;
      1340: goto B1340;
      1345: goto B1345;
      1361: goto B1361;
    else D.Trap('invalid continuation') end;
  B1303:
    D.Reserve(2);
    v1 := D.Words[D.Global(11)];
    D.Words[D.Global(10)] := v1;
    D.Words[D.Check(Int64(v1)+0)] := v1;
    v2 := D.Words[D.Global(10)];
    D.Words[D.Check(Int64(v2)+1)] := v2;
    v3 := D.Words[D.Global(10)];
    v4 := -(1);
    D.Words[D.Check(Int64(v3)+2)] := v4;
    D.Words[D.Global(9)] := 2147483520;
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 31;
    begin D.Step(1324); goto B1324 end;
  B1324:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>31) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v2))] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+4)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(1324); goto B1324 end else begin D.Step(1340); goto B1340 end;
  B1340:
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 31;
    begin D.Step(1345); goto B1345 end;
  B1345:
    v1 := D.Words[D.Global(8)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>31) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v2))] := 0;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+4)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(1345); goto B1345 end else begin D.Step(1361); goto B1361 end;
  B1361:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B1362, B1370, B1375, B1387, B1389, B1392, B1397, B1411, B1413, B1415;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1362: goto B1362;
      1370: goto B1370;
      1375: goto B1375;
      1387: goto B1387;
      1389: goto B1389;
      1392: goto B1392;
      1397: goto B1397;
      1411: goto B1411;
      1413: goto B1413;
      1415: goto B1415;
    else D.Trap('invalid continuation') end;
  B1362:
    D.Reserve(3);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    begin D.Step(1370); goto B1370 end;
  B1370:
    v1 := D.Words[D.Global(9)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1389); goto B1389 end else begin D.Step(1375); goto B1375 end;
  B1375:
    v1 := D.Words[D.Global(9)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(9)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Global(9)] := v3;
    v4 := D.Check(D.Frame^+4);
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    D.ResultWord(v4);
    D.ResultWord(v6);
    PC := 1387;
    D.Invoke(D.Target(7),2);
    Exit;
  B1387:
    begin D.Step(1370); goto B1370 end;
  B1389:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(1392); goto B1392 end;
  B1392:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(10)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(1413); goto B1413 end else begin D.Step(1397); goto B1397 end;
  B1397:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Check(D.Frame^+6);
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := LongInt(Int64(v6) + (3));
    D.ResultWord(v4);
    D.ResultWord(v7);
    PC := 1411;
    D.Invoke(D.Target(7),2);
    Exit;
  B1411:
    begin D.Step(1392); goto B1392 end;
  B1413:
    PC := 1415;
    D.Enter(18,D.Frame^);
    Exit;
  B1415:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B1416, B1423;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1416: goto B1416;
      1423: goto B1423;
    else D.Trap('invalid continuation') end;
  B1416:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(3);
    PC := 1423;
    D.Enter(8,D.Frame^);
    Exit;
  B1423:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(Int64(v2)+1)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(Int64(v4)+2)] := 2147483520;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v6)+0)] := v7;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B1436, B1441;
  var v1, v2: LongInt;
  begin
    case PC of
      1436: goto B1436;
      1441: goto B1441;
    else D.Trap('invalid continuation') end;
  B1436:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1441;
    D.Enter(19,D.Frame^);
    Exit;
  B1441:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B1442, B1447;
  var v1, v2: LongInt;
  begin
    case PC of
      1442: goto B1442;
      1447: goto B1447;
    else D.Trap('invalid continuation') end;
  B1442:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 1447;
    D.Enter(19,D.Frame^);
    Exit;
  B1447:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B1448, B1461, B1464, B1471, B1475, B1480, B1489, B1491, B1494;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1448: goto B1448;
      1461: goto B1461;
      1464: goto B1464;
      1471: goto B1471;
      1475: goto B1475;
      1480: goto B1480;
      1489: goto B1489;
      1491: goto B1491;
      1494: goto B1494;
    else D.Trap('invalid continuation') end;
  B1448:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(1464); goto B1464 end else begin D.Step(1461); goto B1461 end;
  B1461:
    D.Trap('TRAP 72');
    Exit;
  B1464:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := Ord(v3 <> 2147483520);
    if v4=0 then begin D.Step(1491); goto B1491 end else begin D.Step(1471); goto B1471 end;
  B1471:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    begin D.Step(1475); goto B1475 end;
  B1475:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1491); goto B1491 end else begin D.Step(1480); goto B1480 end;
  B1480:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Check(D.Frame^+6);
    D.ResultWord(v4);
    D.ResultWord(2);
    PC := 1489;
    D.Enter(9,D.Frame^);
    Exit;
  B1489:
    begin D.Step(1475); goto B1475 end;
  B1491:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 1494;
    D.Enter(9,D.Frame^);
    Exit;
  B1494:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B1495, B1506, B1509, B1513, B1525, B1532, B1536, B1544;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1495: goto B1495;
      1506: goto B1506;
      1509: goto B1509;
      1513: goto B1513;
      1525: goto B1525;
      1532: goto B1532;
      1536: goto B1536;
      1544: goto B1544;
    else D.Trap('invalid continuation') end;
  B1495:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(1509); goto B1509 end else begin D.Step(1506); goto B1506 end;
  B1506:
    D.Trap('TRAP 72');
    Exit;
  B1509:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 1513;
    D.Enter(8,D.Frame^);
    Exit;
  B1513:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v3)+1)] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := Ord(v5 = 2147483520);
    if v6=0 then begin D.Step(1532); goto B1532 end else begin D.Step(1525); goto B1525 end;
  B1525:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v3)+2)] := v4;
    D.ReturnFrame();
    Exit;
  B1532:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=0 then begin D.Step(1544); goto B1544 end else begin D.Step(1536); goto B1536 end;
  B1536:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v4)+2)] := v5;
    D.ReturnFrame();
    Exit;
  B1544:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v4)+1)] := v5;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B1552, B1563, B1566, B1572, B1574, B1589;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      1552: goto B1552;
      1563: goto B1563;
      1566: goto B1566;
      1572: goto B1572;
      1574: goto B1574;
      1589: goto B1589;
    else D.Trap('invalid continuation') end;
  B1552:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(1566); goto B1566 end else begin D.Step(1563); goto B1563 end;
  B1563:
    D.Trap('TRAP 72');
    Exit;
  B1566:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(1574); goto B1574 end else begin D.Step(1572); goto B1572 end;
  B1572:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1574:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.Words[D.Check(Int64(v3)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    D.Words[D.Check(Int64(v6)+1)] := v8;
    v9 := D.Check(D.Frame^+6);
    D.ResultWord(v9);
    D.ResultWord(2);
    PC := 1589;
    D.Enter(9,D.Frame^);
    Exit;
  B1589:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B1591, B1598, B1606, B1625, B1627, B1636;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1591: goto B1591;
      1598: goto B1598;
      1606: goto B1606;
      1625: goto B1625;
      1627: goto B1627;
      1636: goto B1636;
    else D.Trap('invalid continuation') end;
  B1591:
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 31;
    begin D.Step(1598); goto B1598 end;
  B1598:
    v1 := D.Words[D.Global(8)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>31) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    if v3=0 then begin D.Step(1627); goto B1627 end else begin D.Step(1606); goto B1606 end;
  B1606:
    v1 := D.Pool()+431;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v3);
    v4 := D.Words[D.Global(8)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    if (v5<0) or (v5>31) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v4)+(v5))];
    D.Store(v6);
    D.ResultWord(v1);
    D.ResultWord(9);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 1625;
    D.Invoke(D.Target(5),5);
    Exit;
  B1625:
    D.Release(2);
    begin D.Step(1627); goto B1627 end;
  B1627:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1598); goto B1598 end else begin D.Step(1636); goto B1636 end;
  B1636:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B1637, B1640;
  begin
    case PC of
      1637: goto B1637;
      1640: goto B1640;
    else D.Trap('invalid continuation') end;
  B1637:
    D.Trap('TRAP 81');
    Exit;
  B1640:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B1641, B1667;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1641: goto B1641;
      1667: goto B1667;
    else D.Trap('invalid continuation') end;
  B1641:
    D.Words[D.Global(9)] := 2147483520;
    D.Words[D.Global(10)] := 2147483520;
    v1 := D.Token(0,21);
    D.Words[D.Global(2)] := v1;
    v2 := D.Token(0,21);
    D.Words[D.Global(3)] := v2;
    v3 := D.Token(0,21);
    D.Words[D.Global(4)] := v3;
    v4 := D.Token(0,21);
    D.Words[D.Global(5)] := v4;
    v5 := D.Token(0,21);
    D.Words[D.Global(6)] := v5;
    PC := 1667;
    D.Enter(18,D.Frame^);
    Exit;
  B1667:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    88..96: Routine1;
    97..102: Routine7;
    103..106: Routine6;
    107..178: Routine4;
    181..198: Routine2;
    201..218: Routine3;
    221..744: Routine5;
    745..923: Routine5_1;
    926..1031: Routine17;
    1032..1077: Routine8;
    1078..1120: Routine9;
    1124..1281: Routine10;
    1303..1361: Routine18;
    1362..1415: Routine11;
    1416..1423: Routine19;
    1436..1441: Routine12;
    1442..1447: Routine13;
    1448..1494: Routine14;
    1495..1544: Routine15;
    1552..1589: Routine16;
    1591..1636: Routine20;
    1637..1640: Routine21;
    1641..1667: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

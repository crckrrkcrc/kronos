unit ExAot514_pcSystem;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from pc/pcSystem.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init514(var Image: TCodeModule);
procedure Run514(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init514(var Image: TCodeModule);
  const DataBytes: array[0..2335] of Byte = (
    112,99,83,121,115,116,101,109,0,0,0,0,37,36,50,100,45,37,36,50,100,45,37,36,50,100,32,32,37,36,50,100,
    58,37,36,50,100,46,37,36,50,100,0,0,0,0,0,0,238,197,207,214,201,196,193,206,206,217,202,32,203,207,206,197,
    195,32,201,211,200,207,196,206,207,199,207,32,212,197,203,211,212,193,33,0,239,212,211,213,212,211,212,215,213,197,212,32,
    39,104,39,32,208,207,211,204,197,32,219,197,211,212,206,193,196,195,193,212,197,210,201,222,206,207,199,207,0,0,0,0,
    238,197,218,193,203,210,217,212,193,209,32,201,204,201,32,211,204,201,219,203,207,205,32,196,204,201,206,206,193,209,32,211,
    212,210,207,203,193,33,0,0,238,197,208,207,206,209,212,206,217,202,32,218,206,193,203,32,201,199,206,207,210,201,210,213,
    197,212,211,209,0,0,0,0,238,197,208,210,193,215,201,204,216,206,217,202,32,40,206,197,203,207,206,211,212,193,206,212,
    206,217,202,41,32,201,204,201,32,215,217,210,207,214,196,197,206,206,217,202,32,207,212,210,197,218,207,203,0,0,0,0,
    238,197,218,193,203,210,217,212,217,202,32,203,207,205,197,206,212,193,210,201,202,44,32,206,193,222,193,215,219,201,202,211,
    209,32,215,32,211,212,210,207,203,197,0,0,239,219,201,194,203,193,32,215,32,203,207,206,211,212,210,213,203,212,207,210,
    197,32,212,201,208,193,0,0,238,197,208,210,193,215,201,204,216,206,207,197,32,215,217,210,193,214,197,206,201,197,0,0,
    239,219,201,194,203,193,32,215,32,207,208,201,211,193,206,201,209,200,0,0,239,219,201,194,203,193,32,215,32,218,193,199,
    207,204,207,215,203,197,32,205,207,196,213,204,209,0,0,0,228,207,204,214,197,206,32,194,217,212,216,32,201,196,197,206,
    212,201,198,201,203,193,212,207,210,0,0,0,228,207,204,214,197,206,32,194,217,212,216,32,211,201,205,215,207,204,0,0,
    228,207,204,214,206,207,32,194,217,212,216,32,201,205,209,32,194,204,207,203,193,0,0,0,238,197,215,201,196,201,205,217,
    202,32,207,194,223,197,203,212,0,0,0,0,240,207,215,212,207,210,206,207,32,207,194,223,209,215,204,197,206,0,0,0,
    242,197,203,213,210,211,201,215,206,207,197,32,207,208,210,197,196,197,204,197,206,201,197,32,207,194,223,197,203,212,193,0,
    252,203,211,208,207,210,212,32,206,197,215,207,218,205,207,214,197,206,46,32,239,194,223,197,203,212,32,213,214,197,32,207,
    194,223,209,215,204,197,206,0,240,207,215,212,207,210,206,207,197,32,208,210,197,196,215,193,210,201,212,197,204,216,206,207,
    197,32,207,208,201,211,193,206,201,197,0,0,228,207,204,214,197,206,32,194,217,212,216,32,212,201,208,0,228,207,204,214,
    197,206,32,194,217,212,216,32,211,203,193,204,209,210,206,217,202,32,212,201,208,0,0,0,228,207,204,214,197,206,32,194,
    217,212,216,32,208,210,207,211,212,207,202,32,40,49,32,211,204,207,215,207,41,32,212,201,208,0,0,0,244,201,208,217,
    32,206,197,211,207,215,205,197,211,212,201,205,217,0,0,0,238,197,196,207,208,213,211,212,201,205,207,197,32,208,210,197,
    207,194,210,193,218,207,215,193,206,201,197,32,212,201,208,193,0,0,0,0,238,197,196,207,208,213,211,212,201,205,193,209,
    32,210,197,193,204,201,218,193,195,201,209,32,211,203,210,217,212,207,199,207,32,212,201,208,193,0,0,0,243,208,197,195,
    201,198,201,203,193,212,207,210,32,86,65,76,32,206,197,196,207,208,213,211,212,201,205,32,215,32,207,208,201,211,193,206,
    201,201,32,208,210,207,195,197,196,213,210,206,207,199,207,32,212,201,208,193,0,0,0,0,238,197,208,210,193,215,201,204,
    216,206,207,197,32,222,201,211,204,207,32,208,193,210,193,205,197,212,210,207,215,0,0,0,238,197,208,210,193,215,201,204,
    216,206,217,202,32,211,208,197,195,201,198,201,203,193,212,207,210,32,208,193,210,193,205,197,212,210,193,0,243,204,201,219,
    203,207,205,32,194,207,204,216,219,207,202,32,210,193,218,205,197,210,32,212,201,208,193,0,228,207,204,214,206,193,32,194,
    217,212,216,32,208,197,210,197,205,197,206,206,193,209,0,0,228,207,204,214,206,193,32,194,217,212,216,32,208,210,207,195,
    197,196,213,210,193,0,0,0,228,207,204,214,197,206,32,194,217,212,216,32,205,207,196,213,204,216,0,0,228,207,204,214,
    197,206,32,194,217,212,216,32,205,193,211,211,201,215,0,0,228,207,204,214,206,193,32,194,217,212,216,32,218,193,208,201,
    211,216,0,0,228,207,204,214,197,206,32,194,217,212,216,32,213,203,193,218,193,212,197,204,216,0,0,0,228,207,204,214,
    206,207,32,194,217,212,216,32,205,206,207,214,197,211,212,215,207,0,0,0,238,197,32,207,194,204,193,196,193,197,212,32,
    193,196,210,197,211,207,205,0,238,197,32,207,194,204,193,196,193,197,212,32,218,206,193,222,197,206,201,197,205,0,0,0,
    238,197,196,207,208,213,211,212,201,205,207,32,215,32,207,208,210,197,196,197,204,209,192,221,197,205,32,205,207,196,213,204,
    197,0,0,0,242,193,218,210,197,219,197,206,207,32,212,207,204,216,203,207,32,215,32,207,208,210,197,196,197,204,209,192,
    221,197,205,32,205,207,196,213,204,197,0,0,242,193,218,210,197,219,197,206,207,32,212,207,204,216,203,207,32,206,193,32,
    213,210,207,215,206,197,32,197,196,201,206,201,195,217,32,203,207,205,208,201,204,209,195,201,201,0,0,0,247,217,218,207,
    215,32,208,210,207,195,197,196,213,210,217,32,215,32,215,217,210,193,214,197,206,201,201,0,247,217,218,207,215,32,198,213,
    206,203,195,201,201,32,215,32,208,207,218,201,195,201,201,32,207,208,197,210,193,212,207,210,193,0,0,0,247,217,200,207,
    196,32,218,193,32,199,210,193,206,201,195,217,32,196,201,193,208,193,218,207,206,193,0,0,244,193,203,193,209,32,205,197,
    212,203,193,32,213,214,197,32,194,217,204,193,0,0,0,0,69,88,73,84,32,215,206,197,32,76,79,79,80,39,193,0,
    240,210,201,211,215,193,201,215,193,206,201,197,32,86,65,76,32,208,197,210,197,205,197,206,206,207,202,32,40,244,207,204,
    216,203,207,32,228,204,209,32,254,212,197,206,201,209,41,0,247,32,67,65,83,69,32,206,213,214,206,193,32,200,207,212,
    216,32,207,196,206,193,32,193,204,216,212,197,210,206,193,212,201,215,193,0,240,197,210,197,205,197,206,206,193,209,32,195,
    201,203,204,193,32,196,207,204,214,206,193,32,194,217,212,216,32,204,207,203,193,204,216,206,207,202,0,0,228,207,204,214,
    206,207,32,194,217,212,216,32,203,207,206,211,212,193,206,212,206,207,197,32,215,217,210,193,214,197,206,201,197,0,0,0,
    240,197,210,197,208,207,204,206,197,206,201,197,32,40,201,211,222,197,210,208,193,206,201,197,41,32,215,32,203,207,206,211,
    212,193,206,212,206,207,205,32,215,217,210,193,214,197,206,201,201,0,0,0,228,207,204,214,197,206,32,194,217,212,216,32,
    207,208,197,210,193,212,207,210,0,0,0,0,238,197,210,197,193,204,201,218,207,215,193,206,206,193,209,32,208,210,207,195,
    197,196,213,210,193,0,0,0,238,197,196,207,211,212,213,208,206,193,209,32,82,84,83,32,208,210,207,195,197,196,213,210,
    193,0,0,0,239,219,201,194,203,193,32,215,32,218,193,199,207,204,207,215,203,197,32,211,201,205,198,193,202,204,193,0,
    238,197,203,207,210,210,197,203,212,206,193,209,32,215,197,210,211,201,209,32,211,201,205,198,193,202,204,193,0,0,0,0,
    238,197,203,207,210,210,197,203,212,206,193,209,32,201,206,198,207,210,205,193,195,201,209,32,215,32,211,201,205,198,193,202,
    204,197,0,0,240,207,208,217,212,203,193,32,208,207,196,211,213,206,213,212,216,32,222,213,214,207,202,32,211,201,205,198,
    193,202,204,32,40,206,197,32,206,193,32,237,207,196,213,204,197,45,50,41,0,0,0,0,235,207,206,198,204,201,203,212,
    32,215,197,210,211,201,202,32,40,208,207,32,215,210,197,205,197,206,201,32,203,207,205,208,201,204,209,195,201,201,41,0,
    239,199,210,193,206,201,222,197,206,201,197,32,212,210,193,206,211,204,209,212,207,210,193,58,32,0,0,0,238,197,210,197,
    193,204,201,218,207,215,193,206,207,0,0,0,238,197,201,218,215,197,211,212,206,193,209,32,207,219,201,194,203,193,32,35,
    32,37,100,0,241,0,0,0,28,1,0,0,50,1,0,0,6,1,0,0,17,1,0,0,72,1,0,0,83,1,0,0,
    61,1,0,0,94,1,0,0,251,0,0,0,105,1,0,0,116,1,0,0,20,3,0,0,141,3,0,0,138,1,0,0,
    160,1,0,0,149,1,0,0,171,1,0,0,182,1,0,0,225,1,0,0,193,1,0,0,203,1,0,0,214,1,0,0,
    236,1,0,0,141,3,0,0,247,1,0,0,35,2,0,0,13,2,0,0,24,2,0,0,31,3,0,0,9,3,0,0,
    64,3,0,0,75,3,0,0,86,3,0,0,97,3,0,0,108,3,0,0,141,3,0,0,127,1,0,0,42,3,0,0,
    189,2,0,0,178,2,0,0,2,2,0,0,145,2,0,0,156,2,0,0,167,2,0,0,130,3,0,0,123,2,0,0,
    134,2,0,0,79,2,0,0,90,2,0,0,101,2,0,0,112,2,0,0,46,2,0,0,57,2,0,0,68,2,0,0,
    200,2,0,0,232,2,0,0,39,1,0,0,222,2,0,0,211,2,0,0,243,2,0,0,254,2,0,0,53,3,0,0,
    119,3,0,0,37,51,100,58,32,37,100,92,110,0,0,0,116,6,0,0,88,0,0,0,181,0,0,0,201,0,0,0,
    107,0,0,0,221,0,0,0,103,0,0,0,97,0,0,0,19,4,0,0,65,4,0,0,111,4,0,0,93,5,0,0,
    167,5,0,0,173,5,0,0,179,5,0,0,226,5,0,0,27,6,0,0,169,3,0,0,34,5,0,0,147,5,0,0,
    66,6,0,0,112,6,0,0,10,0,0,0,3,0,0,0,7,0,0,0,32,0,0,0,6,0,0,0,32,0,0,0);

  begin with Image do begin
    Name := 'pcSystem'; Path := Name+'.pas';
    Pool := 556; Procs := 22; Code := Procs;
    Multi := 3; Extra := 67;
    Globals := 19; SetLength(Imports,7);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 37;
    Imports[1].Target := 43;
    Imports[2].Target := 7;
    Imports[3].Target := 46;
    Imports[4].Target := 34;
    Imports[5].Target := 516;
    Imports[6].Target := 52;
  end end;

procedure Run514(var PC: Integer; const D: TDirectContext);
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
  label B107, B110, B133, B178;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      107: goto B107;
      110: goto B110;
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
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Check(D.Frame^+7);
    D.Words[D.Check(Int64(v3)+1)] := v5;
    v6 := D.Check(D.Frame^+8);
    v7 := D.Check(D.Frame^+9);
    v8 := D.Check(D.Frame^+10);
    v9 := D.Check(D.Frame^+11);
    v10 := D.Check(D.Frame^+12);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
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
  label B181, B193, B198;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      181: goto B181;
      193: goto B193;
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
    D.ResultWord(v4);
    D.ResultWord(v5);
    begin D.Step(193); goto B193 end;
  B193:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 198;
    D.Invoke(D.Target(3),5);
    Exit;
  B198:
    D.Release(2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B201, B205, B207, B208, B210, B215, B218;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      201: goto B201;
      205: goto B205;
      207: goto B207;
      208: goto B208;
      210: goto B210;
      215: goto B215;
      218: goto B218;
    else D.Trap('invalid continuation') end;
  B201:
    D.SaveValues();
    v1 := D.Reserve(2);
    D.ResultWord(v1);
    D.ResultWord(v1);
    begin D.Step(205); goto B205 end;
  B205:
    v1 := D.Words[D.Check(D.Frame^-1)];
    D.ResultWord(v1);
    begin D.Step(207); goto B207 end;
  B207:
    v1 := D.Argument();
    v2 := D.Argument();
    D.Words[D.Check(Int64(v2)+1)] := v1;
    begin D.Step(208); goto B208 end;
  B208:
    v1 := D.Words[D.Check(D.Frame^-2)];
    D.ResultWord(v1);
    begin D.Step(210); goto B210 end;
  B210:
    v1 := D.Argument();
    v2 := D.Argument();
    D.Words[D.Check(Int64(v2)+0)] := v1;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    begin D.Step(215); goto B215 end;
  B215:
    PC := 218;
    D.Invoke(D.Target(3),4);
    Exit;
  B218:
    D.Release(2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B221, B238, B241, B250, B251, B261, B262, B272, B273, B283, B284, B294, B295, B305, B306, B316, B317, B327, B328, B338, B339, B349, B350, B360, B361, B371, B372, B382, B383, B393, B394, B404, B405, B415, B416, B426, B427, B437, B438, B448, B449, B458, B459, B469, B470, B480, B481, B491, B492, B502, B503, B513, B514, B524, B525, B535, B536, B546, B547, B557, B558, B568, B569, B579, B580, B590, B591, B601, B602, B612, B613, B623, B624, B634, B635, B645, B646, B656, B657, B667, B668, B678, B679, B689, B690, B700, B701, B711, B712, B722, B723, B733, B734, B743, B744, B754;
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
      283: goto B283;
      284: goto B284;
      294: goto B294;
      295: goto B295;
      305: goto B305;
      306: goto B306;
      316: goto B316;
      317: goto B317;
      327: goto B327;
      328: goto B328;
      338: goto B338;
      339: goto B339;
      349: goto B349;
      350: goto B350;
      360: goto B360;
      361: goto B361;
      371: goto B371;
      372: goto B372;
      382: goto B382;
      383: goto B383;
      393: goto B393;
      394: goto B394;
      404: goto B404;
      405: goto B405;
      415: goto B415;
      416: goto B416;
      426: goto B426;
      427: goto B427;
      437: goto B437;
      438: goto B438;
      448: goto B448;
      449: goto B449;
      458: goto B458;
      459: goto B459;
      469: goto B469;
      470: goto B470;
      480: goto B480;
      481: goto B481;
      491: goto B491;
      492: goto B492;
      502: goto B502;
      503: goto B503;
      513: goto B513;
      514: goto B514;
      524: goto B524;
      525: goto B525;
      535: goto B535;
      536: goto B536;
      546: goto B546;
      547: goto B547;
      557: goto B557;
      558: goto B558;
      568: goto B568;
      569: goto B569;
      579: goto B579;
      580: goto B580;
      590: goto B590;
      591: goto B591;
      601: goto B601;
      602: goto B602;
      612: goto B612;
      613: goto B613;
      623: goto B623;
      624: goto B624;
      634: goto B634;
      635: goto B635;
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
      743: goto B743;
      744: goto B744;
      754: goto B754;
    else D.Trap('invalid continuation') end;
  B221:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Pool()+489;
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := Ord((v5>=0) and (v5<=63));
    D.ResultWord(v5);
    if v6=0 then begin PC := 908; Exit end else begin D.Step(238); goto B238 end;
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
    D.ResultWord(35);
    PC := 261;
    D.Invoke(D.Target(3),3);
    Exit;
  B261:
    D.ReturnFrame();
    Exit;
  B262:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Pool()+21;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(40);
    PC := 272;
    D.Invoke(D.Target(3),3);
    Exit;
  B272:
    D.ReturnFrame();
    Exit;
  B273:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Pool()+32;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(38);
    PC := 283;
    D.Invoke(D.Target(3),3);
    Exit;
  B283:
    D.ReturnFrame();
    Exit;
  B284:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Pool()+42;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(28);
    PC := 294;
    D.Invoke(D.Target(3),3);
    Exit;
  B294:
    D.ReturnFrame();
    Exit;
  B295:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Pool()+50;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(52);
    PC := 305;
    D.Invoke(D.Target(3),3);
    Exit;
  B305:
    D.ReturnFrame();
    Exit;
  B306:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Pool()+64;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(42);
    PC := 316;
    D.Invoke(D.Target(3),3);
    Exit;
  B316:
    D.ReturnFrame();
    Exit;
  B317:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Pool()+75;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(26);
    PC := 327;
    D.Invoke(D.Target(3),3);
    Exit;
  B327:
    D.ReturnFrame();
    Exit;
  B328:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Pool()+82;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(22);
    PC := 338;
    D.Invoke(D.Target(3),3);
    Exit;
  B338:
    D.ReturnFrame();
    Exit;
  B339:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Pool()+88;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(18);
    PC := 349;
    D.Invoke(D.Target(3),3);
    Exit;
  B349:
    D.ReturnFrame();
    Exit;
  B350:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Pool()+93;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(25);
    PC := 360;
    D.Invoke(D.Target(3),3);
    Exit;
  B360:
    D.ReturnFrame();
    Exit;
  B361:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Pool()+100;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(25);
    PC := 371;
    D.Invoke(D.Target(3),3);
    Exit;
  B371:
    D.ReturnFrame();
    Exit;
  B372:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Pool()+107;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(18);
    PC := 382;
    D.Invoke(D.Target(3),3);
    Exit;
  B382:
    D.ReturnFrame();
    Exit;
  B383:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Pool()+112;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(21);
    PC := 393;
    D.Invoke(D.Target(3),3);
    Exit;
  B393:
    D.ReturnFrame();
    Exit;
  B394:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Pool()+118;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(16);
    PC := 404;
    D.Invoke(D.Target(3),3);
    Exit;
  B404:
    D.ReturnFrame();
    Exit;
  B405:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Pool()+123;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(17);
    PC := 415;
    D.Invoke(D.Target(3),3);
    Exit;
  B415:
    D.ReturnFrame();
    Exit;
  B416:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Pool()+128;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(31);
    PC := 426;
    D.Invoke(D.Target(3),3);
    Exit;
  B426:
    D.ReturnFrame();
    Exit;
  B427:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Pool()+136;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(39);
    PC := 437;
    D.Invoke(D.Target(3),3);
    Exit;
  B437:
    D.ReturnFrame();
    Exit;
  B438:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Pool()+146;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(34);
    PC := 448;
    D.Invoke(D.Target(3),3);
    Exit;
  B448:
    D.ReturnFrame();
    Exit;
  B449:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Pool()+155;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(15);
    PC := 458;
    D.Invoke(D.Target(3),3);
    Exit;
  B458:
    D.ReturnFrame();
    Exit;
  B459:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Pool()+159;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(25);
    PC := 469;
    D.Invoke(D.Target(3),3);
    Exit;
  B469:
    D.ReturnFrame();
    Exit;
  B470:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Pool()+166;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(33);
    PC := 480;
    D.Invoke(D.Target(3),3);
    Exit;
  B480:
    D.ReturnFrame();
    Exit;
  B481:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Pool()+175;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(17);
    PC := 491;
    D.Invoke(D.Target(3),3);
    Exit;
  B491:
    D.ReturnFrame();
    Exit;
  B492:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Pool()+180;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(32);
    PC := 502;
    D.Invoke(D.Target(3),3);
    Exit;
  B502:
    D.ReturnFrame();
    Exit;
  B503:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Pool()+189;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(37);
    PC := 513;
    D.Invoke(D.Target(3),3);
    Exit;
  B513:
    D.ReturnFrame();
    Exit;
  B514:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Pool()+199;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(56);
    PC := 524;
    D.Invoke(D.Target(3),3);
    Exit;
  B524:
    D.ReturnFrame();
    Exit;
  B525:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Pool()+214;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(29);
    PC := 535;
    D.Invoke(D.Target(3),3);
    Exit;
  B535:
    D.ReturnFrame();
    Exit;
  B536:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Pool()+222;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(35);
    PC := 546;
    D.Invoke(D.Target(3),3);
    Exit;
  B546:
    D.ReturnFrame();
    Exit;
  B547:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Pool()+231;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(27);
    PC := 557;
    D.Invoke(D.Target(3),3);
    Exit;
  B557:
    D.ReturnFrame();
    Exit;
  B558:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Pool()+238;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(22);
    PC := 568;
    D.Invoke(D.Target(3),3);
    Exit;
  B568:
    D.ReturnFrame();
    Exit;
  B569:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Pool()+244;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(21);
    PC := 579;
    D.Invoke(D.Target(3),3);
    Exit;
  B579:
    D.ReturnFrame();
    Exit;
  B580:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Pool()+250;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(18);
    PC := 590;
    D.Invoke(D.Target(3),3);
    Exit;
  B590:
    D.ReturnFrame();
    Exit;
  B591:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Pool()+255;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(18);
    PC := 601;
    D.Invoke(D.Target(3),3);
    Exit;
  B601:
    D.ReturnFrame();
    Exit;
  B602:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Pool()+260;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(18);
    PC := 612;
    D.Invoke(D.Target(3),3);
    Exit;
  B612:
    D.ReturnFrame();
    Exit;
  B613:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Pool()+265;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(21);
    PC := 623;
    D.Invoke(D.Target(3),3);
    Exit;
  B623:
    D.ReturnFrame();
    Exit;
  B624:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Pool()+271;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(21);
    PC := 634;
    D.Invoke(D.Target(3),3);
    Exit;
  B634:
    D.ReturnFrame();
    Exit;
  B635:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Pool()+277;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(19);
    PC := 645;
    D.Invoke(D.Target(3),3);
    Exit;
  B645:
    D.ReturnFrame();
    Exit;
  B646:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Pool()+282;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(21);
    PC := 656;
    D.Invoke(D.Target(3),3);
    Exit;
  B656:
    D.ReturnFrame();
    Exit;
  B657:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Pool()+288;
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
    v3 := D.Pool()+297;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(38);
    PC := 678;
    D.Invoke(D.Target(3),3);
    Exit;
  B678:
    D.ReturnFrame();
    Exit;
  B679:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Pool()+307;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(45);
    PC := 689;
    D.Invoke(D.Target(3),3);
    Exit;
  B689:
    D.ReturnFrame();
    Exit;
  B690:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Pool()+319;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(27);
    PC := 700;
    D.Invoke(D.Target(3),3);
    Exit;
  B700:
    D.ReturnFrame();
    Exit;
  B701:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Pool()+326;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(33);
    PC := 711;
    D.Invoke(D.Target(3),3);
    Exit;
  B711:
    D.ReturnFrame();
    Exit;
  B712:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Pool()+335;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(26);
    PC := 722;
    D.Invoke(D.Target(3),3);
    Exit;
  B722:
    D.ReturnFrame();
    Exit;
  B723:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Pool()+342;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(20);
    PC := 733;
    D.Invoke(D.Target(3),3);
    Exit;
  B733:
    D.ReturnFrame();
    Exit;
  B734:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Pool()+348;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(15);
    PC := 743;
    D.Invoke(D.Target(3),3);
    Exit;
  B743:
    D.ReturnFrame();
    Exit;
  B744:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Pool()+352;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(47);
    PC := 754;
    D.Invoke(D.Target(3),3);
    Exit;
  B754:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5_1;
  label B755, B765, B766, B776, B777, B787, B788, B798, B799, B809, B810, B820, B821, B831, B832, B842, B843, B853, B854, B864, B865, B875, B876, B886, B887, B897, B898, B907, B908, B909, B934;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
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
      897: goto B897;
      898: goto B898;
      907: goto B907;
      908: goto B908;
      909: goto B909;
      934: goto B934;
    else D.Trap('invalid continuation') end;
  B755:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Pool()+364;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(35);
    PC := 765;
    D.Invoke(D.Target(3),3);
    Exit;
  B765:
    D.ReturnFrame();
    Exit;
  B766:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Pool()+373;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(38);
    PC := 776;
    D.Invoke(D.Target(3),3);
    Exit;
  B776:
    D.ReturnFrame();
    Exit;
  B777:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Pool()+383;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(33);
    PC := 787;
    D.Invoke(D.Target(3),3);
    Exit;
  B787:
    D.ReturnFrame();
    Exit;
  B788:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Pool()+392;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(49);
    PC := 798;
    D.Invoke(D.Target(3),3);
    Exit;
  B798:
    D.ReturnFrame();
    Exit;
  B799:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Pool()+405;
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
    v3 := D.Pool()+411;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(25);
    PC := 820;
    D.Invoke(D.Target(3),3);
    Exit;
  B820:
    D.ReturnFrame();
    Exit;
  B821:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Pool()+418;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(25);
    PC := 831;
    D.Invoke(D.Target(3),3);
    Exit;
  B831:
    D.ReturnFrame();
    Exit;
  B832:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Pool()+425;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(27);
    PC := 842;
    D.Invoke(D.Target(3),3);
    Exit;
  B842:
    D.ReturnFrame();
    Exit;
  B843:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Pool()+432;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(28);
    PC := 853;
    D.Invoke(D.Target(3),3);
    Exit;
  B853:
    D.ReturnFrame();
    Exit;
  B854:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Pool()+440;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(34);
    PC := 864;
    D.Invoke(D.Target(3),3);
    Exit;
  B864:
    D.ReturnFrame();
    Exit;
  B865:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Pool()+449;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(48);
    PC := 875;
    D.Invoke(D.Target(3),3);
    Exit;
  B875:
    D.ReturnFrame();
    Exit;
  B876:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Pool()+462;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(39);
    PC := 886;
    D.Invoke(D.Target(3),3);
    Exit;
  B886:
    D.ReturnFrame();
    Exit;
  B887:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Pool()+472;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(25);
    PC := 897;
    D.Invoke(D.Target(3),3);
    Exit;
  B897:
    D.ReturnFrame();
    Exit;
  B898:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Pool()+479;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(13);
    PC := 907;
    D.Invoke(D.Target(3),3);
    Exit;
  B907:
    D.ReturnFrame();
    Exit;
  B908:
    v1 := D.Argument();
    begin D.Step(909); goto B909 end;
  B909:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    v5 := D.Pool()+483;
    D.ResultWord(v5);
    D.ResultWord(23);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v6)+0)] := v7;
    D.RestoreValues(v6);
    D.ResultWord(0);
    PC := 934;
    D.Invoke(D.Target(3),4);
    Exit;
  B934:
    D.Release(3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B937, B953, B966, B968, B980, B999, B1017, B1035, B1042;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      937: goto B937;
      953: goto B953;
      966: goto B966;
      968: goto B968;
      980: goto B980;
      999: goto B999;
      1017: goto B1017;
      1035: goto B1035;
      1042: goto B1042;
    else D.Trap('invalid continuation') end;
  B937:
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
    if v4=0 then begin D.Step(966); goto B966 end else begin D.Step(953); goto B953 end;
  B953:
    D.Words[D.Check(D.Frame^+9)] := 32;
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>31) then D.Trap('range');
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Check(D.Frame^+9)];
    Inc(D.Words[D.Check(v3)],v4);
    begin D.Step(968); goto B968 end;
  B966:
    D.Words[D.Check(D.Frame^+9)] := 1;
    begin D.Step(968); goto B968 end;
  B968:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v1) * (v2));
    v4 := LongInt(Int64(v3) + (2));
    D.Words[D.Check(D.Frame^+11)] := v4;
    v5 := D.Check(D.Frame^+8);
    v6 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 980;
    D.Invoke(D.Target(7),1);
    Exit;
  B980:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Global(8)];
    D.Words[D.Check(Int64(v3)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Global(8)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := LongInt(Int64(v7) + (2));
    D.Words[D.Check(Int64(v6)+0)] := v8;
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := Ord(v9 <= 31);
    if v10=0 then begin D.Step(1042); goto B1042 end else begin D.Step(999); goto B999 end;
  B999:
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
    if v7=0 then begin D.Step(1035); goto B1035 end else begin D.Step(1017); goto B1017 end;
  B1017:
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
    if v10=0 then begin D.Step(1017); goto B1017 end else begin D.Step(1035); goto B1035 end;
  B1035:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>31) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+(v2))] := v3;
    begin D.Step(1042); goto B1042 end;
  B1042:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B1043, B1055, B1065, B1084, B1088;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      1043: goto B1043;
      1055: goto B1055;
      1065: goto B1065;
      1084: goto B1084;
      1088: goto B1088;
    else D.Trap('invalid continuation') end;
  B1043:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v3 <= 31);
    if v4=0 then begin D.Step(1084); goto B1084 end else begin D.Step(1055); goto B1055 end;
  B1055:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>31) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := Ord(v3 <> 2147483520);
    if v4=0 then begin D.Step(1084); goto B1084 end else begin D.Step(1065); goto B1065 end;
  B1065:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>31) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Global(6)];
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
  B1084:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1088;
    D.Enter(17,D.Frame^);
    Exit;
  B1088:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B1089, B1101, B1104, B1106, B1107, B1113, B1131;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      1089: goto B1089;
      1101: goto B1101;
      1104: goto B1104;
      1106: goto B1106;
      1107: goto B1107;
      1113: goto B1113;
      1131: goto B1131;
    else D.Trap('invalid continuation') end;
  B1089:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v4 = 2147483520);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(1104); goto B1104 end end else begin D.Step(1101); goto B1101 end;
  B1101:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 0);
    D.ResultWord(v2);
    begin D.Step(1104); goto B1104 end;
  B1104:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1107); goto B1107 end else begin D.Step(1106); goto B1106 end;
  B1106:
    D.ReturnFrame();
    Exit;
  B1107:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 31);
    if v2=0 then begin D.Step(1131); goto B1131 end else begin D.Step(1113); goto B1113 end;
  B1113:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Global(6)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    if (v4<0) or (v4>31) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v3)+(v4))];
    D.Words[D.Check(Int64(v2)+0)] := v5;
    v6 := D.Words[D.Global(6)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    if (v7<0) or (v7>31) then D.Trap('range');
    v8 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v6)+(v7))] := v8;
    begin D.Step(1131); goto B1131 end;
  B1131:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B1135, B1152, B1158, B1162, B1168, B1171, B1195, B1203, B1209, B1213, B1217, B1224, B1257, B1268, B1274, B1292;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21: LongInt;
  begin
    case PC of
      1135: goto B1135;
      1152: goto B1152;
      1158: goto B1158;
      1162: goto B1162;
      1168: goto B1168;
      1171: goto B1171;
      1195: goto B1195;
      1203: goto B1203;
      1209: goto B1209;
      1213: goto B1213;
      1217: goto B1217;
      1224: goto B1224;
      1257: goto B1257;
      1268: goto B1268;
      1274: goto B1274;
      1292: goto B1292;
    else D.Trap('invalid continuation') end;
  B1135:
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
    if v7=0 then begin D.Step(1203); goto B1203 end else begin D.Step(1152); goto B1152 end;
  B1152:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(1162); goto B1162 end else begin D.Step(1158); goto B1158 end;
  B1158:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    D.ReturnFrame();
    Exit;
  B1162:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(1171); goto B1171 end else begin D.Step(1168); goto B1168 end;
  B1168:
    D.Trap('TRAP 72');
    Exit;
  B1171:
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
    PC := 1195;
    D.Invoke(D.Target(7),2);
    Exit;
  B1195:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.ReturnFrame();
    Exit;
  B1203:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(1257); goto B1257 end else begin D.Step(1209); goto B1209 end;
  B1209:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1217); goto B1217 end else begin D.Step(1213); goto B1213 end;
  B1213:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    D.ReturnFrame();
    Exit;
  B1217:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(3) + (v2));
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 1224;
    D.Invoke(D.Target(7),1);
    Exit;
  B1224:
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
    v12 := D.Words[D.Global(9)];
    D.Words[D.Check(Int64(v11)+0)] := v12;
    v13 := D.Words[D.Check(D.Frame^+8)];
    v14 := D.Words[D.Global(9)];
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
  B1257:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) - (3));
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := Ord(v4 >= v5);
    if v6=0 then begin D.Step(1274); goto B1274 end else begin D.Step(1268); goto B1268 end;
  B1268:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.ReturnFrame();
    Exit;
  B1274:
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
    PC := 1292;
    D.Invoke(D.Target(7),3);
    Exit;
  B1292:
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
  label B1314, B1335, B1351, B1356, B1372;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1314: goto B1314;
      1335: goto B1335;
      1351: goto B1351;
      1356: goto B1356;
      1372: goto B1372;
    else D.Trap('invalid continuation') end;
  B1314:
    D.Reserve(2);
    v1 := D.Words[D.Global(10)];
    D.Words[D.Global(9)] := v1;
    D.Words[D.Check(Int64(v1)+0)] := v1;
    v2 := D.Words[D.Global(9)];
    D.Words[D.Check(Int64(v2)+1)] := v2;
    v3 := D.Words[D.Global(9)];
    v4 := -(1);
    D.Words[D.Check(Int64(v3)+2)] := v4;
    D.Words[D.Global(8)] := 2147483520;
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 31;
    begin D.Step(1335); goto B1335 end;
  B1335:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>31) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v2))] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+4)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(1335); goto B1335 end else begin D.Step(1351); goto B1351 end;
  B1351:
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 31;
    begin D.Step(1356); goto B1356 end;
  B1356:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>31) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v2))] := 0;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+4)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(1356); goto B1356 end else begin D.Step(1372); goto B1372 end;
  B1372:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B1373, B1381, B1386, B1398, B1400, B1403, B1408, B1422, B1424, B1426;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1373: goto B1373;
      1381: goto B1381;
      1386: goto B1386;
      1398: goto B1398;
      1400: goto B1400;
      1403: goto B1403;
      1408: goto B1408;
      1422: goto B1422;
      1424: goto B1424;
      1426: goto B1426;
    else D.Trap('invalid continuation') end;
  B1373:
    D.Reserve(3);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    begin D.Step(1381); goto B1381 end;
  B1381:
    v1 := D.Words[D.Global(8)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1400); goto B1400 end else begin D.Step(1386); goto B1386 end;
  B1386:
    v1 := D.Words[D.Global(8)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(8)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Global(8)] := v3;
    v4 := D.Check(D.Frame^+4);
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    D.ResultWord(v4);
    D.ResultWord(v6);
    PC := 1398;
    D.Invoke(D.Target(7),2);
    Exit;
  B1398:
    begin D.Step(1381); goto B1381 end;
  B1400:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(1403); goto B1403 end;
  B1403:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(9)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(1424); goto B1424 end else begin D.Step(1408); goto B1408 end;
  B1408:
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
    PC := 1422;
    D.Invoke(D.Target(7),2);
    Exit;
  B1422:
    begin D.Step(1403); goto B1403 end;
  B1424:
    PC := 1426;
    D.Enter(18,D.Frame^);
    Exit;
  B1426:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B1427, B1434;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1427: goto B1427;
      1434: goto B1434;
    else D.Trap('invalid continuation') end;
  B1427:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(3);
    PC := 1434;
    D.Enter(8,D.Frame^);
    Exit;
  B1434:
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
  label B1447, B1452;
  var v1, v2: LongInt;
  begin
    case PC of
      1447: goto B1447;
      1452: goto B1452;
    else D.Trap('invalid continuation') end;
  B1447:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1452;
    D.Enter(19,D.Frame^);
    Exit;
  B1452:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B1453, B1458;
  var v1, v2: LongInt;
  begin
    case PC of
      1453: goto B1453;
      1458: goto B1458;
    else D.Trap('invalid continuation') end;
  B1453:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 1458;
    D.Enter(19,D.Frame^);
    Exit;
  B1458:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B1459, B1472, B1475, B1482, B1486, B1491, B1500, B1502, B1505;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1459: goto B1459;
      1472: goto B1472;
      1475: goto B1475;
      1482: goto B1482;
      1486: goto B1486;
      1491: goto B1491;
      1500: goto B1500;
      1502: goto B1502;
      1505: goto B1505;
    else D.Trap('invalid continuation') end;
  B1459:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(1475); goto B1475 end else begin D.Step(1472); goto B1472 end;
  B1472:
    D.Trap('TRAP 72');
    Exit;
  B1475:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := Ord(v3 <> 2147483520);
    if v4=0 then begin D.Step(1502); goto B1502 end else begin D.Step(1482); goto B1482 end;
  B1482:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    begin D.Step(1486); goto B1486 end;
  B1486:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1502); goto B1502 end else begin D.Step(1491); goto B1491 end;
  B1491:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Check(D.Frame^+6);
    D.ResultWord(v4);
    D.ResultWord(2);
    PC := 1500;
    D.Enter(9,D.Frame^);
    Exit;
  B1500:
    begin D.Step(1486); goto B1486 end;
  B1502:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 1505;
    D.Enter(9,D.Frame^);
    Exit;
  B1505:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B1506, B1517, B1520, B1524, B1536, B1543, B1547, B1555;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1506: goto B1506;
      1517: goto B1517;
      1520: goto B1520;
      1524: goto B1524;
      1536: goto B1536;
      1543: goto B1543;
      1547: goto B1547;
      1555: goto B1555;
    else D.Trap('invalid continuation') end;
  B1506:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(1520); goto B1520 end else begin D.Step(1517); goto B1517 end;
  B1517:
    D.Trap('TRAP 72');
    Exit;
  B1520:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 1524;
    D.Enter(8,D.Frame^);
    Exit;
  B1524:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v3)+1)] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := Ord(v5 = 2147483520);
    if v6=0 then begin D.Step(1543); goto B1543 end else begin D.Step(1536); goto B1536 end;
  B1536:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v3)+2)] := v4;
    D.ReturnFrame();
    Exit;
  B1543:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=0 then begin D.Step(1555); goto B1555 end else begin D.Step(1547); goto B1547 end;
  B1547:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v4)+2)] := v5;
    D.ReturnFrame();
    Exit;
  B1555:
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
  label B1563, B1574, B1577, B1583, B1585, B1600;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      1563: goto B1563;
      1574: goto B1574;
      1577: goto B1577;
      1583: goto B1583;
      1585: goto B1585;
      1600: goto B1600;
    else D.Trap('invalid continuation') end;
  B1563:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(1577); goto B1577 end else begin D.Step(1574); goto B1574 end;
  B1574:
    D.Trap('TRAP 72');
    Exit;
  B1577:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(1585); goto B1585 end else begin D.Step(1583); goto B1583 end;
  B1583:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1585:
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
    PC := 1600;
    D.Enter(9,D.Frame^);
    Exit;
  B1600:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B1602, B1609, B1617, B1636, B1638, B1647;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1602: goto B1602;
      1609: goto B1609;
      1617: goto B1617;
      1636: goto B1636;
      1638: goto B1638;
      1647: goto B1647;
    else D.Trap('invalid continuation') end;
  B1602:
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 31;
    begin D.Step(1609); goto B1609 end;
  B1609:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>31) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    if v3=0 then begin D.Step(1638); goto B1638 end else begin D.Step(1617); goto B1617 end;
  B1617:
    v1 := D.Pool()+553;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v3);
    v4 := D.Words[D.Global(7)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    if (v5<0) or (v5>31) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v4)+(v5))];
    D.Store(v6);
    D.ResultWord(v1);
    D.ResultWord(9);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 1636;
    D.Invoke(D.Target(5),5);
    Exit;
  B1636:
    D.Release(2);
    begin D.Step(1638); goto B1638 end;
  B1638:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1609); goto B1609 end else begin D.Step(1647); goto B1647 end;
  B1647:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B1648, B1651;
  begin
    case PC of
      1648: goto B1648;
      1651: goto B1651;
    else D.Trap('invalid continuation') end;
  B1648:
    D.Trap('TRAP 81');
    Exit;
  B1651:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B1652, B1674;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1652: goto B1652;
      1674: goto B1674;
    else D.Trap('invalid continuation') end;
  B1652:
    D.Words[D.Global(8)] := 2147483520;
    D.Words[D.Global(9)] := 2147483520;
    v1 := D.Token(0,21);
    D.Words[D.Global(2)] := v1;
    v2 := D.Token(0,21);
    D.Words[D.Global(3)] := v2;
    v3 := D.Token(0,21);
    D.Words[D.Global(4)] := v3;
    v4 := D.Token(0,21);
    D.Words[D.Global(5)] := v4;
    PC := 1674;
    D.Enter(18,D.Frame^);
    Exit;
  B1674:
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
    221..754: Routine5;
    755..934: Routine5_1;
    937..1042: Routine17;
    1043..1088: Routine8;
    1089..1131: Routine9;
    1135..1292: Routine10;
    1314..1372: Routine18;
    1373..1426: Routine11;
    1427..1434: Routine19;
    1447..1452: Routine12;
    1453..1458: Routine13;
    1459..1505: Routine14;
    1506..1555: Routine15;
    1563..1600: Routine16;
    1602..1647: Routine20;
    1648..1651: Routine21;
    1652..1674: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
